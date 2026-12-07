Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F610606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hztaGOY7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3900C10F1A0;
	Mon,  7 Dec 2026 10:25:21 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012070.outbound.protection.outlook.com [52.101.43.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2E9C10F1A0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h25h7PWuGyvI4MK7e72NPA1KfcO/90dc6ySIa4LZNDiMdWrM7B4RG9xl7a/cofHSyqvWsc03RyMWCuHVdnaSO1v4TeNZe5UYtv1VXN62GjWsCxyFumKsNUoWGk0t2cH78sJEc7UJl8DU0ULurtGEEgbc1OVbNKoytihZOwQrndU12w4eyBRq+BvZgRcc1giMAsHwbEalQPUjFMthHVvUPQHhDd1s8klgO5zzR50aXdY86IcYDKKyuZHbUqdby8J4ccDBgT/7Pdsoq9KiR6bhStQLtrOWL+aH9LjULJX93SWzpnKEGkF7Y+pTIRtu4WX1NYVI7mCCoyfxMCB89NORmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SeGPVjkTJ4igwSOMH0CAUBDoOXPx9zxV/cayF3g/bvc=;
 b=r67Rdxvm5wOpvvhnblEi+KVgxTPHTlRGAjsxG5Qgo8lDjNFdtgWl0xo9q15v7/TyIGwL+pcR8k3A/uFFh+CPgDKViWVjThvPZzbVyBgfifCyM/7ez+Tg9u1XMBAn5LYKQuk5cufUtuFIvPxvDRZy9JZAtWlGp8nBDwZpm5nw5r6GV11HY9WeHcmBFfWO7TI2r4D7o9iCTfiNWjmSsRck7XgkUuL4rLJrfXSMhyoLnFY0CIGjoWJvbQp+0wsdC9t97STCZMduPPV25VKsyld+R7dE6CweqYEzMGF9ObaioxssBHcjmLfTd6nBTrmGuAhGshTgzzzekiJABEd6FX/G2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SeGPVjkTJ4igwSOMH0CAUBDoOXPx9zxV/cayF3g/bvc=;
 b=hztaGOY7Pmj7mVKZK/JoVKtfjrWOpL/dD1nWo/NzPSbdMtm2kKIGQUZE2HAyfj6BvcCECilneTI0dERv2m5o4XNgx3pIbLgemlJVdfz0nbph+sBPwAG2SQcnXtPn1v3HY4ERnrpwR/EdH9biPno0VqZ8P6ND1sVg6ZldM3slQ6o=
Received: from CY5PR13CA0108.namprd13.prod.outlook.com (2603:10b6:930:9::29)
 by BL3PR12MB6428.namprd12.prod.outlook.com (2603:10b6:208:3b7::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:25:10 +0000
Received: from CY8PEPF0000005D.namprd21.prod.outlook.com
 (2603:10b6:930:9:cafe::69) by CY5PR13CA0108.outlook.office365.com
 (2603:10b6:930:9::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:25:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005D.mail.protection.outlook.com (10.167.247.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:25:10 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:10 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:25:09 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 57/69] drm/amd/sriov: account WGR in the VF
 guard
Date: Mon, 7 Dec 2026 18:25:08 +0800
Message-ID: <524161d82dfc35281e47765e78ffd0130a2bbf2c.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005D:EE_|BL3PR12MB6428:EE_
X-MS-Office365-Filtering-Correlation-Id: 218f360b-d496-496f-a471-08df544c5f79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261021121427099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: pqGwho3JKqB/mkYbdpTYsSGs+kSL86ahAFdRDrlGX9aBEh0nBwYZN2yeJtCcw3MOpbEP/zOHuMpc5zxZCjxDs+Hkqw/jQuQFVXlcwkBiX4CumZBYHWKmzR/n+TR3ZlAAwAycHRav8PF6LLgNQKfIbewIh/jOhGft38Wil891iglQ5h+kqH6MgSX8NrvmfljsLg3r1W18kKee1EOkiDw9BzLH5BzYzXBzTybNssdGlpxSGdMXm6QjeNtlRsMR/6Gz/VOlWsQY/cJG2+o3klxbuqEWA1DwsqLq22hhNahusICVmRsDjxEPYmxY4ZEBvb3j/MkDfhkoV5u2YsBA+INZsDxJR4sxZoQ5Z5PZYbZgI+ewYRyKa0bzt4VczruvB1ftfL0e8H08MTuj9eC0wBadK745HZMN2NkoHkDBOZhBkoksIQkk58sVP2yg8QJGGk1NQf/nZ1qaVAyFt0Y+SdbYhmjk7zxftDXUolTdHk8CDWq27h57gCeW0OxF6L980IPyEyFjLxTvM1L6hzz+AAC/Bo+ceaBVjq4aSLY95+CoYERIgb76zYlG6/HdBU2WM241kk3Z3p+nVZmS1E78pe66NEJ8WuOYDlffNMn45Vuckq0zS0V3XKpmWG9u3ILrP2rGOkef7nnPlIL7I28bTxUS+7ymoe5Mhu+X+Isl5/258t55//bGDO82fWtHbdu79iB7/qw0YDfrK0yTeyoF8jRTgg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Q3p1IA4TrrqAuE6b0l5anHfCKwKpX3W6LWWdwRZrs2VgqmOsyrtXu5XsJVfsagMUkaUDj4gLHvWv+rw9aepstMBLZ84GjoSHa/RImS720TNR23ctf+z2dGfWkykZ5ObEdnQwS1sZAJsA6pnXUAqJdqx5ofq+QraZFUqR4dR2XURNOqiaZTggN15x95k/MA/WNsRoryHgG0qrDsaHyj6W8TjBgwiRvLMv+V8344frWAnD7HcovjnLZS54W/MV0H1YSTJNzUSUKczJSWrI9Zb4InyQVY7dyzVWBf5QmRVesiLZ15F5ebB8OYOnUegrmzGkuMp3C4OdosfoGYXfgICYCyFl+W92UmEg76fNO7olI3jQxEUlGzKG3+eIpefZnpndvm9QRdQ/zvpbph/HQsHLYplhsxNi4oyHTxdr1iOJCyotwEi827G3ebNcw4KhYAhB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:25:10.5084 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 218f360b-d496-496f-a471-08df544c5f79
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6428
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

Record a whole-GPU reset against the VF that triggered it, and reject
new init or reset requests once that VF is over the WGR threshold.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c             |  1 +
 drivers/gpu/drm/amd/sriov/sriov.h             |  1 +
 drivers/gpu/drm/amd/sriov/sriov_guard.c       |  8 ++++++++
 drivers/gpu/drm/amd/sriov/sriov_guard.h       |  4 ++++
 drivers/gpu/drm/amd/sriov/sriov_reset.c       |  2 ++
 drivers/gpu/drm/amd/sriov/sriov_sched.c       | 18 ++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |  8 ++++++++
 7 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index f04d292bfdac..001e9b7873ff 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -230,6 +230,7 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 
 	sriov->adev = adev;
 	sriov->flags = SRIOV_FLAG_DISABLE_SELF_SWITCH;
+	sriov->wgr_trigger_vf_idx = ~0U;
 	sriov->force_switch_vf_idx = ~0U;
 	adev->sriov = sriov;
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 37037205da91..672a1bd2090a 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -164,6 +164,7 @@ struct amdgpu_sriov {
 	const struct sriov_init_func
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
+	unsigned int wgr_trigger_vf_idx;
 	bool mes_info_dump_enable;
 	bool disable_access_protection;
 	bool disable_psp_vf_gate;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.c b/drivers/gpu/drm/amd/sriov/sriov_guard.c
index 952941be6a11..b9cf48bfb094 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_guard.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.c
@@ -35,6 +35,10 @@ sriov_guard_set_event_default_interval(
 	enum sriov_guard_event event_id)
 {
 	switch (event_id) {
+	case SRIOV_GUARD_EVENT_WGR:
+		event->interval =
+			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_WGR_INTERVAL_MS);
+		break;
 	case SRIOV_GUARD_EVENT_EXCLUSIVE_MOD:
 		event->interval =
 			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_EXCLUSIVE_INTERVAL_MS);
@@ -66,6 +70,9 @@ sriov_guard_set_event_default_threshold(
 	enum sriov_guard_event event_id)
 {
 	switch (event_id) {
+	case SRIOV_GUARD_EVENT_WGR:
+		event->threshold = SRIOV_GUARD_DEFAULT_WGR_THRESHOLD;
+		break;
 	case SRIOV_GUARD_EVENT_EXCLUSIVE_MOD:
 		event->threshold =
 			SRIOV_GUARD_DEFAULT_EXCLUSIVE_THRESHOLD;
@@ -103,6 +110,7 @@ sriov_guard_set_event_name(struct sriov_guard_event_state *event,
 		[SRIOV_GUARD_EVENT_RAS_ERR_COUNT] = "RAS_ERR_COUNT",
 		[SRIOV_GUARD_EVENT_RAS_CPER_DUMP] = "RAS_CPER_DUMP",
 		[SRIOV_GUARD_EVENT_RAS_BAD_PAGES] = "RAS_BAD_PAGES",
+		[SRIOV_GUARD_EVENT_WGR] = "WGR",
 		[SRIOV_GUARD_EVENT_RAS_CHK_CRITI] = "RAS_CHK_CRITI",
 	};
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.h b/drivers/gpu/drm/amd/sriov/sriov_guard.h
index f8c09ceebcff..8d1cd7e4750c 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_guard.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.h
@@ -38,6 +38,7 @@ enum sriov_guard_event {
 	SRIOV_GUARD_EVENT_RAS_ERR_COUNT = 4,
 	SRIOV_GUARD_EVENT_RAS_CPER_DUMP = 5,
 	SRIOV_GUARD_EVENT_RAS_BAD_PAGES = 6,
+	SRIOV_GUARD_EVENT_WGR = 7,
 	SRIOV_GUARD_EVENT_RAS_CHK_CRITI = 8,
 	SRIOV_GUARD_EVENT_MAX,
 
@@ -51,6 +52,7 @@ enum sriov_guard_event {
 #define SRIOV_GUARD_EVENT_OVERFLOW		2
 #define SRIOV_GUARD_EVENT_OVERFLOW_ERR		(-100)
 
+#define SRIOV_GUARD_MAX_WGR			5
 #define SRIOV_GUARD_MAX_EXCLUSIVE_MOD		10
 #define SRIOV_GUARD_MAX_EXCLUSIVE_TIMEOUT	3
 #define SRIOV_GUARD_MAX_ALL_INT			57
@@ -58,6 +60,8 @@ enum sriov_guard_event {
 #define SRIOV_GUARD_MAX_RECORDS			\
 	SRIOV_GUARD_MAX_ALL_INT
 
+#define SRIOV_GUARD_DEFAULT_WGR_INTERVAL_MS		60000
+#define SRIOV_GUARD_DEFAULT_WGR_THRESHOLD		3
 #define SRIOV_GUARD_DEFAULT_INTERRUPT_INTERVAL_MS		60000
 #define SRIOV_GUARD_DEFAULT_INTERRUPT_THRESHOLD		56
 #define SRIOV_GUARD_DEFAULT_EXCLUSIVE_INTERVAL_MS	60000
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index 06c8e269db66..a9a52ffca4e7 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -44,6 +44,8 @@ static int sriov_reset_gpu_recover(struct amdgpu_device *adev,
 		set_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
 	set_bit(AMDGPU_SKIP_COREDUMP, &reset_context.flags);
 
+	adev->sriov->wgr_trigger_vf_idx = trigger_vf_idx;
+
 	return amdgpu_device_gpu_recover(adev, NULL, &reset_context);
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index c898c3d44d68..36d309fc9f94 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -282,8 +282,26 @@ static void sriov_sched_reset_ws(struct amdgpu_device *adev)
 
 static int sriov_sched_resume(struct amdgpu_device *adev)
 {
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int trigger_vf;
 	int r;
 
+	if (amdgpu_in_reset(adev)) {
+		mutex_lock(&adev->sriov->reset.lock);
+		trigger_vf = adev->sriov->wgr_trigger_vf_idx;
+		adev->sriov->wgr_trigger_vf_idx = ~0U;
+		mutex_unlock(&adev->sriov->reset.lock);
+
+		if (trigger_vf < sched->num_vfs) {
+			r = sriov_guard_add_active_event(adev, trigger_vf,
+							 SRIOV_GUARD_EVENT_WGR);
+			if (r)
+				dev_warn(adev->dev,
+					 "SR-IOV: VF%u WGR guard accounting failed r=%d\n",
+					 trigger_vf, r);
+		}
+	}
+
 	r = sriov_sched_gfx_clock_gating(adev);
 	if (r)
 		return r;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index ce1b21c55734..3182644991a3 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -129,6 +129,14 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 			return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
 	}
 
+	if (id == SRIOV_EVENT_REQ_GPU_INIT ||
+	    id == SRIOV_EVENT_REQ_GPU_RESET) {
+		if (sriov_guard_is_event_full(
+			    adev, vf_idx, SRIOV_GUARD_EVENT_WGR) ==
+			    SRIOV_GUARD_EVENT_OVERFLOW)
+			return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
+	}
+
 	return 0;
 }
 
-- 
2.34.1

