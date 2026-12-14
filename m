Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E014606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bnq7vNIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D02C910F355;
	Mon, 14 Dec 2026 08:52:00 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012038.outbound.protection.outlook.com
 [40.93.195.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3122110F3A9
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQ3ixBEx/E6beA+QsDOOdol7Ekd0TERZWoeNet30y6sBGP9g2sheyg9GeszUPEfpbE9XQkba2AykXWFmmY4kzeqw/Pbds+9WbUYczLKdl7GJvO+ZoLv/90flVq5bLpLkhQlZsXc10TvGtYxhCA1R4cxl7thaadWAtG7vn8QpdHuH60FhNVj/b/8+ci4yd8rk0XtJVXWA/aAa5K6eyWL4iHJQDy2U/5+k6ZV3DDX8yLelLLnYrfSw0IkIime7jdo0kZHw3QG3cqioyf/1hsZqbePcJHofroG/u/vvw5fr64RJoxgjdzdse4iyhhvQR6t17QTRLDPfVvt0X4NqWKs03A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YL9rndOoGw/zJinv7HrSh1pM8fF1nJg0aVi4UYaMJnE=;
 b=SuQ+FAiuSmodCMwXfzlqwHAS7BBxnDkuf1w4hlN1PB1cbwoV4014tUJXpgE/Hxpov3ksqDJ+deSY7m4oPEqLMtdUA+IFGzbqLQjXeaNAS940K6MiX1HC5mt4oc4yaAOJYi2anBz54uB8dzhlIPuyD3aTcVU3zR7LQN0AzsdkX2Z5thR4yG5yS5MGBZekOBuV0HT1eM5tcgffarVpgMgDQsPkTxfs99hFcSnLJj5qWx2yMRRrGMOXwFEM8knlarKY75PuDDM5aOungvWrAKH0tSh5Gp4ESftIpJsoVSWGmG9uTfBtNeiVJJQr6vFA8Ym5mVj4PdwGVX9WuwqUz5WB2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YL9rndOoGw/zJinv7HrSh1pM8fF1nJg0aVi4UYaMJnE=;
 b=Bnq7vNIKHyTXV8vD7zwdSGMwdOEOt1qd5IuByd9O9p5a9Dn8LqXss3va3PzOlmGVjAn7dyb1yxsL3EGGPifBQHYua9lJt430riKdaD86tZuJAq12cUpUnQQ5ZcqbGuWUQl2W9lUct6aFDp5jwYmwRCvxdO7wuC4KzY7W6ZFHJNE=
Received: from BN0PR07CA0028.namprd07.prod.outlook.com (2603:10b6:408:141::27)
 by MW3PR12MB4409.namprd12.prod.outlook.com (2603:10b6:303:2d::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 14 Dec
 2026 08:51:48 +0000
Received: from BN3PEPF00022BD5.namprd03.prod.outlook.com
 (2603:10b6:408:141:cafe::23) by BN0PR07CA0028.outlook.office365.com
 (2603:10b6:408:141::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 08:51:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BD5.mail.protection.outlook.com (10.167.248.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 08:51:47 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 02:51:46 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Pierre-eric.Pelloux-prayer@amd.com>, Prike Liang <Prike.Liang@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Sunil Khatri <sunil.khatri@amd.com>
Subject: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
Date: Mon, 14 Dec 2026 16:51:22 +0800
Message-ID: <20261214085122.1146437-2-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214085122.1146437-1-Prike.Liang@amd.com>
References: <20261214085122.1146437-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD5:EE_|MW3PR12MB4409:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ff9d67c-bd43-4b41-2f26-08df59bf7cf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|36860700016|82310400026|10067099003|13003099007|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|261009223027099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: rTIo3WF80Rc6I+mNtG/qze5GhnfUc6udZLrGZbUwtBtK7Gx1irusM0lNw+B+S5vc9P20mkLlFGWtLG2ieLak0hAfeNbk7KeaXvJAD/5JW8ftZD/NMbkYS1ZvhdIAw0isl8YErrUkJ86NEW9uFeQBONDfduMyE30ieRhSHYghOxb6bd9qe820yMDWaViB7+EjJ1u1qEIELI1QfnqMCEYBYrQIaxwPRHYbS2oH1jEX0VPeZ1NFTgQ9L/GBusfTkeV2ebLTENsGsReBaUp3XAkHaP5dg1ua30RfFMzdnuaNaqjYljTWPLgy7JxZPvdqSnc+wayTzkD+pVfbNQKwMRlnM+wO0iCjphkjBfitq6/rNCB55Mf17jGidvkX05QDdhdRbo3xf5VfjdS1DyaRo+qJSqYTu6AfRPPDL4bZ+mycFkcnkP2Y5CwEkNCR58VGESDh2WuRMR6O/KNI2tQ0DM3jgoEoAT7uU9SEHBJz2xjefjNLAlq85yJJRLaemwkU3CwtyfqbBncCePqM69EHUxo0L+aJ45mfVT2rp8fpdPN4bROl7h2ZFYDdX6mSgXQRDmGCNtmiULeFFG+PAT0uYa31p0uCuMlWd+Obgc7VM8Z/cBxolSGhfpim0RCQnh7/bRX3sylZ1QEifQite0/9JudACA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(82310400026)(10067099003)(13003099007)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: REvIB5/PjGAvEvyJ3jFkZE3GiCBeKeD0RvSaBzmaPGs7IQMfDVdxzVF3TvL0GsQy7mx0pwyup9VCora7cRSd8cHrmncPSEcrNXw5Fb3KBYbaiC1xNh61CSCNgoBkBO3Wp0KiADb8ADeLn+jmktt7aBa0fJKFD47FRDOOkTlyRxnPNoYzortMvf854nbno7abYUptcA5YeQPCbpBNIMwOx4gs3enXNdWfzdLInnc1v/ciSGoIzJtf0QhRZcavN3q/EnCIv8s8k7T6vTOO9QfiWSEElUmAsrjtQAkY8pUkxHuIJcD/sP59Y8YRzyzrlavoe8P32SvEYJA947Stt+qOSWTmiElxVVeaJStys+dD+PqMw5fsWb1eelH82o1eaz9l0W6XBh7wlKqfnkfZRWIta2aq6gMXWe6QbPNvX00RJDIguF5FPLJoYjcTr6pvwvjV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:51:47.9342 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ff9d67c-bd43-4b41-2f26-08df59bf7cf2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4409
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save the VM generation at queue creation. Report BROKEN if the queue is
hung, has an invalid VA, or its saved generation differs from the
current VM generation. Set RESET_IN_PROGRESS whenever the device is in
reset, including when the queue is still usable.

Validate the query inputs like a queue free and look up the queue by ID
under userq_mutex. Drop the queue reference after unlocking because the
final put may destroy the queue and acquire the same mutex.

Link: https://lists.freedesktop.org/archives/amd-gfx/2026-September/153422.html # Mesa design discussion
Link: https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/487
Link: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47411
Co-developed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Reviewed-by: Sunil Khatri <sunil.khatri@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 39 +++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  1 +
 2 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 902be400d2b7..783459f1c841 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -726,6 +726,7 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	queue->queue_type = args->in.ip_type;
 	queue->vm = &fpriv->vm;
 	queue->priority = priority;
+	queue->generation = amdgpu_vm_generation(adev, &fpriv->vm);
 	queue->xcp_id = (fpriv->xcp_id != AMDGPU_XCP_NO_PARTITION) ?
 				fpriv->xcp_id : 0;
 	queue->userq_mgr = uq_mgr;
@@ -841,6 +842,37 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	return r;
 }
 
+static int
+amdgpu_userq_query_status(struct drm_file *filp, union drm_amdgpu_userq *args)
+{
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+	struct amdgpu_userq_mgr *uq_mgr = &fpriv->userq_mgr;
+	struct amdgpu_device *adev = uq_mgr->adev;
+	struct amdgpu_usermode_queue *queue;
+	int queue_id = args->in.queue_id;
+
+	mutex_lock(&uq_mgr->userq_mutex);
+
+	queue = amdgpu_userq_get(uq_mgr, queue_id);
+	if (!queue) {
+		mutex_unlock(&uq_mgr->userq_mutex);
+		return -EINVAL;
+	}
+
+	args->out_qs.flags = 0;
+	if (queue->state == AMDGPU_USERQ_STATE_HUNG ||
+	    queue->state == AMDGPU_USERQ_STATE_INVALID_VA ||
+	    queue->generation != amdgpu_vm_generation(adev, &fpriv->vm))
+		args->out_qs.flags |= AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN;
+	if (amdgpu_in_reset(adev))
+		args->out_qs.flags |= AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGRESS;
+	mutex_unlock(&uq_mgr->userq_mutex);
+	/* The final put may destroy the queue and take userq_mutex. */
+	amdgpu_userq_put(queue);
+
+	return 0;
+}
+
 static int amdgpu_userq_input_args_validate(struct drm_device *dev,
 					union drm_amdgpu_userq *args,
 					struct drm_file *filp)
@@ -898,6 +930,7 @@ static int amdgpu_userq_input_args_validate(struct drm_device *dev,
 		}
 		break;
 	case AMDGPU_USERQ_OP_FREE:
+	case AMDGPU_USERQ_OP_QUERY_STATUS:
 		if (args->in.ip_type ||
 		    args->in.doorbell_handle ||
 		    args->in.doorbell_offset ||
@@ -962,6 +995,12 @@ int amdgpu_userq_ioctl(struct drm_device *dev, void *data,
 		break;
 	}
 
+	case AMDGPU_USERQ_OP_QUERY_STATUS:
+		r = amdgpu_userq_query_status(filp, args);
+		if (r)
+			drm_dbg_driver(dev, "Failed to query usermode queue status\n");
+		break;
+
 	default:
 		drm_dbg_driver(dev, "Invalid user queue op specified: %d\n", args->in.op);
 		return -EINVAL;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 9878ee038500..bc763da006bd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -82,6 +82,7 @@ struct amdgpu_usermode_queue {
 	struct dma_fence	*last_fence;
 	u32			xcp_id;
 	int			priority;
+	uint64_t		generation;
 	struct dentry		*debugfs_queue;
 
 	/**
-- 
2.34.1

