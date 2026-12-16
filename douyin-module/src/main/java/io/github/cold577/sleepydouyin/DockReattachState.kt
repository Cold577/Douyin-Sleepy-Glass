package io.github.cold577.sleepydouyin

internal class DockReattachState<Anchor : Any> {
    private var observed: Anchor? = null
    private var observedAt = 0L
    private var retryUntil = 0L
    private var quietMs = QUIET_MS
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

    fun confirm(anchor: Anchor?, now: Long, retainedOwner: Boolean = false): Boolean {
        val requiredQuiet = if (retainedOwner) RETAINED_QUIET_MS else QUIET_MS
        if (anchor == null) {
            observed = null
            pending = true
        } else if (anchor != observed || quietMs != requiredQuiet) {
            observed = anchor
            observedAt = now
            quietMs = requiredQuiet
            pending = true
        } else if (now - observedAt >= quietMs) {
            pending = false
        }
        return !pending
    }

    fun nextCheckDelay(now: Long): Long? = when {
        !pending -> null
        observed != null -> (quietMs - (now - observedAt)).coerceAtLeast(0L)
        now < retryUntil -> QUIET_MS
        else -> null
    }

    private companion object {
        const val QUIET_MS = 80L
        const val RETAINED_QUIET_MS = 24L
        const val RETRY_WINDOW_MS = 1200L
    }
}
