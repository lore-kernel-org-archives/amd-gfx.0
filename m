Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97AD606A32F
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 11:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4BmOmSkC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BCB710E97F;
	Tue,  1 Dec 2026 11:23:53 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011014.outbound.protection.outlook.com [52.101.52.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DBDE10E16D
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 11:23:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8wLBhj8/q/i2MmRL/xRMaATDIzJpQra/Bw42pL4yM4w4CuHbzDyUK9/IYLQrPnOv2pHlZgxBCqi+uZBxffhiN+WhLnk9c4HCn4m041qmX3QRRENxylPYrUs7XdtsZWV5p5Rt2V4Eqnz7W/g07aGNHf6zyvm76DRCB6JKZgcMKIMHjwAcHPjTCPA2lwVLb8VireY0iWP/nT65Je0iL7my2HtQrriZ4GnBhRWxgViQSOlzP7rySxmpSr33SPZ+qnT8nYXakH/eiiM0fT2bcvpVRFOqK8egLEwNGXVaW79QOZBNgmxY5XYSj+cosOa0YJIdmhfap0CO6fA5K0fO21RmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BNbDlCqmpwlVgcZSPqcayzMe55QGsR+gbhL/NLuQUIM=;
 b=JisfYJaGCX25pvfDBczLdJyC4urKOxAtvlvQv777nA0VTbexA2aehOVP9PSPRQp9KvuulgjL0EV5RR9hbNNkIwhCn8vFjnbImeG2wc5tiJGi3Xjv6h+R0OloUMZp+PIfb1XJ/q6QIA298iqKiw60A/dZRjPkIOGUNvB8yaXVsqyXklIkFXfzC2WIquDm5ocD+2ui8GpoQ4QUo3Rvo9UOIiVqmiUdQ5lja2gBgR3srgOMr+UeyVwGBRQOLwEnfo0qM8BuAtYkifX5HN+SzmPOtYwyWvjTHqtVrJgsx0nXnFsdYD6oFPp2OEpjL4TQOM+IzphLAllMmbQjHPaaJiWE4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BNbDlCqmpwlVgcZSPqcayzMe55QGsR+gbhL/NLuQUIM=;
 b=4BmOmSkCWMnPwhfDjqZDDKGgYwiZJXkPTNmwUNtxeMbgptDh45r/PIVJkKVADXPwAxPitVjFCeJiEpkmmzlF0Gi/pCtjMKxYlHCH+7q1OrALmtO3TMCIF+6HaqDw8n2Ok59oGrCYkbRxdspic9zEFlHUAvPqqwNP8n7n7UN7d0Y=
Received: from BN0PR04CA0080.namprd04.prod.outlook.com (2603:10b6:408:ea::25)
 by SA1PR12MB6893.namprd12.prod.outlook.com (2603:10b6:806:24c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 11:23:37 +0000
Received: from BN6PEPF00000072.namprd03.prod.outlook.com
 (2603:10b6:408:ea:cafe::2f) by BN0PR04CA0080.outlook.office365.com
 (2603:10b6:408:ea::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 11:23:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN6PEPF00000072.mail.protection.outlook.com (10.167.248.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 11:23:37 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 05:23:36 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 05:23:36 -0600
Received: from junhua-NucBox-EVO-X2.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 1 Dec 2026 05:23:33 -0600
From: Junhua Shen <Junhua.Shen@amd.com>
To: <amd-gfx@lists.freedesktop.org>, Felix Kuehling <felix.kuehling@amd.com>, 
 Philip Yang <Philip.Yang@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
CC: Chris Freehill <Chris.Freehill@amd.com>, Kent Russell
 <Kent.Russell@amd.com>, Maneesh Gupta <Maneesh.Gupta@amd.com>, Denny Iriawan
 <Denny.Iriawan@amd.com>, David Yat Sin <David.YatSin@amd.com>, Huang Rui
 <ray.huang@amd.com>, Jenny Liu <Jenny-Jing.Liu@amd.com>, Zhu Lingshan
 <lingshan.zhu@amd.com>, Honglei Huang <honglei1.huang@amd.com>, Yiru Ma
 <yiru.ma@amd.com>, Junhua Shen <Junhua.Shen@amd.com>
Subject: [PATCH] drm/amdkfd: add in-place userptr write access upgrade
Date: Tue, 1 Dec 2026 19:23:32 +0800
Message-ID: <20261201112332.44784-1-Junhua.Shen@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000072:EE_|SA1PR12MB6893:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e9ffc18-fdc0-4ca7-8a49-08df4f9d8b11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|18002099003|3023799007|261009221227099003|13003099007|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: uZFYn0NbF9YLKPvM1tARqRnDzn3QPQqDsRXT64wemegxoMxymeyzyTQ7jS2r3UBxWNRxA91ZHCL5Xfv0u8LE8ed2Whpvwu6vKg6SDGB8ezrRXRCTfO1VEq0OQbQw7PowIpWRrxaGgpJSkiLwTkiKhDoyOa7UFdhcEkvUaZ4oLbJhL+dwdSB7csNgSpRTr9ayb+Z78zhtOf7xtBjohuJ3QAXVvAyv88US5MBBl6UzdzKDwlkd0XxgtvUIuaYVtlWaikSsjqdKXiBeKEY74+s6uAopcOAjv0qB60JBGF2+c/r6egrz+rRoIjfHzLSUFxO33kwvp9Idit/hagjRoPG7NHz9bJr06Wp/r2ufdsDpewsex5NExLRW5hi1IIhfl4jlp7AHp9lOi7G21TKF/XVzEfvd3aKSCyHS5Aqg0xM5W5+iE4PDGuEm7NmIT4EEq+/qhg3ZF5aO8NCTTulavFnqLrrTAr2Ex0YIyu2NeQH/gJJYTWsz+mD4Dtx/Y5/hfuPGkvzkRbffsglMksmv30GBzhCK8ShZxbfc85cwg0/CKddxeVeFU1ess0QB1zp1pKWBxUh6+IqgupENezQk9r/wHN4NXBfjA0X/sYOTyrTGBQuZQE08N7MynTy+TczzX7FSwoD+q7+/c0XYYKwPNvk55iysrN6UpAmKPLcLW9cyopM=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(18002099003)(3023799007)(261009221227099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZEAIAKbHG1Pr35PiTEhJmvFSjOI6jIo44k2bbCf6o1E45hPv7lNlUV121cC3ULpAh3cVYEykbQ69fXuhq864tdBrZp4doS3UQudYoVJd3pvSJwq8GpWDsMeGSfVzQ0E6r5gXwq8g5rCtEcTwNU7fDxXgA7ncSn6iJmk8m0PBDTCTnv7h/iDwkC4a+Qa/OhUZAJ2tv12zjOJsfK/mRyIYQtlWIUVHniGfcdhtIAIVdNnrQqUueoT3DwCJLjLeNgpcfiNNKElB1RFbme3cM4GQrg01f+2D69Rqu8ENhp6wxnMEwHijPDNV60yJeaJSITdNMXWw4QFVBHZbxTrEBeMfpvNc3h2xsUpUwz4StjM2dD3/zhmelnLPwoS3qfTJeA73fyirQwMmkEE2K90W5DVNqC2Z/hsdAmuijPEZoaiSsXqMAryE3fx0DyiWGZPjet6e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:23:37.1117 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e9ffc18-fdc0-4ca7-8a49-08df4f9d8b11
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000072.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6893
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userptr BOs can be registered read-only so that pinning host memory for
device access does not request write permission, which would, for
example, break the copy-on-write sharing of a private file mapping.
When the same host range later needs write access, the only option today
is to unregister and re-register it, which recreates the BO and can move
its GPU virtual address.

Add AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE to upgrade an existing read-only
userptr BO to read/write in place, without changing its VA or recreating
the BO. On failure the BO keeps its original read-only state.

Signed-off-by: Junhua Shen <Junhua.Shen@amd.com>
---
Background:
In ROCm rocm-systems PR #15545 [1], the runtime changes host-to-device
source pins from writable to read-only. Previously, those writable pins
requested write permission even though the device only reads the buffer.
On a MAP_PRIVATE file mapping, e.g. mmapped model weights, this breaks
copy-on-write: every page is copied into anonymous memory, and for
userptr the resulting MMU notifier evicts the process queues, repeatedly
during a single model load.

These read-only pins will be made internally by the runtime and avoid
the COW copies, their memory overhead and the resulting queue evictions.
However, the same host range can concurrently be registered writable by
another user, such as hipHostRegister() or a device-to-host staging pin.
User space shares one BO per range and reference-counts it. With SVM, a
writable request just clears GPU_RO on the existing range. With
userptr, the read-only BO can only be freed and re-allocated, which
recreates the BO and can move its GPU VA while other registrants still
use it, so user space has to fail the writable request. This ioctl lets
userptr behave like SVM.

This builds on the read-only userptr registration series:
https://lore.kernel.org/all/20261117042051.768201-1-Junhua.Shen@amd.com/
Without it no KFD userptr is registered read-only and this ioctl is a no-op.

Upgrade flow:
- Reject non-writable or unmapped VMAs up front, before touching queues.
- Evict the process queues, unmap the BO on every GPU where it is mapped,
  sync, flush TLBs and drop peer DMA mappings (still DMA_TO_DEVICE).
- Re-fault the pages for write, unbind the old read-only GTT binding and
  rebind with DMA_BIDIRECTIONAL, then publish WRITABLE and refresh the
  cached attachment PTE flags.
- Remap on the same GPUs, sync, flush TLBs and restore the queues.
On any failure the BO keeps its read-only state and its original mappings
are restored. -EAGAIN is propagated and retried by libhsakmt.

User space and tests (ROCm rocm-systems [1]):
- libhsakmt: use the ioctl when a read-only registered range is
  re-registered writable (fmm.c).
- kfdtest: KFDMemoryTest.MemoryRegisterReadOnly and
  MemoryRegisterUserPtrUpgrade{,Unmapped,ProtReadFail,CowZeroPage,
  RemapAfterUnmap,ActiveQueue,MultiGPU}.

[1] https://github.com/ROCm/rocm-systems/pull/15545

Tested on gfx1151 (single GPU): all of the above pass with HSA_USE_SVM=0;
MultiGPU is skipped on single-GPU systems, so the multi-GPU path has not
been exercised on hardware.

 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   3 +
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 200 ++++++++++++++++++
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      | 130 ++++++++++++
 include/uapi/linux/kfd_ioctl.h                |  17 +-
 4 files changed, 348 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 74dc307e5140..f1b899c18505 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -337,6 +337,9 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(struct amdgpu_device *adev,
 					  struct kgd_mem *mem, void *drm_priv);
 int amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
 		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv);
+int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem);
+int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
+						 struct kgd_mem *mem);
 int amdgpu_amdkfd_gpuvm_dmaunmap_mem(struct kgd_mem *mem, void *drm_priv);
 int amdgpu_amdkfd_gpuvm_sync_memory(
 		struct amdgpu_device *adev, struct kgd_mem *mem, bool intr);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 342a7cefaacd..51de1ba19d60 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1937,6 +1937,206 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 	return ret;
 }
 
+/**
+ * amdgpu_amdkfd_gpuvm_check_userptr_writable - Fast pre-check that all VMAs
+ * backing a userptr BO are currently mapped and writable.
+ * @mem: KFD userptr BO to check
+ *
+ * Allows callers to reject non-writable (e.g. PROT_READ) or unmapped ranges
+ * before evicting user queues and tearing down GPU mappings.
+ *
+ * Return: 0 if the whole range is writable, -EPERM if a VMA is not writable,
+ * -EFAULT if part of the range is unmapped, or another negative error code.
+ */
+int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem)
+{
+	struct amdgpu_bo *bo = mem->bo;
+	struct vm_area_struct *vma;
+	struct mm_struct *mm;
+	unsigned long start, end, addr;
+	u64 user_addr = 0;
+	int ret;
+
+	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
+		return -EINVAL;
+
+	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
+	if (ret)
+		return ret;
+
+	mm = bo->notifier.mm;
+	if (unlikely(!mm))
+		return -EFAULT;
+
+	if (!mmget_not_zero(mm))
+		return -ESRCH;
+
+	start = user_addr;
+	if (check_add_overflow(start,
+			       (unsigned long)bo->tbo.ttm->num_pages << PAGE_SHIFT,
+			       &end)) {
+		mmput(mm);
+		return -EFAULT;
+	}
+
+	mmap_read_lock(mm);
+	addr = start;
+	do {
+		vma = vma_lookup(mm, addr);
+		if (!vma) {
+			ret = -EFAULT;
+			break;
+		}
+		if (!(vma->vm_flags & VM_WRITE)) {
+			ret = -EPERM;
+			break;
+		}
+		addr = min(end, vma->vm_end);
+	} while (addr < end);
+	mmap_read_unlock(mm);
+	mmput(mm);
+
+	return ret;
+}
+
+/**
+ * amdgpu_amdkfd_gpuvm_upgrade_userptr_writable - In-place read-only -> read/write
+ * upgrade of a userptr BO.
+ * @adev: amdgpu device
+ * @mem: KFD BO to upgrade (must be an unmapped userptr BO)
+ *
+ * Caller must have quiesced user queues, unmapped and DMA-unmapped all GPU
+ * mappings of @mem, and will remap them after this returns. On failure, the
+ * BO's read-only state is preserved so the caller can restore the original
+ * read-only mappings.
+ *
+ * Return: 0 on success or if the BO is already writable, negative error code
+ * on failure.
+ */
+int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
+						 struct kgd_mem *mem)
+{
+	struct amdkfd_process_info *process_info = mem->process_info;
+	struct amdgpu_bo *bo = mem->bo;
+	struct ttm_operation_ctx ctx = {
+		.interruptible = false,
+		.no_wait_gpu = false,
+	};
+	struct kfd_mem_attachment *entry;
+	struct amdgpu_hmm_range *range;
+	u64 user_addr = 0;
+	bool unbound = false;
+	int ret = 0;
+
+	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
+		return -EINVAL;
+
+	/* Already writable: nothing to do. */
+	if (!amdgpu_ttm_tt_is_readonly(bo->tbo.ttm))
+		return 0;
+
+	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
+	if (ret)
+		return ret;
+
+	mutex_lock(&process_info->lock);
+
+	/* Clear the read-only flag and re-fault the user pages for write
+	 * before touching the BO's placement, so a failure (e.g. -EPERM on a
+	 * PROT_READ VMA or -EFAULT) leaves the existing read-only BO intact.
+	 */
+	ret = amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
+	if (ret)
+		goto out_unlock;
+
+	range = amdgpu_hmm_range_alloc(NULL);
+	if (unlikely(!range)) {
+		ret = -ENOMEM;
+		goto out_restore_ro;
+	}
+
+	ret = amdgpu_ttm_tt_get_user_pages(bo, range);
+	if (ret) {
+		if (ret == -EAGAIN || ret == -EPERM || ret == -EFAULT)
+			pr_debug("%s: Failed to get user pages: %d\n",
+				 __func__, ret);
+		else
+			pr_err("%s: Failed to get user pages: %d\n",
+			       __func__, ret);
+		goto out_free_range;
+	}
+
+	ret = amdgpu_bo_reserve(bo, true);
+	if (ret) {
+		pr_err("%s: Failed to reserve BO\n", __func__);
+		goto out_free_range;
+	}
+
+	/* Unbind the old GTT mapping with READONLY still set so TTM unmaps
+	 * the SG table with its original DMA_TO_DEVICE direction, then rebind
+	 * the writable pages with DMA_BIDIRECTIONAL.
+	 */
+	if (bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
+		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
+					  AMDGPU_GEM_USERPTR_READONLY);
+		amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
+		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
+		if (ret) {
+			pr_err("%s: failed to unbind RO userptr BO\n", __func__);
+			amdgpu_bo_unreserve(bo);
+			amdgpu_hmm_range_free(range);
+			goto out_unlock;
+		}
+		unbound = true;
+		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
+	}
+
+	amdgpu_ttm_tt_set_user_pages(bo->tbo.ttm, range);
+	amdgpu_bo_placement_from_domain(bo, mem->domain);
+	ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
+	if (ret) {
+		pr_err("%s: failed to validate BO: %d\n", __func__, ret);
+		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
+					  AMDGPU_GEM_USERPTR_READONLY);
+		if (unbound) {
+			/* Re-bind read-only so the BO is not stranded in
+			 * TTM_PL_SYSTEM when the caller remaps it.
+			 */
+			amdgpu_bo_placement_from_domain(bo, mem->domain);
+			if (ttm_bo_validate(&bo->tbo, &bo->placement, &ctx))
+				pr_err("%s: failed to restore RO userptr BO\n",
+				       __func__);
+		}
+		amdgpu_bo_unreserve(bo);
+		amdgpu_hmm_range_free(range);
+		goto out_unlock;
+	}
+	amdgpu_bo_unreserve(bo);
+	amdgpu_hmm_range_free(range);
+
+	/* Publish the writable state and refresh cached attachment PTE flags
+	 * so the caller's remap installs writable PTEs.
+	 */
+	mutex_lock(&mem->lock);
+	mem->alloc_flags |= KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE;
+	list_for_each_entry(entry, &mem->attachments, list)
+		entry->pte_flags = get_pte_flags(entry->adev,
+						 entry->bo_va->base.vm, mem);
+	mutex_unlock(&mem->lock);
+
+	mutex_unlock(&process_info->lock);
+	return 0;
+
+out_free_range:
+	amdgpu_hmm_range_free(range);
+out_restore_ro:
+	amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
+				  AMDGPU_GEM_USERPTR_READONLY);
+out_unlock:
+	mutex_unlock(&process_info->lock);
+	return ret;
+}
+
 int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
 		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv,
 		uint64_t *size)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 3d2136adb62b..05898e8b5064 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -1277,6 +1277,133 @@ static int kfd_ioctl_alloc_memory_of_gpu(struct file *filep,
 	return err;
 }
 
+/* Upgrade an already registered userptr BO from read-only to read/write in
+ * place.
+ */
+static int kfd_ioctl_upgrade_userptr_writable(struct file *filep,
+		struct kfd_process *p, void *data)
+{
+	struct kfd_ioctl_upgrade_userptr_writable_args *args = data;
+	struct kfd_process_device *pdd, *peer_pdd;
+	DECLARE_BITMAP(bitmap_mapped, MAX_GPU_INSTANCE);
+	DECLARE_BITMAP(bitmap_unmapped, MAX_GPU_INSTANCE);
+	bool has_mapped = false;
+	struct kgd_mem *mem;
+	long err = 0;
+	int i;
+
+	mutex_lock(&p->mutex);
+
+	pdd = kfd_process_device_data_by_id(p, GET_GPU_ID(args->handle));
+	if (!pdd) {
+		err = -EINVAL;
+		goto err_unlock;
+	}
+
+	mem = kfd_process_device_translate_handle(pdd, GET_IDR_HANDLE(args->handle));
+	if (!mem) {
+		err = -EINVAL;
+		goto err_unlock;
+	}
+
+	if (!(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR)) {
+		err = -EINVAL;
+		goto err_unlock;
+	}
+
+	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE)
+		goto err_unlock;
+
+	/* Fast pre-check: reject non-writable or unmapped VMAs before
+	 * evicting user queues and tearing down GPU mappings.
+	 */
+	err = amdgpu_amdkfd_gpuvm_check_userptr_writable(mem);
+	if (err)
+		goto err_unlock;
+
+	bitmap_zero(bitmap_mapped, MAX_GPU_INSTANCE);
+	bitmap_zero(bitmap_unmapped, MAX_GPU_INSTANCE);
+	if (mem->mapped_to_gpu_memory) {
+		for (i = 0; i < p->n_pdds; i++) {
+			if (p->pdds[i]->drm_priv &&
+			    amdgpu_amdkfd_bo_mapped_to_dev(p->pdds[i]->drm_priv,
+							   mem))
+				set_bit(i, bitmap_mapped);
+		}
+		has_mapped = !bitmap_empty(bitmap_mapped, p->n_pdds);
+	}
+
+	if (has_mapped) {
+		/* Stop all user queues before tearing down the read-only
+		 * mappings so no in-flight GPU access faults on unmapped PTEs.
+		 */
+		err = kfd_process_evict_queues(p, KFD_QUEUE_EVICTION_TRIGGER_USERPTR);
+		if (err)
+			goto err_unlock;
+
+		for_each_set_bit(i, bitmap_mapped, p->n_pdds) {
+			peer_pdd = p->pdds[i];
+			err = amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(peer_pdd->dev->adev,
+									mem, peer_pdd->drm_priv);
+			if (err)
+				break;
+			set_bit(i, bitmap_unmapped);
+		}
+
+		/* Sync, flush TLBs, and drop peer DMA mappings for every GPU
+		 * actually unmapped above before either upgrading or remapping,
+		 * so dmaunmap uses the original DMA_TO_DEVICE direction and
+		 * remap will not leak an existing peer SG table.
+		 */
+		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
+			long sync_err;
+
+			sync_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
+			if (sync_err && !err)
+				err = sync_err;
+
+			for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
+				peer_pdd = p->pdds[i];
+				kfd_flush_tlb(peer_pdd);
+				amdgpu_amdkfd_gpuvm_dmaunmap_mem(mem, peer_pdd->drm_priv);
+			}
+		}
+	}
+
+	if (!err)
+		err = amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(pdd->dev->adev, mem);
+
+	if (has_mapped) {
+		long map_err;
+
+		/* Restore mappings on every GPU that was unmapped: writable
+		 * PTEs on success, or the original read-only PTEs on rollback.
+		 */
+		for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
+			peer_pdd = p->pdds[i];
+			map_err = amdgpu_amdkfd_gpuvm_map_memory_to_gpu(peer_pdd->dev->adev,
+									mem, peer_pdd->drm_priv);
+			if (map_err && !err)
+				err = map_err;
+		}
+
+		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
+			map_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
+			if (map_err && !err)
+				err = map_err;
+
+			for_each_set_bit(i, bitmap_unmapped, p->n_pdds)
+				kfd_flush_tlb(p->pdds[i]);
+		}
+
+		kfd_process_restore_queues(p);
+	}
+
+err_unlock:
+	mutex_unlock(&p->mutex);
+	return err;
+}
+
 static int kfd_ioctl_free_memory_of_gpu(struct file *filep,
 					struct kfd_process *p, void *data)
 {
@@ -3682,6 +3809,9 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
 
 	AMDKFD_IOCTL_DEF(AMDKFD_IOC_PROFILER,
 			kfd_ioctl_profiler, 0),
+
+	AMDKFD_IOCTL_DEF(AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE,
+			kfd_ioctl_upgrade_userptr_writable, 0),
 };
 
 #define AMDKFD_CORE_IOCTL_COUNT	ARRAY_SIZE(amdkfd_ioctls)
diff --git a/include/uapi/linux/kfd_ioctl.h b/include/uapi/linux/kfd_ioctl.h
index 3d608d6b0ab8..d08166fe98fd 100644
--- a/include/uapi/linux/kfd_ioctl.h
+++ b/include/uapi/linux/kfd_ioctl.h
@@ -50,9 +50,10 @@
  * - 1.22 - Add queue creation with metadata ring base address
  * - 1.23 - Add profiler control ioctl to enable/disable profiler on a process
  * - 1.24 - Enable SVM no-access attributes
+ * - 1.25 - Add userptr read-only -> read/write upgrade ioctl
  */
 #define KFD_IOCTL_MAJOR_VERSION 1
-#define KFD_IOCTL_MINOR_VERSION 24
+#define KFD_IOCTL_MINOR_VERSION 25
 
 struct kfd_ioctl_get_version_args {
 	__u32 major_version;	/* from KFD */
@@ -449,6 +450,15 @@ struct kfd_ioctl_alloc_memory_of_gpu_args {
 	__u32 flags;
 };
 
+/* Upgrade an already registered userptr BO from read-only to read/write in place
+ *
+ * Rebuilds the GPU mapping with write permission without a free/re-alloc; user
+ * space does not unmap. Only the read-only -> read/write direction is supported.
+ */
+struct kfd_ioctl_upgrade_userptr_writable_args {
+	__u64 handle;			/* to KFD */
+};
+
 /* Free memory allocated with kfd_ioctl_alloc_memory_of_gpu
  *
  * @handle: memory handle returned by alloc
@@ -1723,7 +1733,10 @@ struct kfd_ioctl_profiler_args {
 #define AMDKFD_IOC_PROFILER			\
 		AMDKFD_IOWR(0x28, struct kfd_ioctl_profiler_args)
 
+#define AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE	\
+		AMDKFD_IOW(0x29, struct kfd_ioctl_upgrade_userptr_writable_args)
+
 #define AMDKFD_COMMAND_START		0x01
-#define AMDKFD_COMMAND_END		0x29
+#define AMDKFD_COMMAND_END		0x2A
 
 #endif
-- 
2.53.0

