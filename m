Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81946606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 21:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZuRDDnJb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F23A10FE2C;
	Tue,  8 Dec 2026 21:06:27 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012011.outbound.protection.outlook.com [40.107.209.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDDA810FE5E
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 21:06:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fuFsG+jo1iSRpOZ7eJ+9uAn5yrBtIXfYbYoROev0E/F3srUHCLMtkRHngyNI3rptz4gyEJ2H+Qyp3xoqqhxXRnQarjCGETAbC7oFDwBErGFzRukyHG6x0Ikhz467HYc43RoS61qgkQxbgvJ+Si79Mx/7tVb/oONeVUWx4aJIO5H14S0D8h8r2jLWYuVoF6Ial+vlykyu6hGgkzw+I1J8mRjYEVnUU+U6UYMyjI45Va+gXBOJc/zRhlp7UHkG8fk5tOq+GzA8L5PqlSaisQIT7yhp7F07/2wEPzNK7begR+l6fPyUzRy5iccv00IRyyNteQUXioG7WTQ3aJedtCMBuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fp6oxGuyy1iEURSgNHlpbtKEdKna6kyxjoUq4DrC/LA=;
 b=FgH8rs7cqj7wXR6lL2fn6YAqm0c3yw+abhfBPNbMb9KPt9jY3QdVIO5R70/z4F9L1pcnoHTQmDQ4tMtkmLl6eOaoHI0x0j57StKEw5TEQyV2MqXk0V3gfrei78K9A9YqdrE1jt9jN7YzQK9cr2i7MQtgpFRmcYm/2GdjAj9zWHus/vB404230cVpWB6jtaCMuDydqcf8IINtDJj302cjNevGIUiZ4QD1GgiKoeoTuwAbbLBxJQTIKgFHJ+w+rZvjtP6dbRPYPyzEFH0BBTnYb22oFEYGlVYjjDLaR6Ouj/nAe2cB6zhhTPkmVyGSmGm9MNL3keBJ/1rtava7clhP9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fp6oxGuyy1iEURSgNHlpbtKEdKna6kyxjoUq4DrC/LA=;
 b=ZuRDDnJb75oFCCucyehfeTNKp9Y8HuD7NTMgugY73dxnSur4BVo1RNUsCgELPY7lfkV5CFWfSmauxTbutfOIUOk8uTJUcqqZeSBqXllRb97Oz2i/wt5pT0H0CZ7S0saugnKol+DMrI4N5nMjfswi/z8UxN8OIJ5tcwRLHZ1+q8M=
Received: from CH2PR20CA0020.namprd20.prod.outlook.com (2603:10b6:610:58::30)
 by SA1PR12MB6945.namprd12.prod.outlook.com (2603:10b6:806:24c::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:06:12 +0000
Received: from CH01EPF000BE94D.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::82) by CH2PR20CA0020.outlook.office365.com
 (2603:10b6:610:58::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 21:06:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH01EPF000BE94D.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 21:06:12 +0000
Received: from MKMWIAITKEN01.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 15:06:11 -0600
From: <will.aitken@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <lijo.lazar@amd.com>, Will Aitken <will.aitken@amd.com>
Subject: [PATCH] Revert "drm/amdgpu: Abort guest trn during ras reset"
Date: Tue, 8 Dec 2026 16:03:57 -0500
Message-ID: <20261208210357.14118-1-will.aitken@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94D:EE_|SA1PR12MB6945:EE_
X-MS-Office365-Filtering-Correlation-Id: 60d70a7d-cd89-48b5-7fb5-08df556f16e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261028144727099003|56012099006|10067099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: zUVG/2xADpHg95cfv6cT/HYFmPYpoToQq6R+J5gDcZisQ7MF9IA44kYyCXTG+G1w1sKrhs0KXzNQ7Nm+XqHMEmWUVbjTr8sxXBhdXtZKQjqpkcuL2qGpSRu/wZpQSEyojjLi7Sfd+SUcqFYZCrA+SWiAtBpluIel3ez/LXGA4H+BuE1f/KQAAJ3ymy9d+PSJlof3cXqUPr70Gfnp2qPI5fShaPg8GTh+bLwmM1KjQgzRa5g2EZDtN77axCuCXVdmfK/6Lx9Nr2qYN9H137cmq2fMMxHZTxB3GmrS62E2KeUpHKEtEJ2KlM3lnHtRCpBy387akp5P68proSVHmzVMhQdhglATJWGyBV/THZ7hstPUjnhVy9CXafM4biWmpgXC4olRPav5VW1ecYHRIcLLtRCl4U+qT2dVxa8+BNH21RM+DZY1wqEycchWyp1s+NtXGWwfRQujfBFb2Wkz9ADaF6MQOo/SJmWnUK0CCkjzdMWi7RmRjk08OrUOQ1Avqeutyo9ocUeTxlHSoF2OVa3/7XhlqhZAiUiAu4jrks30EWv8T912kp4yY5uPkeX3/BliYSQgP2FeAkh/jo5UPIRiJPPYR55+WkhNQzkR4OHZA55/Nq2qn0r+qnXL4k7uY9ZMX7AJzL9ymGFgfOczo22OhzIRRHmDrHGyh93d99N9cmaNarpD89ADYcWVuLjB9XqJ
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261028144727099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nkjcY8+F3hruGaomHCqDRQXkTPT8ecu1x/uC2m5sH88+08r7Q+sayekqyZzr3+5pHCjMK9p5R9ROGm7uZTW2MKxxGd1+ixKuP4R6uAZccN5d/kz487qsVMoEndm10HtBL1bPx+kXtimJ6eDkw5godsG5qXwqz/4wyAtju0QWXmEHn0CvTjCdES0nJs3h7UWJ+25Gk2Tyr5Q7b+Fsa8OYiZHZCB2zabIaxBVYbxZAwNFpyf5+/HLYfGjGIkIKl4W8OfXspanT9ZcZbZL39M/TakUAiWY5NouxwRpCTwe5NskXNEYml5UMhE/DXVu4X2KuaWL8/jhRTx1mA2VqXRp/9TfK7EX2Zmjy4zn3sohEPpbffvxeFZFujMTapyiiZ6+r5K4L099KYFvvDI1BgWf8DxFqKNoMC639QBaXROU6EgimR4Qzc457EUoL3KbYuu9m
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:06:12.3380 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60d70a7d-cd89-48b5-7fb5-08df556f16e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE94D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6945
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Will Aitken <will.aitken@amd.com>

This reverts commit ca2f4ac0fd0532a3309122ecdcd06a649ca2f955.

There is a race condition where on a host initiated reset, sometimes the
guest is waiting longer than it takes for NV_MAILBOX_POLL_FLR_TIMEDOUT.
After timing out, the guest currently unconditionally proceeds to do the
following IDH_REQ_GPU_INIT_ACCESS, sees that the mailbox is down,
assumes there's a ras recovery underway and drops the request for full
access.  Programming registers via the rlcg fails after that and the
guest cannot recover. Reverting until a safer solution is found.

Signed-off-by: Will Aitken <will.aitken@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h |  2 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c    |  7 ++----
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c    | 30 +++++++-----------------
 4 files changed, 13 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 0af34b036ca8..cf04deaca15b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -84,7 +84,7 @@ int amdgpu_virt_request_full_gpu(struct amdgpu_device *adev, bool init)
 
 	if (virt->ops && virt->ops->req_full_gpu) {
 		r = virt->ops->req_full_gpu(adev, init);
-		if (r && r != -EBUSY) {
+		if (r) {
 			adev->no_hw_access = true;
 			return r;
 		}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
index 7b0066758119..162dbe5d07c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
@@ -106,7 +106,7 @@ struct amdgpu_virt_ops {
 	int (*reset_gpu)(struct amdgpu_device *adev);
 	void (*ready_to_reset)(struct amdgpu_device *adev);
 	int (*wait_reset)(struct amdgpu_device *adev);
-	int (*trans_msg)(struct amdgpu_device *adev, enum idh_request req,
+	void (*trans_msg)(struct amdgpu_device *adev, enum idh_request req,
 			  u32 data1, u32 data2, u32 data3);
 	void (*ras_poison_handler)(struct amdgpu_device *adev,
 					enum amdgpu_ras_block block);
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
index e9e3bf792569..e8986142752c 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
@@ -126,9 +126,8 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 	return -ETIME;
 }
 
-static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
-	      enum idh_request req, u32 data1, u32 data2, u32 data3)
-{
+static void xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
+	      enum idh_request req, u32 data1, u32 data2, u32 data3) {
 	u32 reg;
 	int r;
 	uint8_t trn;
@@ -169,8 +168,6 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
 		dev_err(adev->dev, "Doesn't get ack from pf, continue\n");
 
 	xgpu_ai_mailbox_set_valid(adev, false);
-
-	return r;
 }
 
 static int xgpu_ai_send_access_requests(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c074..711b68dee577 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -82,22 +82,12 @@ static uint8_t xgpu_nv_peek_ack(struct amdgpu_device *adev)
 	return RREG8(NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE) & 2;
 }
 
-static bool xgpu_nv_rcvd_ras_intr(struct amdgpu_device *adev)
-{
-	enum idh_event msg = xgpu_nv_mailbox_peek_msg(adev);
-
-	return (msg == IDH_RAS_ERROR_DETECTED || msg == 0xFFFFFFFF);
-}
-
 static int xgpu_nv_poll_ack(struct amdgpu_device *adev)
 {
 	int timeout  = NV_MAILBOX_POLL_ACK_TIMEDOUT;
 	u8 reg;
 
 	do {
-		if (xgpu_nv_rcvd_ras_intr(adev))
-			return -EBUSY;
-
 		reg = RREG8(NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE);
 		if (reg & 2)
 			return 0;
@@ -151,7 +141,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 	return -ETIME;
 }
 
-static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
+static void xgpu_nv_mailbox_trans_msg (struct amdgpu_device *adev,
 	      enum idh_request req, u32 data1, u32 data2, u32 data3)
 {
 	int r;
@@ -164,9 +154,6 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 	 * will return immediatly
 	 */
 	do {
-		if (xgpu_nv_rcvd_ras_intr(adev))
-			return -EBUSY;
-
 		xgpu_nv_mailbox_set_valid(adev, false);
 		trn = xgpu_nv_peek_ack(adev);
 		if (trn) {
@@ -188,8 +175,6 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 		dev_err(adev->dev, "Doesn't get ack from pf, continue\n");
 
 	xgpu_nv_mailbox_set_valid(adev, false);
-
-	return r;
 }
 
 static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
@@ -207,11 +192,7 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 		goto out;
 	}
 
-	r = xgpu_nv_mailbox_trans_msg(adev, req, data1, data2, data3);
-	if (r == -EBUSY) {
-		dev_warn(adev->dev, "Ras interrupt detected, dropping request 0x%x\n", req);
-		goto out;
-	}
+	xgpu_nv_mailbox_trans_msg(adev, req, data1, data2, data3);
 
 	switch (req) {
 	case IDH_REQ_GPU_INIT_ACCESS:
@@ -619,6 +600,13 @@ static void xgpu_nv_ras_poison_handler(struct amdgpu_device *adev,
 	}
 }
 
+static bool xgpu_nv_rcvd_ras_intr(struct amdgpu_device *adev)
+{
+	enum idh_event msg = xgpu_nv_mailbox_peek_msg(adev);
+
+	return (msg == IDH_RAS_ERROR_DETECTED || msg == 0xFFFFFFFF);
+}
+
 static int xgpu_nv_req_ras_err_count(struct amdgpu_device *adev)
 {
 	return xgpu_nv_send_access_requests(adev, IDH_REQ_RAS_ERROR_COUNT);
-- 
2.43.0

