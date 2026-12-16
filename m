Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3261606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiyHZUGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D52010E9FD;
	Wed, 16 Dec 2026 20:03:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61DAD10E9FD
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:03:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80E2B6186C;
 Wed, 16 Dec 2026 20:03:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BF6D1F00936;
 Wed, 16 Dec 2026 20:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797451381;
 bh=RtQ9s5/MA4YrcQ04dGvxspH8Idh3flfe2g3lmkpcHok=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QiyHZUGyG5ZY5roAoZFB47OnYzXCZ7xIT8s8hDFuBUrPcZ0m2nRuXOeIpT6Bag4xj
 WtkAV8eAIF98ZTWjRukcM8snJd+eB/A2Rtd4NIkSkDSr4SJAkqKKJU2+7KUFNUeuyC
 v9imzRobIaqwEJFWNYO8NXmfHVcDwYoQVObhJJd3q0s3jSML9RTj5sOKrNRSLn5CN8
 p5TIrQWRKQ+nmAC0bTqDcpYvaE/qzlfGytKYHtLcIIEWAdSfxwQtvDLGV+Kvf5rmyP
 K5m20vWKjCWZiaAlEafEeBKGlUL2K53fM59I3GAsOUKAd7z/2X1b3Vv3azT9bu21MR
 16gYQTWrusBDg==
Message-ID: <sashiko-outbox-273792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: fix SRCU stall in debugger process release
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216195144.313736-1-gang.ba@amd.com>
References: <20261216195144.313736-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:03:00 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] drm/amdkfd: concurrent teardown race after dropping SRCU in
  release
- [Low] drm/amdkfd: missing Fixes trailer for commit 0ab2d7532b05
- [Low] drm/amdkfd: quadratic hash table rescan on debugger process exit
--

commit 8fb1dc0e8c106fd3b993dab1a67f88a322eb117a
Author: Gang Ba <gang.ba@amd.com>

> drm/amdkfd: fix SRCU stall in debugger process release
>
> When a debugger process exits, kfd_process_notifier_release_internal()
> iterates over the process table to disable debug on each of its targets.
> Currently it takes each target's mutex while holding kfd_processes_srcu.
> If a target holds its own mutex (e.g., during a slow ioctl like
> AMDKFD_IOC_ALLOC_MEMORY_OF_GPU), the debugger blocks on that mutex while
> still inside the SRCU read section. This stalls every other KFD process
> release waiting in synchronize_srcu().
>
> Fix by taking a kref on the target inside the SRCU section, dropping SRCU,
> then taking the mutex. This ensures we never block on a mutex while
> holding SRCU.
>
> Signed-off-by: Gang Ba <gang.ba@amd.com>
> Assisted-by: Claude:Sonnet-4-5

[Severity: Low]
This fixes the SRCU-held mutex acquisition introduced when debugger
process teardown was added.  Should this include:

  Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and di=
sable")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index a5ec822077b61..4448e7ee710e7 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1482,22 +1482,31 @@ void kfd_process_notifier_release_internal(struct=
 kfd_process *p)
>  	 */
>  	kfd_dbg_trap_disable(p, false);
> =20
> -	if (atomic_read(&p->debugged_process_count) > 0) {
> -		struct kfd_process *target;
> +	/*
> +	 * Disable debug on all processes this debugger was attached to.
> +	 * Take a kref inside SRCU, drop SRCU, then lock =E2=80=94 never block =
on
> +	 * a mutex while holding SRCU, or we stall all other process releases.
> +	 */
> +	while (atomic_read(&p->debugged_process_count) > 0) {
> +		struct kfd_process *target =3D NULL;
>  		unsigned int temp;
>  		int idx =3D srcu_read_lock(&kfd_processes_srcu);
> =20
>  		hash_for_each_rcu(kfd_processes_table, temp, target, kfd_processes) {
> -			if (target->debugger_process && target->debugger_process =3D=3D p) {
> -				mutex_lock_nested(&target->mutex, 1);
> -				kfd_dbg_trap_disable(target, true);
> -				mutex_unlock(&target->mutex);
> -				if (atomic_read(&p->debugged_process_count) =3D=3D 0)
> -					break;
> +			if (target->debugger_process =3D=3D p) {
> +				kref_get(&target->ref);
> +				break;
>  			}
>  		}

[Severity: Low]
Can this restart of hash_for_each_rcu() from bucket 0 turn debugger
teardown into a quadratic scan of kfd_processes_table?

When a debugger exits while attached to multiple targets, each iteration
rescans all earlier buckets (out of 256) and unrelated processes,
extending kfd_process_notifier_release() under the mmu_notifier SRCU read
lock.  Preserving the bucket cursor across iterations or tracking debugged
targets on a per-debugger list would avoid rescanning from bucket 0.

> -
>  		srcu_read_unlock(&kfd_processes_srcu, idx);
> +
> +		if (!target)
> +			break;
> +
> +		mutex_lock(&target->mutex);
> +		kfd_dbg_trap_disable(target, true);
> +		mutex_unlock(&target->mutex);
> +		kfd_unref_process(target);
>  	}

[Severity: Critical]
Does dropping kfd_processes_srcu before kfd_dbg_trap_disable(target, true)
allow a concurrent teardown race when the debugger and target exit at the
same time?

Previously, holding kfd_processes_srcu blocked an exiting target in
kfd_process_table_remove() -> synchronize_srcu().  Holding target->ref
only defers kfree(target), not kfd_process_notifier_release_internal(),
which runs without holding target->mutex:

CPU0 (debugger exit)                  CPU1 (target exit)
kfd_process_notifier_release_internal kfd_process_notifier_release_internal
  srcu_read_lock(&kfd_processes_srcu)   kfd_process_table_remove(target)
  kref_get(&target->ref)                  synchronize_srcu(...)  [blocks]
  srcu_read_unlock(...)
                                          [unblocks]
  mutex_lock(&target->mutex)            kfd_dbg_trap_disable(target, false)
  kfd_dbg_trap_disable(target, true)      if (!target->debug_trap_enabled)
    if (!target->debug_trap_enabled)      kfd_dbg_trap_deactivate(...)
    kfd_dbg_trap_deactivate(...)          fput(target->dbg_ev_file)
    fput(target->dbg_ev_file)             target->dbg_ev_file =3D NULL
      <-- double fput / NULL deref        kfd_unref_process(target)
    kfd_unref_process(target)
      <-- refcount underflow / use-after-free

kfd_dbg_trap_disable() clears target->debug_trap_enabled only after
sleeping in kfd_dbg_trap_deactivate() and cancel_work_sync().  Both CPUs
pass the guard, causing double fput() (or fput(NULL)), a NULL dereference
on target->debugger_process, and double kfd_unref_process(target).

Even if target finishes kfd_dbg_trap_disable() first, it proceeds to
kfd_process_dequeue_from_all_devices() and pqm_uninit() unlocked, so the
debugger can re-add the retired MES context in kfd_dbg_trap_deactivate()
and walk freed pqn nodes in kfd_dbg_clean_exception_status().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216195144.3137=
36-1-gang.ba@amd.com?part=3D1
