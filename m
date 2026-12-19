Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379E2606A332
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 18:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFJhVyO3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A69C310EB7A;
	Sat, 19 Dec 2026 18:15:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02A2710E66C;
 Sat, 19 Dec 2026 18:15:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0828861535;
 Sat, 19 Dec 2026 18:15:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C60E1F000DA;
 Sat, 19 Dec 2026 18:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797704131;
 bh=nlop1W6qB9y2dDlOSPigy+jXXBff1YNClvUmvAjX3sk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QFJhVyO39a7JVrfg1MPWN5VgzMDeVFBf1QAn8ZSksZsGxhOi0Ty1ydQ5qnK7Go/xH
 WaroCNVAMaroAKlcMqylpQnvZq+b5tcI9rrA+ITpqbY23/2l6tHymnCdZdoXruAA+6
 x6xR9HAIKkA5mdMJAayR3yyrs4/DxnwaZ8weFNwWpZtinVoWmXFoB7ro7FeHGkXPy2
 Rn1pN/GhOjpNiu9vXSbNdN/YXxQaQ5XqETqgZSzwkZDH5zHd3wGrGAGzePnZFcxHHA
 686QKaKwvdk/GRhb40xeF0WSLUfEG+N8WwHNBcjjMDp6lAox2cWz6APcydHlb85Gft
 DRGHObYV/BpEQ==
Message-ID: <sashiko-outbox-279759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/amd/display: Check the FRL link again while
 a Samsung TV wakes up
To: =?utf-8?b?QW5kcnplaiBQacSFdHlzemVr?= <andrzej.piatyszek@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219175604.404346-3-andrzej.piatyszek@gmail.com>
References: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
 <20261219175604.404346-3-andrzej.piatyszek@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:15:31 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amd/display: FRL wait abort returns true and deadlocks on
  dc_lock
- [Medium] drm/amd/display: FRL wake wait skipped on S3/S4 resume and
  HPD debounce
- [Medium] drm/amd/display: dm_frl_should_wait() misses DC FRL
  contention and stale cap
- [Medium] drm/amd/display: retry failure in
  amdgpu_dm_wait_for_frl_sink() skips updates
- [Medium] drm/amd/display: TOCTOU with dm_hw_fini() crashes
  amdgpu_dm_i2c_xfer()
- [Medium] drm/amd/display: pm_runtime_get_noresume() races with runtime
  suspend
- [Medium] drm/amd/display: TOCTOU and data race in
  amdgpu_dm_wait_for_frl_sink()
- [Medium] drm/amd/display: dc_lock held across FRL retries stalls
  commits and boot cap
- [Medium] drm/amd/display: 15s wait in handle_hpd_irq_helper() blocks
  delayed_hpd_wq
- [Medium] drm/amd/display: frl_wake_gave_up latches permanently and
  stalls on rate cap
- [Medium] drm/amd/display: unguarded power.usage_count access breaks
  CONFIG_PM=3Dn build
- [Low] drm/amd/display: msleep() before timeout check overshoots or
  skips FRL retry
- [Low] drm/amd/display: flaky wall-clock msleep() checks in FRL wake
  KUnit tests
--

commit 9518dd3a9010eb246797fdced7286f0f0f6b6341
Author: Andrzej Pi=C4=85tyszek <andrzej.piatyszek@gmail.com>

drm/amd/display: Check the FRL link again while a Samsung TV wakes up

This commit adds a frl_wake_timeout_ms panel patch for the Samsung QE65Q80T
TV and retries dc_link_detect() every second during boot and hotplug
detection until the link trains at the sink's advertised FRL rate or the
timeout expires.  It also adds KUnit tests for the quirk and retry helpers.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c60..da2b2c94510f3 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> +static bool dm_frl_should_wait(const struct dc_link *link)
> +{
> +	const struct amdgpu_dm_connector *aconnector =3D link->priv;
> +	const struct dc_state *state =3D link->dc->current_state;
> +	unsigned int i;
> +	u8 version;
> +
> +	if (!aconnector || !link->local_sink ||
> +	    !link->local_sink->edid_caps.panel_patch.frl_wake_timeout_ms ||
> +	    link->frl_flags.force_frl_rate ||
> +	    link->frl_verified_link_cap.frl_link_rate >=3D
> +	    link->frl_reported_link_cap.frl_link_rate)
> +		return false;
> +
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
> +
> +	/*
> +	 * A sink in standby can keep HPD high and its EDID readable, but leave
> +	 * SCDC silent. DC then reads SCDC sink version 0 and links the sink
> +	 * without FRL training as well. The sink can stay in standby for hours,
> +	 * so don't wait for it.
> +	 */
> +	return drm_scdc_readb(&aconnector->i2c->base, SCDC_SINK_VERSION,
> +			      &version) =3D=3D 0 && version;
> +}

[Severity: Medium]
Does dm_frl_should_wait() match all the cases where DC suppresses HDMI FRL
training?

is_hdmi_frl_in_use() in drivers/gpu/drm/amd/display/dc/link/link_detection.c
also blocks FRL training when another link already has a local_sink with
SIGNAL_TYPE_HDMI_FRL even with zero active streams (such as at boot or DPMS
off), and when multiple HDMI streams are active and any of them uses FRL.
In those cases verify_link_capability_non_destructive() zeroes
frl_verified_link_cap.frl_link_rate while frl_reported_link_cap stays
non-zero, so dm_frl_should_wait() returns true, stalls boot or hotplug until
timeout, and latches frl_wake_gave_up.

Also, detect_link_and_local_sink() only updates frl_reported_link_cap when
sink->edid_caps.max_frl_rate !=3D 0 and never clears it on disconnect, so
without checking max_frl_rate !=3D 0 a sink reconnecting without FRL under
contention still satisfies verified < reported and triggers a futile wait.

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
Can aconnector->frl_wake_gave_up latch permanently after a single hotplug
timeout?

amdgpu_dm_frl_wake_wait_ms() returns 0 early when !link->local_sink, so
disconnecting the TV or swapping cables never clears frl_wake_gave_up.  It
only clears if an initial dc_link_detect() reaches the advertised rate
without waiting, which disables retries on every later slow wakeup.

In addition, hdmi_frl_perform_link_training_with_fallback() steps down
frl_link_rate the same way for an active sink downgrade
(LINK_RESULT_LOWER_LINKRATE) and a silent timeout (LINK_RESULT_TIMEOUT).
Because DETECT_REASON_BOOT never sets frl_wake_gave_up, a cable- or
AVR-limited link still stalls every boot for 3 seconds and the first hotplug
for 15 seconds.

[ ... ]

> +bool amdgpu_dm_wait_for_frl_sink(struct amdgpu_device *adev,
> +				 struct dc_link *link,
> +				 enum dc_detect_reason reason, bool detected,
> +				 unsigned int wait_ms)
> +{
> +	struct amdgpu_dm_connector *aconnector =3D link->priv;
> +	struct device *dev =3D adev_to_drm(adev)->dev;
> +	unsigned long timeout =3D jiffies + msecs_to_jiffies(wait_ms);
> +	bool wait =3D wait_ms > 0;
> +	bool checked =3D false;
> +
> +	if (!wait)
> +		return detected;
> +
> +	pm_runtime_get_noresume(dev);

[Severity: Medium]
Can pm_runtime_get_noresume() race with an in-progress runtime suspend?

No runtime PM reference is held during the initial dc_link_detect(), and
amdgpu_pmops_runtime_suspend() enters RPM_SUSPENDING and runs
amdgpu_device_prepare() before amdgpu_device_suspend() sets
adev->in_suspend:

CPU0 (runtime suspend)            CPU1 (delayed_hpd_wq)
rpm_suspend() -> RPM_SUSPENDING
amdgpu_pmops_runtime_suspend()
  adev->in_runpm =3D true
  amdgpu_device_prepare()
                                  dm_frl_wait_allowed() -> true
                                  pm_runtime_get_noresume(dev)
  amdgpu_device_suspend()
    dm_suspend()
      dc_set_power_state(D3)
                                  dc_exit_ips_for_hw_access() <-- D3 race
                                  dc_link_detect()

Unlike pm_runtime_get_if_active(), pm_runtime_get_noresume() increments
usage_count without checking runtime_status.  Because dm_suspend() also
never flushes adev->dm.delayed_hpd_wq before powering DC and DMUB down to
D3, the HPD worker can keep accessing display hardware while the GPU is
suspending.

> +
> +	while (wait) {
> +		msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS);
> +		if (!dm_frl_wait_allowed(adev))
> +			break;

[Severity: High]
Can breaking out on !dm_frl_wait_allowed() during a GPU reset deadlock
dm->dc_lock?

When amdgpu_dm_wait_for_frl_sink() aborts here, it still returns the initial
detected =3D=3D true to handle_hpd_irq_helper().  If a CRTC stream is activ=
e on
the connector, handle_hpd_irq_helper() replaces aconnector->dc_sink and
calls dm_restore_drm_connector_state(), which triggers a synchronous commit:

CPU0 (GPU reset)                  CPU1 (handle_hpd_irq_helper)
----                              ----
dm_suspend()
  mutex_lock(&dm->dc_lock)
  amdgpu_dm_irq_suspend()
    flush_work(&handler->work)
                                  !dm_frl_wait_allowed() -> returns true
                                  amdgpu_dm_update_connector_after_detect()
                                  dm_restore_drm_connector_state()
                                    dm_force_atomic_commit()
                                      amdgpu_dm_commit_streams()
                                        mutex_lock(&dm->dc_lock)

 *** DEADLOCK ***

Returning true on a suspend or shutdown abort also runs connector updates,
CEC EDID re-enabling, and hotplug notifications concurrently with suspend or
amdgpu_dm_fini() teardown.

> +
> +		if (!time_before(jiffies, timeout)) {
> +			if (checked && reason !=3D DETECT_REASON_BOOT)
> +				aconnector->frl_wake_gave_up =3D true;
> +			break;
> +		}

[Severity: Low]
Does sleeping before checking the timeout overshoot the wait limit and skip
retries for short timeouts?

Because msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS) runs before
time_before(jiffies, timeout), any wait_ms <=3D 1000 (such as the 1000 ms c=
ase
in dm_test_frl_wake_timeout_ms_boot()) expires on the first iteration and
runs zero retries.  When a slow dc_link_detect() finishes past timeout, the
loop also performs a redundant dm_frl_should_wait() SCDC read and sleeps an
extra wasted second before breaking, pushing boot delay past
AMDGPU_DM_FRL_WAKE_BOOT_MS.  Checking dm_frl_wait_allowed() only after the
sleep adds a 1-second delay when suspend, reset, or shutdown starts just
before entry.

> +
> +		if (!mutex_trylock(&adev->dm.dc_lock))
> +			continue;

[Severity: Medium]
Is dm_frl_wait_allowed() subject to a data race and a check-then-lock TOCTOU
here?

dm_frl_wait_allowed() reads adev->shutdown and adev->in_suspend as plain
booleans without READ_ONCE() or a common lock, racing with writers in
amdgpu_device.c.  Because dm_frl_wait_allowed() is not re-checked after
mutex_trylock(&adev->dm.dc_lock) succeeds, a suspend, GPU reset, or shutdown
starting between the check and the trylock still launches a multi-second
dc_link_detect() and SCDC read.

> +
> +		drm_dbg_driver(adev_to_drm(adev),
> +			       "Link %d at FRL rate %d below sink rate %d, checking again\n",
> +			       link->link_index,
> +			       link->frl_verified_link_cap.frl_link_rate,
> +			       link->frl_reported_link_cap.frl_link_rate);
> +		dc_exit_ips_for_hw_access(adev->dm.dc);
> +		detected =3D dc_link_detect(link, reason);
> +		wait =3D detected && dm_frl_should_wait(link);

[Severity: Medium]
Can a transient EDID read failure on a retry drop the already-detected sink
and skip connector updates?

On HDMI EDID_NO_RESPONSE, detect_link_and_local_sink() has already replaced
link->local_sink with an empty unparsed sink and released prev_sink before
returning false.  Overwriting detected with false exits the retry loop early
despite remaining timeout and causes both amdgpu_dm_initialize_drm_device()
and handle_hpd_irq_helper() to skip amdgpu_dm_update_connector_after_detect=
()
and hotplug notification; because link->local_sink remains non-NULL,
amdgpu_dm_connector_poll() skips re-detecting as well.

[Severity: Medium]
Can dm_frl_should_wait() crash in amdgpu_dm_i2c_xfer() if dm_hw_fini()
tears down the I2C adapters during dc_link_detect()?

dm_hw_fini() releases adev->dm.i2c_devres_group without holding dc_lock and
before amdgpu_dm_fini() destroys delayed_hpd_wq or calls
amdgpu_dm_irq_fini():

CPU0 (shutdown / unbind)          CPU1 (amdgpu_dm_wait_for_frl_sink)
                                  dc_link_detect() (multi-second)
dm_hw_fini()
  devres_release_group(...)
    i2c_del_adapter()
      memset(&adap->dev, 0, ...)
                                  dm_frl_should_wait()
                                    drm_scdc_readb()
                                      amdgpu_dm_i2c_xfer()
                                        i2c->ddc_service  <-- NULL deref

i2c_del_adapter() zeroes adap->dev.driver_data so i2c_get_adapdata() returns
NULL, and amdgpu_dm_i2c_xfer() dereferences i2c without a NULL check.

> +		mutex_unlock(&adev->dm.dc_lock);
> +		checked =3D true;
> +	}

[Severity: Medium]
Will holding adev->dm.dc_lock across repeated dc_link_detect() retries
freeze commits on other active displays?

Each failed retry runs hdmi_frl_perform_link_training_with_fallback(), which
steps down across up to 5 FRL rates with msleep(200) and 220 ms non-sleeping
busy-wait loops in hdmi_frl_perform_link_training(), holding global
dm->dc_lock for roughly 2.1 to 3.2 seconds per pass while spinning a CPU
core.  Because amdgpu_dm_commit_planes(), amdgpu_dm_commit_streams(), and
vblank/PSR workers block on dm->dc_lock, page flips and cursor updates on
all sibling displays stall repeatedly across the 15-second window.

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
>  		if (ret) {

[Severity: Medium]
Does waiting synchronously in handle_hpd_irq_helper() head-of-line block all
other connectors on delayed_hpd_wq?

On DMUB-outbox GPUs (which include the HDMI 2.1 FRL-capable DCN parts),
dmub_hpd_callback() invokes handle_hpd_irq_helper() on the single-threaded
adev->dm.delayed_hpd_wq while holding aconnector->hpd_lock.  Sleeping in
that worker for up to 15 seconds starves HPD and HPD_IRQ short-pulse
handling (DP link-loss recovery, MST sideband messages, HDCP CP_IRQ) for all
other connectors on the GPU, and stalls amdgpu_dm_irq_suspend() in
flush_work() during suspend or GPU reset.

[Severity: Medium]
Should the FRL wake wait also cover S3/S4 resume and debounced HDMI HPD?

dm_resume() calls dc_link_detect() with DETECT_REASON_RESUMEFROMS3S4 without
the new wait helpers, and amdgpu_device_resume() keeps adev->in_suspend true
until after dm_resume() and delayed_init_work finish, so
dm_frl_wait_allowed() also blocks early post-resume HPD IRQs while the TV
wakes up.  Separately, when hdmi_hpd_debounce_delay_ms is enabled,
handle_hpd_irq_helper() exits early while debounce work is pending and
amdgpu_dm_hdmi_hpd_debounce_work() runs dc_link_detect() without calling the
FRL wake wait helpers.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c=
 b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> index 28ea2f8fbaf6a..c712f6dbd1b7a 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c

[ ... ]

> +static void dm_test_wait_for_frl_sink_suspend(struct kunit *test)
> +{
> +	struct amdgpu_device *adev =3D dm_test_frl_wake_adev(test);
> +	struct dc *dc =3D dm_kunit_alloc_dc_with_ctx(test);
> +	struct dc_link *link =3D dm_test_frl_wake_link(test, dc);
> +	struct amdgpu_dm_connector *aconnector =3D link->priv;
> +	struct device *dev =3D adev_to_drm(adev)->dev;
> +	int usage =3D atomic_read(&dev->power.usage_count);
> +	unsigned long start =3D jiffies;
> +
> +	adev->in_suspend =3D true;
> +	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_=
REASON_HPD, true,
> +							    15000));
> +	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 1000U);
> +	KUNIT_EXPECT_LT(test, jiffies_to_msecs(jiffies - start), 2000U);
> +	KUNIT_EXPECT_FALSE(test, aconnector->frl_wake_gave_up);
> +	KUNIT_EXPECT_EQ(test, atomic_read(&dev->power.usage_count), usage);
> +}

[Severity: Medium]
Does accessing dev->power.usage_count without #ifdef CONFIG_PM break the
build when CONFIG_PM is disabled?

struct dev_pm_info only defines usage_count under #ifdef CONFIG_PM in
include/linux/pm.h, and DRM_AMD_DC_KUNIT_TEST does not depend on CONFIG_PM.
Both reads need #ifdef CONFIG_PM guards, as in
dm_test_pps_expect_no_pm_reference().

> +static void dm_test_wait_for_frl_sink_busy_lock(struct kunit *test)
> +{
> +	struct amdgpu_device *adev =3D dm_test_frl_wake_adev(test);
> +	struct dc *dc =3D dm_kunit_alloc_dc_with_ctx(test);
> +	struct dc_link *link =3D dm_test_frl_wake_link(test, dc);
> +	struct amdgpu_dm_connector *aconnector =3D link->priv;
> +	unsigned long start =3D jiffies;
> +
> +	mutex_lock(&adev->dm.dc_lock);
> +	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_=
REASON_HPD, true,
> +							    1500));
> +	mutex_unlock(&adev->dm.dc_lock);
> +
> +	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 2000U);
> +	KUNIT_EXPECT_FALSE(test, aconnector->frl_wake_gave_up);
> +}

[Severity: Low]
Can these wall-clock msleep() timing checks fail spuriously under scheduling
jitter?

msleep() only guarantees a minimum sleep duration, so vCPU preemption or
debug-kernel overhead pushing the 1000 ms sleep to 2000 ms fails
dm_test_wait_for_frl_sink_suspend().  In
dm_test_wait_for_frl_sink_busy_lock(), a 500 ms overrun on the first sleep
passes the 1500 ms timeout and exits after one iteration, failing the
>=3D 2000U assertion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219175604.4043=
46-1-andrzej.piatyszek@gmail.com?part=3D2
