Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B6606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QI37aeyS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1505A10E7CE;
	Thu, 10 Dec 2026 04:48:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3485F10E695
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:48:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33E0B61213;
 Thu, 10 Dec 2026 04:48:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2941F0092B;
 Thu, 10 Dec 2026 04:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878118;
 bh=j2LmXhJF4iP7roTKm/kRn9bcoyX0tVH7PTTzs0uDvIw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QI37aeySyIkeuZG2XXT5nF9IOdCv5F8rd3I9P22qTfROwI6oiRkkPDAZ6gBHc0qa3
 HDFmO69n21qVtq/PzPQZ+D9U0m0PULK4ebrDNxZyAy8um4vqDdlXKyh3S+L1D7HIPF
 RBK/nsFa2f+zn9E/MdYwYcvBW2bCetxuMq9N/Ls1T6YxMkqzv7u6Vhv6oxZpEWEI3h
 ZXRN3hHbQTa6AFCDBV2VGs7inkmxjOCcjP0f0F3RwYa6p9StFadCNLEsQEPugjf02i
 GgcLm8aK8rlPgqi8av/GGOemPael6BYGjqx3D/lf/OFFQJhT9350NBUACUkBVz5n9L
 DjlMj50PmjdxA==
Message-ID: <sashiko-outbox-260200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210042743.1253273-8-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:48:38 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: missing HDP flush for VRAM-backed NVE context BO
- [Medium] drm/amdgpu: leak BOs, rings, and firmware on
  nve_v0_5_sw_init() error
- [Medium] drm/amdgpu: leak adev->nve.fw if probe fails before
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE reset paths race with direct IB tests and
  sched wqueue
- [Medium] drm/amdgpu: amdgpu_nve_pg_power_switch_off() desyncs
  pg->slices on split failure
--

commit 5894cb0d827d60f3fe1b3180760ca1fd3c13767e
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit adds NVE hardware ID recognition and instance counting to IP
discovery, and registers the NVE v0.5 IP block when a supported version is
detected.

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
Once NVE v0.5 is wired in, can the firmware read stale command entries or
ring_ctx->wptr values from context.vcpu_bo because HDP is never flushed?

amdgpu_nve_sw_init() allocates context.vcpu_bo with AMDGPU_GEM_DOMAIN_VRAM |
AMDGPU_GEM_DOMAIN_GTT, placing it in VRAM behind PCIe BAR0 and HDP on
discrete GPUs (such as MP1 15.0.3) and passthrough APUs.  nve_submit_cmd()
and nve_v0_5_ring_set_wptr() write into context.vcpu_bo and immediately ring
mmNVE_SCHED_CMDQ_WPTR or mmNVE_SCHED_DOORBELL_SET without mb() and
amdgpu_device_flush_hdp(adev, NULL).

The same applies to nve_init_cmd_queue() before mmNVE_SCHED_CMDQ_ENABLE and
nve_v0_5_reset_queue() before nve_add_queue().  Note that
nve_v0_5_ring_emit_hdp_flush() only emits a GPU-side packet into the ring
buffer and does not flush the CPU write to ring_ctx->wptr before the doorbe=
ll
fires, which can cause init/reset failures or timed-out media jobs.

Either flush HDP with mb() and amdgpu_device_flush_hdp(adev, NULL) before
those MMIO writes, or allocate context.vcpu_bo in AMDGPU_GEM_DOMAIN_GTT if
supported by NVE firmware.

[Severity: Medium]
Does enabling nve_v0_5_sw_init() leak pinned kernel BOs, initialized rings,
and adev->nve.fw if amdgpu_ring_init() fails?

When amdgpu_ring_init() fails in nve_v0_5_sw_init() (or amdgpu_nve_sw_init()
fails on a subsequent instance), it returns directly without unwinding
previously initialized rings, calling amdgpu_nve_sw_fini(), or calling
amdgpu_nve_pg_fini().  Because amdgpu_device_ip_init() leaves status.sw fal=
se
on error, amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() and leaks
context.vcpu_bo, post_load_mem.vcpu_bo, the earlier rings, and adev->nve.fw.

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with
amdgpu_debugfs_test_ib_show() and corrupt NVE rings or ring a powered-off
doorbell?

CPU0 (amdgpu_job_timedout)            CPU1 (amdgpu_debugfs_test_ib_show)
nve_v0_5_reset_instance()             down_write_killable(&reset_domain->se=
m)
  drm_sched_wqueue_stop(...)          drm_sched_wqueue_stop(...)
  mutex_lock(&vinst->reset_mutex)     amdgpu_ib_ring_tests()
  WRITE_ONCE(vinst->gated, true)        amdgpu_nve_ring_begin_use()
                                          atomic_inc(&vinst->submit_cnt[q])
                                          /* fast path: skips reset_mutex */
  amdgpu_nve_pg_power_switch_off(...)
  nve_v0_5_cold_init()
                                        nve_v0_5_ring_set_wptr()
                                          /* cur_state still UNGATE */
                                          nve_v0_5_ring_doorbell() <-- off

Neither amdgpu_job_timedout() nor the NVE reset paths hold
adev->reset_domain->sem, so they run concurrently with direct IB tests.
nve_v0_5_reset_instance() sets vinst->gated without smp_mb(), draining
vinst->submit_cnt[], or setting cur_state to AMD_PG_STATE_GATE before
powering off NVE and running nve_v0_5_cold_init(), allowing an in-flight IB
test to corrupt ring_ctx and ring mmNVE_SCHED_DOORBELL_SET while NVE is off.

nve_v0_5_reset_instance() also clears vinst->gated before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(), letti=
ng
concurrent IB tests collide with validation or have their fences
force-completed.  nve_v0_5_reset_queue() similarly resets the queue and
ring_ctx without holding reset_domain->sem or draining submit_cnt[q].

Without reset_domain->sem, both paths also toggle the non-refcounted
sched->pause_submit via drm_sched_wqueue_stop() and drm_sched_wqueue_start(=
),
so either side can unpark NVE schedulers while the other is mid-reset or
running IB tests.

[Severity: Medium]
Can amdgpu_nve_pg_power_switch_off() leave adev->nve.pg.slices out of sync
with PMFW if a split power-off fails partway through?

On SMU 15.0.5, smu_v15_0_5_set_nve_slices() splits powering off
AMD_NVE_SLICE_ALL into two messages: first it powers off ENC and DEC and
clears them in smu->nve_slices.on, then it powers off AMD_NVE_SLICE_BASE.
If the second message fails, amdgpu_nve_pg_power_switch_off() unconditional=
ly
restores the full release mask into pg->slices, leaving ENC and DEC marked
on.

Subsequent amdgpu_nve_pg_power_switch_on() calls then compute
(slices & ~pg->slices) =3D=3D 0 and skip re-enabling ENC and DEC, causing m=
edia
jobs to hang until suspend or full GPU reset.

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
Does this leak adev->nve.fw if probe fails after nve_v0_5_early_init() but
before nve_v0_5_sw_init() succeeds?

amdgpu_nve_early_init() loads adev->nve.fw via amdgpu_ucode_request(), and
the only subsequent amdgpu_ucode_release(&adev->nve.fw) call is in
amdgpu_nve_sw_fini().  Because NVE is registered last, if any earlier IP
block fails early_init, sw_init, or hw_init, status.sw remains false for NVE
and amdgpu_device_ip_fini() skips nve_v0_5_sw_fini(), leaking the loaded
firmware image.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042743.1253=
273-1-ruijing.dong@amd.com?part=3D7
