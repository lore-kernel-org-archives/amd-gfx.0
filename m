Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E9F606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeN7M7Bt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C507310E626;
	Sun, 13 Dec 2026 20:35:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5DDE10E626
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:35:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 013A04198E;
 Sun, 13 Dec 2026 20:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F131F00936;
 Sun, 13 Dec 2026 20:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194108;
 bh=+gUokWwHFPCI0D1aKuy3NNa7y73WnYiaasm88PmLOBw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YeN7M7BtKNLZzbmVmIvPTiIIdrWxjheso5/JLWOsd3Q5GuZzWKjR7wNLR7cqYPAJg
 PDWWadFsw+HTolDDQVOOXP6jjyvknsJqAogOSwX9jrbgWekS199d4P/vXPhyHYvtJ9
 NQfOzKrEVJeE2OgBnj9Y/7C0XZN7P3ylt+b0RTiCEM3RLioYELKfWqQLXTW2rOu1AV
 LdSwuC7w0tXYxOvl5w/Bnzg81xn1xSNRe7LWG4JgBfl54L3lzeASZ9UTLBAuSq03cq
 RB9ogpJh1eVpBuB6p1fVw/sKIpmViup2XdzU+vIlpbH4q/p93s0dL5HDVhSuT5xr7c
 yzCoxkA5Nhumw==
Message-ID: <sashiko-outbox-267220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-8-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:35:08 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: NVE reset paths race with debugfs IB tests and
  sched wqueue
- [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock
  on SR-IOV VF
--

commit 97523f3f7fcea342f1d2c2861f85f47e81d22d2a
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit registers NVE_HWID in IP discovery, counts NVE instances,
and adds the NVE v0.5 IP block for detected versions.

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

[Severity: Medium]
Once the NVE v0.5 IP blocks are wired in, can nve_v0_5_reset_instance()
and nve_v0_5_reset_queue() race with debugfs IB tests in
amdgpu_debugfs_test_ib_show()?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem while it
stops schedulers and runs amdgpu_ib_ring_tests(), but
amdgpu_job_timedout() -> amdgpu_nve_ring_reset() calls the NVE reset
paths without taking adev->reset_domain->sem:

CPU0 (amdgpu_job_timedout)        CPU1 (amdgpu_debugfs_test_ib_show)
--------------------------        ----------------------------------
                                  down_write_killable(&reset_domain->sem)
                                  drm_sched_wqueue_stop(&ring->sched)
                                  amdgpu_nve_ring_begin_use()
                                    atomic_inc(&submit_cnt[q])
                                    !gated && queues_up -> fast path
nve_v0_5_reset_instance()
  WRITE_ONCE(vinst->gated, true)
  amdgpu_nve_pg_power_switch_off()
  nve_v0_5_cold_init()
                                  nve_v0_5_ring_set_wptr()
                                    ring_ctx->wptr =3D ...  <-- corrupts ri=
ng
                                    cur_state =3D=3D AMD_PG_STATE_UNGATE
                                    nve_v0_5_ring_doorbell()  <-- NVE off

nve_v0_5_reset_instance() sets vinst->gated without smp_mb(), without
draining vinst->submit_cnt[], and without setting vinst->cur_state to
AMD_PG_STATE_GATE before powering NVE off and running
nve_v0_5_cold_init().  An in-flight IB test that already took the
lockless fast path in amdgpu_nve_ring_begin_use() can corrupt ring state
during cold init and issue MMIO doorbell writes while NVE is powered off.

Similarly, nve_v0_5_reset_queue() calls nve_reset_engine() before
clearing BIT(q) in vinst->queues_up and never drains vinst->submit_cnt[q]
before removing the queue and reinitializing ring_ctx.

Both reset paths also clear vinst->gated or restore BIT(q) in
vinst->queues_up before amdgpu_fence_driver_force_completion() and
nve_v0_5_validate_queue(), letting concurrent direct IB tests collide
with queue validation or have newly emitted fences force-completed.

Finally, because drm_sched_wqueue_stop() and drm_sched_wqueue_start()
toggle a non-refcounted pause flag without adev->reset_domain->sem
serialization, amdgpu_debugfs_test_ib_show() can unpark NVE schedulers
mid-reset or after a failed instance reset meant to leave them stopped.

[Severity: Medium]
Does registering these IP blocks without checking !amdgpu_sriov_vf(adev)
allow nve_v0_5_ring_doorbell() to sleep under vinst->doorbell_lock on an
SR-IOV VF?

nve_v0_5_ring_doorbell() holds spin_lock_irqsave(&vinst->doorbell_lock,
flags) across RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET(), which
pass acc_flags =3D 0 without AMDGPU_REGS_NO_KIQ.  Once amdgpu_device_init()
releases full GPU access to enter amdgpu_sriov_runtime(adev) and flushes
delayed_init_work for IB ring tests, those accesses take:

amdgpu_device_rreg() -> amdgpu_kiq_rreg() -> amdgpu_mes_rreg() ->
amdgpu_mes_lock()

That acquires mes->mutex_hidden (and the legacy KIQ path calls
might_sleep() and msleep()), causing scheduling while atomic or a
deadlock with IRQs disabled.  Converting vinst->doorbell_lock to a mutex
or gating NVE IP block registration on !amdgpu_sriov_vf(adev) would avoid
sleeping in atomic context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D7
