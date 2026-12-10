Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9EB606A339
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 18:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi+qd+rQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AEA910E2C6;
	Thu, 10 Dec 2026 18:17:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 653B510E2C6
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 18:17:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 77C8E61D75;
 Thu, 10 Dec 2026 18:17:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AA141F00A10;
 Thu, 10 Dec 2026 18:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926651;
 bh=Fp3bN22v4PIxf/qQ7yv4s16nKXO0Tptlaoz8vBx/kAs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bi+qd+rQCubUlhAo1Uly9QfT9J+OYrrWklsu8Cxhgv7sDlQ5N5zCvhlC4l1ky4XlL
 EXOG7+bePDl9gIkpIigaXFZSFEHzKQM1Fa9CyWahkyJeITwYDwIP5BjgqS22ZzDdiR
 4xOKEex+7DGruHpQEDMn2IoQCc0CjxjnBAk2GUifPaCBYO6cM+sFirtWgCr/QIbULV
 DyrhxpXagXp8KlOkDmI7SMd/GvOJtxAkqC0GV9gGjaOePl58KAIOI1Qx7t90iyf2Jn
 +lYV9qadTRhghLzEVThaCyfsT9WYpKe/cnb/7b4phPq5idzqtvJ/JuxC7FEyHgeboH
 nVksEUaQDNs9w==
Message-ID: <sashiko-outbox-261822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: reject KFD fd inherited across execve
To: "Yongqiang Sun" <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210175653.2139458-1-Yongqiang.Sun@amd.com>
References: <20261210175653.2139458-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:17:29 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdkfd: secondary kfd_process mm pointer ABA bypasses
  execve check
- [Low] drm/amdkfd: unlocked process->mm reads race with notifier
  teardown
- [Low] drm/amdkfd: missing Fixes trailers for kfd_ioctl() and
  kfd_mmap() bug fix
- [Low] drm/amdkfd: unlocked data race on process->mm in kfd_ioctl() and
  kfd_mmap()
--

commit 0d834a6ecd4a63fc20229ee0059232e13421892a
Author: Yongqiang Sun <Yongqiang.Sun@amd.com>

> drm/amdkfd: reject KFD fd inherited across execve
>
> A /dev/kfd fd opened without O_CLOEXEC survives execve() of the group
> leader. The old mm is then released through the MMU notifier, which
> destroys the process queue manager and sets p->mm to NULL. kfd_ioctl()
> and kfd_mmap() still accepted the fd, because they only checked the
> group leader.
>
> A later AMDKFD_IOC_CREATE_QUEUE then reached find_available_queue_slot()
> with a NULL queue_slot_bitmap and oopsed in find_first_zero_bit() with
> p->mutex held. The mutex stays locked after the oops, which can block
> the release worker. Reproduced on a Navi 33 with the unpatched module.
>
> Require process->mm to match current->mm in kfd_ioctl() and
> kfd_mmap(), so only the task that owns the address space can use the
> fd. This also covers a clone(CLONE_VM) sibling that keeps the old mm
> alive after exec.
>
> Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>

[Severity: Low]
This fixes a kernel oops introduced when kfd_ioctl() and kfd_mmap()
switched to filep->private_data with only a group_leader check.  Should
this include:

  Fixes: 0f899fd466b6 ("drm/amdkfd: Improve kfd_process lookup in kfd_ioctl=
")
  Fixes: 4eb38fc0f1da ("amdkfd: find kfd_process by filep->private_data in =
kfd_mmap")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_chardev.c
> index 0548834cebab5..873e98b9f3adc 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -3735,8 +3735,15 @@ static long kfd_ioctl(struct file *filep, unsigned=
 int cmd, unsigned long arg)
>  		ptrace_attached =3D true;
>  	rcu_read_unlock();
> =20
> -	if (process->lead_thread !=3D current->group_leader
> -	    && !ptrace_attached) {
> +	/*
> +	 * The fd must be used by the task that opened it, with the address
> +	 * space it was opened in. A fd that survives execve() (no O_CLOEXEC)
> +	 * keeps the group leader, but current->mm is then a new mm and the old
> +	 * one is torn down by the MMU notifier, which also destroys the
> +	 * queue manager.
> +	 */
> +	if ((process->lead_thread !=3D current->group_leader ||
> +	     process->mm !=3D current->mm) && !ptrace_attached) {
>  		dev_dbg(kfd_device, "Using KFD FD in wrong process\n");
>  		retcode =3D -EBADF;
>  		goto err_i1;

[Severity: Medium]
Can mm_struct slab reuse bypass this process->mm check for a secondary
kfd_process fd?

create_process() only registers the MMU notifier when primary is true, so
for a secondary context created via AMDKFD_IOC_CREATE_PROCESS, execve()
frees the old mm without clearing process->mm (teardown only runs in
kfd_release()).  On a second execve(), mm_alloc() can reuse the freed
mm_struct address for current->mm, making both the group_leader and
process->mm checks pass in kfd_ioctl() and kfd_mmap().

The post-execve image can then keep issuing ioctls and doorbell/MMIO
mmaps on the stale secondary context and collide on (mm, context_id) in
kfd_processes_table if it creates new secondary contexts.

[Severity: Low]
Does this plain read of process->mm introduce a data race with
kfd_process_notifier_release_internal()?

In the clone(CLONE_VM) sibling scenario, the sibling can exit and tear
down the old mm concurrently with the post-execve group leader calling
kfd_ioctl():

CPU0 (group leader)              CPU1 (CLONE_VM sibling)
kfd_ioctl()                      do_exit() -> exit_mmap(mm1)
                                   ...
                                   kfd_process_notifier_release_internal()
  process->mm !=3D current->mm         p->mm =3D NULL;  <-- data race

Neither side holds a common lock, so this triggers KCSAN data-race
reports.  Pairing READ_ONCE(process->mm) here with
WRITE_ONCE(p->mm, NULL) in kfd_process_notifier_release_internal() would
avoid the race.

> @@ -3859,7 +3866,9 @@ static int kfd_mmap(struct file *filep, struct vm_a=
rea_struct *vma)
>  	if (!process)
>  		return -ESRCH;
> =20
> -	if (process->lead_thread !=3D current->group_leader)
> +	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
> +	if (process->lead_thread !=3D current->group_leader ||
> +	    process->mm !=3D current->mm)
>  		return -EBADF;

[Severity: Low]
Does this unlocked read of process->mm in kfd_mmap() have the same data
race against p->mm =3D NULL in kfd_process_notifier_release_internal()?

kfd_mmap() only holds the new current->mm's mmap_lock, not any lock
shared with the exiting clone(CLONE_VM) sibling tearing down the old mm,
so this also needs READ_ONCE(process->mm) paired with
WRITE_ONCE(p->mm, NULL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175653.2139=
458-1-Yongqiang.Sun@amd.com?part=3D1
