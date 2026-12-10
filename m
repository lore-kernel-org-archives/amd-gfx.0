Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479BA606A335
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mb36fCLl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E125E112E09;
	Thu, 10 Dec 2026 19:43:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6ADFB10E542
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:43:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25FCD44F0F;
 Thu, 10 Dec 2026 19:43:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAC061F0092B;
 Thu, 10 Dec 2026 19:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796931798;
 bh=n+dU7paFaIAZbUIuDc3ggtqZevMMYQFysYbol9ZDibc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mb36fCLlc96RGLxV/MuQkXXOUSI9e/N7kSD6rmOKGK9942eFL9djKuW7AhGl2GXzt
 orfbtSUZhICSmPblqOy9I9Nx/nOSYQxIBARFuzgXb1QRrwbh3DjcJ80upSDsujNY7k
 cdQQ8CpwikwLMElB4gHyH9UFMWSWONAHJzPtPwDQXTmxj7OgSdrA2PgY+wU2u61D+c
 5WPiGuQr2fJAvX070lSzYPMfOMfMB3h1RuWC8ZXuMOicksC994GIWqWlDN698XV/2X
 3xyipYaIvlcX6HkX29PnOcowBBH5xKVmYleprMaevpIqOyE7io8Hk6hnmDEr0q6S76
 F4+OI8CV/x4PQ==
Message-ID: <sashiko-outbox-261948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210192156.2354487-8-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:43:17 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amdgpu: missing HDP flush for VRAM-backed NVE context BO
- [Medium] drm/amdgpu: leak BOs, rings, and firmware on
  nve_v0_5_sw_init() error
- [Medium] drm/amdgpu: leak adev->nve.fw if probe fails before
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE reset paths race with direct IB tests and
  sched wqueue
- [Medium] drm/amdgpu: stale NVE pg.slices mask across non-S0ix resume
- [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock
  in SR-IOV
--

commit 74848aebe89998407234a7834177671fd4b44cc0
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit maps NVE_HWID in IP discovery, counts NVE instances during
register base initialization, and registers the NVE v0.5.0 and v0.5.1 IP
blocks when detected.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 495a4e966d229..8122716351f3d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

> @@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks(s=
truct amdgpu_device *adev)
>  	return 0;
>  }
> =20
> +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *adev)
> +{
> +	u32 ver =3D amdgpu_ip_version(adev, NVE_HWIP, 0);
> +
> +	switch (ver) {
> +	case IP_VERSION(0, 5, 0):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
> +		break;
> +	case IP_VERSION(0, 5, 1):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
> +		break;

[Severity: High]
Does wiring in NVE v0.5 miss an HDP flush after CPU writes to the
VRAM-backed context.vcpu_bo?

amdgpu_nve_sw_init() allocates context.vcpu_bo with
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, placing the scheduler
command ring, completion fence, and per-queue ring_ctx in VRAM behind
HDP on discrete GPUs and passthrough APUs.  nve_submit_cmd() writes
scheduler commands into context.vcpu_bo and immediately writes
mmNVE_SCHED_CMDQ_WPTR, and nve_v0_5_ring_set_wptr() writes ring_ctx->wptr
and immediately rings mmNVE_SCHED_DOORBELL_SET without mb() and
amdgpu_device_flush_hdp(adev, NULL).

nve_init_cmd_queue() and nve_v0_5_reset_queue() have the same gap.
Without an HDP flush (or allocating context.vcpu_bo in GTT), NVE firmware
can read stale command descriptors or ring_ctx->wptr values, causing
init/reset failures or timed-out media jobs.

[Severity: Medium]
Can nve_v0_5_sw_init() leak pinned kernel BOs, initialized rings, and
adev->nve.fw on an error path?

For each instance, nve_v0_5_sw_init() calls amdgpu_nve_sw_init() (which
allocates context.vcpu_bo, post_load_mem.vcpu_bo, and optional fw_log
bounce buffers) and then loops over active queues calling
amdgpu_ring_init().  If amdgpu_ring_init() fails, or amdgpu_nve_sw_init()
fails on a later instance, nve_v0_5_sw_init() returns immediately without
unwinding earlier rings, instances, or amdgpu_nve_pg_fini().

Because amdgpu_device_ip_init() only sets status.sw after sw_init()
returns 0, amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() during
teardown, leaving pinned kernel BOs alive when GMC tears down TTM.

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with direct
IB tests and scheduler parking in amdgpu_debugfs_test_ib_show()?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem while parking
schedulers and running amdgpu_ib_ring_tests(), whereas
amdgpu_job_timedout() -> amdgpu_nve_ring_reset() does not take
reset_domain->sem.  nve_v0_5_reset_instance() sets vinst->gated without
smp_mb(), without draining vinst->submit_cnt[], and without updating
vinst->cur_state to AMD_PG_STATE_GATE before powering off NVE and running
nve_v0_5_cold_init():

CPU0 (amdgpu_job_timedout)          CPU1 (amdgpu_debugfs_test_ib_show)
                                    down_write_killable(&reset_domain->sem)
                                    amdgpu_ib_ring_tests()
                                      amdgpu_nve_ring_begin_use()
                                        atomic_inc(&vinst->submit_cnt[q])
                                        /* !gated && queues_up */
nve_v0_5_reset_instance()
  WRITE_ONCE(vinst->gated, true)
  amdgpu_nve_pg_power_switch_off()
  nve_v0_5_cold_init()              nve_v0_5_ring_set_wptr()
    /* zeroes context BO */           /* cur_state is still UNGATE */
                                      nve_v0_5_ring_doorbell() <-- NVE off

This lets an in-flight direct IB corrupt the ring or context BO during
cold_init() and ring the MMIO doorbell while NVE is powered off.

nve_v0_5_reset_instance() also clears vinst->gated before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(),
allowing concurrent direct IB tests to write the ring during validation
or have newly emitted fences force-completed.  nve_v0_5_reset_queue()
similarly resets the queue and reinitializes ring_ctx without holding
reset_domain->sem or draining submit_cnt[q].  Finally, because
drm_sched_wqueue_stop() and drm_sched_wqueue_start() are not refcounted,
either path can unpark NVE schedulers while the other is mid-reset or
running IB tests.

[Severity: Medium]
Can adev->nve.pg.slices stay stale across a non-S0ix resume and prevent
NVE slices from powering back on?

If adev->nve.set_power() fails during GPU reset or S3/S4 suspend,
amdgpu_nve_pg_power_switch_off() restores the non-zero pg->slices mask,
and nve_v0_5_suspend() logs a warning and returns 0 so reset or suspend
can continue.  After ASIC reset or power-down, smu_resume() resets
smu->nve_slices.on to 0 when !adev->in_s0ix, but nve_v0_5_resume() never
clears adev->nve.pg.slices.

When nve_v0_5_hw_init() calls amdgpu_nve_pg_power_switch_on(),
slices & ~pg->slices evaluates to 0 and skips powering on NVE, leaving
the slices powered off when nve_v0_5_start_boot_sequence() accesses NVE
registers and invokes nve_psp_post_load().

[Severity: Medium]
Can nve_v0_5_ring_doorbell() sleep while holding vinst->doorbell_lock on
an SR-IOV VF?

amdgpu_discovery_set_nve_ip_blocks() registers NVE v0.5 unconditionally
without excluding SR-IOV VFs.  Under amdgpu_sriov_runtime(adev),
nve_v0_5_ring_doorbell() calls RREG32_SOC15_OFFSET() and
WREG32_SOC15_OFFSET() without AMDGPU_REGS_NO_KIQ while holding
spin_lock_irqsave(&vinst->doorbell_lock, flags):

  nve_v0_5_ring_doorbell() -> amdgpu_device_rreg()/wreg() ->
  amdgpu_kiq_rreg()/wreg() -> amdgpu_mes_rreg()/wreg() ->
  mutex_lock(&mes->mutex_hidden)

The legacy non-MES KIQ path also calls might_sleep() and msleep().  This
triggers sleeping-in-atomic bugs or deadlocks with IRQs disabled on every
NVE submission in SR-IOV runtime; since callers already run in process
context, using a mutex for doorbell_lock (or skipping NVE v0.5 on SR-IOV
VFs if unsupported) avoids the issue.

[ ... ]

> @@ -4162,6 +4200,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_d=
evice *adev)
>  	r =3D amdgpu_discovery_set_ualink_ip_blocks(adev);
>  	if (r)
>  		return r;
> +
> +	r =3D amdgpu_discovery_set_nve_ip_blocks(adev);
> +	if (r)
> +		return r;
> +
>  	return 0;
>  }

[Severity: Medium]
Does registering the NVE IP block leak adev->nve.fw if probe fails before
nve_v0_5_sw_init() succeeds?

nve_v0_5_early_init() loads adev->nve.fw via amdgpu_ucode_request()
(non-devm request_firmware()), and the only release call is in
amdgpu_nve_sw_fini().  Because NVE is registered last in adev->ip_blocks[],
if any earlier IP block fails early_init() or sw_init(), or any probe step
before nve_v0_5_sw_init() fails, status.sw remains false.

nve_v0_5_ip_funcs defines no early_fini callback and
amdgpu_device_ip_fini() skips sw_fini() when status.sw is false, so
adev->nve.fw is never released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192156.2354=
487-1-ruijing.dong@amd.com?part=3D7
