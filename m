Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2E5606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 20:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtyZbyXS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0C4D10FDD1;
	Tue,  8 Dec 2026 20:06:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B3F110FDD1
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 20:06:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 01AFA40552;
 Tue,  8 Dec 2026 20:06:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C742E1F0092B;
 Tue,  8 Dec 2026 20:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796760399;
 bh=/OU/ctYwuzXWC1xtFPKpzLC4DjC30pNjbBvoHbgvoMY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UtyZbyXS3GpWhGuM74p3ImKq0KOz0rcUJzISP2vp80D6LoaVbFS8GtJ6xkrICRwRg
 0bnyoQxbAlqH4+RWcILzIzPyb4/hQ0puOaqx8oAuxjvQaGEiJ7qcf1OdSBXx2MPUJq
 Ka1dZ5Y1oLzuyP93SchvIpU2napdlyKd2XgAw0whEH1TzXRta02BOZhC0grvnx97W/
 TAIJNtRoyE5BclishzvagegEaNijgTxw3cAoSL5ZBKVel3+pOF9vF+dH5tWtrtQ/OR
 F4QH9H7SfiOVuRBKX1YYQVYAwzEBi0yaWbFx1PQr9rEqQCkcHX3k9A/jT9MrPRgZNw
 kP7iqWCvagARQ==
Message-ID: <sashiko-outbox-257383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdkfd: gfx12.1 trap handler skip
 unallocated named barriers
To: "Lancelot SIX" <lancelot.six@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208195234.217140-2-lancelot.six@amd.com>
References: <20261208195234.217140-1-lancelot.six@amd.com>
 <20261208195234.217140-2-lancelot.six@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:06:39 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amdkfd: unnecessary clobber and rematerialization of ttmp6
  in gfx12.1 CWSR
- [Low] drm/amdkfd: missing Fixes trailer for GFX 12.1 named barrier
  restore bug
--

commit 4240222c38a67479ab51ee40d3f9d196c46f7101
Author: Lancelot SIX <lancelot.six@amd.com>

> drm/amdkfd: gfx12.1 trap handler skip unallocated named barriers
>
> Restoring unallocated named barriers is invalid, and has unwanted side
> effects.  When saving the named barriers, s_get_barrier_state indicates
> the allocated named barrier count in bits 26:24.  Use this information
> to be sure to not restore any barrier outside of the allocated range.
>
> v2: - Add missing addequate Signed-off-by tags
>     - Only rematerialize s_restore_size for gfx12.1 as gfx12 did not
>       clobber it.
>
> Signed-off-by: Lancelot SIX <lancelot.six@amd.com>
> Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
> Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
> Cc: Vladimir Indic <vladimir.indic@amd.com>
> Cc: Jay Cornwall <jay.cornwall@amd.com>

[Severity: Low]
This fixes a bug in the gfx12.1 named barrier restore loop.  Should this
include:

  Fixes: 258cc2b687bf ("drm/amdkfd: Add back CWSR trap handler for GFX 12.1=
")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/dri=
vers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> index 132e1a3e31633..f1c720a9e1293 100644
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

> @@ -1323,6 +1332,10 @@ L_SKIP_CLUSTER_BARRIER_RESTORE:
>  	// ttmp SR memory offset :
>  	// - gfx12:   size(VGPR)+size(SGPR)+0x40
>  	// - gfx12.5: size(VGPR)+size(SGPR)-0x40
> +#if NUM_NAMED_BARRIERS
> +	// ttmp6 (s_restore_size) is clobbered when restoring named barriers.
> +	get_wave_size2(s_restore_size)
> +#endif
>  	get_vgpr_size_bytes(s_restore_ttmps_lo, s_restore_size)

[Severity: Low]
Could this use exec_lo instead of ttmp6 in L_RESTORE_NAMED_BARRIER_LOOP?

exec_lo is already saved in s_restore_exec_lo and overwritten right below to
restore the member count, whereas ttmp6 aliases s_restore_size.  Reusing
exec_lo avoids clobbering s_restore_size, drops the get_wave_size2()
rematerialization, and saves two dwords in the gfx12.1 trap handler images.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208195234.2171=
40-1-lancelot.six@amd.com?part=3D2
