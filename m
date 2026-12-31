Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2D9606A685
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WqiaM0c/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5F1C10F2B8;
	Thu, 31 Dec 2026 07:14:59 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012012.outbound.protection.outlook.com
 [40.107.200.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81FF310F2BD
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wWYspJ/QMUprmwr72F4LZTFTSo5UkFfJilaDSO1o1DNVaY3Ap6Qz9XTlFycDghPb6G2fJ5ODx+YtC3f+0dFS8CnE2xAG3HxECanitH93z3tbyFTmFMmtBbTM3qWfvChMq+LDjdwnr/q2NeyCZ+g8OzC12WC3JExTXuvl8f48CTGZTcoMDl4n0tOx6QShuYdffuzL/xWf+JeiJbIaQ3W2hlJiI0+bBCWvWSyvuaKgDQbQVZtm7PUhRfKK16DNPVLNp0T6CXTNq9zLnSoD+cXqCtOzWkJsoP7ulD6k4GZ6ShWa5ZSF2xnTOvcRIV8e7CwGKO8wx2lk0h9GrbjU1qLcNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UOXIKbtnRfQ3h0S70Fbv6bFJFzSyp+T6Ri2mI37aq7w=;
 b=SnonqCoTtWH18rOd6KAM+8T1bjSxXDsjdmr9VLtwkglVwLJhF/TJKWlE7OyShVRMtniaaAb5vKqqtIpcPowXKRHkTE1IKLL4tgGxrqb8jL1rOvtVJwLnBxR1RQQa0XGNC1GtD4Iku1R1fP/W+r3ZbUThtkWvvyxbzJUMaBC+wovaTgfYj0oqe+uJMte2bfAtvbUmPunB3hYBYNrxU/KxQVNybHjoMMLZG1aSXBGmFK9m6LtssJweOW3geWqqSbB4Nlf9ANMVD9eY/Xx8ZJbiLJjxSiu2jDs1z3xEmzjAVo8xvVg18eNr6k2wvjba6A53+nOsrjB/uIeVzISbxcu+6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UOXIKbtnRfQ3h0S70Fbv6bFJFzSyp+T6Ri2mI37aq7w=;
 b=WqiaM0c/7UV0dn3hywt1ahuG6ZAp2BQHyEFF7ZR3xNRDYtIFeLGPultJq3rwCnMF5wLYiLUBHqErOKzRhnltdvKNyb80C92c876rqyqEHybw+y9aJN6V54kpoji7nr9Kilj39aZLQAzCZ7W3h3t/9HMDCeAz84rAtz4Z+hotjy0=
Received: from MW4PR04CA0257.namprd04.prod.outlook.com (2603:10b6:303:88::22)
 by SA3PR12MB9105.namprd12.prod.outlook.com (2603:10b6:806:382::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:45 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::26) by MW4PR04CA0257.outlook.office365.com
 (2603:10b6:303:88::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:44 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:42 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 35/46] drm/amdgpu: add rma error type to ras_ctrl
Date: Thu, 31 Dec 2026 15:11:11 +0800
Message-ID: <20261231071122.3105806-35-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|SA3PR12MB9105:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b2d9a3a-c056-4b6c-9250-08df670dbf12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: X4xDLGInTQWuHzQimfwYwR0hWDGIaN9m/i1Ge139LEITT/FAQNy9qF4BIjl2xQORjtgs/siTxNtxmVBMQqujXXYI18OEmcoQxIGoPK2FOcdsWrkMK63OItDLGdTL2IsEMSQ82jYpSWr61CpmfPr7QhHqmbTGD5vCNf1KLyELH5AFgQoxUIjOsY9opthTrJXh8Unm2Wz1oFQ5VDo0bkoL3xDuNoogbAbPIAXvbGz7BYW3zl7nACWrR6XrdwSFxtDw/0iH5mAJffjHAHu4E+CI82roP00tnc0eGJe4jFa0ot5cvvCLVQ9IcbwB2VhUr1rA/gELmN3FtNjvkM5S142keTIoCplPHUTMcX/tBoZor2YXwF+CZ4kTtNB0JOx8z8bq/ZVucf9hBVFTyKpxt2Sed0f07Hh6BIxGfkS7iTrpTUgZcuKvgtxI1CZyGZJkdaysZ2BD9HZtBwDHFXoMzysc4rQw03UJg6rzfSN/KzO+c8d+4KMaNP5Mobgp9iTqJLCiso0b8IC6B69lYjmY7lwrHvXjfPqOXhp8VCXOs7PqxklgewKFPO5kqzcFYZHpR4xuzGu3qUNXXlmv3WnaJITrtbUAckGvuxGd6WYPvAeLrD0d1Mf3XEP5AXTq/ZFxg/IVm9OlWQRZTwKzbTfqJhyUL2SSbQWI5z8w1MShqX8mY4X+uGZh/5EhldpBexF19esOTjVMrTZJuT0oBDJvxJL51g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6cckfaQYmCJtJeJYrVuQJEa8bzzC/b7tJCNNMZU7yXZqtI49SqCWBgQjlnwmq/YK/GQ3xhXQIYHWO/5R1+vuNbNkkj0xJZJvjAtYWyaZGJ+QphMsFMvQMDzkrB1bXpD1ntPIb0F3MwQkRNb0Rx/3QxRu6H8dzdFjwPMeRacjq4HH45J39tDe0JXK15oMYDntqquQ18EvUnUvhny9QhM9siQQJ8+f72IIb6RQ8LX4EPKhXsdz10PZZeQBc+kzbKL2WCvzbad3P4VaGhFjeuEKP4xff1ZBAUI9ThNZ5FI1zhtNqlB9+BQwiIxvKzXPZ/O5ycJA3QUEvXrGv9xDJ2YXbQJUZh138t6JueO6AZLBl5Ux4yqC1RKTJgc6uVAaIJIqzMZLxD2T2FPjQGbG4QP5WDxjUn/a2BjJscy8VSahxHEKMZn9KrjLL2mYmKlYjHei
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:44.6480 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b2d9a3a-c056-4b6c-9250-08df670dbf12
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9105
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Stanley.Yang" <Stanley.Yang@amd.com>

Accept rma in the ras_ctrl inject command to request a critical region
RMA injection.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c | 9 +++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h | 3 +++
 drivers/gpu/drm/amd/amdgpu/ta_ras_if.h  | 1 +
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index fead7b951db8..ba8af1ca33f8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -58,6 +58,7 @@ const char *ras_error_string[] = {
 	"single_correctable",
 	"multi_uncorrectable",
 	"poison",
+	"rma",
 };
 
 const char *ras_block_string[] = {
@@ -412,13 +413,15 @@ static int amdgpu_ras_debugfs_ctrl_parse_data(struct file *f,
 			return -EINVAL;
 
 		data->head.block = block_id;
-		/* only ue, ce and poison errors are supported */
+		/* only ue, ce, poison and rma errors are supported */
 		if (!memcmp("ue", err, 2))
 			data->head.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 		else if (!memcmp("ce", err, 2))
 			data->head.type = AMDGPU_RAS_ERROR__SINGLE_CORRECTABLE;
 		else if (!memcmp("poison", err, 6))
 			data->head.type = AMDGPU_RAS_ERROR__POISON;
+		else if (!memcmp("rma", err, 3))
+			data->head.type = AMDGPU_RAS_ERROR__RMA;
 		else
 			return -EINVAL;
 
@@ -540,10 +543,12 @@ static void amdgpu_ras_instance_mask_check(struct amdgpu_device *adev,
  * The block is one of: umc, sdma, gfx, etc.
  *	see ras_block_string[] for details
  *
- * The error type is one of: ue, ce and poison where,
+ * The error type is one of: ue, ce, poison and rma where,
  *	ue is multi-uncorrectable
  *	ce is single-correctable
  *	poison is poison
+ *	rma is multi-uncorrectable injected into the UMF critical region to make
+ *	the device RMA.
  *
  * The sub-block is a the sub-block index, pass 0 if there is no sub-block.
  * The address and value are hexadecimal numbers, leading 0x is optional.
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
index a803625874fe..4f9557b96e8a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
@@ -352,6 +352,7 @@ enum amdgpu_ras_error_type {
 	AMDGPU_RAS_ERROR__SINGLE_CORRECTABLE					= 2,
 	AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE					= 4,
 	AMDGPU_RAS_ERROR__POISON						= 8,
+	AMDGPU_RAS_ERROR__RMA							= 16,
 };
 
 enum amdgpu_ras_ret {
@@ -842,6 +843,8 @@ amdgpu_ras_error_to_ta(enum amdgpu_ras_error_type error) {
 		return TA_RAS_ERROR__MULTI_UNCORRECTABLE;
 	case AMDGPU_RAS_ERROR__POISON:
 		return TA_RAS_ERROR__POISON;
+	case AMDGPU_RAS_ERROR__RMA:
+		return TA_RAS_ERROR__RMA;
 	default:
 		WARN_ONCE(1, "RAS ERROR: unexpected error type %d\n", error);
 		return TA_RAS_ERROR__NONE;
diff --git a/drivers/gpu/drm/amd/amdgpu/ta_ras_if.h b/drivers/gpu/drm/amd/amdgpu/ta_ras_if.h
index 3110140f739a..763ec5fd5a48 100644
--- a/drivers/gpu/drm/amd/amdgpu/ta_ras_if.h
+++ b/drivers/gpu/drm/amd/amdgpu/ta_ras_if.h
@@ -112,6 +112,7 @@ enum ta_ras_error_type {
 	TA_RAS_ERROR__SINGLE_CORRECTABLE	= 2,
 	TA_RAS_ERROR__MULTI_UNCORRECTABLE	= 4,
 	TA_RAS_ERROR__POISON			= 8,
+	TA_RAS_ERROR__RMA			= 16,
 };
 
 enum ta_ras_address_type {
-- 
2.43.0

