Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E05D606A332
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PqXCP+Z9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B829010F18D;
	Mon,  7 Dec 2026 10:22:56 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010021.outbound.protection.outlook.com [52.101.61.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4714010F18E
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=loXHtz4cWKuWaLD0wHgbSGtuTGrm3KX/x4Q4zriXSYfw+CZbcWGK5tFZ216GFXHX2BMQM4/OmrWQ4SpWyNfOD5VBNesrNnA8hdjoBjVwVw0dfrN/kE/4zb6dNNBYwzMVpO7kBpeT+0NUQEu3t84L2FIGG9umjsSShPmaJsr7aCLkXnkSGKDjCcBzp5gKRgTITarjIdVZyEyjZP2XpZ+XQ0CwM9dSf1z0NKuVEx6ywP9tkYAq3TMH01PQx2L5Y4dvqaivP/uHL31SghQjMpEoKg4r/pc2E/oDpCAeww2gC6pbGk1scAugLFw/FxPH7cdsoMDA/XlsI9TO9rmamd5XaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pPlwOiUN5hYL5ideTzGSPWehBTVEIZRpFBzYtMw7aa4=;
 b=vaJJH5B1JRq6X0x4d8o6Tc3msCCnt61UvGu1GGglj4fbXV0zGga1PYlyPyh9JGockMbKJ+YeQXW4S6xql8fTs4EImyt2BP4pxVuexB99aeNhGGZMilk8E7JZxoC24qV3TnlcEYGSvR4wcHjhi2lh8gtXdiZz7CXyEy/zYXggtEt95f8bXpx946A4g38Hc9eY33Z3H7c2UthWjORqSF2uN3bHnwWNZfHjcj1vrOGtezNBc8Fa9ol8B9BQW52VdpHwvagCnLkM11qk5096XxodEyc+gkDGU23oVI67SdYsMH0qFoXw0Yn3tRcdJAJxZrBClfSi+Nt+skowN0SwaXuVcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pPlwOiUN5hYL5ideTzGSPWehBTVEIZRpFBzYtMw7aa4=;
 b=PqXCP+Z9A6nX88x38R1Nvu+cFt6j5djeQ4yM2AKvbKL0t1Mb5QCfWS1iqa5Z0RhHdjVmr5T6MhYOPch+wkX8XKjwFStDycRBgkJhMA5D33jSUb/5i6J5WomakvZL/YiTi94rcZyY5kLlnMKAFJfIuBKWaq5g+7juRMQtsAsqeiw=
Received: from DM2PR03CA0011.namprd03.prod.outlook.com (2603:10b6:5:385::36)
 by DM4PR12MB7525.namprd12.prod.outlook.com (2603:10b6:8:113::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:47 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:5:385:cafe::13) by DM2PR03CA0011.outlook.office365.com
 (2603:10b6:5:385::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:22:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:22:47 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:46 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:46 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:22:45 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 42/69] drm/amd/sriov: cap CPU fallback for VF
 FB clear after LSDMA failure
Date: Mon, 7 Dec 2026 18:22:44 +0800
Message-ID: <f5a7955cbebe24bc1ac09a3e1b606fa29d590e81.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|DM4PR12MB7525:EE_
X-MS-Office365-Filtering-Correlation-Id: e8f87fbb-7750-452e-e7e9-08df544c0a43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|11063799006|10067099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 2KLhhggIZbH7hWgje4WyKC8byUjqKDge1KiFvS3ELyAWDGV3MPEjjk9SY9CXxFxw62STOIsivof4JaTqAa60ibZJbvHTGS3z8Qcb+Q+jm082zXjk3dwYu/5O+BhsuDOZrrxDLVV/xiL0nOJcHJ4EaLJAMpUIXKp0OH3VNVhSdh/DuD8kxpNGVazIPT9S1oxN4X+YqGUJ/sWBLHAs15fIFDLnPYflhSR69A1pQw1cwgPZYfiM5qmJlHrmmPpbrnvl9HPTmPfanYYRdq/F7+5eyoUsx4BzziRxFyMLLxMSjI0Hpu0rlQ2z9yQdutkd6w9HkexgHk2ACY4WBdfV6LhvYy13Tmw0WxWIdTHPlTYC74/b2svRD1r7BnWG8fOzh2QFk1fFUBhYVkJSnsgghbEmYEI2pq5g6J+JMSUUqYS5K9u2RBGPfmBe13KLh9jPKkXkZ5XOTxlyGydmEkvTW/776/mN0yTffcapWPjR/CudWhyec7OmY4uCdg472OT9eKz1VquFPKSPC0oIRWvxt7K7Mea6vgmS2puAYYXOSIw2DHruQmtkDRONZ1/F2zZFskAmz8orGzeq27Wp+WmbslMuHZujOZqBu7f8nkB/FnWFZ83EZAQoDLZQFFaGuRVDzIOhUPQSQL36XKMqTUd/4AGpgwKR48xWmZm2QQ2WeyLsY4p1NOjnyFOBT5tyUuNo8grovtwcv42A71iWr5CUfbR8KQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(11063799006)(10067099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OLcYwWG6SVa2ZucYyKnePcvcv7vpwh8QNV06DXW5sBBfQ417uRiAJRR26FizwI6t2BI3gKblH/oYI0wWtVl9xqg513P9Um/e9e3Jvu3CScZ1pu7mebH++Mr0WuEqR6FovrUIvq8RzVzXHjm7zwv2iPSuXuPu32gWzkBLQ0RN7d1wjqE/ya4ipqsek9TTy+1HZdau8UUtiN/W5YtgPRLkE5M79zja5/+AKz6yZUQQRxdpwY9WG5wU+baGeYQiMHudytMyqBR3koCXsi033dGcbljLgkr1EiaFm3pzLQ6qCTWJoX2VrGhrDCbYe1tgclt7nf0l3mpl66KI2MFAHKK1VHO8aaORR5uJJebgj34/oDdvcPrPfOXc1Wq6Cd6C8ijlxZIOfQrDVvicHR6OzzjHQjzRQ1HDa3O5b9wzhi3vcWncmg5L4bEPnYx5SrB8pK96
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:47.5827 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e8f87fbb-7750-452e-e7e9-08df544c0a43
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7525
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

When LSDMA cannot clear the VF framebuffer, sriov_vfmgr_clear_vf_fb()
falls back to a CPU memset over the whole range. For a VF with tens of
gigabytes of FB that runs for minutes inside modprobe and hangs the
host.

Refuse the CPU fallback when the range is larger than 4GB and return
the LSDMA error. Smaller ranges keep the existing CPU fallback.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h       | 1 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 68493be7bd8f..78250b580d68 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -122,6 +122,7 @@ struct sriov_psp_funcs {
 
 #define SRIOV_VF_FB_ALIGNMENT		SZ_256M
 #define SRIOV_PF_FB_SIZE_DEFAULT	SZ_512M
+#define SRIOV_CLEAR_FB_MEMSET_LIMIT	SZ_4G
 #define SRIOV_FULL_ACCESS_TIMEOUT_MS_MAX	500000
 
 #define SRIOV_BP_MODE_OFF	0
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 9056434afd45..ec04ea8d064f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -943,6 +943,13 @@ static int sriov_vfmgr_clear_vf_fb(struct amdgpu_device *adev,
 	if (!r)
 		return 0;
 
+	if (clear_size > SRIOV_CLEAR_FB_MEMSET_LIMIT) {
+		dev_warn(adev->dev,
+			 "SR-IOV vfmgr: VF%u LSDMA clear failed r=%d, size=0x%llx over CPU fallback limit\n",
+			 vf_idx, r, clear_size);
+		return r;
+	}
+
 	if (r != -EOPNOTSUPP)
 		dev_warn(adev->dev,
 			 "SR-IOV vfmgr: VF%u LSDMA clear failed r=%d, falling back to CPU size=0x%llx\n",
-- 
2.34.1

