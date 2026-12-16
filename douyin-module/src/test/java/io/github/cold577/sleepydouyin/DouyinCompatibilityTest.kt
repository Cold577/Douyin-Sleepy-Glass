package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class DouyinCompatibilityTest {
    @Test fun numericPatchVersionsAreEligibleAcrossAllKnownFamilies() {
        for (version in listOf("41.0.1", "41.1.2", "41.2.5", "41.3.1", "41.3.0.1", "41.3")) {
            assertTrue(version, DouyinCompatibility.supports(version))
        }
        for (version in listOf(null, "40.3.0", "41.4.0", "41.30.0", "42.0.0", "41.3.0-beta", "41.3.")) {
            assertFalse(version, DouyinCompatibility.supports(version))
        }
    }

    @Test fun reuseRequiresTheSameResourceFamilyOrTheExisting413Alias() {
        assertTrue(DouyinCompatibility.canReuseProfile("41.0.2", "41.0.0"))
        assertTrue(DouyinCompatibility.canReuseProfile("41.1.1", "41.1.0"))
        assertTrue(DouyinCompatibility.canReuseProfile("41.2.2", "41.2.0"))
        assertTrue(DouyinCompatibility.canReuseProfile("41.3.2", "41.3.0"))
        assertTrue(DouyinCompatibility.canReuseProfile("41.3.1", "41.2.0"))
        assertFalse(DouyinCompatibility.canReuseProfile("41.2.1", "41.3.0"))
        assertFalse(DouyinCompatibility.canReuseProfile("41.3.1", "41.0.0"))
        assertFalse(DouyinCompatibility.canReuseProfile("41.3.0", null))
        assertFalse(DouyinCompatibility.canReuseProfile("41.4.0", "41.3.0"))
    }

    @Test fun unknownResourcesOnlyEnableBottomLayoutOnEligibleHomeActivities() {
        val mapped = DouyinCompatibility.AttachMode.Mapped
        val bottom = DouyinCompatibility.AttachMode.BottomLayout
        val native = DouyinCompatibility.AttachMode.Native
        assertEquals(mapped, DouyinCompatibility.attachmentMode("41.2.1", matchedProfile = true, homeActivity = true))
        assertEquals(bottom, DouyinCompatibility.attachmentMode("41.3.0", matchedProfile = false, homeActivity = true))
        assertEquals(native, DouyinCompatibility.attachmentMode("41.3.0", matchedProfile = false, homeActivity = false))
        assertEquals(native, DouyinCompatibility.attachmentMode("41.4.0", matchedProfile = true, homeActivity = true))
    }

    @Test fun structureFallbackRejectsAnIncompleteOrAmbiguousTabSet() {
        assertTrue(HostDockBinding.matchesBottomLabels(listOf("首页", "朋友", "消息", "我")))
        assertTrue(HostDockBinding.matchesBottomLabels(listOf("首页", "商城", "我")))
        assertFalse(HostDockBinding.matchesBottomLabels(listOf("首页", "推荐", "我")))
        assertFalse(HostDockBinding.matchesBottomLabels(listOf("首页", "消息", "消息", "我")))
        assertFalse(HostDockBinding.matchesBottomLabels(listOf("商城", "朋友", "我")))
        assertFalse(HostDockBinding.matchesBottomLabels(listOf("首页", "朋友")))
    }
}
