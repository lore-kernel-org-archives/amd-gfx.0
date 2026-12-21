Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E9E606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 09:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvmMzbUF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F339E10E233;
	Mon, 21 Dec 2026 09:08:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C3C610E233
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 09:08:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 76CE860E32;
 Mon, 21 Dec 2026 09:08:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5B51F000DA;
 Mon, 21 Dec 2026 09:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797844099;
 bh=pj3VkZiokvAtgOrXJrzU1HkQf7ZwT50BQu3aru+JPoQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SvmMzbUFiIgf7PN8Bxe8jJKC/j3igXZC6S4kUxL1Cxe/1Ef/YV+xAXv7faLtLv+Hg
 SvBjyGqTDK7gNRyedlKNDdTHa3N0zQjW7GRVUzbfLNgaMhcl1sJFYYUZaZcvCn23RP
 iys2zvt7MvSkTXq7cYMNIxmPm01ddutTaS4yZdvKoyzpdUjdfNzpsfg3trwqdSrgVc
 SzpZl0pijDX3YWZxYIOUElz0Szsz7GkiYOhEUpCWndy+cLQtMMmW0lHFEC8Ki5ZKAx
 CqyRMkPDC5Te0H6vhTXEUbV/YdoDLb6J0QNQhj8YikCf4JkO8y+xNsjJtzJ1S5xbyE
 XYU8ZPBFS6q1g==
Message-ID: <sashiko-outbox-281309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/amdgpu: re-run the jobs of collateral rings in
 a multi-ring reset
To: "Craig Andrews" <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261221060209.195066-3-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-3-candrews@integralblue.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:08:18 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amdgpu: collateral ring replay runs against wiped GFX and
  GDS state
- [High] drm/amdgpu: re-emitting mid-flight collateral jobs causes data
  corruption
- [Medium] drm/amdgpu: multi-ring soft reset splits and re-emits gang
  partner jobs
- [Medium] drm/amdgpu: NULL collateral guilty_fence clears
  ring->guilty_fence guard
- [Medium] drm/amdgpu: drm_sched_resume_timeout() races with
  drm_sched_fault() IRQ
- [Low] drm/amdgpu: false full GPU reset resubmit claim in comment and
  commit log
- [Low] drm/amdgpu: missing Fixes trailer for commit 1fc76380c6ce
- [Low] drm/amdgpu: drm_sched_resume_timeout() arms work_tdr for
  disabled timeout
--

commit 8f49ab3cf9c0866a00538f2f5eb3ed88e4888f5e
Author: Craig Andrews <candrews@integralblue.com>

> drm/amdgpu: re-run the jobs of collateral rings in a multi-ring reset
>
> amdgpu_multi_ring_reset_helper_begin() treats the first unsignaled job
> of every affected ring as guilty, not only the job that timed out. After
> the reset, that job gets -ETIME, the other jobs of its context get
> -ECANCELED and their IBs are skipped. The next submission of each of
> those contexts fails, and userspace sees a lost context.
>
> On gfx8 the IP block soft reset covers the gfx ring and all compute
> rings. When one process runs a compute dispatch longer than
> lockup_timeout, every other process that has work on any GFX or compute
> ring at that moment loses its context. Reproduced on an RX 580 with a
> VA-API transcode (radeonsi uses a compute ring for it) and a long Vulkan
> compute dispatch from another process: the transcode is killed with
>
>   amdgpu: The CS has cancelled because the context is lost. This context =
is innocent.
>
> The helpers already support a collateral ring: with a NULL guilty fence,
> amdgpu_ring_backup_unprocessed_commands() backs up all unsignaled jobs
> and amdgpu_ring_set_fence_errors_and_reemit() re-emits them without an
> error. Use that for every ring except the one that timed out. This
> matches a full GPU reset, which resubmits the innocent jobs. A job that
> was running is restarted from its beginning; if it was the real cause of
> the hang, it times out again and is then the guilty job.
>
> Because the job that was running on a collateral ring now runs again
> instead of being skipped, its ring's timeout must start over too.
> Before, the skipped job signaled at once and the scheduler re-armed the
> timeout for the next job. Now the re-emitted job would be judged by the
> time it spent before the reset, and its timeout could fire right after
> it. Give the other rings a full timeout when their scheduler is started
> again; the scheduler re-arms the timeout of the guilty ring itself.
>
> Signed-off-by: Craig Andrews <candrews@integralblue.com>

[Severity: Low]
This looks like a bug fix for collateral ring handling during IP block soft
reset.  Should this include:

  Fixes: 1fc76380c6ce ("drm/amdgpu: Add IP block soft reset as a GPU recove=
ry method")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index e5ecf0c0d5387..538c6a7f41596 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -1023,14 +1023,13 @@ void amdgpu_multi_ring_reset_helper_begin(const u=
32 ring_type_mask,
>  			continue;
> =20
>  		/*
> -		 * Find guilty fences, ie. the fences that didn't signal
> -		 * on each ring. At this point there is no way to know
> -		 * which one is really responsible for the hang, and no
> -		 * way to save any of them, so we treat all of them as guilty.
> +		 * Only the job that timed out is guilty. The other rings
> +		 * are collateral: their unfinished jobs are backed up and
> +		 * re-emitted from the start, like a full GPU reset
> +		 * resubmits innocent jobs. If one of them was the real
> +		 * cause, it hangs again and is caught by its own timeout.
>  		 */

[Severity: Low]
Does a full GPU reset actually resubmit innocent jobs?

Commit 6868a2c46560 ("drm/amdgpu: stop resubmitting jobs for GPU reset v2")
removed job resubmission on full GPU reset.  amdgpu_device_pre_asic_reset()
now calls amdgpu_fence_driver_force_completion() on every ready ring,
marking non-timed-out unsignaled fences with -ECANCELED rather than
resubmitting them.  Both this comment and the commit message make the same
inaccurate claim.

> -		ring_guilty_fence =3D
> -			ring =3D=3D guilty_ring ? guilty_fence :
> -			amdgpu_ring_find_guilty_fence(ring);
> +		ring_guilty_fence =3D ring =3D=3D guilty_ring ? guilty_fence : NULL;

[Severity: High]
Can re-emitting collateral ring commands verbatim run against wiped GFX
context and GDS/GWS/OA state?

On GFX6/7/8, soft_reset() calls resume() -> hw_init(), which runs
PACKET3_CLEAR_STATE and re-initializes CE_PARTITION_BASE in
gfx_v8_0_cp_gfx_start(), and zeroes all user VMID GDS/GWS/OA registers in
gfx_v8_0_init_gds_vmid().

For back-to-back submissions from the same context, ring->current_ctx
matches fence_ctx in amdgpu_ib_schedule(), so gfx_v8_ring_emit_cntxcntl()
omits the load_* and load_ce_ram bits from PACKET3_CONTEXT_CONTROL, and
ring->current_ctx is never invalidated on reset.  Likewise, a collateral
job that reused a VMID or whose hw_vm_fence already signaled has no
emit_gds_switch() packet in the backed-up stream.

Replaying those raw dwords verbatim leaves re-emitted and subsequent
same-context jobs running against cleared GFX registers, uninitialized CE
RAM, or zeroed GDS/GWS/OA allocations, causing rendering corruption, wrong
results, or secondary hangs.

[Severity: High]
Can restarting an already-executing collateral job from the beginning
silently corrupt user data?

Clearing COND_EXEC only prevents subsequent submissions from starting, and
the drain loop in amdgpu_multi_ring_reset_helper_begin() falls through
after adev->usec_timeout even if a collateral ring is still busy.  When
gfx_v8_0_soft_reset() deactivates active compute HQDs and asserts
GRBM_SOFT_RESET, that mid-flight job is aborted after partial writes to
VRAM or GTT may already have occurred.

With ring_guilty_fence set to NULL, amdgpu_ring_set_fence_errors_and_reemit=
()
re-emits the entire IB stream from the start and signals the fence with
status 0.  Non-idempotent work such as in-place read-modify-writes or
shader atomic accumulators then executes its mutations twice against
already-modified memory without reporting an error to userspace.

[Severity: Medium]
Does passing NULL for collateral rings split multi-ring gang submissions
and re-emit orphaned gang partners?

Userspace on bare-metal GFX6/7/8 ASICs can submit a gang via
amdgpu_cs_submit() whose jobs span multiple rings and synchronize
concurrently across them, each on its own entity fence context.  When one
gang member times out on guilty_ring and has its IBs replaced with NOPs,
amdgpu_ring_set_fence_errors_and_reemit() has no gang awareness when
guilty_fence is NULL and re-emits the partner on the collateral ring,
violating the never-resubmit-gangs invariant in amdgpu_job_run().

The orphaned partner can hang for another full lockup_timeout or run with
broken cross-ring state.  If the gang leader was on guilty_ring, its NOPped
fence also signals userspace's CS fence while the re-emitted partner is
still executing.

[Severity: Medium]
Can passing NULL for a collateral ring defeat the replay-loop guard in
amdgpu_ring_backup_unprocessed_commands()?

amdgpu_ring_backup_unprocessed_commands() checks
(guilty_fence && ring->guilty_fence =3D=3D guilty_fence) and then
unconditionally assigns ring->guilty_fence =3D guilty_fence.  If Ring A tim=
es
out on fence F1, gets ring_A->guilty_fence =3D F1, and F1 still fails to
signal outside its skipped IB range, a timeout on Ring B before Ring A
times out again processes Ring A with guilty_fence =3D=3D NULL, overwriting
ring_A->guilty_fence with NULL and backing up F1 again.

When F1 later times out on Ring A a second time, ring_A->guilty_fence no
longer matches F1, so the replay-loop guard does not trigger and F1 is
replayed again instead of breaking the loop.

[ ... ]

> @@ -1109,6 +1108,16 @@ int amdgpu_multi_ring_reset_helper_end(const u32 r=
ing_type_mask,
>  			continue;
> =20
>  		drm_sched_wqueue_start(&ring->sched);
> +
> +		/*
> +		 * The jobs of the other rings were re-emitted and start over,
> +		 * so give them a full timeout. Otherwise a job that was running
> +		 * before the reset is judged by the time it already spent, and
> +		 * its timeout can fire right after this reset. The scheduler
> +		 * re-arms the timeout of the guilty ring itself.
> +		 */
> +		if (ring !=3D guilty_ring)
> +			drm_sched_resume_timeout(&ring->sched, ring->sched.timeout);

[Severity: Medium]
Can drm_sched_resume_timeout() here overwrite an immediate fault recovery
queued by a GFX fault IRQ?

kworker (reset_domain->wq)         <hardirq> (gfx_v8_0_fault)
amdgpu_multi_ring_reset_helper_end()
  amdgpu_ring_reset_helper_end()
    amdgpu_ring_commit(ring)
  ...
  drm_sched_wqueue_start()
                                   drm_sched_fault(&ring->sched)
                                     mod_delayed_work(..., 0)
  drm_sched_resume_timeout()
    mod_delayed_work(..., timeout) <-- clobbers delay=3D0 work

Because sched->timeout_wq is the single-threaded adev->reset_domain->wq
currently running this reset, the delay=3D0 work_tdr queued by
gfx_v8_0_fault() stays pending on the worklist.  When
drm_sched_resume_timeout() then calls mod_delayed_work(),
work_grab_pending() steals that pending item and replaces it with a
ring->sched.timeout delay, stalling fault recovery.  Re-arming collateral
timeouts before re-emitting commands and starting the scheduler workqueues
avoids this race.

[Severity: Low]
Can this arm work_tdr on a collateral ring whose lockup timeout is
disabled?

amdgpu_device_get_job_timeout_settings() accepts per-queue-type
lockup_timeout values and sets sched->timeout to MAX_SCHEDULE_TIMEOUT for
negative entries (for example, amdgpu.lockup_timeout=3D10000,-1 disables
compute timeouts while keeping GFX timeouts enabled).  Unlike
drm_sched_start_timeout(), drm_sched_resume_timeout() does not check
remaining !=3D MAX_SCHEDULE_TIMEOUT before calling mod_delayed_work(), and
calc_wheel_index() clamps MAX_SCHEDULE_TIMEOUT to the finite
WHEEL_TIMEOUT_MAX.

This queues work_tdr into the timer wheel for a ring with timeouts disabled
and can trigger a spurious timeout on a long-running job.  Guarding the
call with ring->sched.timeout !=3D MAX_SCHEDULE_TIMEOUT prevents this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221060209.1950=
66-1-candrews@integralblue.com?part=3D2
