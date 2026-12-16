Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA2D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgm8mZ7r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28E3310E2C3;
	Wed, 16 Dec 2026 14:42:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9534F10E2C3;
 Wed, 16 Dec 2026 14:42:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6536B44326;
 Wed, 16 Dec 2026 14:42:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19FA21F00936;
 Wed, 16 Dec 2026 14:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432125;
 bh=AudQ38SerIRnWgZUlOYtVp56DSn+2bZ2K5SUQTEKI1U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hgm8mZ7rCWqqVOMsuUzBvkkS5cWi5TO6a3+F0uMmOQDqrewR4yB9tQtNCNXOnjbY9
 gwbvnwobIc5ZfwS7gGpH+VR6oWvCUSNmWp1bn4n27X0/lhYn6Rti5y4gS/yh5VlLwh
 G2p+6OQceWEX/YBO/DU3iNVWly1lw3qnNI7B7ERxB92wiidyM4LguzJTH+2OR7oBlo
 hpa/rfEjrRzYXPvm9QYfbSD2gCbWnb3QANTz5IzCZYp1If6YufhF40eRKcMeP6UXoJ
 spkBP3i/iJ6uwKaItuOWKtd+bQI+5Fki1l42+QnE2VY7S6wJ8DsJWiufZxQ3Z2BTGj
 WBFH3VLr+cFzw==
Message-ID: <sashiko-outbox-273240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] drm/amdgpu: release the display lock when a GPU
 recovery fails
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216135941.1116114-3-aaron.p.dyck@gmail.com>
References: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
 <20261216135941.1116114-3-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:42:04 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amdgpu: self-deadlock on dm->dc_lock across -EAGAIN retry
  in asic_reset()
- [Medium] drm/amdgpu: cross-thread unlock of dm->dc_lock after failed
  PCI slot reset
- [Medium] drm/amdgpu: gating display lock cleanup on if (r) leaks
  dc_lock on XGMI reset
- [Medium] drm/amdgpu: follow-up dm_suspend() failure runs dm_resume()
  before ASIC reset
- [Medium] drm/amd/display: freeing cached_dc_state breaks display
  recovery after reset
- [Low] drm/amd/display: missing kernel-doc for dc_lock_held_for_reset
  member
--

commit 029b51054e15260e15a779412e708d681c3d5b46
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: release the display lock when a GPU recovery fails

This commit tracks reset-time acquisition of dm->dc_lock with a new
dc_lock_held_for_reset flag and releases cached_dc_state and dc_lock at
reset_unlock in amdgpu_device_gpu_recover() when GPU recovery fails.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 01096b69aa4f0..6ee158d9c94c1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -6600,8 +6617,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device=
 *adev,
>  skip_sched_resume:
>  	amdgpu_device_gpu_resume(adev, &device_list, need_emergency_restart);
>  reset_unlock:
> -	if (r)
> +	if (r) {
>  		amdgpu_device_clear_asic_reset_res(&device_list);
> +		amdgpu_device_display_reset_failed(&device_list);
> +	}
>  	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
>  	amdgpu_ras_post_reset(adev, &device_list);
>  end_reset:

[Severity: High]
Can an -EAGAIN retry inside amdgpu_device_asic_reset() still self-deadlock
on dm->dc_lock before execution ever reaches reset_unlock?

When amdgpu_dm_commit_zero_streams() fails, dm_suspend() returns -EINVAL
with dm->dc_lock held and dm->cached_dc_state allocated, and
amdgpu_ip_block_suspend() leaves the DCE block's status.hw set to true.
amdgpu_device_asic_reset() still proceeds into amdgpu_do_asic_reset() ->
amdgpu_device_reinit_after_reset(), which skips every IP block (including
dm_resume()) because status.hw is still true, fails amdgpu_ib_ring_tests()
with -EAGAIN, and jumps to retry.

On retry, amdgpu_device_ip_suspend_phase1() re-enters dm_suspend() on the
same thread without checking status.hw and deadlocks on
mutex_lock(&dm->dc_lock), also leaking dm->cached_dc_state.  In a multi-GPU
XGMI hive, an IB test failure on an earlier device similarly returns -EAGAIN
before later devices run dm_resume(), causing the retry to self-deadlock in
dm_suspend().

Releasing cached_dc_state and unlocking dm->dc_lock on dm_suspend()'s error
path (and dm_resume()'s DMUB init failure path), and running
amdgpu_device_display_reset_failed() inside amdgpu_device_asic_reset()
before retrying or returning an error, would avoid this.

[Severity: Medium]
Can gating amdgpu_device_display_reset_failed() on if (r) still leak
dm->dc_lock on a multi-GPU XGMI reset?

If dm_suspend() fails amdgpu_dm_commit_zero_streams(),
amdgpu_device_asic_reset() stores -EINVAL in tmp_adev->asic_reset_res and
continues into amdgpu_do_asic_reset().  For an XGMI hive,
amdgpu_device_xgmi_reset_func() overwrites adev->asic_reset_res with 0 when
the hardware reset succeeds; with DCE status.hw still true, dm_resume() is
skipped, and if amdgpu_ib_ring_tests() returns 0 (for example when rings
have sched.ready false), recovery reaches reset_unlock with r =3D=3D 0 while
dm->dc_lock stays held.

Calling amdgpu_device_display_reset_failed() unconditionally at reset_unlock
avoids this leak, since dm_resume() already clears dc_lock_held_for_reset on
a normal resume.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 2328c1aa0ead1..3da9bbaa19578 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -3247,6 +3248,49 @@ static int dm_suspend(struct amdgpu_ip_block *ip_b=
lock)
>  	return 0;
>  }
> =20
> +/**
> + * amdgpu_dm_reset_failed - release dc_lock after a failed GPU reset
> + *
> + * @adev: amdgpu_device pointer
> + *
> + * dm_suspend() takes dc_lock and caches the DC state for a GPU reset.
> + * dm_resume() restores the state and releases dc_lock. If the reset fai=
ls
> + * before dm_resume() runs, or dm_resume() returns early, dc_lock stays =
held.
> + * The next GPU reset then blocks in dm_suspend(), and so does every dis=
play
> + * commit on the device.
> + *
> + * Drop the cached state and release dc_lock. The hardware is not access=
ed.
> + * The display stays off until a later successful reset resumes it.
> + *
> + * Called from amdgpu_device_gpu_recover() on the failure path, with the=
 reset
> + * domain still locked.
> + */
> +void amdgpu_dm_reset_failed(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_display_manager *dm =3D &adev->dm;
> +
> +	/*
> +	 * dc_lock is held exactly while dm_suspend() has set this flag and
> +	 * dm_resume() has not yet cleared it. Keying on cached_dc_state would
> +	 * skip the unlock when dc_state_create_copy() returned NULL.
> +	 */
> +	if (!dm->dc_lock_held_for_reset)
> +		return;
> +
> +	lockdep_assert_held(&dm->dc_lock);

[Severity: Medium]
Can a failed PCI slot reset cause amdgpu_dm_reset_failed() to unlock
dm->dc_lock from a thread that does not own it?

AER thread                         Recovery thread
amdgpu_pci_slot_reset()
  amdgpu_device_asic_reset()
    dm_suspend()
      mutex_lock(&dm->dc_lock)
      dc_lock_held_for_reset =3D true
  /* reset fails, asic_reset_res !=3D 0 */
  amdgpu_device_recovery_put_reset_lock()
                                   amdgpu_device_gpu_recover()
                                     /* job already signaled */
                                     goto skip_hw_reset
                                     amdgpu_device_sched_resume()
                                       /* sees stale asic_reset_res */
                                     goto reset_unlock
                                     amdgpu_dm_reset_failed()
                                       lockdep_assert_held(&dm->dc_lock)
                                       mutex_unlock(&dm->dc_lock)
                                         <-- non-owner unlock

amdgpu_pci_slot_reset() does not call amdgpu_device_display_reset_failed()
or clear asic_reset_res before releasing the reset lock, so a later recovery
on another thread can reach reset_unlock with r !=3D 0 without entering
dm_suspend(), tripping lockdep_assert_held(&dm->dc_lock) and unlocking a
mutex owned by the AER thread.  Running the cleanup inside
amdgpu_device_asic_reset() (or on amdgpu_pci_slot_reset()'s error path)
before releasing the reset lock would prevent this.

> +
> +	drm_warn(adev_to_drm(adev),
> +		 "GPU reset failed before the display was resumed, releasing the displ=
ay lock\n");
> +
> +	if (dm->cached_dc_state) {
> +		dc_state_release(dm->cached_dc_state);
> +		dm->cached_dc_state =3D NULL;
> +	}

[Severity: Medium]
Does freeing dm->cached_dc_state here prevent a later successful GPU reset
from resuming the display, contradicting the kernel-doc and commit message?

dm_suspend() replaces dm->dc->current_state with a 0-stream state after
copying it into dm->cached_dc_state.  Once amdgpu_dm_reset_failed() drops
cached_dc_state, a later dm_suspend() copies that 0-stream current_state, so
a subsequent successful dm_resume() commits 0 streams and never re-enables
PFLIP, VBLANK, or VUPDATE interrupts until userspace triggers a full modeset
or an S3 suspend/resume cycle.

Unlocking dm->dc_lock with an empty dm->dc->current_state while DRM still
considers CRTCs active also causes subsequent non-modeset plane commits to
hit ASSERT(false) in update_planes_and_stream_state() and connector property
updates to hit WARN_ON(!status) in amdgpu_dm_atomic_commit_tail().

In addition, on battery power (DC_POWER_SOURCE_DC), a follow-up dm_suspend()
passes a zero-initialized power_source (DC_POWER_SOURCE_AC) in
amdgpu_dm_commit_zero_streams(), bypassing the early return in
dc_commit_streams() and issuing a stream commit against unresumed DC/DMUB
hardware.

> +
> +	dm->dc_lock_held_for_reset =3D false;
> +	mutex_unlock(&dm->dc_lock);
> +}

[Severity: Medium]
Can unlocking dm->dc_lock while DCE status.hw remains false cause a
follow-up dm_suspend() failure to run dm_resume() before the ASIC reset?

After a failed reset, amdgpu_dm_reset_failed() releases dm->dc_lock while
the DCE block still has status.hw =3D=3D false.  On a follow-up recovery,
amdgpu_device_ip_suspend_phase1() enters dm_suspend() without checking
status.hw; if amdgpu_dm_commit_zero_streams() fails, its unwind path calls
amdgpu_device_ip_resume_phase3(), which sees DCE status.hw =3D=3D false and
invokes dm_resume() before amdgpu_do_asic_reset().

If dm_resume() succeeds during unwind, it unlocks dm->dc_lock, re-enables
display IRQs, and sets DCE status.hw =3D true right before the hardware res=
et,
allowing concurrent display commits to race with the ASIC reset and causing
post-reset phase 3 to skip dm_resume().  If dc_state_create_copy() returned
NULL in dm_suspend(), entering dm_resume() during unwind passes a NULL
dc_state to link_enc_cfg_copy() and causes a NULL pointer dereference.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index d15812d51d728..6c78a35d6b53c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -586,6 +586,12 @@ struct amdgpu_display_manager {
> =20
>  	struct drm_atomic_state *cached_state;
>  	struct dc_state *cached_dc_state;
> +	/*
> +	 * Set by dm_suspend() when it takes dc_lock for a GPU reset, cleared
> +	 * by dm_resume() before it unlocks. cached_dc_state cannot serve as
> +	 * this marker: it may be NULL while dc_lock is held.
> +	 */
> +	bool dc_lock_held_for_reset;

[Severity: Low]
Documentation/gpu/amdgpu/display/display-manager.rst processes amdgpu_dm.h
with kernel-doc, so adding dc_lock_held_for_reset with a plain /* ... */
comment instead of kernel-doc syntax (or documenting @dc_lock_held_for_reset
in the struct header block) will trigger a scripts/kernel-doc warning on W=
=3D1
or htmldocs builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135941.1116=
114-1-aaron.p.dyck@gmail.com?part=3D2
