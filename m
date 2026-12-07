Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CA6606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SJ/KkUD9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1437510F1AD;
	Mon,  7 Dec 2026 10:25:08 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013048.outbound.protection.outlook.com
 [40.107.201.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CE0310F1A0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a4TsKhI1fdlNJAkhPObPlflrM/01NNXvwSZKLUS2VrMYPUKomL1DmdeBmqpIGCTbM20iZxqxClmFiA8wM0JwWnxaVcSiWKkbBetXhPj7KW07uXGUGen2J6bTXJcJ+e2mTfkHrg5kNB/bRPlhaalXM3hgUeRX1/eIFvbfWGaiHI0zTCuHYE/OouSpqbe720QPWKBXM/UdLjd+Ngb1wl0FO/YSWFoGOj91Fwc2HLGM2VGSrFwpjLwuVSlzoddFdxcsSi2rFFgk7Kh/FzOhj86kMalLsXldIxQZACJoUmBLc7BwgVVKZhhZkFfLqtyd56i8Ln24DTH/epX/UiE4m4/ssA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v7h1wMCAI0fS8wK4V3JHl7vRuHqc9y5/czA+CSHBxu8=;
 b=b3ViZAvPm2VE0ptnDoxkNN27URed39Y61dzkLrkpzTDcM7FfqWSYa3x6Y7UQtTH63KJDtE8iqYDjnyTN5sYNK0A4CKlMA8bfXaK8ztTYgmDXVkrgHnAY5A5RE7tjkQhRqhbeWTDzsMhQrWALQU27SJjwGY/zi+50R7SC2nW9nwHSjUAJCGo3hrKhcNHEbDFVt8nrPyTyzNj91uq1tVRyGSD014HWN0XA9jhiyPfALtH0IaPJb8+B6cbEfmGpj1PixyMjcXvauO2HDrFBG+0SXHDRDeEGyyeVwnk13UfQVgFE3yijAVkmy3mmK3yNu4K2Fy7LmoSZwJ5L+YA66jCpRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v7h1wMCAI0fS8wK4V3JHl7vRuHqc9y5/czA+CSHBxu8=;
 b=SJ/KkUD9Xdiht4avqyeJPG48ZgmiAq8WoTeeHdEg6yuk2s1Ohp7ucMb53JQN3WDZeMswWM5j/thcB5RUuG+7MJKlA7nNuoMeHvamTKetN1F/6yPEqKpiByHN/ZjYF1Mo7EWWC0HWVOlNdtK3AeEZShL40F7AzrmaOPWBea/ulsg=
Received: from CH2PR14CA0010.namprd14.prod.outlook.com (2603:10b6:610:60::20)
 by MW6PR12MB8736.namprd12.prod.outlook.com (2603:10b6:303:244::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:24:51 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:610:60:cafe::95) by CH2PR14CA0010.outlook.office365.com
 (2603:10b6:610:60::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:24:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:24:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:50 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:49 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:24:48 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 55/69] drm/amd/sriov: add mailbox WGR notify
 and restore
Date: Mon, 7 Dec 2026 18:24:42 +0800
Message-ID: <a17aee4420512a7fff69f17cee954c4bb8c04d3b.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|MW6PR12MB8736:EE_
X-MS-Office365-Filtering-Correlation-Id: 78046d81-abff-4ee6-9533-08df544c539f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261022115727099003|261021133027099003|261021135927099003|261021130227099003|261022075727099003|261022113327099003|261028144727099003|261026140227099003|261026130827099003|261021121427099003|261026135527099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: MIrp0VS6iWBaoZaHVey4m0Nymt6sLzmeAFbiSiG+ewwft3jP4t4eSYrfz7qO/0gA14VLxi/Z392rytUa7pJTQuejh/mKvnBO9TLknnpGJACjOTvsKdPCZiqzCic8i4T/UbYCgXDnCBsFkwX1y3HLb6NT83I05sCWzTSbHKPxMP690iBJT+8pEdJ4v62LgC1MySzgsrhjGQoqitNxWJlaMD32u4jwVg3eOlN3jrkdWV5H3d3gON2GkgJyJsPvPboasUBQj53uM1DGngZK7MV4fFz1iXSWYiDen1JxzNKOy0qXnJybEEoMvsts7KRx+1CXU2ArXiwvypPF/NxhIN6UPmsP9eUlMtqP9tG1ZtipjK1ZzuOfKUMTddcC6GRuQ1aga+16/u4pS1phWknKTI084a3yzHzuLK5A+bzxGHdSa84OniqNyHeIGQVqmKd5wueGSNHHkNt/2HXhrrMwBglKQD9Xgi8THTrbDio1SeZ/U3/eHOUeGvOHKRbLHAesqOKKPV1WK1ywEA1leWkek1wD3j9pA/ipRe0BTQ9EkdjWosTh2NUlv9WFayG3B0IrKjBBhBCol5NUfPbifc3lGor8wAnsnt3BrcZTAubO2nRUZeDEP5fpyc/Y2BsIFErD8tC7ONKw1iZUbrf5KF6U6Hob4UlRmRl0UghEadZZcXavX7DeWKtD6JHPZcFRDAGhw6SkVK0U2QVpOmM3pTAYUrJiUg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261022115727099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026140227099003)(261026130827099003)(261021121427099003)(261026135527099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Qd6+WiZlzk09iLunSjfOQWW9i/YoI2YIsDcfKLJcQ5lyQVF54+9iIlGIeSaf2+zdabOQok/j5MtWWnlrgkC9/cz4nF2DVGi1RVGXWdnN/qhopPSTsKB2klDRgMLQtt6iUvrNbSLdlfXVrB6k/3YTOLV0hhdc/pcbyxHmo22ZSuZZp+z2A5AG4zKbi4icLTARUzPGDr47X/GASiDoyvlgIYo9gYdt+FEuEQhW06HJPa8dzQC79L9zEskSxRVkhsGtxpqLxiaW7Za+EU86s7EBOnNPWTyqwwKLRoc+zBIjym5fB8yVYMexiIbMHEHbWT/BmHc8wdvOijp8/FEpOnvTq4QW0Cp98+rz7ueNoLZKY6FRdtWbLmGTUDWnOWitFd0Xy2cQ+xcoKj8OsPo0kkEW3E9ajc5y3aDFyic41yyJJP+LcXT/IyDi/bJp0GAzd69e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:24:50.5964 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78046d81-abff-4ee6-9533-08df544c539f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8736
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

Notify guests and save the mailbox registers before reset, then restore
that snapshot and send completion from late init.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c             |   2 +
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c     | 314 +++++++++++++++++-
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h     |  14 +-
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |   6 +
 4 files changed, 325 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index e8a8c6698c08..632a5d939fe6 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -619,6 +619,7 @@ static void sriov_wgr_pre(struct amdgpu_device *adev)
 		return;
 
 	sriov_sched_wgr_pre(adev);
+	sriov_mailbox_wgr_pre(adev);
 }
 
 static int sriov_wgr_post(struct amdgpu_device *adev)
@@ -626,6 +627,7 @@ static int sriov_wgr_post(struct amdgpu_device *adev)
 	if (!adev || !adev->sriov)
 		return 0;
 
+	sriov_mailbox_wgr_post(adev);
 	return sriov_sched_wgr_post(adev);
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
index ab9ece765103..784a4de346a1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
@@ -1,4 +1,3 @@
-// SPDX-License-Identifier: MIT
 /*
  * Copyright 2026 Advanced Micro Devices, Inc.
  *
@@ -35,6 +34,9 @@ static void sriov_mailbox_handle_vf2pf_valid(struct amdgpu_device *adev,
 					     u32 vf_idx, u32 src_id);
 static void sriov_mailbox_handle_pf2vf_ack(struct amdgpu_device *adev,
 					   u32 vf_idx, u32 src_id);
+static int sriov_mailbox_receive_msg(struct amdgpu_device *adev,
+				     unsigned int vf_idx, u32 *dw0, u32 *dw1,
+				     u32 *dw2, u32 *dw3);
 
 static int sriov_mailbox_clear_trn_msg_locked(struct amdgpu_device *adev,
 					      unsigned int vf_idx)
@@ -69,7 +71,7 @@ static int sriov_mailbox_clear_trn_msg_locked(struct amdgpu_device *adev,
 	return 0;
 }
 
-enum sriov_sched_event_id
+static enum sriov_sched_event_id
 sriov_mailbox_get_valid_vf_event(struct amdgpu_device *adev, u32 event)
 {
 	switch (event) {
@@ -85,6 +87,8 @@ sriov_mailbox_get_valid_vf_event(struct amdgpu_device *adev, u32 event)
 		return SRIOV_EVENT_REQ_GPU_RESET;
 	case MB_REQ_MSG_LOG_VF_ERROR:
 		return SRIOV_EVENT_LOG_VF_ERROR;
+	case MB_REQ_MSG_READY_TO_RESET:
+		return SRIOV_EVENT_READY_TO_RESET;
 	case MB_REQ_MSG_REQ_GPU_INIT_DATA:
 		return SRIOV_EVENT_REQ_GPU_INIT_DATA;
 	default:
@@ -161,6 +165,12 @@ static void sriov_mailbox_handle_vf2pf_valid(struct amdgpu_device *adev,
 			 vf_idx, msg_data[1], msg_data[2], msg_data[3]);
 		return;
 	}
+	if (sched_event == SRIOV_EVENT_READY_TO_RESET) {
+		if (vf_idx < adev->sriov->sched.num_vfs)
+			complete(&adev->sriov->sched.vfs[vf_idx].ready_to_reset);
+		return;
+	}
+
 	r = sriov_sched_queue_event_ex(
 		adev, vf_idx, sched_event, SRIOV_GPUIOV_BLOCK_ALL,
 		msg_data);
@@ -395,9 +405,9 @@ static int sriov_mailbox_sw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
-int sriov_mailbox_receive_msg(struct amdgpu_device *adev,
-			      unsigned int vf_idx, u32 *dw0, u32 *dw1,
-			      u32 *dw2, u32 *dw3)
+static int sriov_mailbox_receive_msg(struct amdgpu_device *adev,
+				     unsigned int vf_idx, u32 *dw0, u32 *dw1,
+				     u32 *dw2, u32 *dw3)
 {
 	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
 	u32 *msg[SRIOV_MAILBOX_DATA_LEN] = { dw0, dw1, dw2, dw3 };
@@ -545,6 +555,15 @@ int sriov_mailbox_send_init_data(struct amdgpu_device *adev,
 	return r;
 }
 
+int sriov_mailbox_send_unrecov_err(struct amdgpu_device *adev,
+				   unsigned int vf_idx)
+{
+	u32 msg[3] = { MB_RES_MSG_UNRECOV_ERR_NOTIFICATION, 0, 0 };
+
+	return sriov_mailbox_send_msg_valid(adev, vf_idx, msg,
+					    ARRAY_SIZE(msg), true);
+}
+
 static int sriov_mailbox_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
@@ -606,10 +625,295 @@ static int sriov_mailbox_hw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_mailbox_send_flr_notification(struct amdgpu_device *adev,
+					       unsigned int vf_idx)
+{
+	u32 msg[3] = { MB_RES_MSG_FLR_NOTIFICATION, 0, 0 };
+	bool need_valid = true;
+
+	if (vf_idx < adev->sriov->sched.num_vfs &&
+	    adev->sriov->sched.vfs[vf_idx].full_access_event ==
+	    SRIOV_EVENT_REQ_GPU_INIT)
+		need_valid = false;
+
+	return sriov_mailbox_send_msg_valid(adev, vf_idx, msg,
+					    ARRAY_SIZE(msg), need_valid);
+}
+
+static int sriov_mailbox_send_flr_completion(struct amdgpu_device *adev,
+					     unsigned int vf_idx)
+{
+	u32 msg[3] = { MB_RES_MSG_FLR_NOTIFICATION_COMPLETION, 0, 0 };
+
+	return sriov_mailbox_send_msg_valid(adev, vf_idx, msg,
+					    ARRAY_SIZE(msg), false);
+}
+
+static void sriov_mailbox_disable_irqs(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+
+	if (mailbox->irq_enabled) {
+		amdgpu_irq_put(adev, &mailbox->ack_irq, 0);
+		amdgpu_irq_put(adev, &mailbox->rcv_irq, 0);
+		mailbox->irq_enabled = false;
+	}
+}
+
+static int sriov_mailbox_enable_irqs(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	int r;
+
+	r = amdgpu_irq_get(adev, &mailbox->rcv_irq, 0);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: enable vf2pf valid irq failed r=%d\n",
+			 r);
+		return r;
+	}
+
+	r = amdgpu_irq_get(adev, &mailbox->ack_irq, 0);
+	if (r) {
+		amdgpu_irq_put(adev, &mailbox->rcv_irq, 0);
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: enable pf2vf ack irq failed r=%d\n",
+			 r);
+		return r;
+	}
+
+	mailbox->irq_enabled = true;
+
+	return 0;
+}
+
+static int sriov_mailbox_restore_vf_state_locked(struct amdgpu_device *adev,
+						 unsigned int vf_idx)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	struct sriov_mailbox_vf_state *st;
+	int r;
+	int i;
+
+	if (!mailbox->state_vf || vf_idx >= adev->num_vfs)
+		return -EINVAL;
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg_valid ||
+	    !adev->sriov->nbio_funcs->mailbox_ack_msg)
+		return -EOPNOTSUPP;
+
+	st = &mailbox->state_vf[vf_idx];
+	r = sriov_mailbox_select_vf(adev, vf_idx);
+	if (r)
+		return r;
+
+	if (st->rcv_msg_acked) {
+		r = adev->sriov->nbio_funcs->mailbox_ack_msg(adev, vf_idx);
+		if (r)
+			return r;
+	}
+
+	for (i = 0; i < SRIOV_MAILBOX_DATA_LEN; i++) {
+		r = adev->sriov->nbio_funcs->mailbox_trn_msg(
+			adev, vf_idx, i, st->msg_trn_dw[i]);
+		if (r)
+			return r;
+	}
+
+	if (READ_ONCE(st->trn_msg_valid)) {
+		r = adev->sriov->nbio_funcs->mailbox_trn_msg_valid(
+			adev, vf_idx, true);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+static void sriov_mailbox_wgr_save(struct amdgpu_device *adev);
+
+static int sriov_mailbox_suspend(struct amdgpu_device *adev)
+{
+	sriov_mailbox_wgr_save(adev);
+	sriov_mailbox_disable_irqs(adev);
+	return 0;
+}
+
+static int sriov_mailbox_wgr_restore(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	unsigned long flags;
+	unsigned int i;
+	int r = 0;
+
+	if (!mailbox->state_vf)
+		return 0;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	for (i = 0; i < adev->num_vfs; i++) {
+		r = sriov_mailbox_restore_vf_state_locked(adev, i);
+		if (r)
+			break;
+	}
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+
+	return r;
+}
+
+static int sriov_mailbox_resume(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	int r;
+
+	if (!mailbox->sw_init || !mailbox->irq_registered)
+		return -EINVAL;
+
+	if (adev->sriov->nbio_funcs &&
+	    adev->sriov->nbio_funcs->mailbox_reset) {
+		r = adev->sriov->nbio_funcs->mailbox_reset(adev);
+		if (r) {
+			dev_warn(adev->dev,
+				 "SR-IOV mailbox: reset on resume failed r=%d\n",
+				 r);
+			return r;
+		}
+	}
+
+	r = sriov_mailbox_wgr_restore(adev);
+	if (r)
+		return r;
+
+	return sriov_mailbox_enable_irqs(adev);
+}
+
+static bool sriov_mailbox_vf_needs_wgr_notify(const struct sriov_sched_vf *vf)
+{
+	return vf->state == SRIOV_SCHED_VF_ACTIVE;
+}
+
+static void sriov_mailbox_wgr_save(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	struct sriov_mailbox_vf_state *st;
+	const struct sriov_nbio_funcs *nbio = adev->sriov->nbio_funcs;
+	u32 trn[SRIOV_MAILBOX_DATA_LEN];
+	unsigned long flags;
+	unsigned int i;
+	int r;
+	bool acked;
+
+	if (!mailbox->hw_init || !mailbox->state_vf || !nbio ||
+	    !nbio->mailbox_read_trn_state)
+		return;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	for (i = 0; i < adev->num_vfs; i++) {
+		st = &mailbox->state_vf[i];
+		acked = false;
+
+		WRITE_ONCE(st->trn_msg_valid, false);
+		r = sriov_mailbox_select_vf(adev, i);
+		if (r)
+			continue;
+		r = nbio->mailbox_read_trn_state(adev, i, trn, &acked);
+		if (r)
+			continue;
+		memcpy(st->msg_trn_dw, trn, sizeof(trn));
+		st->rcv_msg_acked = acked;
+	}
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+}
+
+void sriov_mailbox_wgr_pre(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf;
+	unsigned long deadline;
+	unsigned long remaining;
+	unsigned int i;
+	u32 mask = 0;
+	int r;
+
+	mutex_lock(&adev->sriov->reset.lock);
+
+	for (i = 0; i < sched->num_vfs; i++) {
+		vf = &sched->vfs[i];
+		if (!sriov_mailbox_vf_needs_wgr_notify(vf))
+			continue;
+
+		reinit_completion(&vf->ready_to_reset);
+		r = sriov_mailbox_send_flr_notification(adev, i);
+		if (r) {
+			dev_warn(adev->dev,
+				 "SR-IOV: VF%u WGR notification failed r=%d\n",
+				 i, r);
+			continue;
+		}
+		vf->reset_notified = true;
+		mask |= BIT(i);
+	}
+
+	if (mask) {
+		deadline = jiffies + msecs_to_jiffies(SRIOV_WGR_READY_TIMEOUT_MS);
+		for (i = 0; i < sched->num_vfs; i++) {
+			if (!(mask & BIT(i)))
+				continue;
+
+			if (time_after_eq(jiffies, deadline)) {
+				dev_warn(adev->dev,
+					 "SR-IOV: VF%u WGR READY_TO_RESET timed out\n",
+					 i);
+				continue;
+			}
+
+			remaining = deadline - jiffies;
+			if (!remaining)
+				remaining = 1;
+
+			if (!wait_for_completion_timeout(
+				    &sched->vfs[i].ready_to_reset, remaining))
+				dev_warn(adev->dev,
+					 "SR-IOV: VF%u did not acknowledge WGR notification\n",
+					 i);
+		}
+	}
+
+	mutex_unlock(&adev->sriov->reset.lock);
+}
+
+static void sriov_mailbox_wgr_complete(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+	int r;
+
+	mutex_lock(&adev->sriov->reset.lock);
+	for (i = 0; i < sched->num_vfs; i++) {
+		if (!sched->vfs[i].reset_notified)
+			continue;
+
+		r = sriov_mailbox_send_flr_completion(adev, i);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV: VF%u WGR completion failed r=%d\n",
+				 i, r);
+		sched->vfs[i].reset_notified = false;
+	}
+	mutex_unlock(&adev->sriov->reset.lock);
+}
+
+void sriov_mailbox_wgr_post(struct amdgpu_device *adev)
+{
+	sriov_mailbox_wgr_complete(adev);
+}
+
 const struct sriov_init_func sriov_mailbox_func = {
 	.name = "mailbox",
 	.sw_init = sriov_mailbox_sw_init,
 	.sw_fini = sriov_mailbox_sw_fini,
 	.hw_init = sriov_mailbox_hw_init,
 	.hw_fini = sriov_mailbox_hw_fini,
+	.suspend = sriov_mailbox_suspend,
+	.resume = sriov_mailbox_resume,
 };
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
index 39c47c35bbdb..ecdfe00506aa 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
@@ -1,4 +1,3 @@
-/* SPDX-License-Identifier: MIT */
 /*
  * Copyright 2026 Advanced Micro Devices, Inc.
  *
@@ -30,6 +29,7 @@
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
+struct amdgpu_device;
 struct sriov_init_func;
 
 #define SRIOV_MAILBOX_SRCID_PF_VF_VALID	0x87
@@ -37,6 +37,8 @@ struct sriov_init_func;
 #define SRIOV_MAILBOX_SRCID_VF_PF_VALID	0x89
 #define SRIOV_MAILBOX_SRCID_VF_PF_ACK	0x8a
 
+#define SRIOV_WGR_READY_TIMEOUT_MS	500
+
 enum sriov_sched_event_id {
 	SRIOV_EVENT_INVALID = 0,
 	SRIOV_EVENT_REQ_GPU_INIT = 0xef00,
@@ -46,6 +48,7 @@ enum sriov_sched_event_id {
 	SRIOV_EVENT_REQ_GPU_RESET,
 	SRIOV_EVENT_LOG_VF_ERROR,
 	SRIOV_EVENT_REQ_GPU_INIT_DATA,
+	SRIOV_EVENT_READY_TO_RESET,
 	SRIOV_EVENT_SCHED_FORCE_SWITCH_VF = 0xff02,
 };
 
@@ -75,14 +78,13 @@ struct sriov_mailbox {
 };
 
 extern const struct sriov_init_func sriov_mailbox_func;
-enum sriov_sched_event_id
-sriov_mailbox_get_valid_vf_event(struct amdgpu_device *adev, u32 event);
-int sriov_mailbox_receive_msg(struct amdgpu_device *adev,
-			      unsigned int vf_idx, u32 *dw0, u32 *dw1,
-			      u32 *dw2, u32 *dw3);
 int sriov_mailbox_send_ready_to_access(struct amdgpu_device *adev,
 				       unsigned int vf_idx);
 int sriov_mailbox_send_init_data(struct amdgpu_device *adev,
 				 unsigned int vf_idx);
+int sriov_mailbox_send_unrecov_err(struct amdgpu_device *adev,
+				   unsigned int vf_idx);
+void sriov_mailbox_wgr_pre(struct amdgpu_device *adev);
+void sriov_mailbox_wgr_post(struct amdgpu_device *adev);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 3d06fcdd8c59..0e03038aa99a 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -454,6 +454,12 @@ static void sriov_sched_set_vf_cond_avail(struct amdgpu_device *adev,
 	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
 	int r;
 
+	r = sriov_mailbox_send_unrecov_err(adev, vf_idx);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV sched: VF%u unrecoverable-error notify failed r=%d\n",
+			 vf_idx, r);
+
 	sriov_sched_close_full_access_gates(
 		adev, vf_idx,
 		SRIOV_VF_ACCESS_FB | SRIOV_VF_ACCESS_DOORBELL |
-- 
2.34.1

