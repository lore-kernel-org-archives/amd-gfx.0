Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6400606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gugncFz1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D4A610E735;
	Fri, 18 Dec 2026 18:52:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEB8310E371
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:52:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE76043EAE;
 Fri, 18 Dec 2026 18:52:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A2C1F000D9;
 Fri, 18 Dec 2026 18:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619957;
 bh=HxD2S+f97ln4oHYIBXbYs0B3yM1hJ7CganIa5IJrI1E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gugncFz1IhtVoEEAzZxct99xulmzMG7H77tr/ZiBCEr2jdk5fpuEqnn7cpnJWZmAF
 SDloAfhSB2BLxA5VA0Y+HAnVOVN6zu5tpz2a8bw2kkJA44kInHTbrKSZ1x1OtfcLFj
 6LeRM/eNrCUb3Ba/nsBzlVZi5lp26w7ofDp3JPfViK3Hu3h00Lwhgmx27gYikF5FDm
 QCbKp47u+brqgZxyuqu1lsPRvMfzN7+myPB6Dsc3qRwEdJU42XEqztKj5R3fcVwKFb
 PMghGMb1WaChEMLnFJT43o1AZ/ZRV9s6PyV89c18WhIRDRYie6gfVK2rwjg+pXtcSA
 AQWrh5R5qHiSQ==
Message-ID: <sashiko-outbox-278452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: support GFX13 queue recovery with user
 queues
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182717.1352001-1-alexander.deucher@amd.com>
References: <20261218182717.1352001-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:52:37 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] drm/amdgpu: commit message contradicts GFX13 queue recovery
  diff
- [Medium] drm/amdgpu: mes_v13_0_unmap_legacy_queue() omits
  remove_queue_after_reset
- [Medium] drm/amdgpu: KCQ reset unmaps via MES when
  enable_legacy_queue_map is false
- [Medium] drm/amdgpu: undisclosed removal of compute pipe reset guard
  on MES13
- [Medium] drm/amdgpu: missing HQD teardown in
  mes_v13_0_reset_compute_pipe_mmio()
- [Low] drm/amdgpu: missing detect_hung_queue leaves GFX13 pipe reset
  unreachable
- [Low] drm/amdgpu: unused-but-set variable tmp in
  mes_v13_0_reset_gfx_pipe_mmio()
- [Low] drm/amdgpu: incomplete GFX pipe reset in
  mes_v13_0_reset_gfx_pipe_mmio()
- [Low] drm/amdgpu: unified MES pipe mismatch in
  mes_v13_0_reset_hw_queue()
--

commit d0e5126b19df66efa7636996e92a5784030b372c
Author: Jack Xiao <Jack.Xiao@amd.com>

drm/amdgpu: support GFX13 queue recovery with user queues

This commit switches GFX13 KGQ and KCQ reset callbacks to the common
MES recovery helpers, moves the GFX and compute pipe reset helpers into
mes_v13_0.c, implements MES13 gang suspend/resume, and adjusts the MES
pipe selection for kernel queue resets.

> Use the common GFX and compute queue recovery helpers when user queues
> are enabled. Retain legacy recovery and its pipe reset fallback when
> user queues are disabled.

[Severity: Medium]
Does the commit message match what the patch actually does?

Both gfx_v13_0_reset_kgq() and gfx_v13_0_reset_kcq() unconditionally
delegate to amdgpu_gfx_mes_reset_queue() and
amdgpu_gfx_reset_mes_compute() without checking whether user queues are
enabled, and the legacy recovery and pipe reset helpers in gfx_v13_0.c
are deleted.  In addition, mes_v13_0_reset_hw_queue() only falls back
to mes_v13_0_reset_pipe_mmio() when input->use_mmio is true, while
gfx_v13_0_sw_init() sets adev->gfx.me.use_mmio_for_reset =3D false, so
KGQ resets no longer attempt a pipe reset fallback on MES failure.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index c06fa6b9b2991..3acd002963a59 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c

[ ... ]

> @@ -5438,33 +5295,8 @@ static int gfx_v13_0_reset_kcq(struct amdgpu_ring =
*ring,
>  			       struct amdgpu_fence *timedout_fence)
>  {
>  	struct amdgpu_device *adev =3D ring->adev;

[ ... ]

> -	return amdgpu_ring_reset_helper_end(ring, timedout_fence);
> +	return amdgpu_gfx_reset_mes_compute(adev, NULL, ring, timedout_fence, N=
ULL, NULL, NULL);
>  }

[Severity: Medium]
Will amdgpu_mes_unmap_legacy_queue() time out here because
mes_v13_0_unmap_legacy_queue() does not set remove_queue_after_reset?

With adev->gfx.mec.use_mmio_for_reset set to true,
amdgpu_gfx_reset_mes_compute() suspends gangs and then calls
amdgpu_gfx_mes_reset_queue_start(), which invokes
amdgpu_mes_unmap_legacy_queue(adev, ring, RESET_QUEUES, 0, 0, 0) after
the MMIO reset.  Unlike mes_v12_0_unmap_legacy_queue() after commit
41eb81a30665 ("drm/amdgpu/mes12: drop queue state on RESET_QUEUES
unmap"), mes_v13_0_unmap_legacy_queue() does not handle RESET_QUEUES
and union MESAPI__REMOVE_QUEUE in mes_v13_api_def.h leaves the
remove_queue_after_reset bit reserved.

Omitting remove_queue_after_reset causes MES to ask CP to unmap an
already MMIO-reset queue while gangs are suspended, timing out and
escalating per-queue recovery into a full GPU reset.

[Severity: Medium]
Can amdgpu_mes_unmap_legacy_queue() succeed on GFX13 when KCQs were
mapped through KIQ rather than MES?

On GFX 13.0.1 and 13.0.4, amdgpu_discovery_set_mes_ip_blocks() leaves
adev->enable_uni_mes false, so mes_v13_0_sw_init() sets
adev->mes.enable_legacy_queue_map =3D !!adev->enable_uni_mes (false).
During init, amdgpu_gfx_enable_kcq() therefore maps KCQs via KIQ
instead of MES, yet amdgpu_gfx_mes_reset_queue_start() now
unconditionally sends amdgpu_mes_unmap_legacy_queue() to MES on
AMDGPU_MES_SCHED_PIPE for a queue MES never mapped, failing per-queue
recovery and forcing a full GPU reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/mes_v13_0.c
> index 680618b32d705..aaca9aa78c2dd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
> @@ -397,6 +397,118 @@ int gfx_v13_0_request_gfx_index_mutex(struct amdgpu=
_device *adev,
>  	return 0;
>  }
> =20
> +static int mes_v13_0_reset_gfx_pipe_mmio(struct amdgpu_device *adev,
> +					 u32 me, u32 pipe, u32 queue,
> +					 bool is_kq)
> +{
> +	uint32_t reset_pipe =3D 0, clean_pipe =3D 0;
> +	u32 tmp;
> +
> +	if (!amdgpu_gfx_me_pipe_reset_supported(adev))
> +		return -EOPNOTSUPP;

[ ... ]

> +	WREG32_SOC15(GC, 0, regCP_ME_RS64_CNTL, reset_pipe);
> +	WREG32_SOC15(GC, 0, regCP_ME_RS64_CNTL, clean_pipe);
> +
> +
> +	tmp =3D RREG32(SOC15_REG_OFFSET(GC, 0, regCP_GFX_RS64_INSTR_PNTR1)) << =
2;
> +	tmp -=3D RS64_FW_UC_START_ADDR_LO;

[Severity: Low]
Is tmp unused here?  It is assigned and updated but never read before
returning, which triggers -Wunused-but-set-variable under W=3D1 builds
(and fails with CONFIG_WERROR=3Dy).

> +	soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
> +	mutex_unlock(&adev->srbm_mutex);
> +	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
> +
> +	/* Sometimes the ME start pc counter can't cache correctly, so the
> +	 * PC check only as a reference and pipe reset result rely on the
> +	 * later ring test.
> +	 */
> +	return 0;
> +}

[Severity: Low]
Will mes_v13_0_reset_gfx_pipe_mmio() clobber unrelated control bits in
regCP_ME_RS64_CNTL once GFX per-pipe reset is enabled?

reset_pipe and clean_pipe are zero-initialized instead of reading
regCP_ME_RS64_CNTL first, which overwrites PFP_PIPE*_DISABLE,
ME_PIPE*_DISABLE, PFP_HALT, and ME_HALT.  The function also skips
polling regCP_VMID_RESET and regCP_GFX_HQD_ACTIVE after pulsing reset,
returning 0 even if CP stays wedged.  Finally, it ignores is_kq and
does not rebuild or remap collateral kernel GFX queues on the reset
pipe as amdgpu_gfx_reset_mes_gfx() expects (unlike
mes_v12_0_restore_gfx_kernel_queue()).

> +static int mes_v13_0_reset_compute_pipe_mmio(struct amdgpu_device *adev,
> +					     u32 me, u32 pipe, u32 queue)
> +{
> +	uint32_t reset_pipe =3D 0, clean_pipe =3D 0;
> +	int r =3D 0;
> +
> +	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);

[Severity: Medium]
Was removing the compute pipe reset support guard here intentional?

Before this patch, gfx_v13_0_reset_compute_pipe() returned -EOPNOTSUPP
via gfx_v13_pipe_reset_support() because CPFW did not yet support pipe
reset.  Now that guard is gone without mention in the commit message
while adev->gfx.mec.use_mmio_for_reset is true, so any compute MMIO
queue reset timeout runs the pipe reset and returns 0 instead of
escalating to a full GPU reset; if CPFW still lacks support or recovery
is for a user queue with no ring test, this can report success while
leaving the pipe wedged.  The switch also silently returns 0 on an
out-of-range pipe index.

[ ... ]

> +	WREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL, reset_pipe);
> +	WREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL, clean_pipe);

[Severity: Medium]
Should regCP_HQD_ACTIVE and regCP_HQD_DEQUEUE_REQUEST be cleared for
every queue on (me, pipe) while MEC pipe reset is asserted?

Pulsing regCP_MEC_RS64_CNTL without tearing down the HQDs leaves hung
HQDs active or dequeuing when the MEC pipe resumes, breaking compute
pipe recovery or leaving stale HQD state on sibling queues.  Sibling
mes_v12_0_reset_compute_pipe_mmio() in commit 27c128973c78
("drm/amdgpu/mes12: move pipe reset to mes use_mmio patch") clears the
HQDs across the pipe via mes_v12_0_clear_hqds_on_mec_pipe() before
re-selecting (me, pipe, queue) and writing clean_pipe.

[ ... ]

> @@ -859,10 +1017,17 @@ static int mes_v13_0_reset_hw_queue(struct amdgpu_=
mes *mes,
>  	union MESAPI__RESET mes_reset_queue_pkt;
>  	int pipe;
> =20
> -	if (input->use_mmio)
> -		return mes_v13_0_reset_queue_mmio(mes, input->queue_type,
> -						  input->me_id, input->pipe_id,
> -						  input->queue_id, input->vmid);
> +	if (input->use_mmio) {
> +		int r =3D mes_v13_0_reset_queue_mmio(mes, input->queue_type,
> +						   input->me_id, input->pipe_id,
> +						   input->queue_id, input->vmid);
> +		if (r)
> +			return mes_v13_0_reset_pipe_mmio(mes, input->queue_type,
> +							 input->me_id, input->pipe_id,
> +							 input->queue_id, input->vmid,
> +							 input->is_kq);
> +		return 0;
> +	}

[Severity: Low]
Can mes_v13_0_reset_gfx_pipe_mmio() ever be reached?

gfx_v13_0_sw_init() hardcodes adev->gfx.me.use_mmio_for_reset =3D false,
never sets AMDGPU_RESET_TYPE_PER_PIPE, and gfx_v13_0_gfx_funcs omits
.detect_hung_queue, so mes_userq_reset() can never enter
amdgpu_gfx_reset_mes_gfx() with use_mmio =3D true.  That leaves
mes_v13_0_reset_gfx_pipe_mmio() unreachable dead code and prevents
wedged GFX user queues from using the MMIO/pipe recovery path.

[ ... ]

> @@ -886,7 +1051,7 @@ static int mes_v13_0_reset_hw_queue(struct amdgpu_me=
s *mes,
>  		mes_reset_queue_pkt.doorbell_offset =3D input->doorbell_offset;
>  	}
> =20
> -	if (input->is_kq)
> +	if (input->is_kq && mes->adev->enable_uni_mes)
>  		pipe =3D AMDGPU_MES_KIQ_PIPE;
>  	else
>  		pipe =3D AMDGPU_MES_SCHED_PIPE;

[Severity: Low]
Under unified MES, should non-MES kernel queue resets target
AMDGPU_MES_SCHED_PIPE instead of AMDGPU_MES_KIQ_PIPE?

mes_v13_0_suspend_gang(), mes_v13_0_resume_gang(), and
mes_v13_0_detect_and_reset_hung_queues() unconditionally submit to
AMDGPU_MES_SCHED_PIPE, which cannot track kernel queues mapped or reset
on AMDGPU_MES_KIQ_PIPE once unified MES is enabled on GFX13.  Commit
5ec4cc917083 ("drm/amdgpu/mes_v12_0: use mes schedule pipe for legacy
queues on unified MES") fixed the same mismatch on MES12 by routing
kernel queue map, unmap, and reset commands to AMDGPU_MES_SCHED_PIPE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182717.1352=
001-1-alexander.deucher@amd.com?part=3D1
