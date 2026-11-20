package io.github.cold577.sleepydouyin

import android.view.Surface
import android.view.View

/** The live player may outlive its page and finish reads after the next page mounts. */
internal class LiveGlassScene {
    private var owner: View? = null
    private var render: View? = null
    private var geometry = 0L
    private var moving = false
    private var changedAt = 0L
    private var confirmedFrames = 0
    private var lastSurface: Surface? = null
    private var lastBinding: VideoSurfaceResolver.LiveFrameReader? = null
    var epoch = 0L
        private set
    var active = false
        private set

    fun update(scoped: Boolean, owner: View?, render: View?, geometry: Long, moving: Boolean, now: Long) {
        if (!active && !scoped) return
        if (!active || this.owner !== owner || this.render !== render || this.geometry != geometry || this.moving != moving) {
            active = true
            this.owner = owner
            this.render = render
            this.geometry = geometry
            this.moving = moving
            changedAt = now
            confirmedFrames = 0
            epoch++
        }
        if (!scoped && !moving && now - changedAt >= SETTLE_MS) reset()
    }

    fun canRead(now: Long): Boolean = active && render != null && !moving && now - changedAt >= SETTLE_MS

    fun confirmFrame(epoch: Long, surface: Surface?, binding: VideoSurfaceResolver.LiveFrameReader?): Boolean {
        if (!active || this.epoch != epoch) return false
        val sameBinding = if (binding == null) lastBinding == null else lastBinding?.samePlayer(binding) == true
        if (surface !== lastSurface || !sameBinding) confirmedFrames = 0
        lastSurface = surface
        lastBinding = binding
        // A pooled player can still return the previous buffer on its first read.
        if (confirmedFrames < 2) confirmedFrames++
        return confirmedFrames == 2
    }

    fun reset() {
        active = false
        owner = null
        render = null
        lastSurface = null
        lastBinding = null
        confirmedFrames = 0
        epoch++
    }

    private companion object { const val SETTLE_MS = 48L }
}
