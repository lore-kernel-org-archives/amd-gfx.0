Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA982606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wgkLbqqs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 794D010F163;
	Mon,  7 Dec 2026 10:19:42 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010055.outbound.protection.outlook.com
 [40.93.198.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11F7A10F166
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u+iu6l6GVza6s/qUxZCXiseK7U7CpPuZ//iWw6BZZoUvERvFO/NtFfR1Q67NBa25Am7a7l8Ab6NnDBcf17n3jcwh9/6cPgCP6pFy+LWfFhPlfdk3/D8p6PoWlQ1V8t/rlaQkxIimNaEt1XQyJesj2j6q7gpwsnwRP4TdcWPBGd99+PAtIljMtksHatQmSzH6a2lb2eTrQt9npcxRgsM6QspsFhtCmzWjP/NsSSVE8GDRjR8z6i9711yD2jpmKaTus0zLQ3SdSAtefUaK5B6OHwO2DUYLQ1lfubq8sRUPyoGQEcE4cf38OniopfOoAzARFXzNkkWUTGU9eKFfBDi9hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sWhBXFkjlyb5wOtcUDmadnPUL//WYD1p3PnwJmryq+A=;
 b=yyr27PJQb5hwm/fDqZSPyJLhr7NlIyAjvCl6YCG5iNMf0nlIuK1lIl5CF21fcTVoiQnIJDhtsntO4uKhdd4wYRGYbyi76U31fJlJW8Fg8zlMOvDid6buaYxJ9YoegX+nD3cPVpUefDI8KLmpjrbqpWxAeSA0Zzg8LLlPe/8Ts12fRdPzwuTzNlQF9Vvax9INvMpGIlmealaT08boIfrh0p2M70RILi72qn8CKgPPeRrcdvBA2aLIQ1SxRaS01owksbnWhzdRZzUG75Byh+RQp3Kv87wnY6AWu5imP4LqUaGFsZLYnOBL3UXQ5v7YcBaT1MxJ+WoXJqUa3STxBREN/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sWhBXFkjlyb5wOtcUDmadnPUL//WYD1p3PnwJmryq+A=;
 b=wgkLbqqs9gW7JVFCxhv8STUixF5Sd9qLs2QEUk/QZ2nsytYtp5fMACKHy36WPwdwb3AfWy/P8tzy4zWmbWWmdxBjeR1LA1L/WN5dy2B4X60aVK+poJ+lI0N53iNGwGCj0nfdpTXvzeKwy0hp1wRNn9I8NAbdAwjth3Ye9BkzPsU=
Received: from DS7P221CA0028.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25c::14) by
 CH2PR12MB9460.namprd12.prod.outlook.com (2603:10b6:610:27f::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:19:31 +0000
Received: from DS1PEPF0005344E.namprd04.prod.outlook.com
 (2603:10b6:8:25c:cafe::8) by DS7P221CA0028.outlook.office365.com
 (2603:10b6:8:25c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:19:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344E.mail.protection.outlook.com (10.167.23.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:19:31 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:30 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:30 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:19:29 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 21/69] drm/amd/sriov: reserve the VF
 framebuffer with pf_fb_size
Date: Mon, 7 Dec 2026 18:19:28 +0800
Message-ID: <615fdae312007a92dc45f11ad23637d6cda973ac.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344E:EE_|CH2PR12MB9460:EE_
X-MS-Office365-Filtering-Correlation-Id: ed7f3d40-a16b-47fd-adf2-08df544b954b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|36860700016|82310400026|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|10067099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4uijYU33nIlx69SyZoOj7pP0YyWDpEVHs7Cr6IwN3yMJlsO/LM1bSODm0IHG8O7asIs9AhrBUfA1IuQIuOyRCu58YpM4tpNwZSDhnAP+gU0R8GwKtspOauDF21vdCM71Xv8BrqD2IDFaoxCDEYU9o77X7KXDS63s9lHz3v3mwMItTzxSocWWJbRD6sg1YUzzFq9T+3Y1/lLBwljr7ZXwQQ4QYovWC2J8tv7GsCh+SnjOB8MTmYpuO927kMLbx4h7ROCw4T7xIHGTHgKZtvq+i/kpqo8E2EPsHkocwZ0JmmOkniRLJwT2oYriXvHpGRiuVUQLI687YOqJyq98jsb8VjCW3eTcrb0/MpOM3wtzMm0iVE3pJQugMHAWSnLfj8Gr6tznZmWEB9FE4XNNEO9WQ+CEIulkFjhJ5L/h/9bBT5uqR+DX05eNrOYrXKay3hEWAH9EGrXbpMMS9rq3YbV28wVWmC8wf2O9t1v/HZg8Kp0xoqB5zCQGOdnmMnxc6qk8EckhkM32UzSuboZ02WzKQEO7FOGqM4ZAH1RFvFYXnnBjBrgJNSRPKMUCLOszVeBL+ZP5oFdIOc/tWfsnI6KRc8aU9gvYR9r5GpPZuchDk/1Lh3/dJdHgk/K6VRrzKi6vsZyQ/+JUZuIET4uaaljlq9bMqCgHTFMvod1btbVElCGl+pmvAbyFUPXguq7p2E6GzGN6o67uTBDlEnhQXzLTwg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(36860700016)(82310400026)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Iewpf/u11PAz7ObLzOmUUNFgTIKLQnTqtW0zIG4uzGmHSOYI98xs6VC6nPQ0hP7vFaBkyRF4ZAOoJsKbd7TclNvfcuLTjmBX+i7irbG9JltIFxLqWjasFVrXI3KhqwBko6It2lqKbNWzgactANtUV11m9zFBK3/jNuy5USQ5q5Wyz0biG9db4d8P97zlspJ16zzIa8E3ePRKlIZuqMCrLFWvZDh3fr7ikeCWDggR9+iwYIEX28efr2hu9ipOedokj6Od1dFGdM4ohLq9ddUkVZ298/Y56iaWskvDB1GjdfG+/Z/3ECKKxFWeMMY7MJP+3s63n1tggKnjmE9hbgtOo3HYQ+0Wc6hIFsLED9iEeFY1h0BvFMYOXVZDKwJqQbgNU6fhFMDYlFHF3GhUkY2/Oz5K1R+axWHBzFJRaChXVzoBlpEp/ZnLO/RnbBAJDUAH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:19:31.3177 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed7f3d40-a16b-47fd-adf2-08df544b954b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9460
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

Replace pf_fb_size_low and pf_fb_size_hi with one u64 parameter,
pf_fb_size, in megabytes. 0 keeps 512 MB below the VF range. The VF
range starts on the next 256 MB boundary.

VFMGR software init reserves that range. TTM usage counted toward the
low end leaves out the firmware reservation and the memory-training
page. The range ends at the firmware reservation, or at the
memory-training page when that page sits lower, rounded down to 256 MB.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       | 11 +++
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  5 --
 drivers/gpu/drm/amd/sriov/sriov.c             | 70 ---------------
 drivers/gpu/drm/amd/sriov/sriov.h             |  3 +-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 89 +++++++++++++++++--
 7 files changed, 97 insertions(+), 83 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 4ad3f4226493..d8bbd48921c2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -269,6 +269,7 @@ extern int amdgpu_user_queue;
 extern int amdgpu_ptl;
 extern char *amdgpu_ptl_format;
 extern char *amdgpu_sriov_numvfs;
+extern u64 amdgpu_pf_fb_size;
 
 extern uint amdgpu_hdmi_hpd_debounce_delay_ms;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 7260adfd06f2..1e0f42bcaf31 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -255,6 +255,7 @@ uint amdgpu_hdmi_hpd_debounce_delay_ms;
 int amdgpu_ptl = -1; /* auto */
 char *amdgpu_ptl_format;
 char *amdgpu_sriov_numvfs;
+u64 amdgpu_pf_fb_size;
 
 DECLARE_DYNDBG_CLASSMAP(drm_debug_classes, DD_CLASS_TYPE_DISJOINT_BITS, 0,
 			"DRM_UT_CORE",
@@ -561,6 +562,16 @@ MODULE_PARM_DESC(sriov_numvfs,
 		 "Number of SR-IOV VFs at PF boot time (format: N, all,N, or xxxx:xx:xx.x,N;xxxx:xx:xx.x,N)");
 module_param_named(sriov_numvfs, amdgpu_sriov_numvfs, charp, 0444);
 
+/**
+ * DOC: pf_fb_size (ullong)
+ * PF framebuffer kept below the VF range, in megabytes. Fixed at init.
+ * 0 keeps 512. The value is added to framebuffer already used by TTM.
+ * The VF range starts on the next 256 MB boundary.
+ */
+MODULE_PARM_DESC(pf_fb_size,
+		 "PF framebuffer below the VF range, in MB (0 = 512)");
+module_param_named(pf_fb_size, amdgpu_pf_fb_size, ullong, 0444);
+
 /**
  * DOC: lbpw (int)
  * Override Load Balancing Per Watt (LBPW) support (1 = enable, 0 = disable). The default is -1 (auto, enabled).
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
index 808f7f3d1b1c..f1f0a655785c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
@@ -32,7 +32,6 @@ struct amdgpu_device;
 struct amdgpu_ip_block_version;
 struct amdgpu_sriov;
 
-int sriov_host_reserve_vf_vram(struct amdgpu_device *adev);
 void sriov_host_vf_in_use(const struct pci_driver *pdrv);
 bool sriov_host_pf_running(struct amdgpu_device *adev);
 extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index f3a2a65a36b0..4c0339b7389f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -59,7 +59,6 @@
 #include "amdgpu_ras_mgr.h"
 #include "amdgpu_hmm.h"
 #include "amdgpu_atomfirmware.h"
-#include "amdgpu_sriov_host.h"
 #include "amdgpu_res_cursor.h"
 #include "bif/bif_4_1_d.h"
 #include "kfd_svm.h"
@@ -2162,10 +2161,6 @@ int amdgpu_ttm_init(struct amdgpu_device *adev)
 			dev_err(adev->dev, "Failed initializing VRAM heap.\n");
 			goto err_fini;
 		}
-
-		r = sriov_host_reserve_vf_vram(adev);
-		if (r)
-			return r;
 	}
 
 	/* Change the size here instead of the init above so only lpfn is affected */
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 69c334694dc0..00379e46ce88 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -22,7 +22,6 @@
  *
  */
 
-#include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/sizes.h>
 
@@ -34,10 +33,6 @@
 #include "sriov_nbif_v7_10.h"
 #include "sriov_psp_15_0_3.h"
 
-#define SRIOV_RUNTIME_RESERVE	SZ_512M
-#define SRIOV_DEFAULT_PF_SIZE	SZ_256M
-#define SRIOV_GPU_MGR_RESERVE	SZ_1G
-
 #define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
 #define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
 
@@ -332,71 +327,6 @@ void sriov_host_disable_vfs(struct amdgpu_device *adev)
 	}
 }
 
-int sriov_host_reserve_vf_vram(struct amdgpu_device *adev)
-{
-	struct amdgpu_sriov *sriov;
-	u64 total_fb_size;
-	u64 used_fb_size;
-	u64 vf_start;
-	u64 vf_limit;
-	u64 usable_fb_size;
-	u64 vf_fb_size;
-	u64 vf_reserved_size;
-	int r;
-
-	if (!amdgpu_sriov_pf(adev))
-		return 0;
-
-	sriov = adev->sriov;
-	if (!sriov)
-		return -EINVAL;
-
-	sriov->vf_reserve_offset = 0;
-	sriov->vf_reserve_size = 0;
-	if (!adev->num_vfs)
-		return 0;
-
-	total_fb_size = adev->gmc.real_vram_size;
-	if (!total_fb_size)
-		return -ENODEV;
-
-	used_fb_size = ttm_resource_manager_used(&adev->mman.vram_mgr.manager) ?
-		ttm_resource_manager_usage(&adev->mman.vram_mgr.manager) : 0;
-	if (check_add_overflow(used_fb_size, (u64)SRIOV_RUNTIME_RESERVE,
-			       &vf_start))
-		return -ENOSPC;
-	if (check_add_overflow(vf_start, (u64)SRIOV_DEFAULT_PF_SIZE,
-			       &vf_start))
-		return -ENOSPC;
-	vf_start = max_t(u64, vf_start, SRIOV_DEFAULT_PF_SIZE);
-	vf_start = roundup(vf_start, (u64)SRIOV_VF_FB_ALIGNMENT);
-
-	if (total_fb_size <= SRIOV_GPU_MGR_RESERVE)
-		return -ENOSPC;
-	vf_limit = total_fb_size - SRIOV_GPU_MGR_RESERVE;
-	vf_limit = rounddown(vf_limit, (u64)SRIOV_VF_FB_ALIGNMENT);
-	if (vf_start >= vf_limit)
-		return -ENOSPC;
-
-	usable_fb_size = vf_limit - vf_start;
-	vf_fb_size = div64_u64(usable_fb_size, adev->num_vfs);
-	vf_fb_size = rounddown(vf_fb_size, (u64)SRIOV_VF_FB_ALIGNMENT);
-	if (!vf_fb_size)
-		return -ENOSPC;
-	if (check_mul_overflow(vf_fb_size, (u64)adev->num_vfs, &vf_reserved_size))
-		return -ENOSPC;
-
-	r = amdgpu_vram_mgr_reserve_range(&adev->mman.vram_mgr, vf_start,
-					  vf_reserved_size);
-	if (r)
-		return r;
-
-	sriov->vf_reserve_offset = vf_start;
-	sriov->vf_reserve_size = vf_reserved_size;
-
-	return 0;
-}
-
 static int sriov_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index ff51831c924e..cff2ed375120 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -120,7 +120,8 @@ struct sriov_psp_funcs {
 
 #define SRIOV_MAX_INIT_FUNCS	16
 
-#define SRIOV_VF_FB_ALIGNMENT	SZ_16M
+#define SRIOV_VF_FB_ALIGNMENT		SZ_256M
+#define SRIOV_PF_FB_SIZE_DEFAULT	SZ_512M
 
 #define SRIOV_FLAG_DISABLE_SELF_SWITCH		BIT_ULL(5)
 #define SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF	BIT_ULL(12)
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 1406784a7b64..ee715486f623 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -1295,6 +1295,77 @@ int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
 	return r;
 }
 
+static int sriov_vfmgr_reserve_vf_vram(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov;
+	struct amdgpu_vram_resv *fw;
+	struct amdgpu_vram_resv *train;
+	u64 total_fb_size;
+	u64 used_fb_size;
+	u64 vf_start;
+	u64 vf_limit;
+	u64 usable_fb_size;
+	u64 vf_fb_size;
+	u64 vf_reserved_size;
+	u64 pf_fb;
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
+	fw = &adev->mman.resv_region[AMDGPU_RESV_FW];
+	train = &adev->mman.resv_region[AMDGPU_RESV_MEM_TRAIN];
+	used_fb_size = ttm_resource_manager_used(&adev->mman.vram_mgr.manager) ?
+		ttm_resource_manager_usage(&adev->mman.vram_mgr.manager) : 0;
+	if (check_sub_overflow(used_fb_size, fw->size, &used_fb_size) ||
+	    check_sub_overflow(used_fb_size, train->size, &used_fb_size))
+		return -ENOSPC;
+	pf_fb = amdgpu_pf_fb_size ?
+		(amdgpu_pf_fb_size << 20) :
+		SRIOV_PF_FB_SIZE_DEFAULT;
+	if (check_add_overflow(used_fb_size, pf_fb, &vf_start))
+		return -ENOSPC;
+	vf_start = roundup(vf_start, (u64)SRIOV_VF_FB_ALIGNMENT);
+
+	vf_limit = fw->size ? fw->offset : total_fb_size;
+	if (train->size && train->offset < vf_limit)
+		vf_limit = train->offset;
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
 static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
@@ -1324,17 +1395,23 @@ static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 	vfmgr->fb_alignment = SRIOV_VF_FB_ALIGNMENT;
 	vfmgr->hw_init = false;
 
+	r = sriov_vfmgr_reserve_vf_vram(adev);
+	if (r)
+		goto err_free;
+
 	r = sriov_vfmgr_build_fb_layout(adev);
-	if (r) {
-		kfree(vfmgr->resources);
-		vfmgr->resources = NULL;
-		vfmgr->num_vfs = 0;
-		return r;
-	}
+	if (r)
+		goto err_free;
 
 	vfmgr->sw_init = true;
 
 	return 0;
+
+err_free:
+	kfree(vfmgr->resources);
+	vfmgr->resources = NULL;
+	vfmgr->num_vfs = 0;
+	return r;
 }
 
 static int sriov_vfmgr_sw_fini(struct amdgpu_device *adev)
-- 
2.34.1

