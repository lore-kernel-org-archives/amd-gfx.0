Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC3C606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWFzDyqw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3F6E10F07B;
	Thu, 17 Dec 2026 19:56:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AFA710F06B;
 Thu, 17 Dec 2026 19:55:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6D47062F53;
 Thu, 17 Dec 2026 19:55:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0357D1F000DA;
 Thu, 17 Dec 2026 19:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797537353;
 bh=FU5HEl9IEZt8I/Z/2glxEdTnv3I1TAQ0aiL/hVl2T4k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hWFzDyqwOAcNIW0xIGNqO1YrIuITGrraAq1XI54tka33wF0+RqezDENa2aF5Pkl0G
 vd+LA/xjdenpYeR2MJ2bsvUZFlhTIBxEVDEV/S130Qt2P89HvPgkyyzuydUVlZmxM6
 l82/m0I/sjEPPgicCEVs4hFjVgk4fleNZtIB0Z+ED4cKmyNu3UxqI+StKh1s+EYuXi
 eiG05OeKw3IFoLvoCzCR2BZPeJSv+/keSj7By1IJ+7/yqeqT6k9IUCq08aD2V9hkYK
 JD7j18DyB2WbTcdhtVS5uDZPqdsVxzkzNlhz5ZVTKnfRPZjoIn2Qrqwh8pdounLnBw
 6OVKk+eVuIoKw==
Message-ID: <sashiko-outbox-276092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amd/display: Check the FRL link again while
 a Samsung TV wakes up
To: =?utf-8?b?QW5kcnplaiBQacSFdHlzemVr?= <andrzej.piatyszek@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217193842.1626986-3-andrzej.piatyszek@gmail.com>
References: <20261217193842.1626986-1-andrzej.piatyszek@gmail.com>
 <20261217193842.1626986-3-andrzej.piatyszek@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 19:55:52 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amd/display: ABBA deadlock with GPU reset in
  amdgpu_dm_wait_for_frl_sink()
- [High] drm/amd/display: missing adev->shutdown check in
  dm_frl_wait_allowed()
- [Medium] drm/amd/display: unlocked local_sink deref in
  amdgpu_dm_wait_for_frl_sink()
- [Medium] drm/amd/display: race on other->local_sink in
  dm_frl_should_wait()
- [Medium] drm/amd/display: retry failure in
  amdgpu_dm_wait_for_frl_sink() skips updates
- [Medium] drm/amd/display: dm_frl_should_wait() stalls on cable or AVR
  FRL rate limits
- [Medium] drm/amd/display: dc_lock held across FRL retries stalls
  commits and boot cap
- [Medium] drm/amd/display: missing dc_exit_ips_for_hw_access() before
  SCDC read
- [Medium] drm/amd/display: dm_frl_should_wait() misses FRL stream
  contention and override
- [Medium] drm/amd/display: dm_resume() and HPD debounce omit FRL wake
  retry handling
- [Medium] drm/amd/display: 15s wait in handle_hpd_irq_helper() blocks
  delayed_hpd_wq
- [Low] drm/amd/display: timeout overshoot and extra SCDC read in FRL
  wake loop
- [Low] drm/amd/display: KUnit fake I2C xfer can dereference
  ZERO_SIZE_PTR
--

commit 6568a231fa2be5c9248712c433e4346157a333ca
Author: Andrzej Pi=C4=85tyszek <andrzej.piatyszek@gmail.com>

drm/amd/display: Check the FRL link again while a Samsung TV wakes up

This commit adds a frl_wake_timeout_ms EDID quirk for the Samsung
QE65Q80T TV and a helper, amdgpu_dm_wait_for_frl_sink(), that sleeps and
re-runs dc_link_detect() on boot and hotplug until the link trains at
the sink's advertised FRL rate or times out.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c60..157cfaaac3662 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -1944,6 +1945,139 @@ void amdgpu_dm_apply_delay_after_dpcd_poweroff(st=
ruct amdgpu_device *adev,
>  }
>  EXPORT_IF_KUNIT(amdgpu_dm_apply_delay_after_dpcd_poweroff);
> =20
> +/* Pause between two link checks while a sink with frl_wake_timeout_ms i=
s silent */
> +#define AMDGPU_DM_FRL_WAKE_RECHECK_MS 1000
> +
> +/*
> + * Limit for the wait at boot. Until the boot detection is done, the GPU=
 has
> + * no DRM device, so the boot splash and the display manager wait as wel=
l.
> + * Plymouth, for example, falls back to text mode after 8 s by default.
> + */
> +#define AMDGPU_DM_FRL_WAKE_BOOT_MS 3000
> +
> +/*
> + * Whether another check could bring the link up to the FRL rate that it=
s sink
> + * advertises. The caller holds dc_lock, because the other links can cha=
nge
> + * their sinks, and because dc_link_detect() uses the same DDC bus under=
 it.
> + */
> +static bool dm_frl_should_wait(const struct dc_link *link)
> +{
> +	const struct amdgpu_dm_connector *aconnector =3D link->priv;
> +	unsigned int i;
> +	u8 version;
> +
> +	if (!link->local_sink ||
> +	    !link->local_sink->edid_caps.panel_patch.frl_wake_timeout_ms ||
> +	    link->frl_verified_link_cap.frl_link_rate >=3D
> +	    link->frl_reported_link_cap.frl_link_rate)
> +		return false;

[Severity: Medium]
Can dm_frl_should_wait() stall for the full timeout when a cable or AVR
legitimately caps the link below the TV's advertised FRL rate?

In hdmi_frl_perform_link_training_with_fallback(), DC steps down
frl_link_rate for both a silent sink (LINK_RESULT_TIMEOUT) and an active
rate downgrade (LINK_RESULT_LOWER_LINKRATE) without recording why it
stepped down.  When the TV is behind an HDMI 2.0 cable or AVR that
answers SCDC sink version 1, frl_verified_link_cap.frl_link_rate stays
below frl_reported_link_cap.frl_link_rate, so every hotplug and boot
repeats destructive dc_link_detect() until the 15 s (or 3 s) timeout
expires.  Recording whether link training actually timed out would avoid
retrying permanent rate limits.

> +
> +	/*
> +	 * DC drives FRL on one HDMI link at a time. While another link has an
> +	 * FRL sink, DC links this sink without FRL training, so waiting can't
> +	 * help.
> +	 */
> +	for (i =3D 0; i < link->dc->link_count; i++) {
> +		const struct dc_link *other =3D link->dc->links[i];
> +
> +		if (other && other !=3D link && other->local_sink &&
> +		    dc_is_hdmi_frl_signal(other->local_sink->sink_signal))
> +			return false;
> +	}

[Severity: Medium]
Is holding dc_lock enough to protect dereferencing other->local_sink?

Several disconnect paths release and clear link->local_sink under only
that connector's hpd_lock without holding dc_lock, for example
amdgpu_dm_connector_poll() (after unlocking dc_lock) and
amdgpu_dm_emulated_link_detect():

CPU0 (TV HPD worker)              CPU1 (other connector)
mutex_lock(&dm->dc_lock)
dm_frl_should_wait(link)
  if (other->local_sink)          amdgpu_dm_connector_poll()
                                    dc_sink_release(other->local_sink)
                                    other->local_sink =3D NULL
                                    amdgpu_dm_update_connector_after_detect=
()
                                      dc_sink_release(...)  // kfree
    other->local_sink->sink_signal  <-- use-after-free

Because dm_frl_should_wait() holds neither other's hpd_lock nor a
reference on other->local_sink, the sink can be freed concurrently.

[Severity: Medium]
Does checking only other->local_sink miss cases where DC skips FRL
training anyway?

DC's actual contention check in is_hdmi_frl_in_use() inspects
link->dc->current_state->streams[] and returns true when another HDMI
link still has an active FRL stream (even after its local_sink was
cleared) or when two HDMI streams are active and either uses FRL.  In
addition, when dc->debug.force_frl_rate =3D=3D 0xF, hdmi_frl_verify_link_ca=
p()
returns early while frl_reported_link_cap.frl_link_rate stays non-zero.
In both cases dm_frl_should_wait() still returns true and retries
dc_link_detect() for the full 15 s timeout.

[ ... ]

> +static bool dm_frl_wait_allowed(struct amdgpu_device *adev)
> +{
> +	/* A suspend and a GPU reset both wait for the hotplug work to finish */
> +	return !adev->in_suspend && !amdgpu_in_reset(adev);
> +}

[Severity: High]
Should dm_frl_wait_allowed() also check !adev->shutdown?

During driver unload, PCI removal, or system shutdown,
amdgpu_device_fini_hw() sets adev->shutdown =3D true (without setting
in_suspend or in_gpu_reset) and runs dm_hw_fini() before flushing HPD
work:

CPU0 (shutdown / unload)          CPU1 (HPD worker)
amdgpu_device_fini_hw()
  adev->shutdown =3D true
  dm_hw_fini()
    devres_release_group(i2c)
      i2c_del_adapter()           msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS)
        memset(&adap->dev, 0)     dm_frl_wait_allowed() -> true
    amdgpu_dm_fini()
      dc_dmub_srv_destroy()       dc_link_detect()
      destroy_workqueue(...)      drm_scdc_readb(&aconnector->i2c->base)
                                    amdgpu_dm_i2c_xfer()
                                      i2c_get_adapdata() -> NULL
                                      i2c->ddc_service  <-- NULL deref

Once i2c_del_adapter() clears adap->dev, amdgpu_dm_i2c_xfer() crashes on
a NULL pointer dereference in addition to touching destroyed DMUB state
and stalling teardown for up to 15 s.

[ ... ]

> +bool amdgpu_dm_wait_for_frl_sink(struct amdgpu_device *adev,
> +				 struct dc_link *link,
> +				 enum dc_detect_reason reason, bool detected)
> +{
> +	unsigned int timeout_ms =3D 0;
> +	unsigned long timeout;
> +	bool wait;
> +
> +	if (detected && link->local_sink)
> +		timeout_ms =3D dm_frl_wake_timeout_ms(link->local_sink, reason);

[Severity: Medium]
Can reading link->local_sink here without dc_lock or a sink reference
cause a use-after-free?

handle_hpd_irq_helper() drops dc_lock before calling
amdgpu_dm_wait_for_frl_sink(), and amdgpu_dm_update_connector_after_detect()
has not yet taken a connector reference on the new sink.  Meanwhile,
hdmi_frl_status_polling_work() acquires only dm->dc_lock (not hpd_lock)
and can call dc_link_detect(dc_link, DETECT_REASON_RETRAIN):

CPU0 (HPD worker)                 CPU1 (FRL polling work)
handle_hpd_irq_helper()
  mutex_unlock(&dm->dc_lock)
  amdgpu_dm_wait_for_frl_sink()
    if (detected &&               mutex_trylock(&dm->dc_lock)
        link->local_sink)         dc_link_detect(link, RETRAIN)
                                    link_disconnect_sink(link)
                                    dc_sink_release(prev_sink) // kfree
      dm_frl_wake_timeout_ms(
        link->local_sink, ...)    <-- use-after-free

Computing timeout_ms inside the dc_lock critical section alongside
dm_frl_should_wait() would prevent this race.

> +	if (!timeout_ms || !dm_frl_wait_allowed(adev))
> +		return detected;
> +
> +	timeout =3D jiffies + msecs_to_jiffies(timeout_ms);
> +
> +	mutex_lock(&adev->dm.dc_lock);
> +	wait =3D dm_frl_should_wait(link);
> +	mutex_unlock(&adev->dm.dc_lock);

[Severity: High]
Can calling mutex_lock(&adev->dm.dc_lock) after dm_frl_wait_allowed()
cause an ABBA deadlock with GPU reset?

During GPU reset, dm_suspend() holds dm->dc_lock while calling
amdgpu_dm_irq_suspend() -> flush_work(&handler->work), waiting for the
HPD worker running handle_hpd_irq_helper() ->
amdgpu_dm_wait_for_frl_sink().  Because dm_frl_wait_allowed() is checked
outside dc_lock (both here and on every retry iteration after msleep()),
a GPU reset starting between the check and mutex_lock() deadlocks both
threads:

CPU0 (GPU reset)                  CPU1 (HPD worker)
----                              ----
                                  dm_frl_wait_allowed() -> true
lock(&dm->dc_lock)
flush_work(&handler->work)
                                  lock(&dm->dc_lock)

 *** DEADLOCK ***

CPU0: dm_suspend() -> amdgpu_dm_irq_suspend() -> flush_work()
CPU1: handle_hpd_irq_helper() -> amdgpu_dm_wait_for_frl_sink()

The same deadlock also occurs if a third thread holds dc_lock when the
HPD worker blocks on mutex_lock() and dm_suspend() acquires dc_lock next.

Separately, dm_frl_wait_allowed() reads adev->in_suspend as a plain bool
without READ_ONCE() concurrently with amdgpu_device_suspend().

[Severity: Medium]
Should dc_exit_ips_for_hw_access(adev->dm.dc) be called before this
initial dm_frl_should_wait() call, just like in the retry loop below?

Both callers drop dc_lock before invoking amdgpu_dm_wait_for_frl_sink(),
leaving a window where amdgpu_dm_idle_worker() can acquire dc_lock and
re-enable IPS via dc_allow_idle_optimizations().  dm_frl_should_wait()
then calls drm_scdc_readb() -> amdgpu_dm_i2c_xfer() -> dc_submit_i2c(),
which accesses DCN I2C registers directly without exiting IPS.

> +
> +	while (wait && time_before(jiffies, timeout)) {
> +		msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS);
> +		if (!dm_frl_wait_allowed(adev))
> +			break;
> +
> +		mutex_lock(&adev->dm.dc_lock);
> +		drm_dbg_driver(adev_to_drm(adev),
> +			       "Link %d at FRL rate %d below sink rate %d, checking again\n",
> +			       link->link_index,
> +			       link->frl_verified_link_cap.frl_link_rate,
> +			       link->frl_reported_link_cap.frl_link_rate);
> +		dc_exit_ips_for_hw_access(adev->dm.dc);
> +		detected =3D dc_link_detect(link, reason);
> +		wait =3D detected && dm_frl_should_wait(link);
> +		mutex_unlock(&adev->dm.dc_lock);
> +	}

[Severity: Medium]
Does repeatedly holding the global dc_lock across full dc_link_detect()
retries stall other active displays on the same GPU?

For a 10 Gbps FRL sink that stays silent,
hdmi_frl_perform_link_training_with_fallback() sweeps 5 rates with
msleep(200) plus 220 ms busy-wait polls for FLT_READY (and FLT_UPDATE)
per rate, holding dc_lock continuously for ~2.1 to 3.2 s per retry.
Hot per-frame paths for other monitors such as amdgpu_dm_commit_planes()
contend on dc_lock, freezing those displays in multi-second bursts over
the 15 s window.

[Severity: Medium]
What happens if a retry dc_link_detect() transiently fails after the
initial detection succeeded?

In detect_link_and_local_sink(), a transient EDID_NO_RESPONSE on HDMI
disconnects prev_sink, leaves a fresh unparsed sink in link->local_sink,
and returns false.  Overwriting detected with false exits the retry loop
early even with timeout remaining and causes both callers to skip
amdgpu_dm_update_connector_after_detect() and hotplug notification,
leaving aconnector->dc_sink NULL on boot or out of sync with
link->local_sink.

[Severity: Low]
Can this loop overshoot AMDGPU_DM_FRL_WAKE_BOOT_MS (and the 15 s hotplug
timeout) by several seconds, and issue a wasted SCDC read at expiry?

Because time_before(jiffies, timeout) is checked only before msleep(1000)
and dc_link_detect(), an iteration that finishes just before the 3 s boot
cap sleeps another 1 s and starts a ~2.1 to 3.2 s FRL fallback sweep,
pushing total boot detection past Plymouth's 8 s fallback.  In addition,
dm_frl_should_wait() runs an SCDC read on the last iteration even when
jiffies is already past timeout.

[ ... ]

> @@ -2719,6 +2853,7 @@ static int amdgpu_dm_initialize_drm_device(struct a=
mdgpu_device *adev)
>  			dc_exit_ips_for_hw_access(dm->dc);
>  			ret =3D dc_link_detect(link, DETECT_REASON_BOOT);
>  			mutex_unlock(&dm->dc_lock);
> +			ret =3D amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_BOOT, r=
et);
> =20
>  			if (ret) {
>  				amdgpu_dm_update_connector_after_detect(aconnector);

[Severity: Medium]
Are S3/S4 resume and debounced HDMI hotplug intentionally omitted from
FRL wake retries?

dm_resume() runs dc_link_detect(..., DETECT_REASON_RESUMEFROMS3S4)
without calling amdgpu_dm_wait_for_frl_sink(), and adev->in_suspend
stays true until the end of amdgpu_device_resume(), which also blocks
waiting on any early post-resume HPD IRQ.  Similarly, when
hdmi_hpd_debounce_delay_ms is enabled, handle_hpd_irq_helper() exits
early while amdgpu_dm_hdmi_hpd_debounce_work() runs dc_link_detect()
without calling amdgpu_dm_wait_for_frl_sink(), leaving the TV at a
degraded FRL rate or TMDS until another hotplug.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..f12f3d0649975 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -1454,6 +1454,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct =
amdgpu_dm_connector *aconnect
>  		ret =3D dc_link_detect(aconnector->dc_link, reason);
>  		if (!amdgpu_in_reset(adev))
>  			mutex_unlock(&adev->dm.dc_lock);
> +		ret =3D amdgpu_dm_wait_for_frl_sink(adev, aconnector->dc_link, reason,=
 ret);
>  		if (ret) {
>  			/* w/a delay for certain panels */
>  			amdgpu_dm_apply_delay_after_dpcd_poweroff(adev, aconnector->dc_sink);

[Severity: Medium]
Does sleeping up to 15 s synchronously inside handle_hpd_irq_helper()
head-of-line block all other connectors' HPD handling?

On DMUB-outbox GPUs, dm_dmub_outbox1_low_irq() queues all connectors'
HPD and HPD_IRQ notifications onto the single-threaded delayed_hpd_wq,
where dmub_hpd_callback() calls handle_hpd_irq_helper() under
aconnector->hpd_lock.  Parking that worker in
amdgpu_dm_wait_for_frl_sink() stalls DP link-loss recovery, MST sideband
messages, and plug/unplug handling for every other connector on the GPU;
offloading FRL re-checks to a per-connector delayed_work (like
hdmi_hpd_debounce_work) would avoid monopolizing delayed_hpd_wq.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c=
 b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> index 28ea2f8fbaf6a..d6e37095a9bae 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c

[ ... ]

> +static int dm_test_frl_ddc_xfer(struct i2c_adapter *adap, struct i2c_msg=
 *msgs,
> +				int num)
> +{
> +	struct dm_test_frl_ddc *ddc =3D container_of(adap, struct dm_test_frl_d=
dc, i2c.base);
> +
> +	ddc->reads++;
> +	if (ddc->suspend_adev)
> +		ddc->suspend_adev->in_suspend =3D true;
> +	if (ddc->version < 0)
> +		return ddc->version;
> +
> +	/* drm_scdc_readb() writes the offset, then reads one byte */
> +	msgs[num - 1].buf[0] =3D ddc->version;
> +	return num;
> +}

[ ... ]

> +	ret =3D i2c_add_adapter(&ddc->i2c.base);
> +	KUNIT_ASSERT_EQ(test, ret, 0);

[Severity: Low]
Can registering this fake adapter globally with i2c_add_adapter() let a
zero-length I2C_RDWR transfer dereference ZERO_SIZE_PTR in
dm_test_frl_ddc_xfer()?

While dm_test_wait_for_frl_sink_scdc_answers() sleeps for 1000 ms, the
adapter is exposed via /dev/i2c-N.  i2cdev_ioctl_rdwr() passes
ZERO_SIZE_PTR for msgs[i].len =3D=3D 0, and dm_test_frl_ddc_xfer() writes
msgs[num - 1].buf[0] without checking len >=3D 1 or I2C_M_RD.
Initializing the local i2c_adapter fields directly (as in
dm_test_read_local_edid_i2c_no_response()) avoids global registration
and external I2C interference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217193842.1626=
986-1-andrzej.piatyszek@gmail.com?part=3D2
