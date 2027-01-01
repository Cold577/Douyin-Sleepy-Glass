package io.github.cold577.sleepydouyin

/** An inspected version family is eligible for attachment. This is deliberately
 * separate from device confirmation: a versionName alone cannot prove that a
 * vendor/channel build has identical classes or that LSPosed injected it.
 */
internal object DouyinCompatibility {
    data class Build(val name: String, val code: Long, val note: String)
    enum class AttachMode(val reportValue: String) { Mapped("mapped"), BottomLayout("bottom-layout"), Native("native") }

    private val versionPattern = Regex("41\\.([0-37])(?:\\.[0-9]+){0,2}")

    val adaptedBuilds = listOf(
        Build("41.7.0", 410701L, "41.7.0/410701 mapped"),
        Build("41.3.0", 410301L, "41.3.0/410301 resource table inspected; device attachment and feature behavior pending."),
        Build("41.2.0", 410201L, "普通视频已有取帧记录；直播预览已补取帧路径，待实机确认。"),
        Build("41.1.0", 410101L, "普通视频已有接入和取帧记录。"),
        Build("41.0.0", 410000L, "保留原有适配。"),
    )

    private fun family(version: String?): String? = version?.let { versionPattern.matchEntire(it)?.groupValues?.get(1) }

    fun supports(version: String?): Boolean = family(version) != null

    fun canReuseProfile(version: String?, profileVersion: String?): Boolean {
        val requested = family(version) ?: return false
        val detected = family(profileVersion) ?: return false
        return requested == detected || requested == "3" && detected == "2"
    }

    fun attachmentMode(version: String?, matchedProfile: Boolean, homeActivity: Boolean): AttachMode = when {
        !supports(version) -> AttachMode.Native
        matchedProfile -> AttachMode.Mapped
        homeActivity -> AttachMode.BottomLayout
        else -> AttachMode.Native
    }

    fun includes(host: InstalledHost): Boolean = adaptedBuilds.any { it.name == host.name && it.code == host.code }

    val bindingCandidates = listOf("X.1U7Q", "X.1E0b", "X.1I4H", "X.1I5f")

    fun status(host: InstalledHost?, connected: Boolean): String = when {
        host == null -> "待安装"
        connected -> "当前版本已回报接入"
        includes(host) -> "已适配此版本 · 等待接入报告"
        supports(host.name) -> "候选小版本 · 等待接入报告"
        else -> "此版本尚未适配"
    }
}
