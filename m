Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7726606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY12dKrd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6864F10FC94;
	Tue, 22 Dec 2026 20:36:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF63D10FC9A;
 Tue, 22 Dec 2026 20:35:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B7F6B4401B;
 Tue, 22 Dec 2026 20:35:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FD8C1F000DA;
 Tue, 22 Dec 2026 20:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971756;
 bh=uKen+bw56DTDtBFqvOdjN/3ZvWk0GDJljPttNnuepVM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XY12dKrdaGq2IBMsBbk/KBukFZ01w+ZA0MHNE83QV/WUYkmsAq3zPfbxhy+xzHkiB
 qqGLbMSk5UuOdn55TxoqaZ/bViJiOn9ZAWwUKmtF5G9qnVOm5meEcUL58U9IBitOzl
 xlpBM06YrwG7fp7ntfXhAbOmpucK+9+su7oJPWeg7y/hyyMR2tJe113OqpxOBYpMGF
 qYCWlZVebNwLoFfe06Hq1Hqo2uODFe/hOraw96v9G9ttDswz0kJfy9L539R04Ewl4X
 6+PW6C2kARNUvjwd6Cz7tyC5VVsqZmyfwTZbYDdG3nEhR2YG00xurr/5ql8rOT2RZ7
 UQ1UKlyDh53NQ==
Message-ID: <sashiko-outbox-284943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] drm/radeon: retry a GPU reset whose IB test fails
 after replaying the rings
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-reset-v1-3-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
 <20261222-b4-radeon-reset-v1-3-7ad648958880@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:35:56 +0000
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
- [High] drm/radeon: lock drop in radeon_gpu_reset() lets queued callers
  preempt retry
- [Medium] drm/radeon: spurious CS -EBUSY during radeon_gpu_reset()
  retry window
--

commit cece8963f1957a717b7897f827bfb2d1f93589c4
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: retry a GPU reset whose IB test fails after replaying the rings

This commit splits radeon_gpu_reset() into radeon_gpu_reset_once() and
retries the reset once without replaying saved rings when the first
attempt returns -EAGAIN.

> diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/rad=
eon/radeon_device.c
> index 9e4dc4531c90f..3bc90a29f6961 100644
> --- a/drivers/gpu/drm/radeon/radeon_device.c
> +++ b/drivers/gpu/drm/radeon/radeon_device.c

[ ... ]

> @@ -1863,3 +1858,27 @@ int radeon_gpu_reset(struct radeon_device *rdev)
>  	up_read(&rdev->exclusive_lock);
>  	return r;
>  }

[Severity: Medium]
Can concurrent command submissions fail with -EBUSY during the window
between the two reset attempts?

When the first attempt fails the GFX IB test, radeon_ib_ring_tests()
clears rdev->accel_working under the read lock.  radeon_gpu_reset_once()
then clears rdev->in_reset and drops exclusive_lock before the second
attempt calls radeon_resume() to restore rdev->accel_working.

CPU0                               CPU1
radeon_gpu_reset()
  radeon_gpu_reset_once(rdev, true)
    downgrade_write(&exclusive_lock)
    radeon_ib_ring_tests()
      rdev->accel_working =3D false
    rdev->in_reset =3D false
    up_read(&exclusive_lock)
                                   radeon_cs_ioctl()
                                     down_read(&exclusive_lock)
                                     if (!rdev->accel_working)
                                       return -EBUSY;  <-- spurious failure
  radeon_gpu_reset_once(rdev, false)
    down_write(&exclusive_lock)
    radeon_resume()
      rdev->accel_working =3D true

Because radeon_cs_ioctl() checks !rdev->accel_working before
rdev->in_reset, concurrent submissions arriving in that window fail with
-EBUSY instead of waiting for the retry, and RADEON_INFO_ACCEL_WORKING
transiently reports 0 while acceleration is still being recovered.

> +
> +/**
> + * radeon_gpu_reset - reset the asic
> + *
> + * @rdev: radeon device pointer
> + *
> + * Attempt to reset the GPU if it has hung (all asics).
> + *
> + * Return: 0 for success or an error on failure.
> + */
> +int radeon_gpu_reset(struct radeon_device *rdev)
> +{
> +	int r =3D radeon_gpu_reset_once(rdev, true);
> +
> +	/*
> +	 * -EAGAIN: the GFX IB test failed after replaying the saved rings and
> +	 * cleared accel_working, so the CS ioctl won't reset again. Reset once
> +	 * more without replaying the rings.
> +	 */
> +	if (r =3D=3D -EAGAIN)
> +		r =3D radeon_gpu_reset_once(rdev, false);
> +
> +	return r;
> +}

[Severity: High]
Will dropping exclusive_lock between the two attempts let a queued caller
preempt the no-replay retry with save_rings set to true?

While the first attempt runs radeon_ib_ring_tests() under the read lock,
other tasks that hit the same lockup queue on down_write(&exclusive_lock)
in radeon_gpu_reset_once(rdev, true).  Because rw_semaphore wakes writers
in FIFO order, a queued caller runs ahead of the second attempt.

When the GFX IB test fails, radeon_ib_ring_tests() force-completes only
ring 0 and returns without force-completing the other rings.

CPU0                               CPU1
radeon_gpu_reset()
  radeon_gpu_reset_once(rdev, true)
    ...
    downgrade_write(&exclusive_lock)
    radeon_ib_ring_tests()
      GFX IB fails; only ring 0
      force-completed
                                   radeon_gpu_reset()
                                     radeon_gpu_reset_once(rdev, true)
                                       down_write(&exclusive_lock)
                                         (waits in FIFO queue)
    rdev->needs_reset =3D true
    up_read(&exclusive_lock)
                                       acquires lock  <-- preempts retry
                                       replays non-GFX rings without ring 0
                                       DMA IB test fails; ring->ready =3D f=
alse
                                       rdev->needs_reset =3D false
                                       up_read(&exclusive_lock)
  radeon_gpu_reset_once(rdev, false)
    if (!rdev->needs_reset)
      return 0;

On R600+ GPUs, if the async DMA ring has a semaphore wait from
radeon_sync_rings() for a signal on the discarded GFX ring, its IB test
times out and clears ring->ready while radeon_ib_ring_tests() returns 0,
leaving radeon_bo_move() permanently falling back to CPU memcpy.

If replayed non-GFX commands fail the GFX IB test again, each queued
caller cascades through another full ASIC reset and IB-test timeout.

On R300-R520 GPUs with writeback enabled and a scratch_reg,
radeon_fence_driver_force_completion() updates only writeback memory, so
after radeon_suspend() disables writeback, radeon_fence_read() reads the
stale scratch_reg and replays the hung GFX ring again.

If a preempting reset fails permanently and clears rdev->needs_reset, the
second attempt sees !rdev->needs_reset and returns 0 instead of the error.

Tracking the no-replay state on rdev rather than as a local argument
would prevent queued callers from replaying rings ahead of the retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
reset-v1-0-7ad648958880@gmail.com?part=3D3
