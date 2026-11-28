package io.github.cold577.sleepydouyin

import android.view.Surface
import android.view.SurfaceView
import android.graphics.Bitmap
import android.graphics.Point
import java.lang.ref.Reference
import java.lang.reflect.Field
import java.lang.reflect.Modifier
import java.util.WeakHashMap

/** Read host-owned bindings from the inspected Douyin 41.x contracts.
 * Never create a Surface, invoke allocating getters or change player options.
 * Feed and live contracts are optional independently. Reflection discovery is
 * cached per class; a missing live field does not discard the feed binding.
 */
internal class VideoSurfaceResolver(private val loader: ClassLoader) {
    data class Candidate(val surface: Surface, val label: String)
    private val liveClients = WeakHashMap<Any, Boolean>()

    private fun type(name: String) = runCatching { Class.forName(name, false, loader) }.getOrNull()
    private fun field(owner: Class<*>?, name: String, expected: Class<*>? = null): Field? = runCatching {
        owner?.getDeclaredField(name)?.takeIf { expected == null || expected.isAssignableFrom(it.type) }
            ?.apply { isAccessible = true }
    }.getOrNull()
    private fun read(member: Field?, owner: Any?): Any? = runCatching { member?.get(owner) }.getOrNull()

    private val liveType = type("com.bytedance.android.livesdk.player.LivePlayerClient")
    private val liveSurface = field(liveType, "mainSurface", Surface::class.java)
    private val released = field(liveType, "releaseCalled", Boolean::class.javaPrimitiveType)
    private val liveContext = field(liveType, "playerContext")
    private val contextType = liveContext?.type
    private val weakRender = field(contextType, "h", Boolean::class.javaPrimitiveType)
    private val weakView = field(contextType, "j", Reference::class.java)
    private val strongView = field(contextType, "k")
    private val engineField = field(contextType, "m")
    // 41.1.0 uses a ConcurrentHashMap subclass here; preserve Map assignability.
    private val controlsField = field(contextType, "A", Map::class.java)
    private val globalSurfaces = listOf("X.0CxC", "X.0CWh").mapNotNull { name ->
        val owner = type(name) ?: return@mapNotNull null
        field(owner, "LIZLLL", Surface::class.java)?.let { owner to it }
    }.toMap()

    private val container = type("com.ss.android.ugc.aweme.player.sdk.util.SurfaceControlContainer")
    private val pixels = field(container, "mSurface", Surface::class.java)
    private val bufferWidth = field(container, "LIZJ", Int::class.javaPrimitiveType)
    private val bufferHeight = field(container, "LIZLLL", Int::class.javaPrimitiveType)
    private val bindings = DouyinCompatibility.bindingCandidates.firstNotNullOfOrNull { name ->
        val owner = type(name) ?: return@firstNotNullOfOrNull null
        val map = field(owner, "LJFF", Map::class.java) ?: return@firstNotNullOfOrNull null
        // Reused obfuscated names are insufficient. Check the binding signature too.
        if (!Modifier.isStatic(map.modifiers) || container == null) return@firstNotNullOfOrNull null
        val bind = runCatching { owner.getDeclaredMethod("LIZIZ", Surface::class.java, container) }.getOrNull()
        map.takeIf { bind != null && Modifier.isStatic(bind.modifiers) && bind.returnType == Void.TYPE }
    }

    private data class EngineFields(val manager: Field?, val current: Field?, val owned: Field?)
    private val engines = HashMap<Class<*>, EngineFields>()
    private fun engineFields(engine: Any): EngineFields = engines.getOrPut(engine.javaClass) {
        val owner = engine.javaClass
        when (owner.name) {
            "X.0CV2", "X.0CIt", "X.0CSm" -> {
                val manager = field(owner, "e")
                val current = field(manager?.type, "mSurface", Surface::class.java)
                    ?: field(manager?.type, "wd", Surface::class.java)
                EngineFields(manager, current, field(owner, "u", Surface::class.java))
            }
            "X.0CVm", "X.0CJe" -> EngineFields(null, null, field(owner, "s", Surface::class.java))
            "X.0CTX" -> EngineFields(null, null, field(owner, "t", Surface::class.java))
            else -> EngineFields(null, null, null)
        }
    }

    fun contractSummary(): String = "Surface contracts feed=${bindings?.declaringClass?.name ?: "direct-holder"}" +
        " pixels=${pixels != null} liveContext=${contextType != null} liveGlobals=${globalSurfaces.size}"

    fun observeLiveClient(client: Any) { synchronized(liveClients) { liveClients[client] = true } }

    private val liveFrameGetter = runCatching { liveType?.getDeclaredMethod("getBitmap") }.getOrNull()
        ?.takeIf { it.returnType == Bitmap::class.java }

    class LiveFrameReader(val engine: String, private val client: Any, private val player: Any,
        val isBound: () -> Boolean, val readFrame: () -> Bitmap?) {
        fun samePlayer(other: LiveFrameReader): Boolean = client === other.client && player === other.player
    }

    /** Return the matched player's own frame getter; never use a different live tile. */
    fun liveFrameReader(view: SurfaceView): LiveFrameReader? {
        val getter = liveFrameGetter ?: return null
        val client = matchingLiveClient(view) ?: return null
        val engine = read(engineField, read(liveContext, client)) ?: return null
        // The inspected 41.2.0 engines delegate to VideoSurface.saveFrame and VeLivePlayer.snapshot.
        val name = engine.javaClass.name
        if (name != "X.0CSm" && name != "X.0CTX") return null
        val isBound = {
            matchingLiveClient(view) === client && read(engineField, read(liveContext, client)) === engine
        }
        return LiveFrameReader(name, client, engine, isBound) {
            runCatching { getter.invoke(client) as? Bitmap }.getOrNull()
        }
    }

    private fun matchingLiveClient(view: SurfaceView): Any? {
        val clients = synchronized(liveClients) { liveClients.keys.toList() }
        val matches = clients.filter { client ->
            if (read(released, client) == true) return@filter false
            val context = read(liveContext, client) ?: return@filter false
            val render = if (read(weakRender, context) == true)
                (read(weakView, context) as? Reference<*>)?.get() else read(strongView, context)
            render === view
        }
        // Multiple retained clients can reference the same recycled view. Use an
        // exact holder match to disambiguate; never take WeakHashMap iteration order.
        return matches.singleOrNull() ?: matches.singleOrNull { read(liveSurface, it) === view.holder.surface }
    }

    fun liveCandidates(view: SurfaceView): List<Candidate> {
        val candidates = ArrayList<Candidate>()
        fun add(value: Any?, label: String) {
            val surface = value as? Surface ?: return
            if (surface.isValid && candidates.none { it.surface === surface }) candidates.add(Candidate(surface, label))
        }
        matchingLiveClient(view)?.let { client ->
            val context = read(liveContext, client)
            val engine = read(engineField, context)
            if (engine != null) {
                val fields = engineFields(engine)
                add(read(fields.current, read(fields.manager, engine)), "live-engine-current")
                val controls = read(controlsField, context) as? Map<*, *>
                val control = controls?.get(engine.hashCode())
                if (control != null) add(read(globalSurfaces[control.javaClass], control), "live-global-producer")
                add(read(fields.owned, engine), "live-owned-producer")
            }
            add(read(liveSurface, client), "live-client-main")
        }
        add(view.holder.surface, "live-holder")
        return candidates
    }

    fun describeLive(view: SurfaceView): String {
        val client = matchingLiveClient(view)
        val engine = read(engineField, read(liveContext, client))
        return "matched=${client != null} engine=${engine?.javaClass?.name} candidates=" +
            liveCandidates(view).joinToString { "${it.label}@${System.identityHashCode(it.surface)}" }
    }

    fun resolve(view: SurfaceView): Surface? {
        if (view.javaClass.name == "com.bytedance.android.livesdkapi.view.SurfaceRenderView") {
            return liveCandidates(view).firstOrNull()?.surface
        }
        val holder = view.holder.surface
        val target = boundControl(holder) ?: return holder.takeIf { it.isValid }
        // A bound but unavailable video buffer is not the holder's empty buffer.
        return (read(pixels, target) as? Surface)?.takeIf { it.isValid }
    }

    private fun boundControl(holder: Surface): Any? {
        val map = read(bindings, null) as? Map<*, *> ?: return null
        return (map[holder] as? Reference<*>)?.get()
    }

    fun bufferSize(view: SurfaceView, surface: Surface, into: Point): Boolean {
        val control = boundControl(view.holder.surface) ?: return false
        if (read(pixels, control) !== surface) return false
        val width = read(bufferWidth, control) as? Int ?: return false
        val height = read(bufferHeight, control) as? Int ?: return false
        if (width <= 0 || height <= 0) return false
        into.set(width, height)
        return true
    }
}
