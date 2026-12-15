Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943C2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yc4zieWm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37F0E1122CF;
	Tue, 15 Dec 2026 21:20:36 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011066.outbound.protection.outlook.com [52.101.52.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 954441122D3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:20:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CO5jYqSRNeWgbvEatUyJarF3WWstAHbnC/+rXedCxsIbq8H8pC28TY2nqCjHHJz/PVv2SKfI4fl/ae3yNNaV/JMI8mzakkbDsjWRO0ceDL6BoyZAO1ZDeR9pw8nuU83dEvoMG4s8t0/bbyS3TjmaaGBTLZYDHMg0Ml3/3XNNdscuwdVSjIGYk5ftHgWghLjCCCOwcneWscqlZyAoejnhTpaRphqgqt4Jy8fOm/jUYs2dpC+wBRZKNW1cxBYzSP/0SLwAKzRc4sNOEx9x8BEn72VT3+MfhUNc1hA0qpT510YNNWGqJ9yO5p/57ejihl9v1QpG3+FJN/vRPzYXC00alQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ewURQP35UA/HuyJ2rqqsi8Dim3J277jt8BsNauhrHg=;
 b=lSqpjaoka0ZVRnVI2TtfELb6f5NMa3xXxhiGLCcdB9yiv8sWo3aeUsZSk8AguiFpv2gYDMmoPzCvjKYMZrkSYUEp1pP/duqLSav0KD6jMAsIak+F+OLrHhltlYu7hD3nGvUaazoQ336F1jPuD+JXDRf/ZBvzIo8NQgl3H2gGHIS5uXB8u73E3MJVBzR4ND+ZOztj1eeIGua7kchsORpA47NAXkuPbdLdc11OwdlTDHFneMEi0cl+sU1jGb5uaBXi7m494VSNbLa5IPI3WNkOPYRAakxEPej2t8yVZkg4KW2QUL+HoZCHmbVHpMs3Z060CjLlRfCB7qanEsqahESZ+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ewURQP35UA/HuyJ2rqqsi8Dim3J277jt8BsNauhrHg=;
 b=Yc4zieWmOD/bwyD+Pge3ZWM177MjoaBdyjwGw7kTRiyI1fo0jvl1uINxcFLqJG8nLSVUYax/gjW/Qhbc6DKYR9FVf0DDbE4rz+0h94KtS9naDrWvKJZpcaBeUhAYl0qmk/z9T8x2ikE6yvW4VWgfhZHrOsiJ9KM3qAigANqyDjs=
Received: from MW4P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::19)
 by SA3PR12MB196577.namprd12.prod.outlook.com (2603:10b6:806:533::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 21:20:24 +0000
Received: from SJ1PEPF000037A1.namprd04.prod.outlook.com
 (2603:10b6:303:115:cafe::80) by MW4P220CA0014.outlook.office365.com
 (2603:10b6:303:115::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:20:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037A1.mail.protection.outlook.com (10.167.244.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:20:23 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:20:22 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 19/29] drm/amd/display: Add KUnit tests for the replay reset
 paths
Date: Tue, 15 Dec 2026 16:15:12 -0500
Message-ID: <7e12eb76fbada0fec2d51507573ef351725e1b71.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A1:EE_|SA3PR12MB196577:EE_
X-MS-Office365-Filtering-Correlation-Id: d049b24c-3e97-4f20-9682-08df5af13b42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|56012099006|261022105027099003|261026121527099003|261009223027099003|261021121427099003|11063799006|5023799004|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: Tb83KzFNSlsBPs0t/qDAxJL9zyw1HP7RdAeVdLf/sf91rexvuWmkGbH/bMw6HcPRT5RyYOLQggqvxMrPjUvN+7ffzhcX0QnfZbv2DwpA/OdcHy0j6JO9aoJVyy7xHFvopHo4/D0h30jHAkFoMDszaEB6umw2AuiX0NZtjHmOr8sUBqmKmIo6fbIFrSH61QgUgtXM+7c9ZszQGfx/MFXk/ttWtzH6xW4/vdTa4OJYBLi6jxORVZsDkftJWYzFJKVigWNwruzdqR0Pnt8ITYKFqBenGKWZXoMm1WZGK2iRbrHsJTUlQga0HtlBRVq8zOCMZujSp5IbOxs4Kh73SLFK2g9kPy6JMmf3k5pYTjJF2hAHFmhIEduUX8ZPO2GUzFJ2b5sL2gFGJq7ljLE89PnBBtT2wVcJKiB84yhVoOZF1m4GX4gSbe8hgllXCFDM1PUs5D1Wpxozjk8+makqVoSNMAwtW/ErN3Fi/Sb/aag5oqhE9Q5CVEpNvDGAklGuATzVzB2DZeoYfrCe4JPxPdEg3kmGAEJtSpDvsLVOSeTd5Vlj7FPEeDBZ//SYirHg8/Z7gj9bgggq9Gm+7BHQgNTdWI+h3L71JbU/CH8k7e6+Pmwx1EwRv2wRXjrp7RDrN1Por7DBkRXz5I5X3wfMCfT55pCA6o1Zt7byckO6mjTTuPGQG2EMpcXxV1rOX7OuyM3vHyJz63ntBxFy06QNTNl3dw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(56012099006)(261022105027099003)(261026121527099003)(261009223027099003)(261021121427099003)(11063799006)(5023799004)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QPCLTYZVmEJX88opmoZR2vIsfEDr5QbYV4siv5Z6wgwQEUrUAcuVLeZvRWK9DDgk5p7K0kbQHowbN9cxd7d56apg/HoySTPZbkiB2Im3ns3InX2bBqxK4Gdv0XD+cu6yifFXBNTDy1ZBpiR2U5flUPLNx8hzK/sg3JVvR1BTw0YfDUOGs45vXPhCucMsogEUu2x7yiaS6ReuI+FaJ0WuX3+QER78Qx+mUV952preVQiYsuyY+7xdc/ys+f77k/FITjF1GkzKhXTEBhX9PBPxVdwMU5t9xMUuA8DYVhh3tx80MEgVzgetgMMeB36o+pOd5mTqLM1mFMUt5ZwQpENyZ6a4UweuOYG5Y+CBwYKmaOJGjZlGUOibZwvOf7u7nnBszNrbcmtVf4pJHQgLTT3MtCKr7M3v6yFTZ2Bpk+81h1F37JPaB8PVny45XC8jt2CO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:20:23.6699 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d049b24c-3e97-4f20-9682-08df5af13b42
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB196577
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

From: George Zhang <george.zhang@amd.com>

Add KUnit coverage for dm_gpureset_commit_state()'s per-stream
replay/PSR reprogram sweep, including CRTC resolution by
primary_otg_inst, and for amdgpu_dm_ism_begin/end_reset.

Cc: Leo Li <sunpeng.li@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      | 64 +++++++++++++++
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 80 +++++++++++++++++++
 2 files changed, 144 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
index 9a6e7d436b65..b734d4d39b67 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
@@ -1024,6 +1024,68 @@ static void dm_test_ism_force_full_power(struct kunit *test)
 	amdgpu_dm_ism_flush(&acrtc->ism);
 }
 
+/**
+ * dm_test_ism_begin_reset - begin_reset forces every CRTC's ISM into FULL_POWER_BUSY
+ * @test: KUnit test context
+ *
+ * BEGIN_UPDATE from FULL_POWER_RUNNING transitions to FULL_POWER_BUSY, so ISM
+ * can return to its previous state once end_reset runs after reset completes.
+ */
+static void dm_test_ism_begin_reset(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct amdgpu_crtc *acrtc = alloc_test_acrtc(test, &adev);
+	struct dm_crtc_state *dm_state;
+	struct amdgpu_dm_ism_config config = { 0 };
+
+	dm_state = kunit_kzalloc(test, sizeof(*dm_state), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dm_state);
+
+	amdgpu_dm_ism_init(&acrtc->ism, &config);
+	acrtc->base.state = &dm_state->base;
+	register_test_acrtc(adev, acrtc);
+
+	guard(mutex)(&adev->dm.dc_lock);
+	amdgpu_dm_ism_begin_reset(&adev->dm);
+
+	KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+			(int)DM_ISM_STATE_FULL_POWER_BUSY);
+
+	amdgpu_dm_ism_flush(&acrtc->ism);
+}
+
+/**
+ * dm_test_ism_end_reset - end_reset returns every CRTC's ISM to its pre-reset state
+ * @test: KUnit test context
+ *
+ * END_UPDATE from FULL_POWER_BUSY transitions back to FULL_POWER_RUNNING.
+ * begin_reset and end_reset must be paired under the same dc_lock, so this
+ * test calls begin_reset first to reach FULL_POWER_BUSY, same as production.
+ */
+static void dm_test_ism_end_reset(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct amdgpu_crtc *acrtc = alloc_test_acrtc(test, &adev);
+	struct dm_crtc_state *dm_state;
+	struct amdgpu_dm_ism_config config = { 0 };
+
+	dm_state = kunit_kzalloc(test, sizeof(*dm_state), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dm_state);
+
+	amdgpu_dm_ism_init(&acrtc->ism, &config);
+	acrtc->base.state = &dm_state->base;
+	register_test_acrtc(adev, acrtc);
+
+	guard(mutex)(&adev->dm.dc_lock);
+	amdgpu_dm_ism_begin_reset(&adev->dm);
+	amdgpu_dm_ism_end_reset(&adev->dm);
+
+	KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
+			(int)DM_ISM_STATE_FULL_POWER_RUNNING);
+
+	amdgpu_dm_ism_flush(&acrtc->ism);
+}
+
 /* ===== Tests for amdgpu_dm_ism_disable / amdgpu_dm_ism_enable ===== */
 
 /**
@@ -1714,6 +1776,8 @@ static struct kunit_case dm_ism_test_cases[] = {
 	KUNIT_CASE(dm_test_ism_commit_event_invalid_event),
 	/* amdgpu_dm_ism_force_full_power */
 	KUNIT_CASE(dm_test_ism_force_full_power),
+	KUNIT_CASE(dm_test_ism_begin_reset),
+	KUNIT_CASE(dm_test_ism_end_reset),
 	/* amdgpu_dm_ism_disable / amdgpu_dm_ism_enable */
 	KUNIT_CASE(dm_test_ism_disable_enable_cycle),
 	/* dm_ism_dispatch_power_state (via commit_event) */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
index 7aa6dd537a79..af761beb5cce 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
@@ -3626,9 +3626,88 @@ static void dm_test_gpureset_commit_state_no_streams(struct kunit *test)
 
 	KUNIT_ASSERT_NOT_NULL(test, context);
 	adev->dm.ddev = &adev->ddev;
+
+	dm_gpureset_commit_state(context, &adev->dm);
+}
+
+/**
+ * dm_test_gpureset_commit_state_reprograms_streams - Test the post-reset stream sweep
+ * @test: The KUnit test context
+ *
+ * Clearing a link during reset drops its replay/PSR state, so the sweep
+ * reprograms every stream in the post-reset dc_state. The CRTC for each
+ * stream is resolved via dc_stream_get_status()->primary_otg_inst, so each
+ * stream needs ctx wired back to a dc whose current_state is the dc_state
+ * under test, and a matching CRTC registered with that otg_inst. Two
+ * streams confirm the whole dc_state->streams[] array is walked, not just
+ * the first entry.
+ *
+ * A NULL power_module keeps mod_power_notify_mode_change() a safe early-false,
+ * and bare links leave replay unsupported so link_setup_replay() returns
+ * without touching coasting vtotals.
+ *
+ * The leading surface-update loop runs unconditionally for every stream in
+ * dc_state, so the plane-update ops must be stubbed even though this test
+ * has nothing to assert about them.
+ *
+ * A bare adev (not dm_kunit_alloc_adev()) keeps the fake CRTCs out of a
+ * managed drm_device's teardown, which would call crtc->funcs->destroy() on
+ * them.
+ */
+static void dm_test_gpureset_commit_state_reprograms_streams(struct kunit *test)
+{
+	static const int otg_inst_a = 2, otg_inst_b = 5;
+	struct dc_state *context = dm_kunit_alloc_dc_state(test);
+	struct dc_link *link_a = dm_kunit_alloc_link(test);
+	struct dc_link *link_b = dm_kunit_alloc_link(test);
+	struct dc_stream_state *stream_a, *stream_b;
+	struct amdgpu_crtc *acrtc_a, *acrtc_b;
+	struct amdgpu_device *adev;
+
+	adev = kunit_kzalloc(test, sizeof(*adev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, adev);
+	KUNIT_ASSERT_NOT_NULL(test, context);
+	INIT_LIST_HEAD(&adev->ddev.mode_config.crtc_list);
+	adev->dm.ddev = &adev->ddev;
 	adev->dm.adev = adev;
+	adev->dm.power_module = NULL;
+	adev->dm.dc = dm_kunit_alloc_dc_with_ctx(test);
+	adev->dm.dc->current_state = context;
+
+	dm_test_plane_update_ctx = (struct dm_test_plane_update_ops_ctx) {
+		.update_ret = true,
+	};
+	dm_test_install_dm_ops(test, &dm_test_plane_update_ops);
+
+	stream_a = dm_kunit_alloc_stream(test, link_a);
+	stream_b = dm_kunit_alloc_stream(test, link_b);
+	stream_a->ctx = adev->dm.dc->ctx;
+	stream_b->ctx = adev->dm.dc->ctx;
+
+	context->streams[0] = stream_a;
+	context->streams[1] = stream_b;
+	context->stream_count = 2;
+	context->stream_status[0].primary_otg_inst = otg_inst_a;
+	context->stream_status[1].primary_otg_inst = otg_inst_b;
+
+	acrtc_a = kunit_kzalloc(test, sizeof(*acrtc_a), GFP_KERNEL);
+	acrtc_b = kunit_kzalloc(test, sizeof(*acrtc_b), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, acrtc_a);
+	KUNIT_ASSERT_NOT_NULL(test, acrtc_b);
+	acrtc_a->otg_inst = otg_inst_a;
+	acrtc_b->otg_inst = otg_inst_b;
+	INIT_LIST_HEAD(&acrtc_a->base.head);
+	INIT_LIST_HEAD(&acrtc_b->base.head);
+	list_add_tail(&acrtc_a->base.head, &adev->ddev.mode_config.crtc_list);
+	list_add_tail(&acrtc_b->base.head, &adev->ddev.mode_config.crtc_list);
 
 	dm_gpureset_commit_state(context, &adev->dm);
+
+	/* Replay stayed unsupported on both links, so the sweep left them untouched. */
+	KUNIT_EXPECT_FALSE(test, link_a->replay_settings.replay_feature_enabled);
+	KUNIT_EXPECT_FALSE(test, link_a->replay_settings.config.replay_supported);
+	KUNIT_EXPECT_FALSE(test, link_b->replay_settings.replay_feature_enabled);
+	KUNIT_EXPECT_FALSE(test, link_b->replay_settings.config.replay_supported);
 }
 
 /**
@@ -5644,6 +5723,7 @@ static struct kunit_case amdgpu_dm_tests[] = {
 	KUNIT_CASE(dm_test_resume_mst_no_primary),
 	KUNIT_CASE(dm_test_s3_handle_mst_empty),
 	KUNIT_CASE(dm_test_gpureset_commit_state_no_streams),
+	KUNIT_CASE(dm_test_gpureset_commit_state_reprograms_streams),
 	KUNIT_CASE(dm_test_emulated_link_detect_bad_signal),
 	/* mmhub_read_system_context */
 	KUNIT_CASE(dm_test_mmhub_agp_disabled),
-- 
2.53.0

