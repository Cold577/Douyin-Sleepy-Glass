package io.github.cold577.sleepydouyin

import android.content.res.Resources
import android.view.View
import java.util.WeakHashMap

/** A role identifies a control across inspected APKs. Resource names and IDs may
 * both be reused for other controls. Each column is based on compiled layouts;
 * independent resource anchors select a column before host views are changed.
 */
internal object HostResources {
    private enum class Profile(val version: String?, val label: String) {
        V410("41.0.0", "41.0.0/410000 resource table"),
        V411("41.1.0", "41.1.0/410101 resource table"),
        V412("41.2.0", "41.2.0/410201 resource table"),
        V413("41.3.0", "41.3.0/410301 resource table"),
        V417("41.7.0", "41.7.0/410701 resource table"),
        UNKNOWN(null, "unrecognized resource table")
    }
    private data class RoleIds(val v410: Int, val v411: Int, val v412: Int) {
        fun forProfile(profile: Profile): Int = when (profile) {
            Profile.V410 -> v410
            Profile.V411 -> v411
            Profile.V412 -> v412
            Profile.V413 -> 0
            Profile.V417 -> 0
            Profile.UNKNOWN -> 0
        }
    }
    private val tables = WeakHashMap<Resources, HostResourceIds>()
    private val profiles = WeakHashMap<Resources, Profile>()

    private val roles = mapOf(
        "i6" to RoleIds(0x7f0a01db, 0x7f0a01db, 0x7f0a01db), // i6 → i6 → i6
        "bottom_space" to RoleIds(0x7f0a0bed, 0x7f0a0bed, 0x7f0a0bed), // bottom_space → bottom_space → bottom_space
        "a9=" to RoleIds(0x7f0a0c61, 0x7f0a0c61, 0x7f0a0c61), // a9= → a99 → a99
        "bi8" to RoleIds(0x7f0a0e69, 0x7f0a0e52, 0x7f0a0e2d), // bi8 → bik → bho
        "cfd" to RoleIds(0x7f0a1435, 0x7f0a1424, 0x7f0a13e8), // cfd → cez → cdh
        "cu9" to RoleIds(0x7f0a1713, 0x7f0a16f9, 0x7f0a16c1), // cu9 → cuj → cs8
        "dfi" to RoleIds(0x7f0a1af5, 0x7f0a1ad4, 0x7f0a1a88), // dfi → den → dcr
        "d_k" to RoleIds(0x7f0a204e, 0x7f0a204e, 0x7f0a204e), // d_k → d_j → d_j
        "egf" to RoleIds(0x7f0a21b7, 0x7f0a218f, 0x7f0a210d), // egf → eff → eb=
        "ekx" to RoleIds(0x7f0a226b, 0x7f0a226b, 0x7f0a226b), // ekx → ekv → ekv
        "comment_container" to RoleIds(0x7f0a24ee, 0x7f0a24b4, 0x7f0a242c), // comment_container → comment_container → comment_container
        "gv8" to RoleIds(0x7f0a30d6, 0x7f0a309c, 0x7f0a3027), // gv8 → gup → grr
        "i=d" to RoleIds(0x7f0a3fac, 0x7f0a3f53, 0x7f0a3ed4), // i=d → i7= → i42
        "i=t" to RoleIds(0x7f0a3fbc, 0x7f0a3f63, 0x7f0a3ee5), // i=t → i8m → i5f
        "i+i" to RoleIds(0x7f0a402a, 0x7f0a3fd3, 0x7f0a3f53), // i+i → i_b → i79
        "i+o" to RoleIds(0x7f0a4030, 0x7f0a3fd8, 0x7f0a3f58), // i+o → i_g → i8a
        "i+q" to RoleIds(0x7f0a4032, 0x7f0a3fdb, 0x7f0a3f5a), // i+q → i_j → i8c
        "jww" to RoleIds(0x7f0a43dc, 0x7f0a4386, 0x7f0a4302), // jww → jup → jrb
        "lt3" to RoleIds(0x7f0a5059, 0x7f0a4ffe, 0x7f0a4f73), // lt3 → lrp → ln_
        "mht" to RoleIds(0x7f0a54d8, 0x7f0a54aa, 0x7f0a5420), // mht → mgl → mc7
        "oj_" to RoleIds(0x7f0a61ff, 0x7f0a61bd, 0x7f0a611c), // oj_ → oih → oef
        "okd" to RoleIds(0x7f0a6205, 0x7f0a61c4, 0x7f0a6122), // okd → oio → oel
        "p0a" to RoleIds(0x7f0a6ad0, 0x7f0a6a8e, 0x7f0a69e8), // p0a → pyk → pub
        "p_l" to RoleIds(0x7f0a6c96, 0x7f0a6c53, 0x7f0a6bab), // p_l → p9u → p5l
        "qdq" to RoleIds(0x7f0a6d8d, 0x7f0a6d49, 0x7f0a6c93), // qdq → qby → p_c
        "ro0" to RoleIds(0x7f0a75ae, 0x7f0a755f, 0x7f0a74a4), // ro0 → rmw → rh6
        "uj8" to RoleIds(0x7f0a87c4, 0x7f0a8773, 0x7f0a86a0), // uj8 → uh2 → ucr
        "share_container" to RoleIds(0x7f0a9cc7, 0x7f0a9cc7, 0x7f0a9cc7), // share_container → share_container → share_container
        "x5b" to RoleIds(0x7f0a9e4c, 0x7f0a9dc6, 0x7f0a9cd2), // x5b → x1x → xv0
        "yaq" to RoleIds(0x7f0a9fcd, 0x7f0a9f44, 0x7f0a9e47), // yaq → x=_ → x49
        "0p0" to RoleIds(0x7f0aaefe, 0x7f0aaefe, 0x7f0aaefe), // 0p0 → 0pv → 0pv
        "1os" to RoleIds(0x7f0ab525, 0x7f0ab481, 0x7f0ab374), // 1os → 1kk → 1d1
        "1o6" to RoleIds(0x7f0ab533, 0x7f0ab48f, 0x7f0ab382), // 1o6 → 1ky → 1eb
        "2sx" to RoleIds(0x7f0abc18, 0x7f0abb6b, 0x7f0aba60), // 2sx → 2oh → 2hx
        "2t-" to RoleIds(0x7f0abc52, 0x7f0abba6, 0x7f0aba9a), // 2t- → 2pw → 2i-
        "2vg" to RoleIds(0x7f0abc82, 0x7f0abbd5, 0x7f0abac9), // 2vg → 2q2 → 2kf
        "2wc" to RoleIds(0x7f0abca6, 0x7f0abbf8, 0x7f0abaec), // 2wc → 2rx → 2la
        "5e1" to RoleIds(0x7f0accda, 0x7f0acc14, 0x7f0acaf1), // 5e1 → 4+3 → 46z
        "5_6" to RoleIds(0x7f0ad225, 0x7f0ad161, 0x7f0acff6), // 5_6 → 564 → 5ye
        "6n8" to RoleIds(0x7f0ad4ac, 0x7f0ad3df, 0x7f0ad2b6), // 6n8 → 6iy → 6bj
        "6r7" to RoleIds(0x7f0ad54f, 0x7f0ad47f, 0x7f0ad356), // 6r7 → 6mu → 6fg
        "6tb" to RoleIds(0x7f0ad57f, 0x7f0ad4ab, 0x7f0ad382), // 6tb → 6ny → 6gk
        "msg_et" to RoleIds(0x7f0a7d00, 0x7f0a7cb3, 0x7f0a7bf3), // msg_et → msg_et → msg_et
        "mxl" to RoleIds(0x7f0a5756, 0x7f0a571b, 0x7f0a568d), // mxl → mv5 → msi
        "mwq" to RoleIds(0x7f0a5732, 0x7f0a56f8, 0x7f0a5666), // mwq → mu= → mrl
        "csw" to RoleIds(0x7f0a16b2, 0x7f0a1698, 0x7f0a165d), // csw → cr9 → cqs
        "cmv" to RoleIds(0x7f0a15bb, 0x7f0a15a1, 0x7f0a1567), // cmv → cl9 → ckt
        "fiw" to RoleIds(0x7f0a2868, 0x7f0a282e, 0x7f0a27af), // fiw → fhd → fd9
        "weu" to RoleIds(0x7f0a93b7, 0x7f0a9350, 0x7f0a9278), // weu → wb6 → v=w
        "i8+" to RoleIds(0x7f0a3f7f, 0x7f0a3f27, 0x7f0a3ea7), // i8+ → i66 → i3x
        "jcp" to RoleIds(0x7f0a40aa, 0x7f0a4051, 0x7f0a3fcf), // jcp → jaf → i==
        "user_avatar" to RoleIds(0x7f0ad2af, 0x7f0ad2af, 0x7f0ad2af), // user_avatar → user_avatar → user_avatar
        "p38" to RoleIds(0x7f0a6b6c, 0x7f0a6b2a, 0x7f0a6a83), // p38 → p2f → px_
        "p4d" to RoleIds(0x7f0a6b75, 0x7f0a6b34, 0x7f0a6a8c), // p4d → p2o → pyg
    )
    private val ids413 = mapOf(
        "i6" to 0x7f0a01db, "bottom_space" to 0x7f0a0bed, "a9=" to 0x7f0a0c61,
        "bi8" to 0x7f0a0e2d, "cfd" to 0x7f0a13e8, "cu9" to 0x7f0a16c7,
        "dfi" to 0x7f0a1a88, "d_k" to 0x7f0a204e, "egf" to 0x7f0a210c,
        "ekx" to 0x7f0a226b, "comment_container" to 0x7f0a2442,
        "comment_action" to 0x7f0a258c, "comment_panel" to 0x7f0a2442,
        "comment_header" to 0x7f0a2555, "comment_sheet_413" to 0x7f0a4211, "comment_composer_413" to 0x7f0a24ba,
        "comment_composer_edit_413" to 0x7f0a2459, "comment_composer_field_413" to 0x7f0a16b5,
        "gv8" to 0x7f0a304f, "i=d" to 0x7f0a3ed5, "i=t" to 0x7f0a3ee6,
        "i+i" to 0x7f0a3f54, "i+o" to 0x7f0a3f59, "i+q" to 0x7f0a3f5b,
        "jww" to 0x7f0a4304, "lt3" to 0x7f0a4f74, "mht" to 0x7f0a5422,
        "oj_" to 0x7f0a611d, "okd" to 0x7f0a6123, "p0a" to 0x7f0a69e8,
        "p_l" to 0x7f0a6bac, "qdq" to 0x7f0a6c94, "ro0" to 0x7f0a74a5,
        "uj8" to 0x7f0a86a1, "share_container" to 0x7f0a9cc7,
        "share_action" to 0x7f0aa8f4, "x5b" to 0x7f0a9cd3, "yaq" to 0x7f0a9e48,
        "0p0" to 0x7f0aaeff, "1os" to 0x7f0ab375, "1o6" to 0x7f0ab383,
        "2sx" to 0x7f0abc1e, "2t-" to 0x7f0abc55, "2vg" to 0x7f0abc85,
        "2wc" to 0x7f0abaed, "5e1" to 0x7f0acaf2, "5_6" to 0x7f0acff9,
        "6n8" to 0x7f0ad2ba, "6r7" to 0x7f0ad359, "6tb" to 0x7f0ad352, "home_feed_pager" to 0x7f0acc69,
        "msg_et" to 0x7f0a7bf4, "mxl" to 0x7f0a568e, "mwq" to 0x7f0a5667,
        "csw" to 0x7f0a165d, "cmv" to 0x7f0a1567, "fiw" to 0x7f0a27af,
        "weu" to 0x7f0a9279, "i8+" to 0x7f0a3ec2, "jcp" to 0x7f0a3fe9,
        "user_avatar" to 0x7f0ad2af, "p38" to 0x7f0a6a90, "p4d" to 0x7f0a6a9a,
        "follow_button" to 0x7f0a4552, "music_entry" to 0x7f0a2710,
        "music_cover" to 0x7f0a7cc8, "music_entry_frame" to 0x7f0ad208,
        "music_alternate_disc_413" to 0x7f0a7db4, "music_alternate_cover_413" to 0x7f0a7db2,
        "avatar_live_layout" to 0x7f0a1117,
        "dock_destination_413" to 0x7f0ab382, "bottom_tab_line_413" to 0x7f0a16b6,
        "profile_main_list_413" to 0x7f0a3f54,
        "groupon_viewport_413" to 0x7f0a2127, "groupon_fragment_413" to 0x7f0a4313,
        "inbox_host_413" to 0x7f0a69f7, "top_channel_overflow_413" to 0x7f0ad286,
    )
    private val ids417 = mapOf(
        "i6" to 0x7f0a01e1,
        "bottom_space" to 0x7f0a0bed,
        "a9=" to 0x7f0a0c6a,
        "bi8" to 0x7f0a0e36,
        "cfd" to 0x7f0a13f1,
        "cu9" to 0x7f0a16ca,
        "dfi" to 0x7f0a1a92,
        "d_k" to 0x7f0a2058,
        "egf" to 0x7f0a2116,
        "ekx" to 0x7f0a2275,
        "comment_container" to 0x7f0a2447,
        "comment_action" to 0x7f0a2591,
        "comment_panel" to 0x7f0a2447,
        "comment_header" to 0x7f0a255a,
        "comment_sheet_413" to 0x7f0a4222,
        "comment_composer_413" to 0x7f0a24bf,
        "comment_composer_edit_413" to 0x7f0a245e,
        "comment_composer_field_413" to 0x7f0a16b8,
        "gv8" to 0x7f0a3032,
        "i=d" to 0x7f0a3ee7,
        "i=t" to 0x7f0a3ef8,
        "i+i" to 0x7f0a3f66,
        "i+o" to 0x7f0a3f6b,
        "i+q" to 0x7f0a3f6e,
        "jww" to 0x7f0a4315,
        "lt3" to 0x7f0a4f88,
        "mht" to 0x7f0a5436,
        "oj_" to 0x7f0a6132,
        "okd" to 0x7f0a6138,
        "p0a" to 0x7f0a69ff,
        "p_l" to 0x7f0a6bc2,
        "qdq" to 0x7f0a6caa,
        "ro0" to 0x7f0a74bc,
        "uj8" to 0x7f0a86c2,
        "share_container" to 0x7f0a9cc7,
        "share_action" to 0x7f0aa91a,
        "x5b" to 0x7f0a9cf5,
        "yaq" to 0x7f0a9e6b,
        "0p0" to 0x7f0aaf27,
        "1os" to 0x7f0ab39a,
        "1o6" to 0x7f0ab3a9,
        "2sx" to 0x7f0aba89,
        "2t-" to 0x7f0abac0,
        "2vg" to 0x7f0abaef,
        "2wc" to 0x7f0abb12,
        "5e1" to 0x7f0acb1b,
        "5_6" to 0x7f0ad021,
        "6n8" to 0x7f0ad2e3,
        "6r7" to 0x7f0ad380,
        "6tb" to 0x7f0ad3ad,
        "home_feed_pager" to 0x7f0acc92,
        "msg_et" to 0x7f0a7ba8,
        "mxl" to 0x7f0a56a4,
        "mwq" to 0x7f0a567e,
        "csw" to 0x7f0a1666,
        "cmv" to 0x7f0a1570,
        "fiw" to 0x7f0a27ba,
        "weu" to 0x7f0a9299,
        "i8+" to 0x7f0a3eba,
        "jcp" to 0x7f0a3fe2,
        "user_avatar" to 0x7f0ad2af,
        "p38" to 0x7f0a6a9a,
        "p4d" to 0x7f0a6aa3,
        "follow_button" to 0x7f0a4563,
        "music_entry" to 0x7f0a2715,
        "music_cover" to 0x7f0a7cdf,
        "music_entry_frame" to 0x7f0ad233,
        "music_alternate_disc_413" to 0x7f0a7dcb,
        "music_alternate_cover_413" to 0x7f0a7dc9,
        "avatar_live_layout" to 0x7f0a1128,
        "dock_destination_413" to 0x7f0ab3a8,
        "bottom_tab_line_413" to 0x7f0a16b9,
        "profile_main_list_413" to 0x7f0a3f66,
        "groupon_viewport_413" to 0x7f0a2131,
        "groupon_fragment_413" to 0x7f0a4324,
        "inbox_host_413" to 0x7f0a6a0e,
        "top_channel_overflow_413" to 0x7f0ad2b1
    )
    private val anchors = mapOf(
        Profile.V410 to listOf(0x7f0a5059 to "lt3", 0x7f0abca6 to "2wc", 0x7f0accda to "5e1"),
        Profile.V411 to listOf(0x7f0a4ffe to "lrp", 0x7f0abbf8 to "2rx", 0x7f0acc14 to "4+3"),
        Profile.V412 to listOf(0x7f0a4f73 to "ln_", 0x7f0abaec to "2la", 0x7f0acaf1 to "46z"),
        Profile.V413 to listOf(0x7f0a4f74 to "ln_", 0x7f0abaed to "2la", 0x7f0acaf2 to "46z"),
        Profile.V417 to listOf(0x7f0a4f88 to "ln_", 0x7f0abb12 to "2la", 0x7f0acb1b to "46z"),
    )

    private val names412 = mapOf(
        "i6" to "i6", "bottom_space" to "bottom_space", "a9=" to "a99", "bi8" to "bho",
        "cfd" to "cdh", "cu9" to "cs8", "dfi" to "dcr", "d_k" to "d_j", "egf" to "eb=",
        "ekx" to "ekv", "comment_container" to "comment_container", "gv8" to "grr",
        "i=d" to "i42", "i=t" to "i5f", "i+i" to "i79", "i+o" to "i8a", "i+q" to "i8c",
        "jww" to "jrb", "lt3" to "ln_", "mht" to "mc7", "oj_" to "oef", "okd" to "oel",
        "p0a" to "pub", "p_l" to "p5l", "qdq" to "p_c", "ro0" to "rh6", "uj8" to "ucr",
        "share_container" to "share_container", "x5b" to "xv0", "yaq" to "x49", "0p0" to "0pv",
        "1os" to "1d1", "1o6" to "1eb", "2sx" to "2hx", "2t-" to "2i-", "2vg" to "2kf",
        "2wc" to "2la", "5e1" to "46z", "5_6" to "5ye", "6n8" to "6bj", "6r7" to "6fg",
        "6tb" to "6gk", "msg_et" to "msg_et", "mxl" to "msi", "mwq" to "mrl", "csw" to "cqs",
        "cmv" to "ckt", "fiw" to "fd9", "weu" to "v=w", "i8+" to "i3x", "jcp" to "i==",
        "user_avatar" to "user_avatar", "p38" to "px_", "p4d" to "pyg",
    )

    private fun profile(resources: Resources): Profile = profiles.getOrPut(resources) {
        anchors.entries.singleOrNull { (_, entries) ->
            entries.all { (id, expected) ->
                runCatching {
                    resources.getResourcePackageName(id) == DouyinModule.TARGET &&
                        resources.getResourceTypeName(id) == "id" &&
                        resources.getResourceEntryName(id) == expected
                }.getOrDefault(false)
            }
        }?.key ?: Profile.UNKNOWN
    }

    fun matches(resources: Resources, version: String?): Boolean = synchronized(profiles) {
        val knownVersion = profile(resources).version
        knownVersion != null && knownVersion == version
    }

    fun compatible(resources: Resources, version: String?): Boolean = synchronized(profiles) {
        if (profiles[resources] == Profile.UNKNOWN) {
            profiles.remove(resources)
            tables.remove(resources)
        }
        DouyinCompatibility.canReuseProfile(version, profile(resources).version)
    }

    fun ids(resources: Resources): HostResourceIds = synchronized(profiles) {
        tables.getOrPut(resources) { HostResourceIds(resources) }
    }

    fun id(resources: Resources, roleKey: String): Int = synchronized(profiles) {
        val detected = profile(resources)
        if (detected == Profile.V413) ids413[roleKey] ?: 0 else if (detected == Profile.V417) ids417[roleKey] ?: 0 else {
            val legacyRole = when (roleKey) {
                "comment_action" -> "comment_container"
                "share_action" -> "share_container"
                "comment_panel", "follow_button", "music_entry", "music_cover" -> return@synchronized 0
                else -> roleKey
            }
            val id = roles[legacyRole]?.forProfile(detected) ?: return@synchronized 0
            if (detected != Profile.V412) return@synchronized id
            val expected = names412[legacyRole] ?: return@synchronized 0
            if (runCatching {
                    resources.getResourcePackageName(id) == DouyinModule.TARGET &&
                        resources.getResourceTypeName(id) == "id" && resources.getResourceEntryName(id) == expected
                }.getOrDefault(false)) id else 0
        }
    }

    fun describe(resources: Resources): String = synchronized(profiles) {
        val detected = profile(resources)
        val resolved = when (detected) {
            Profile.V413 -> ids413.size
            Profile.V417 -> ids417.size
            Profile.UNKNOWN -> 0
            else -> roles.size
        }
        "host resources profile=${detected.label} resolved=$resolved/${if (detected == Profile.V413) ids413.size else if (detected == Profile.V417) ids417.size else roles.size}"
    }
}

internal fun View.hostId(name: String): Int = HostResources.id(resources, name)

/** Resolved once for the host APK; hot draw/scan paths use integer fields. */
internal class HostResourceIds(resources: Resources) {
    val authorAvatarRoot = HostResources.id(resources, "i8+")
    val authorDailyRing = HostResources.id(resources, "jcp")
    val authorAvatar = HostResources.id(resources, "user_avatar")
    val authorLiveAvatar = HostResources.id(resources, "avatar_live_layout")
    val feedListenEntry = HostResources.id(resources, "p38")
    val feedListenLabel = HostResources.id(resources, "p4d")
    val suggestionRow = HostResources.id(resources, "csw")
    val suggestionHost = HostResources.id(resources, "cmv")
    val collectionRow = HostResources.id(resources, "fiw")
    val feedSeek = HostResources.id(resources, "weu")
    val feedForeground = HostResources.id(resources, "i6")
    val bottomSpace = HostResources.id(resources, "bottom_space")
    val bottomContainer = HostResources.id(resources, "a9=")
    val experienceHeader = HostResources.id(resources, "bi8")
    val bottomBackdrop = HostResources.id(resources, "cfd")
    val bottomControls = HostResources.id(resources, "cu9")
    val grouponCoupon = HostResources.id(resources, "dfi")
    val collect = HostResources.id(resources, "d_k")
    val grouponPage = HostResources.id(resources, "egf")
    val mallPage = HostResources.id(resources, "ekx")
    val comment = HostResources.id(resources, "comment_container")
    val like = HostResources.id(resources, "gv8")
    val commentAction = HostResources.id(resources, "comment_action")
    val commentPanel = HostResources.id(resources, "comment_panel")
    val commentHeader = HostResources.id(resources, "comment_header")
    val commentSheet = HostResources.id(resources, "comment_sheet_413")
    val commentComposer = HostResources.id(resources, "comment_composer_413")
    val commentComposerEdit = HostResources.id(resources, "comment_composer_edit_413")
    val commentComposerField = HostResources.id(resources, "comment_composer_field_413")
    val letterboxContainer = HostResources.id(resources, "i=d")
    val letterboxImage = HostResources.id(resources, "i=t")
    val articleLeftMask = HostResources.id(resources, "i+i")
    val articleRightMask = HostResources.id(resources, "i+o")
    val articleTopBar = HostResources.id(resources, "i+q")
    val grouponHost = HostResources.id(resources, "jww")
    val grouponViewport413 = HostResources.id(resources, "groupon_viewport_413")
    val grouponFragment413 = HostResources.id(resources, "groupon_fragment_413")
    val topChannels = HostResources.id(resources, "lt3")
    val photoScale = HostResources.id(resources, "mht")
    val liveImage1 = HostResources.id(resources, "oj_")
    val liveImage2 = HostResources.id(resources, "okd")
    val inboxHost = HostResources.id(resources, "p0a")
    val inboxHost413 = HostResources.id(resources, "inbox_host_413")
    val liveCaption = HostResources.id(resources, "p_l")
    val photoImage = HostResources.id(resources, "qdq")
    val bottomDivider = HostResources.id(resources, "ro0")
    val chatEdit = HostResources.id(resources, "msg_et")
    val chatInput = HostResources.id(resources, "mxl")
    val chatBottom = HostResources.id(resources, "mwq")
    val chatPanel = HostResources.id(resources, "uj8")
    val share = HostResources.id(resources, "share_action")
    val feedImage = HostResources.id(resources, "x5b")
    val mallHost = HostResources.id(resources, "yaq")
    /**
     * The feed caption (文案). Its entry name is not obfuscated across these releases, so it
     * resolves by name once here rather than through the per-version role tables.
     */
    val videoDesc = runCatching {
        resources.getIdentifier("desc", "id", DouyinModule.TARGET)
    }.getOrDefault(0)
    val bottomLabel = HostResources.id(resources, "0p0")
    val dockDestination = HostResources.id(resources, "1os")
    val dockDestination413 = HostResources.id(resources, "dock_destination_413")
    val bottomTabLine413 = HostResources.id(resources, "bottom_tab_line_413")
    val profileMainList413 = HostResources.id(resources, "profile_main_list_413")
    val unreadBadge = HostResources.id(resources, "1o6")
    val topIcon = HostResources.id(resources, "2sx")
    val topLeftHost = HostResources.id(resources, "2t-")
    val topRightHost = HostResources.id(resources, "2vg")
    val topContainer = HostResources.id(resources, "2wc")
    val topLabel = HostResources.id(resources, "5e1")
    val bottomMask = HostResources.id(resources, "5_6")
    val topDecoration = HostResources.id(resources, "6n8")
    val topIndicator = HostResources.id(resources, "6r7")
    val topChannelOverflow413 = HostResources.id(resources, "top_channel_overflow_413")
    val feedPagerParent = HostResources.id(resources, "6tb")
    val homeFeedPager = HostResources.id(resources, "home_feed_pager")
    val followButton = HostResources.id(resources, "follow_button")
    val musicEntry = HostResources.id(resources, "music_entry")
    val musicCover = HostResources.id(resources, "music_cover")
    val musicEntryFrame = HostResources.id(resources, "music_entry_frame")
    val musicAlternateDisc = HostResources.id(resources, "music_alternate_disc_413")
    val musicAlternateCover = HostResources.id(resources, "music_alternate_cover_413")
}
