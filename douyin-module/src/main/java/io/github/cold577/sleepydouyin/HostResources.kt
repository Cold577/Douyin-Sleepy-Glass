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
        UNKNOWN(null, "unrecognized resource table")
    }
    private data class RoleIds(val v410: Int, val v411: Int, val v412: Int) {
        fun forProfile(profile: Profile): Int = when (profile) {
            Profile.V410 -> v410
            Profile.V411 -> v411
            Profile.V412 -> v412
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
    private val anchors = mapOf(
        Profile.V410 to listOf(0x7f0a5059 to "lt3", 0x7f0abca6 to "2wc", 0x7f0accda to "5e1"),
        Profile.V411 to listOf(0x7f0a4ffe to "lrp", 0x7f0abbf8 to "2rx", 0x7f0acc14 to "4+3"),
        Profile.V412 to listOf(0x7f0a4f73 to "ln_", 0x7f0abaec to "2la", 0x7f0acaf1 to "46z"),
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

    fun ids(resources: Resources): HostResourceIds = synchronized(profiles) {
        tables.getOrPut(resources) { HostResourceIds(resources) }
    }

    fun id(resources: Resources, roleKey: String): Int = synchronized(profiles) {
        roles[roleKey]?.forProfile(profile(resources)) ?: 0
    }

    fun describe(resources: Resources): String = synchronized(profiles) {
        val detected = profile(resources)
        "host resources profile=${detected.label} resolved=${if (detected == Profile.UNKNOWN) 0 else roles.size}/${roles.size}"
    }
}

internal fun View.hostId(name: String): Int = HostResources.id(resources, name)

/** Resolved once for the host APK; hot draw/scan paths use integer fields. */
internal class HostResourceIds(resources: Resources) {
    val authorAvatarRoot = HostResources.id(resources, "i8+")
    val authorDailyRing = HostResources.id(resources, "jcp")
    val authorAvatar = HostResources.id(resources, "user_avatar")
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
    val letterboxContainer = HostResources.id(resources, "i=d")
    val letterboxImage = HostResources.id(resources, "i=t")
    val articleLeftMask = HostResources.id(resources, "i+i")
    val articleRightMask = HostResources.id(resources, "i+o")
    val articleTopBar = HostResources.id(resources, "i+q")
    val grouponHost = HostResources.id(resources, "jww")
    val topChannels = HostResources.id(resources, "lt3")
    val photoScale = HostResources.id(resources, "mht")
    val liveImage1 = HostResources.id(resources, "oj_")
    val liveImage2 = HostResources.id(resources, "okd")
    val inboxHost = HostResources.id(resources, "p0a")
    val liveCaption = HostResources.id(resources, "p_l")
    val photoImage = HostResources.id(resources, "qdq")
    val bottomDivider = HostResources.id(resources, "ro0")
    val chatEdit = HostResources.id(resources, "msg_et")
    val chatInput = HostResources.id(resources, "mxl")
    val chatBottom = HostResources.id(resources, "mwq")
    val chatPanel = HostResources.id(resources, "uj8")
    val share = HostResources.id(resources, "share_container")
    val feedImage = HostResources.id(resources, "x5b")
    val mallHost = HostResources.id(resources, "yaq")
    val bottomLabel = HostResources.id(resources, "0p0")
    val dockDestination = HostResources.id(resources, "1os")
    val unreadBadge = HostResources.id(resources, "1o6")
    val topIcon = HostResources.id(resources, "2sx")
    val topLeftHost = HostResources.id(resources, "2t-")
    val topRightHost = HostResources.id(resources, "2vg")
    val topContainer = HostResources.id(resources, "2wc")
    val topLabel = HostResources.id(resources, "5e1")
    val bottomMask = HostResources.id(resources, "5_6")
    val topDecoration = HostResources.id(resources, "6n8")
    val topIndicator = HostResources.id(resources, "6r7")
    val feedPagerParent = HostResources.id(resources, "6tb")
}
