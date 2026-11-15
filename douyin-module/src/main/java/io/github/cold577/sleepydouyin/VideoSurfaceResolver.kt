package io.github.cold577.sleepydouyin

import android.view.Surface
import android.view.SurfaceView
import android.view.View
import java.lang.ref.Reference
import java.util.WeakHashMap

/** Read-only 41.0.0 binding: X.1E0b.LJFF maps the view Surface to its player container.
 * MTTVideoEngine.setSurfaceHolder binds it; SurfaceControlContainer.mSurface receives video.
 * Never change engine options, call its allocating getters or choose an unrelated player.
 */
internal class VideoSurfaceResolver(loader: ClassLoader) {
    data class Candidate(val surface: Surface, val label: String)
    private val liveClients = WeakHashMap<Any, Boolean>()
    private val liveType = runCatching { Class.forName("com.bytedance.android.livesdk.player.LivePlayerClient", false, loader) }.getOrNull()
    private val liveSurface = liveType?.getDeclaredField("mainSurface")?.apply { isAccessible = true }
    private val liveContext = liveType?.getDeclaredField("playerContext")?.apply { isAccessible = true }
    private val contextType = liveContext?.type
    private val weakRender = contextType?.getDeclaredField("h")?.apply { isAccessible = true }
    private val weakView = contextType?.getDeclaredField("j")?.apply { isAccessible = true }
    private val strongView = contextType?.getDeclaredField("k")?.apply { isAccessible = true }
    private val engineField = contextType?.getDeclaredField("m")?.apply { isAccessible = true }
    private val controlsField = contextType?.getDeclaredField("A")?.apply { isAccessible = true }
    private val globalType = runCatching { Class.forName("X.0CxC", false, loader) }.getOrNull()
    private val globalSurface = globalType?.getDeclaredField("LIZLLL")?.apply { isAccessible = true }
    fun observeLiveClient(client: Any) { synchronized(liveClients) { liveClients[client] = true } }
    private val bindings = Class.forName("X.1E0b", false, loader)
        .getDeclaredField("LJFF").apply { isAccessible = true }
    private val container = Class.forName("com.ss.android.ugc.aweme.player.sdk.util.SurfaceControlContainer", false, loader)
    private val pixels = container.getDeclaredField("mSurface").apply { isAccessible = true }

    private fun matchingLiveClient(view: SurfaceView): Any? {
        val clients = synchronized(liveClients) { liveClients.keys.toList() }
        return clients.firstOrNull { client ->
            val context = liveContext?.get(client) ?: return@firstOrNull false
            val render = if (weakRender?.getBoolean(context) == true)
                (weakView?.get(context) as? Reference<*>)?.get() else strongView?.get(context)
            render === view
        }
    }

    fun liveCandidates(view: SurfaceView): List<Candidate> {
        val candidates = ArrayList<Candidate>()
        fun add(value: Any?, label: String) {
            val surface = value as? Surface ?: return
            if (surface.isValid && candidates.none { it.surface === surface }) candidates.add(Candidate(surface, label))
        }
        matchingLiveClient(view)?.let { client ->
            val context = liveContext?.get(client)
            val engine = context?.let { engineField?.get(it) }
            // All reads below are verified fields/getter implementations from 41.0.0.
            // Do not invoke allocating SurfaceControl getters or change player bindings.
            if (engine?.javaClass?.name == "X.0CV2") runCatching {
                val manager = engine.javaClass.getDeclaredField("e").apply { isAccessible = true }.get(engine)
                manager?.javaClass?.getDeclaredField("wd")?.apply { isAccessible = true }?.get(manager)
            }.getOrNull()?.let { add(it, "live-engine-current") }
            if (context != null && engine != null) runCatching {
                val controls = controlsField?.get(context) as? Map<*, *>
                controls?.get(engine.hashCode())?.let { globalSurface?.get(it) }
            }.getOrNull()?.let { add(it, "live-global-producer") }
            val ownedField = when (engine?.javaClass?.name) { "X.0CV2" -> "u"; "X.0CVm" -> "s"; else -> null }
            if (engine != null && ownedField != null) runCatching {
                engine.javaClass.getDeclaredField(ownedField).apply { isAccessible = true }.get(engine)
            }.getOrNull()?.let { add(it, "live-owned-producer") }
            add(liveSurface?.get(client), "live-client-main")
        }
        add(view.holder.surface, "live-holder")
        return candidates
    }

    fun describeLive(view: SurfaceView): String {
        val client = matchingLiveClient(view)
        val context = client?.let { liveContext?.get(it) }
        val engine = context?.let { engineField?.get(it) }
        return "matched=${client != null} engine=${engine?.javaClass?.name} candidates=" +
            liveCandidates(view).joinToString { "${it.label}@${System.identityHashCode(it.surface)}" }
    }

    fun resolve(view: SurfaceView): Surface? {
        // Read exactly the client whose current render view is this leaf. Live uses a
        // separate SurfaceControl producer; its holder can be valid with no queued buffer.
        if (view.javaClass.name == "com.bytedance.android.livesdkapi.view.SurfaceRenderView") {
            return liveCandidates(view).firstOrNull()?.surface
        }
        val holder = view.holder.surface
        val map = bindings.get(null) as? Map<*, *> ?: return holder.takeIf { it.isValid }
        val reference = map[holder] as? Reference<*>
        val target = reference?.get() ?: return holder.takeIf { it.isValid }
        // A bound but unavailable player buffer is not the placeholder's empty buffer.
        return (pixels.get(target) as? Surface)?.takeIf { it.isValid }
    }
}
