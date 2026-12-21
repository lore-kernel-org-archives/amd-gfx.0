Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082D36115763
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 17:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfvO2uDf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9122110F8C5;
	Mon, 21 Dec 2026 17:33:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8E5510F8C7;
 Mon, 21 Dec 2026 17:33:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9076343F4F;
 Mon, 21 Dec 2026 17:33:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD961F000DB;
 Mon, 21 Dec 2026 17:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797874410;
 bh=DHzP7XUfMmGyx/3dH6HPdxj4oTGLUurBlRxPLv0p3Ig=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=nfvO2uDfj9HBMfSKExQXWOuwOv7XsGakkz0n9E2zqecBig21uAle3BZndpWpI2sx+
 ItHJuL9zFhzGeENRa6GygDHuqya68TRk4pm1czBQbDkKvki2Czgq/acp/8OKZnSfpv
 NPCqUvgiQP8zwTnpLzcgpzbtfcQM2fk9Nbgcp2OMbofRKV4ZYWgU3TisdlzUkVLyqt
 MYkJn7H0YfR3xebjKyWoWzwtu7wLTVh9QL54rHAXN+b/dSTUpn4vFz+sBVlaLqSoK5
 g0kfGTQDRdyniKEWpwtQdqq9pkti5kWV8YRdeuuSchz0RhkYS0Wz6MuesMJh13o/oJ
 cyl10XQUleb+w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Imre Kaloz <kaloz@kernel.org>, Alex Deucher <alexander.deucher@amd.com>,
 Sasha Levin <sashal@kernel.org>, christian.koenig@amd.com,
 Xinhui.Pan@amd.com, airlied@gmail.com, daniel@ffwll.ch,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/radeon: add a connector table for the Sun
 XVR-300
Date: Mon, 21 Dec 2026 11:59:21 -0500
Message-ID: <20261221171316.1184659-646-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Imre Kaloz <kaloz@kernel.org>

[ Upstream commit bcbbe483f32513bf732d5ea47238cd1f1f3a9a3d ]

The Sun XVR-300 is a FireMV 2200 PCIe (RV370) board with an
FCode-only Open Firmware ROM and no COMBIOS to parse, so the
generic connector table leaves both DVI-I outputs undetected. Both
XVR-300 SKUs report device ID 5b64 with an ATI subsystem ID rather
than Sun's, so match the OF node name prefix instead. The table
comes from the board's FCode.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# drm/radeon: add a connector table for the Sun XVR-300 (upstream
bcbbe483f3251, in v7.4-rc1), evaluated for v7.3.6

**Verdict: YES.** This is a board-specific connector-table quirk, the
same kind of entry as the Mac G4 Silver table, which went to stable. Its
companion crash fix is already in 7.3.6, which leaves XVR-300 users with
a driver that loads but finds no outputs. The patch applies cleanly and
cannot change behaviour on any other board.

## Phase 1: Commit message
- **1.1 Record:** subsystem `drm/radeon`; verb "add"; it adds a
  hardcoded legacy connector table for one board, the Sun XVR-300.
- **1.2 Record:** two SoBs only: Imre Kaloz (author) and Alex Deucher
  (radeon maintainer, who applied it). There is no Fixes:, Reported-by:,
  Tested-by: or Cc: stable tag.
- **1.3 Record:**
  - The XVR-300 is a FireMV 2200 PCIe (RV370) card. Its option ROM holds
    only FCode, with no COMBIOS for the driver to parse.
  - The generic connector table therefore misses both DVI-I outputs, so
    the card shows nothing.
  - Both XVR-300 SKUs report device ID 5b64 with ATI's subsystem ID, so
    the patch matches on the Open Firmware node name instead.
  - The table was taken from the board's FCode.
- **1.4 Record:** this is not a hidden fix. It is a hardware quirk: a
  board layout the driver cannot discover on its own.

## Phase 2: Diff
- **2.1 Record:** `radeon_combios.c` +51 (the include, one `else if`
  branch, one `case`); `radeon_mode.h` +2/-1 (enum value added at the
  end). Only `radeon_get_legacy_connector_info_from_table()` changes.
  Surgical, one driver.
- **2.2 Record:**
  - **Before:** an XVR-300 without COMBIOS falls through to
    `CT_GENERIC`.
  - **After:** when `of_node_name_prefix(pdev->dev.of_node,
    "SUNW,XVR-300")` matches, it uses `CT_SUN_XVR300`, which defines two
    DVI-I connectors:
    - TMDS1 plus TV DAC on DDC_DVI with HPD1;
    - DVO (sil164) plus primary DAC on DDC_VGA with HPD2.
- **2.3 Record:** category (h), a hardware workaround or connector-table
  quirk.
- **2.4 Record:** the change is obviously contained.
  - `of_node_name_prefix()` returns false for a NULL `of_node` (checked
    in `drivers/of/base.c`), and the `!CONFIG_OF` stub also returns
    false.
  - Every other board takes exactly the old path.
  - The new `case` only runs for the new enum value.
  - The enum is internal to the driver. The value is appended at the
    end, so the existing `connector_table` module-parameter numbering
    does not change.

## Phase 3: Git history
- **3.1 Record:** the selection block dates from 2009–2012 (Glisse,
  Airlie, Deucher). The no-BIOS fallback path is old and present in this
  tree.
- **3.2 Record:** there is no Fixes: tag. The bug is that this board was
  never supported by the connector-table path.
- **3.3 Record:** this is patch 2/2 of "drm/radeon: Sun XVR-300 support
  on sparc64".
  - Patch 1/2 (09155b8932e50, "Read the VRAM VBIOS signature with
    readb()", Cc: stable) fixes an oops on sparc64.
  - That patch is **already in v7.3.6** as de1eab13efef8;
    `radeon_bios.c` uses `readb()` at lines 67/68.
  - Patch 2 is otherwise self-contained.
- **3.4 Record:** Imre Kaloz is a regular contributor of fixes for
  legacy platforms (SGI MIPS, w1, rtc). Applied by the radeon
  maintainer.
- **3.5 Record:** the only dependencies are `of_node_name_prefix()`
  (exported, in `include/linux/of.h`) and the existing helpers. The
  patch can be applied on its own.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` found v2 2/2 at
  `20260927145505.16883-3-kaloz@kernel.org`. v1
  (`20260927105555.8771-*`) and v2 were both posted 2026-09-27.
  - The cover letter says v2 changed only patch 1.
  - The applied version is the latest one.
  - The author tested on a Sun Ultra 45 with an XVR-300.
- **4.2 Record:** sent to Deucher, König, Airlie, Vetter, amd-gfx, dri-
  devel and LKML. Deucher replied "Applied the series."
- **4.3 Record:** there is no bug report. The only review was a sashiko
  bot comment on v1 patch 1, a performance remark that v2 addressed.
  Nobody commented on patch 2.
- **4.4 Record:** the cover letter says patch 1 "is tagged for stable"
  and patch 2 adds the table so "both DVI-I outputs are found", adding
  that "The XVR-300 needs both." The author nominated only patch 1, but
  the series is meant to work as a pair.
- **4.5 Record:** a lore search for `s:XVR-300` returned only the v1/v2
  threads. No stable discussion was found.

## Phase 5: Code semantics
- **5.1 Record:** only `radeon_get_legacy_connector_info_from_table()`
  changes.
- **5.2 Record:** `radeon_setup_enc_conn()` calls it at driver probe, in
  two cases:
  - there is no BIOS and the ASIC is not AVIVO;
  - there is a legacy BIOS and parsing it fails.
- **5.3 Record:** the new case uses the same `combios_setup_i2c_bus`,
  `radeon_add_legacy_encoder` and `radeon_add_legacy_connector` helpers
  as the neighbouring tables.
- **5.4 Record:** reached at probe time on an RV370. `r300_init()` keeps
  going without a BIOS when the ASIC is not AVIVO. PCI ID 0x5b64 is in
  `drm_pciids.h` as CHIP_RV380.
- **5.5 Record:** this follows the same pattern as CT_SAM440EP,
  CT_MAC_G4_SILVER and CT_RN50_POWER.

## Phase 6: Local tree
- **6.1 Record:** the tree is v7.3.6. The code being changed is present,
  and both files are identical to the upstream parent of the commit.
- **6.2 Record:** `git apply --check` applies cleanly.
- **6.3 Record:** the companion oops fix is present; nothing else
  related is.

## Phase 7: Subsystem
- **7.1 Record:** drm/radeon legacy display. Peripheral: it only affects
  sparc64 machines with an XVR-300.
- **7.2 Record:** the driver is mature and in maintenance mode.

## Phase 8: Impact and risk
- **8.1 Record:** affects sparc64 users with an XVR-300 (Ultra 45 and
  similar machines).
- **8.2 Record:** it triggers on every boot on that hardware and needs
  no user action.
- **8.3 Record:** with patch 1 already in 7.3.6, radeon KMS loads on
  sparc64 but finds no outputs on this board, so there is no display.
  Severity is MEDIUM: the hardware does not work, but nothing crashes or
  corrupts data.
- **8.4 Record:** benefit is moderate (the board works) for a small
  group of users. Risk is close to zero: the match is by exact OF node-
  name prefix, and every other board takes the old path unchanged.

## Phase 9: Synthesis
**For backporting:**
- It is a board quirk for a device ID the driver already supports.
- There is direct precedent: cafa59b9011a7 "add connector table for Mac
  G4 Silver" carried Cc: stable.
- The sibling oops fix is already in 7.3.6, so without this patch those
  users still get no display.
- It was tested on real hardware, applied by the maintainer, applies
  cleanly, and cannot affect other systems.

**Against:**
- The author tagged only patch 1 for stable.
- The user base is small.
- It can be read as new hardware support.

**Stable rules checklist:**
1. Obviously correct and tested: PASS
2. Fixes a real bug: PASS (a board with no display)
3. Important issue: borderline, but it falls under the quirk exception
4. Small and contained: PASS (+53/-1)
5. No new features or APIs: PASS (internal enum only)
6. Applies to the local tree: PASS

**Exception category:** hardware quirk (board connector table).

## Verification
- [Phase 1] Read the commit message of upstream bcbbe483f3251 in linux-
  next/master; no Fixes:, Reported-by: or Cc: stable tags.
- [Phase 2] Read the diff: one OF-name branch, one `case`, one enum
  value; `of_node_name_prefix()` is NULL-safe and exported
  (`drivers/of/base.c`).
- [Phase 3] `git blame`: the selection block dates from 2009–2012. The
  sibling 09155b8932e50 is in v7.3.6 as de1eab13efef8 (cherry-picked,
  Cc: stable).
- [Phase 3] cafa59b9011a7 (Mac G4 Silver table) had Cc: stable;
  6a556039e7823 (SAM440ep) did not.
- [Phase 4] `b4 dig -c` found the v2 2/2 message ID. Read the mbox: the
  cover letter, Deucher's "Applied the series", and the author's
  statement about the stable tag.
- [Phase 4] lei search: only the v1/v2 threads plus a sashiko review of
  v1 patch 1, which had no bearing on patch 2.
- [Phase 5] Read `radeon_setup_enc_conn()` and the `r300_init()`/`r100`
  no-BIOS paths; 0x5b64 is in `drm_pciids.h`.
- [Phase 6] `git describe` gives v7.3.6; `git apply --check` is clean;
  `git diff HEAD bcbbe483f3251~1` shows no difference in either file.
- [Phase 6] `git merge-base --is-ancestor`: the commit is in v7.4-rc1.
- UNVERIFIED: I did not build-test this on sparc64, and I have no user
  reports beyond the author's own testing.

**YES**

 drivers/gpu/drm/radeon/radeon_combios.c | 51 +++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_mode.h    |  3 +-
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_combios.c b/drivers/gpu/drm/radeon/radeon_combios.c
index b3e7a747f11e3..096f953c67be2 100644
--- a/drivers/gpu/drm/radeon/radeon_combios.c
+++ b/drivers/gpu/drm/radeon/radeon_combios.c
@@ -25,6 +25,7 @@
  *          Alex Deucher
  */
 
+#include <linux/of.h>
 #include <linux/pci.h>
 
 #include <drm/drm_device.h>
@@ -1512,6 +1513,14 @@ bool radeon_get_legacy_connector_info_from_table(struct drm_device *dev)
 			rdev->mode_info.connector_table = CT_RN50_POWER;
 		else
 #endif
+		if (of_node_name_prefix(rdev->pdev->dev.of_node, "SUNW,XVR-300"))
+			/* FireMV 2200 PCIe with FCode-only ROM, no COMBIOS
+			 * to parse; both XVR-300 SKUs share device ID 5b64
+			 * with an ATI subsystem ID, so match the OF node
+			 * name instead.
+			 */
+			rdev->mode_info.connector_table = CT_SUN_XVR300;
+		else
 			rdev->mode_info.connector_table = CT_GENERIC;
 	}
 
@@ -2187,6 +2196,48 @@ bool radeon_get_legacy_connector_info_from_table(struct drm_device *dev)
 					    CONNECTOR_OBJECT_ID_SVIDEO,
 					    &hpd);
 		break;
+	case CT_SUN_XVR300:
+		DRM_INFO("Connector Table: %d (sun xvr-300)\n",
+			 rdev->mode_info.connector_table);
+		/* DVI-I - internal tmds, tv dac */
+		ddc_i2c = combios_setup_i2c_bus(rdev, DDC_DVI, 0, 0);
+		hpd.hpd = RADEON_HPD_1;
+		radeon_add_legacy_encoder(dev,
+					  radeon_get_encoder_enum(dev,
+								ATOM_DEVICE_DFP1_SUPPORT,
+								0),
+					  ATOM_DEVICE_DFP1_SUPPORT);
+		radeon_add_legacy_encoder(dev,
+					  radeon_get_encoder_enum(dev,
+								ATOM_DEVICE_CRT2_SUPPORT,
+								2),
+					  ATOM_DEVICE_CRT2_SUPPORT);
+		radeon_add_legacy_connector(dev, 0,
+					    ATOM_DEVICE_DFP1_SUPPORT |
+					    ATOM_DEVICE_CRT2_SUPPORT,
+					    DRM_MODE_CONNECTOR_DVII, &ddc_i2c,
+					    CONNECTOR_OBJECT_ID_SINGLE_LINK_DVI_I,
+					    &hpd);
+		/* DVI-I - sil164 dvo, primary dac */
+		ddc_i2c = combios_setup_i2c_bus(rdev, DDC_VGA, 0, 0);
+		hpd.hpd = RADEON_HPD_2;
+		radeon_add_legacy_encoder(dev,
+					  radeon_get_encoder_enum(dev,
+								ATOM_DEVICE_DFP2_SUPPORT,
+								0),
+					  ATOM_DEVICE_DFP2_SUPPORT);
+		radeon_add_legacy_encoder(dev,
+					  radeon_get_encoder_enum(dev,
+								ATOM_DEVICE_CRT1_SUPPORT,
+								1),
+					  ATOM_DEVICE_CRT1_SUPPORT);
+		radeon_add_legacy_connector(dev, 1,
+					    ATOM_DEVICE_DFP2_SUPPORT |
+					    ATOM_DEVICE_CRT1_SUPPORT,
+					    DRM_MODE_CONNECTOR_DVII, &ddc_i2c,
+					    CONNECTOR_OBJECT_ID_SINGLE_LINK_DVI_I,
+					    &hpd);
+		break;
 	default:
 		DRM_INFO("Connector table: %d (invalid)\n",
 			 rdev->mode_info.connector_table);
diff --git a/drivers/gpu/drm/radeon/radeon_mode.h b/drivers/gpu/drm/radeon/radeon_mode.h
index 031a3bf6fe0a4..6a16d821915d2 100644
--- a/drivers/gpu/drm/radeon/radeon_mode.h
+++ b/drivers/gpu/drm/radeon/radeon_mode.h
@@ -226,7 +226,8 @@ enum radeon_connector_table {
 	CT_MAC_X800,
 	CT_MAC_G5_9600,
 	CT_SAM440EP,
-	CT_MAC_G4_SILVER
+	CT_MAC_G4_SILVER,
+	CT_SUN_XVR300
 };
 
 enum radeon_dvo_chip {
-- 
2.53.0

