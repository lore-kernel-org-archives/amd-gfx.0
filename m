Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EA7606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXEm/Jzp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A943D10FC8C;
	Tue, 22 Dec 2026 20:35:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDFE210FC8C;
 Tue, 22 Dec 2026 20:35:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B28E6210B;
 Tue, 22 Dec 2026 20:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66911F000DA;
 Tue, 22 Dec 2026 20:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971709;
 bh=SdHPPhTMyHUMpzSOsKhx6YmvvslzoDKhQetVKoLz9bk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oXEm/JzpS576rriZ2WTujD4ODfMpu9uzLj18KXoZrz0QHz68dx9+XGarhWc10M4gn
 qjOgFzLk3ynQ+4Ubygk6GlOb2tQSZPODceXEs1H3lU/k9SL0V+B2SehRit5pYReA29
 HFIsq7iAbZ08yhpRcpOrV3qmq6z9ZBQOOvVQySe843oxI8MUxhb+6AB/B/WHdyS8rq
 3DQgdn2CH8wutJnhPpru8BqxNmzlrqqTslHS5QluEdDbca60GxfYZ4WCbzkwbyOBT3
 G0yHoUlHcNL7T0l8Oe3oyBOQbnEfY4bIEDmQl3i94jsvtcp9LDKHhRFMCntwq+KdMA
 8PYvxtsKFlhzA==
Message-ID: <sashiko-outbox-284939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] drm/radeon: reset the GPU when a lockup blocks
 suballocation
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-reset-v1-2-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
 <20261222-b4-radeon-reset-v1-2-7ad648958880@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:35:08 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/radeon: rw_semaphore deadlock in radeon_sa_bo_new() during
  GPU reset
- [Low] drm/radeon: unmarked concurrent read of rdev->needs_reset in
  radeon_sa_bo_new()
--

commit 02f0be33f7433d49d4969cf28c21ebb5b4363183
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: reset the GPU when a lockup blocks suballocation

This patch passes rdev into radeon_sa_bo_new() and replaces
drm_suballoc_new() with a drm_suballoc_insert_timeout() loop that returns
-EDEADLK once rdev->needs_reset is set, so GPU lockups can trigger a reset
when the IB pool is full.

> diff --git a/drivers/gpu/drm/radeon/radeon_sa.c b/drivers/gpu/drm/radeon/=
radeon_sa.c
> index 22dd8b4456855..a4e22c3c0c980 100644
> --- a/drivers/gpu/drm/radeon/radeon_sa.c
> +++ b/drivers/gpu/drm/radeon/radeon_sa.c
> @@ -118,16 +118,37 @@ int radeon_sa_bo_manager_suspend(struct radeon_devi=
ce *rdev,
>  	return r;
>  }
> =20
> -int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
> +int radeon_sa_bo_new(struct radeon_device *rdev,
> +		     struct radeon_sa_manager *sa_manager,
>  		     struct drm_suballoc **sa_bo,
>  		     unsigned int size, unsigned int align)
>  {
> -	struct drm_suballoc *sa =3D drm_suballoc_new(&sa_manager->base, size,
> -						   GFP_KERNEL, false, align);
> +	struct drm_suballoc *sa;
> +	int r;
> +
> +	*sa_bo =3D NULL;
> =20
> -	if (IS_ERR(sa)) {
> -		*sa_bo =3D NULL;
> +	sa =3D drm_suballoc_alloc(GFP_KERNEL);
> +	if (IS_ERR(sa))
>  		return PTR_ERR(sa);
> +
> +	/*
> +	 * After a GPU lockup the fences of earlier suballocations never
> +	 * signal, so wait in steps and give up once the lockup check has
> +	 * flagged a reset. The caller then resets the GPU on -EDEADLK.
> +	 */
> +	do {
> +		r =3D drm_suballoc_insert_timeout(&sa_manager->base, sa, size,
> +						false, align,
> +						RADEON_FENCE_JIFFIES_TIMEOUT);
> +	} while (r =3D=3D -ETIMEDOUT && !rdev->needs_reset);

[Severity: High]
Can this loop deadlock rdev->exclusive_lock when radeon_sa_bo_new() is
called during radeon_gpu_reset()?

When a GPU hang fills rdev->ring_tmp_bo, two CS ioctls returning -EDEADLK
both enter radeon_gpu_reset().  The first takes exclusive_lock for writing
while the second queues on down_write(), setting RWSEM_FLAG_WAITERS:

CPU0                    CPU1                  kworker
radeon_gpu_reset()
  down_write(excl)
                        radeon_gpu_reset()
                          down_write(excl)
                            <-- waits
  radeon_ring_restore()
  needs_reset =3D false
  downgrade_write(excl)
  radeon_ib_ring_tests()
    ...
    radeon_sa_bo_new()
      loops on
      !needs_reset
                                              radeon_fence_check_lockup()
                                                down_read_trylock(excl)
                                                  <-- fails forever

If radeon_ring_restore() replays the hanging commands, the fences holding
rdev->ring_tmp_bo never signal, so radeon_ib_ring_tests() gets stuck in
radeon_sa_bo_new() waiting for rdev->needs_reset.

Because CPU1 is a queued writer, __down_read_trylock() always fails while
RWSEM_FLAG_WAITERS is set.  radeon_fence_check_lockup() then reschedules
forever without setting needs_reset, wedging exclusive_lock and all CS
ioctls until reboot.

Bailing out on -ETIMEDOUT when rdev->in_reset is set would let
radeon_ib_ring_tests() fail instead of wedging the reset thread.

[Severity: Low]
Is this plain read of rdev->needs_reset a data race?

radeon_sa_bo_new() runs without the write side of exclusive_lock, while
radeon_fence_check_lockup() and cik_irq_process() update rdev->needs_reset
concurrently via plain stores.  Using READ_ONCE() here (and WRITE_ONCE()
on the writers) would avoid a KCSAN-reportable data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
reset-v1-0-7ad648958880@gmail.com?part=3D2
