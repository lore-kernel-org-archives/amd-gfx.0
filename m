Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FBB606A684
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UGGCXP/D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62B93112EB4;
	Fri,  4 Dec 2026 10:55:58 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013039.outbound.protection.outlook.com
 [40.93.201.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCFC1112EB6
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:55:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sJ7AqaC5uQ2uTfJiO4BfmsqQtcWDsIzW/xkD87qwzZGkXgFMP/eJYl08jga+6DgkRLCY8BpLidJ4kuqReRNu7IOHKS/hvE0gyHkWp+FbW8G2/vv93S1Oy62DnWlXSYMo4ck9fNh7BaWIk2BTYYj7gkiTrOlL23fNYgYBESTSMbBIpr3iCEx4sGDr0rRPAD4jcHyALCDrDw70EfYE/Ek4Sll/Tj0DWE/L6CqVEn7jDkIikjCKChXVP7rqj88jCW7d/BSiB37tXtD6YnuyJN86vTD6wjIeMQzkRdmn1XqwL1G0/9CvBiKSNJnrIXVXqiHMZ15W4juMF4NTEQiKkaGRXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=65dwfk/jIfHKhsscbMVl5fz78RoScDkvtj+CA0W7I2g=;
 b=jfQk9/9mBIRaFVzTOlyd1P96IPfSRYfXCsEDkKQLjc8FT3pzwziot36pRx08NHtMxe23uAPu55h+751/t+vYcP/gk8SkhBYgzGWeL47q9If81V3aEU9I5YqcW0eq3xIOXHr7VxoZKhsxjyY/OX/J5h/dHc9+SwaZyWezJ+MjXB8DXjdSdtnpzJwPXYwloSiG2VJya89N2THjOSnvq29Dwb7ob5x94JJg1oa7+F2qaZrkszMkStBJ0Z6R4tEQsniwFlESrQUALST6kDrSRGrafnz6F8fvK4keLzzSsYZqnNnavBvd23tmrr8rsJVDf8wJhw/ltfpBXlT2OKjuF/N0rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=65dwfk/jIfHKhsscbMVl5fz78RoScDkvtj+CA0W7I2g=;
 b=UGGCXP/D31h9kWmfvvDk+gHIw/i6VnWLS+cUdYTt5Bu0m/9fduxt7/NtRm9RBA0oWogyrUSa42IOaJTtfjrI/cp1ValtOroBzXzgtcP4/GQJ9jlDz8t3w8/NQRfLmUgANUKzoVi0YGqUAhbz9ClZVzkgDDU5a/myb9eA1htkyJY=
Received: from PH7PR10CA0018.namprd10.prod.outlook.com (2603:10b6:510:23d::15)
 by DS0PR12MB8528.namprd12.prod.outlook.com (2603:10b6:8:160::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:55:45 +0000
Received: from SJ5PEPF000001ED.namprd05.prod.outlook.com
 (2603:10b6:510:23d:cafe::1c) by PH7PR10CA0018.outlook.office365.com
 (2603:10b6:510:23d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:55:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001ED.mail.protection.outlook.com (10.167.242.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:55:45 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:44 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:43 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:41 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 22/34] drm/amd/sriov: add VF resource setup
Date: Fri, 4 Dec 2026 18:55:40 +0800
Message-ID: <7a1b984590f472f563473b42af7f38697d251de0.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001ED:EE_|DS0PR12MB8528:EE_
X-MS-Office365-Filtering-Correlation-Id: 41ad33e4-1a67-4e98-bb5e-08df51f525c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|22082099003|18002099003|261026140227099003|56012099006|10067099003|261009223027099003|11063799006|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: jfqmTv8saBghalTEj/C/0AyS9TLeDVAQqzhp6B4umt6EAgq+89e5eUmudujweJE6Wlg81hMkbPxcjUlCgAzIt1kc85NNof/LeoTD9pJYWW1OVzFRV03xxRf9NgoutAe8r5q6aVhlY2hHa98cIBDxsjB5GN7vTa79ces9HNZP1CMP4MXXP3Rwg+SUHJlVkmru0cMADfMCgJmvuY2Mf27GFr9MVOsIoFfEUlrQlPL5D9hJUMfVSnVcw0TS+8LBlcQP6OH7ogEK3usiBu4pytKi25rPEEYAkQb51HhyJcBbN7bSxA4KtXdpYbrdeN76fhw1pceHtlqCkviONl73xOcWbOom9nyBWQtjlr3T+MBxuJZa9LERAYe3sbvb4sDGNSVPCSUDQYcr6m32JBv3HVcK1rGwoxilTAU1m6VpS7EOBvU1CCWxVEEsUUV5+o/eeupjUrWZI/OvnGwGtGoJ+rKP6qEpozH+aN4B+LyDokjgifK/4zOhts74uk2ENFIRCpO1fs5rvRhQJicpbc9NU6kg9L6C4L+/QYRyW/e9a1zlVhCGmNu68OLzCnnnkMPKvVRK7DHwuF8spZ1Qkj+FQ6C5p2O/FaS9Q2ppgXFBF6gvNhXoyZ4PIQwURJUIHLYU42dW7tP0SCCQT+kXAcPQGR9RDg0atA8R4TRNF3ohUvyEdjkW4AVucwgNkuxqr9YmKkIddIvmNZx+h7Qn1g1S9S61/A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261009223027099003)(11063799006)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZRrWu4TzR1Rn41MaLRSVEzCG9qqlZjLqaftXNtHQjcFTSFHP4y1dK5/5BV+adA/yT5eoz0kW0+UYY3q4vqhnJsBqLNhB8Xn9NZt+TGjJM74F1+yEhmDm1qv5Bd53k6oCAp/Kknfzo7Lv3dm3I49Kmm7gtY6qCx0w2jKtdhIVApPRAA02uMqHxLk7PnjM9sK/MkTTVByBKRRe2a8zESVcUs6WxxUxL7TIz4StZOUShLgcXY0dH6rbEoOcX17Ux5/ckNfNLV/BPL9lv1tUbFEClg0+3/7D40a/lcHbCm/GYRD8U4jroIG7jwpsaQEltv4CXnqXl+lfvAuha/nE6q72IMdjVX5HCVnQaWknbED9vHO4oUARZG4Jnyw4sfkkoINt3Jfka5xNA/8a459utnQGL08HruU0iwoM1gJAckA79d7gabMJpgjdDARqbuZHVuMl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:55:45.1461 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 41ad33e4-1a67-4e98-bb5e-08df51f525c9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001ED.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8528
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compute PF/VF framebuffer layout, map VF BARs through FFBM, assign VF
framebuffer through GPUIOV and reserve VF-visible VRAM.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |   5 +
 drivers/gpu/drm/amd/sriov/sriov.c             |  71 +++++
 drivers/gpu/drm/amd/sriov/sriov.h             |   2 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 281 ++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h       |  14 +
 6 files changed, 374 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
index 413990250c57..576f00288aae 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
@@ -31,6 +31,7 @@ struct amdgpu_device;
 struct amdgpu_ip_block_version;
 struct amdgpu_sriov;
 
+int sriov_host_reserve_vf_vram(struct amdgpu_device *adev);
 extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
 
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 4c0339b7389f..f3a2a65a36b0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -59,6 +59,7 @@
 #include "amdgpu_ras_mgr.h"
 #include "amdgpu_hmm.h"
 #include "amdgpu_atomfirmware.h"
+#include "amdgpu_sriov_host.h"
 #include "amdgpu_res_cursor.h"
 #include "bif/bif_4_1_d.h"
 #include "kfd_svm.h"
@@ -2161,6 +2162,10 @@ int amdgpu_ttm_init(struct amdgpu_device *adev)
 			dev_err(adev->dev, "Failed initializing VRAM heap.\n");
 			goto err_fini;
 		}
+
+		r = sriov_host_reserve_vf_vram(adev);
+		if (r)
+			return r;
 	}
 
 	/* Change the size here instead of the init above so only lpfn is affected */
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 2abc6329a98e..6f5eda022c7c 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -22,7 +22,9 @@
  *
  */
 
+#include <linux/overflow.h>
 #include <linux/slab.h>
+#include <linux/sizes.h>
 
 #include "amdgpu.h"
 #include "amdgpu_virt.h"
@@ -31,6 +33,10 @@
 #include "sriov_gmc_v13_0.h"
 #include "sriov_nbif_v7_10.h"
 
+#define SRIOV_RUNTIME_RESERVE	SZ_512M
+#define SRIOV_DEFAULT_PF_SIZE	SZ_256M
+#define SRIOV_GPU_MGR_RESERVE	SZ_1G
+
 #define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
 #define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
 
@@ -225,6 +231,71 @@ void sriov_host_disable_vfs(struct amdgpu_device *adev)
 	}
 }
 
+int sriov_host_reserve_vf_vram(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov;
+	u64 total_fb_size;
+	u64 used_fb_size;
+	u64 vf_start;
+	u64 vf_limit;
+	u64 usable_fb_size;
+	u64 vf_fb_size;
+	u64 vf_reserved_size;
+	int r;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+
+	sriov = adev->sriov;
+	if (!sriov)
+		return -EINVAL;
+
+	sriov->vf_reserve_offset = 0;
+	sriov->vf_reserve_size = 0;
+	if (!adev->num_vfs)
+		return 0;
+
+	total_fb_size = adev->gmc.real_vram_size;
+	if (!total_fb_size)
+		return -ENODEV;
+
+	used_fb_size = ttm_resource_manager_used(&adev->mman.vram_mgr.manager) ?
+		ttm_resource_manager_usage(&adev->mman.vram_mgr.manager) : 0;
+	if (check_add_overflow(used_fb_size, (u64)SRIOV_RUNTIME_RESERVE,
+			       &vf_start))
+		return -ENOSPC;
+	if (check_add_overflow(vf_start, (u64)SRIOV_DEFAULT_PF_SIZE,
+			       &vf_start))
+		return -ENOSPC;
+	vf_start = max_t(u64, vf_start, SRIOV_DEFAULT_PF_SIZE);
+	vf_start = roundup(vf_start, (u64)SRIOV_VF_FB_ALIGNMENT);
+
+	if (total_fb_size <= SRIOV_GPU_MGR_RESERVE)
+		return -ENOSPC;
+	vf_limit = total_fb_size - SRIOV_GPU_MGR_RESERVE;
+	vf_limit = rounddown(vf_limit, (u64)SRIOV_VF_FB_ALIGNMENT);
+	if (vf_start >= vf_limit)
+		return -ENOSPC;
+
+	usable_fb_size = vf_limit - vf_start;
+	vf_fb_size = div64_u64(usable_fb_size, adev->num_vfs);
+	vf_fb_size = rounddown(vf_fb_size, (u64)SRIOV_VF_FB_ALIGNMENT);
+	if (!vf_fb_size)
+		return -ENOSPC;
+	if (check_mul_overflow(vf_fb_size, (u64)adev->num_vfs, &vf_reserved_size))
+		return -ENOSPC;
+
+	r = amdgpu_vram_mgr_reserve_range(&adev->mman.vram_mgr, vf_start,
+					  vf_reserved_size);
+	if (r)
+		return r;
+
+	sriov->vf_reserve_offset = vf_start;
+	sriov->vf_reserve_size = vf_reserved_size;
+
+	return 0;
+}
+
 static int sriov_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 033a29e338b1..e350ba1a04aa 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -108,6 +108,8 @@ struct amdgpu_sriov {
 	struct sriov_ffbm ffbm;
 	struct sriov_vfmgr vfmgr;
 	struct sriov_vf_state vfs[SRIOV_MAX_VF_SLOT];
+	u64 vf_reserve_offset;
+	u64 vf_reserve_size;
 	const struct sriov_init_func
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index d59fe45799c0..e3d5c9c196ef 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -22,11 +22,261 @@
  *
  */
 
+#include <linux/io.h>
+#include <linux/math64.h>
+#include <linux/pci.h>
 #include <linux/slab.h>
 
 #include "amdgpu.h"
+#include "sriov_iovm.h"
 #include "sriov.h"
 
+static void sriov_vfmgr_unmap_vf_dev_res(struct amdgpu_device *adev,
+					 unsigned int vf_idx)
+{
+	struct sriov_vf_resource *res;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return;
+
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	if (res->vf_fb)
+		iounmap(res->vf_fb);
+	if (res->vf_mmio)
+		iounmap(res->vf_mmio);
+	if (res->pdev)
+		pci_dev_put(res->pdev);
+	res->pdev = NULL;
+	res->vf_mmio = NULL;
+	res->vf_fb = NULL;
+	res->vf_mmio_size = 0;
+	res->vf_fb_size = 0;
+	res->mapped_fb_size = 0;
+	res->res_mapped = false;
+}
+
+static struct pci_dev *sriov_vfmgr_get_vf_pdev(struct amdgpu_device *adev,
+					       unsigned int vf_idx)
+{
+	struct pci_dev *pdev = NULL;
+
+	while ((pdev = pci_get_device(adev->pdev->vendor, PCI_ANY_ID, pdev))) {
+		if (!pdev->is_virtfn || pdev->physfn != adev->pdev)
+			continue;
+		if (pci_iov_vf_id(pdev) == vf_idx)
+			return pdev;
+	}
+
+	return NULL;
+}
+
+static int sriov_vfmgr_map_vf_dev_res(struct amdgpu_device *adev,
+				      unsigned int vf_idx)
+{
+	struct sriov_vf_resource *res;
+	struct pci_dev *pdev;
+	resource_size_t start;
+	resource_size_t len;
+	unsigned long flags;
+	unsigned int bar;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	if (res->res_mapped)
+		return 0;
+
+	pdev = sriov_vfmgr_get_vf_pdev(adev, vf_idx);
+	if (!pdev)
+		return -ENODEV;
+
+	res->pdev = pdev;
+	for (bar = 0; bar < DEVICE_COUNT_RESOURCE; bar++) {
+		flags = pci_resource_flags(pdev, bar);
+		if ((flags & IORESOURCE_MEM) && !(flags & IORESOURCE_PREFETCH))
+			break;
+	}
+	if (bar == DEVICE_COUNT_RESOURCE)
+		goto err_put_dev;
+
+	start = pci_resource_start(pdev, bar);
+	len = pci_resource_len(pdev, bar);
+	res->vf_mmio = ioremap(start, len);
+	if (!res->vf_mmio)
+		goto err_put_dev;
+	res->vf_mmio_size = len;
+
+	len = pci_resource_len(pdev, 0);
+	if (len) {
+		start = pci_resource_start(pdev, 0);
+		res->vf_fb = ioremap(start, len);
+		if (!res->vf_fb)
+			goto err_unmap_mmio;
+		res->vf_fb_size = len;
+	}
+
+	res->res_mapped = true;
+	return 0;
+
+err_unmap_mmio:
+	iounmap(res->vf_mmio);
+	res->vf_mmio = NULL;
+	res->vf_mmio_size = 0;
+err_put_dev:
+	pci_dev_put(res->pdev);
+	res->pdev = NULL;
+	return -ENODEV;
+}
+
+static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	struct sriov_vf_resource *res;
+	struct sriov_vf_state *vf;
+	u64 vf_reserved_offset = adev->sriov->vf_reserve_offset;
+	u64 vf_reserved_size = adev->sriov->vf_reserve_size;
+	u64 doorbell_size;
+	u64 vf_fb_size;
+	unsigned int i;
+
+	if (vfmgr->resources_ready)
+		return 0;
+
+	if (!vf_reserved_size || !vfmgr->num_vfs)
+		return -EINVAL;
+
+	vf_fb_size = div64_u64(vf_reserved_size, vfmgr->num_vfs);
+	vf_fb_size = rounddown(vf_fb_size, (u64)SRIOV_VF_FB_ALIGNMENT);
+	if (!vf_fb_size)
+		return -ENOSPC;
+	doorbell_size = div64_u64(adev->doorbell.size, vfmgr->num_vfs);
+	if (!doorbell_size)
+		return -ENOSPC;
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		res = &vfmgr->resources[i];
+		vf = &adev->sriov->vfs[i];
+		vf->vf_idx = i;
+		vf->fb_offset = vf_reserved_offset + vf_fb_size * i;
+		vf->fb_size = vf_fb_size;
+		res->mapped_fb_size = 0;
+		vf->doorbell_offset = adev->doorbell.base + doorbell_size * i;
+		vf->doorbell_size = doorbell_size;
+		vf->valid = true;
+	}
+
+	vfmgr->total_fb_size = adev->gmc.real_vram_size;
+	vfmgr->usable_fb_size = vf_reserved_size;
+	vfmgr->vf_fb_size = vf_fb_size;
+	vfmgr->vf_reserved_offset = vf_reserved_offset;
+	vfmgr->vf_reserved_size = vf_reserved_size;
+	vfmgr->pf_fb_size = vf_reserved_offset;
+	vfmgr->fb_alignment = SRIOV_VF_FB_ALIGNMENT;
+	vfmgr->resources_ready = true;
+
+	return 0;
+}
+
+static int sriov_vfmgr_program_fb_layout(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+	int r;
+
+	if (sriov_ffbm_ready(adev) && vfmgr->pf_fb_size) {
+		r = sriov_ffbm_map_pf_reserved(adev, vfmgr->pf_fb_size);
+		if (r)
+			return r;
+	}
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		u64 ffbm_gpa_base = 0;
+		u64 ffbm_spa_base = 0;
+
+		if (!adev->sriov->vfs[i].valid)
+			return -EINVAL;
+
+		if (sriov_ffbm_ready(adev))
+			sriov_ffbm_unmap_vf(adev, i);
+
+		r = sriov_gpuiov_set_vf_fb(adev, i,
+					   adev->sriov->vfs[i].fb_offset,
+					   adev->sriov->vfs[i].fb_size);
+		if (r)
+			goto err_unmap_vfs;
+
+		if (sriov_ffbm_ready(adev)) {
+			r = sriov_ffbm_map_vf(adev, i,
+					      adev->sriov->vfs[i].fb_size,
+					      &ffbm_gpa_base,
+					      &ffbm_spa_base);
+			if (r)
+				goto err_unmap_vfs;
+			if (ffbm_gpa_base) {
+				r = -EIO;
+				goto err_unmap_vfs;
+			}
+		}
+
+		adev->sriov->vfs[i].ffbm_gpa_base = ffbm_gpa_base;
+		adev->sriov->vfs[i].ffbm_spa_base = ffbm_spa_base;
+	}
+
+	return 0;
+
+err_unmap_vfs:
+	if (sriov_ffbm_ready(adev)) {
+		while (i--)
+			sriov_ffbm_unmap_vf(adev, i);
+	}
+
+	return r;
+}
+
+int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
+			      unsigned int vf_idx, u32 access_select,
+			      bool enable)
+{
+	struct sriov_vf_resource *res;
+	struct sriov_vf_state *vf;
+	u32 access_mode = 0;
+	u32 access_mask;
+	int r;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs || !access_select)
+		return -EINVAL;
+	if (!adev->sriov->vfmgr.hw_init)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid || !res->pdev)
+		return -ENODEV;
+
+	access_mask = enable ? vf->access_mask | access_select :
+			       vf->access_mask & ~access_select;
+
+	if (access_select & SRIOV_VF_ACCESS_FB)
+		access_mode |= enable ? SRIOV_IOVM_DRV_VF_FB_ENABLE_MASK :
+					SRIOV_IOVM_DRV_VF_FB_DISABLE_MASK;
+	if (access_select & SRIOV_VF_ACCESS_DOORBELL)
+		access_mode |= enable ? SRIOV_IOVM_DRV_VF_DOORBELL_ENABLE_MASK :
+					SRIOV_IOVM_DRV_VF_DOORBELL_DISABLE_MASK;
+	if (access_select & SRIOV_VF_ACCESS_MMIO_REG_WRITE) {
+		access_mode |= enable ? SRIOV_IOVM_DRV_VF_MMR_FULL_ACCESS_MASK :
+					SRIOV_IOVM_DRV_VF_MMR_RANGE_ACCESS_MASK;
+		access_mode |= SRIOV_IOVM_DRV_VF_MMR_WRITE_ACCESS_MASK |
+			       SRIOV_IOVM_DRV_VF_MMR_READ_ACCESS_MASK;
+	}
+
+	r = sriov_gpuiov_set_vf_access(adev, vf_idx, access_mode);
+	if (r)
+		return r;
+
+	vf->access_mask = access_mask;
+
+	return 0;
+}
+
 static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
@@ -62,6 +312,10 @@ static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 static int sriov_vfmgr_sw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+
+	for (i = 0; i < vfmgr->num_vfs; i++)
+		sriov_vfmgr_unmap_vf_dev_res(adev, i);
 
 	kfree(vfmgr->resources);
 	vfmgr->resources = NULL;
@@ -85,20 +339,47 @@ static int sriov_vfmgr_sw_fini(struct amdgpu_device *adev)
 static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+	int r;
 
 	if (!vfmgr->sw_init || !vfmgr->resources)
 		return -EINVAL;
 
 	vfmgr->resources_ready = false;
+	vfmgr->hw_init = false;
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		r = sriov_vfmgr_map_vf_dev_res(adev, i);
+		if (r)
+			goto err_unmap;
+	}
+
+	r = sriov_vfmgr_build_fb_layout(adev);
+	if (r)
+		goto err_unmap;
+
+	r = sriov_vfmgr_program_fb_layout(adev);
+	if (r)
+		goto err_unmap;
+
 	vfmgr->hw_init = true;
 
 	return 0;
+
+err_unmap:
+	vfmgr->hw_init = false;
+	while (i--)
+		sriov_vfmgr_unmap_vf_dev_res(adev, i);
+	return r;
 }
 
 static int sriov_vfmgr_hw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
 
+	for (i = 0; i < vfmgr->num_vfs; i++)
+		sriov_vfmgr_unmap_vf_dev_res(adev, i);
 	vfmgr->resources_ready = false;
 	vfmgr->hw_init = false;
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
index ff9c3153bf3e..2085f37e08f2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
@@ -25,6 +25,7 @@
 #ifndef __SRIOV_VFMGR_H__
 #define __SRIOV_VFMGR_H__
 
+#include <linux/bits.h>
 #include <linux/types.h>
 
 #include "amdgv_sriovmsg.h"
@@ -91,6 +92,19 @@ struct sriov_vfmgr {
 	struct sriov_vf_resource *resources;
 };
 
+enum sriov_vf_access_select {
+	SRIOV_VF_ACCESS_FB = BIT(0),
+	SRIOV_VF_ACCESS_DOORBELL = BIT(1),
+	SRIOV_VF_ACCESS_MMIO_REG_WRITE = BIT(2),
+	SRIOV_VF_ACCESS_ALL = SRIOV_VF_ACCESS_FB |
+				     SRIOV_VF_ACCESS_DOORBELL |
+				     SRIOV_VF_ACCESS_MMIO_REG_WRITE,
+};
+
+int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
+			      unsigned int vf_idx, u32 access_select,
+			      bool enable);
+
 extern const struct sriov_init_func sriov_vfmgr_func;
 
 #endif
-- 
2.34.1

