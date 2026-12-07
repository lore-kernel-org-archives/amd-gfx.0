Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D0E606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=onHz4BAz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43E0B10F1A8;
	Mon,  7 Dec 2026 10:26:03 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4180D10F1A8
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HSm+Tz7js/YFNcy6qrM+hErHaXwv3rSzoiKLr/yCpyuDd1mX3rZBLt02Hy5DiSelj/wmMNusiwe0NoRW1GO54OJHpIkkeOZeu4DC85Dubat2I9L1eNEvC+A+2ek78Hg7Hr0OrW/dfIJBK6mRAaN+iiaCcOGslJJJRaHNK+OR2SCrTmLmc2yTAtpEc1R4qqCAkhoSl9X4jOqIJeCQp4vMpZtnJMABk+R9uTtNw0tf8Wt3cmmUDW/x9jSV8ITyumnrNRXcKGLpaKaEcbS/ADr1rhuTFx7TynMBcRDgI7FMGl/pOg/hijsm3GIscA93w9BOxFSmtQTnp/QPED7MS+rLfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B0mUzJXxGqMvnL0EMcgcKbZErHSTwSt36Tt5Cjn+Y0I=;
 b=gsMZMMeovXIXbNkwhlFWTQQeFO0Ez+Rvl05yBKaJJxeuHKkP3GPsSqlLgZsA0gN0iACe/kdAeWD6F/CgvmeMzbP+hljheLN4ixICBfF09ikRrCdEvdIaPa0pE8hB3PI7UmBTFdNsQRTWbUnP7KMG2lB+breKHtKCt9e12t7bmoCO1Q6qKvYPLSiSZfD1qthL+WjuJfR8jDEzztXcPRsyu9JBNttxFIh/Srq5P1E5pdllQACpIbXfIUALSBnDmCjZ3J+DQkMEwoFQ/bcQ+Wz3H8weFqbNDR9wiWwplDYtjp1ziaCaSRPq9+MFgu2TgY257mY2MrxaNpIhSoegX/u8bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B0mUzJXxGqMvnL0EMcgcKbZErHSTwSt36Tt5Cjn+Y0I=;
 b=onHz4BAzEwo89r7afPOHUxQRhEGdwsiGhH2998wY9XSipnZJp8IfZdloNZRIcnPCrTcgryIDwTCVL4Pq7EgSNOJQizIXulNZrFyQS9UZUkwa2fa73v83PbW9a2NJbQQlhMit6OPfokdLL6PQV6X0KzMX5TBy3CWkcxgTsBQ6oHc=
Received: from BN9P222CA0023.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::28)
 by CY8PR12MB7364.namprd12.prod.outlook.com (2603:10b6:930:50::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:25:52 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::15) by BN9P222CA0023.outlook.office365.com
 (2603:10b6:408:10c::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:25:52 +0000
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
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:25:52 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:50 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:25:49 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 61/69] drm/amd/sriov: add scheduler VF FLR
 prepare and post
Date: Mon, 7 Dec 2026 18:25:43 +0800
Message-ID: <3b4f1534e7ba1041ec2b4de4c5b1dd8eb59ed35a.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|CY8PR12MB7364:EE_
X-MS-Office365-Filtering-Correlation-Id: 7daac569-faa8-4171-aa21-08df544c7858
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|261102123227099003|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003|261026140227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: d8w3nu/0y92ygbAIsLctzpOucVu5wTwERX4n6ngmS2M2W47ZR7H3uW2qA+3BvZRv26cpS775SHtl20y+Eq1/opQHJq9E57pq2WSiuhs2FtO0II3tuYVEsPbBp6Vu9nSpI4KmHxrQhk01mY7Py15uq9KRJnNZLqN07uXkURdFOtXFdFckkg7dxa47Gy8nVfpDr1BVq+3nJ1ix251OFv4KM6hEfSxg/a+tlSl29883y5DCJIyTXf2D0H96Ff58w32uQQHSsusJ4gkESylWNliwy102UT7bX2H+tqTx4vFh7WIIsUtnPEaNopyjYYL2X02xAU5YVqkt2PsgYrRlQ9FFd9t49+UHe2TAKA0uFXkHJQ3EQbUZ+WicElOLohYK/u3mnGh9j6vJ2akZodCoc8A+zvOdsq0cr/J4vpP1cB8rcpGuoCku1rTL8HNxUGOTba81DgsYtswdCntIDmV7b4N7GMwfhH/HlqhZbo1rNUCpRPE68GMx7Is1uXs07xn8g+MBGatLIGDWjuT9nNC5jdfculplLYp/1zi1rsbLYPnSEmEN3UjEwFWI+8Tiz2wTCbdrvj//35Qz0SIKY4eN7ubMyvvIZ5SmfZi0t8+dbZdeo3PcW8vclY1IP6DiwUo7i+HbDypen+PvCGCbrR8y3t8U+0/7NfcF8DTtYhxTKmB9xLGY3m9Lg8fEByDsz2489w1yIKkkY+VFJL3Cal9Ant4eRg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kGly9fJXowVV9E5ZlvA1McwrF0tyjOC4I2SyQ5VCPS0dGghH1CThjXVrCu8NVoPYM3xOn2bHjMr41gel1VnaACu6WQ8XQhz3WgZV+CnBTpaMDVAIevSRGIta04El5+rIUd3d6X+SHJ4wVlBrvqADedCt7eKyyeuZhACfWk+PO3+sk01bCNPdrhCv5XKEEtXrQXg4g5/aImPhROoRvO2aNoddtSSzEreoDTLwxsKq9+z5iyftIIaEGrfZUZ0uC6U7t3z/cx9MKdLpmjIvpjJg0xXLlLIICc6K1gLOMwz+xjCe9V1moRLeO0XqmMyfZyJMg8A+kDcoP50irCTCvkbDwum0iSrsix+RUJ0Cb/phr/niRmJR62bC2eefP2Oh4X9PKhqDmZVyqHvGKvT0r6OZg16g3Rc2zTWDwdBt9V451yTfSA4hgzaGdRKDsVx1UyQo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:25:52.2831 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7daac569-faa8-4171-aa21-08df544c7858
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7364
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

Enter RLC safe mode before the VF reset, then clear that VF context and
return it to AVAILABLE after the hardware trigger.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_reset.c       |  38 +++++-
 drivers/gpu/drm/amd/sriov/sriov_sched.c       | 110 ++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |   5 +
 3 files changed, 149 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index d4111e16cbf7..fafd4a6a21c1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -27,6 +27,7 @@
 #include "amdgpu_reset.h"
 #include "sriov.h"
 #include "sriov_reset.h"
+#include "sriov_sched_event.h"
 
 static int sriov_reset_gfx_vf_flr_pre(struct amdgpu_device *adev,
 				      struct sriov_vf_flr_context *ctx)
@@ -43,6 +44,18 @@ static int sriov_reset_gfx_vf_flr_pre(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int sriov_reset_vf_flr_pre(struct amdgpu_device *adev,
+				  struct sriov_vf_flr_context *ctx)
+{
+	int r;
+
+	r = sriov_reset_gfx_vf_flr_pre(adev, ctx);
+	if (r)
+		return r;
+
+	return sriov_sched_vf_flr_pre(adev, ctx);
+}
+
 static void sriov_reset_gfx_restore_cp_int_cntl(struct amdgpu_device *adev,
 						struct sriov_vf_flr_context *ctx)
 {
@@ -79,6 +92,25 @@ static int sriov_reset_gfx_vf_flr_post(struct amdgpu_device *adev,
 	return r;
 }
 
+static int sriov_reset_vf_flr_post(struct amdgpu_device *adev,
+				   struct sriov_vf_flr_context *ctx)
+{
+	int cleanup_r;
+	int r = 0;
+
+	cleanup_r = sriov_reset_gfx_vf_flr_post(adev, ctx);
+	if (cleanup_r && !r)
+		r = cleanup_r;
+
+	cleanup_r = sriov_sched_vf_flr_post(adev, ctx);
+	if (cleanup_r && !r)
+		r = cleanup_r;
+
+	sriov_reset_gfx_restore_cp_int_cntl(adev, ctx);
+
+	return r;
+}
+
 static int sriov_reset_trigger_vf_flr(struct amdgpu_device *adev,
 				      unsigned int vf_idx)
 {
@@ -127,7 +159,7 @@ static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
 	ctx.vf_idx = vf_idx;
 	ctx.sched_block = sched_block;
 
-	r = sriov_reset_gfx_vf_flr_pre(adev, &ctx);
+	r = sriov_reset_vf_flr_pre(adev, &ctx);
 	if (!r) {
 		r = sriov_reset_trigger_vf_flr(adev, vf_idx);
 		if (!r || r == -ETIME)
@@ -136,11 +168,9 @@ static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
 			ctx.flr_succeeded = true;
 	}
 
-	cleanup_r = sriov_reset_gfx_vf_flr_post(adev, &ctx);
+	cleanup_r = sriov_reset_vf_flr_post(adev, &ctx);
 	if (cleanup_r && !r)
 		r = cleanup_r;
-
-	sriov_reset_gfx_restore_cp_int_cntl(adev, &ctx);
 	if (!r)
 		dev_info(adev->dev, "SR-IOV reset: VF%u FLR completed\n",
 			 vf_idx);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index 36d309fc9f94..063d215b1dea 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -334,6 +334,116 @@ static void sriov_sched_late_fini(struct amdgpu_device *adev)
 	sriov_sched_event_queue_process_stop(adev);
 }
 
+static void sriov_sched_rlc_safe_mode(struct amdgpu_device *adev,
+				      unsigned int vf_idx, bool enter)
+{
+	u32 xcc_mask = sriov_sched_get_xcc_mask_by_vf(adev, vf_idx);
+	int xcc_id;
+
+	if (!xcc_mask)
+		xcc_mask = BIT(0);
+
+	for_each_inst(xcc_id, xcc_mask) {
+		if (enter)
+			amdgpu_gfx_rlc_enter_safe_mode(adev, xcc_id);
+		else
+			amdgpu_gfx_rlc_exit_safe_mode(adev, xcc_id);
+	}
+}
+
+int sriov_sched_vf_flr_pre(struct amdgpu_device *adev,
+			   struct sriov_vf_flr_context *ctx)
+{
+	sriov_sched_rlc_safe_mode(adev, ctx->vf_idx, true);
+
+	return 0;
+}
+
+int sriov_sched_vf_flr_post(struct amdgpu_device *adev,
+			    struct sriov_vf_flr_context *ctx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+	enum sriov_gpuiov_sched_block post_flr_block;
+	int r;
+
+	if (ctx->vf_idx >= sched->num_vfs)
+		return -EINVAL;
+
+	vf = &sched->vfs[ctx->vf_idx];
+
+	if (!ctx->flr_succeeded) {
+		sriov_sched_rlc_safe_mode(adev, ctx->vf_idx, false);
+		vf->init_data_ready = false;
+		return 0;
+	}
+
+	r = sriov_sched_reset(adev, ctx->vf_idx,
+			      SRIOV_GPUIOV_BLOCK_ALL);
+	sriov_sched_rlc_safe_mode(adev, ctx->vf_idx, false);
+	if (r) {
+		ctx->flr_succeeded = false;
+		vf->init_data_ready = false;
+		return r;
+	}
+
+	r = sriov_sched_update_time_slice(
+		adev, SRIOV_GPUIOV_BLOCK_ALL, ctx->vf_idx);
+	if (r) {
+		ctx->flr_succeeded = false;
+		vf->init_data_ready = false;
+		return r;
+	}
+
+	vf->init_data_ready = false;
+
+	r = sriov_vfmgr_set_vf_access(adev, ctx->vf_idx, SRIOV_VF_ACCESS_FB,
+				      false);
+	if (r) {
+		ctx->flr_succeeded = false;
+		return r;
+	}
+
+	r = sriov_sched_context_clear_state(
+		adev, ctx->vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	if (r) {
+		ctx->flr_succeeded = false;
+		return r;
+	}
+
+	post_flr_block = ctx->sched_block == SRIOV_GPUIOV_BLOCK_ALL ?
+				 SRIOV_GPUIOV_BLOCK_GFX :
+				 ctx->sched_block;
+	r = sriov_sched_context_load(adev, SRIOV_GPUIOV_PF_FUNC_ID,
+				     post_flr_block);
+	if (r) {
+		ctx->flr_succeeded = false;
+		return r;
+	}
+
+	r = sriov_sched_context_save(adev, SRIOV_GPUIOV_PF_FUNC_ID,
+				     post_flr_block);
+	if (r) {
+		ctx->flr_succeeded = false;
+		return r;
+	}
+
+	if (adev->sriov->psp_funcs && adev->sriov->psp_funcs->clear_vf_fw) {
+		r = adev->sriov->psp_funcs->clear_vf_fw(adev, ctx->vf_idx);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV reset: VF%u clear firmware state failed r=%d\n",
+				 ctx->vf_idx, r);
+	}
+
+	if (vf->state == SRIOV_SCHED_VF_ACTIVE)
+		sriov_sched_remove_vf(adev, ctx->vf_idx);
+	vf->state = SRIOV_SCHED_VF_AVAILABLE;
+	vf->reset_notified = false;
+
+	return 0;
+}
+
 void sriov_sched_wgr_pre(struct amdgpu_device *adev)
 {
 	int r;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
index ff577453a8b5..9ebebf3aae3b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
@@ -40,6 +40,7 @@
 #include "sriov_sched_switch.h"
 
 struct amdgpu_device;
+struct sriov_vf_flr_context;
 struct sriov_init_func;
 
 enum sriov_sched_event_priority {
@@ -190,5 +191,9 @@ bool sriov_sched_event_queue_process_stop(
 extern const struct sriov_init_func sriov_sched_func;
 void sriov_sched_wgr_pre(struct amdgpu_device *adev);
 int sriov_sched_wgr_post(struct amdgpu_device *adev);
+int sriov_sched_vf_flr_pre(struct amdgpu_device *adev,
+			   struct sriov_vf_flr_context *ctx);
+int sriov_sched_vf_flr_post(struct amdgpu_device *adev,
+			    struct sriov_vf_flr_context *ctx);
 
 #endif
-- 
2.34.1

