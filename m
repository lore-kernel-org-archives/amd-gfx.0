Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7349606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTNakN7R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D72610E065;
	Sun, 13 Dec 2026 13:28:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B047010E065
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:28:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4326040ADD;
 Sun, 13 Dec 2026 13:28:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E291F01562;
 Sun, 13 Dec 2026 13:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168517;
 bh=klsGrjyKZi2hl6AWQ0GtBjWQ1xiU4LMTHvd4Q8Ba3UU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RTNakN7R/K8Q59RttpAoGUW12OP5VLgKen9qjD7882U6ofIPntT7GE9dgqLWvo+Al
 QRObOyw6XRAspXGZlHN3K48/9Ev6d6hbDVDV+mD9uTD332gTp+6dnzaR7i2NMsB6kv
 7IjMti1LEDdN/HXixuwVVrbqLETmeYJc2teZeE0gRgb2JgA5fBsV+cqAOiIumRDIj7
 oFlbHzxQFgWx4IOZ0BTtWDgE5PYhhNw90+FUiRL7u/L7z6gz09hgDQYAz3FJH5dXBa
 fk9TaVyVcjOojeTm2r0tDCxaIY6+lF30VR6/UubJQywA4/XYBiVhLQWXWLYg6RY33D
 hZbmWi+WmhsLQ==
Message-ID: <sashiko-outbox-266814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-8-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:28:36 +0000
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
- [Medium] drm/amdgpu: NVE reset paths race with debugfs IB test and
  sched wqueue
- [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock
  in SR-IOV
--

commit 6e4687d5b9a68795065b480899b6c44a6879f374
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit registers the NVE hardware ID in IP discovery, counts NVE
instances, and adds the NVE v0.5.0 or v0.5.1 IP block based on the discover=
ed
IP version.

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
Can the NVE reset paths activated here race with amdgpu_debugfs_test_ib_sho=
w()
and corrupt shared ring state or issue MMIO doorbell writes while NVE is
powered off?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem across
drm_sched_wqueue_stop(), amdgpu_ib_ring_tests(), and drm_sched_wqueue_start=
(),
but neither amdgpu_job_timedout() nor nve_v0_5_reset_instance() takes that
lock.

CPU0 (debugfs amdgpu_test_ib)      CPU1 (reset_domain->wq)
down_write(&reset_domain->sem)
amdgpu_ib_ring_tests()
  amdgpu_nve_ring_begin_use()
    atomic_inc(&submit_cnt[q])
    !gated && queues_up
                                   amdgpu_job_timedout()
                                     nve_v0_5_reset_instance()
                                       WRITE_ONCE(vinst->gated, true)
                                       amdgpu_nve_pg_power_switch_off()
                                       nve_v0_5_cold_init()
  ring->ring[] / ring_ctx writes   <-- races with cold_init()
  nve_v0_5_ring_set_wptr()
    cur_state =3D=3D UNGATE
    nve_v0_5_ring_doorbell()       <-- MMIO while NVE powered off

Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets vinst->gat=
ed
without smp_mb(), does not drain vinst->submit_cnt[], and leaves
vinst->cur_state at AMD_PG_STATE_UNGATE across power-off, so an in-flight
direct IB test can race with nve_v0_5_cold_init() and ring the doorbell.

nve_v0_5_reset_queue() similarly calls nve_reset_engine() before clearing
BIT(q) in vinst->queues_up and never drains vinst->submit_cnt[q] before
removing the queue and reinitializing ring_ctx.

Both reset paths also clear vinst->gated or restore vinst->queues_up before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(), letti=
ng
concurrent direct IBs collide with validation or get force-completed.

Without adev->reset_domain->sem, amdgpu_debugfs_test_ib_show() and NVE reset
can also toggle the non-refcounted sched->pause_submit flag under each othe=
r,
unparking schedulers mid-reset or while IB tests are still running.

[Severity: Medium]
Will registering the NVE v0.5 IP blocks without checking
!amdgpu_sriov_vf(adev) cause nve_v0_5_ring_doorbell() to sleep under
vinst->doorbell_lock on an SR-IOV VF?

nve_v0_5_ring_doorbell() calls RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSE=
T()
while holding spin_lock_irqsave(&vinst->doorbell_lock, flags).  Once
amdgpu_device_init() enters SR-IOV runtime and runs IB ring tests, those
accessors pass acc_flags =3D 0 and route through KIQ or MES:

nve_v0_5_ring_doorbell()
  RREG32_SOC15_OFFSET() / WREG32_SOC15_OFFSET()
    amdgpu_device_rreg() / amdgpu_device_wreg()
      amdgpu_kiq_rreg() / amdgpu_kiq_wreg()
        amdgpu_mes_rreg() / amdgpu_mes_wreg()
          mutex_lock(&mes->mutex_hidden)

The legacy KIQ path also calls might_sleep() and msleep(), so both paths
trigger scheduling-while-atomic bugs or deadlock with IRQs disabled.

Since all callers of nve_v0_5_ring_doorbell() run in process context, either
converting vinst->doorbell_lock to a mutex or skipping NVE block registrati=
on
when amdgpu_sriov_vf(adev) is true would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D7
