Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E224606A688
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=KLdKgbGz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04BAE10ECAA;
	Wed,  9 Dec 2026 20:50:23 +0000 (UTC)
X-Greylist: delayed 590 seconds by postgrey-1.36 at gabe;
 Wed, 09 Dec 2026 18:51:46 UTC
Received: from mailout-l3b-97.contactoffice.com
 (mailout-l3b-97.contactoffice.com [212.3.242.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A1A112560
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 18:51:46 +0000 (UTC)
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
 by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 064BD6B22;
 Wed,  9 Dec 2026 19:41:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796841711; 
 s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com; 
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
 bh=vP+buj133QjehyoBdDUkWhryGYtkpjDbrNC3Uj7Hu3U=;
 b=KLdKgbGzHUgNHymKOz9s/y58atWyT8hUvDK9Mzk+4nfXBhpw3BWhfli2xQgfUq6k
 SgpgAGefoOEiMGNiG5iOz2JuwH0JFTqdBvAk2secKi6ue+W02gYFozEKwSbEE5RNmKC
 2u+2GxPMxbU8FmIM5soEhFeKYF/iD9dRBNEqX3eXTEIS/BR2tGHcqCqem9XvOF89Z4G
 vQhj9Ry1C2E0cJDunWdmH2dQKCqLz+f1dqe2on7mjoceL13fTzB2pd+72qT7xOO5CzU
 di1d4LM+UZyDhl2f1Z73+Zu+OSZ8WtGJgZn8kdpaRDsLDxyhrdsgux56uqKhiYb+aIc
 AndcU37qzA==
Received: by smtp.mailfence.com with ESMTPSA ;
 Wed, 9 Dec 2026 19:41:49 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Jesse Zhang <Jesse.Zhang@amd.com>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Benjamin Cheng <benjamin.cheng@amd.com>, amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: take a page table out of the VM when clearing
 it fails
Date: Wed, 9 Dec 2026 19:41:51 +0100 (CET)
Message-ID: <20261209184136.64758-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109090517.2905697-1-Jesse.Zhang@amd.com>
References: <20261109090517.2905697-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: 6QK0+IKwUAVmj8BcnWTHJ/jRXIcL3RYk10UP2FisJwQ=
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 09, 2026 at 05:05:11PM +0800, Jesse Zhang wrote:
> amdgpu_vm_pt_alloc() links a new page table into its parent entry and
> the VM with amdgpu_vm_bo_base_init() before clearing it. When clearing
> fails, it only drops the reference to the page table: the parent entry
> keeps pointing to the freed page table and the VM status list keeps its
> entry, so walking the page tables later uses freed memory.

I hit the same bug from a GEM VA ioctl and ended up with the same fix.
On Navi48, failing the SDMA job allocation in amdgpu_vm_pt_clear() once
with failslab gives:

  BUG: KASAN: slab-use-after-free in amdgpu_vm_sdma_update
   amdgpu_vm_ptes_update
   amdgpu_vm_update_range
   amdgpu_vm_bo_update
   amdgpu_gem_va_ioctl

and with this patch the same test is clean.

> Fixes: 0ce15d6f7d3f ("drm/amdgpu: allocate VM PDs/PTs on demand")

I think this should be 1e2930374f56 ("drm/amdgpu: clear PDs/PTs only
after initializing them"), which moved the clear after
amdgpu_vm_bo_base_init() while its error path still only dropped the
reference.

Benjamin's "drm/amdgpu/vm_pt: free PT on error" fixes the same bug:
https://lore.kernel.org/amd-gfx/20261105210020.3852328-3-benjamin.cheng@amd.com/

Tested-by: Brian Witte <brianwitte@mailfence.com>
