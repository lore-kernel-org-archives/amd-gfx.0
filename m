Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223FF606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 07:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxLtRSRU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADCCB10E3CE;
	Fri, 25 Dec 2026 07:16:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AAB610E3CE
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 07:16:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CB9DA6011B;
 Fri, 25 Dec 2026 07:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715311F000D9;
 Fri, 25 Dec 2026 07:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798182992;
 bh=7QvCU/Z74K6TKMVqHM8U42B4nJVPf0yUdybPdHBHtCc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LxLtRSRUMPGY0/IWIvxnlgIieMLieLQn0JGn1GV2QVgJUJ/uwovOh/OgIKkXfW7x2
 TTzbDLN4uc/n7Jc3B41oQ4GKoa8iEMJ6Gr0Y+HDojAbrXVKp+vxM/quyR9tgRmeeM/
 cIoH2hnFsYAQc3vg3q0Y7LvXyWIKejjLWHkPBrRULb/vo4ChuDePg7EYs6VcLbeTc8
 582pgxMAVt4EuJhS2E9PlHy/0IrY7T/27Rk6RPdED1ewQe2BbAH3OjC4FqRgdbqbir
 dOgZHZB5Dd7QFymv4p5NwzDi+aLA+Hklql47mNH7YAcUgVERyql73jk1n/ts1l6raF
 zzSeKUf77PM6A==
Message-ID: <sashiko-outbox-287968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: force complete fences of rings that are
 not ready on reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261225065622.1849549-2-Jesse.Zhang@amd.com>
References: <20261225065622.1849549-1-Jesse.Zhang@amd.com>
 <20261225065622.1849549-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 07:16:32 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: unstopped scheduler rings race with reset
  force-completion
- [Low] drm/amdgpu: missing Fixes trailer for pre-ASIC reset regression
--

commit 90b9331ad8b2e07d4dfd318904b40c03baf3161d
Author: Jesse Zhang <Jesse.Zhang@amd.com>

> drm/amdgpu: force complete fences of rings that are not ready on reset
>
> A failed per queue reset or ring test clears sched.ready, so
> amdgpu_device_pre_asic_reset() skips force completing that ring and its
> stale fences survive the ASIC reset. After resume the SDMA pipeline
> sync polls for a sync_seq that is never written, the IB test fails,
> and on the retried reset amdgpu_fence_emit() waits forever on the old
> fence in the slot, hanging the reset worker:
>
>   amdgpu: Ring sdma0 reset failed
>   amdgpu: IB test failed on sdma0 (-110).
>   amdgpu: MODE1 reset
>   (reset worker stuck in amdgpu_fence_emit -> dma_fence_wait)
>
> Force complete every scheduler ring with an initialized fence driver,
> regardless of sched.ready.
>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Huazeng.Li@amd.com
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

[Severity: Low]
This fixes a regression from commit a6149f039369 ("drm/sched: Convert
drm scheduler to use a work queue rather than kthread"), which changed
drm_sched_wqueue_ready() to return sched->ready instead of checking
whether the scheduler was initialized.  Should this include:

  Fixes: a6149f039369 ("drm/sched: Convert drm scheduler to use a work queu=
e rather than kthread")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 4b0c18c25d05d..aa34551cde33b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -5228,7 +5228,11 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_dev=
ice *adev,
>  	for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
>  		struct amdgpu_ring *ring =3D adev->rings[i];
> =20
> -		if (!amdgpu_ring_sched_ready(ring))
> +		/*
> +		 * Include rings whose sched.ready was cleared by a failed
> +		 * reset or ring test, or their stale fences survive the reset.
> +		 */
> +		if (!ring || ring->no_scheduler || !ring->fence_drv.initialized)
>  			continue;
> =20
>  		/* after all hw jobs are reset, hw fence is meaningless, so force_comp=
letion */

[Severity: Medium]
Can amdgpu_fence_driver_force_completion() now race with an unstopped
DRM scheduler workqueue on rings where ring->sched.ready is false?

amdgpu_device_halt_activities() still skips drm_sched_wqueue_stop()
when ring->sched.ready is false.  If amdgpu_ib_ring_tests() from
delayed_init_work clears sched.ready without stopping the scheduler,
bound entities still submit because workers only check pause_submit:

CPU0 (reset)                      CPU1 (work_run_job)
amdgpu_device_halt_activities()
  !amdgpu_ring_sched_ready(ring)
  (skips drm_sched_wqueue_stop)
                                  amdgpu_ib_schedule()
                                    amdgpu_fence_emit()
                                      seq =3D ++drv->sync_seq
                                      pm_runtime_get_noresume()
amdgpu_device_pre_asic_reset()
  amdgpu_fence_driver_force_completion()
    advances last_seq past seq
    (fences[slot] is still NULL)
                                      rcu_assign_pointer(*ptr, fence)
                                        <-- fence stranded unsignaled

That leaks the dma_fence and pm_runtime references and leaves an
unsignaled fence in fences[] that can hang a later wrap-around
dma_fence_wait().

Force-signaling pending fences on an unstopped scheduler also wakes
drm_sched_free_job_work() -> drm_sched_run_job_work() during IP
suspend and reset, which can submit concurrently with post-reset
amdgpu_ib_ring_tests() once IP resume sets sched.ready back to true.

Should amdgpu_device_halt_activities() and amdgpu_device_sched_resume()
also gate on initialized schedulers (for example checking !ring ||
ring->no_scheduler || !ring->sched.ops) rather than sched.ready?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225065622.1849=
549-1-Jesse.Zhang@amd.com?part=3D2
