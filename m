Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA3B606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4tEx6hu4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 467AA10F2A8;
	Thu, 31 Dec 2026 07:14:39 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011044.outbound.protection.outlook.com [52.101.57.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 337BF10F2A8
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z6pnLl09diEBXcJmZfry7S5NMwvaBP9VE7X6HmUKECrnfTWLes7XUotrYxCQ0Bmf7SR5Asb16F8qiEl7b99lB16osI2dC5suBgo9+dpUL3OFI7csucUrnQiCk8UR6gjVQpEijkpY0RZOmpn5Z1yYpOHCthGkkmmMZg/v4M3wVNyiQ0VXn+lcnlSkvWsyxk2qG5CGZTgR/0PcbDjJp1O752wQVvPGVpptpqhzvyKvg1CABzpdapDCUk5yW0FkigwwpuRYJTeYV+hZxUGBhRaRuV632xxBBdm9rR9cChfeiw7/8RpxgXETNMDSYYiyTvR8Ls0CzImRGOWGq5e8w/cu9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cPHsdqloyMno8IXhpKF0NkqDP9+CP63jdyTDghtAOK8=;
 b=wInopIucwYCUQbhdMo6BXbtaTot2h4Q9im/LD82G8E1DPCiwOGQ8mbReFrm+vwOUni82erLYj/cGrM9NzWlgxFRLCIvNb8vdhBGiOxbr6kWQD3L0sKdAv1SiO7uhLvtdJW71uy1UIfraJsrK/vGa03uDptV89JgBbtUJRgLycfMzpd2HE856kJadTIwzjemQFfO0b2aN+OrH/yEq3xWCOrnpu8yfDUmIjH2///vnc+mM+abJwOKipxeOyyTzSlwtzf8DKazUY9tEnijfUcDSiKoPmBErLf0Wm8UNEYCPf38Q+v9PfEx4Ygyxy3a/9+vV8RFnrh0rWjp70zJFWscpAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cPHsdqloyMno8IXhpKF0NkqDP9+CP63jdyTDghtAOK8=;
 b=4tEx6hu4urCwSrjl+UF3oH7RdD7n0z9i8dY01iZc/Ztuxbrve/t8+XS7w0t8TdiOH41ucS8fjWca5GudIpdQTy+WjFeFY9N75xq/fI4fcJHrwu23S6QRPJxyXiVTzVRRr4M0E57ZNLBtBmzvm9+rUumSzyNRdxFMZPsvrko5Ex8=
Received: from PH8P221CA0040.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::17)
 by LY0PR12MB120611.namprd12.prod.outlook.com (2603:10b6:408:3b9::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:24 +0000
Received: from SJ1PEPF000037B8.namprd05.prod.outlook.com
 (2603:10b6:510:346:cafe::c) by PH8P221CA0040.outlook.office365.com
 (2603:10b6:510:346::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B8.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:23 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:21 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 25/46] drm/amdgpu: only drop the GMC v12 irq references taken
 in late init
Date: Thu, 31 Dec 2026 15:11:01 +0800
Message-ID: <20261231071122.3105806-25-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B8:EE_|LY0PR12MB120611:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dd0c010-31eb-4dad-5b33-08df670db2a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|261223233116899003|82310400026|36860700016|11063799006|56012099006|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: LOHhccVcSMzZ9vH1y62kU2CxkSXbRgfqeAo3j6AWO7KRFq6N8IZk4wO+lGzsC0D4bFDRS/0XWM5lUp41dCyfHUjxaNqd0mFaClIFSWOkn+MJY9aW6pOSIiCH2FYqws4MC4hcHrNkPt+KnaxQ6qHCEJUNZUblC/rG1SDjxxROXNkF1b+LP2Rg7njSDBNKoT6dROXfXpCVv8xZjLYWK7HFumASZK9BqY2g4j6W+mV46wy7fzXwmnbNGo9v6UvY35fsinCg/0vDNOob1vVTDkxqUTz24JzGqnmz8JptvzNuE3A4iZbgUSoWuCCJ7oWtMap/S2WLRuKfr8z8k8P8TUmwMUUb8+o1H3VJmYr7hV9WpkHp07Y9AmiBwaNF7iWdUdzjwjezyBq5T8i2sXU6qpuXmq3LbjUQvxJtKBQepTe/hBc6Y2M2o+Ayk/c4OacGFh6gBs7/0sL90gDrXNhxwxyDFKLRNykBduhrceFvLRBhBlzHlPbgZwDj5k8UqR8PCQX1N3GkMqvO0gJyCs3e1nGC1kXC2uC5+NiMVzaXZaJMdtEbDxY895O15stev4xpeO5BX/m5fwoBelI+PGSZwFhA/WQr3vd0t6rJQh59MWIVOd8+jYbn4gLKe5toGGOF4aaOgaz5Xux3hMCb7y1uhby02hbVUbnwukAsuErd73WKTLMqFy3rPn0r/QTIU+MvKOSt+WNRtLEt+O+D1/U3OLuWRg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(261223233116899003)(82310400026)(36860700016)(11063799006)(56012099006)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DY55mOUC0MXpgiKrf00OD4zcTISsN6dt9Y9sc9g65ytP5fSmk61PFys1+a+/LzYKusz3HY09K99BMlKF7dvSMqdWzyTUJQK7Q7Kker/LvOGoC++JOhmG1PmBCw+tdMg5I0N6tfKFmcrK8EY94uuQsiE6Ryp8eQ8jigYgNOjILPBBJ27/AIYpxddjYqFkDRthvuDYjTSWXbQ53JKJh5wjyN/xS8zOa3tLqag+Gd5Wc9wQApSekpLzvrJcCv7aKI1EqhvFuY5Bw+6QBkVREII15OylucqC2eTHvJONYP8vuyreOhLMThasN3l9XFHcW5Xq5RvInZsRNX7QsmECotBOGgsENqMsARChajITXHWxc4FIfpK7gfnG1Oj9f0Sl7WbJOFiAPHkIUWnyxpyaBfigl0TDQuo3dSlWZL5oJIPZhGjnv9EWNrMT89YffrgDu8hI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:23.7922 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dd0c010-31eb-4dad-5b33-08df670db2a3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB120611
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

From: Xiang Liu <xiang.liu@amd.com>

The VM fault irq is enabled in GMC late init and the ECC irq in RAS
late init. When device init fails before late init, hw_fini still
drops both references and trips the refcount warning in
amdgpu_irq_put().

Only put them back once the GMC IP block has been late initialized.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
index 61da7369cad1..fda084656bd4 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
@@ -1115,11 +1115,13 @@ static int gmc_v12_0_hw_fini(struct amdgpu_ip_block *ip_block)
 		return 0;
 	}
 
-	amdgpu_irq_put(adev, &adev->gmc.vm_fault, 0);
+	if (ip_block->status.late_initialized) {
+		amdgpu_irq_put(adev, &adev->gmc.vm_fault, 0);
 
-	if (adev->gmc.ecc_irq.funcs &&
-		amdgpu_ras_is_supported(adev, AMDGPU_RAS_BLOCK__UMC))
-		amdgpu_irq_put(adev, &adev->gmc.ecc_irq, 0);
+		if (adev->gmc.ecc_irq.funcs &&
+		    amdgpu_ras_is_supported(adev, AMDGPU_RAS_BLOCK__UMC))
+			amdgpu_irq_put(adev, &adev->gmc.ecc_irq, 0);
+	}
 
 	gmc_v12_0_gart_disable(adev);
 
-- 
2.43.0

