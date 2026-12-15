Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF34E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4W7/tn6J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F5661122F8;
	Tue, 15 Dec 2026 21:22:22 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012017.outbound.protection.outlook.com [52.101.48.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 439031122F8
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:22:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cvvQLDjqhrRWmxWoKsxPg3Tk7JH3YW15s6uL25QKu1rEzhSqaEhgdqYFQCB8nXIkiCEMuAChuz7aiVoGSOV/ebTOamE9wex3TPiZ7Zyb6NPXmrT7ZeWAlMgl4btX+GFmiwrSkycmCpj/T0rapEB2JvCUPzRqivGDrgPS1cvp+GW8uEwGNmY3sRnobidtba/UE5I3w7EFrO+URSO23jBdKwtCxXyvOaTVFQa9ViRXKLBy9PoIGZBA/xydJ1BqITbexPUSux841Lnx1YeT+IB9LI2PhqdPX5gFUNNG4ZrTFs8PTDqaQeBPUWwv5kgCDiXs3MO0pVpzwwViPg+IgHqknA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yLTqNNPVWDh7gRHPjaNvx9GU4iCjGXdxLcInWNgGKEM=;
 b=Gtoa5WAnZaJUr2YUKAccjdIue6e3Ofl8vH0uGQc/J9PE1rLGPGvqlsVPY85e9u3DNQbcg3MKHDkNHZr6EP6x5s+U0fc4yc5GYyQmdxgUEcpDzuUVoyABn12IgsWoHyPaNn4eAvcTmVwjVzcPLmnKrm3yjL1qqCirDXKwvZKvIHbR6VJp5jbOjGW6Eze4jVjPhzJV1PreQumtrxqV830xuewbwZJFR8X8evuw3errH3s8q/7TwNYJEnHsqml2KxjrOaGI35vlowWI6Kg9s5Bt/pq9vcuP78ekxIz1cm/buA1DwZzo+oAI+3gr44IWkoiJ9g2KwVVpABVkIdpXKo1bRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yLTqNNPVWDh7gRHPjaNvx9GU4iCjGXdxLcInWNgGKEM=;
 b=4W7/tn6JqpIUuvQhqmKPMa+D1tNC3JMgPkbIRviocjLb0jIDw9ozpi/0RIuXIKAfucBeMvyXFzbwtfCzyBP45ZsQSjW9OLqART6DR2+V5+GzKujELRT9fbrjB341W7+I458zE6NUUn/jsAJVfFrd23wcQ0fRzieZR8UWgDZSqV8=
Received: from MW4PR02CA0023.namprd02.prod.outlook.com (2603:10b6:303:16d::16)
 by DS7PR12MB9549.namprd12.prod.outlook.com (2603:10b6:8:24e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:22:09 +0000
Received: from MWH0EPF000DD30C.namprd05.prod.outlook.com
 (2603:10b6:303:16d:cafe::16) by MW4PR02CA0023.outlook.office365.com
 (2603:10b6:303:16d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:22:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30C.mail.protection.outlook.com (10.167.249.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:22:08 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:22:07 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>
Subject: [PATCH 25/29] drm/amd/display: Add SCALING_FILTER plane property
Date: Tue, 15 Dec 2026 16:15:18 -0500
Message-ID: <3fb7938eef591a0642b85e5daefe540e1c381783.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30C:EE_|DS7PR12MB9549:EE_
X-MS-Office365-Filtering-Correlation-Id: 78e7ab6d-b906-4f89-32cc-08df5af17a01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|21046099003|6133799003|3023799007|18002099003|22082099003|261026121527099003|261021121427099003|261022115727099003|261021123027099003|261102123227099003|261009223027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Pibi5h2UGOuaP6HiZMN3PKtm8tlFEZDLvjk08/eN5oZlNnRcxjFQnMqTFguontEX/vyt0Msj1Xyrt+DP2mcd0y1ZL51ca6qJzJxPLxwDh6yN79iq6cocbHukQhwPz7E4MMA3Y9qYy/A4I0jbDG5fkYpVfGxReYqS/s3oZKYcqCwL23mVv1uX3TZ6R/w9kgWW5LqnnpCTQc46+tFJjKwPHTNL9wprinCV+4HR+jWRBno0MxEFV2VOc0K06fqh1c3AqoxnK2wkIXGWx6hSMQpAB3gp2QRap/kxiXna7HzrtkCM+mNgRc71ofTOQk0k2zHaAZxZw0c/+KoJeSNjdNskr2Svj0fYNi91N8XeFKjvYjhcJmn4a82ZetEOqJ1JLA+uj6jeHZupJ69DxMMSskCNVriVS+PIiiKIEjS4OYalk4s7fL404vkb6AX5UO9/3fq/+nE4TA8x1T/ng/Y+Q+O9bvwc56++ZWHWoebG1bbD6exyyZreQX85hCHF1PeHCH+kGePYXsl+jVw5hoqCF7xKioQAVZg527Owr6Eg0Ea1KTbAz/8ir3bRlRp+inNjmmCeyaedCVM7299DBl66uhDaaz8YNDQyluBK3NU4ENT0ZANLlO00Vm49g8JVkZAsfRFDlIobvZP7wYZBzPMH76qHlZIr65LIMNFSMXIYkH2QmR8mCiGUs0UqDC5HE/Xtt3JJymu2+vtv9vYUI2Q80cm2eA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(21046099003)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261022115727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FpjH2GfrJpOgADnGqwYDF6ln/AFpg1G5juMrCZOL09Fr1ybsuxFLmEiSB/V2oXGIvUQbW4EDNMJECClUUGjXc9k6ay5aj2/CRb2Blll7Yw5lrYxlA7bStq3gV3hCNn1Po5BobhMl4CCTs4Qa6tIAfHLf/NkZviEGq+gnTK5iqFyngiipeGKa1W/WQBrLof4sWnZgX4IQCxUpPHGMxAFWyHEF29uVngGbIQLgWEsINlgTroAwLDHUNllKevb/5O7MiqzJ4Xic/BsY2nEfWbrao0UaTnHdjAK5bmuMeUnnAYFhfq7SP/qr87X1izIZOxKVesu0CrDCwaCYVtllvZ5OLTvOTAAfqE46/P0OuHiyYGNNQESg0GqtGzNzgVDksqUSJOOxulXK9tDzsic6POYRcvIwhH0jlrJdfLNSyq48jtFfcqnqfNkS/4OjP+p7dmnE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:22:08.9261 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78e7ab6d-b906-4f89-32cc-08df5af17a01
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9549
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Harry Wentland <harry.wentland@amd.com>

[Why]
kms_colorop compares unscaled output pixel by pixel. DC picks
multi-tap filters by default, which blur subsampled chroma even when
luma is unscaled. DRM has a generic plane SCALING_FILTER property, so
IGT can ask for unfiltered output without amdgpu-specific knobs.

[How]
Expose SCALING_FILTER (Default, Nearest Neighbor) on non-cursor DCN
planes. DCE planes do not get it, because the DCE scaler needs at least
2 vertical taps when scaling and cannot honour 1 tap.

For Nearest Neighbor, request 1 tap on luma and chroma through the DC
scaling_quality. SPL only uses requested taps when integer_scaling is
set, so set that too. Other DCN generations use the requested taps
directly and ignore the flag. Default keeps the existing tap selection.

KUnit covers the Default and Nearest Neighbor mapping, and the property
creation on DCN planes, DCE planes, planes without plane caps, and
cursor planes.

Cc: Leo Li <sunpeng.li@amd.com>
Signed-off-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../amd/display/amdgpu_dm/amdgpu_dm_plane.c   | 30 +++++-
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    | 97 +++++++++++++++++++
 2 files changed, 125 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index 53d5502fbd23..986160eee6fc 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -1508,9 +1508,23 @@ int amdgpu_dm_plane_fill_dc_scaling_info(struct amdgpu_device *adev,
 		return -EINVAL;
 
 	/*
-	 * The "scaling_quality" can be ignored for now, quality = 0 has DC
-	 * assume reasonable defaults based on the format.
+	 * Quality 0 has DC assume reasonable defaults based on the format.
+	 * Nearest neighbor is the exception: 1 tap on luma and chroma
+	 * replicates pixels, including the 2x chroma upsample of subsampled
+	 * YUV, instead of filtering them.
+	 *
+	 * SPL only uses the requested taps when integer_scaling is set. The
+	 * flag also turns off EASF and ISHARP, which only make sense with
+	 * multiple taps. Other DCN generations use the requested taps as is
+	 * and ignore the flag.
 	 */
+	if (state->scaling_filter == DRM_SCALING_FILTER_NEAREST_NEIGHBOR) {
+		scaling_info->scaling_quality.h_taps = 1;
+		scaling_info->scaling_quality.v_taps = 1;
+		scaling_info->scaling_quality.h_taps_c = 1;
+		scaling_info->scaling_quality.v_taps_c = 1;
+		scaling_info->scaling_quality.integer_scaling = true;
+	}
 
 	return 0;
 }
@@ -2311,6 +2325,18 @@ int amdgpu_dm_plane_init(struct amdgpu_display_manager *dm,
 		drm_plane_create_rotation_property(plane, DRM_MODE_ROTATE_0,
 						   supported_rotations);
 
+	/*
+	 * DCN only. The DCE scaler takes at least 2 vertical taps when
+	 * scaling and rejects the 1 tap Nearest Neighbor asks for.
+	 */
+	if (plane->type != DRM_PLANE_TYPE_CURSOR &&
+	    plane_cap && plane_cap->type == DC_PLANE_TYPE_DCN_UNIVERSAL) {
+		unsigned int filters = BIT(DRM_SCALING_FILTER_DEFAULT) |
+				       BIT(DRM_SCALING_FILTER_NEAREST_NEIGHBOR);
+
+		drm_plane_create_scaling_filter_property(plane, filters);
+	}
+
 	if (amdgpu_ip_version(dm->adev, DCE_HWIP, 0) > IP_VERSION(3, 0, 1) &&
 	    plane->type != DRM_PLANE_TYPE_CURSOR)
 		drm_plane_enable_fb_damage_clips(plane);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
index 0a8bebed0c66..f9f675c2fc4d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
@@ -346,6 +346,16 @@ static void dm_test_fill_dc_scaling_info(struct kunit *test)
 	state.crtc_w = 100;
 	state.crtc_h = 100;
 	KUNIT_EXPECT_EQ(test, amdgpu_dm_plane_fill_dc_scaling_info(adev, &state, &info), 0);
+	KUNIT_EXPECT_EQ(test, info.scaling_quality.h_taps, 0);
+	KUNIT_EXPECT_FALSE(test, info.scaling_quality.integer_scaling);
+
+	state.scaling_filter = DRM_SCALING_FILTER_NEAREST_NEIGHBOR;
+	KUNIT_EXPECT_EQ(test, amdgpu_dm_plane_fill_dc_scaling_info(adev, &state, &info), 0);
+	KUNIT_EXPECT_EQ(test, info.scaling_quality.h_taps, 1);
+	KUNIT_EXPECT_EQ(test, info.scaling_quality.v_taps, 1);
+	KUNIT_EXPECT_EQ(test, info.scaling_quality.h_taps_c, 1);
+	KUNIT_EXPECT_EQ(test, info.scaling_quality.v_taps_c, 1);
+	KUNIT_EXPECT_TRUE(test, info.scaling_quality.integer_scaling);
 }
 
 /**
@@ -3246,6 +3256,89 @@ static void dm_test_plane_init_creates_color_pipeline(struct kunit *test)
 	KUNIT_EXPECT_NOT_NULL(test, plane->color_pipeline_property);
 }
 
+/**
+ * dm_test_plane_init_creates_scaling_filter() - Verify SCALING_FILTER creation.
+ * @test: KUnit test context.
+ *
+ * Verify if a non-cursor DCN plane gets the SCALING_FILTER property with the
+ * Default and Nearest Neighbor filters.
+ */
+static void dm_test_plane_init_creates_scaling_filter(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+	struct dc_plane_cap *cap;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	cap = kunit_kzalloc(test, sizeof(*cap), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, cap);
+	cap->type = DC_PLANE_TYPE_DCN_UNIVERSAL;
+
+	KUNIT_ASSERT_EQ(test, amdgpu_dm_plane_init(&adev->dm, plane, 1, cap), 0);
+
+	KUNIT_ASSERT_NOT_NULL(test, plane->scaling_filter_property);
+	KUNIT_EXPECT_EQ(test, plane->scaling_filter_property->num_values, 2);
+}
+
+/**
+ * dm_test_plane_init_no_scaling_filter_dce() - Verify no property on DCE planes.
+ * @test: KUnit test context.
+ *
+ * Verify if a DCE plane does not get the SCALING_FILTER property.
+ */
+static void dm_test_plane_init_no_scaling_filter_dce(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+	struct dc_plane_cap *cap;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	cap = kunit_kzalloc(test, sizeof(*cap), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, cap);
+	cap->type = DC_PLANE_TYPE_DCE_RGB;
+	KUNIT_ASSERT_EQ(test, amdgpu_dm_plane_init(&adev->dm, plane, 1, cap), 0);
+	KUNIT_EXPECT_NULL(test, plane->scaling_filter_property);
+}
+
+/**
+ * dm_test_plane_init_no_scaling_filter_no_caps() - Verify no property without caps.
+ * @test: KUnit test context.
+ *
+ * Verify if a plane without plane caps does not get the SCALING_FILTER
+ * property.
+ */
+static void dm_test_plane_init_no_scaling_filter_no_caps(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	KUNIT_ASSERT_EQ(test, amdgpu_dm_plane_init(&adev->dm, plane, 1, NULL), 0);
+	KUNIT_EXPECT_NULL(test, plane->scaling_filter_property);
+}
+
+/**
+ * dm_test_plane_init_no_scaling_filter_cursor() - Verify no property on cursors.
+ * @test: KUnit test context.
+ *
+ * Verify if a DCN cursor plane does not get the SCALING_FILTER property.
+ */
+static void dm_test_plane_init_no_scaling_filter_cursor(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+	struct dc_plane_cap *cap;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	plane->type = DRM_PLANE_TYPE_CURSOR;
+	cap = kunit_kzalloc(test, sizeof(*cap), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, cap);
+	cap->type = DC_PLANE_TYPE_DCN_UNIVERSAL;
+
+	KUNIT_ASSERT_EQ(test, amdgpu_dm_plane_init(&adev->dm, plane, 1, cap), 0);
+	KUNIT_EXPECT_NULL(test, plane->scaling_filter_property);
+}
+
 static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_is_video_format() */
 	KUNIT_CASE(dm_test_plane_is_video_format_known_video),
@@ -3351,6 +3444,10 @@ static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_init() */
 	KUNIT_CASE(dm_test_plane_init_creates_optional_properties),
 	KUNIT_CASE(dm_test_plane_init_creates_color_pipeline),
+	KUNIT_CASE(dm_test_plane_init_creates_scaling_filter),
+	KUNIT_CASE(dm_test_plane_init_no_scaling_filter_dce),
+	KUNIT_CASE(dm_test_plane_init_no_scaling_filter_no_caps),
+	KUNIT_CASE(dm_test_plane_init_no_scaling_filter_cursor),
 	{}
 };
 
-- 
2.53.0

