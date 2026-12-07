Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E34606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=agE2CejS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2671D10F15D;
	Mon,  7 Dec 2026 10:19:38 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013049.outbound.protection.outlook.com
 [40.93.201.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 513F610F15D
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jf1hJQLImOLdwk4yrKl+UUtJGxO2wWNWklJ2vQF260E9HLWS0B1QlCFlAG4ArCINKL7f/OCKj4Ilwu/vMxdaNcEp1/kyLv1IWKfR8j8YWrBPik7ZzrAY4C78ZZS5zwMFZBDLqJL4eiwYmWAePmNxbcLFOnouLaParVGYOO6IP0hB4E7CtpBWf018nCHLDPZrFfIWht52/T28Xe7hAjde21rL1qKW3nr7ruNAZG4iQuZGevVr88C8HsoNeZY3vn3Nk+z2FEPklL0WSV+WHn8DJ5u0shrSsrjTntVHIPhDuhh4hAsjb7TIDdgNWvGfHRq9v0pgoSt/BloVEX5WU6CnVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XyM0wbBupqNkHJJgZTMVLqXFAj2ahP+SjGasIIFOUL4=;
 b=MRdGuDO603l/YeJFpHU7LpHmmJ6Gc2MW7wxJa/1ogaiOxbpWa5B31cTiS3UPa9YT5t6cJPqVuV1hcTYnmtAC07qOST8LBEd1IyOPmsu7BDD7IpxrKvupDKfjgrzpkLGMYYJ7N/c7q5JYI440FZxXHWATmwuuXBpkdxMNAZd3SdTuHBEsDaX/aD37gGrufARbGUbF/UEp5JXfVtY6UtmhV5vjt6DGQhOcZXZfr3/R9MhBeAFHtxE+N6edMUjP8LW9P7NRdrDfBdxPUvUVqhrtRwADXwCcDtCgUQoIX2Nexzjkwtr6xwy41ryg5WMYE/di7q2N7Af6NDObNw+ZlTCcAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XyM0wbBupqNkHJJgZTMVLqXFAj2ahP+SjGasIIFOUL4=;
 b=agE2CejSGRg9bwzuBkG9MA9tMi+ZkF+UC5u0E/Yi6/idm5irrjoVk5Y1pRLQqrAfAXNLZczQsupHZ8bR2/u3sRUuUn1YsK/1JNyKw5rvc4Sm5mZ+YoxO7FiJJdHf4liQQ472z6LhkXOET5sykFPw3f7BS8NlAajQUqXBMufvdNI=
Received: from DS1PR02CA0024.namprd02.prod.outlook.com (2603:10b6:8:44a::10)
 by PH7PR12MB7796.namprd12.prod.outlook.com (2603:10b6:510:275::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 10:19:27 +0000
Received: from DS1PEPF0005344D.namprd04.prod.outlook.com
 (2603:10b6:8:44a:cafe::62) by DS1PR02CA0024.outlook.office365.com
 (2603:10b6:8:44a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:19:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344D.mail.protection.outlook.com (10.167.23.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:19:25 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:23 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:19:22 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 20/69] drm/amd/sriov: set vf fb with iovm
Date: Mon, 7 Dec 2026 18:19:16 +0800
Message-ID: <06e23732ff7d18144783a46998ee149739ec0e31.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344D:EE_|PH7PR12MB7796:EE_
X-MS-Office365-Filtering-Correlation-Id: 225fbabb-5e66-4df4-bba3-08df544b9188
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|22082099003|18002099003|56012099006|10067099003|11063799006|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 9l1I+96NdRzfMr1BkxzwakuR18tBQgHdP67670IkOQiCXL/Yku3PvldyQqQAECDF72aKgq2go2AMj8W4Wj0SJcC46VaLT8lTjiPHQhYCeY75ouUJccBdOojr5x7CQOiueAEo5DbWOjalw6FcTKFcNIelQHqJtNCQ9PTe/xLxugH1wRA8UebdYzTFDdam55bi1/5W7/v7i9O0y/D2vCpcakAun7E9v/Cthv/hDnfblxs5n/RzKcyMO6FEGUrYzhg8E5pGDR298O7ZtRnOw1eAp6klDRRa7EI+yfq75rTG0qYZ8LzU+N4VdNe6CIHpFegpd+UhtNy97HcIdgwnFiS0EvkkS5lpGSJ9JjCYcXM88gnaryk6QGW1W22Rhra/LJy/SlHfmNRBfBT7aXHZCwcIW2aYfsZ1J5XuJNrgQykrv1g0kLgGhvyYT8F+mFyEqJ73ZWrWc/l40PMAfhb66Jb7WePcVO8Ut41+3G+elko5KjW+J7PyW8ntKJhjUfu8eo0L99edq9WLNRG0Y3vz4i29nnxUIfHlC5XhLNRnRH1Ve1cIVbaNJG8DEnxusIq7RR1q9dRenh04e+UJJYUCfbbKT2rqaNVVIhG6MXzQVBgosNah2pdKLxy/Z0E5Q3i7rI5TCnGhCavX5J1vsfJzKuM1oRXSmxY6w4KjOPHNLRmhkyxMNvsXLfhh9qnBEPh+/TEgj9VD5cEgV4JCQa7pbIrrVw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qIwUasD483TM9vF3bCf4acURzczbZa/NnI5K/K7XgeR3rOYS5Is7mvxzPOahDneyrDx5hQEjQpfx1KP8AohT7zSt1IMTvX9K941e8yl1MFuYIEtyOOfd44qlsx8VOSJBKx5ASGPFjEmP4GGmzpY7DLSojCyDab84l5tHSxhCopE6HnqimlsFwUE/4rcwwwytBfEWh5gqT6fJ77lvhn8B1G9V9rbMtWdVuAk0qqgM/wERY6GrwB4UY8B8qONXRwHD9DN2Av9ybSbwViG8xurwxsAkkcSv+Ck2c5yOrjyDlWkGjtNN2YiAufn2v9xIMVo31XCvjDOUf4+G1SB01fLVfj8pCji9pPF8XXZC+DzhDVqc6kQXtq3YC6irAyTVw+Zw6XtcTg7CEjmU0hBz5oGvzN24skFbYn/hwn96Bj1UvdLyJ22z/y4GCeg4hONxqKQo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:19:25.0017 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 225fbabb-5e66-4df4-bba3-08df544b9188
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7796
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

When IOVM is enabled, set the VF framebuffer through the IOVM
command instead of writing the GCMC registers.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c | 16 ++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_iovm.h   |  3 ++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index b0252a43d36a..dd0ce0b4f176 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -25,7 +25,9 @@
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/jiffies.h>
+#include <linux/math64.h>
 #include <linux/pci.h>
+#include <linux/sizes.h>
 #include <linux/slab.h>
 
 #include "amdgpu.h"
@@ -388,6 +390,9 @@ int sriov_gpuiov_set_vf_fb(struct amdgpu_device *adev,
 			   unsigned int vf_idx,
 			   u64 fb_offset, u64 fb_size)
 {
+	u64 fb_offset_mb;
+	u64 fb_size_mb;
+
 	if (!adev->sriov->gpuiov.hw_init)
 		return -EINVAL;
 	if (vf_idx >= adev->num_vfs)
@@ -396,6 +401,17 @@ int sriov_gpuiov_set_vf_fb(struct amdgpu_device *adev,
 	    !IS_ALIGNED(fb_size, (u64)SRIOV_VF_FB_ALIGNMENT))
 		return -EINVAL;
 
+	if (adev->psp.iovm_enabled) {
+		fb_offset_mb = div64_u64(fb_offset, SZ_1M);
+		fb_size_mb = div64_u64(fb_size, SZ_1M);
+		if (fb_offset_mb > U32_MAX || fb_size_mb > U32_MAX)
+			return -ERANGE;
+
+		return sriov_iovm_drv_gpuiov_set_vf_fb(adev, vf_idx,
+						       (u32)fb_offset_mb,
+						       (u32)fb_size_mb);
+	}
+
 	if (!adev->sriov->gmc_funcs ||
 	    !adev->sriov->gmc_funcs->gpuiov_set_vf_fb)
 		return -EOPNOTSUPP;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.h b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
index e2437354c8c0..657eccc3a819 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_iovm.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
@@ -36,9 +36,10 @@ struct psp_gfx_resp;
 #define SRIOV_IOVM_DRV_VF_ACCESS_CMD_VERSION	0x00000001
 #define SRIOV_IOVM_DRV_FFBM_CMD_VERSION	0x00000001
 
-#define SRIOV_IOVM_DRV_CMD_GPUIOV_SET_VF_FB	0x01000003
 #define SRIOV_IOVM_DRV_CMD_GPUIOV_CMD		0x01000001
 #define SRIOV_IOVM_DRV_CMD_GPUIOV_STATUS	0x01000002
+#define SRIOV_IOVM_DRV_CMD_GPUIOV_SET_VF_FB	0x01000003
+#define SRIOV_IOVM_DRV_CMD_GPUIOV_GET_VF_FB	0x01000004
 #define SRIOV_IOVM_DRV_CMD_VF_ACCESS		0x02000001
 #define SRIOV_IOVM_DRV_CMD_FFBM_CONFIG	0x03000001
 #define SRIOV_IOVM_DRV_CMD_FFBM_INIT	0x03000004
-- 
2.34.1

