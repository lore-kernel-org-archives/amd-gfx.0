Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839D5606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IzrhoY/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D75C11259F;
	Wed,  9 Dec 2026 19:11:10 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010030.outbound.protection.outlook.com [52.101.85.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F7A111259F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IMgefqajMWXe67GqmDbiAl5ztnzja5oMKAE4oFcVgK6S/v2yt61eVxywO9y9OwEhPLaljY8NCk10wjOgGUXA/qCPHMFijxTGR0v2xWl2PT4Sk+AWJZvb0QpqcNdQLE1QaDKefwAZdjCDlD1riBaM0aWOJkfPM9gUymFcEvcJOlNIMrRh5diS76gFp8qzwPuzhOduHakRwkTZ7kf137LVy3klsBSawmNGy6xXVG+22nLZNN0KlB3RmDl2PKX5/YMA479x2uipFCcD5fUbjpEvjlBZvm6kaWYhlGqqaNLp4KjecccKyoVU2pv4DIRxYtPARASQ51Ddb9ViFlEqHykZEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tOv+QEuMDAwQYUOxV08RFyg5enVfAb9XZhqykVuScUI=;
 b=UmTUXVMDA0SzLoClqB2XmvSL5LIOrnmnGdiO56D522vNmgLJ1t303lnAzw4wLuJ+YBt+tHnJDIuNx/GpTfdJpg1/hc3bgsyhBSi338TEwbZorFWosxq05dovibhl5SGdaHDsf7MmX5eXM8q5YoiPrrN9bEVsQRbkx+61WRPgbgTtBrtdWsVadP1vKncPjVC0Wo9McTqDslDshOYjPK7SabzGM4008efjEnoX4qmk9iP4WbVmHBXGlRIpCh9qD6RU4geaik6ZJ1LXUVXkhnoNs5b31qaqARvdXW2KLoRIAZdwbV2Ee9aDjXSwGUFtrvofx1+b8/d+3LfRA0zY3ghvbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tOv+QEuMDAwQYUOxV08RFyg5enVfAb9XZhqykVuScUI=;
 b=IzrhoY/JmnzjDuaaT/fTrQSbCeIAEAJVOLOJcocbi+eOmMjYwaODhh/ruwOaS8O0CR7RNhG+Rw5+fyVo60tiSwWglgw6anUkG1/wMEBaXy7VTxEHtIzmoSFj2KI0AUgVMdrLhPYau/IbpIJqHJxd499W3XlgJiwoY0Bls+GFyVo=
Received: from MW4PR04CA0128.namprd04.prod.outlook.com (2603:10b6:303:84::13)
 by CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:00 +0000
Received: from SJ5PEPF000001ED.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::ad) by MW4PR04CA0128.outlook.office365.com
 (2603:10b6:303:84::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 19:10:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001ED.mail.protection.outlook.com (10.167.242.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:59 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:53 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:48 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 44/52] drm/amd/display: Add KUnit tests for the connector
 range checks
Date: Wed, 9 Dec 2026 14:04:32 -0500
Message-ID: <20261209190716.1867917-45-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001ED:EE_|CY8PR12MB7290:EE_
X-MS-Office365-Filtering-Correlation-Id: 25c422aa-7f07-479c-9244-08df562828f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|5023799004|11063799006|261009223027099003|18002099003|22082099003|261022105027099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bNqNb1qj8OJtJgX2E2KUfXYxeMpSa+wlR02RKSzq1C2aAMoiT5y6VtAgdP4SZ0art+sItxFrlFfSQjFI/TuPvtbjgB4Gq00+x2533G8svYT62UGdY3CxxKLaxqTDK2NLlCsjILdxJEEC12DWi7VjqnmcheFXC07gbeTHxeKbSuIPtgINuZdEpBekVRyjL67fj+7lZC41OGWMnQ+XYajWFFu3ARoVBFYVmTHUt+XGHYsnJZu9E8+xo3AV0IBwtD6Bf90DDtB3YDgkvhhY30X/9d4dwqr5Up2Vr6kDxWUA8J5BHcN5ThEt+EBznMSBCRMB3V+ho0i/x5bcxBEO04EALjdM+x81ZNdmjVUi5PrCB5g+LRzmMdYDVwNQXPrDPmtyc6dNGikz91uHFHYf8dgAgW+aYyjV7rjU/zAJYDjBx4j3AWIrj9/DWs2zSsOARYkSKtjyYJCHpu/3de/bbngcZA7wyLUeei561Rfvcp8qVb8sdMCRVUjwZ6YsGVMRKCCkvtiUrknuSWMTV9wslIN6KNoLidfGHHbLLdSD85CtEN+A/03AF/3U4WykphO8IldRfApujZp9xm8J9TzRr9d7twXvfZplAYFahRL0ymdLvE9knYz1jfORmNQETOOtrE2v2vBtwyOwj8MwJ0QzabP7uAJOlkiR4WLsw30MM5seeEPaHTLSPZT9bKz2kX4ECVWudccxguS/rdotFxMnngp1wg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EMPXmSlhTGDuBqkMSQiyrd84gkxFQtJoFED+Lteg1zKXVQC4wy6FRhhs8mZTrIfNrlCGK5Hy+BWm+oD5fVkCYmKgg6ie4MHOl5RnQySJtUkcCVelsGvUNf+tHYq199VXR4+qsNIQBT3ai7VRl8ux22xqLPyfnOzcsREjW0LJly+JYoPqv7c3qmLF31yYwulM2mqH6/dv+BIZH3mzOxmIcSh9+1khG6ljhJEWku5POYvN18BfmyidmCLzqz2u+saG/d7xxAx11Pwqh3YqjgKXXOFIp5NFj10bmOfYUzlBaXJ4GADHozIrOZ7SL2916sQA6LwIoWSCNHD4lUiB1RsSl4D0XwvM1GEh8wPNGZa8e2KK4uGf6mOgqb09HdnWOofLKO4EeagxZECw+ieFAdVj/fUderGcTugtPBr99vHjQx0w71N555T+n5cbNmcfBv0m
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:59.4548 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25c422aa-7f07-479c-9244-08df562828f8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001ED.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7290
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
The range checks recently added to add_fs_modes(), amdgpu_dm_i2c_xfer()
and the HDMI VRR fallback in amdgpu_dm_update_freesync_caps() are not
reached by any KUnit test, and the HDMI VRR fallback had no test
before either.

[how]
Add connector tests for a target vtotal above U16_MAX, for i2c
messages with I2C_M_TEN or an address above 0x7f, and for an HF-VSDB
VRR range with a non-zero VRRmax, the VRRmax = 0 fallback to the Base
Refresh Rate mode, no such mode, and a Base Refresh Rate above
U16_MAX.

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../tests/amdgpu_dm_connector_test.c          | 212 ++++++++++++++++++
 1 file changed, 212 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
index 59cfd555e352..8ceaaf761782 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
@@ -6413,6 +6413,27 @@ static void dm_test_add_fs_modes_skips_illegal(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, (int)add_fs_modes(aconnector), 0);
 }
 
+/**
+ * dm_test_add_fs_modes_skips_oversized_vtotal - Test vtotals above U16_MAX are dropped
+ * @test: The KUnit test context
+ *
+ * A 600MHz reference clock with an 8 pixel htotal refreshes at ~66.7kHz, so
+ * every standard rate in [min_vfreq, max_vfreq] clears the refresh check but
+ * derives a target vtotal above U16_MAX. add_fs_modes() skips each rate
+ * instead of truncating the vtotal and returns 0.
+ */
+static void dm_test_add_fs_modes_skips_oversized_vtotal(struct kunit *test)
+{
+	struct amdgpu_dm_connector *aconnector = dm_test_fs_setup(test);
+
+	aconnector->freesync_vid_base.clock = 600000;
+	aconnector->freesync_vid_base.htotal = 8;
+	aconnector->min_vfreq = 20;
+	aconnector->max_vfreq = 60;
+
+	KUNIT_EXPECT_EQ(test, (int)add_fs_modes(aconnector), 0);
+}
+
 /**
  * dm_test_add_freesync_modes_null_edid_noop - Test NULL EDID adds no modes
  * @test: The KUnit test context
@@ -6570,6 +6591,46 @@ static void dm_test_i2c_xfer_oem_no_device(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, amdgpu_dm_i2c_xfer(&ctx->i2c->base, msgs, 1), -EIO);
 }
 
+/**
+ * dm_test_i2c_xfer_rejects_ten_bit_addr - Test 10-bit addressed messages are rejected
+ * @test: The KUnit test context
+ *
+ * DC only supports 7-bit i2c addresses, so a message flagged I2C_M_TEN is
+ * rejected with -EINVAL before anything is submitted.
+ */
+static void dm_test_i2c_xfer_rejects_ten_bit_addr(struct kunit *test)
+{
+	struct dm_test_i2c_ctx *ctx = dm_test_i2c_setup(test);
+	u8 buf[2];
+	struct i2c_msg msgs[] = {
+		{ .addr = 0x50, .flags = I2C_M_TEN | I2C_M_RD,
+		  .len = sizeof(buf), .buf = buf },
+	};
+
+	KUNIT_EXPECT_EQ(test, amdgpu_dm_i2c_xfer(&ctx->i2c->base, msgs, 1), -EINVAL);
+}
+
+/**
+ * dm_test_i2c_xfer_rejects_addr_above_7bit - Test addresses above 0x7f are rejected
+ * @test: The KUnit test context
+ *
+ * An address that does not fit in 7 bits would be truncated by DC, so it is
+ * rejected with -EINVAL. Placing it after a valid message also checks that
+ * the partially filled payload list is released on the error path.
+ */
+static void dm_test_i2c_xfer_rejects_addr_above_7bit(struct kunit *test)
+{
+	struct dm_test_i2c_ctx *ctx = dm_test_i2c_setup(test);
+	u8 buf[2] = { 0x12, 0x34 };
+	struct i2c_msg msgs[] = {
+		{ .addr = 0x50, .flags = 0, .len = sizeof(buf), .buf = buf },
+		{ .addr = 0x80, .flags = I2C_M_RD, .len = sizeof(buf), .buf = buf },
+	};
+
+	KUNIT_EXPECT_EQ(test, amdgpu_dm_i2c_xfer(&ctx->i2c->base, msgs, 1), -EIO);
+	KUNIT_EXPECT_EQ(test, amdgpu_dm_i2c_xfer(&ctx->i2c->base, msgs, 2), -EINVAL);
+}
+
 /* Fake ddc_service chain for amdgpu_dm_create_i2c() tests. */
 struct dm_test_create_i2c_ctx {
 	struct ddc_service *ddc;
@@ -10099,6 +10160,150 @@ static void dm_test_fs_caps_hdmi_no_vsdb(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, dm_test_fs_caps_capable(ctx));
 }
 
+/*
+ * A CTA-861 extension carrying an HDMI Forum VSDB whose gaming bytes hold the
+ * HDMI 2.1 VRRmin/VRRmax, which drm_parse_hdmi_gaming_info() turns into
+ * connector->display_info.hdmi.vrr_cap. The base block has no range
+ * descriptor, so monitor_range.max_vfreq stays 0.
+ */
+static const struct drm_edid *
+dm_test_fs_edid_hdmi_vrr(struct kunit *test, u8 vrr_min, u16 vrr_max)
+{
+	u8 ext[EDID_LENGTH] = {0};
+
+	ext[0] = DM_TEST_CEA_EXT;
+	ext[1] = 3;
+	ext[2] = 4 + 1 + 10;
+	ext[4] = (3 << 5) | 10;		/* vendor data block, 10-byte payload */
+	ext[5] = 0xd8;			/* HDMI Forum IEEE OUI, LSB first */
+	ext[6] = 0x5d;
+	ext[7] = 0xc4;
+	ext[8] = 1;			/* HF-VSDB version */
+	ext[13] = (vrr_min & DRM_EDID_VRR_MIN_MASK) |
+		  ((vrr_max >> 2) & DRM_EDID_VRR_MAX_UPPER_MASK);
+	ext[14] = vrr_max & 0xff;
+
+	return dm_test_fs_edid_alloc(test, ext);
+}
+
+/**
+ * dm_test_fs_caps_hdmi_vrr_max - Test the HDMI 2.1 VRR range from the HF-VSDB
+ * @test: The KUnit test context
+ *
+ * Without an AMD VSDB an HDMI sink falls back to the HF-VSDB VRR range. A
+ * non-zero VRRmax is used as is and published as the monitor range.
+ */
+static void dm_test_fs_caps_hdmi_vrr_max(struct kunit *test)
+{
+	struct dm_test_fs_caps_ctx *ctx =
+		dm_test_fs_caps_ctx_alloc(test, SIGNAL_TYPE_HDMI_TYPE_A);
+	const struct drm_edid *drm_edid = dm_test_fs_edid_hdmi_vrr(test, 40, 120);
+	struct drm_connector *connector = &ctx->aconnector->base;
+
+	amdgpu_dm_update_freesync_caps(connector, drm_edid, false);
+
+	KUNIT_EXPECT_TRUE(test, connector->display_info.hdmi.vrr_cap.supported);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->min_vfreq, 40);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->max_vfreq, 120);
+	KUNIT_EXPECT_EQ(test, connector->display_info.monitor_range.min_vfreq, 40);
+	KUNIT_EXPECT_EQ(test, connector->display_info.monitor_range.max_vfreq, 120);
+	KUNIT_EXPECT_TRUE(test, dm_test_fs_caps_capable(ctx));
+}
+
+/*
+ * Give the connector a fixed highest-refresh mode so
+ * amdgpu_dm_get_highest_refresh_rate_mode() returns it as the Base Refresh
+ * Rate timing.
+ */
+static void dm_test_fs_caps_set_brr_mode(struct dm_test_fs_caps_ctx *ctx,
+					 int clock, u16 htotal)
+{
+	struct drm_display_mode *m = &ctx->aconnector->freesync_vid_base;
+
+	m->clock = clock;
+	m->hdisplay = 1920;
+	m->htotal = htotal;
+	m->vdisplay = 1080;
+	m->vsync_start = 1084;
+	m->vsync_end = 1089;
+	m->vtotal = 1125;
+}
+
+/**
+ * dm_test_fs_caps_hdmi_vrr_brr_fallback - Test VRRmax = 0 falls back to the BRR
+ * @test: The KUnit test context
+ *
+ * With VRRmax = 0 and no EDID monitor range max, the maximum refresh is taken
+ * from the 60Hz Base Refresh Rate mode, leaving a 40-60Hz range that is wide
+ * enough to mark the connector FreeSync capable.
+ */
+static void dm_test_fs_caps_hdmi_vrr_brr_fallback(struct kunit *test)
+{
+	struct dm_test_fs_caps_ctx *ctx =
+		dm_test_fs_caps_ctx_alloc(test, SIGNAL_TYPE_HDMI_TYPE_A);
+	const struct drm_edid *drm_edid = dm_test_fs_edid_hdmi_vrr(test, 40, 0);
+	struct drm_connector *connector = &ctx->aconnector->base;
+
+	dm_test_fs_caps_set_brr_mode(ctx, 148500, 2200);
+
+	amdgpu_dm_update_freesync_caps(connector, drm_edid, false);
+
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->min_vfreq, 40);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->max_vfreq, 60);
+	KUNIT_EXPECT_EQ(test, connector->display_info.monitor_range.min_vfreq, 40);
+	KUNIT_EXPECT_EQ(test, connector->display_info.monitor_range.max_vfreq, 60);
+	KUNIT_EXPECT_TRUE(test, dm_test_fs_caps_capable(ctx));
+}
+
+/**
+ * dm_test_fs_caps_hdmi_vrr_no_brr_mode - Test VRRmax = 0 without any BRR mode
+ * @test: The KUnit test context
+ *
+ * With no mode to derive a Base Refresh Rate from, the maximum refresh stays
+ * 0 and the connector is not FreeSync capable.
+ */
+static void dm_test_fs_caps_hdmi_vrr_no_brr_mode(struct kunit *test)
+{
+	struct dm_test_fs_caps_ctx *ctx =
+		dm_test_fs_caps_ctx_alloc(test, SIGNAL_TYPE_HDMI_TYPE_A);
+	const struct drm_edid *drm_edid = dm_test_fs_edid_hdmi_vrr(test, 40, 0);
+	struct drm_connector *connector = &ctx->aconnector->base;
+
+	amdgpu_dm_update_freesync_caps(connector, drm_edid, false);
+
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->min_vfreq, 40);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->max_vfreq, 0);
+	KUNIT_EXPECT_EQ(test, connector->display_info.monitor_range.max_vfreq, 0);
+	KUNIT_EXPECT_FALSE(test, dm_test_fs_caps_capable(ctx));
+}
+
+/**
+ * dm_test_fs_caps_hdmi_vrr_brr_out_of_range - Test an oversized BRR is ignored
+ * @test: The KUnit test context
+ *
+ * A Base Refresh Rate mode refreshing at ~66.7kHz exceeds U16_MAX and cannot
+ * be stored as a refresh rate, so it is ignored: the maximum refresh stays 0
+ * and the connector is not FreeSync capable.
+ */
+static void dm_test_fs_caps_hdmi_vrr_brr_out_of_range(struct kunit *test)
+{
+	struct dm_test_fs_caps_ctx *ctx =
+		dm_test_fs_caps_ctx_alloc(test, SIGNAL_TYPE_HDMI_TYPE_A);
+	const struct drm_edid *drm_edid = dm_test_fs_edid_hdmi_vrr(test, 40, 0);
+	struct drm_connector *connector = &ctx->aconnector->base;
+
+	dm_test_fs_caps_set_brr_mode(ctx, 600000, 8);
+	KUNIT_ASSERT_GT(test, drm_mode_vrefresh(&ctx->aconnector->freesync_vid_base),
+			U16_MAX);
+
+	amdgpu_dm_update_freesync_caps(connector, drm_edid, false);
+
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->min_vfreq, 40);
+	KUNIT_EXPECT_EQ(test, ctx->aconnector->max_vfreq, 0);
+	KUNIT_EXPECT_EQ(test, connector->display_info.monitor_range.max_vfreq, 0);
+	KUNIT_EXPECT_FALSE(test, dm_test_fs_caps_capable(ctx));
+}
+
 /**
  * dm_test_fs_caps_pcon_whitelist - Test a whitelisted DP to HDMI converter
  * @test: The KUnit test context
@@ -10849,6 +11054,7 @@ static struct kunit_case amdgpu_dm_connector_tests[] = {
 	KUNIT_CASE(dm_test_add_fs_modes_generates),
 	KUNIT_CASE(dm_test_add_fs_modes_out_of_range),
 	KUNIT_CASE(dm_test_add_fs_modes_skips_illegal),
+	KUNIT_CASE(dm_test_add_fs_modes_skips_oversized_vtotal),
 	/* amdgpu_dm_connector_add_freesync_modes */
 	KUNIT_CASE(dm_test_add_freesync_modes_null_edid_noop),
 	/* amdgpu_dm_i2c_func */
@@ -10857,6 +11063,8 @@ static struct kunit_case amdgpu_dm_connector_tests[] = {
 	KUNIT_CASE(dm_test_i2c_xfer_no_ddc_pin),
 	KUNIT_CASE(dm_test_i2c_xfer_hw_submit_fails),
 	KUNIT_CASE(dm_test_i2c_xfer_oem_no_device),
+	KUNIT_CASE(dm_test_i2c_xfer_rejects_ten_bit_addr),
+	KUNIT_CASE(dm_test_i2c_xfer_rejects_addr_above_7bit),
 	/* amdgpu_dm_create_i2c */
 	KUNIT_CASE(dm_test_create_i2c_oem),
 	KUNIT_CASE(dm_test_create_i2c_hw_bus),
@@ -10943,6 +11151,10 @@ static struct kunit_case amdgpu_dm_connector_tests[] = {
 	KUNIT_CASE(dm_test_fs_caps_dp_vsdb_version),
 	KUNIT_CASE(dm_test_fs_caps_hdmi_vsdb),
 	KUNIT_CASE(dm_test_fs_caps_hdmi_no_vsdb),
+	KUNIT_CASE(dm_test_fs_caps_hdmi_vrr_max),
+	KUNIT_CASE(dm_test_fs_caps_hdmi_vrr_brr_fallback),
+	KUNIT_CASE(dm_test_fs_caps_hdmi_vrr_no_brr_mode),
+	KUNIT_CASE(dm_test_fs_caps_hdmi_vrr_brr_out_of_range),
 	KUNIT_CASE(dm_test_fs_caps_pcon_whitelist),
 	KUNIT_CASE(dm_test_fs_caps_force_min_hz_quirk),
 	KUNIT_CASE(dm_test_fs_caps_mccs_clears_capability),
-- 
2.43.0

