Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447CE606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:18 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4B061134DC;
	Fri, 18 Dec 2026 09:09:12 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C503310EC2D;
 Thu, 17 Dec 2026 16:56:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797526608; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=glF+0WHZavhIjyxxlgyeymIyxz3z8jMGAP+/8pYb5kEgPJIgJ1d12dCAsc3bAO2PLl1/P7SwHhwXgjPJUFB1wB7Uc9iqVv74LL+RUBPK4qHtvcjJ1SbzPUWZefEdmvUst3WPxo9yz4HUWTGxMctKvzYE27qaRWD8kmm3UbprJBE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797526608;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=U5yUUYpHq/VuHPsPEmTGaXyOKdzNGGez7Hkp+dNGQZM=; 
 b=ebl3fkzEcT7/ox1jrmwQw81oN25pg94hyb3IEursz5UK4xhiEn7N9ECz94WyKt916vAmlyywyVtG4w1l57pn+gx3zaDpwqGCOXu8qtRHOmGn3S8FlIxGq0O81NXqG+bQKkbnXTl8Cek1vZZr6CVC4ZowqWWMpWxmdh2jHC8roko=
ARC-Authentication-Results: i=1; mx.zohomail.com; dkim=pass  header.i=eski.dev;
 spf=pass  smtp.mailfrom=kyle@eski.dev;
 dmarc=pass header.from=<kyle@eski.dev>
DKIM-Signature: a=rsa-sha256;
 b=n5OfxJhY2woAhFzdN9MJ97bGkgHZ9Fgq+xosmyHv7D1SWzR+sJw4SA75M3yiP8hCOSi9ZpQMXdgC+4lD/0WfyAZ9g41O4TJzpnqMx9QOzhBRcqfaOlHmNcesCy8VxxsA/sfD9NHbkgakxPOsFo8emCjKaA1bqoGO4qCdAiQXNNw=;
 c=relaxed/relaxed; s=zmail; d=eski.dev; v=1;
 bh=U5yUUYpHq/VuHPsPEmTGaXyOKdzNGGez7Hkp+dNGQZM=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797526606764920.6011936852879;
 Thu, 17 Dec 2026 08:56:46 -0800 (PST)
From: Kyle Bowers <kyle@eski.dev>
Date: Thu, 17 Dec 2026 11:56:41 -0500
Subject: [PATCH] drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
X-B4-Tracking: v=1; b=H4sIAEgUJGsC/yXMTQqDMBBA4avIrDvQBKnYq0gXk2QSp/WPJEpBv
 HtTXX6L93ZIHIUTPKsdIm+SZJ4K1K0C29MUGMUVg77rh9KqQRpdWFbcRgw5o6dhMGQ/6HVtLLX
 GNURQ4iWyl+857l6X02rebPP/BsfxAzyc2JB6AAAA
X-Change-ID: 20261217-amdgpu-vm-gtt-fallback-f24bca9bd7aa
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Kyle Bowers <kyle@eski.dev>
X-Mailer: b4 0.16.0
X-ZohoMailClient: External
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On discrete GPUs, GTT is only a fallback for VRAM|GTT BOs. New
allocations may spill to GTT under VRAM pressure, while existing BOs
mark GTT with TTM_PL_FLAG_FALLBACK in amdgpu_bo_placement_from_domain()
so later validations move them back to VRAM.

amdgpu_vm_bo_base_init() and amdgpu_vm_bo_update() test
bo->preferred_domains against amdgpu_mem_type_to_domain() of the current
resource, which is non-zero for a VRAM|GTT BO residing in GTT. For
per-VM BOs (AMDGPU_GEM_CREATE_VM_ALWAYS_VALID), that places the BO on
vm->always_valid.needs_update at init and vm->always_valid.idle after
page-table updates instead of vm->always_valid.evicted. Because per-VM
BOs are omitted from submission BO lists and are only re-validated from
vm->always_valid.evicted by amdgpu_vm_validate(), they stay in GTT until
the process exits.

Add amdgpu_vm_bo_in_preferred_domain() to treat GTT as a fallback when
VRAM is also preferred on discrete GPUs, keeping GTT-resident VRAM|GTT
per-VM BOs on vm->always_valid.evicted until they can move to VRAM.

Fixes: 216c1282dde3 ("drm/amdgpu: use GTT only as fallback for VRAM|GTT")
Signed-off-by: Kyle Bowers <kyle@eski.dev>
---
Per Documentation/process/generated-content.rst, diagnosis, this patch,
and a standalone Vulkan reproducer were developed with local open-weight
models and an LLM coding assistant. The resulting patch was reviewed and
tested on Radeon AI PRO R9700 (gfx1201, Linux 7.0, Mesa RADV).

Testing used two 256 MiB RADV device-local, host-visible buffers
(VRAM|GTT with AMDGPU_GEM_CREATE_VM_ALWAYS_VALID) under 31.7 GiB of
competing VRAM load across allocation-time GTT spill, runtime-PM
suspend/resume, and manual VRAM eviction via debugfs amdgpu_evict_vram.
Without this patch, debugfs amdgpu_vm_info listed both GTT-resident BOs
under Idle BOs, freeing VRAM moved 0 bytes on subsequent submissions,
and vkCmdCopyBuffer device-copy throughput stayed at 25.6 GB/s. With
this patch, both BOs remained under Evicted BOs while in GTT (0 bytes
moved across 10 submissions while VRAM stayed full), migrated 512 MiB to
VRAM on the first submission after freeing VRAM (restoring 598 GB/s
device-copy throughput), and then moved to Idle BOs.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..0321b00a71e3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -389,6 +389,33 @@ void amdgpu_vm_update_stats(struct amdgpu_vm_bo_base *base,
 	spin_unlock(&vm->stats_lock);
 }
 
+/**
+ * amdgpu_vm_bo_in_preferred_domain - check if BO is in a preferred domain
+ * @bo: BO to check
+ *
+ * On discrete GPUs, GTT is only a fallback when VRAM is also preferred
+ * (see amdgpu_bo_placement_from_domain()), so a GTT-resident VRAM|GTT BO
+ * is not in a preferred domain.
+ *
+ * Return: true if @bo is in a preferred domain, false otherwise.
+ */
+static bool amdgpu_vm_bo_in_preferred_domain(struct amdgpu_bo *bo)
+{
+	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
+	u32 domain;
+
+	if (!bo->tbo.resource)
+		return false;
+
+	domain = amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type);
+	if (!(adev->flags & AMD_IS_APU) &&
+	    (bo->preferred_domains & AMDGPU_GEM_DOMAIN_VRAM) &&
+	    domain == AMDGPU_GEM_DOMAIN_GTT)
+		return false;
+
+	return (bo->preferred_domains & domain) != 0;
+}
+
 /**
  * amdgpu_vm_bo_base_init - Adds bo to the list of bos associated with the vm
  *
@@ -430,8 +457,7 @@ void amdgpu_vm_bo_base_init(struct amdgpu_vm_bo_base *base,
 	 * When a per VM isn't in the desired domain put it into the evicted
 	 * state to make sure that it gets validated on the next best occasion.
 	 */
-	if (bo->preferred_domains &
-	    amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type))
+	if (amdgpu_vm_bo_in_preferred_domain(bo))
 		amdgpu_vm_bo_needs_update(base);
 	else
 		amdgpu_vm_bo_evicted(base);
@@ -1459,9 +1485,7 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev, struct amdgpu_bo_va *bo_va,
 	 * next command submission.
 	 */
 	if (amdgpu_vm_is_bo_always_valid(vm, bo)) {
-		if (bo->tbo.resource &&
-		    !(bo->preferred_domains &
-		      amdgpu_mem_type_to_domain(bo->tbo.resource->mem_type)))
+		if (bo->tbo.resource && !amdgpu_vm_bo_in_preferred_domain(bo))
 			amdgpu_vm_bo_evicted(&bo_va->base);
 		else
 			amdgpu_vm_bo_idle(&bo_va->base);

---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261217-amdgpu-vm-gtt-fallback-f24bca9bd7aa

Best regards,
--  
Kyle Bowers <kyle@eski.dev>

