Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144AE606A686
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nx6evG3v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A838410EC05;
	Mon, 14 Dec 2026 16:47:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EA4E10EC05
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:47:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB3CC403F3;
 Mon, 14 Dec 2026 16:47:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD091F01564;
 Mon, 14 Dec 2026 16:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797266863;
 bh=Z1PsiLMeuIvSfhXpPSP+1gRhApc/ftAByYVbqQU4Q4Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Nx6evG3vjEw6OL8Kv1CjtOzy71gh5zyVpq/tB4U+xhGHr68YgFD6YQ2P2JU6n6HcG
 2/Iq+2fOUeMXRK9oH0SJ30hZXfIDNphu7bu9PBv3Y86Ai4GxvQJvXCS6VHaYBITQhf
 nryTkr32NmdyWVjfGOT4Ok95xPUPYKydz3MLbBFPY84ju0qlysfOVy1wG4t0fVwuTK
 dqyILnWmya02lrrXPRMmEaMTrEzRYLHte9e8Bz/eoE24E66TsPsTTsH65LaKDJ/6Ax
 qWh3W0DnKyQruduNzU5Ez9ZdDhhIJRiJPk2zNGv/mT7BsrUltOMCbloL/JsLbbM3bK
 k90QY8Gzdl1jg==
Message-ID: <sashiko-outbox-269047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214162845.961970-8-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:47:43 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 07f5c9481989ab137fd9a0ee6b2526ee3673dbba
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit adds NVE_HWID to IP discovery, counts NVE instances, and
registers the NVE v0.5 IP blocks in amdgpu_discovery_set_nve_ip_blocks().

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
Can wiring the NVE v0.5 IP blocks expose NVE reset paths to races with
direct IB tests from debugfs and concurrent scheduler unparking?

Neither amdgpu_job_timedout() nor nve_v0_5_reset_instance() holds
adev->reset_domain->sem, which amdgpu_debugfs_test_ib_show() uses to
serialize direct IB tests and drm_sched_wqueue_stop()/start().  In
nve_v0_5_reset_instance(), setting vinst->gated lacks an smp_mb(), never
drains vinst->submit_cnt[], and leaves vinst->cur_state at
AMD_PG_STATE_UNGATE across power-off and cold init:

CPU0                                CPU1
amdgpu_job_timedout()               amdgpu_debugfs_test_ib_show()
  nve_v0_5_reset_instance()           down_write(&reset_domain->sem)
    drm_sched_wqueue_stop(...)        drm_sched_wqueue_stop(...)
                                      amdgpu_ib_ring_tests()
                                        amdgpu_nve_ring_begin_use()
                                          atomic_inc(&submit_cnt[q])
                                          !gated -> bypasses reset_mutex
    mutex_lock(&vinst->reset_mutex)
    WRITE_ONCE(vinst->gated, true)
    amdgpu_nve_pg_power_switch_off()
    nve_v0_5_cold_init()
                                        nve_v0_5_ring_set_wptr()
                                          cur_state =3D=3D AMD_PG_STATE_UNG=
ATE
                                          nve_v0_5_ring_doorbell()
                                            <-- MMIO while powered off

An in-flight IB test can corrupt ring and context state during
nve_v0_5_cold_init() and ring the MMIO doorbell while NVE slices are
powered off.

nve_v0_5_reset_queue() similarly calls nve_reset_engine() before clearing
BIT(q) in vinst->queues_up and never drains vinst->submit_cnt[q] before
removing the queue and reinitializing ring_ctx.  Both reset paths also
reopen the lockless fast path before amdgpu_fence_driver_force_completion()
and nve_v0_5_validate_queue(), allowing concurrent direct IBs to collide
with validation or have their fences force-completed.  Finally, without
adev->reset_domain->sem, amdgpu_debugfs_test_ib_show() can unpark NVE
schedulers mid-reset or after a failed instance reset meant to leave them
stopped.

[Severity: Medium]
Can registering the NVE v0.5 IP blocks without checking
!amdgpu_sriov_vf(adev) cause nve_v0_5_ring_doorbell() to sleep under
vinst->doorbell_lock on an SR-IOV VF?

nve_v0_5_ring_doorbell() holds spin_lock_irqsave(&vinst->doorbell_lock,
flags) across RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET(), which pass
acc_flags =3D 0 without AMDGPU_REGS_NO_KIQ.  Once an SR-IOV VF enters runti=
me
(such as when delayed_init_work runs amdgpu_ib_ring_tests() during probe),
the call chain amdgpu_device_rreg() -> amdgpu_kiq_rreg() either calls
amdgpu_mes_rreg() (acquiring the sleeping mes->mutex_hidden) or calls
might_sleep() / msleep() on the legacy KIQ path, triggering a sleeping in
atomic context bug with IRQs disabled.

Converting vinst->doorbell_lock to a mutex or gating NVE v0.5 registration
on !amdgpu_sriov_vf(adev) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162845.9619=
70-1-ruijing.dong@amd.com?part=3D7
