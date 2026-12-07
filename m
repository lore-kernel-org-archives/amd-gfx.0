Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0740606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=esj0H0uF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 880F910F1B3;
	Mon,  7 Dec 2026 10:27:02 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011034.outbound.protection.outlook.com
 [40.93.194.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B504910F1B3
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YHFkDrui+rAtFvCG8bmFZTto5jIrpLAFzED3507i3qP9bq+oJ8gD7FGncDhVVSrqx12ioPz1Tu8WIHjwShSLqUASFCR+OUAElx11xRpTpzhYChEvENdoiP5rYCPw8V6LsilADk5TTlca4vlfqOiZg4s4X2oZgRDo7wvXyXp1KazfO/huMLPeVVIgF7+OJj07oDIMJaw54ZShBS5A75jDV7/pL1DfoeQ06Mr5DTUP3vU1fASvd+IIc9q4cYBddxGsSZZvAn5G5BqF5sQyqNCsCzOcmWIecJWruySTBrxSrErd2tJVupHe6L2sFOkt0+Vog1FgJzahbTULDGuUPFUrzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3a4HBb/lKlONYn/HsK/XewyODkRprzYM2gW7BF1Po10=;
 b=aS19tbyFi996X5fX7BzhMmbO79JmKWjfn/yE1j1OQXx9Hfk7CLmeV0rDGNlx+yTv+rWyMPRBAdNeh8kpALJr/UtGRbALgCh9Q81QtYnRrckZIgSGl77JX9OTML3TLKPpzZwy2KLVVLiRzgY+9owYw9G+tI/cwhA/I0ByyTkpUEHXVlUJVtHQWl9miYqUAyGddqx5bDn4EBe2D7EWE/q6F+VUIlRYqCsYMbUuGRR6EI8fyLX2gnUPvX4r4hvgNATSgM3kQXTt6lLlX6UoQ3U7LZ7/wT306sNg97wSERWeKfuI/poPOMmPoV5i/D8bmj4xt6vNQBetnJ49oYfJYmOBUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3a4HBb/lKlONYn/HsK/XewyODkRprzYM2gW7BF1Po10=;
 b=esj0H0uFz/KKvI87rL7xfUy6N2cSy7z9Y7s0XyaSPhrCilbodgI8UT5BuWYGwEODr4KzzCrHDrzzSrq6VacCK9Y0n+6clFhjpW9FRy1GEK/3V04QaWyCRPvKrYqXJMZp3qGP+D33z9Bcg8jD3GW9Pk/3tjjo7a3Onz1yXCDj9lo=
Received: from CYXPR03CA0023.namprd03.prod.outlook.com (2603:10b6:930:d0::18)
 by SA3PR12MB7830.namprd12.prod.outlook.com (2603:10b6:806:315::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:26:51 +0000
Received: from CY8PEPF0000005C.namprd21.prod.outlook.com
 (2603:10b6:930:d0:cafe::1e) by CYXPR03CA0023.outlook.office365.com
 (2603:10b6:930:d0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:26:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005C.mail.protection.outlook.com (10.167.247.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.0 via Frontend Transport; Mon, 7 Dec 2026 10:26:50 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:49 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:48 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 67/69] drm/amd/sriov: add a hang_debug debugfs
 file
Date: Mon, 7 Dec 2026 18:26:48 +0800
Message-ID: <bc2c4e2c7e6a69652841fe6fd23e9814d6ed014e.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005C:EE_|SA3PR12MB7830:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e9bb61b-0f16-406f-c194-08df544c9b28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 26GNh3qbJ8Y/M+OAKP9/pG+rUxKAm9Nu3wKrInPFGiLCBqm/MhOlcyRzM/qGSkEfD02yiYf1mLJ68WtosTzaR6oDZbX+61IFqi8//c8IRg6GvQf/JARsPSbpLDqy3rKk+kNCnZNFJIeJT/IwwZq8GDDXwcZnfbnc3LuK64GdwGv3du6tJj7F1dceZylNrbXXJIyAruFE+rONSHHaHWHRnQGXXb2VcaHU7mt58QdTp+ICvMWidgvLq1Sk/vUwHVUFqbGUD1bITuygODnxmiSb47qVW6w/MB/Bnbwi0q9ekbi3Zfr/AdWw4PTpK3vTLNoJ4I8/XL198UiyaRGEZXXPEeXVeQD+f+s7gEIsxgC5PPU2G/wDCALPcX0wLaDuLzX6XXoY5yZbqqfVjTO5nR3yvNwcosDjQh26x9Qwd74/S73IOGZQMjYbL6jztqcrw9mxzFEPcAGz6v9IOTicaFSeMAjQAgBx0XzrSJVyJ+sJV+jZl3EIsEN/9ehkkIiTX401KSYGCNopCtvNBVN1iD/97a3KZk74im7p3gk7jwUPd6HE8OkfXNLXjutGF67t3rqaqwnreYlETHz3dWrfWLoTtCfR9HdjtigtW6S1cvznKmo2L+6GmjUA4hJ1y5NYUxG6guO6woqwl0XElV0xnbhNo1YeWoBwJOY7wDDcY65wyZ0Ese+4hyO+5FsuPH8msnZF1xnpYJjatF7a/H/+6tOVnA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N6C3zz6GUdM4naRSxtrj3dNPkvmjdkVeDro4++A7OPGSYdoQk4X7YIurZjP/fmGTAntptAt1DA2eMeyujocaaXSPX7KCgtvVWzM0jTJb9eJjz8cPImNEDz4ACFrHBKCUrw6kP8Pw20DgUSfDZ/rLou9SxdmU2TKn28D6OwPnf6ySDGrVGZD6Q14gKz7fxqeA4ojikZjSPt+wLi+1+aQ6z0SzTuQGAtnvoSkes8sBFTs/dW8zzxv+tb1lgwDzPJj2HH+SkcyqpVLvEA8JAFQr1jSuP1XoU1MJGJjtosqf8BzYEkPDrn3EfvZnn4sNfvk6QpdA8ZmLerM5VCxTG17KYoWkEBUi1aamBvWVISMqACxn7/8eH0dpwmIxBQyHqra0GvRS145V87XBhXc56cuke0zlQrVHnrmehRS8qKadXKReLgXc3FC1cnbyXO9wx60I
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:50.6407 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e9bb61b-0f16-406f-c194-08df544c9b28
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7830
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

Bit 0 holds the next VF FLR. Bit 1 holds the next whole-GPU reset.
Clear the bit to release the hang so a dump can be taken first.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h         |  4 ++++
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 19 +++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_reset.c   | 19 +++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 1dfd7e4d791c..f7d35e1f0ba7 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -132,6 +132,9 @@ struct sriov_psp_funcs {
 #define SRIOV_VF_FB_ALIGNMENT		SZ_256M
 #define SRIOV_PF_FB_SIZE_DEFAULT	SZ_512M
 #define SRIOV_CLEAR_FB_MEMSET_LIMIT	SZ_4G
+
+#define SRIOV_HANG_DEBUG_VF_FLR         BIT(0)
+#define SRIOV_HANG_DEBUG_WGR            BIT(1)
 #define SRIOV_FULL_ACCESS_TIMEOUT_MS_MAX	500000
 
 #define SRIOV_BP_MODE_OFF	0
@@ -170,6 +173,7 @@ struct amdgpu_sriov {
 	unsigned int num_init_funcs;
 	unsigned int wgr_trigger_vf_idx;
 	bool force_reset;
+	u32 hang_debug;
 	bool mes_info_dump_enable;
 	bool disable_access_protection;
 	bool disable_psp_vf_gate;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index bee1097902a1..9992a49c6deb 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -66,6 +66,23 @@ static int sriov_flr_set(void *data, u64 val)
 
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_flr_fops, NULL, sriov_flr_set, "%llu\n");
 
+static int sriov_hang_debug_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+
+	if (!adev->sriov)
+		return -ENODEV;
+	if (val > U32_MAX)
+		return -EINVAL;
+
+	adev->sriov->hang_debug = val;
+	dev_info(adev->dev, "SR-IOV hang_debug set to 0x%llx\n", val);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_hang_debug_fops, NULL,
+			 sriov_hang_debug_set, "0x%llx\n");
+
 static int sriov_mes_info_dump_enable_set(void *data, u64 val)
 {
 	struct amdgpu_device *adev = data;
@@ -518,6 +535,8 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	debugfs_create_file("force_reset", 0200, pf, adev,
 			    &sriov_force_reset_fops);
 	debugfs_create_file("flr", 0200, pf, adev, &sriov_flr_fops);
+	debugfs_create_file("hang_debug", 0200, pf, adev,
+			    &sriov_hang_debug_fops);
 	debugfs_create_file("mes_info_dump_enable", 0200, pf, adev,
 			    &sriov_mes_info_dump_enable_fops);
 	debugfs_create_file("disable_access_protection", 0200, pf, adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index 03c10dc40e62..ceaaa61d3abc 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -21,6 +21,7 @@
  *
  */
 
+#include <linux/delay.h>
 #include <linux/pci.h>
 
 #include "amdgpu.h"
@@ -147,6 +148,20 @@ static int sriov_reset_trigger_vf_flr(struct amdgpu_device *adev,
 	return -EOPNOTSUPP;
 }
 
+static void sriov_reset_debug_hang(struct amdgpu_device *adev, u32 bit,
+				   const char *what)
+{
+	if (!adev->sriov || !(adev->sriov->hang_debug & bit))
+		return;
+
+	dev_warn(adev->dev,
+		 "SR-IOV: entered debug hang for %s. Clear hang_debug to release.\n",
+		 what);
+	while (adev->sriov->hang_debug & bit)
+		msleep(200);
+	dev_info(adev->dev, "SR-IOV: released debug hang for %s\n", what);
+}
+
 static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
 			      enum sriov_gpuiov_sched_block sched_block)
 {
@@ -163,6 +178,8 @@ static int sriov_reset_vf_flr(struct amdgpu_device *adev, unsigned int vf_idx,
 	if (vf_idx >= adev->num_vfs || vf_idx >= adev->sriov->vfmgr.num_vfs)
 		return -EINVAL;
 
+	sriov_reset_debug_hang(adev, SRIOV_HANG_DEBUG_VF_FLR, "VF FLR");
+
 	reset = &adev->sriov->reset;
 	mutex_lock(&reset->lock);
 
@@ -217,6 +234,8 @@ static int sriov_reset_gpu_recover(struct amdgpu_device *adev,
 	if (!amdgpu_device_should_recover_gpu(adev))
 		return -EINVAL;
 
+	sriov_reset_debug_hang(adev, SRIOV_HANG_DEBUG_WGR, "whole-GPU reset");
+
 	reset_context.method = method;
 	reset_context.reset_req_dev = adev;
 	reset_context.src = AMDGPU_RESET_SRC_USER;
-- 
2.34.1

