Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DBC606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Q2NRi7pl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C943011233E;
	Wed,  2 Dec 2026 16:02:29 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010011.outbound.protection.outlook.com [52.101.56.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E734E10E196
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:02:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lgrehVQJJ88wz/62/BujkSerD26g8EGR6E6UVn7SznSN7NICGJ6UQEReIxLFDHYDde5uFS87M90V7ZNlvDqYQuAg8VbOlz8TMrj9uJ73a1EZ8N6CBdEfFdyxOoG+JOUJ8g814MSjlEhw7cMsevmU/J5WflKwXimU4OVR8s44VH0semqoO8x6HbT2mkQAtaoOjLuwMM/RSesxBEKd5AZH5jxmX14/8Aalyz75016WevydW2ETujeHDkr4OAcdHMgq+dLiQHuAznXtJMQ17GMDj3LfymKC6JDv23U+M638fdKWC9C7EVQAq2XV6jzkEe2fde5ZGTY2cQMN39Z1NkCTNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UmUL6OMKogg747LmecMQgY8sMZXp7WuIz7XfFW6Dqf8=;
 b=RGWgoaBGEyZjUu38sudrcM2cwhpOUBr4qxWtA+kHwFAoDSN7XWkDvS939Ha0XWuD5mW50Kr9sgtBcgaCI1hkJmHIJvrZNroktyELY/6lagrrmqO4hdrCEaaglWGVwwECV7I43Rt2Db6cUpnJAexPBYRJI4mbU2R4S9x4jYAhLGeXH3QSibHZ0Xns7omtqNnmvXSU7ARsiUaIsRSLbFRfhM5OHQ1LyKfRlUIa+anCqHgwFaH+NDh2eFJ9YER2niYaG6luZtQ2/WIZGnehkwGaLEnb8OReskFuPgNYoBoj/XsFLKdGmkGhPxyn7r7LwnAKFKzb5I33IMg+xhKKl76XeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UmUL6OMKogg747LmecMQgY8sMZXp7WuIz7XfFW6Dqf8=;
 b=Q2NRi7plmovTfME2Ln76snaiFDJsfy0Gt2h2W86MG+mvzX9oNPgU/BJE/jhAVDeoElDG8chnICusgo08ryUkxj7IgO8H71mPywzrvxaZ6ibLgmEZ87cSglpxDmcf4f+Vwu+swkcUVkKIcycE8gVzy0kba2a5xcWS9btkJNbWVw8=
Received: from PH5P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::17)
 by MN0PR12MB6004.namprd12.prod.outlook.com (2603:10b6:208:380::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:02:20 +0000
Received: from PH1PEPF00062F27.namprd02.prod.outlook.com
 (2603:10b6:510:34a:cafe::8d) by PH5P220CA0002.outlook.office365.com
 (2603:10b6:510:34a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 16:02:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F27.mail.protection.outlook.com (10.167.243.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 16:02:20 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 10:02:20 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 10:02:19 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 10:02:19 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/3] drm/amdgpu/gfx12: drop secure_submission_supported
Date: Wed, 2 Dec 2026 11:01:57 -0500
Message-ID: <20261202160158.1103416-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202160158.1103416-1-alexander.deucher@amd.com>
References: <20261202160158.1103416-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F27:EE_|MN0PR12MB6004:EE_
X-MS-Office365-Filtering-Correlation-Id: 557f1e93-338f-4746-1c27-08df508da545
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: a44FaevDxjgLefwkl9RjmKHI1DBdMxUZBScWqgSk4jDSiKEmNUfBPAFJUBblI57mxam+HvaWk9s2OUfXjKOK6XtFdKWQiLo4/0GlEkv/gsi6TdUSi8GBE6yQIMcFap+ZHQ4yJzQhg3sUoY6Rmqo557mCOToDGEHTyMnavzrinoojGpReWaxreGalrocnb4H5NphGy/ibEXb16MLdvaQ+xfj2wX73xY/czSZGAbJLVBUqwyBmrLXMSIOiI+VmEc91DdCjj2/ORzPHht2hG7gwm+Z41B9hhutzeQuUA8Ziv/DGJf9yaxeM5tiJjaJ1dNHZNagPWi45XyMEJ1SNUzg7dYMEbvxfZV5gH2e/z85BmCsw8B8vFtRUI1cg9o7BR6YrYGkZseE3cvs7FIphvHikw7O2UF4HCyiIBO78f1CGCOlte7ctKIgWbKttA9GOBON3zGXnE7fEEeSzQmaW3rr2hjDRn3EzqkSIQCvwWRzlbGG6K1UzexZW86djOsZnroGGrIs1h2zC+NOYMeoYQh9QZEt3zJkVMi0o3km2h5kuSJs1UGeOjMwB8wx3FDSfFkhPgnHNVbBvJiBF5RCRrt868KK4VPsHQQHr7nVKojyq7+kjs2qM/DKL8gqS7gLbYSXb7O8/6XfNNSUml6qLoT5f4p6LAqFsiekIdICxwwlpLoMw/vXDdT8FFE5dOk2YfoNY/iydw9ILDnF4M3CUSHxaKA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pNJWRyFCPT//vHJhDi4MHmcc6D54kt92xgjdHWpzW733OcU/pXoxAp2/v70xSvdmyD/loAp8TCexYNvgEcO61xHvxIr9WeZK7ush+wV0Jd/E//kjegpPxlOS6EXX83okxgwaqcOkqGLiH84Y5Ib99P2Xxzt4CD4nitoKpHGQ9tGc50Ysd8vBMOPkuqdC93uGfTmwuz6YOjcxKRUS8FgrghmZ5CD02QoKVf1DmuqP0d8wD5/xf9jbA0Mc0s3LGdUFTn0QHFF78vQKUbQv6MSCtriiie1C32NTCW8AvT/BanQUZPWoI+rL8uOK1gZSJv8+zo3cCTzFaOiwTt1wK6gW/gvhP2D7nre+QEFMw74/Wj2WE0ryWR6msheqVsePoTeRBNPMUVpC6AwYhD1ueKw5XgqMNAZ7545JWwCuVyIycOvzh53/fZW0db6uzc7Gl/AI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:02:20.2408 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 557f1e93-338f-4746-1c27-08df508da545
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F27.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6004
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

gfx12 doesn't support TMZ on a per frame basis, only
on dedicated secure queues.  Drop the flag.  TMZ is
not enabled on gfx12 anyway.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index c2e9324f0b756..ad50eb5204e84 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -5363,7 +5363,6 @@ static const struct amdgpu_ring_funcs gfx_v12_0_ring_funcs_gfx = {
 	.align_mask = 0xff,
 	.nop = PACKET3(PACKET3_NOP, 0x3FFF),
 	.support_64bit_ptrs = true,
-	.secure_submission_supported = true,
 	.get_rptr = gfx_v12_0_ring_get_rptr_gfx,
 	.get_wptr = gfx_v12_0_ring_get_wptr_gfx,
 	.set_wptr = gfx_v12_0_ring_set_wptr_gfx,
-- 
2.56.1

