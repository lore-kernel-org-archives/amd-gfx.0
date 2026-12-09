Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70646606A33B
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=aFkwnFQJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F399B10E536;
	Wed,  9 Dec 2026 20:50:22 +0000 (UTC)
Received: from mailout-l3b-97.contactoffice.com
 (mailout-l3b-97.contactoffice.com [212.3.242.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA21B112567
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 18:51:46 +0000 (UTC)
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
 by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id B9E6D6B62;
 Wed,  9 Dec 2026 19:42:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796841762; 
 s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com; 
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
 bh=61CpSqb9rWGe4SWlaWXRgPQO4GW8bFu7/WJPnHqlWrA=;
 b=aFkwnFQJYWTmVIN96C2I90nrfAcoHQg7JjEMSLeQBh1f2zSHHEnN/aMTnRSBTbna
 LhN+CSKwslR8FxQ+xuDqxOg5uH5bYYJPmcR1gYWxob9cv1R1xOXWtCOZHAo9nX6Pv6D
 AdT7MXS59M0BfoHV4q38tOz5XWUh4lil2Gu3nlXhsu3mAzJzJcmnxGFoYg7GXlP4msP
 jQWm+hIl5Feot1OxxkOND985Wrh8+MxCfb7kRYM3x+m0QVLEJllMI5J7MMxtk6Viv/7
 7qRQfRXB5VrcZ2FGAc12Boc90NUxS6DPPo2eURcWT2YULK8L/z3smn9mVxgjMc0YtF4
 SaYztt8G5w==
Received: by smtp.mailfence.com with ESMTPSA ;
 Wed, 9 Dec 2026 19:42:40 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 Benjamin Cheng <benjamin.cheng@amd.com>,
 Shahyan Soltani <shahyan.soltani@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH 1/2] drm/amdgpu/vm: free pte update job on error
Date: Wed, 9 Dec 2026 19:42:42 +0100 (CET)
Message-ID: <20261209184229.64823-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <405d0005-fcc0-4cc0-a17d-90c5fbc4de4d@amd.com>
References: <20261105210020.3852328-1-benjamin.cheng@amd.com>
 <20261105210020.3852328-2-benjamin.cheng@amd.com>
 <de2d1b55-bfad-47bd-843d-2ce98006103d@amd.com>
 <avLyHUZ4NMWMQ5U7@quatroqueijos.cascardo.eti.br>
 <405d0005-fcc0-4cc0-a17d-90c5fbc4de4d@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: MbjVNYCNf7N1VcVLrLm0jeGdDsvVJcPcmDctIGjCCm4=
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:50:22 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

In case it helps with committing the PTE updates before allocating
page tables: the list corruption Thadeu reported in [1] reproduces
deterministically on Navi48 with:

1. map a 64K BO at a 2M aligned address and unmap it again, which
   leaves a page table there;
2. map a 2M+64K BO with 2M alignment at the same address, so one
   update replaces that page table with a huge page, moving it to
   params.tlb_flush_waitlist, and then allocates a new page table for
   the last 64K;
3. fail that allocation with failslab on the SDMA job in
   amdgpu_vm_pt_clear().

Closing the file then gives:

  list_del corruption. prev->next should be ..., but was ...
  WARNING: lib/list_debug.c:62 at __list_del_entry_valid_or_report
   amdgpu_vm_pt_free
   amdgpu_vm_pt_free_root
   amdgpu_vm_fini

As Benjamin says, the allocation can still fail after the rework, so
the error path needs to handle the replaced page tables either way.
What I tested is putting them back on the needs_update list; the update
wasn't committed, so they can still be in use, and their PDEs get
rewritten on the next update:

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1191,6 +1191,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 			   struct ttm_resource *res, dma_addr_t *pages_addr,
 			   struct dma_fence **fence)
 {
+	struct amdgpu_vm_bo_base *entry, *tmp;
 	struct amdgpu_vm_update_params params;
 	struct amdgpu_res_cursor cursor;
 	struct dma_fence_chain *chain;
@@ -1310,6 +1311,10 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	amdgpu_vm_pt_free_list(adev, &params);
 
 error_free:
+	/* The update failed, so the page tables it replaced stay in use */
+	list_for_each_entry_safe(entry, tmp, &params.tlb_flush_waitlist, vm_status)
+		amdgpu_vm_bo_needs_update(entry);
+
 	dma_fence_chain_free(chain);
 	amdgpu_vm_end_critical(&params);
 	drm_dev_exit(idx);

With it the same test is clean. I can send it as a patch if you want it
before the rework, or test whatever you end up with. The test program
is a small C file using the GEM ioctls; I can post it too.

[1] https://lore.kernel.org/amd-gfx/20260914-amdgpu_vm_fixes-v1-4-d6d835591e0f@igalia.com/

Thanks,
Brian
