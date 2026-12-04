package io.github.cold577.sleepydouyin

/** Glasmio `navigationPlatterPressScale` for an already-resolved surface size. */
internal fun glasmioPlatterPressScale(widthDp: Float, heightDp: Float, press: Float): Float {
    val longSide = maxOf(widthDp, heightDp)
    val shortSide = minOf(widthDp, heightDp)
    if (longSide <= 0f) return 1f
    val expansion = if (longSide < 120f) 16f
    else 16f - 12f * ((shortSide - 44f) / 116f).coerceIn(0f, 1f)
    val progress = press.takeIf { it.isFinite() } ?: 0f
    return 1f + expansion * progress / longSide
}
