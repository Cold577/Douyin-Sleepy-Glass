package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class ShareSheetAppearanceTest {
    @Test
    fun shareComposerMustBeAnEditorBandBelowContacts() {
        assertTrue(isShareComposerBand(400, 116, 400, 354, 332, 1f))
        assertFalse(isShareComposerBand(400, 116, 400, 300, 332, 1f))
        assertFalse(isShareComposerBand(400, 320, 400, 354, 332, 1f))
        assertFalse(isShareComposerBand(180, 116, 400, 354, 332, 1f))
    }

    private val contacts = ShareRowBand(100, 190, ShareRowRole.CONTACTS)
    private val actions = ShareRowBand(200, 280, ShareRowRole.ACTIONS)

    @Test
    fun onlyRecognizesBottomSheetSizedPortraitContent() {
        assertTrue(isPortraitShareSheet(390, 300, 400, 900))
        assertFalse(isPortraitShareSheet(390, 860, 400, 900))
        assertFalse(isPortraitShareSheet(280, 300, 400, 900))
        assertFalse(isPortraitShareSheet(390, 300, 900, 400))
        assertFalse(isPortraitShareSheet(0, 0, 0, 0))
    }

    @Test
    fun verifiedRowsWinOverUnrelatedRowsAndTraversalOrder() {
        val unrelated = ShareRowBand(0, 80, ShareRowRole.OTHER)
        assertEquals(2 to 0, chooseShareRows(listOf(actions, unrelated, contacts), false))
        assertNull(chooseShareRows(listOf(actions.copy(top = 170), contacts), true))
    }

    @Test
    fun knownDialogsCanUseOneUnambiguousHorizontalRow() {
        val unrecognizedActions = actions.copy(role = ShareRowRole.OTHER)
        assertEquals(0 to 1, chooseShareRows(listOf(contacts, unrecognizedActions), true))
        assertNull(chooseShareRows(listOf(contacts, unrecognizedActions), false))
        assertNull(chooseShareRows(listOf(contacts, unrecognizedActions, unrecognizedActions.copy(top = 300, bottom = 370)), true))
        assertNull(chooseShareRows(listOf(contacts.copy(role = ShareRowRole.OTHER), unrecognizedActions), true))
    }

    @Test
    fun replacementContactRowMustPrecedeTheFirstKnownActionRow() {
        val unrecognizedContacts = contacts.copy(role = ShareRowRole.OTHER)
        val laterActions = actions.copy(top = 300, bottom = 380)
        assertEquals(1 to 2, chooseShareRows(listOf(laterActions, unrecognizedContacts, actions), true))
        assertNull(chooseShareRows(listOf(actions, unrecognizedContacts.copy(top = 290, bottom = 400)), true))
    }

    @Test
    fun twoUnknownRowsNeedTheVerifiedContactDividerBetweenThem() {
        val rows = listOf(contacts.copy(role = ShareRowRole.OTHER), actions.copy(role = ShareRowRole.OTHER))
        assertEquals(0 to 1, chooseShareRows(rows, true, contactDividerY = 195))
        assertNull(chooseShareRows(rows, false, contactDividerY = 195))
        assertNull(chooseShareRows(rows, true, contactDividerY = 100))
        assertNull(chooseShareRows(rows, true))
    }

    @Test
    fun scrollContentStartsInsideTheGroupWithoutReducingNativePadding() {
        assertEquals(18, shareGroupPadding(0, 12, 6))
        assertEquals(18, shareGroupPadding(14, 12, 6))
        assertEquals(24, shareGroupPadding(24, 12, 6))
    }

    @Test
    fun shareMaterialUsesCommentSettingsAndRespectsTranslucentOnly() {
        val settings = mapOf("comment_finish" to "frosted", "comment_blur" to "14", "comment_opacity" to "45")
        val frosted = ShareSheetMaterial.from(settings)
        assertEquals(ShareSheetMaterial(CommentFinish.Frosted, .45f, 14), frosted)
        assertTrue(frosted.tint(true, false).ushr(24) > frosted.tint(true, true).ushr(24))
        val translucent = ShareSheetMaterial.from(settings + ("render_translucent_only" to "true"))
        assertEquals(CommentFinish.Translucent, translucent.finish)
        assertEquals(translucent.tint(true, false), translucent.tint(true, true))
        val opaque = ShareSheetMaterial.from(settings + ("comment_finish" to "opaque") + ("render_translucent_only" to "true"))
        assertEquals(CommentFinish.Opaque, opaque.finish)
        assertEquals(255, opaque.tint(false, false).ushr(24))
        assertEquals(CommentFinish.Liquid, ShareSheetMaterial.from(settings + ("comment_finish" to "liquid")).finish)
    }

    @Test
    fun successfulReadsScheduleAnotherFrameAndMissingFramesBackOff() {
        assertEquals(42L, shareSampleDelay(0L, 0))
        assertEquals(32L, shareSampleDelay(10L, 0))
        assertEquals(0L, shareSampleDelay(80L, 0))
        assertEquals(84L, shareSampleDelay(10L, 1))
        assertEquals(168L, shareSampleDelay(10L, 2))
        assertEquals(500L, shareSampleDelay(10L, 5))
    }

    @Test
    fun fixedShareTintsApplyEvenWhenVideoIsSampled() {
        val liquid = ShareSheetMaterial(CommentFinish.Liquid, .30f, 9)
        val light = GlassColorChoice.from(mapOf("material_mode" to "light"))
        val dark = GlassColorChoice.from(mapOf("material_mode" to "dark"))
        val custom = GlassColorChoice.from(mapOf("material_mode" to "custom", LayoutOptions.GLASS_TINT_COLOR to "3569AF"))
        assertFalse(light.isDark { true })
        assertTrue(dark.isDark { false })
        assertEquals(0xf8f8f8, liquid.tint(false, true, light) and 0xffffff)
        assertEquals(0x000000, liquid.tint(true, true, dark) and 0xffffff)
        assertEquals(0x3569af, liquid.tint(false, true, custom) and 0xffffff)
        assertTrue(liquid.tint(true, true, dark).ushr(24) > liquid.tint(false, true, light).ushr(24))
    }

    @Test
    fun shareContrastChangesNeutralLabelsWithoutTintingColoredBadges() {
        assertTrue(requireNotNull(shareNeutralLightness(0xff212121.toInt(), dark = true)) > 80f)
        assertTrue(requireNotNull(shareNeutralLightness(0xfffafafa.toInt(), dark = false)) < 20f)
        assertNull(shareNeutralLightness(0xfffafafa.toInt(), dark = true))
        assertNull(shareNeutralLightness(0xfffe2c55.toInt(), dark = true))
        assertNull(shareNeutralLightness(0xfffe2c55.toInt(), dark = false))
    }

    @Test
    fun darkShareChipsKeepKnownDarkIconsOnAHigherContrastFill() {
        assertEquals(0xffa4a4ab.toInt(), shareActionChipTone(0xff202028.toInt()))
        assertEquals(0xff424249.toInt(), shareActionChipTone(0xffefeff2.toInt()))
        assertEquals(0xff9999a2.toInt(), shareActionChipTone(null))
    }

    @Test
    fun commentShareUsesOnlyTheSheetSizedCarrierAndNotTheFullWindow() {
        assertTrue(isShareCarrierBand(320, 780, 310, 800, 32, 56))
        assertFalse(isShareCarrierBand(320, 780, 0, 800, 32, 56))
        assertFalse(isShareCarrierBand(320, 780, 310, 900, 32, 56))
        assertFalse(isShareCarrierBand(320, 780, 310, 765, 32, 56))
    }

    @Test
    fun commentShareFaceMatchesTheLiveFullSizeShellButNotTheScrollAndCards() {
        assertTrue(isCommentShareFaceBand(1280, 1064, 2744, 1280, 1064, 2744, 21))
        assertTrue(isCommentShareFaceBand(1280, 1064, 2744, 1280, 1060, 2748, 21))
        assertFalse(isCommentShareFaceBand(1280, 1064, 2744, 1280, 140, 2744, 21))
        assertFalse(isCommentShareFaceBand(1280, 1064, 2744, 1280, 1120, 2744, 21))
        assertFalse(isCommentShareFaceBand(1280, 1064, 2744, 1168, 1064, 2744, 21))
    }

    @Test
    fun commentShareDrawableFallbackDoesNotIncludeReportOrDailyShare() {
        assertTrue(isCommentShareGlyphLabel("复制该评论"))
        assertTrue(isCommentShareGlyphLabel(" 作品回复 "))
        assertFalse(isCommentShareGlyphLabel("举报"))
        assertFalse(isCommentShareGlyphLabel("转发评论到日常"))
    }
}
