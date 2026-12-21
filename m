Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31116606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 13:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/aFP6gM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5CBB10F65A;
	Mon, 21 Dec 2026 13:55:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0256510F65A
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 13:55:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2BE74106B;
 Mon, 21 Dec 2026 13:55:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DC11F000DA;
 Mon, 21 Dec 2026 13:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797861310;
 bh=er96PJZ8I9XzvvmDGTpFKWGAy7RLe7OULknGZzfzxjY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X/aFP6gMi65X3MtNMIVjkk2/mLp10+eOUX60vRUmVBlcMssr5JvQ+Pd4Z6ZnboYah
 RGx4Yg9QT/UWvVnzHb88Ag6zxc7gL3bzKViNw4ZZfRS8rkGYaEy8NtyPei0h0mmWEm
 PreEI1G0Y0sAfGhwpDBh9CkAH7IRhq8GPWrhIePlz6bKqbPLA9er0q7mq9FI2Hkvaa
 r+T89PouT+r7n7uRKAkwS8nGFDisbBw9EcmERknefCzksD+zf7AXPAl7Ca7RhnqTmm
 c3MCJnURgberDM+9cFeJ9iDnQD1YUSQ9zGeHs6vF2f6C+0CJ8lrbEBaMQJjHuz/uo1
 Bx0IUwA+lYKGw==
Message-ID: <sashiko-outbox-281754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
To: "Dusica Milinkovic" <Dusica.Milinkovic@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261221132425.25329-3-Dusica.Milinkovic@amd.com>
References: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
 <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
 <20261221132425.25329-3-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:55:10 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_fence_process() can roll back UVD last_seq
  during reset
- [Medium] drm/amdgpu: data race in
  amdgpu_fence_driver_set_reset_errors()
- [Medium] drm/amdgpu: unconditional xchg() per fence in
  amdgpu_fence_process_seq()
--

commit 17c7af30235534d0ae91b00fafd932e750c1614f
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

drm/amdgpu: force complete HW fences only after the engines are stopped

This commit defers force-completing hardware fences during GPU reset until
the engines are stopped, marking pending fences with reset errors up front
and signaling UVD VRAM fences in software when VRAM may be inaccessible.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_fence.c
> index 66ff53ad52f83..73e2ba3923d80 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c

[ ... ]

> @@ -212,7 +205,7 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
> =20
>  	do {
>  		last_seq =3D atomic_read(&ring->fence_drv.last_seq);
> -		seq =3D amdgpu_fence_read(ring);
> +		seq =3D read_mem ? amdgpu_fence_read(ring) : drv->sync_seq;
> =20
>  	} while (atomic_cmpxchg(&drv->last_seq, last_seq, seq) !=3D last_seq);

[Severity: Medium]
Can a concurrent amdgpu_fence_process() call roll drv->last_seq backwards
after amdgpu_fence_driver_force_completion_sw()?

CPU0 (reset)                           CPU1 (debugfs)
amdgpu_device_force_complete_fences()
  amdgpu_fence_driver_force_completion_sw()
    amdgpu_fence_process_seq(..., false)
      last_seq =3D drv->sync_seq
                                       amdgpu_debugfs_fence_info_show()
                                         amdgpu_fence_process(ring)
                                           seq =3D amdgpu_fence_read(ring)
                                           atomic_cmpxchg(&drv->last_seq,
                                                          last_seq, seq)
                                             <-- last_seq moves backwards

amdgpu_fence_driver_force_completion_sw() advances drv->last_seq to
drv->sync_seq without updating the UVD fence memory in VRAM, but
amdgpu_fence_process_seq() unconditionally overwrites drv->last_seq with the
value read from memory without checking monotonicity.  A concurrent
amdgpu_debugfs_fence_info_show() call (or a UVD interrupt after
amdgpu_fence_driver_isr_toggle(adev, false) re-enables IRQs) can read stale
or inaccessible VRAM and move drv->last_seq behind drv->sync_seq.

Once drv->last_seq rolls back behind drv->sync_seq,
amdgpu_fence_count_emitted() stays non-zero and
amdgpu_uvd_idle_work_handler() reschedules itself indefinitely instead of
powergating UVD.  Ignoring non-advancing sequence numbers such as
(int32_t)(seq - last_seq) <=3D 0 would prevent last_seq from moving backwar=
ds.

> @@ -233,9 +226,12 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
>  		last_seq &=3D drv->num_fences_mask;
>  		ptr =3D &drv->fences[last_seq];
> =20
> -		/* There is always exactly one thread signaling this fence slot */
> -		fence =3D rcu_dereference_protected(*ptr, 1);
> -		RCU_INIT_POINTER(*ptr, NULL);
> +		/*
> +		 * amdgpu_fence_driver_force_completion_sw() doesn't update the
> +		 * fence memory, so a concurrent caller reading it can move
> +		 * last_seq back and walk the same slots.
> +		 */
> +		fence =3D xchg(ptr, NULL);
> =20
>  		if (!fence)
>  			continue;

[Severity: Medium]
Is an unconditional xchg() needed on every completed fence slot here?

amdgpu_fence_process() is the hot completion ISR path for all ring types
across all AMD GPUs, while amdgpu_fence_driver_force_completion_sw() is only
used for legacy AMDGPU_RING_TYPE_UVD rings during a full or failed reset.
Replacing the plain load and store with xchg(ptr, NULL) adds a full-barrier
atomic RMW per fence on drv->fences[] cachelines shared with
amdgpu_fence_emit().

Preventing backward drv->last_seq updates (or scoping the workaround to UVD
reset) would let the normal completion path keep the non-atomic slot claim.

[ ... ]

> @@ -659,13 +676,15 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ri=
ng *ring, int error)
>  }
> =20
>  /**
> - * amdgpu_fence_driver_force_completion - force signal latest fence of r=
ing
> + * amdgpu_fence_driver_set_reset_errors - mark the pending fences as abo=
rted
>   *
> - * @ring: fence of the ring to signal
> + * @ring: ring which contains the fences
>   * @timedout_fence: fence of the timedout job
>   *
> + * Set -ETIME on the timedout fence and -ECANCELED on all other pending =
fences
> + * of the ring, without signaling them.
>   */
> -void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
> +void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
>  					  struct dma_fence *timedout_fence)
>  {
>  	struct amdgpu_fence_driver *drv =3D &ring->fence_drv;

[Severity: Medium]
Is rcu_dereference_protected() still safe in
amdgpu_fence_driver_set_reset_errors() now that fence IRQs remain enabled?

CPU0 (pre_asic_reset)                  CPU1 (<hardirq>)
amdgpu_device_pre_asic_reset()
  amdgpu_device_set_fence_reset_errors()
    amdgpu_fence_driver_set_reset_errors()
      spin_lock_irqsave(&drv->lock)
      fence =3D rcu_dereference_protected(drv->fences[i], ...)
                                       amdgpu_fence_process_seq()
                                         fence =3D xchg(ptr, NULL)
      if (fence && !dma_fence_is_signaled_locked(fence))
        <-- data race / reload may see NULL

amdgpu_device_pre_asic_reset() no longer disables fence IRQs with
amdgpu_fence_driver_isr_toggle(adev, true) before calling this function, so
non-hung rings continue completing fences via amdgpu_fence_process_seq(),
which clears drv->fences[i] without holding drv->lock.

Because drv->lock does not serialize writers to drv->fences[], using
rcu_dereference_protected() (which omits READ_ONCE()) creates a data race
and lets the compiler reload drv->fences[i] between the NULL check and
dma_fence_is_signaled_locked() or dma_fence_set_error(), risking a NULL
pointer dereference.  Using rcu_read_lock() and rcu_dereference() as in
amdgpu_ring_set_fence_errors_and_reemit() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221132425.2532=
9-1-Dusica.Milinkovic@amd.com?part=3D2
