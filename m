Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26835606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxGI+I7B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B541310F2CA;
	Mon,  7 Dec 2026 12:05:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D98610F2CB
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:05:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9E1A861CCF;
 Mon,  7 Dec 2026 12:05:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4381C1F00936;
 Mon,  7 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796645129;
 bh=JLDzhMlnQj3iR0lJzZfRAPLo28mePebku25XcAefaQk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JxGI+I7Be2ZlMlE7EVM3QXHhvvcJgdA2zkqrH5OJDpNZivqWE1AaupaH7RmjdAQTp
 XV6Mde6M/I0riRhiUNnB/MUfhVM/+p7mdAOZwIx7gk8mQYjvEZulmOg6W59PikNl3L
 t0H9/H2sujNjqytJO0TBhJ6c4yRiIDF+E1X4wTI4PfwzPkVUoTQmCtg6pXJ1Tz3oZz
 xWIVKTHngTQtsf5pZgFon9bB7ZN4eEalwqA70ICymlEPuU0L7Rdr3TVAFDNuEbQYBp
 pP6v2Rg4GGJ/cNkFZrOxocH5Z6yjyIFEDmQct8K3bvaCCxHIpk9eq5OnX8SI/+MMvV
 VX8H88AdzMHdA==
Message-ID: <sashiko-outbox-253977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdkfd: gfx12.1 trap handler skip unallocated
 named barriers
To: "Lancelot SIX" <lancelot.six@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207114101.35961-2-lancelot.six@amd.com>
References: <20261207114101.35961-1-lancelot.six@amd.com>
 <20261207114101.35961-2-lancelot.six@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:05:28 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdkfd: missing Signed-off-by trailers and non-standard
  Co-authored-by tag
- [Low] drm/amdkfd: missing Fixes trailer for GFX12.1 named barrier
  restore bug
- [Low] drm/amdkfd: ttmp6 clobber forces unguarded reload modifying
  GFX12.0 handler
--

commit c49419cbf4f3409f419f785390e20f4e770200ae
Author: Lancelot SIX <lancelot.six@amd.com>

> drm/amdkfd: gfx12.1 trap handler skip unallocated named barriers
>
> Restoring unallocated named barriers is invalid, and has unwanted side
> effects.  When saving the named barriers, s_get_barrier_state indicates
> the allocated named barrier count in bits 26:24.  Use this information
> to be sure to not restore any barrier outside of the allocated range.
>
> Co-authored-by:  Mohina Ahmadi <Mohina.Ahmadi@amd.com>

[Severity: High]
This commit is missing Signed-off-by trailers for both the author and
co-author, and uses Co-authored-by instead of the standard
Co-developed-by trailer.  Per Documentation/process/submitting-patches.rst,
this should carry:

  Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
  Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
  Signed-off-by: Lancelot SIX <lancelot.six@amd.com>

[Severity: Low]
This fixes unconditional restoration of all 16 named barriers on gfx12.1.
Should this include:

  Fixes: 258cc2b687bf ("drm/amdkfd: Add back CWSR trap handler for GFX 12.1=
")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/dri=
vers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> index 132e1a3e31633..6a94b45f8707e 100644
> --- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> +++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm

[ ... ]

> @@ -1253,6 +1256,12 @@ L_RESTORE_NAMED_BARRIER_LOOP:
>  	s_wait_kmcnt	0
>  	s_add_u32	s_restore_mem_offset, s_restore_mem_offset, 0x4
> =20
> +	// Check if the current barrier is part of the allocated burriers
> +	s_bfe_u32	ttmp6, s_restore_tmp, (BARRIER_STATE_ALLOC_OFFSET | (BARRIER_=
STATE_ALLOC_SIZE << 0x10))
> +	s_lshl_b32	ttmp6, ttmp6, BARRIER_STATE_ALLOC_GRANULARITY
> +	s_cmp_gt_u32	m0, ttmp6
> +	s_cbranch_scc1	L_SKIP_GROUP_BARRIER_RESTORE
> +
>  	// Restore named barrier member count.
>  	s_bfe_u32	exec_lo, s_restore_tmp, (BARRIER_STATE_MEMBER_OFFSET | (BARRI=
ER_STATE_MEMBER_SIZE << 16))
>  	s_lshl_b32	exec_lo, exec_lo, S_BARRIER_INIT_MEMBERCNT_SHIFT

[ ... ]

> @@ -1323,6 +1332,7 @@ L_SKIP_CLUSTER_BARRIER_RESTORE:
>  	// ttmp SR memory offset :
>  	// - gfx12:   size(VGPR)+size(SGPR)+0x40
>  	// - gfx12.5: size(VGPR)+size(SGPR)-0x40
> +	get_wave_size2(s_restore_size)
>  	get_vgpr_size_bytes(s_restore_ttmps_lo, s_restore_size)
>  	s_add_u32	s_restore_ttmps_lo, s_restore_ttmps_lo, (get_sgpr_size_bytes(=
) + TTMP_SR_OFFSET_FROM_HWREG)
>  	s_add_u32	s_restore_ttmps_lo, s_restore_ttmps_lo, s_restore_base_addr_lo

[Severity: Low]
Can L_RESTORE_NAMED_BARRIER_LOOP use exec_lo instead of ttmp6 for the
allocated barrier count?

ttmp6 is aliased to s_restore_size, so clobbering it forces the unguarded
get_wave_size2(s_restore_size) reload outside #if NUM_NAMED_BARRIERS.
That emits two redundant instructions into cwsr_trap_gfx12_hex[], changing
the gfx12.0 trap handler without mention in the commit message.

exec_lo is already dead at that point and overwritten as scratch
immediately below.  Using exec_lo avoids clobbering s_restore_size, drops
the extra reload on both gfx12.0 and gfx12.1, and leaves
cwsr_trap_gfx12_hex[] untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114101.3596=
1-1-lancelot.six@amd.com?part=3D2
