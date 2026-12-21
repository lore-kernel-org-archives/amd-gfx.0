Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765BA606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 20:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGUU9WOK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB08310EA5D;
	Mon, 21 Dec 2026 20:29:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3438F10EA35;
 Mon, 21 Dec 2026 20:29:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E2D324456F;
 Mon, 21 Dec 2026 20:29:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2AC1F000D9;
 Mon, 21 Dec 2026 20:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884943;
 bh=wcBr7ugpkl4hFPNoidhjaooH9Ywgid7pd0KPRpkuKok=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QGUU9WOKa+k6egQa9HozPTsVOSM/HrPH2zjwI+8nWbFHhGQHC9loGDMEBsPLgYGkS
 nNM5SzwUUlftah4K+3AWtGRwEMNahTlOZgJ61z5yUQbo9wUrdaORpKCW5djtzRc/HH
 RK6V6dwYFmK9yUWaWL32GAOx/t8OG2Xzb77AifBXv1cZXYblS6JmeuvyYWvnm6Gi1p
 vxcKJceUNYtfV6XygCaS1u++w/uvHr+kPJVkD/lu3s2GfAToFs51VK1yiIIUCl1VJ4
 6VNtiZz4OT1XeuwEZRYJ2hYoGvmXnvpSxj4gKBfK+mJvROFfEKXUIK8+wJWeP9toNh
 ETEDbnd9htOxg==
Message-ID: <sashiko-outbox-283249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] drm/amdgpu: Prune signaled TLB fences from a
 per-VM worker
To: "Mikhail Gavrilov" <mikhail.v.gavrilov@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261221193833.208416-3-mikhail.v.gavrilov@gmail.com>
References: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
 <20261221193833.208416-3-mikhail.v.gavrilov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:29:03 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_vm_tlb_gc() abandons anchor when fence
  latency exceeds 8 ms
- [Low] drm/amdgpu: delayed_work_pending() check causes spurious
  workqueue wakeups
--

commit 2e88c1f39e3ebad30af054f41152f7f5a5131b8f
Author: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>

drm/amdgpu: Prune signaled TLB fences from a per-VM worker

This commit adds a per-VM delayed work item to prune signaled nodes from
vm->last_seq_flush in the background, queued every 128th update in
amdgpu_vm_tlb_flush().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index 592a018598baa..44e662c44233f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c

[ ... ]

> @@ -1041,6 +1042,53 @@ uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
>  	return tlb_seq;
>  }
> =20
> +/* Sample busy chains occasionally and give the older updates time to fi=
nish. */
> +#define AMDGPU_VM_TLB_GC_INTERVAL	128
> +#define AMDGPU_VM_TLB_GC_BATCH		256
> +#define AMDGPU_VM_TLB_GC_DELAY		msecs_to_jiffies(8)
> +
> +static void amdgpu_vm_tlb_gc(struct work_struct *work)
> +{
> +	struct amdgpu_vm *vm =3D container_of(to_delayed_work(work),
> +					    struct amdgpu_vm, tlb_gc_work);
> +	struct dma_fence *anchor =3D vm->tlb_gc_anchor;
> +	struct dma_fence_chain *chain;
> +	struct dma_fence *head;
> +
> +	/* Resume at the same node until we reach a busy link or the end. */
> +	if (anchor && dma_fence_chain_prune(anchor, AMDGPU_VM_TLB_GC_BATCH)) {
> +		queue_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work, 0);
> +		return;
> +	}
> +
> +	/*
> +	 * The latest predecessor may still be busy on every update. Keep a
> +	 * reference to this head so the next pass can start behind new work.
> +	 * Stop sampling if the head has not moved.
> +	 */
> +	rcu_read_lock();
> +	head =3D dma_fence_get_rcu_safe(&vm->last_seq_flush);
> +	rcu_read_unlock();
> +
> +	chain =3D to_dma_fence_chain(head);
> +	if (head !=3D anchor && chain && rcu_access_pointer(chain->prev)) {
> +		vm->tlb_gc_anchor =3D head;
> +		/* Defer any concurrent kick from the submission path, too. */
> +		mod_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work,
> +				 AMDGPU_VM_TLB_GC_DELAY);
> +	} else {
> +		vm->tlb_gc_anchor =3D NULL;
> +		dma_fence_put(head);
> +	}
> +	dma_fence_put(anchor);
> +}

[Severity: Medium]
Can amdgpu_vm_tlb_gc() abandon vm->tlb_gc_anchor whenever unmap fence
latency exceeds AMDGPU_VM_TLB_GC_DELAY (8 ms)?

dma_fence_chain_prune() returns false both when the chain is drained and
when it stops on an unsignaled predecessor.  On active 3D or compute VMs,
unmap jobs in amdgpu_vm_bo_update() and amdgpu_vm_clear_freed() sync
against active submissions via amdgpu_sync_resv(), so fence completion
routinely takes longer than 8 ms.

During a burst, each wakeup then prunes zero nodes, drops the aged anchor
before its predecessor signals, and saves a fresh head.  Once the burst
pauses, the next wakeup sees head =3D=3D anchor and stops while chain->prev
is still non-NULL, leaving the full chain for the next foreground unmap.

Checking whether anchor still has a non-NULL predecessor before replacing
it would keep the worker on the aged node until it can actually prune.

[ ... ]

> @@ -1065,7 +1113,11 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params=
 *params,
>  	rcu_assign_pointer(vm->last_seq_flush, dma_fence_get(&chain->base));
> =20
>  	/* Unlink chain nodes which have already signaled and drop initial ref =
*/
> -	dma_fence_put(dma_fence_chain_walk(&chain->base));
> +	prev =3D dma_fence_chain_walk(&chain->base);
> +	if (prev && !(vm->tlb_seq % AMDGPU_VM_TLB_GC_INTERVAL) &&
> +	    !delayed_work_pending(&vm->tlb_gc_work))
> +		queue_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work, 0);
> +	dma_fence_put(prev);

[Severity: Low]
Will !delayed_work_pending(&vm->tlb_gc_work) still queue redundant
delay-0 work while amdgpu_vm_tlb_gc() is actively running?

The workqueue core clears WORK_STRUCT_PENDING_BIT as soon as the callback
starts, so any 128th update during a pruning pass passes the check:

kworker                           amdgpu_vm_tlb_flush()
amdgpu_vm_tlb_gc()
  /* pending bit cleared */
  dma_fence_chain_prune()
                                  !delayed_work_pending() -> true
                                  queue_delayed_work(..., 0)
                                    <-- wakes second kworker
  mod_delayed_work(..., 8 ms)
    <-- steals back queued work

That wakes a second kworker on the unbound pool to collide in
find_worker_executing_work() and forces mod_delayed_work() onto the
try_to_grab_pending() slow path to reacquire pool->lock and cancel the
queued item before arming the 8 ms timer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221193833.2084=
16-1-mikhail.v.gavrilov@gmail.com?part=3D2
