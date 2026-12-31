Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3C0606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FhHBLZnQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 788EF10F2C5;
	Thu, 31 Dec 2026 07:15:21 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011029.outbound.protection.outlook.com [52.101.62.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EE9E10F2BD
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DA2PSJKpruzTN0mrR1cruk3zLJzN/Hwb24HCtG4M4aLur64ZOG6g1iIfmQPPsEaHaCsnbhSnDqGgfP/CGk+LDw8LG25VmcWKTZFpj2jrLIUU3jIZMHhTlE2yGjgRCIWNBi/uXlGwgWoGiN6u70zLQDnElM7Edw9fmxEwvbxBYcu6iDv5nihwf4HmIby6ckV1cl891cqnZMG2aurwsI09a0NKZrkD7ft5G3alUiS+a/gQ3bWHlTbQEgE09OOYeEL8RUrOlbYZ3OJhZtMNMt1GiowLJ0qcCSXAP6cAMd7EHFc2QNa9Y1g+JgyiFavkGL55qNwtaNdPbfSmQiJIt10g1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a9msXrzhjlnrkaOinO0LKTIt0IQL114sUjidY6kPEJg=;
 b=NVvqY3+BIskCzS/pe4YLalkXBT5twDXXoapDbDCJyLYCmgOBDtHEgAAlqeK7nxWzfuCch9VrP14cTXkuh2m0T/i4/n/5TWpnvniedkMKESf+b7c/YnwJQK/d7ueFw6ELqW7F7tMnOjf1vtNhVvaoM/FsE5jD1LpGBDno9XD7lLTdaxRC1/eke9xqrTAqJuI2r70MUyEW2kdeaS4We9CZ6iqOxrJWZbTxnimOC9YAqAfxAXENnto7H++fjrZ0OtSdJMigF4MTmbrL7jlc+UcfZRHPCStTKk+jpDd7I6rnDJFPq6dyIeSzKy1yox+wBsnk2txaf9DLzIiocETPuI1umg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a9msXrzhjlnrkaOinO0LKTIt0IQL114sUjidY6kPEJg=;
 b=FhHBLZnQbw7w8GnXM+aSOWqdJu83If/nqph3EJJvy5PnH41F9BLrRiQS5mAJiEBBAmu4OQpED6midBCVnoJ347XZa1mVY9MJeGgcP1KTlsnwPZ2HLs8z+gTNE1SnMsVZv4020t23lDYogGJmJGHimS21x6rsvqSEYRbLVG5JHf8=
Received: from PH8P220CA0020.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::12)
 by IA1PR12MB7541.namprd12.prod.outlook.com (2603:10b6:208:42f::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:57 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::a4) by PH8P220CA0020.outlook.office365.com
 (2603:10b6:510:345::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:57 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:54 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 41/46] drm/amd/ras: reject the driver load on an RMA device
Date: Thu, 31 Dec 2026 15:11:17 +0800
Message-ID: <20261231071122.3105806-41-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|IA1PR12MB7541:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fc13ffc-de5e-4cad-0d4e-08df670dc6a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: EVlFcb//qka2cYCoRGx+BQ7Qx8Ks1dVXhPYsyqvPZtBMVt917H9m+U/AJJeponHAC3PHewl4dH6FU1p+HDEsuSB3w0XSm+pYNKEURPx4om765MHqIqemuFgrsn2dLOQX3pmqTi1x+SZO5VLXHx/DeMx5SLCkXipkoEp96uSrGIYT0Tv5QvT6ZcFXBRLXzerNjR3J/wYtkDbJHb0nMQFXKsxrZdHqk7PU3UNImhg2+uGpcnxg92o/Zq898aykPm4ZL4hfThsRNidbS6zW9AjxkTpLT8/n770JeGqEnU+1yHYoNfGzpQ+rRotjN5m/SThDkHPt3WE8RUN3UKJEVk76EEmSMr2HncFx5sRpaiMchMYtJIRMl9myZUGOui5WKOLCXanbJOaoZIXKlPLu9OpGYz7Ss/jnKl15zCPwuNw37pnlU1ucrKfEmXjuzo/v9eVOb+UCGH8qmQmqLJ9LUixdh3lm0t4HaV16jqSuSwBkjpRswqheFEhzTSBe69NwaH/0g9mvcy8IvxC/8ZKivsG4/U2aBvEZCz5FqBxiYFG1D8ydAg/fAPuGAvo1oxAH7g6m2z3RZC2aZnlrTtAkmMZEKPLuS8UA/w+1HHOeObPi+1INZGTmHcvjivUn2KG/HLviOPUcIxTCuvVTrPEDJuVqc9UTMx6p0dvfWo9jU030cF8NjbKwl3iwDwvTG6PL+m/P/Q4MN6VHTZuUFkcqKHL+cA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ecn19mpcwYpWnp9OBAxD171nUWzH7wJfThjD0jAfSVqD8cKLzK1AqMJ+PpV1oE52PJbau3mkfW+MmHw8fbP762FZR8/+Q1F3CmHbf/TBTWtQrgHs0O0lyFaO9PLE5zzfWnWNWS/0PMfcvrUuQCxM4xDL3hlr/Pdkzh6MDltnxx3tdq1B4SIlpMiJD25jZDp2Z1vXqGKanivW1llw01Ip16kThJNNSptc/B9T5He0y6BklVwMHIAHP9yXASVZqWyGYvZCyzIqBGnEHIxJxqadL2jV1H44eVqKHh0R/ETJIayvS7FJxlfk7FiCFg5xGo6ThqiLWnMpLJXbGVpPk2uQPI92utp5ElfRqpIEG+cE6JUnM9EGglWJ0BILJZNhrNkgcEZGT1cgUNh1RaDC7opK2IoGsrx5qnFNsVheBRj49Y+gh6223nrPGMu0JpafDVIh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:57.3304 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fc13ffc-de5e-4cad-0d4e-08df670dc6a1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7541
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

The EEPROM RMA status read by the early init service was ignored, so
an RMA device finished probing and stayed accessible from the driver
side until the RAS process thread stopped the gpu work.

Reject the driver load instead once the early init service flags the
device as RMA, and free the bad page BOs reserved during the service
since the failing block never reaches its fini path.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c          | 8 ++++++--
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 8 ++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index b90cc4523a97..dc9ee12350fa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2187,8 +2187,12 @@ int amdgpu_ttm_init(struct amdgpu_device *adev)
 	if (r)
 		goto err_fini;
 
-	/* RAS loads and reserves bad pages */
-	amdgpu_ras_mgr_early_init_service(adev);
+	/* RAS loads and reserves bad pages, an RMA device must not finish probe */
+	r = amdgpu_ras_mgr_early_init_service(adev);
+	if (r == -EHWPOISON) {
+		amdgpu_ras_mgr_free_early_rsv_bos(adev);
+		return r;
+	}
 
 	if (adev->mman.resv_region[AMDGPU_RESV_MEM_TRAIN].size) {
 		struct psp_memory_training_context *ctx =
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index cd5af86a5d84..d8a3d36b80e7 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -949,6 +949,14 @@ int amdgpu_ras_mgr_early_init_service(struct amdgpu_device *adev)
 	if (ret && (ret != -EOPNOTSUPP))
 		RAS_DEV_DBG(adev, "RAS early init service failure! ret:%d\n", ret);
 
+	/* The device is flagged as RMA, reject the driver load. */
+	if (ras_core_gpu_is_rma(ras_mgr->ras_core)) {
+		RAS_DEV_ERR(adev, "Device is RMA, reject driver load!\n");
+		RAS_DEV_WARN(adev,
+			"Please consult AMD Service Action Guide (SAG) for appropriate service procedures\n");
+		return -EHWPOISON;
+	}
+
 	return ret;
 }
 
-- 
2.43.0

