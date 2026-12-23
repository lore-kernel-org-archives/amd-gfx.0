Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EC0606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 06:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqEca6bK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E07710E033;
	Wed, 23 Dec 2026 06:57:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03BDE10E033
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 06:57:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C8256144B;
 Wed, 23 Dec 2026 06:57:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00EA1F000DE;
 Wed, 23 Dec 2026 06:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798009060;
 bh=WUeb4i82tYJ0XCaqqFxi5YHuuj5NRdaRSD0gAvC50WM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jqEca6bKodL5AVv66xOnhbG2TGZv+a/LWr0uj4ni0gU2umVcwiE/TBHfEAn9mBtTz
 rp3ZL8noZurG1xCEHQdqTtJn5FBN6yWyBPi8f0djbz/zVEygRYqiuOCz/dmg0egT2X
 U7DtpONLBCgI6UJq9eXtkPLcp8Dv42H+qzaw2QkQjT2nzxFo9bZ5gl8CjI5sKUB1Qb
 9T8muUpQQ5t/5MK64yZ4+idyzD/Grg7eYHkeDvWO/nEKD3vX3FgM3lcfoPMNfSMcWQ
 FC1/r7yrm1oPHTQJmejwG7XgceMRzrzxIC5M8zc69aAxmWKSx8nPYHCiHbqhoAh8xK
 5EaD+azYn7rwA==
Message-ID: <sashiko-outbox-285673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: write the VMID0 PDB0 entries directly
To: "Victor Zhao" <Victor.Zhao@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223064449.2881345-1-Victor.Zhao@amd.com>
References: <20261223064449.2881345-1-Victor.Zhao@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 06:57:39 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: Fixes tag cites non-ancestor commit 7a904a97c410
--

commit f7b31d101f266e7ebf5d34e8f013a05f50e11059
Author: Victor Zhao <Victor.Zhao@amd.com>

> drm/amdgpu: write the VMID0 PDB0 entries directly
>
> Commit 7a904a97c410 ("drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde=
")
> routes amdgpu_gmc_init_pdb0() through get_vm_pde() with level
> AMDGPU_VM_PDB0 so SPM gets the SYSTEM bit.
>
> get_vm_pde(AMDGPU_VM_PDB0) encodes the PDB0 *level of a VM page table*.
> With translate_further, GFX 9 clears PDE_PTE on huge-page entries and
> sets TF on PTB pointers at that level. The table filled here is the
> *root* of the VMID0 sysvm (depth 1): VRAM entries must keep PDE_PTE as
> leaf PTEs, and the GART entry must be a normal PDE without TF. Those VM
> PDB0 encodings do not apply, so using the helper corrupts the root.
>
> On GC 9.4.x that yields VMID0 faults and KIQ init failure:
>
>   [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:0 pasid:0)
>   ring kiq_0.2.1.0 test failed (-110)
>   hw_init of IP block <gfx_v9_4_3> failed -110
>
> GC 9.4.4 SR-IOV VFs enable PDB0 for XGMI migrate and fail to probe.
> GFX 12.1 leaves PDB0 flags alone under translate_further, so A+A was
> unaffected by the bad encoding; only the SYSTEM bit was needed there.
>
> Write the entries directly with the GART PTB physical address, set
> SYSTEM for SPM explicitly, and resolve the GART BO after drm_dev_enter().
>
> Fixes: 7a904a97c410 ("drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde=
")
> Signed-off-by: Victor Zhao <Victor.Zhao@amd.com>

[Severity: Low]
Commit 7a904a97c410 ("drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde")
is not in the ancestry of this tree, so automated stable backporting and
history tracking tools cannot resolve it.  Should the commit message and
Fixes: tag cite the merged commit instead?

  Fixes: 1aabd8321c8a ("drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223064449.2881=
345-1-Victor.Zhao@amd.com?part=3D1
