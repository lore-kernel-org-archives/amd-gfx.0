Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E447606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHFY/WaX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D998710E997;
	Fri, 18 Dec 2026 20:47:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53B9B10E997
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:47:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7D9296021D;
 Fri, 18 Dec 2026 20:47:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C831F000D9;
 Fri, 18 Dec 2026 20:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797626837;
 bh=FXaUnkL035SkHqwjInjgZcnhd2Zr/oK6WbUWeLAnktQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bHFY/WaX7FRET1RnhYYeePTGcTUvnZ6vhhB6DdCLyV6l2leXSIRFn6sgZP77qBX3c
 r3xGPWwAUcbI+Oxb1dWWHkvVxdevL878QWFTcVviMQnWRzHEpfPDlPBx4jCGjfWjrQ
 bntHFd5bUPP8F3AssOs86kkgdwJEs9tOLDmPMfZ3wmspJE2hofiiKCOjVjjn3OAUbX
 EDJRpp6yIQ9MOIdqa6fW71Sg2tiZOj1zVVJX04Tj0GkLE7QPahJcjrBpT2Xr4KcIRN
 Axk7j1QPZHvxFs8SquCGj2zsQsgAgN+Qxy3U0W175EE0FQ30cgYlnaoONSgL803nZc
 /JzuCulEfNQRw==
Message-ID: <sashiko-outbox-278649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: fix SRCU stall in debugger process release
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218202807.339149-1-gang.ba@amd.com>
References: <20261218202807.339149-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:47:16 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdkfd: self-deadlock on p->mutex via mmput() in release
  notifier
- [Medium] drm/amdkfd: debugger teardown still blocks inside
  mmu_notifier SRCU
- [Low] drm/amdkfd: quadratic hash table rescan on debugger process exit
--

commit 93ef867f2c3d927f3f48b722c6660194095e8a8d
Author: Gang Ba <gang.ba@amd.com>

drm/amdkfd: fix SRCU stall in debugger process release

This commit changes kfd_process_notifier_release_internal() to take a
kref on each debugged target and drop kfd_processes_srcu before locking
target->mutex, and wraps the exiting process's own kfd_dbg_trap_disable()
call in p->mutex.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index a5ec822077b61..f3480bc218408 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1472,32 +1472,39 @@ void kfd_process_notifier_release_internal(struct=
 kfd_process *p)
>  	/*
>  	 * Disable debug BEFORE dequeuing/flushing the MES process context.
>  	 *
> -	 * kfd_dbg_trap_disable() -> kfd_dbg_trap_deactivate() issues
> -	 * SET_SHADER_DEBUGGER (process_ctx_flush=3D0) packets that re-add the
> -	 * process to the MES scheduler list. kfd_process_dequeue_from_all_devi=
ces()
> -	 * sends the process_ctx_flush=3D1 that retires the context. If debug
> -	 * teardown ran after the dequeue, those packets would put the process
> -	 * back on the MES list and, once proc_ctx_bo is freed, MES would fault
> -	 * on the freed process context. Retiring the context last avoids this.
> +	 * Hold p->mutex to serialize against a racing debugger teardown that
> +	 * also calls kfd_dbg_trap_disable(). Without this, both paths can pass
> +	 * the debug_trap_enabled check and race on fput()/kfd_unref_process().
>  	 */
> +	mutex_lock(&p->mutex);
>  	kfd_dbg_trap_disable(p, false);
> +	mutex_unlock(&p->mutex);

[Severity: High]
Can acquiring p->mutex here self-deadlock when a caller drops the last mm
reference while already holding that mutex?

In criu_resume(), the caller locks target->mutex and calls
kfd_criu_resume_svm(target), which takes the target's mm with
get_task_mm() and releases it with a synchronous mmput() before
target->mutex is unlocked.  If the target exits or is killed in between,
mmput() runs __mmput() on the same task:

criu_resume()
  mutex_lock(&target->mutex)
  kfd_criu_resume_svm(target)
    mm =3D get_task_mm(target->lead_thread)
    ... (target exits, mm_users drops to 1) ...
    mmput(mm)
      __mmput() -> exit_mmap() -> mn_hlist_release()
        kfd_process_notifier_release_internal(target)
          mutex_lock(&target->mutex)  <-- self-deadlock

Because mn_hlist_release() holds the global mmu_notifier SRCU read lock
across ops->release, the deadlocked task never releases it and every
later exiting process with an mmu_notifier hangs permanently in
synchronize_srcu().  Switching the CRIU SVM paths to mmput_async(), or
avoiding p->mutex inside the release notifier, would prevent this
regression.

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
> -
>  		srcu_read_unlock(&kfd_processes_srcu, idx);

[Severity: Low]
Does nesting hash_for_each_rcu() inside the while loop turn debugger
teardown into a quadratic scan?

hash_for_each_rcu() resets the bucket index to 0 on every iteration, so
exiting with D attached targets rescans all 256 buckets and unrelated
processes on each pass instead of doing a single linear traversal.
Keeping the bucket cursor outside the while loop and resuming from the
current bucket would preserve the linear scan while still dropping
kfd_processes_srcu before locking.

> +
> +		if (!target)
> +			break;
> +
> +		mutex_lock(&target->mutex);
> +		kfd_dbg_trap_disable(target, true);
> +		mutex_unlock(&target->mutex);
> +		kfd_unref_process(target);
>  	}

[Severity: Medium]
Does this actually prevent debugger teardown from stalling other process
releases in synchronize_srcu()?

kfd_process_notifier_release_internal() is called from
kfd_process_notifier_release(), which runs as the mmu_notifier .release
callback inside mn_hlist_release() under the global mmu_notifier SRCU
read lock.  Dropping kfd_processes_srcu avoids stalling
synchronize_srcu(&kfd_processes_srcu), but blocking here on target->mutex
(or on p->mutex above) when a target holds it in a slow ioctl like
AMDKFD_IOC_ALLOC_MEMORY_OF_GPU still stalls every other exiting KFD
process in mn_hlist_release()'s synchronize_srcu().  Deferring target
detachment out of the mmu_notifier .release callback to asynchronous work
would be needed to avoid holding that SRCU read lock across the mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202807.3391=
49-1-gang.ba@amd.com?part=3D1
