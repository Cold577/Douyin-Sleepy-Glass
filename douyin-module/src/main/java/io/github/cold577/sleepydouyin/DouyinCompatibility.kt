package io.github.cold577.sleepydouyin

/** An inspected version family is eligible for attachment. This is deliberately
 * separate from device confirmation: a versionName alone cannot prove that a
 * vendor/channel build has identical classes or that LSPosed injected it.
 */
internal object DouyinCompatibility {
    data class Build(val name: String, val code: Long, val note: String)

    val adaptedBuilds = listOf(
        Build("41.3.0", 410301L, "41.3.0/410301 resource table inspected; device attachment and feature behavior pending."),
        Build("41.2.0", 410201L, "普通视频已有取帧记录；直播预览已补取帧路径，待实机确认。"),
        Build("41.1.0", 410101L, "普通视频已有接入和取帧记录。"),
        Build("41.0.0", 410000L, "保留原有适配。"),
    )

    fun is413Family(version: String?): Boolean = version != null && version.matches(Regex("41\\.3(?:\\.\\d+)?"))

    fun supports(version: String?): Boolean = is413Family(version) || adaptedBuilds.any { it.name == version }

    fun includes(host: InstalledHost): Boolean = adaptedBuilds.any { it.name == host.name && it.code == host.code }

    val bindingCandidates = listOf("X.1U7Q", "X.1E0b", "X.1I4H", "X.1I5f")

    fun status(host: InstalledHost?, connected: Boolean): String = when {
        host == null -> "待安装"
        connected -> "当前版本已回报接入"
        includes(host) -> "已适配此版本 · 等待接入报告"
        supports(host.name) -> "同版本的其他构建 · 待确认"
        else -> "此版本尚未适配"
    }
}
