Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63026606A682
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 10:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzAZptuY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB67110E08A;
	Wed, 30 Dec 2026 10:02:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA1510E08A
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 10:02:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9FEB441791;
 Wed, 30 Dec 2026 10:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701B51F000D9;
 Wed, 30 Dec 2026 10:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798624956;
 bh=8kleX/kiolPBXG8HJWO5FbFZGb3yXYrGq3AKri5+Wj8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XzAZptuYyHlP9rgAHNrRv449dG9gWf0rfGlICPt7W5Z9C1gc3tBS1FTXB1N7vg2Vr
 qPR2ZvCLdu8N3bnCgIH2cNp3X2hu9iG6bGFK1DuZ5nblZSEVd6gnV+FixHD0ujwnJD
 o6dbYCM0/3bfuSdB6BhHniLAkXzsX9c0uwbOd52g0V/BL9KudDWMHFW7x12LiPVO8X
 5+RfHfUIYiLgnkceVu3UbO/R4dFKBQVswMjlkSVv0U1G3X+GVJbcKHqPIrFdPrG2Xe
 8ZCFkT5x3Jb5UPHhwStZ4WRH4grQVsw3zIWEVI4xAGhgdVztr6Kyp/Y8v8lvxZasoM
 YvU6KEJXezkVg==
Message-ID: <sashiko-outbox-292660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdkfd: Fix dqm deadlock in
 clean_process_queues_cpsch
To: "Amber Lin" <amber.lin@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261230095131.3790766-2-amber.lin@amd.com>
References: <20261230095131.3790766-1-amber.lin@amd.com>
 <20261230095131.3790766-2-amber.lin@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:02:36 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: ring->kfd.is_fault_clean never cleared after fault
  clean
- [High] drm/amdgpu: asymmetric is_fault_clean guard corrupts
  userq_sch_req_count
- [High] drm/amdgpu: remaining AB-BA deadlocks and lock inversion in
  enforce_isolation
- [High] drm/amdgpu: unsynchronized race on ring->kfd.is_fault_clean on
  shared ring
- [Medium] drm/amdgpu: 250 ms per-XCC msleep in wait_for_kfd() under
  dqm_lock
--

commit 209211d19fa11332eddb26487a05df70d48f4e3d
Author: Lin <yahuil@amd.com>

drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch

This commit adds a ring->kfd.is_fault_clean flag set in
gfx_v9_clean_shaders() so amdgpu_gfx_enforce_isolation_ring_begin_use()
skips calling amdgpu_gfx_kfd_sch_ctrl(adev, idx, false) during KFD
fault cleaning.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gfx.c
> index 225815e980985..1eeb924a865c6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
> @@ -2960,7 +2960,16 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(s=
truct amdgpu_ring *ring)
>  	}
>  	mutex_unlock(&adev->enforce_isolation_mutex);
> =20
> -	if (sched_work)
> +	/*
> +	 * When kfd.is_fault_clean is true, KFD is using compute ring to clean
> +	 * faults. If we call amdgpu_gfx_kfd_sch_ctrl with false at this
> +	 * condition, it can trigger a deadlock when amdgpu_gfx_kfd_sch_ctrl()
> +	 * performs halt_cpsch() where KFD tries to take dqm lock while it
> +	 * is held by the fault cleaner.
> +	 * Call amdgpu_gfx_kfd_sch_ctrl with false only when kfd.is_fault_clean
> +	 * is not true.
> +	 */
> +	if (sched_work && !ring->kfd.is_fault_clean)
>  		amdgpu_gfx_kfd_sch_ctrl(adev, idx, false);
>  }

[Severity: High]
Does skipping amdgpu_gfx_kfd_sch_ctrl(adev, idx, false) here unbalance
adev->gfx.userq_sch_req_count[idx]?

amdgpu_ring_commit() and amdgpu_ring_undo() still call
amdgpu_gfx_enforce_isolation_ring_end_use(), which invokes
amdgpu_gfx_kfd_sch_ctrl(adev, idx, true) without checking
ring->kfd.is_fault_clean.

When userq_sch_req_count[idx] is zero, that hits WARN_ON_ONCE and emits
an unratelimited dev_err() on every commit; when another ring on the same
partition is active, it steals that ring's reference and can resume KFD
while KGD work is still in flight.

[Severity: High]
Can placing the ring->kfd.is_fault_clean check only at the end of
amdgpu_gfx_enforce_isolation_ring_begin_use() still leave ABBA deadlocks
and a lockdep inversion on the fault-clean path?

clean_process_queues_cpsch() holds dqm_lock(dqm) and
down_read(&adev->reset_domain->sem) across hqd_gfx_clean_fault().  Before
reaching the new check, begin_use() calls
amdgpu_gfx_enforce_isolation_wait_for_kfd() and then locks
adev->enforce_isolation_mutex itself, while end_use() locks both
adev->enforce_isolation_mutex and adev->gfx.userq_sch_mutex.

CPU0                              CPU1
----                              ----
lock(&dqm->lock_hidden)
                                  lock(&adev->enforce_isolation_mutex)
lock(&adev->enforce_isolation_mutex)
                                  lock(&dqm->lock_hidden)

 *** DEADLOCK ***

CPU0: clean_process_queues_cpsch() -> ... ->
      amdgpu_gfx_enforce_isolation_ring_begin_use()
CPU1: amdgpu_gfx_enforce_isolation_handler() ->
      amdgpu_amdkfd_start_sched() -> unhalt_cpsch()

The same inversion exists between dqm->lock_hidden and
adev->gfx.userq_sch_mutex: end_use() takes userq_sch_mutex under
dqm_lock(dqm), while a normal submission in amdgpu_gfx_kfd_sch_ctrl()
holds userq_sch_mutex across cancel_delayed_work_sync() and
amdgpu_amdkfd_stop_sched() -> halt_cpsch() -> dqm_lock(dqm).

Acquiring userq_sch_mutex in end_use() while holding
down_read(&reset_domain->sem) also inverts the userq_sch_mutex ->
reset_domain->sem order established in amdgpu_lockdep_init().

[Severity: Medium]
Will KFD fault cleaning still stall in
amdgpu_gfx_enforce_isolation_wait_for_kfd() for 250 ms per XCC?

Because the ring->kfd.is_fault_clean check runs after wait_for_kfd(),
gfx_v9_clean_shaders() calls wait_for_kfd() on every XCC in xcc_mask
while holding dqm_lock(dqm) and down_read(&adev->reset_domain->sem).
kfd_compute_active() stays true after unmap_queues_cpsch(), and
wait_for_kfd() does not refresh enforce_isolation_jiffies[idx] before
msleep(GFX_SLICE_PERIOD_MS), so an 8-XCC SPX partition can sleep for up
to 2 seconds on the KFD interrupt_wq worker even though KFD queues are
already unmapped.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.h
> index 6224a9f94826a..58f8fd7b139d6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -297,6 +297,13 @@ struct amdgpu_ring_funcs {
>  	void (*emit_cleaner_shader)(struct amdgpu_ring *ring);
>  };
> =20
> +/*
> + * kfd_info - Holds information when KFD uses gfx ring to submit commands
> + */
> +struct kfd_info {
> +	bool is_fault_clean;
> +};
> +
>  /**
>   * amdgpu_ring - Holds ring information
>   */
> @@ -305,6 +312,7 @@ struct amdgpu_ring {
>  	const struct amdgpu_ring_funcs	*funcs;
>  	struct amdgpu_fence_driver	fence_drv;
>  	struct drm_gpu_scheduler	sched;
> +	struct kfd_info		kfd;

[Severity: High]
Is storing per-submission state on the shared struct amdgpu_ring safe
against concurrent drm_gpu_scheduler submissions?

gfx_v9_clean_shaders() submits to compute_ring[xcc_id * num_compute_rings],
which is a scheduler-managed ring used by normal DRM compute jobs.  The
KFD interrupt_wq worker writes ring->kfd.is_fault_clean without any ring
lock while work_run_job reads it concurrently:

CPU0 (interrupt_wq)               CPU1 (drm_gpu_scheduler)
gfx_v9_clean_shaders()
  ring->kfd.is_fault_clean =3D true
                                  amdgpu_job_run() -> ...
                                    ..._ring_begin_use()
                                      reads is_fault_clean =3D=3D true
                                      <-- skips KFD halt
  ring->kfd.is_fault_clean =3D false
                                    ..._ring_end_use()
                                      reads is_fault_clean =3D=3D false
                                      <-- unbalances refcount

Even if is_fault_clean were cleared after fault cleaning and checked in
end_use(), a concurrent DRM compute job can observe it as true and bypass
enforce_isolation, or see it change between begin_use() and end_use() and
corrupt userq_sch_req_count[idx].  Passing this state per submission
instead of on struct amdgpu_ring would avoid the race.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c b/drivers/gpu/drm/am=
d/amdgpu/gfx_v9_4_2.c
> index d3bcd3a3e94c9..e55b0d4367785 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
> @@ -766,6 +766,7 @@ static int gfx_v9_clean_shaders(struct amdgpu_device =
*adev, uint32_t xcc_mask)
>  			return r;
>  		}
>  		memset(wb_ib.ptr, 0, (1 + wb_size) * sizeof(uint32_t));
> +		ring->kfd.is_fault_clean =3D true;
> =20
>  		r =3D gfx_v9_4_2_run_shader(adev,
>  				ring,

[Severity: High]
Does anything ever clear ring->kfd.is_fault_clean back to false?

Neither gfx_v9_clean_shaders() nor anywhere else in the driver resets it.
After a single KFD GPU VM fault on an XCC, every subsequent normal
compute submission on that primary compute ring sees is_fault_clean as
true, permanently skipping KFD scheduler halting under enforce_isolation
and hitting the begin_use/end_use refcount imbalance on every commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230095131.3790=
766-1-amber.lin@amd.com?part=3D2
