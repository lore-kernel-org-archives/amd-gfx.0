Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1597D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ULarxKz3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8A9110F1C8;
	Mon,  7 Dec 2026 10:26:14 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013047.outbound.protection.outlook.com
 [40.107.201.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 506C310F1AE
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vt4ZSPUmC28Me2EaWExPU7WmdV8DPtRH4QRacMFwCNL5RLk7TZ99f7UCob9yP2FYLrJ3o3fgKuQTyxNwE+UFAl/xEP1W3F19DksTtx8sgmeoLRtYY+FfKQzKVC/OYG28sQe8j6KjfyvyZN8lXwtXPg56NtjCggwr9oYNCeVdBZWEyZzySPVIlbrcz7U/daC3Ayqua10YaMls2sCkPjN4gHGCFxVsF7vZjQGcAQ4yEKjWR1DG1udyBS3eKn1pa96JNDAxvUXaciXH4mtg1Jg6uxntfYMzJdNgeRz3ONRENtQMPD11mp4ECrdAyegEj7f2Seoe0oqWLCGMRl9CYLAJaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EvIQDab9yFc98p9T7Ats3Mq6Pd/UyKrMdSOyO+D3SHc=;
 b=GYNzR0/47Lh0jggxx16ld5/ztvs+RyOOfJzPY+BoL7g+rQ0N09Evwa+NogAJPDTb1STRjFFgc2cKQAcWppmiW1N2NbYfAuXz2JVfwWkklv3GSaVaIrUJC+KPdLYjiL+nhosD7j4/yruPTJLbdZnwmxD4b83qKGvZO3F8MEaWs3+nxUL/D6BSAi7Ds5Ey54SjRlPvLNVdqXNS0RJdl0njCGSPeb7av/z1cYZt32TCslK6NZ4UrFpWcsJ0nJE5JGFw/FGjo6nbPURAjyr0UKq2cMpoTrV/y9tuETN2fzihtRJh352LZ1J4UnJyAEwiTU4iVim+kDmZjDVOzIaoB7gW3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EvIQDab9yFc98p9T7Ats3Mq6Pd/UyKrMdSOyO+D3SHc=;
 b=ULarxKz3l8huO8p+5J/STdlxJ+oF5UgnYy29wDjk868XODI8x4Ntc3Fveji/7LnqagLIin4mRoTdtf1QuyPYUka/GaMcpgTHaJDz2q+Ja/oUorAoCTQT9oUIL0BI+hVquP+lHSLi/5aBhCOFHZkp+J653LEg2CNKD5IclPYkRM8=
Received: from BN9P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::14)
 by MW4PR12MB7029.namprd12.prod.outlook.com (2603:10b6:303:1eb::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 10:26:03 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::33) by BN9P222CA0009.outlook.office365.com
 (2603:10b6:408:10c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:26:03 +0000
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
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:26:03 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:02 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:01 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 62/69] drm/amd/sriov: add mailbox VF FLR notify
 and completion
Date: Mon, 7 Dec 2026 18:25:56 +0800
Message-ID: <6d020ff7c2179fe37e21f64716ed1143cd24ec19.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|MW4PR12MB7029:EE_
X-MS-Office365-Filtering-Correlation-Id: da4e8af2-712f-4a0d-ae24-08df544c7ee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|261028144727099003|10067099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info: cFmL/xKwWXMgiMMrrz4jSTZdPXexRxcIH79A5rK+0lFpmiSe/KfNc37sHTKypxGzuZLXC+B+1MJ5qK9Opv1CfxUofCyWUOmuTP4wzR7FBxPxQ1quTaXyOfFJSGcajG3MtDHt+D6Bx78h5GEeh539Pek4dbErnK7/ILhHCmRFiyjD2pbj/2BtVz/oAJv9FDfy8z6OQs6av3ObLA3DGbIdl5pSphiMEmdqoPxQVnlA6z6bk0zFEyAcRilRyO9M07MsoaApLWiyzbpx+CUbIXbLnZzvGhlYdeOYB/2pDFEdWGsUwpsc4TVPE6IRmzrax3wgmvXkCez3LCpKPuzaMMta5P7n8bsSzeO8FU5kpZaH8tDBam9qv8+Cf9i399qx/IY0jVfvl7j4qzCLFMmkSM9jVTXwhk3lsmAiw3cMbXP3MIPWT76iPBYwatyCcxtUVaMmWAK7otlCTh+alLduX9hU3NEQC3G30vGHQiC2YYZJpayVakLkeIEow+XB120ewwj9VL7aA/K3+La2LFKLhIyztwfS7KPC+4iL86xFxgo4NW1OWq2y1PIr16YagATXIQ8OstrYCxgRt5ms/nit57vsWhhc1VoP9jk7tf3kXv373aLg+2BcUbxOA2DHvUYfwnvDi3cHeH9odDlX7wiDJE/ij0Dsp6o1VLhxTd6NvJY+umoZoLNH/dxQqmHf4F3M4mOf+M4Vnvn0o+5nOfPcOHD3JA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(10067099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WSnIBaXE6zwgY52z2wKZQksDsiblgyZfsntNGDEZ9vk8rGNuoOJrEXJOpmAlqwgV1hZTkBzn1P3lmObpDUzKfewV4GOMhl3kHxwrViWp3/7oQ7R7QqlDkaaWG8DOxCc9jehGI7vuU/pgxHyLx/r2uln5TrnJBBCg/av3R+9pnyOlrwXz/ZPk3MtpZ/9d/BtDTrzO49axoPzNmTjwGse1hxtJAmvow3Qfx+eHWnTXFzuJP/wHJJwRLOxzGZ5ymFnb6mmbzvkaVNlRMDIh3jgidcYwssGw7s8/n2orcVlqhEi4y85JejuPcCxHXX0aVLRTW3w6tF2Bnclhf69i/gAZp5hJJ0WPzaWJKKNi/LlIwJvzII/8X1wrb0jsJ9irHL8pa6UhQkhW5/iuNRkiXkvJdko6zGKl5VHcuHJzX82cynpOcVtOjXSo74H1X+bMYHJN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:03.2669 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da4e8af2-712f-4a0d-ae24-08df544c7ee4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7029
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

Notify the guest before a VF function level reset and send completion
after the scheduler has finished recovering that VF.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c     | 58 +++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h     |  6 ++
 drivers/gpu/drm/amd/sriov/sriov_reset.c       |  5 ++
 drivers/gpu/drm/amd/sriov/sriov_sched.c       | 20 +++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |  2 +
 5 files changed, 91 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
index 784a4de346a1..03887cc261a0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
@@ -908,6 +908,64 @@ void sriov_mailbox_wgr_post(struct amdgpu_device *adev)
 	sriov_mailbox_wgr_complete(adev);
 }
 
+int sriov_mailbox_vf_flr_pre(struct amdgpu_device *adev,
+			     struct sriov_vf_flr_context *ctx)
+{
+	struct sriov_sched_vf *vf;
+	int r;
+
+	ctx->notify_vf = sriov_sched_vf_flr_want_notify(adev, ctx->vf_idx);
+	ctx->guest_notified = false;
+	if (!ctx->notify_vf)
+		return 0;
+
+	vf = &adev->sriov->sched.vfs[ctx->vf_idx];
+	ctx->guest_notified = vf->reset_notified;
+	reinit_completion(&vf->ready_to_reset);
+	r = sriov_mailbox_send_flr_notification(adev, ctx->vf_idx);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV reset: VF%u FLR notification failed r=%d\n",
+			 ctx->vf_idx, r);
+		return 0;
+	}
+
+	vf->reset_notified = true;
+	ctx->guest_notified = true;
+	if (!wait_for_completion_timeout(
+		    &vf->ready_to_reset,
+		    msecs_to_jiffies(SRIOV_VF_FLR_READY_TIMEOUT_MS)))
+		dev_warn(adev->dev,
+			 "SR-IOV reset: VF%u did not acknowledge FLR notification\n",
+			 ctx->vf_idx);
+	return 0;
+}
+
+int sriov_mailbox_vf_flr_post(struct amdgpu_device *adev,
+			      struct sriov_vf_flr_context *ctx)
+{
+	struct sriov_sched_vf *vf;
+	int r;
+
+	if (!ctx->notify_vf || !ctx->flr_succeeded)
+		return 0;
+
+	vf = &adev->sriov->sched.vfs[ctx->vf_idx];
+	if (!vf->reset_notified)
+		return 0;
+
+	r = sriov_mailbox_send_flr_completion(adev, ctx->vf_idx);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV reset: VF%u FLR completion failed r=%d\n",
+			 ctx->vf_idx, r);
+		return 0;
+	}
+
+	vf->reset_notified = false;
+	return 0;
+}
+
 const struct sriov_init_func sriov_mailbox_func = {
 	.name = "mailbox",
 	.sw_init = sriov_mailbox_sw_init,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
index ecdfe00506aa..3b147f2ed226 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
@@ -25,6 +25,7 @@
 #define __SRIOV_MAILBOX_H__
 
 #include "amdgpu_irq.h"
+#include "sriov_reset.h"
 
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -38,6 +39,7 @@ struct sriov_init_func;
 #define SRIOV_MAILBOX_SRCID_VF_PF_ACK	0x8a
 
 #define SRIOV_WGR_READY_TIMEOUT_MS	500
+#define SRIOV_VF_FLR_READY_TIMEOUT_MS	10
 
 enum sriov_sched_event_id {
 	SRIOV_EVENT_INVALID = 0,
@@ -86,5 +88,9 @@ int sriov_mailbox_send_unrecov_err(struct amdgpu_device *adev,
 				   unsigned int vf_idx);
 void sriov_mailbox_wgr_pre(struct amdgpu_device *adev);
 void sriov_mailbox_wgr_post(struct amdgpu_device *adev);
+int sriov_mailbox_vf_flr_pre(struct amdgpu_device *adev,
+			     struct sriov_vf_flr_context *ctx);
+int sriov_mailbox_vf_flr_post(struct amdgpu_device *adev,
+			      struct sriov_vf_flr_context *ctx);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index fafd4a6a21c1..8b80d6eafef0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -26,6 +26,7 @@
 #include "amdgpu.h"
 #include "amdgpu_reset.h"
 #include "sriov.h"
+#include "sriov_mailbox.h"
 #include "sriov_reset.h"
 #include "sriov_sched_event.h"
 
@@ -53,6 +54,10 @@ static int sriov_reset_vf_flr_pre(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	r = sriov_mailbox_vf_flr_pre(adev, ctx);
+	if (r)
+		return r;
+
 	return sriov_sched_vf_flr_pre(adev, ctx);
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index 063d215b1dea..8216bacdcb66 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -351,6 +351,20 @@ static void sriov_sched_rlc_safe_mode(struct amdgpu_device *adev,
 	}
 }
 
+bool sriov_sched_vf_flr_want_notify(struct amdgpu_device *adev,
+				    unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+
+	if (vf_idx >= sched->num_vfs)
+		return false;
+
+	vf = &sched->vfs[vf_idx];
+	return vf->state == SRIOV_SCHED_VF_ACTIVE ||
+	       vf->full_access_event == SRIOV_EVENT_REQ_GPU_INIT;
+}
+
 int sriov_sched_vf_flr_pre(struct amdgpu_device *adev,
 			   struct sriov_vf_flr_context *ctx)
 {
@@ -436,6 +450,12 @@ int sriov_sched_vf_flr_post(struct amdgpu_device *adev,
 				 ctx->vf_idx, r);
 	}
 
+	r = sriov_mailbox_vf_flr_post(adev, ctx);
+	if (r) {
+		ctx->flr_succeeded = false;
+		return r;
+	}
+
 	if (vf->state == SRIOV_SCHED_VF_ACTIVE)
 		sriov_sched_remove_vf(adev, ctx->vf_idx);
 	vf->state = SRIOV_SCHED_VF_AVAILABLE;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
index 9ebebf3aae3b..8ba54c359d3f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
@@ -191,6 +191,8 @@ bool sriov_sched_event_queue_process_stop(
 extern const struct sriov_init_func sriov_sched_func;
 void sriov_sched_wgr_pre(struct amdgpu_device *adev);
 int sriov_sched_wgr_post(struct amdgpu_device *adev);
+bool sriov_sched_vf_flr_want_notify(struct amdgpu_device *adev,
+				    unsigned int vf_idx);
 int sriov_sched_vf_flr_pre(struct amdgpu_device *adev,
 			   struct sriov_vf_flr_context *ctx);
 int sriov_sched_vf_flr_post(struct amdgpu_device *adev,
-- 
2.34.1

