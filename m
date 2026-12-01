Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD669606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UuqDzDDA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62D3B10FCF1;
	Tue,  1 Dec 2026 20:27:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010027.outbound.protection.outlook.com [52.101.201.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A309710FCF1
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M/XtRVp4+xcnx2JZ6lR6Rmk4xh+nH1Qke1kc/R+QwbuyAhLHCEskZoFaSQbZulN50uoL+wyBEnqEpnOCW5/M7GT1HdaTXE8Bm3X7pTvrU++L1jTk75qZG5IE/3QMn0wzkqvaySqsjqvGiGmsFif3xqzHGOVlqn5qsx18IA9Czf8E2cAk1hxR6vGFx0JfEYFvmqcQV6oYo9O9YJSecPiu0CMwPhQ7AHvVTE3l4UiKfL3ItYacMP3RHjkhsM0f0iFXcikoUeWIOqs7BHC4WNoAhI/GXbFoKU5IfxDZLu0EZLn+YsGoh3wtu139a4i02kZxqlmGP2H+gc3PY8AF5YiUyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TnVjkd4eIqbEsNbgqXyNXywuV+zmhA1HEUAh0R7949s=;
 b=VU0tOb6rOjRSQo5+rhP83j7So2jDhq4YgyyvLH1upACNcyCXkeAlpWayRRPy1nfKcXO0BChRheDMZiwxuS7zS/WZBX2crjFD5eTiHbPkRlPygVL+S3Mm3BLAw70GbcbQvlu9Xwstw12rKSrijCHHegDnWj3mIwkO3yqtXTH5ZePpHsl+daXfAPUc11DRXIE6nHowAgcnFvo2vMLCuaRMCG3wQVweKub12BGSpHNopyRcSsFJP2FlwebPNL8cFw5q3wfbaP6qei7PJoSQPoBCIY9l1iEW2pXiDGswFfpL2VObFUqURC5hgFszCfP/wsOBBBQ/F5aGvoYwIm5s5EcOLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TnVjkd4eIqbEsNbgqXyNXywuV+zmhA1HEUAh0R7949s=;
 b=UuqDzDDAs1kl1K6iMznWwU0JSmsP+Ts7zzSt9/rHWe8c44GTrvLMF45EEgK9QmjsYEgeVWqA6Lljc3VznUZ8nlBMFr30Py1nJ0l0qr5zt9nO8ZJQcrwyG9yYgwXn1yub58v3wgMXJ54Ilg8zy61HkuwDupAgQzIYZZ6kq0rkTps=
Received: from CH2PR08CA0007.namprd08.prod.outlook.com (2603:10b6:610:5a::17)
 by MN2PR12MB4373.namprd12.prod.outlook.com (2603:10b6:208:261::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:27:09 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::b) by CH2PR08CA0007.outlook.office365.com
 (2603:10b6:610:5a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Tue, 1
 Dec 2026 20:27:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:27:09 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:42 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, James Lin <pinglei.lin@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 29/30] drm/amd/display: Allow disabling CRC capture when
 the stream is gone
Date: Tue, 1 Dec 2026 15:23:03 -0500
Message-ID: <20261201202451.463794-31-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|MN2PR12MB4373:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ce0b9ff-52fd-4500-6278-08df4fe97977
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|5023799004|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: V+hK40ojgm/70NkNomNGhQuImWzHR+1RSvGdtclE3CfpM0WDcWLmPgswT9TsY6XxhcANV7P8QaTkAiqadULeFnkM5bGd2+tx4589FnkhrwXrVEaDXkmTIdbv2jMMRi8WFfDntYk1Qjb+bJ3DH4fFx5PMoyWm/QIgvDG+mCgSsIypnVgA0VsgZ2DfpxCtPxtjCGY4ESfM9ezxMUG56KQrFH+eRBDR9/r45gM2y2trWuwW9rnjd7NQ1tdVEBf+amwdWfLIp0GrVNpahM1iGTvMLZZGZLMCAMdcX4NVr+FdRT3sQf14v9FsOsMGKcZ9x/N+Rk70c6AsXiJ0w3PAFBLwAC/kmsb6XJAir/bOzUz+rVYdOcMp8LbDFTFV1ouSA2bJLQDjpUt+McEaZOR/vSMVnhAPtwbkrCDUzixx73Ys38+Fz+LZPC6x1TzzserZky/xrY0m2WU9y+Xo/FRAG4kJJhKlUE+11LnULX1hJ+qK+Dh4mGsxhM4BFbnrawD0Zq+5Hrk8CIVBMTktPPtsVP/zIfiCPsvsCEdVMN4YmJv++6Hxl/FrdLC5MN1JejPKOWYc+pjb3Eg++Rb1X65ZwcHF9TXevU+NlzdFjSl2e80Sb6PZ20v/FIJkra8JFFXYfAvQGDD2Vxm+WJ1zZgA3oEGTTOmePZs7V6SD6RYD/c8TQNFSXt1uW1EVU1+Pu6HFq8a1bnKLTo+XC5yDnuvFTdOgYg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /0B95Gwwkh108P4sLQEE9KsDqqYs4B2CYCPd/ivWpUmtXVTR2UyV999mxWSgTwN3gMEVEk5AzQuoNyOOa8IyYsiGLc+47Yol3aJNjqxDTOZWTIY226qIyGYF5jhm8nwsAXJGErbtuCE1UK+qBofEfAWJNImmSKUgtumjXN8hJN757r55OJV3pT2vkUfQkYyb7Yp5fcqEGrd27TMquF4dsbq4FIeZ2+9rD5l3rsV74YLJegDtqh550wT7QLei6wgyKyDk1kq0w9inDLMXftKcSpvUHK4l630p49SbLEcVwFgg9+3Qnm09hY8QcDwxgjQ16qNRPrULFRrKKU6ZIkcRTgKVs9m3HABkPiEbTVvXtXbVcEkuHF6L4QJ8iEqc+d77RsFxsWcfTEN/8gH6+hG3LZyGYSw9i0a5/1KtjsB49/y+ckD4ZH89zxTD7mB30YxV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:27:09.2950 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ce0b9ff-52fd-4500-6278-08df4fe97977
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4373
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: James Lin <pinglei.lin@amd.com>

[Why]
Stopping CRC capture while the CRTC has no stream (e.g. after DPMS off)
makes amdgpu_dm_crtc_configure_crc_source() return -EINVAL. That aborts
amdgpu_dm_crtc_set_crc_source() before it clears crc_src and resets
crc_skip_count. The stale crc_src makes the CRC handler capture again as
soon as the next stream is enabled, and with crc_skip_count still >= 2 the
first (all-zero) CRC of the fresh CRC engine is reported to userspace.
This shows up as intermittent failures of
igt@kms_pipe_crc_basic@disable-crc-after-crtc
(CRC mismatch, 0x59b7 != 0x0).

[How]
Only return -EINVAL for a missing stream when enabling, where programming
is deferred to stream enable. When disabling there is nothing to program,
so return success and let the caller drop its vblank reference, clear
crc_src and reset the skip count. Also clear the positive
remaining-jiffies value returned by
wait_for_completion_interruptible_timeout() so a successful wait for a
pending commit isn't returned to the caller as a non-zero result.

Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c    | 12 ++++++++++--
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_crc_test.c |  4 ++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c
index db546dd44b91..07b3bc45ac86 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c
@@ -577,9 +577,13 @@ int amdgpu_dm_crtc_configure_crc_source(struct drm_crtc *crtc,
 	int ret = 0;
 	enum crc_poly_mode crc_poly_mode = CRC_POLY_MODE_16;
 
-	/* Configuration will be deferred to stream enable. */
+	/*
+	 * Enabling is deferred to stream enable. Disabling with no stream (e.g.
+	 * DPMS off) has nothing to program, but must still succeed so the caller
+	 * clears crc_src and the skip count.
+	 */
 	if (!stream_state)
-		return -EINVAL;
+		return enable ? -EINVAL : 0;
 
 	mutex_lock(&adev->dm.dc_lock);
 
@@ -696,6 +700,10 @@ int amdgpu_dm_crtc_set_crc_source(struct drm_crtc *crtc, const char *src_name)
 			ret = -ETIMEDOUT;
 			goto cleanup;
 		}
+
+		/* Wait succeeded; don't leak the remaining jiffies. */
+		if (ret > 0)
+			ret = 0;
 	}
 
 	enable = amdgpu_dm_is_valid_crc_source(source);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crc_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crc_test.c
index 7f6340702502..b9c0e5a87bf8 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crc_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crc_test.c
@@ -581,7 +581,7 @@ static void dm_test_crtc_set_crc_source_none_no_stream(struct kunit *test)
 
 	ret = amdgpu_dm_crtc_set_crc_source(&acrtc->base, "none");
 
-	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_EQ(test, acrtc->dm_irq_params.crc_src,
 			AMDGPU_DM_PIPE_CRC_SOURCE_NONE);
 	KUNIT_EXPECT_EQ(test, dm_state->crc_skip_count, 0);
@@ -618,7 +618,7 @@ static void dm_test_crtc_set_crc_source_none_commit(struct kunit *test)
 
 	ret = amdgpu_dm_crtc_set_crc_source(&acrtc->base, "none");
 
-	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
+	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_EQ(test, dm_state->crc_skip_count, 0);
 }
 
-- 
2.56.1

