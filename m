Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B99606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 19:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YDQfGzsY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52E3810EBED;
	Tue, 29 Dec 2026 19:19:52 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010031.outbound.protection.outlook.com [52.101.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94DBF10EBED
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 19:19:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wAYNPSXUnZPA6yzgdYd2BeTJ61ST90jlm+pFuIEmhIDEaki5Fnd15EAtTbyOpem6+n8qkKpq/9k5d+1gjfKbWIxyOME+xQWCzV8m+SQbT9KU2vY80OvsEOluacIIS3LzbD0uuwxsZWQ6Kjk4MvCFWle3bzltnmeHmZkI7Rj2budEZ6aOq3XXWjqNWCqW7Fd39+x7fETbmlmaI7n1M7W7m3fKfQ0pWVtIE7SZJk1VamQO0pz9yumJLCaD5cxp8hLyfaUOHXNw0bGw7jucodLvezZ0FTdhUzlvjgax7AwDI+EFhtRmxH4wFmX83StazKOoHvd1cSsk0He9iv9Vg5kcYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0jpCSTWlmCHx6eAqx58XZ9SCVOjiFws4/oN0VyPOd18=;
 b=KLVaYe/d2Iy6LGQlg15UGgBPksBAWWcUJM02W40RgmbNbgcxTaOCkB2hTy/bfNeezR7RtD0BhN/zghn8odqPxVC7Bh1CqWzhrom6Y/GR2ya4BK93O3NSSBERovRBPRNxylpSZbEXAxDYyDxEXsKW0cXFuLK2Q1hDjT1AlyHTDOXD04Y3vQuHL33CA4IiLLzBMTMzXwo71QwYo+ZuAnGYCuFk9/aKg8nuGtx2OTXTE5sOuguEJtOKGL8OC9Kym4t7mCEHCPCYt+VpnwvxVq5sFb0j+YELOrbdJsOw4w6xDlCcOVcxIcVvkN2mj5vcxHl6FUFOcPYJCj8M+PkONUHwkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0jpCSTWlmCHx6eAqx58XZ9SCVOjiFws4/oN0VyPOd18=;
 b=YDQfGzsYDzPFpsHZFNGbvVy4aMfXNQtAFt+VzDCwWoY5rmAfJ+VCud4S68CqtvxURA6c4Z14dDRnH00ZbHWSI7uuTDJ9PWhXy3hpSd+HmNzkPe9bB6ru6oAGdHg9plfdXaCNlhdPfUXCJx+bCh2EPihpH03HHJavEJiq+lF4Gkw=
Received: from CH0PR13CA0051.namprd13.prod.outlook.com (2603:10b6:610:b2::26)
 by SA3PR12MB368938.namprd12.prod.outlook.com (2603:10b6:806:531::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 19:17:31 +0000
Received: from BL6PEPF0006C3DB.namprd02.prod.outlook.com
 (2603:10b6:610:b2:cafe::20) by CH0PR13CA0051.outlook.office365.com
 (2603:10b6:610:b2::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.4 via Frontend Transport; Tue, 29
 Dec 2026 19:17:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL6PEPF0006C3DB.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 19:17:30 +0000
Received: from jzuo.laptop (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 13:17:29 -0600
From: Fangzhi Zuo <jerry.zuo@amd.com>
To: <amd-gfx@lists.freedesktop.org>, Richard Lane <richardlanedev@gmail.com>
CC: Alex Deucher <alexander.deucher@amd.com>, Harry Wentland
 <harry.wentland@amd.com>, Fangzhi Zuo <jerry.zuo@amd.com>
Subject: [PATCH] drm/amd/display: Move iMac secondary tile unlock into the
 link service
Date: Tue, 29 Dec 2026 14:22:45 -0500
Message-ID: <20261229192245.12407-1-jerry.zuo@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DB:EE_|SA3PR12MB368938:EE_
X-MS-Office365-Filtering-Correlation-Id: e4ea7914-37fa-407f-d9c5-08df65e0625e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|261009220027099003|261009221227099003|261009223027099003|261009223327099003|261009221727099003|6133799003|3023799007|18002099003|261102130727099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Q6XmXzFzCVtN01woMFgFi3rz4xnvu16Q+68HnP/KaupWNs0pz3wmmQn61R3azVvNs8el04tdKgWM9tEAYkFCHm/NUDFTQxfi4wqbwU3HUOiTnKp4W/mPbaF5CxZchtiQwXnTM8Cbp/OdRaRglWJBRt5XAOidXikyUR95GV1MdrueJkzqu57hivbu5CC8Rc4i1Kxogs6Ia+a/HEdmN7rPbbjeVG/+Z9yXojC5tJ4SVxdUVbxZs1Y/XWAfd4HUcGIIGhNXzGHWLuD60RHTowHfIrvst7GaG7skDaarQfQL83BcIYqR81rjA+hLBYcNC8NjYqBrRhulR6mG0DmYfjHDb2sP2G+C20H+GiFO2PLYGZTfMLWwl4PKuxvdOTMM/UG5+t/Fe1B0thP/xjEx50djU4nx31Oy7ym5L3tbfTb9gD/aAqSaykzy8qQIB56ochKrf3c+I+PdXLrp24IrdJwILj+bknWeklAnl0cvj6YaFMGo6lvs5ppDTjY0OeoI1ham2s2H4xAlTb7OFfmxtkiDQiM/gdCLC7wdQ2BWGXbcYHSmmGxZmxM4EswCzKU5RmTWCrzwjqCyGq0FesODQVnRYUWS0DdEu0d2cE3RVhM41ce6fhg2YP31p7Hhm6Ce5RfaA1EImVUEFANjSA7ppY+aBdY6E/bvLwTLfKIy9nl1KJ45EUug2X1ll39jJeixM5+HzzrlIhyuN8IrJhHxK4+P8w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(261009220027099003)(261009221227099003)(261009223027099003)(261009223327099003)(261009221727099003)(6133799003)(3023799007)(18002099003)(261102130727099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lAtEiDCVr9eFlTdipfCpTyBLdIBwoyZ/+DvWWCo4Dwa8zDOZs0AAJduHxpTvmd8ykw51qjPEn68ZhuQUJYOrA9ZDegL7R9Ar4DLdI6k2qMd+ng4E47/mwTl7YOEAvvzXIBpAQaCFqWYzstcVn+hanTf6KJo+ijLfS1ZwAfzb9ou+met1HDwStDzfjIWMa7mrEOwV5Aop3VMxLFEfU07p+Wti5wKb9E1VSAgzPA8+9z5LuTos5JwNXA3ZXEsTxLMIjM+76kTUP+b6VgcMzZP89vm0JCwKKg0+2IV/TuHiSZL1f7vcgPLTDUANjZ+CsrlRIdCxJcsGmzmaYxIk4DuzcITdHEj1cDGqIpzxAD9fJ1i0elPvlv1Sbstkrs0yWpPruEjzZ+VmhNMNqIrBdSN4sRqdjC2KpWent5exdzTG/8yP5RoBg/bJ135I9YSjZX/v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 19:17:30.6900 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4ea7914-37fa-407f-d9c5-08df65e0625e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB368938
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit ce7a11ca83c5 ("drm/amd/display: unlock secondary tile on Apple
4K/5K iMac panels") spreads the iMac TCON handling across layers:

- amdgpu_dm writes DPCD through the link-internal core_link_write_dpcd()
  and owns the 0x310/0x10A/0x4F1 unlatch sequence.
- apply_edid_quirks() sets dc_link::apple_imac_peer, a new public field,
  on another link and pairs the links by link_index ^ 1, which relies on
  the BIOS connector order.
- link_detect_connection_type() reports the secondary link as connected
  while its HPD is low, and writes to the eDP link's AUX while probing.
- dm_helpers_read_local_edid() writes DPCD for any DMI product starting
  with "iMac".

Use the existing quirk mechanisms and keep the DPCD sequence in the link
service:

- apply_edid_quirks() only sets the sink's existing
  panel_patch.embedded_tiled_slave flag.
- The DMI quirk table matches the affected iMac models exactly and sets
  dc_config.support_embedded_tiled_panel, like support_edp0_on_dp1.
- link_edp_panel_control.c enables and disables the secondary tile and
  keeps the DCE < 12 limit in one helper.
  Enabling retries once and waits 100 ms for the tile.
  Disabling resets the secondary tile before the eDP link, checks every AUX
  transfer and only clears the ASSR bit of DPCD 0x10A.
- The tile is enabled before the first eDP EDID read when the platform
  quirk is set, on eDP resume and after the eDP link is enabled.
  Detection no longer forces the connection type; the secondary link
  is found through its HPD.
- dpcd_set_source_specific_data() writes the Boot Camp source table to
  links whose sink has the quirk.
- dm_suspend() calls the new dc_link_disable_secondary_tile().
- dc_link::apple_imac_peer is removed.

Add KUnit tests for the panel IDs and the new DMI quirk reset.

Fixes: ce7a11ca83c5 ("drm/amd/display: unlock secondary tile on Apple 4K/5K iMac panels")
Cc: Richard Lane <richardlanedev@gmail.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 25 ++----
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  7 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 22 +----
 .../amd/display/amdgpu_dm/amdgpu_dm_quirks.c  | 57 ++++++++++++-
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 31 +++++++
 .../amdgpu_dm/tests/amdgpu_dm_quirks_test.c   | 19 +++++
 .../drm/amd/display/dc/core/dc_link_exports.c |  5 ++
 drivers/gpu/drm/amd/display/dc/dc.h           |  5 +-
 .../gpu/drm/amd/display/dc/inc/link_service.h |  1 +
 .../drm/amd/display/dc/link/link_detection.c  | 12 +--
 .../drm/amd/display/dc/link/link_dpms_v1.c    |  4 +
 .../drm/amd/display/dc/link/link_factory.c    |  1 +
 .../dc/link/protocols/link_dp_capability.c    |  3 +-
 .../link/protocols/link_edp_panel_control.c   | 81 +++++++++++++++++++
 .../link/protocols/link_edp_panel_control.h   |  3 +
 15 files changed, 232 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 5d1b199d6a97..6e548da28653 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -735,6 +735,8 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)
 	retrieve_dmi_info(&adev->dm);
 	if (adev->dm.edp0_on_dp1_quirk)
 		init_data.flags.support_edp0_on_dp1 = true;
+	if (adev->dm.embedded_tiled_panel_quirk)
+		init_data.flags.support_embedded_tiled_panel = true;
 
 	if (adev->dm.bb_from_dmub)
 		init_data.bb_from_dmub = adev->dm.bb_from_dmub;
@@ -1707,23 +1709,6 @@ STATIC_IFN_KUNIT void dm_destroy_cached_state(struct amdgpu_device *adev)
 }
 EXPORT_IF_KUNIT(dm_destroy_cached_state);
 
-static void amdgpu_dm_apple_imac_unlatch(struct dc *dc)
-{
-	const u8 zeros[3] = { 0 };
-
-	for (int i = 0; i < dc->link_count; i++) {
-		struct dc_link *link = dc->links[i];
-
-		if (link->apple_imac_peer) {
-			core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION, zeros, 3);
-			core_link_write_dpcd(link, DP_EDP_CONFIGURATION_SET, zeros, 1);
-			core_link_write_dpcd(link, 0x4F1, zeros, 1);
-			core_link_write_dpcd(link->apple_imac_peer, 0x4F1, zeros, 1);
-			break;
-		}
-	}
-}
-
 static int dm_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -1799,7 +1784,11 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_dm_hpd_rx_irq_work_suspend(dm);
 
-	amdgpu_dm_apple_imac_unlatch(dm->dc);
+	for (unsigned int i = 0; i < dm->dc->link_count; i++) {
+		if (!dc_link_disable_secondary_tile(dc_get_link_at_index(dm->dc, i)))
+			drm_dbg_kms(adev_to_drm(adev),
+				    "Failed to disable secondary tile on link %u\n", i);
+	}
 
 	dc_set_power_state(dm->dc, DC_ACPI_CM_POWER_STATE_D3);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc45a..de546136339a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -744,6 +744,13 @@ struct amdgpu_display_manager {
 	 */
 	bool edp0_on_dp1_quirk;
 
+	/**
+	 * @embedded_tiled_panel_quirk:
+	 *
+	 * quirk for platforms with an embedded 2x1 tiled eDP panel.
+	 */
+	bool embedded_tiled_panel_quirk;
+
 	/**
 	 * @dpia_aux_lock:
 	 *
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index f74d441939dc..df1297b7c110 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -29,7 +29,6 @@
 #include <linux/string.h>
 #include <linux/acpi.h>
 #include <linux/i2c.h>
-#include <linux/dmi.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_probe_helper.h>
@@ -181,10 +180,8 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 		edid_caps->panel_patch.force_freesync_min_hz = 60;
 		break;
 	/*
-	 * Workaround for Apple 21.5" 4K and 27" 5K iMac 2x1 tiled panels
-	 * (eDP root + secondary DP). Point secondary->apple_imac_peer to root
-	 * so detection/suspend can latch/unlatch the TCON via DPCD; match both
-	 * single/tiled IDs and gate on eDP so only root sets the peer.
+	 * Apple 21.5" 4K and 27" 5K iMac 2x1 tiled panels (eDP root + DP
+	 * secondary tile); DC enables and resets the secondary tile.
 	 * IDs (Single/Tiled): iMac15,1 (AE01/02), iMac17,1 (AE05/06),
 	 * iMac18,3 (AE11/12), iMac18,2/19,2 (AE19/1A), iMac19,1 (AE25/26);
 	 * TODO (DCE >= 12): iMac19,1/19,2 Vega, iMacPro1,1 (AE1D/1E),
@@ -200,10 +197,8 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE1A):
 	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE25):
 	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE26):
-		if (link->connector_signal == SIGNAL_TYPE_EDP &&
-		    link->ctx->dce_version < DCE_VERSION_12_0 &&
-		    (link->link_index ^ 1) < link->dc->link_count)
-			link->dc->links[link->link_index ^ 1]->apple_imac_peer = link;
+		drm_dbg_driver(dev, "Embedded tiled panel id %X\n", panel_id);
+		edid_caps->panel_patch.embedded_tiled_slave = 1;
 		break;
 	default:
 		return;
@@ -1337,15 +1332,6 @@ enum dc_edid_status dm_helpers_read_local_edid(
 	if (link->dc->hwss.prepare_ddc)
 		link->dc->hwss.prepare_ddc(link);
 
-	if (link->connector_signal == SIGNAL_TYPE_EDP &&
-	    link->ctx->dce_version < DCE_VERSION_12_0 &&
-	    dmi_match(DMI_SYS_VENDOR, "Apple Inc.")) {
-		const char *product = dmi_get_system_info(DMI_PRODUCT_NAME);
-
-		if (product && str_has_prefix(product, "iMac"))
-			dm_helpers_dp_write_dpcd(ctx, link, 0x4F1, &(const uint8_t){1}, 1);
-	}
-
 	dm_helpers_wait_for_edid_ready(link, ddc);
 
 	/* some dongles read edid incorrectly the first time,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
index 259966703cef..3255e4fef301 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
@@ -33,11 +33,13 @@
 struct amdgpu_dm_quirks {
 	bool aux_hpd_discon;
 	bool support_edp0_on_dp1;
+	bool support_embedded_tiled_panel;
 };
 
 static struct amdgpu_dm_quirks quirk_entries = {
 	.aux_hpd_discon = false,
-	.support_edp0_on_dp1 = false
+	.support_edp0_on_dp1 = false,
+	.support_embedded_tiled_panel = false
 };
 
 static int edp0_on_dp1_callback(const struct dmi_system_id *id)
@@ -46,6 +48,12 @@ static int edp0_on_dp1_callback(const struct dmi_system_id *id)
 	return 0;
 }
 
+static int embedded_tiled_panel_callback(const struct dmi_system_id *id)
+{
+	quirk_entries.support_embedded_tiled_panel = true;
+	return 0;
+}
+
 static int aux_hpd_discon_callback(const struct dmi_system_id *id)
 {
 	quirk_entries.aux_hpd_discon = true;
@@ -151,6 +159,48 @@ static const struct dmi_system_id dmi_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP ProBook 465 16 inch G11 Notebook PC"),
 		},
 	},
+	{
+		.callback = embedded_tiled_panel_callback,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "iMac15,1"),
+		},
+	},
+	{
+		.callback = embedded_tiled_panel_callback,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "iMac17,1"),
+		},
+	},
+	{
+		.callback = embedded_tiled_panel_callback,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "iMac18,2"),
+		},
+	},
+	{
+		.callback = embedded_tiled_panel_callback,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "iMac18,3"),
+		},
+	},
+	{
+		.callback = embedded_tiled_panel_callback,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "iMac19,1"),
+		},
+	},
+	{
+		.callback = embedded_tiled_panel_callback,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "iMac19,2"),
+		},
+	},
 	{}
 	/* TODO: refactor this from a fixed table to a dynamic option */
 };
@@ -162,6 +212,7 @@ void retrieve_dmi_info(struct amdgpu_display_manager *dm)
 
 	dm->aux_hpd_discon_quirk = false;
 	dm->edp0_on_dp1_quirk = false;
+	dm->embedded_tiled_panel_quirk = false;
 
 	dmi_id = dmi_check_system(dmi_quirk_table);
 
@@ -176,6 +227,10 @@ void retrieve_dmi_info(struct amdgpu_display_manager *dm)
 		dm->edp0_on_dp1_quirk = true;
 		drm_info(dev, "support_edp0_on_dp1 attached\n");
 	}
+	if (quirk_entries.support_embedded_tiled_panel) {
+		dm->embedded_tiled_panel_quirk = true;
+		drm_info(dev, "support_embedded_tiled_panel attached\n");
+	}
 }
 EXPORT_IF_KUNIT(retrieve_dmi_info);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index d45397b5b248..8be64c55c81d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -273,6 +273,36 @@ static void dm_test_apply_edid_quirks_disable_second_tile(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, edid_caps.panel_patch.disable_second_tile);
 }
 
+/**
+ * dm_test_apply_edid_quirks_embedded_tiled_panel - Test Apple iMac tiled panel IDs
+ * @test: The KUnit test context
+ */
+static void dm_test_apply_edid_quirks_embedded_tiled_panel(struct kunit *test)
+{
+	static const u32 panel_ids[] = {
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE01),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE02),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE05),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE06),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE11),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE12),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE19),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE1A),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE25),
+		drm_edid_encode_panel_id('A', 'P', 'P', 0xAE26),
+	};
+	struct dc_link *link = dm_test_quirk_link(test);
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(panel_ids); i++) {
+		struct edid *edid = dm_test_edid_with_panel_id(test, panel_ids[i]);
+		struct dc_edid_caps edid_caps = {0};
+
+		apply_edid_quirks(link, edid, &edid_caps);
+		KUNIT_EXPECT_TRUE(test, edid_caps.panel_patch.embedded_tiled_slave);
+	}
+}
+
 /**
  * dm_test_apply_edid_quirks_manage_secondary_link - Test Apple XDR IDs
  * @test: The KUnit test context
@@ -4903,6 +4933,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_apply_edid_quirks_force_freesync_min),
 	KUNIT_CASE(dm_test_apply_edid_quirks_unknown_noop),
 	KUNIT_CASE(dm_test_apply_edid_quirks_disable_second_tile),
+	KUNIT_CASE(dm_test_apply_edid_quirks_embedded_tiled_panel),
 	KUNIT_CASE(dm_test_apply_edid_quirks_force_freesync_min_60),
 	/* dm_helpers_parse_edid_caps */
 	KUNIT_CASE(dm_test_parse_edid_caps_null_edid),
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_quirks_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_quirks_test.c
index 8547ac047e7f..26f51d7efe57 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_quirks_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_quirks_test.c
@@ -63,6 +63,24 @@ static void dm_test_quirks_edp0_on_dp1_reset(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, dm->edp0_on_dp1_quirk);
 }
 
+/**
+ * dm_test_quirks_embedded_tiled_panel_reset - Test Quirks embedded tiled panel reset
+ * @test: The KUnit test context
+ */
+static void dm_test_quirks_embedded_tiled_panel_reset(struct kunit *test)
+{
+	struct amdgpu_display_manager *dm;
+
+	dm = kunit_kzalloc(test, sizeof(*dm), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dm);
+
+	dm->embedded_tiled_panel_quirk = true;
+
+	retrieve_dmi_info(dm);
+
+	KUNIT_EXPECT_FALSE(test, dm->embedded_tiled_panel_quirk);
+}
+
 /*
  * Verify that when no DMI match is found both quirks remain false after a
  * fresh (zero-initialised) dm is passed to retrieve_dmi_info().
@@ -148,6 +166,7 @@ static struct kunit_case amdgpu_dm_quirks_tests[] = {
 	/* retrieve_dmi_info */
 	KUNIT_CASE(dm_test_quirks_aux_hpd_discon_reset),
 	KUNIT_CASE(dm_test_quirks_edp0_on_dp1_reset),
+	KUNIT_CASE(dm_test_quirks_embedded_tiled_panel_reset),
 	KUNIT_CASE(dm_test_quirks_no_dmi_match_both_false),
 	/* dm_should_disable_stutter */
 	KUNIT_CASE(dm_test_should_disable_stutter_match),
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
index 5926e8a4f95a..acf0b0c9e96c 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
@@ -490,6 +490,11 @@ int dc_link_get_target_backlight_pwm(const struct dc_link *link)
 	return link->dc->link_srv->edp_get_target_backlight_pwm(link);
 }
 
+bool dc_link_disable_secondary_tile(struct dc_link *link)
+{
+	return link->dc->link_srv->edp_disable_secondary_tile(link);
+}
+
 bool dc_link_get_psr_state(const struct dc_link *link, enum dc_psr_state *state)
 {
 	return link->dc->link_srv->edp_get_psr_state(link, state);
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 780e23bae752..df4acd12ab49 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -627,6 +627,7 @@ struct dc_config {
 	bool allow_0_dtb_clk;
 	bool use_assr_psp_message;
 	bool support_edp0_on_dp1;
+	bool support_embedded_tiled_panel;
 	unsigned int enable_fpo_flicker_detection;
 	bool disable_hbr_audio_dp2;
 	bool consolidated_dpia_dp_lt;
@@ -2030,7 +2031,6 @@ struct dc_scratch_space {
 	bool skip_implict_edp_power_control;
 	bool forced_psr_active;
 	enum backlight_control_type backlight_control_type;
-	struct dc_link *apple_imac_peer;
 };
 
 struct dc {
@@ -3007,6 +3007,9 @@ int dc_link_get_backlight_level(const struct dc_link *dc_link);
 
 int dc_link_get_target_backlight_pwm(const struct dc_link *link);
 
+/* Return an embedded tiled panel to single-tile mode before power-down. */
+bool dc_link_disable_secondary_tile(struct dc_link *link);
+
 bool dc_link_set_psr_allow_active(struct dc_link *dc_link, const bool *enable,
 		bool wait, bool force_static, const unsigned int *power_opts);
 
diff --git a/drivers/gpu/drm/amd/display/dc/inc/link_service.h b/drivers/gpu/drm/amd/display/dc/inc/link_service.h
index d9a9d5f9f61c..6254fdf9b4bd 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/link_service.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/link_service.h
@@ -324,6 +324,7 @@ struct link_service {
 	void (*edp_set_panel_polarity_enabled)(const struct dc_link *link, bool enable);
 	void (*edp_panel_polarity_reset)(struct dc_link *link);
 	bool (*edp_get_panel_polarity)(struct dc_link *link, int32_t *polarity);
+	bool (*edp_disable_secondary_tile)(struct dc_link *link);
 
 	/*************************** HDMI FRL *********************************/
 	bool (*hdmi_frl_poll_status_flag)(struct dc_link *link);
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
index 0880b2bf5d19..3744bdcfcb8a 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
@@ -1158,6 +1158,9 @@ static bool detect_link_and_local_sink(struct dc_link *link,
 				link->dc->hwss.edp_power_control(link, true);
 			link->dc->hwss.edp_wait_for_hpd_ready(link, true);
 
+			if (edp_is_embedded_tiled_panel(link))
+				edp_enable_secondary_tile(link);
+
 			if (link->dpcd_sink_ext_caps.bits.oled == 1) {
 				dpcd_set_source_specific_data(link);
 				msleep(post_oui_delay);
@@ -1330,6 +1333,10 @@ static bool detect_link_and_local_sink(struct dc_link *link,
 		/* dc_sink_create returns a new reference */
 		link->local_sink = sink;
 
+		/* The eDP root only reports its tiled EDID once the secondary tile is enabled. */
+		if (dc->config.support_embedded_tiled_panel)
+			edp_enable_secondary_tile(link);
+
 		edid_status = dm_helpers_read_local_edid(link->ctx,
 							 link, sink);
 
@@ -1656,11 +1663,6 @@ bool link_detect_connection_type(struct dc_link *link, enum dc_connection_type *
 		}
 	}
 
-	if (*type == dc_connection_none && link->apple_imac_peer) {
-		core_link_write_dpcd(link->apple_imac_peer, 0x4F1, &(const uint8_t){1}, 1);
-		*type = dc_connection_single;
-	}
-
 	return true;
 }
 
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
index 6ae350d171a7..937730d6b875 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
@@ -2377,6 +2377,10 @@ static enum dc_status enable_link(
 
 	if (status == DC_OK) {
 		pipe_ctx->stream->link->link_status.link_active = true;
+
+		/* The secondary tile only asserts HPD once enabled through the eDP root. */
+		if (edp_is_embedded_tiled_panel(link))
+			edp_enable_secondary_tile(link);
 	}
 
 	return status;
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_factory.c b/drivers/gpu/drm/amd/display/dc/link/link_factory.c
index e5a5bc70e7d3..6631ffaf3ca8 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_factory.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_factory.c
@@ -249,6 +249,7 @@ static void construct_link_service_edp_panel_control(struct link_service *link_s
 	link_srv->edp_set_panel_polarity_enabled = edp_set_panel_polarity_enabled;
 	link_srv->edp_panel_polarity_reset = edp_panel_polarity_reset;
 	link_srv->edp_get_panel_polarity = edp_get_panel_polarity;
+	link_srv->edp_disable_secondary_tile = edp_disable_secondary_tile;
 }
 
 /* link dp panel replay implements DP panel replay functionality.
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
index e9ac5f154e79..5cef504de614 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
@@ -1483,7 +1483,8 @@ void dpcd_set_source_specific_data(struct dc_link *link)
 				sizeof(link->dc->vendor_signature.data.raw));
 	}
 
-	if (link->apple_imac_peer)
+	if (link->connector_signal != SIGNAL_TYPE_EDP &&
+	    edp_is_embedded_tiled_panel(link))
 		core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION,
 				     (const uint8_t[]){0x04, 0x1d, 0x03}, 3);
 }
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c
index b1858e80b44a..97dd3e6c9898 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c
@@ -46,6 +46,7 @@
 #define DC_LOGGER_INIT(logger)
 
 #define DP_SINK_PR_ENABLE_AND_CONFIGURATION		0x37B
+#define DP_APPLE_SECONDARY_TILE_ENABLE			0x4F1
 
 /* Travis */
 static const char DP_VGA_LVDS_CONVERTER_ID_2[] = "sivarT";
@@ -1365,3 +1366,83 @@ bool edp_get_panel_polarity(struct dc_link *link, int32_t *polarity)
 
 	return ret;
 }
+
+bool edp_is_embedded_tiled_panel(const struct dc_link *link)
+{
+	return link->ctx->dce_version < DCE_VERSION_12_0 && link->local_sink &&
+	       link->local_sink->edid_caps.panel_patch.embedded_tiled_slave;
+}
+
+void edp_enable_secondary_tile(struct dc_link *link)
+{
+	const uint8_t enable = 1;
+	bool success;
+
+	if (link->connector_signal != SIGNAL_TYPE_EDP ||
+	    link->ctx->dce_version >= DCE_VERSION_12_0)
+		return;
+
+	success = core_link_write_dpcd(link, DP_APPLE_SECONDARY_TILE_ENABLE,
+				       &enable, sizeof(enable)) == DC_OK;
+	if (!success) {
+		fsleep(10 * 1000);
+		success = core_link_write_dpcd(link, DP_APPLE_SECONDARY_TILE_ENABLE,
+					       &enable, sizeof(enable)) == DC_OK;
+	}
+
+	if (!success) {
+		DC_LOG_WARNING("link %d: failed to enable secondary tile\n",
+			       link->link_index);
+		return;
+	}
+
+	/* Let the secondary tile come up before it is probed or trained. */
+	msleep(100);
+}
+
+bool edp_disable_secondary_tile(struct dc_link *link)
+{
+	const uint8_t zeros[3] = { 0 };
+	union dpcd_edp_config edp_config_set;
+	bool success = true;
+	unsigned int i;
+
+	if (link->connector_signal != SIGNAL_TYPE_EDP ||
+	    !edp_is_embedded_tiled_panel(link))
+		return true;
+
+	/* Reset the secondary tile before the eDP root disables it. */
+	for (i = 0; i < link->dc->link_count; i++) {
+		struct dc_link *tile = link->dc->links[i];
+
+		if (tile == link || !edp_is_embedded_tiled_panel(tile))
+			continue;
+
+		if (core_link_write_dpcd(tile, DP_SOURCE_TABLE_REVISION,
+					 zeros, sizeof(zeros)) != DC_OK)
+			success = false;
+
+		/* Clear only the ASSR bit that DC sets during link training. */
+		if (core_link_read_dpcd(tile, DP_EDP_CONFIGURATION_SET,
+					&edp_config_set.raw,
+					sizeof(edp_config_set.raw)) != DC_OK) {
+			success = false;
+		} else if (edp_config_set.bits.PANEL_MODE_EDP) {
+			edp_config_set.bits.PANEL_MODE_EDP = 0;
+			if (core_link_write_dpcd(tile, DP_EDP_CONFIGURATION_SET,
+						 &edp_config_set.raw,
+						 sizeof(edp_config_set.raw)) != DC_OK)
+				success = false;
+		}
+
+		if (core_link_write_dpcd(tile, DP_APPLE_SECONDARY_TILE_ENABLE,
+					 zeros, 1) != DC_OK)
+			success = false;
+	}
+
+	if (core_link_write_dpcd(link, DP_APPLE_SECONDARY_TILE_ENABLE,
+				 zeros, 1) != DC_OK)
+		success = false;
+
+	return success;
+}
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.h b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.h
index 0082f5e91878..2134ca48e803 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.h
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.h
@@ -83,4 +83,7 @@ void edp_set_panel_assr(struct dc_link *link, struct pipe_ctx *pipe_ctx,
 void edp_set_panel_polarity_enabled(const struct dc_link *link, bool enable);
 void edp_panel_polarity_reset(struct dc_link *link);
 bool edp_get_panel_polarity(struct dc_link *link, int32_t *polarity);
+bool edp_is_embedded_tiled_panel(const struct dc_link *link);
+void edp_enable_secondary_tile(struct dc_link *link);
+bool edp_disable_secondary_tile(struct dc_link *link);
 #endif /* __DC_LINK_EDP_POWER_CONTROL_H__ */
-- 
2.53.0

