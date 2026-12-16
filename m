Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58A3606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 07:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcM/lm4f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5361410E0A5;
	Wed, 16 Dec 2026 07:48:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9557D10E0A5
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:48:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EFA644521;
 Wed, 16 Dec 2026 07:48:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304441F01565;
 Wed, 16 Dec 2026 07:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797407300;
 bh=Bgflvcc5C1QlnwU/UXTzMsBKyXoYLCkWh26xHiLoCL0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mcM/lm4fMENblDYE91x3ts6mPS3WfR+/TScrrr6IY2ekC5AFBdJ5KMzu+j/Q3ybLj
 Ipy1i+EbnHtcgCHEBB1r+j8k2HDbvOWQzi1l9/aLPeFeTzWIwDCqqd6+3y1HcvatW5
 U5x7nI7SKXxZgJ4+FhfPtr1JZU2Vc8Tjd0V9ceGCN9LojOc796luE+U36XOXDeUzMY
 1Fe9Ji/Ms/EbBz7KNVGu0lmVxdB5qpU7f0+x1vJ2NlUJmaGMBM/FilqdS/AerDdXpd
 LEgSyf0LHBBaawKKF6/z+Tjwus8ScaFrthE9mDeULOvf9Syv1RazDiNeVVPq8cTS9Q
 jy+mv9eaSA7dA==
Message-ID: <sashiko-outbox-272404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: restore SVM ranges on an unbound high
 priority workqueue
To: "Perry Yuan" <perry.yuan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216073319.1228024-1-perry.yuan@amd.com>
References: <20261216073319.1228024-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:48:18 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdkfd: unbound WQ_HIGHPRI kfd_svm_restore_wq causes CPU
  starvation
- [Medium] drm/amdkfd: kfd_svm_restore_wq UAF and NULL deref in
  kfd_process_destroy_wq()
- [Low] drm/amdkfd: WQ_SYSFS exposes permanent sysfs ABI for testing
  convenience
- [Low] drm/amdkfd: kfd_svm_restore_wq allocated when CONFIG_HSA_AMD_SVM
  is off
--

commit b23648bb6728a9dcb58b9a86d6ff3cad38bd227d
Author: Perry Yuan <perry.yuan@amd.com>

drm/amdkfd: restore SVM ranges on an unbound high priority workqueue

This commit adds a dedicated unbound, high-priority, freezable workqueue
(kfd_svm_restore_wq) exposed in sysfs and switches svm_range_evict() and
svm_range_restore_work() to schedule svms->restore_work on it instead of
system_freezable_wq.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index a5ec822077b61..a04bf5e592e04 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c

[ ... ]

> @@ -713,7 +719,12 @@ int kfd_process_create_wq(void)
>  		kfd_restore_wq =3D alloc_ordered_workqueue("kfd_restore_wq",
>  							 WQ_FREEZABLE);
> =20
> -	if (!kfd_process_wq || !kfd_restore_wq) {
> +	if (!kfd_svm_restore_wq)
> +		kfd_svm_restore_wq =3D alloc_workqueue("kfd_svm_restore_wq",
> +						     WQ_UNBOUND | WQ_HIGHPRI |
> +						     WQ_FREEZABLE | WQ_SYSFS, 0);
> +
> +	if (!kfd_process_wq || !kfd_restore_wq || !kfd_svm_restore_wq) {
>  		kfd_process_destroy_wq();
>  		return -ENOMEM;
>  	}

[Severity: High]
Can running svm_range_restore_work() on an unbound WQ_HIGHPRI workqueue with
max_active 0 allow unprivileged users to starve CPUs?

WQ_HIGHPRI runs workers at nice -20 in the root cgroup, and WQ_UNBOUND
disables per-CPU concurrency throttling, allowing up to WQ_DFL_ACTIVE
workers.  Any unprivileged local /dev/kfd user can register GPU-always-mapp=
ed
SVM ranges via AMDKFD_IOC_SVM and trigger repeated invalidations.

Each restore runs per-page DMA mappings in svm_range_dma_map_dev() and GPU
VM updates for tens to hundreds of milliseconds.  At nice -20, this starves
normal-priority tasks and system_wq (which svm_range_restore_work() flushes)
while bypassing RLIMIT_NICE and cgroup CPU limits.

Using WQ_UNBOUND without WQ_HIGHPRI would still move restore work off the
MMU-notifier CPU without elevating long user-triggered work to nice -20.

[Severity: Low]
Should WQ_SYSFS be set here if it is only intended for tuning while testing?

Passing WQ_SYSFS permanently exposes
/sys/bus/workqueue/devices/kfd_svm_restore_wq as userspace ABI.  Once
userspace relies on those attributes, renaming or removing the workqueue
later becomes difficult.

[Severity: Low]
Is kfd_svm_restore_wq needed when CONFIG_HSA_AMD_SVM is disabled?

When CONFIG_HSA_AMD_SVM=3Dn, kfd_svm.c is compiled out, yet this still
allocates kfd_svm_restore_wq, registers an unused sysfs directory, and fails
KFD init with -ENOMEM if allocation fails.  Guarding it with
IS_ENABLED(CONFIG_HSA_AMD_SVM) would avoid allocating it when SVM is off.

> @@ -731,6 +742,10 @@ void kfd_process_destroy_wq(void)
>  		destroy_workqueue(kfd_restore_wq);
>  		kfd_restore_wq =3D NULL;
>  	}
> +	if (kfd_svm_restore_wq) {
> +		destroy_workqueue(kfd_svm_restore_wq);
> +		kfd_svm_restore_wq =3D NULL;
> +	}
>  }

[Severity: Medium]
Can kfd_process_destroy_wq() trigger a use-after-free on kfd_svm_restore_wq
or a NULL pointer dereference on kfd_process_wq during module unload?

Unlike p->restore_work, p->svms.restore_work is not canceled in
kfd_process_notifier_release_internal(); it is only canceled later in
svm_range_list_fini().  If an extra p->ref delays release past
kfd_cleanup_processes(), kfd_process_destroy_wq() races with SVM restore:

CPU0                              CPU1
kfd_exit()
  kfd_cleanup_processes()
  kfd_process_destroy_wq()
    destroy_workqueue(
      kfd_process_wq)
    kfd_process_wq =3D NULL
                                  svm_range_restore_work()
                                    queue_delayed_work(
                                      kfd_svm_restore_wq, ...)
    destroy_workqueue(
      kfd_svm_restore_wq)
                                  <timer>
                                    delayed_work_timer_fn()
                                      __queue_work(kfd_svm_restore_wq)
                                        <-- use-after-free

Because AMDGPU_SVM_RANGE_RESTORE_DELAY_MS is non-zero, queue_delayed_work()
arms a timer that destroy_workqueue() does not wait for, so the timer can
fire and pass the freed kfd_svm_restore_wq to __queue_work().

With prange->notifier still registered on a live mm, svm_range_evict() can
also ignore -ESRCH from kgd2kfd_quiesce_mm() and queue onto a freed or NULL
kfd_svm_restore_wq.

In addition, kfd_process_wq is destroyed and cleared before
kfd_svm_restore_wq is drained, so a running svm_range_restore_work() that
drops the last p->ref via kfd_unref_process() will queue p->release_work
onto a NULL kfd_process_wq.

Canceling p->svms.restore_work in kfd_process_notifier_release_internal(),
stopping svm_range_evict() from queueing on teardown, and destroying
kfd_svm_restore_wq before kfd_process_wq would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216073319.1228=
024-1-perry.yuan@amd.com?part=3D1
