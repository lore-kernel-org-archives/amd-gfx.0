Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C9D606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MJQJn7or
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 522591125A8;
	Wed,  9 Dec 2026 19:09:43 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012043.outbound.protection.outlook.com [52.101.53.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62D831125B0
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ju+1Gm4fYWZWyu0SpUsNkuNONDpdjX0vwQG8Qtweb6TT2Pi73m1fJ+2ed1dqtXyDPMl6Pmkvbh9dnBiXpyqGAukNr6Nn3N4IZxhruSP8P7iseySzYHGSfxbFW3yVjt+YR7jcXBFuQnAofnwtZasiNOt52QIV5qFodEvcnckpMoDY1nOUJcUPW9JrCWPiQGM6VyXvwC/v8yBrZGRWl9w7Osk0vdU7dxjgveEj5GsX2CSmJmEfCHxMCk897HY6ui8s4Vz5PFshru5Nzw0P73A/OF1lHx5LFGVlte1lVlKYR/nXND3ZAWso/2MprwYmdOB6h0Yg72sC4oD9aeXfucjIUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mqFgQ2OrEWCcCcagpEsCG6qlkR1Xc+JhVhBG4q7vqe8=;
 b=pQ8RSXzozkpKCp+rknVhOD6D+fFNVAESH8IVNpsdKJnOwVfV92wyl84Evsc/17uf2yx/amEu0PO4sgWBz3I8OMicqWPAZGJMM3tf3E8gYrRlQi4oO6EsGfHX44poBYFdy+L3qxZvgbSc/TGYnReZccdtdhQpKbzz4YMsR8maob8J2B6/e5NFzbIWZVGJ9ZMDYd3G1yg5LMuZ27jKoAfKKCSxowug129KF6ljHXFjE/doUWG9PrBdTznSWn/afvOviA2/vt+zU9NbeuVaW4VuNjkiuvdTVInBO/wUP0WKtBzW6WWtJfDvlSFQvaxCjbqDmM5xOpxWkV3qbk/UeGPtVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mqFgQ2OrEWCcCcagpEsCG6qlkR1Xc+JhVhBG4q7vqe8=;
 b=MJQJn7orTZDIZkYV7bfewfv2vMZCAC3MrUEPmGEAgxn58ICHXU4rJNWJNa5HiGkdiQOFoA53eFBH5MaIz+hSOtYK8y0rhOnm8U/sUZUkDTzpzqTMT+kHDbT1a1yruHsU3MeQikKt9+zFSkZ3MQlzoY6/DftZUKenpVQdklOdhnw=
Received: from SJ0PR03CA0150.namprd03.prod.outlook.com (2603:10b6:a03:33c::35)
 by DS7PR12MB8203.namprd12.prod.outlook.com (2603:10b6:8:e1::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:26 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:a03:33c:cafe::22) by SJ0PR03CA0150.outlook.office365.com
 (2603:10b6:a03:33c::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Wed, 9
 Dec 2026 19:09:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:25 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:24 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:23 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:18 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 18/52] drm/amd/display: Clamp brightness to max in
 convert_brightness_to_user()
Date: Wed, 9 Dec 2026 14:04:06 -0500
Message-ID: <20261209190716.1867917-19-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|DS7PR12MB8203:EE_
X-MS-Office365-Filtering-Correlation-Id: 66e77832-2c36-4367-2eb9-08df5627f13e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: Sv2dVdnKdvl1vBnzuw9GIqzG+sE96STVXBoWgD2N3X6qlH8C2cnExwA4UD46GZG+eKHWipHPXAskkRT3mGssF41GHg0vKKwMBr4rw5vQ+VNSId4ycui9b7ABXJxgFiXTAdOvVEhSeEJH8URp1iVfj8eurhUwP08I+8N7QNmsCgAEIfGNQZy/xv6UBhSZ8Hoe3OseLLxUH+06kJl8kTyh/CovW28gQegmwpgqvCu+pL27O451R+3ZcabCyfGvLpIftAvAg0R0wS09/2GhCmbyI0AoYi0+OKsdU41sQX7k4+TQUw+LU+3t4Wypxp2j5Wm18Ep2cfhoCZ5CQ8FRwmZxm8tuNrZuIdFrQudUGf7cHWqE4Xb+nc73+kHYdFZEfJZqvQXV/Q28TmYqQ8il3DpWRk0GG/bEq7MdCx2erXBSAlx1f820DyP9k9y72+ERSj1Yce0LlGzqVExIbAS3p6cGxpC2i3ctUT+mtrgU5CBywr2JpafxZcjRMihBaWvya91yVmcnqujMZgytX/9K158cgAs2Vur9HQtIV22uAf5c/SPrd77PGzOXrKxGRmgZvSoSFthkw1WiMNidgLoomRFXEzfM0SIxs4HXk9tBPWhA71C7kxv6cMkI0+38gfDMbXFYleBhhtsHdPpyY1iHHuoG1JeylVNcoWkzUu4zHPvVcRiE9x2dm1+cTAGnoAy+xcYXCfxLqRNPIBfEav52HFn2HA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sFIAe3mOvhz7o7ydDWn8SQG6EKKw0/uCf0s9ODzwCjZ22Y+QCYJx3PfHALl9vuIfbtk/IdAVk0cOsVgsrZqpL+2gL1tSC9r79wnvSXkjvG0hKhSv9M2lYS3jNomk+W0pcqFmYFGL24wIWz+82wy13arjPvWFrEaeRk/nFjXlKIHXW68KN+pyFuRLmmkqESNe8CEd9hRKhH8qVL7S9kyhAZA20/3c6fb/6oDUTHm3O/J8ZeBsOmYv9VRddtpq3URL1Ox/4gCCIxsbBHDQcINnauNrJhyW7TsnuqLNOXtwm4KEC5YpMe3weNQBJet/C8jPbxXqmanJWug1p0dX3rtAN3cpAnrnZiyKSEzBuwGvgrq3MZlwvBNCIvXcXgn35AbZj8z1GHDB9aVdjuDZc86tPcPetN5cC1H7/8KPyzJ7DZ1d3VAxa3HaNVCESc5VfSWH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:25.9890 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 66e77832-2c36-4367-2eb9-08df5627f13e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8203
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
convert_brightness_to_user() bounds its input only from below. On the
AUX path it gets the panel's reported average nits, which can exceed
max, and the rescaled result then wraps in the u32 return (an all-ones
read gives 8404021) or becomes a negative int in
amdgpu_dm_backlight_get_brightness(). If min == max it divides by
zero.

[how]
Return max for brightness at or above max. Inputs in [min, max] are
unchanged. Update the KUnit case that expected extrapolation and add
an AUX case with a U32_MAX average.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_backlight.c   |  2 ++
 .../tests/amdgpu_dm_backlight_test.c          | 24 +++++++++++++++++--
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
index f821da31c9f0..eabda0174f58 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
@@ -160,6 +160,8 @@ u32 convert_brightness_to_user(const struct amdgpu_dm_backlight_caps *caps,
 
 	if (brightness < min)
 		return 0;
+	if (brightness >= max)
+		return max;
 	/* Rescale min..max to 0..max */
 	return DIV_ROUND_CLOSEST_ULL((u64)max * (brightness - min),
 				 max - min);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
index 2bb5e5a4ae8d..26d55e8935d5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
@@ -1405,10 +1405,29 @@ static void dm_test_brightness_to_user_above_max(struct kunit *test)
 
 	get_brightness_range(&caps, &min, &max);
 
-	/* brightness above max → result > max (linear extrapolation) */
+	/* brightness above max → clamped to max */
 	result = convert_brightness_to_user(&caps, max + 1000);
 
-	KUNIT_EXPECT_GT(test, result, max);
+	KUNIT_EXPECT_EQ(test, result, max);
+}
+
+/**
+ * dm_test_brightness_to_user_aux_above_max - Test AUX brightness to user above max
+ * @test: The KUnit test context
+ */
+static void dm_test_brightness_to_user_aux_above_max(struct kunit *test)
+{
+	struct amdgpu_dm_backlight_caps caps = {};
+	unsigned int min, max;
+
+	caps.aux_support = true;
+	caps.aux_min_input_signal = 1;
+	caps.aux_max_input_signal = 512;
+
+	get_brightness_range(&caps, &min, &max);
+
+	/* panel-reported average far above max must not wrap in the u32 result */
+	KUNIT_EXPECT_EQ(test, convert_brightness_to_user(&caps, U32_MAX), max);
 }
 
 /**
@@ -1966,6 +1985,7 @@ static struct kunit_case dm_backlight_test_cases[] = {
 	KUNIT_CASE(dm_test_brightness_to_millipercent_aux),
 	KUNIT_CASE(dm_test_millipercent_to_user_pwm),
 	KUNIT_CASE(dm_test_brightness_to_user_above_max),
+	KUNIT_CASE(dm_test_brightness_to_user_aux_above_max),
 	KUNIT_CASE(dm_test_brightness_range_zero_signals),
 	/* amdgpu_dm_backlight_fill_props */
 	KUNIT_CASE(dm_test_backlight_fill_props_ac_linear),
-- 
2.43.0

