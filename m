Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777C5606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wF13/pUr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A43C112375;
	Wed,  2 Dec 2026 15:52:22 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC22B112375
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cALSxK2ERr2pdnjXj6lIFaOR8rB9nx4SNzl5nnlnIJxS46rZSJdVgSoEku4X6VJLeOMubpAf1D75Ms+yAXPhY8jJ9jIxP6CtUnXP2Hk9g6GC+JUqfgg7zL4JiXTI/VPfnkSPn+0yhak0ZbMBCYemSea4QZoEAnWL0rlbGpNSkynVMwbQawaT50JDzOqbsSt/J+70jhG3wcLrnwQiOniAUh2QPJ3uIfD0Xaokefbl1p1EebljmAaicr6w1PB17wKQN6xss8KC5my/DMoXKfBfU1NJjvarR9cAKLe/uqt/U214tlWWeSYzvi5XmWBCyxI7FkogPq115eRlZ26ld4zAZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oS5yIpytIi71CAoNiJx1Ri2gLB6z3dtIdMELvs1Bcys=;
 b=dM4wNbP2ZfTPiKPs3D3eTDrQSAUC8q3cGxlL+DdHJmpcZcQEjQ8SFCQtpzYc90mDdBvGgnEegRNmEjN0zcGfxX92V/m0dQEZ51H2WhzcwoUGNIOQlbbcRY1PEg/STwS74Zzd3iHRKyQd7TPVujaB5wuLDuCDh17qeAt4N7Jxqq5CI85EKTWJvnqR2siZGsh4JEzM+B2exYh03NvaGcVchEIwkiu5YDYOIuED/ENW4mdvOo82lKcHwkSRuNEmp8CoAXl6ohNd2kBon//8wMN0iEVybxVXdzozmb2I/ndSaaSQUemmkfm+HQV35w724on0gqybxFj/nap38qpA6+addQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oS5yIpytIi71CAoNiJx1Ri2gLB6z3dtIdMELvs1Bcys=;
 b=wF13/pUrfrqyO/Dt/YeXiNY5JU23udNFIj+gX7c1NlheYPfWsLx2W/jYtuVhz+w/hXiAqgU9O4sAWefYEswMBOzSWTc2w+7bie+wpAC4w8PVxCClnDyFgKHYboL8X/hOI+WLtuAf5c81qeGmz3T77kjDZM7d+VF2llvS3HPzBIA=
Received: from BY5PR03CA0020.namprd03.prod.outlook.com (2603:10b6:a03:1e0::30)
 by PH7PR12MB7377.namprd12.prod.outlook.com (2603:10b6:510:20c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:52:12 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::7f) by BY5PR03CA0020.outlook.office365.com
 (2603:10b6:a03:1e0::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF00002310.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:04 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:04 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:04 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 07/11] drm/amdgpu/userq/mes: implement set gang submit
Date: Wed, 2 Dec 2026 10:51:33 -0500
Message-ID: <20261202155137.1102730-7-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|PH7PR12MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: 4add5666-ea51-46f6-99eb-08df508c3ad7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Rgi2tpVIyQyvosLCsPgXlR/0UVuf2dGwSEM/m4dnTvIttJrxnFI8AXr1aem6LTV/RaM4Qp561xAeSsDMGSiYxDs9s05neDvsZpw1/rAnMVQyq8boZcT672pyZHZaPNK3M2Cav66MIxmCZs+mXDB+gvaU7wVRRXKfCMKx06vX9sAIqUOgD1z5cXxzP6VWxVEPjQSl+NnkkJTd10DLIP0XR9ItEIqrHIyrEuPHPaokSJrCIlxMPAmZ3DNBNwkgHJxH1BrUt1DmPiEBaVmVNnkV7/crHY4mm3vGgSF6PSyKgGdTuv9RTy/zkdMd+yR7ZlXA1YzkIR/BG3+l+R0Y49gsrsiC8npYQu0Kt/L7h+deOUtU99WedeU9fM51tQR4ZZyKIdFqjuhRWGbYnkWBRaXHMUutlHtPzmCGXwvMnjp0lrCJr4fxJgdv5fhEGUHbTAut+HeAjy/YGBniWZdu3zcBGWTVtFyfyYxQKQdfWufhLH9kH95E664eT3syTfr8iMy7twIMiyTU0eNaUa+DVQDzDYpt2AajHDfZNXxkE83ABpxAGsxAnmiwt2ASZZZtnh+8qP8IOqhnJdhlpY7/j8H/vn/fWcg5IOnCyik0dC2AQax3nm/R4KUys1CPi95ZKHBs6IQQRqKOLzNHR0/CGaeTGXwPkZ2XGXJtX7f8VamdSFU3YENElqAnij3cHE1SvvwjPzgxmUb74qxYqz0tRd9ERQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yGpxucn7EfyNQZycV6aIPnVIapB/qpm/XpSc96zPEsLJ1rj4s0ya/ccToIMEoQZ9fHYb5PXaFBF4HfpGYsShIKibiBVF0dysGm26o2eUKEpAXIw5gj960khBboF4l2/oU4XI5SBb4X0QEgcGqPTeo+LoOaNjDZPBr+cH9Gkr9eYlv+OwumQA+5rqWodYEVNCnAoRIeKWwngxD2F6DuxOj5erCdve56QRm4ByRh1UWyfTEMlP2VpfOF6pH4060gY0GW0dUtPsFIwuymK40OxGvIN8YSSTXMCZ3NE/0zylAQF9JQqFbd5naZMAjEAxkiVtpvghHix71/59l+6jBVjAV9GMVuLCD76YtSTvSjcziyVZ3uV2hZUZYCoKO0D0mQwnx4jGTtYd8LiAKA+SEc0FelF53EqIDKzC0ip6lkupQaz0Sizm6nQcAEQAfctY7BwV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:12.2097 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4add5666-ea51-46f6-99eb-08df508c3ad7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7377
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the userq callback for setting up gang submission.

v2: fix context addr after rebase, array indices
v3: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 7abb9d95ef59a..b112b39d512b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -649,6 +649,36 @@ static int mes_userq_restore(struct amdgpu_usermode_queue *queue)
 	return r;
 }
 
+static int mes_set_gang(struct amdgpu_usermode_queue *leader_queue,
+			struct amdgpu_usermode_queue *follower_queue)
+{
+	struct amdgpu_userq_obj *leader_ctx = &leader_queue->fw_obj;
+	struct amdgpu_userq_obj *follower_ctx = &follower_queue->fw_obj;
+	struct amdgpu_userq_mgr *uq_mgr = leader_queue->userq_mgr;
+	struct amdgpu_device *adev = uq_mgr->adev;
+	struct mes_set_gang_submit_input input;
+	struct amdgpu_mes *mes = &adev->mes;
+	int r;
+
+	memset(&input, 0x0, sizeof(struct mes_set_gang_submit_input));
+
+	input.leader_gang_context_addr = leader_ctx->gpu_addr;
+	input.follower_gang_context_addr = follower_ctx->gpu_addr;
+	if (mes->use_rs64mem) {
+		input.leader_gang_context_array_idx =
+			leader_queue->gang_ctx_array_index;
+		input.follower_gang_context_array_idx =
+			follower_queue->gang_ctx_array_index;
+	}
+
+	amdgpu_mes_lock(&adev->mes);
+	r = adev->mes.funcs->set_gang_submit(&adev->mes, &input);
+	amdgpu_mes_unlock(&adev->mes);
+	if (r)
+		dev_err(adev->dev, "Failed to set gang submit, err (%d)\n", r);
+	return r;
+}
+
 const struct amdgpu_userq_funcs userq_mes_funcs = {
 	.mqd_create = mes_userq_mqd_create,
 	.mqd_destroy = mes_userq_mqd_destroy,
@@ -657,4 +687,5 @@ const struct amdgpu_userq_funcs userq_mes_funcs = {
 	.preempt = mes_userq_preempt,
 	.restore = mes_userq_restore,
 	.reset = mes_userq_reset,
+	.set_gang = mes_set_gang,
 };
-- 
2.56.1

