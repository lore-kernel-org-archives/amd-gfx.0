Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081C1606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 18:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbSXQfzd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9002E10E2F4;
	Sun, 20 Dec 2026 18:56:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0314E10E2F4;
 Sun, 20 Dec 2026 18:56:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D845E600FC;
 Sun, 20 Dec 2026 18:56:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C22A1F000D9;
 Sun, 20 Dec 2026 18:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797792976;
 bh=MYpd35FK9UleRZlunnSnoZSC4I6K2MZdadatGgYGSsE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cbSXQfzd7VLK3fBEivsqmeeqOpX3HxIL/Pi8ITNkl0vYrRgcq0VLQLu7aJbm5phOC
 S4wbEsLBk/tHh0qcUoPSL314G9WMOHiw0rEtcTbrx8U9aLa2Bowab8I5dC4k4v6IUo
 17eVsXDWhEgKgEkCzrPBnm/8Nyz4GrCELkjKUuTWt/Xx2AlgYmX4g5zvLyWJt4LrGl
 jljewXVEoB+zjSkfMDak5bEaTbfeUMiVSD+9jAgn3442NeF7Wj51BpYna0XTHZnkFz
 ZZvRxYPCGrsxzlHR8gzEjFVENXjmA8TXQM/c101b7zKigrQqNruqZYPyvgXrAvC9pl
 8E88w45dNPnoA==
Message-ID: <sashiko-outbox-280629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/amd/display: Check the FRL link again while
 a Samsung TV wakes up
To: =?utf-8?b?QW5kcnplaiBQacSFdHlzemVr?= <andrzej.piatyszek@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220183843.344130-3-andrzej.piatyszek@gmail.com>
References: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
 <20261220183843.344130-3-andrzej.piatyszek@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:56:16 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] drm/amd/display: amdgpu_dm_wait_for_frl_sink() drops sink on
  EDID fail
- [Medium] drm/amd/display: dm_frl_should_wait() misses DC
  is_hdmi_frl_in_use() checks
- [Medium] drm/amd/display: TOCTOU with dm_hw_fini() crashes
  amdgpu_dm_i2c_xfer()
- [Medium] drm/amd/display: amdgpu_dm_wait_for_frl_sink() deadlocks on
  GPU reset
- [Medium] drm/amd/display: FRL wake wait races dm_suspend() into D3
  hardware access
- [Medium] drm/amd/display: dc_lock held across FRL retries stalls
  commits and boot cap
- [Medium] drm/amd/display: synchronous FRL wait blocks delayed_hpd_wq
  and suspend flush
- [Medium] drm/amd/display: frl_wake_gave_up latches permanently and
  stalls on rate cap
- [Medium] drm/amd/display: FRL wake wait bypassed on S3/S4 resume and
  HPD debounce
- [Low] drm/amd/display: unmarked stores race READ_ONCE() in
  dm_frl_wait_allowed()
- [Low] drm/amd/display: KUnit FRL wake tests sleep 1s each as
  normal-speed cases
--

commit 5f0f40a9901ff75e1fb8f4c83be86c6c0f2b7736
Author: Andrzej Pi=C4=85tyszek <andrzej.piatyszek@gmail.com>

drm/amd/display: Check the FRL link again while a Samsung TV wakes up

This commit adds a frl_wake_timeout_ms panel quirk for the Samsung QE65Q80T
TV and retries dc_link_detect() every second during boot and hotplug until
HDMI FRL trains at the sink's advertised rate or the timeout expires.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c60..b4d63eab8c6d5 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> +	/*
> +	 * DC drives FRL on one HDMI link at a time. While another link has an
> +	 * FRL stream, DC links this sink without FRL training, so waiting can't
> +	 * help.
> +	 */
> +	for (i =3D 0; state && i < state->stream_count; i++) {
> +		if (state->streams[i]->link !=3D link &&
> +		    dc_is_hdmi_frl_signal(state->streams[i]->signal))
> +			return false;
> +	}

[Severity: Medium]
Does dm_frl_should_wait() miss the other conditions where DC's
is_hdmi_frl_in_use() disables FRL training?

In link_detection.c, is_hdmi_frl_in_use() also returns true when another li=
nk
already has a local_sink with SIGNAL_TYPE_HDMI_FRL even with zero active
streams (for example, another HDMI 2.1 display probed earlier at boot), or
when two HDMI streams are active and either uses FRL.  In those cases DC
forces frl_verified_link_cap.frl_link_rate to 0, so waiting loops until
timeout, stalling boot or hotplug and latching frl_wake_gave_up on hotplug.

[ ... ]

> +	return drm_scdc_readb(&aconnector->i2c->base, SCDC_SINK_VERSION,
> +			      &version) =3D=3D 0 && version;
> +}

[Severity: Medium]
Can this drm_scdc_readb() call race with dm_hw_fini() and crash in
amdgpu_dm_i2c_xfer()?

During shutdown or device unbind, dm_hw_fini() releases i2c_devres_group
without holding dc_lock and before amdgpu_dm_fini() drains delayed_hpd_wq or
flushes low-IRQ HPD workers.  That runs i2c_del_adapter(), which zeroes
adap->dev (including driver_data), so amdgpu_dm_i2c_xfer() gets NULL from
i2c_get_adapdata() and dereferences i2c->ddc_service:

CPU0 (HPD worker)                 CPU1 (shutdown/unbind)
dm_frl_wait_allowed() -> true
                                  adev->shutdown =3D true
                                  dm_hw_fini()
                                    devres_release_group(i2c_devres_group)
                                      i2c_del_adapter()
                                        memset(&adap->dev, 0, ...)
drm_scdc_readb(&aconnector->i2c->base, ...)
  amdgpu_dm_i2c_xfer()
    i2c =3D i2c_get_adapdata(...)   /* NULL */
    i2c->ddc_service              <-- NULL pointer dereference

Similarly, if the worker is preempted after dm_frl_wait_allowed() in
amdgpu_dm_wait_for_frl_sink(), amdgpu_dm_fini() can destroy dmub_srv and fr=
ee
dmub_notify and dmub_bo before draining delayed_hpd_wq, causing
dc_exit_ips_for_hw_access() or dc_link_detect() to use freed DMUB state.

> +
> +static bool dm_frl_wait_allowed(struct amdgpu_device *adev)
> +{
> +	/*
> +	 * A suspend and a GPU reset both wait for the hotplug work to finish,
> +	 * and a shutdown removes the DDC buses that the next check would use.
> +	 */
> +	return !READ_ONCE(adev->shutdown) && !READ_ONCE(adev->in_suspend) &&
> +	       !amdgpu_in_reset(adev);
> +}

[Severity: Low]
Should the concurrent writers to adev->shutdown and adev->in_suspend in
amdgpu_device.c (amdgpu_device_fini_hw(), amdgpu_device_suspend(), and
amdgpu_device_resume()) be updated to use WRITE_ONCE()?

Right now those stores are plain unmarked writes, so pairing them with
lockless READ_ONCE() here causes a KCSAN data race warning.

[ ... ]

> +unsigned int amdgpu_dm_frl_wake_wait_ms(struct amdgpu_device *adev,
> +					struct dc_link *link,
> +					enum dc_detect_reason reason, bool detected)
> +{
> +	struct amdgpu_dm_connector *aconnector =3D link->priv;
> +
> +	if (!detected || !aconnector || !link->local_sink ||
> +	    !dm_frl_wait_allowed(adev))
> +		return 0;
> +
> +	if (link->frl_verified_link_cap.frl_link_rate >=3D
> +	    link->frl_reported_link_cap.frl_link_rate) {
> +		aconnector->frl_wake_gave_up =3D false;
> +		return 0;
> +	}
> +
> +	if (aconnector->frl_wake_gave_up || !dm_frl_should_wait(link))
> +		return 0;
> +
> +	return dm_frl_wake_timeout_ms(link->local_sink, reason);
> +}

[Severity: Medium]
Can aconnector->frl_wake_gave_up latch permanently and defeat future wake
retries on this connector?

Unplugging the sink or swapping cables returns early on !link->local_sink
without clearing frl_wake_gave_up, and it is only cleared if an initial
dc_link_detect() immediately trains at the full advertised FRL rate.  After
one slow wake that exceeds 15 s, every later wake that initially trains bel=
ow
the advertised rate will skip waiting indefinitely.

Also, because dm_frl_should_wait() cannot distinguish a silent wake timeout
from an active sink rate downgrade
(hdmi_frl_perform_link_training_with_fallback() does not record whether
LINK_RESULT_TIMEOUT occurred), a rate-limiting cable or AVR still stalls
every boot for 3 s since DETECT_REASON_BOOT never sets frl_wake_gave_up.

[ ... ]

> +	while (wait) {
> +		/* No pause that would end after the timeout */
> +		if (!time_before(jiffies + recheck, timeout)) {
> +			if (checked && reason !=3D DETECT_REASON_BOOT)
> +				aconnector->frl_wake_gave_up =3D true;
> +			break;
> +		}
> +
> +		msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS);
> +		if (!dm_frl_wait_allowed(adev)) {
> +			detected =3D false;
> +			break;
> +		}
> +
> +		if (!mutex_trylock(&adev->dm.dc_lock))
> +			continue;

[Severity: Medium]
Can amdgpu_dm_wait_for_frl_sink() return true during a GPU reset and cause =
an
ABBA deadlock on dm->dc_lock?

During GPU reset, dm_suspend() holds dm->dc_lock while amdgpu_dm_irq_suspen=
d()
calls flush_work() on the HPD handler.  If a reset starts after
dm_frl_wait_allowed() passes on the last iteration, mutex_trylock() fails a=
nd
continues to the timeout break, returning detected =3D=3D true without rech=
ecking
dm_frl_wait_allowed().  handle_hpd_irq_helper() then calls
dm_restore_drm_connector_state() -> dm_force_atomic_commit() ->
amdgpu_dm_commit_streams(), which blocks on dm->dc_lock:

CPU0 (HPD worker)                 CPU1 (GPU reset)
----                              ----
                                  dm_suspend()
                                    mutex_lock(&dm->dc_lock)
                                    amdgpu_dm_irq_suspend()
                                      flush_work(&handler->work)
mutex_trylock(&dm->dc_lock) fails
timeout break -> returns true
handle_hpd_irq_helper()
  dm_restore_drm_connector_state()
    amdgpu_dm_commit_streams()
      mutex_lock(&dm->dc_lock)    <-- deadlock

The same deadlock can happen if a reset starts right before the normal loop
exit or when pm_runtime_get_if_active() returns 0.

> +
> +		drm_dbg_driver(adev_to_drm(adev),
> +			       "Link %d at FRL rate %d below sink rate %d, checking again\n",
> +			       link->link_index,
> +			       link->frl_verified_link_cap.frl_link_rate,
> +			       link->frl_reported_link_cap.frl_link_rate);
> +		dc_exit_ips_for_hw_access(adev->dm.dc);
> +		detected =3D dc_link_detect(link, reason);

[Severity: Medium]
Can this hardware access run after dm_suspend() has transitioned DC and DMUB
to D3?

On DMUB-outbox GPUs, HPD events run on adev->dm.delayed_hpd_wq, which
dm_suspend() never flushes (amdgpu_dm_irq_suspend() only flushes
HPD1..HPD6RX).  Because dm_frl_wait_allowed() is not rechecked after
mutex_trylock(&adev->dm.dc_lock), and dm_suspend() calls
dc_set_power_state(..., D3) and dc_dmub_srv_set_power_state(..., D3) without
holding dc_lock, a worker can enter dc_link_detect() while the hardware is =
in
D3:

CPU0 (delayed_hpd_wq)             CPU1 (system suspend)
dm_frl_wait_allowed() -> true
                                  adev->in_suspend =3D true
                                  dm_suspend()
                                    dc_set_power_state(..., D3)
                                    dc_dmub_srv_set_power_state(..., D3)
mutex_trylock(&dm->dc_lock) -> ok
dc_exit_ips_for_hw_access()       <-- HW/DMUB in D3
dc_link_detect()

[Severity: Medium]
Does holding global adev->dm.dc_lock across repeated dc_link_detect() calls
stall commits on other displays and overshoot the wait timeout?

When FRL training fails, hdmi_frl_perform_link_training_with_fallback() ste=
ps
down through every FRL rate, running msleep(200) and tight CPU busy-wait
loops (220 ms for FLT_READY, plus 220 or 320 ms for FLT_UPDATE) per step
while dc_lock is held.  Each failing retry holds dc_lock for roughly 2 to 3=
 s,
which blocks amdgpu_dm_commit_planes() and amdgpu_dm_commit_streams() on
sibling active displays and can push the final retry well past the 3 s boot
cap and 15 s hotplug cap.

> +		if (!dm_frl_wait_allowed(adev)) {
> +			/* A shutdown can remove the DDC bus */
> +			detected =3D false;
> +			wait =3D false;
> +		} else if (detected) {
> +			wait =3D dm_frl_should_wait(link);
> +		} else {
> +			/* A waking sink can fail the EDID read */
> +			wait =3D link->type !=3D dc_connection_none;
> +		}
> +		mutex_unlock(&adev->dm.dc_lock);
> +		checked =3D true;
> +	}

[Severity: Medium]
Can a transient EDID read failure on the last retry discard the validly
detected sink and leave the display disconnected?

When dc_link_detect() hits EDID_NO_RESPONSE on HDMI,
detect_link_and_local_sink() releases prev_sink, leaves a fresh unpopulated
dc_sink in link->local_sink, and returns false.  If the timeout expires bef=
ore
a later retry succeeds, amdgpu_dm_wait_for_frl_sink() returns false and sets
frl_wake_gave_up =3D true on hotplug.  Both amdgpu_dm_initialize_drm_device=
()
and handle_hpd_irq_helper() skip amdgpu_dm_update_connector_after_detect()
when ret is false, leaving link->local_sink out of sync with
aconnector->dc_sink and the TV black until another hotplug.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..210ecd2955987 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c

[ ... ]

> @@ -1452,8 +1453,11 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct=
 amdgpu_dm_connector *aconnect
>  			mutex_lock(&adev->dm.dc_lock);
>  		dc_exit_ips_for_hw_access(dc);
>  		ret =3D dc_link_detect(aconnector->dc_link, reason);
> +		frl_wait_ms =3D amdgpu_dm_frl_wake_wait_ms(adev, aconnector->dc_link, =
reason, ret);
>  		if (!amdgpu_in_reset(adev))
>  			mutex_unlock(&adev->dm.dc_lock);
> +		ret =3D amdgpu_dm_wait_for_frl_sink(adev, aconnector->dc_link, reason,=
 ret,
> +						  frl_wait_ms);

[Severity: Medium]
Does waiting synchronously inside handle_hpd_irq_helper() head-of-line block
delayed_hpd_wq and stall suspend or reset flushes?

On DMUB-outbox GPUs, handle_hpd_irq_helper() runs on the single-threaded
adev->dm.delayed_hpd_wq while holding aconnector->hpd_lock, so sleeping for=
 up
to 15 s starves HPD and HPD_IRQ handling (DP link-loss recovery, MST sideba=
nd,
HDCP) on all other connectors.  In addition, because msleep(1000) cannot be
woken early when in_suspend, shutdown, or in_gpu_reset transitions,
amdgpu_dm_irq_suspend() and teardown workqueue flushes stall until the sleep
and any in-flight dc_link_detect() finish.  Offloading the retries to a
cancelable per-connector delayed_work would avoid blocking the shared queue
and flushes.

[Severity: Medium]
Are S3/S4 resume and debounced HDMI hotplugs missing the FRL wake retry?

When hdmi_hpd_debounce_delay_ms is set, a reconnect HPD returns early in
handle_hpd_irq_helper() and runs detection in
amdgpu_dm_hdmi_hpd_debounce_work(), which calls dc_link_detect() without the
FRL wake helpers.  Similarly, dm_resume() calls dc_link_detect() without th=
em,
and amdgpu_device_resume() keeps adev->in_suspend set through dm_resume() a=
nd
the 2 s delayed_init_work flush, which also causes dm_frl_wait_allowed() to
reject early post-resume HPD IRQs from a waking TV.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c=
 b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> index 28ea2f8fbaf6a..beafc82341609 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c

[ ... ]

> +	KUNIT_EXPECT_FALSE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT=
_REASON_HPD, true,
> +							     15000));
> +	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 1000U);

[ ... ]

> +	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_=
REASON_HPD, true,
> +							    1500));
> +	mutex_unlock(&adev->dm.dc_lock);
> +
> +	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 1000U);

[ ... ]

> +	KUNIT_CASE(dm_test_wait_for_frl_sink_suspend),
> +	KUNIT_CASE(dm_test_wait_for_frl_sink_runtime_suspended),
> +	KUNIT_CASE(dm_test_wait_for_frl_sink_busy_lock),

[Severity: Low]
Should dm_test_wait_for_frl_sink_suspend() and
dm_test_wait_for_frl_sink_busy_lock() use KUNIT_CASE_SLOW() or a shorter te=
st
recheck interval?

Each test sleeps for a full 1000 ms on every run, which exceeds KUnit's
under-1-second guideline for default normal-speed KUNIT_CASE() tests and ad=
ds
at least 2 s to every amdgpu_dm_tests run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220183843.3441=
30-1-andrzej.piatyszek@gmail.com?part=3D2
