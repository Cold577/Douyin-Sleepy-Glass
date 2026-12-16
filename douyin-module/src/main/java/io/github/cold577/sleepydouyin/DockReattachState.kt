package io.github.cold577.sleepydouyin

internal class DockReattachState<Anchor : Any> {
    private var observed: Anchor? = null
    private var observedAt = 0L
    private var retryUntil = 0L
    var pending = true
        private set

    fun reset(now: Long) {
        observed = null
        retryUntil = now + RETRY_WINDOW_MS
        pending = true
    }

    fun clear() {
        observed = null
        retryUntil = 0L
        pending = false
    }

    fun confirm(anchor: Anchor?, now: Long): Boolean {
        if (anchor == null) {
            observed = null
            pending = true
        } else if (anchor != observed) {
            observed = anchor
            observedAt = now
            pending = true
        } else if (now - observedAt >= QUIET_MS) {
            pending = false
        }
        return !pending
    }

    fun nextCheckDelay(now: Long): Long? = when {
        !pending -> null
        observed != null -> (QUIET_MS - (now - observedAt)).coerceAtLeast(0L)
        now < retryUntil -> QUIET_MS
        else -> null
    }

    private companion object {
        const val QUIET_MS = 80L
        const val RETRY_WINDOW_MS = 1200L
    }
}
