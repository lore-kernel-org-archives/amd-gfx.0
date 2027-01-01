Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11696606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOHLg6mq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A425D10E8FE;
	Fri,  1 Jan 2027 00:29:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B12810E8FE;
 Fri,  1 Jan 2027 00:29:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C4921600E3;
 Fri,  1 Jan 2027 00:29:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530CB1F000C4;
 Fri,  1 Jan 2027 00:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798763357;
 bh=qSvy1Lwkof2yCFp22Pidc6CsG79B4mAOV8m3zu2kOtE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XOHLg6mq74ln/2I2oJLg41YFiinnA8m6qT9J6KCP2He7AJSJEcBaZDIq6e3yCMaMz
 X+FdCeue4dmp8oPlPUTirSpGLyIzbIlHtDtJg5zOWoCfg7GUGewJzgUvLRwLzmqQVE
 R58bB4YsQDHoJTscMh1/yFxsIHhdYnZsv+7FSoGUFmi4IWjovsBOzQSfR67tKtHwBN
 rYt2hCbjsBPNvHpvraCFlC0M4yK6cISbY92qNZ8gO7W0Ct4Yy0mIxci3J1Lzkjr04+
 16KIy+YWvwBj3R8BoLSm8sOQ7Wre2fw2exMVIyoVVrc3LNFFE/dUzLyKlD0AGWQK/A
 Cmv/PRcxmoAOA==
Message-ID: <sashiko-outbox-294383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 2/5] drm/amdgpu: release the display lock when a
 GPU recovery fails
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101000016.2000279-3-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
 <20270101000016.2000279-3-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:29:16 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amd/display: skipped amdgpu_dm_fini() causes UAF and leaks
  on unload
- [High] drm/amd/display: CRTC-off commits stall dead DMUB in
  amdgpu_dm_commit_streams()
- [High] drm/amd/display: amdgpu_dm_ism_commit_event() ignores
  dm->ism_disabled
- [Medium] drm/amd/display: unguarded dc_commit_streams() while
  display_reset_failed
- [Medium] drm/amd/display: stale cached_dc_state on overlay-to-native
  cursor switch
- [Medium] drm/amd/display: failed S3 dm_suspend() unwinds into full
  dm_resume()
- [Medium] drm/amd/display: missing abm_sent on !status drops
  cached_dc_state
- [Medium] drm/amd/display: dm_resume() clears display_reset_failed with
  0 streams
- [Medium] drm/amd/display: vblank refcount leak and stuck event after
  failed reset
- [Medium] drm/amd/display: atomic_remove_fb() fails on multi-CRTC or
  non-primary FBs
- [Medium] drm/amd/display: unguarded DMUB and IRQ calls in
  amdgpu_dm_commit_planes()
- [Medium] drm/amd/display: unsynchronized dm->ism_disabled races ISM
  quiesce and enable
- [Low] drm/amd/display: dc_lock lockdep recursion and order inversion
  on hive retry
--

commit ffc3a96ef36621734d64fcb2fc2254607acf10d3
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: release the display lock when a GPU recovery fails

This commit tracks when dm_suspend() holds dm->dc_lock for a GPU reset and
releases the lock on GPU recovery and PCI slot reset failure paths so later
resets and commits do not deadlock.  It also keeps the saved DC state for t=
he
next reset, rejects commits that leave CRTCs active while display recovery
has failed, updates saved plane addresses for in-flight flips, and tracks I=
SM
disable state.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c60..8ee583f8e7301 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -1225,6 +1234,16 @@ STATIC_IFN_KUNIT int dm_sw_fini(struct amdgpu_ip_b=
lock *ip_block)
>  	struct amdgpu_device *adev =3D ip_block->adev;
>  	struct dal_allocation *da;
> =20
> +	/*
> +	 * Saved by a GPU reset that failed before dm_resume(). hw_fini, and
> +	 * with it amdgpu_dm_fini(), is skipped for a block left suspended, so
> +	 * the state is still here and DC was not destroyed.
> +	 */
> +	if (adev->dm.cached_dc_state) {
> +		dc_state_release(adev->dm.cached_dc_state);
> +		adev->dm.cached_dc_state =3D NULL;
> +	}
> +
>  	list_for_each_entry(da, &adev->dm.da_list, list) {

[Severity: High]
Does skipping amdgpu_dm_fini() on unload after a failed reset leave active
workqueues and sysfs attributes behind that cause use-after-free?

When dm_suspend() leaves the display block with status.hw =3D=3D false,
amdgpu_device_ip_fini_early() skips dm_hw_fini() and amdgpu_dm_fini().
dm_sw_fini() then frees adev->dm.dmub_srv and drm_dev_put() frees adev while
resources torn down in amdgpu_dm_fini() remain live:

- hdcp_destroy() never removes the mode-0664 hdcp_srm sysfs attribute from
  &adev->dev->kobj, so any unprivileged reader after PCI unbind invokes
  srm_data_read() on freed adev (or unmapped module text after rmmod).
- drm_atomic_helper_shutdown() disables all CRTCs and calls
  dc_allow_idle_optimizations(dm->dc, true), which can schedule
  adev->dm.idle_workqueue->work; without amdgpu_dm_fini() disabling and
  flushing it (along with vblank_control_workqueue,
  hdmi_frl_status_polling_work, and HDCP delayed works), workers keep
  accessing dc_lock, dm->dc, and freed adev/dmub_srv.
- Pinned kernel BOs (dmub_bo and boot_time_crc_info.bo_ptr) and dm->dc are
  also leaked before GMC teardown.

[ ... ]

> @@ -1730,8 +1749,18 @@ static int dm_suspend(struct amdgpu_ip_block *ip_b=
lock)
>  	struct amdgpu_display_manager *dm =3D &adev->dm;
> =20
>  	if (amdgpu_in_reset(adev)) {
> +		bool saved_now =3D false;
> +		/* A failed reset leaves the ISM work disabled */
> +		bool ism_disabled_here =3D !dm->ism_disabled;
>  		enum dc_status res;
> =20
> +		/*
> +		 * A retry of the same reset (hive, -EAGAIN): this device was
> +		 * suspended and still holds dc_lock. Its state is saved.
> +		 */
> +		if (dm->dc_lock_held_for_reset)
> +			return 0;

[Severity: Low]
Can returning early here trigger a lockdep lock-order inversion warning on =
an
XGMI hive -EAGAIN retry?

On a multi-GPU DC-enabled hive (such as Vega 20), pass 1 of
amdgpu_device_asic_reset() acquires dev0->dm.dc_lock then dev1->dm.dc_lock =
on
the same thread (which also share one static lockdep class from
mutex_init()).  If amdgpu_device_reinit_after_reset() resumes dev0 (unlocki=
ng
dev0->dm.dc_lock) and then fails amdgpu_ib_ring_tests(dev0) with -EAGAIN
before resuming dev1, the retry acquires dev0->dm.dc_lock while
dev1->dm.dc_lock is still held, inverting the lock order relative to pass 1.

[ ... ]

> @@ -2020,6 +2113,20 @@ static int dm_resume(struct amdgpu_ip_block *ip_bl=
ock)
>  	int i, r, j;
>  	struct dc_commit_streams_params commit_params =3D {};
> =20
> +	/*
> +	 * In a GPU reset, dm_resume() can run without a completed dm_suspend()
> +	 * for that reset: the unwind of a failed suspend calls it before the
> +	 * ASIC reset when the display was left suspended by an earlier failed
> +	 * reset. dc_lock is not held for this reset, so the displays cannot be
> +	 * restored yet. A state saved by the earlier reset, if one is kept,
> +	 * stays for the next successful reset. Return an error, so that the
> +	 * block is not marked as resumed and that reset suspends and restores =
it.
> +	 */
> +	if (amdgpu_in_reset(adev) && !dm->dc_lock_held_for_reset) {
> +		drm_warn(ddev, "display not suspended for this GPU reset, not resuming=
 it\n");
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does this guard miss the unwind of a failed non-reset suspend when an earli=
er
GPU reset left the display suspended?

If a later S3 suspend calls dm_suspend() and dm_cache_state() fails,
dm_suspend() returns early with dm->cached_state =3D=3D NULL while status.h=
w is
still false from the earlier failed reset.  amdgpu_device_ip_suspend_phase1=
()
then unwinds via amdgpu_device_ip_resume_phase3() -> dm_resume() with
amdgpu_in_reset(adev) =3D=3D 0.

Because this guard only checks amdgpu_in_reset(adev), dm_resume() runs the
full S3 resume path, releases cached_dc_state, clears display_reset_failed,
runs unpaired HDMI CEC and MST resume calls, and returns 0 with 0 streams
committed while DRM CRTCs remain active.  Subsequent active-CRTC commits th=
en
hit DC ASSERT(false) and WARN_ON(!dm->display_reset_failed).

[ ... ]

> @@ -2097,6 +2208,8 @@ static int dm_resume(struct amdgpu_ip_block *ip_blo=
ck)
> =20
>  		amdgpu_dm_irq_resume_late(adev);
> =20
> +		WRITE_ONCE(dm->display_reset_failed, false);
> +		dm->dc_lock_held_for_reset =3D false;
>  		mutex_unlock(&dm->dc_lock);

[Severity: Medium]
Should display_reset_failed be cleared here when cached_dc_state was
discarded earlier and 0 streams were restored?

Whenever amdgpu_dm_update_saved_planes() releases cached_dc_state as stale
while DRM CRTCs remain active, the next successful reset copies the 0-stream
dc->current_state in dm_suspend() and commits 0 streams here.  Clearing
display_reset_failed then lets subsequent commits on those still-active CRT=
Cs
through amdgpu_dm_atomic_check(), causing DC ASSERT(false) on plane flips a=
nd
repeated WARN_ON(!dm->display_reset_failed) on connector property updates
until a full modeset.

In addition, the plane-removal loop in amdgpu_dm_update_saved_planes() does
not skip native cursor planes, so a combined flip that hides a native cursor
needlessly discards cached_dc_state even though the disable was already
written into the shared stream.

[ ... ]

> @@ -4030,6 +4155,84 @@ static void dm_release_self_refresh(struct amdgpu_=
display_manager *dm,

[ ... ]

> +	/* A plane that leaves the CRTC would stay in the saved state */
> +	for_each_oldnew_plane_in_state(state, plane, old_plane_state,
> +				       new_plane_state, i) {
> +		if (old_plane_state->crtc =3D=3D pcrtc && old_plane_state->fb &&
> +		    (new_plane_state->crtc !=3D pcrtc || !new_plane_state->fb))
> +			goto stale;
> +	}
> +
> +	for (i =3D 0; i < count; i++) {
> +		if (updates[i].plane_info || updates[i].scaling_info)
> +			goto stale;
> +
> +		for (j =3D 0; j < status->plane_count; j++)
> +			if (status->plane_states[j] =3D=3D updates[i].surface)
> +				break;
> +		if (j =3D=3D status->plane_count)
> +			goto stale;
> +	}

[Severity: Medium]
Can an in-flight overlay-to-native cursor transition leave a removed overlay
cursor plane in cached_dc_state pointing to an unpinned framebuffer?

When a commit switches a CRTC from DM_CURSOR_OVERLAY_MODE to
DM_CURSOR_NATIVE_MODE, dm_update_plane_state() removes the overlay cursor
dc_plane_state from dm_state->context while leaving the primary plane point=
er
unchanged.  If dc_commit_streams() fails on the unresumed hardware,
amdgpu_dm_commit_planes() only sets stream_update_needed for
NATIVE-to-OVERLAY transitions, and the cursor plane still has crtc =3D=3D p=
crtc
and fb !=3D NULL.

For a cursor-only commit, planes_count is 0 so amdgpu_dm_update_saved_plane=
s()
is skipped; if the primary plane also flips, neither loop above detects the
cursor_mode change or the orphaned overlay plane in status->plane_states[].
The old cursor framebuffer is then unpinned while cached_dc_state still
references it, so the next successful GPU reset scans out unpinned memory.

[ ... ]

> @@ -4423,11 +4640,13 @@ static void amdgpu_dm_commit_planes(struct drm_at=
omic_commit *state,
>  			dc_exit_ips_for_hw_access(dm->dc);
>  			sr_hold =3D dm_hold_self_refresh(dm, acrtc_state->stream);
>  		}
> -		update_planes_and_stream_adapter(dm->dc,
> -					 planes_count,
> -					 acrtc_state->stream,
> -					 stream_update_needed ? &bundle->stream_update : NULL,
> -					 bundle->surface_updates);
> +		if (!dm->display_reset_failed ||
> +		    dc_stream_get_status(acrtc_state->stream))
> +			update_planes_and_stream_adapter(dm->dc,
> +							 planes_count,
> +							 acrtc_state->stream,
> +							 stream_update,
> +							 bundle->surface_updates);
>  		dm_release_self_refresh(dm, acrtc_state->stream, sr_hold);
>  		updated_planes_and_streams =3D true;

[Severity: Medium]
Are the surrounding DMUB and interrupt calls in amdgpu_dm_commit_planes()
also unsafe when display_reset_failed is set?

While update_planes_and_stream_adapter() is skipped above, an in-flight
commit still runs dc_exit_ips_for_hw_access() and synchronous PSR/Replay
waits (on PSR-SU dirty-rect changes, immediate flips, ABM updates, and
amdgpu_dm_enable_self_refresh()) against uninitialized DMUB, which stalls f=
or
500 ms with IRQs disabled in dm_execute_dmub_cmd() and busy-waits for ~30.5=
 s
under dc_lock in set_psr_enable() / dmub_psr_get_state().  On DCE,
dm_update_pflip_irq_state() also reprograms pageflip interrupts in hardware
while the display block is suspended.

[Severity: Medium]
When update_planes_and_stream_adapter() is skipped here, does this leak a
vblank reference and strand acrtc->event?

Earlier in amdgpu_dm_commit_planes(), dm_arm_vblank_event_pre_programming()
acquires a vblank reference via drm_crtc_vblank_get().  On DCE,
dm_arm_vblank_event() has already moved state->event to acrtc->event and set
AMDGPU_FLIP_SUBMITTED before this point; on DCN, a cursor-only commit with =
an
event arms acrtc->event afterwards without setting AMDGPU_FLIP_SUBMITTED,
bypassing the optimistic-delivery block.

Because display interrupts are disabled and no flip is programmed, no IRQ
delivers acrtc->event or calls drm_crtc_vblank_put(), causing a 10-second
flip_done timeout, a leaked vblank refcount, and a stranded event.

[ ... ]

> @@ -5046,6 +5293,7 @@ static void amdgpu_dm_commit_streams(struct drm_ato=
mic_commit *state,
> =20
>  	dm_enable_per_frame_crtc_master_sync(dc_state);
>  	mutex_lock(&dm->dc_lock);
> +	amdgpu_dm_release_stale_dc_state(dm, state);
>  	dc_exit_ips_for_hw_access(dm->dc);
>  	WARN_ON(!dc_commit_streams(dm->dc, &params));

[Severity: High]
Can accepted all-CRTC-off commits stall on uninitialized DMUB in
amdgpu_dm_commit_streams() while display_reset_failed is set?

amdgpu_dm_atomic_check() admits commits that leave all CRTCs inactive (for
client teardown, S3 suspend, or unload) while DMUB is uninitialized and
PSR/Replay feature flags remain set.  amdgpu_dm_commit_streams() then calls
amdgpu_dm_pause_self_refresh() and amdgpu_dm_mod_power_update_streams() with
wait=3Dtrue, holding dm->dmub_lock with local IRQs disabled for 500 ms in
dm_execute_dmub_cmd() and busy-waiting ~30.5 s under dc_lock in
set_psr_enable() / dmub_psr_get_state() with ASSERT(0) splats.

Right after dc_commit_streams(), dc_allow_idle_optimizations(dm->dc, true)
also sets dc_dmub_srv->idle_allowed =3D true against dead DMUB, which sends
later IPS exit paths into unbounded udelay(1) loops in
dc_dmub_srv_exit_low_power_state().

[Severity: Medium]
Should dc_commit_streams() and the post-modeset hardware setup also be
guarded when display_reset_failed is true and params.stream_count > 0?

An in-flight modeset or plane-topology commit that passed atomic_check befo=
re
the reset failed still runs dc_exit_ips_for_hw_access() and
dc_commit_streams() on the unresumed display block, then starts
hdmi_frl_status_polling_work, sets panel backlight, re-enables display
interrupts via manage_dm_interrupts(), and runs mod_power/PSR/Replay setup.
Even if dc_commit_streams() fails, amdgpu_dm_release_stale_dc_state() has
already dropped cached_dc_state while acrtc->enabled and interrupts are left
enabled for an uncommitted stream.

[ ... ]

> @@ -5583,13 +5824,39 @@ static void amdgpu_dm_atomic_commit_tail(struct d=
rm_atomic_commit *state)
>  		dummy_updates =3D kzalloc(sizeof(struct dc_surface_update) * MAX_SURFA=
CES, GFP_KERNEL);
>  		if (!dummy_updates)
>  			continue;
> +
> +		mutex_lock(&dm->dc_lock);
> +
> +		/*
> +		 * The status is part of the DC state, which only changes with
> +		 * dc_lock held. After a failed reset the stream is not in it.
> +		 */
> +		status =3D dc_stream_get_status(dm_new_crtc_state->stream);
> +		if (!status) {
> +			WARN_ON(!dm->display_reset_failed);
> +
> +			/*
> +			 * The other changes are already in the stream. Keep the
> +			 * HDR packet there too, for the restore after the next
> +			 * good reset.
> +			 */
> +			if (hdr_changed)
> +				dm_new_crtc_state->stream->hdr_static_metadata =3D
> +					hdr_packet;
> +
> +			mutex_unlock(&dm->dc_lock);
> +			kfree(dummy_updates);
> +			continue;
> +		}

[Severity: Medium]
Does continuing here without setting abm_sent cause amdgpu_dm_commit_planes=
()
to drop cached_dc_state on an ABM change?

When an in-flight commit changes abm_level, amdgpu_dm_atomic_check() adds t=
he
affected planes, and the connector loop writes the new abm_level into the
stream before hitting this continue.  Because abm_sent stays false,
amdgpu_dm_commit_planes() later sets bundle->stream_update.abm_level and
stream_update_needed =3D true, which makes amdgpu_dm_update_saved_planes()
discard cached_dc_state and triggers dc_exit_ips_for_hw_access() and
dm_hold_self_refresh() on the unresumed hardware.

[ ... ]

> @@ -6602,6 +6869,39 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_check(struct=
 drm_device *dev,
>  		goto fail;
>  	}
> =20
> +	/*
> +	 * A GPU reset failed before the displays were restored: the DC state
> +	 * saved for the next reset must stay the state of the displays. Reject
> +	 * a commit after which a CRTC of the commit is active. A commit that
> +	 * allows a modeset is also rejected when any CRTC of the device is
> +	 * active after it. A commit after which no CRTC is active is accepted.
> +	 * -EINVAL lets atomic_remove_fb() retry with the CRTC turned off.
> +	 */
> +	if (READ_ONCE(adev->dm.display_reset_failed)) {
> +		bool active =3D false;
> +
> +		if (state->allow_modeset) {
> +			drm_for_each_crtc(crtc, dev) {
> +				new_crtc_state =3D drm_atomic_get_crtc_state(state, crtc);
> +				if (IS_ERR(new_crtc_state)) {
> +					ret =3D PTR_ERR(new_crtc_state);
> +					goto fail;
> +				}
> +				active |=3D new_crtc_state->active;
> +			}
> +		} else {
> +			for_each_new_crtc_in_state(state, crtc, new_crtc_state, i)
> +				active |=3D new_crtc_state->active;
> +		}
> +
> +		if (active) {
> +			drm_dbg_atomic(dev,
> +				       "display not resumed after a GPU reset, commit rejected\n");
> +			ret =3D -EINVAL;
> +			goto fail;
> +		}
> +	}

[Severity: Medium]
Does checking every CRTC on the device when allow_modeset is set leave
framebuffers pinned on multi-CRTC setups or non-primary planes during
drm_framebuffer_remove()?

atomic_remove_fb() only disables the CRTC whose primary plane owns the
removed framebuffer.  On a multi-CRTC setup, disabling CRTC 0 still leaves
CRTC 1 active, so both passes of atomic_remove_fb() fail with -EINVAL (and
removing CRTC 1's framebuffer then sees CRTC 0 still active and fails too);
removing an overlay or cursor framebuffer never disables the CRTC at all.
Beyond the WARN() in drm_framebuffer_remove(), those framebuffers and their
GEM BOs remain attached to plane->state->fb and pinned in memory until all
CRTCs are turned off together or a later reset/resume succeeds.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> index 593f370d38acf..51cba946dbe27 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
> @@ -590,6 +590,11 @@ void amdgpu_dm_ism_disable(struct amdgpu_display_man=
ager *dm)
>  	 */
>  	lockdep_assert_not_held(&dm->dc_lock);
> =20
> +	/* A failed GPU reset leaves the work disabled: do not disable it twice=
 */
> +	if (dm->ism_disabled)
> +		return;
> +	dm->ism_disabled =3D true;
> +
>  	drm_for_each_crtc(crtc, dm->ddev) {
>  		acrtc =3D to_amdgpu_crtc(crtc);
>  		ism =3D &acrtc->ism;

[Severity: Medium]
Can setting dm->ism_disabled without a lock before disable_delayed_work_syn=
c()
finishes let amdgpu_dm_fini() destroy DC while an ISM worker is still runni=
ng?

CPU0 (reset_domain->wq)           CPU1 (PCI remove / unload)
dm_suspend()                      amdgpu_dm_fini()
  amdgpu_dm_ism_disable()
    dm->ism_disabled =3D true
    disable_delayed_work_sync()
      [waits for active worker]
                                    amdgpu_dm_ism_disable()
                                      if (dm->ism_disabled) return;
                                    amdgpu_dm_destroy_drm_device()
                                    dc_destroy(&adev->dm.dc)
                                    mutex_destroy(&adev->dm.dc_lock)
  <ISM worker resumes>
    mutex_lock(&dm->dc_lock)  <-- use-after-free

dm->ism_disabled has no shared lock between amdgpu_dm_ism_disable() (called
without dc_lock) and amdgpu_dm_ism_enable() (called under dc_lock), and
callers of amdgpu_dm_ism_disable() are not mutually serialized against
reset_domain->wq.  Two concurrent callers can also both see
ism_disabled =3D=3D false and double-disable the work, leaving work->disabl=
e_depth
at 2 so the next amdgpu_dm_ism_enable() leaves ISM permanently disabled.

[Severity: High]
Does amdgpu_dm_ism_commit_event() still drive the ISM state machine into id=
le
optimizations against uninitialized DMUB while dm->ism_disabled is set?

amdgpu_dm_ism_disable() only disables the delayed work items, while
amdgpu_dm_ism_commit_event() never checks dm->ism_disabled or
dm->display_reset_failed.  Once amdgpu_dm_reset_failed() releases dc_lock,
amdgpu_dm_crtc_vblank_control_worker() on vblank disable calls
amdgpu_dm_ism_commit_event(..., DM_ISM_EVENT_ENTER_IDLE_REQUESTED).

When dm_ism_get_idle_allow_delay() returns 0 (the normal steady state),
DM_ISM_EVENT_IMMEDIATE synchronously transitions into OPTIMIZED_IDLE without
using any delayed work, calling amdgpu_dm_sw_counter_freeze() on unresumed
OTG hardware and dc_allow_idle_optimizations(dm->dc, true) on uninitialized
DMUB.  That sets dc_dmub_srv->idle_allowed =3D true, so the next IPS exit in
dc_dmub_srv_exit_low_power_state() hits ASSERT(0) and can spin indefinitely
in its unbounded udelay(1) loops.  When the delay is non-zero, the FSM also
transitions into HYSTERESIS_WAITING while mod_delayed_work() is dropped,
leaving it stuck without an armed timer after dm_resume() re-enables ISM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101000016.2000=
279-1-aaron.p.dyck@gmail.com?part=3D2
