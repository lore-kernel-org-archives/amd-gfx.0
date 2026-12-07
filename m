Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30CB606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I5bHjkK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 425B010F1B2;
	Mon,  7 Dec 2026 10:26:32 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 550CB10F1AE
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j6ZT6oPFsFoWPkwSKkBAv9wbdMZmaJDvi33x8LFDe/pOU6bswjGH7NGQ6to7xpuCswGUs+KD1CpOgC6oiSxLllAK1HtbsYEDMOWZ8dKUIMfnH2WfFdHxD8kH1cuskNp5zxSlBx2cyi9uBGFoeD51D/jLtyRcMeBHaPJNjzhmfF789KJPnIm5VWRgCg+/4h3YxHaaxf/kvqQZoLFC6SsRm+yY9g+dkzsaSRad7gQX7qzBrwZWtDH6CozRnieo5iYwQvRUve2iOtkRHS9Ld9d5BGEoummCoi62im4S7/la1hCxd97FiZZ7HDJIEKDwp5zxx9O3KOhCzFGD1XindhnO4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lRViq7HwLupUMyrfUMPOjHtjOu14o+PKOJyPwDyc0XA=;
 b=sjrWCIBgPjeqE+0UbbVMAJwhOpqeQk1i9n9J2OoyU8e70KG/22E2QTXJG3kDZLp7Dz9mAGHniFX6Mwjoi9lISMVxScZl0rl7qY7Vx93IsCs+958MBCJ+i40NT8T9jvKuKOiPwkXVb9C1RVJZ2oNhdeZVqqCrjSDMWajuVDi+Dh1Bfni9MSyQkMmmelSSvtzxj3NAgf43fns/qRCqtm9xVpnmnaCKsJvoLgYM8x2TSvd+7nq0WEqIuM6rOfl+H9WMBFtITCDcfbrkbLJNtm2pOym533lDFQKgDWWNc6iU03vr/Y4MCeaQauManS1e5tLCeiWu+AvYgpxWhqMUKorUzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lRViq7HwLupUMyrfUMPOjHtjOu14o+PKOJyPwDyc0XA=;
 b=I5bHjkK50rNBNOX4PtPMnY7lk6zXnQmEG9vQYCv8pr+1DFYIaCBJaTFlU2YeQvHolizOrAycxI/fSXAEn51SphI36A7xXdvrVobsTDUz5wIXL/+6LvbtpkPxEoFR4OHsi0FpL9UPI2y+pcjqj9NIDuMlADbr/fV6C60lguD5NYk=
Received: from BN9P222CA0003.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::8)
 by SA3PR12MB180795.namprd12.prod.outlook.com (2603:10b6:806:532::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:26:23 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::96) by BN9P222CA0003.outlook.office365.com
 (2603:10b6:408:10c::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:26:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000074.mail.protection.outlook.com (10.167.248.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:26:23 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:22 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:21 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 64/69] drm/amd/sriov: account VF FLR in the VF
 guard
Date: Mon, 7 Dec 2026 18:26:16 +0800
Message-ID: <f32028d8170967186c8f5aa4f6e479b16f621792.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|SA3PR12MB180795:EE_
X-MS-Office365-Filtering-Correlation-Id: e4e7d671-188a-4bcd-e0f2-08df544c8ac0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: t6il1M4fmO7inI4QK6bJvUHSqCq1XPcoUDWC8Zp/0BuGCt8g+TRbRrAFbTu2N2kbnoPgwhVY95nWBHvqGv36gkbF/1yLWtsrOROMAZ7eV7M8xcKKYGtROl/DHqLnaicWbn+lZRnr/h9fIrR/SXB/NsMND8ZJeHsENIskpwdLw0xlFtyHobGavHaWCKbpBJzs46ggdyvisjrqj0+RHF/Ovr3cXQFkkbjA0Uu/gcVfESusxjV4U2c4ftecFZomvie8iPESlOpEAT0rjqyIL9lIKUy7LO4wtiBBGB113JQRUPYzMEv2YXJbyG6c40ywBBmTgc+27QyJLxZNO+ZCrT8utCXJmrIojVt1aq7uKVcgCS1AYuqHDmK1kmDYEloAFjrU6yWOImhiz6t3f0UMrGcm5NRFqlaM2HYf7hWr0NxfECWTeUqhcDzEPZ6/jXO0KgkFtAU+Nwj7fslJAXjVSm59qM2f/pOWk/VEuCFMwafry8rW8WY6XSBRK8lsFLvDKEB2nig6p5+07AE8SYTqT1opCmWA4rpzfI4dzTcn6jIyVKhX/PnV5ofKAMR0f6ZrXtZH5Lr4QueQq7qFA3ADzfbx4IAdiKt25aZv+MkqgTiMSEfsM6RpYhVZ6VxnnXYtwKpGoFMQDSo6aaRPyK0iCFA3qtssVS25PV1/iE9194mD/UMnnG+IPdDRzvjBuPsOV3Eqf7qPCli6f2zwcOlEV2Rwig==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LRmpNH2YW0mszlrHKYo3UqpNOzW+exSnT4/DzTAXQv9T+A2XniPvDv3MBz5j6IeW42+juDA9SJ983zjsjWbh06B9e5sswqFxSdOSmGXE+4IpWozAjhg2OsEr6cWQQ1jpOKu2SjJHLIcc9vu3bz4dB36xxX/oRYJzUZuTDy2gcqo/O4i76mLP8Q2tYuIHMxOHX6vRelmj4suHHh+uq19NbN++hWZ12y4P1WTjv3QDjFDGkZw8Aly4sK6Fpw89C1WzQtcpuyIc/e1cWsDaYS8B/wIHri/KjcFdeLkEAKUDHL56Ak49GdkXl/sI4R18jPHlg6Dh2D6NaxNXSlKejp/J/nG8rgRqOlJsdzVLowoz6vk3Pt3vKnmtBK60tREMb0YDUYrdZvEWNtrRdS3DaniEi0u+VaKaF+WLMBn/euT+XgB03mogoYqdJdPH8FTOSpjK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:23.1604 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4e7d671-188a-4bcd-e0f2-08df544c8ac0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB180795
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

Reject a VF function level reset once that VF is over the FLR threshold,
and record each attempt that reaches the hardware trigger.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_guard.c       |  8 ++++++++
 drivers/gpu/drm/amd/sriov/sriov_guard.h       |  4 ++++
 drivers/gpu/drm/amd/sriov/sriov_reset.c       | 14 ++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |  3 +++
 4 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.c b/drivers/gpu/drm/amd/sriov/sriov_guard.c
index b9cf48bfb094..2d6d9e255564 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_guard.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.c
@@ -35,6 +35,10 @@ sriov_guard_set_event_default_interval(
 	enum sriov_guard_event event_id)
 {
 	switch (event_id) {
+	case SRIOV_GUARD_EVENT_FLR:
+		event->interval =
+			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_FLR_INTERVAL_MS);
+		break;
 	case SRIOV_GUARD_EVENT_WGR:
 		event->interval =
 			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_WGR_INTERVAL_MS);
@@ -70,6 +74,9 @@ sriov_guard_set_event_default_threshold(
 	enum sriov_guard_event event_id)
 {
 	switch (event_id) {
+	case SRIOV_GUARD_EVENT_FLR:
+		event->threshold = SRIOV_GUARD_DEFAULT_FLR_THRESHOLD;
+		break;
 	case SRIOV_GUARD_EVENT_WGR:
 		event->threshold = SRIOV_GUARD_DEFAULT_WGR_THRESHOLD;
 		break;
@@ -103,6 +110,7 @@ sriov_guard_set_event_name(struct sriov_guard_event_state *event,
 			   enum sriov_guard_event event_id)
 {
 	static const char * const names[SRIOV_GUARD_EVENT_MAX] = {
+		[SRIOV_GUARD_EVENT_FLR] = "FLR",
 		[SRIOV_GUARD_EVENT_EXCLUSIVE_MOD] = "EXCLUSIVE_MOD",
 		[SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT] =
 			"EXCLUSIVE_TIMEOUT",
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.h b/drivers/gpu/drm/amd/sriov/sriov_guard.h
index 8d1cd7e4750c..bdfcfeb6da84 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_guard.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.h
@@ -32,6 +32,7 @@ struct amdgpu_device;
 struct sriov_sched_vf;
 
 enum sriov_guard_event {
+	SRIOV_GUARD_EVENT_FLR = 0,
 	SRIOV_GUARD_EVENT_EXCLUSIVE_MOD = 1,
 	SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT = 2,
 	SRIOV_GUARD_EVENT_ALL_INT = 3,
@@ -52,6 +53,7 @@ enum sriov_guard_event {
 #define SRIOV_GUARD_EVENT_OVERFLOW		2
 #define SRIOV_GUARD_EVENT_OVERFLOW_ERR		(-100)
 
+#define SRIOV_GUARD_MAX_FLR			5
 #define SRIOV_GUARD_MAX_WGR			5
 #define SRIOV_GUARD_MAX_EXCLUSIVE_MOD		10
 #define SRIOV_GUARD_MAX_EXCLUSIVE_TIMEOUT	3
@@ -60,6 +62,8 @@ enum sriov_guard_event {
 #define SRIOV_GUARD_MAX_RECORDS			\
 	SRIOV_GUARD_MAX_ALL_INT
 
+#define SRIOV_GUARD_DEFAULT_FLR_INTERVAL_MS		60000
+#define SRIOV_GUARD_DEFAULT_FLR_THRESHOLD		3
 #define SRIOV_GUARD_DEFAULT_WGR_INTERVAL_MS		60000
 #define SRIOV_GUARD_DEFAULT_WGR_THRESHOLD		3
 #define SRIOV_GUARD_DEFAULT_INTERRUPT_INTERVAL_MS		60000
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index cb9fb34fc0ab..43252385e3d3 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -26,6 +26,7 @@
 #include "amdgpu.h"
 #include "amdgpu_reset.h"
 #include "sriov.h"
+#include "sriov_guard.h"
 #include "sriov_mailbox.h"
 #include "sriov_reset.h"
 #include "sriov_sched_event.h"
@@ -151,6 +152,7 @@ static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
 {
 	struct sriov_reset *reset;
 	struct sriov_vf_flr_context ctx = { 0 };
+	int guard_r;
 	int cleanup_r;
 	int r = 0;
 
@@ -172,9 +174,21 @@ static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
 	ctx.vf_idx = vf_idx;
 	ctx.sched_block = sched_block;
 
+	if (sriov_guard_is_event_full(adev, vf_idx, SRIOV_GUARD_EVENT_FLR) ==
+	    SRIOV_GUARD_EVENT_OVERFLOW) {
+		r = SRIOV_GUARD_EVENT_OVERFLOW_ERR;
+		goto unlock;
+	}
+
 	r = sriov_reset_vf_flr_pre(adev, &ctx);
 	if (!r) {
 		r = sriov_reset_trigger_vf_flr(adev, vf_idx);
+		guard_r = sriov_guard_add_active_event(adev, vf_idx,
+						       SRIOV_GUARD_EVENT_FLR);
+		if (guard_r)
+			dev_warn(adev->dev,
+				 "SR-IOV reset: VF%u FLR guard accounting failed r=%d\n",
+				 vf_idx, guard_r);
 		if (!r || r == -ETIME)
 			ctx.hardware_triggered = true;
 		if (!r)
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 3182644991a3..bbda03697b28 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -132,6 +132,9 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 	if (id == SRIOV_EVENT_REQ_GPU_INIT ||
 	    id == SRIOV_EVENT_REQ_GPU_RESET) {
 		if (sriov_guard_is_event_full(
+			    adev, vf_idx, SRIOV_GUARD_EVENT_FLR) ==
+			    SRIOV_GUARD_EVENT_OVERFLOW ||
+		    sriov_guard_is_event_full(
 			    adev, vf_idx, SRIOV_GUARD_EVENT_WGR) ==
 			    SRIOV_GUARD_EVENT_OVERFLOW)
 			return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
-- 
2.34.1

