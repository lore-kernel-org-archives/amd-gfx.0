Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F62606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9abvOV7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E71E110E783;
	Sun, 20 Dec 2026 11:25:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41B8D10E783;
 Sun, 20 Dec 2026 11:25:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BA4E4600F4;
 Sun, 20 Dec 2026 11:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555FB1F000D9;
 Sun, 20 Dec 2026 11:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765951;
 bh=H4t5aA8tMopvIfz/lKG20hzRcgIkFNJrY3VH2uPNjIQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F9abvOV7eGuVR7ZSWh+jw6u3rxW3F3inyKuEcFl4yU48A+Q1N8ifSJlV7Vg9x+qL3
 IQeGMvPREzBJPIhjyPSWtGmqdnbFHgle+d2dYYig67UMVN9VzLAdRzr3TH2WlbPeJM
 Z2J9bx3czWm3SO7o+KDi77rlZUavCFqfc/8QhgsUf6EQ8vig0c6IHxpDjwWpwJKvGj
 RhRaXL8dZpTejtRRgohbMe0hApdEeWYxvKrBf6JAUa4t22G7PYtHeekizbd3RHV4bV
 TlLxTtQP8LkJf6NQCDLMSN0VN9J7oQIl6hXd48UBX1qeAz9HX7/5DPO+vXv3vTzaZg
 XbBRwvXjFcAsQ==
Message-ID: <sashiko-outbox-280311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/5] drm/amdgpu: release the display lock when a
 GPU recovery fails
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218202232.1584120-3-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
 <20261218202232.1584120-3-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:25:50 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amd/display: ISM UAF and DM leaks on unload after failed
  GPU reset
- [High] drm/amd/display: stale cached_dc_state causes scanout DMA UAF
  after reset
- [Medium] drm/amdgpu: dc_lock leak and wrong-thread unlock in
  amdgpu_pci_slot_reset()
- [Medium] drm/amd/display: spurious dm_resume() on failed S3 suspend
  after reset
- [Medium] drm/amd/display: unlocked cached_dc_state release in
  non-reset dm_resume()
- [Medium] drm/amd/display: unlocked cached_dc_state release in
  non-reset dm_resume()
--

commit b07644961f6004474b921caf536afc912a31668e
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: release the display lock when a GPU recovery fails

This commit tracks when dm_suspend() holds dm->dc_lock for a GPU reset
and releases the lock on failed recovery paths while retaining
dm->cached_dc_state for the next successful reset.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index bd755f7d27b58..ca9be154f074c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -6543,6 +6563,7 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_d=
ev *pdev)
>  			list_for_each_entry(tmp_adev, &device_list, reset_list)
>  				amdgpu_device_unset_mp1_state(tmp_adev);
>  		}
> +		amdgpu_device_display_reset_failed(&device_list);
>  		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
>  		adev->pcie_reset_ctx.reset_prepared =3D false;
>  	}

[Severity: Medium]
Should amdgpu_device_display_reset_failed(&device_list) be called
unconditionally at the out label instead of only when r is non-zero?

On a multi-GPU XGMI hive, amdgpu_device_reinit_after_reset() iterates
over every device in device_list and overwrites r on each iteration.  If
an earlier device fails before phase 3 (skipping dm_resume()) and the
last device succeeds, amdgpu_device_asic_reset() returns 0.
amdgpu_pci_slot_reset() then takes the if (!r) branch, and
amdgpu_pci_resume() releases the reset lock without calling
amdgpu_device_display_reset_failed().

That leaves dm->dc_lock held by the AER thread and
dm->dc_lock_held_for_reset set on the failed device, deadlocking future
display commits and resets.  If a later amdgpu_device_gpu_recover() on
another thread reaches reset_unlock without re-entering dm_suspend()
(for example via job_signaled), amdgpu_dm_reset_failed() will also trip
lockdep_assert_held(&dm->dc_lock) and unlock dm->dc_lock from the wrong
thread.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c60..fd34f0453457f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> +void amdgpu_dm_reset_failed(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_display_manager *dm =3D &adev->dm;
> +
> +	if (!dm->dc_lock_held_for_reset)
> +		return;
> +
> +	lockdep_assert_held(&dm->dc_lock);
> +
> +	drm_warn(adev_to_drm(adev),
> +		 "display not resumed after the GPU reset, releasing the display lock\=
n");
> +
> +	/* Undo amdgpu_dm_ism_disable() in dm_suspend(), as dm_resume() does */
> +	amdgpu_dm_ism_enable(dm);
> +
> +	dm->dc_lock_held_for_reset =3D false;
> +	mutex_unlock(&dm->dc_lock);
> +}

[Severity: High]
Can re-enabling ISM work here while the display block stays suspended
cause a use-after-free on driver unload or PCI unbind?

When a GPU reset fails before dm_resume() completes (or fails at
dm_dmub_hw_init() in dm_resume()), DCE remains with status.hw =3D=3D false,
while amdgpu_dm_ism_enable() and unlocking dm->dc_lock allow vblank
disable workers or cursor updates to arm acrtc->ism.delayed_work and
sso_delayed_work again.

On a subsequent unbind or unload, amdgpu_device_ip_fini_early() skips
dm_hw_fini() and amdgpu_dm_fini() for any block with status.hw =3D=3D false,
so amdgpu_dm_ism_disable() never runs.  dm_sw_fini() frees dm->dmub_srv
and amdgpu_dm_crtc_destroy() frees struct amdgpu_crtc while ISM delayed
work can still fire, leading to a use-after-free on acrtc, adev, and
dmub_srv.  Skipping amdgpu_dm_fini() also leaks dm->dc, pinned kernel
BOs (dmub_bo, boot_time_crc_info.bo_ptr), and DM workqueues.

[ ... ]

> @@ -2020,6 +2095,19 @@ static int dm_resume(struct amdgpu_ip_block *ip_bl=
ock)
>  	int i, r, j;
>  	struct dc_commit_streams_params commit_params =3D {};
> =20
> +	/*
> +	 * In a GPU reset, dm_resume() can run without a completed dm_suspend()
> +	 * for that reset: the unwind of a failed suspend calls it before the
> +	 * ASIC reset when the display was left suspended by an earlier failed
> +	 * reset. dc_lock is not held and nothing was saved, so there is nothing
> +	 * to restore yet. Return an error, so that the block is not marked as
> +	 * resumed and the next successful reset suspends and restores it.
> +	 */
> +	if (amdgpu_in_reset(adev) && !dm->dc_lock_held_for_reset) {
> +		drm_warn(ddev, "display not suspended for this GPU reset, not resuming=
 it\n");
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can a failed non-reset suspend after an earlier failed GPU reset still
unwind into the full S3 resume path here?

After a failed GPU reset, DCE has status.hw =3D=3D false, dm->cached_state
is NULL, and amdgpu_dm_reset_failed() has already returned the ISM
delayed work disable count to 0.  If a later non-reset suspend fails in
dm_suspend() -> dm_cache_state() before suspending HDMI CEC, MST, IRQs,
or ISM, amdgpu_device_ip_suspend_phase1() unwinds via
amdgpu_device_ip_resume_phase3() -> dm_resume() because status.hw is
false.

Because amdgpu_in_reset(adev) is false, this guard is bypassed.  The S3
resume path then calls amdgpu_dm_ism_enable() on work items whose
disable count is already 0 (triggering WARN_ONCE in work_offqd_enable()),
runs unpaired HDMI CEC and MST resume, drops dm->cached_dc_state while
dm->cached_state is NULL, and marks status.hw true with 0 streams active
so a later GPU reset cannot restore the displays.

[ ... ]

> @@ -2107,6 +2197,15 @@ static int dm_resume(struct amdgpu_ip_block *ip_bl=
ock)
> =20
>  		return 0;
>  	}
> +	/*
> +	 * A state saved by a failed GPU reset is stale after a full resume,
> +	 * which restores the displays from the atomic state.
> +	 */
> +	if (dm->cached_dc_state) {
> +		dc_state_release(dm->cached_dc_state);
> +		dm->cached_dc_state =3D NULL;
> +	}

[Severity: Medium]
Does releasing dm->cached_dc_state here without dm->dc_lock race with
amdgpu_dm_release_stale_dc_state() and cause a double free?

Every other runtime access to dm->cached_dc_state holds dm->dc_lock,
whereas non-reset dm_resume() can run without frozen userspace (for
example via runtime resume or s3_debug_store()):

CPU0                              CPU1
dm_resume()
  if (dm->cached_dc_state)        amdgpu_dm_commit_streams()
                                    mutex_lock(&dm->dc_lock)
                                    amdgpu_dm_release_stale_dc_state()
                                      dc_state_release(dm->cached_dc_state)
                                      dm->cached_dc_state =3D NULL
                                    mutex_unlock(&dm->dc_lock)
  dc_state_release(P)             <-- double free / use-after-free
  dm->cached_dc_state =3D NULL

Acquiring dm->dc_lock around this check and release serializes it with
concurrent modesets.

[Severity: Medium]
Can this unlocked release of dm->cached_dc_state also race with a
concurrent GPU reset and trigger a NULL pointer dereference in
reset-path dm_resume()?

Non-reset dm_resume() callers do not hold adev->reset_domain->sem, so a
GPU reset can start after CPU0 passes the amdgpu_in_reset(adev) check:

CPU0                              CPU1
dm_resume()
  amdgpu_in_reset() =3D=3D 0
                                  amdgpu_device_gpu_recover()
                                    dm_suspend()
                                      mutex_lock(&dm->dc_lock)
                                      dm->cached_dc_state =3D copy(...)
                                      dm->dc_lock_held_for_reset =3D true
  dc_state_release(cached)
  dm->cached_dc_state =3D NULL
                                    dm_resume()
                                      dc_state =3D dm->cached_dc_state
                                      link_enc_cfg_copy(..., dc_state)
                                        <-- NULL pointer dereference

Holding dm->dc_lock here (and checking dm->dc_lock_held_for_reset) would
prevent non-reset dm_resume() from clearing a state owned by an active
reset.

[ ... ]

> +static void amdgpu_dm_release_stale_dc_state(struct amdgpu_display_manag=
er *dm,
> +					     struct drm_atomic_commit *state)
> +{
> +	struct drm_crtc_state *new_crtc_state;
> +	struct drm_crtc *crtc;
> +	int i;
> +
> +	lockdep_assert_held(&dm->dc_lock);
> +
> +	if (!dm->cached_dc_state)
> +		return;
> +
> +	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
> +		if (drm_atomic_crtc_needs_modeset(new_crtc_state)) {
> +			dc_state_release(dm->cached_dc_state);
> +			dm->cached_dc_state =3D NULL;
> +			return;
> +		}
> +	}
> +}

[Severity: High]
Can a non-modeset page flip after a failed GPU reset leave
dm->cached_dc_state pointing at a freed framebuffer BO and cause a
scanout DMA use-after-free on the next successful reset?

dm->cached_dc_state retains the dc_plane_state pointers from before the
failed reset, and each dc_plane_state holds the raw GPU address of its
framebuffer BO without pinning it.  On a fast page flip (FB_1 -> FB_2)
while the device is failed, amdgpu_dm_commit_streams() is not called,
and even when it runs for a non-modeset plane update, this helper keeps
dm->cached_dc_state because drm_atomic_crtc_needs_modeset() is false.

In amdgpu_dm_commit_planes(), update_planes_and_stream_state() returns
false early because dc->current_state has 0 streams, so
dc_plane_state->address is never updated to FB_2.  The commit still
completes and drm_atomic_helper_cleanup_planes() unpins and unrefs FB_1
so its memory can be freed or reallocated.  When a later GPU reset
succeeds, dm_suspend() reuses dm->cached_dc_state and
dm_gpureset_commit_state() programs display scanout to DMA-read from
FB_1's stale GPU address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202232.1584=
120-1-aaron.p.dyck@gmail.com?part=3D2
