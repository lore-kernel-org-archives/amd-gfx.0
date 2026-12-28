Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDDA606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 11:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i18Tbvcz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BCF710E256;
	Mon, 28 Dec 2026 11:53:31 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010042.outbound.protection.outlook.com [52.101.85.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D59D710E256
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 11:53:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jN+VXiDNgLFmlYJh5bSSIq4tnmtPIQVihmDtw6QqBWHqRhYefe8r6fcuB2s8x3u4CVG73JeZpmwhgRBPNshQq7VFAiP2S+/gj03/LToa5CLO5/saKivgQfP5G4dO2fWThjfTkgJ2f8ZChfRsH+vGPK9AA+bwhjnGpkyCXhvFeN4lV9WklKLk6IY67hDr9fZhudwKGLc19O9L1yxo2OTihRk47LT8jweK9dQqkvtX9kl1tHMhCFL7aUCAIYTR8D+iWkh1rZ60egx/LL4pEtSbwqn4VJJoep5yUUu+o4inxLuBn43s2fMEiTQp8+hN8nJ5QAD8n3g1zqTwfZwWDa7pUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EJkrQjRaqaNBdI2G3/+FUrAc2ufbwFysIKDq6Yikbvo=;
 b=gPUy1nD24ZC2Nm4466+TADalFzm0+RmmP992lDHs6nN4287ndGat/yFZV9faQHEtlOpiCvSICfujfw4+/UWtcaRwI50+EfXMl40AKep36sPmvTTxYE8qxHWTmcZXnMafDx5EqG/RO167TQItMoERP922AFrdjE94eEF5FoslnvAx0Zj2MmvIfABry8R+ogoDeN5RpE9vf5dIXws3XPbWO65wZCJE/U6h6N/M0B7v0WW5897SQACaA5r+x9diGg8877ge4QUXTc8nOOUd2DIRrVhI4JSXnQlpF45aPvybCYDF8gz168wAsRUgwn+uCol2jhCOPd9ry4Z3x1GtAJlw8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EJkrQjRaqaNBdI2G3/+FUrAc2ufbwFysIKDq6Yikbvo=;
 b=i18Tbvcz0rqzt3sJV+BBUOldNDBlKDo2vCEFWfovTjZoq2yfjeNwKj2g4f/f0JGrIzYhxwoTIY8uhFVkatzxKw5TEDc5XtN4i2TXFVt2TnlryDmJJOQ/iBXUsipan6aWuqNACGihzi/efzS666l8uV0qKHp2S78eVe0kbUMpcPs=
Received: from SJ0P220CA0016.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::23)
 by SA9PR12MB880759.namprd12.prod.outlook.com (2603:10b6:806:a4::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 11:53:22 +0000
Received: from PH1PEPF00062F2E.namprd03.prod.outlook.com
 (2603:10b6:a03:41b:cafe::4b) by SJ0P220CA0016.outlook.office365.com
 (2603:10b6:a03:41b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 28 Dec 2026 11:53:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH1PEPF00062F2E.mail.protection.outlook.com (10.167.243.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:53:22 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 05:53:21 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 03:53:21 -0800
Received: from RSB-IT-SPARE06.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 28 Dec 2026 05:53:20 -0600
From: Filip Adzic <Filip.Adaiat@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <Nikola.Prica@amd.com>, <Andy.Zhang@amd.com>, Filip Adzic
 <Filip.Adaiat@amd.com>
Subject: [PATCH] drm/amdgpu: use a 3 second compute job timeout on SR-IOV VFs
Date: Mon, 28 Dec 2026 12:53:16 +0100
Message-ID: <20261228115316.31286-1-Filip.Adaiat@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2E:EE_|SA9PR12MB880759:EE_
X-MS-Office365-Filtering-Correlation-Id: 904e6e78-21fd-4204-89c4-08df64d92c44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|261223233116899003|23010399003|82310400026|376014|18002099003|261028144727099003|10067099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|261022075727099003|261021121427099003|261022105027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: RdAi8Reii9Xfs0XUIS8XN3dkO4Hg7dtc7AdKqvuxYSfEzDIaDId1MJ7nHydFa/wP39B3z15DbEtQ1iiPP4JgX1t6ub/qQKlwyGMZSH8wA6TQH1Ip0sxq64TDjuP6sXHyNyn4IxuLiXYTdSv72Ne7dRT7YjTfp4HnoPDxXg40BcQUlhWjeTqJiEFr1s4GMJWsiRZgyw6I24L1/QktDG5P/a4bp6lStzlTTiVNiazQ9igmHjGXIooR9bPCgEclLhvnmHCWZIaeMOwH/xgF0TVulvEzwz5fPagFsNnW8G4/Wdi9t1I6xfWWU68yBShSqTUwSUGVOulICTENqPgiGrT4u6YmhRsCJUy5EtY3A+7lvXaeamQ1/OAouBpqcXnQCVanYDl4u2k9L++/J34bUVxUDDettCDXu6xfBdpV3iuGnxYPd91wdS0H/aqyxBLcqpDM+zIoYbYgaF83ZoWpbxJ6UkH2YC2yqtqPymr7EFiwzcJL3lTORBObp0YQT2Bbyntx8ZqV/yGSOutsWSBiZbFLOeGbqg1+ML8uvMgfQYAcWNgKBrVGE5WSfVN5K/nBXd9YKSDgFRAOuNVubIz2nmB+6rBYUVcFlQYlSvg57d3gPQ3fX4nm/qUvEVmIOUhC4qhAUqJWwe/LwSaXfHznwoeo/WHH79PV06oKSGyugL8E7vkIAqnUxhb4gRGL8dUvC/7X6Lkxd959cUR9qAnNme7zSA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(261223233116899003)(23010399003)(82310400026)(376014)(18002099003)(261028144727099003)(10067099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(261022105027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: A69SvdhUaV00+qNIhTkQtEK/hY5+Sh4Fm5WGwhv2lABfXd6qFK90C1qBhZsqIWURK2LAED57GJUptiriAra3veM8G1pwrElwtjgDCpW14ElxiTflszp4kmLWAE+2XE+GcdpvOD7nYPHe0hcL207kFu1ZsoEuqiZ5KvRIvCUjW7yK5emdY6lEf+vaCMnsNNr+ijZ+sdoTy35JXOTHG9P23VdLl2jzLpIErYDkl5I6rTdecczUOuo8dxaccnnzla0r0a1/GGEycgof1l6aotfuGQdhYB2NBijlNlvWO8JXrGh0SKz8BXc3jqh/uXV/vPRc3Ga75uH2bGBDfaSztCybCo1QNj/PL4mRGCbNdX0J8e9XmoxyoR1YFEkmBmhjG6AP4paGvBlXFVUgOTcXAsx3SEbycbdUPfz/f9UOOuKwCA0Q6z90yQU2mhq4P/mylfV9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:53:22.2154 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 904e6e78-21fd-4204-89c4-08df64d92c44
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR12MB880759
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

Commit 1bea57ea7544 ("drm/amdgpu: reduce queue timeout to 2 seconds v2")
set a 2 second job timeout for all queues and dropped the longer compute
timeout of SR-IOV VFs.

A VF gets the GPU in time slices shared with the other VFs, so a compute
job takes several times its run time from submission to completion. On
Navi32 with 6 VFs, the compute job of the Vulkan CTS case
dEQP-VK.dgc.ext.compute.misc.many_sequences_131072_compute_queue runs for
about 237 ms on the whole GPU, but takes 1.5 to 2.2 seconds on a VF, also
when the other VFs are idle. With the 2 second timeout the job is killed
("ring comp_1.1.0 timeout"), the VF is reset and the test fails. This
comes from the time slicing, not from a particular user mode driver; the
job here is submitted by RADV.

Use 3 seconds for compute queues on SR-IOV VFs. The lockup_timeout module
parameter still overrides it.

Tested on Navi32 SR-IOV (6 VFs, Hyper-V host, Ubuntu 24.04 guest with
kernel 6.11, Mesa 26.2.8 RADV) with this change applied to the amdgpu
7.2.6 DKMS sources, without a lockup_timeout parameter: the CTS case
passed in 6 of 6 runs (compute jobs of 1591 to 2101 ms). The unpatched
module failed it in 4 of 4 runs ("ring comp_1.1.0 timeout", compute jobs
of 2016 to 2053 ms). The build added no compiler warnings. On
amd-staging-drm-next the patch was build-tested only (amdgpu compiles,
no new W=1 warnings), not run.

Fixes: 1bea57ea7544 ("drm/amdgpu: reduce queue timeout to 2 seconds v2")
Signed-off-by: Filip Adzic <Filip.Adaiat@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 7 +++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    | 5 +++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764..d9a1ce71b7b5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3673,6 +3673,13 @@ static int amdgpu_device_get_job_timeout_settings(struct amdgpu_device *adev)
 	adev->gfx_timeout = adev->compute_timeout = adev->sdma_timeout =
 		adev->video_timeout = msecs_to_jiffies(2000);
 
+	/*
+	 * A VF shares the GPU with the other VFs in time slices, so a compute
+	 * job can take several times longer than on the whole GPU.
+	 */
+	if (amdgpu_sriov_vf(adev))
+		adev->compute_timeout = msecs_to_jiffies(3000);
+
 	if (!strnlen(amdgpu_lockup_timeout, AMDGPU_MAX_TIMEOUT_PARAM_LENGTH))
 		return 0;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb698..cb2e9d02f7b6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -351,10 +351,11 @@ module_param_named(svm_default_granularity, amdgpu_svm_default_granularity, uint
  * [GFX,Compute,SDMA,Video] to set individual timeouts.
  * Negative values mean infinity.
  *
- * By default(with no lockup_timeout settings), the timeout for all queues is 2000.
+ * By default(with no lockup_timeout settings), the timeout for all queues is 2000,
+ * except for compute queues on an SR-IOV VF, where it is 3000.
  */
 MODULE_PARM_DESC(lockup_timeout,
-		 "GPU lockup timeout in ms (default: 2000. 0: keep default value. negative: infinity timeout), format: [single value for all] or [GFX,Compute,SDMA,Video].");
+		 "GPU lockup timeout in ms (default: 2000, 3000 for compute on an SR-IOV VF. 0: keep default value. negative: infinity timeout), format: [single value for all] or [GFX,Compute,SDMA,Video].");
 module_param_string(lockup_timeout, amdgpu_lockup_timeout,
 		    sizeof(amdgpu_lockup_timeout), 0444);
 
-- 
2.43.0

