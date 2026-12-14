Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D89606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFjOCm1M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24A5510EBDF;
	Mon, 14 Dec 2026 15:52:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7992E10EBDF
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:52:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5BC1060CC8;
 Mon, 14 Dec 2026 15:52:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0DF61F01564;
 Mon, 14 Dec 2026 15:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797263540;
 bh=y1vawBocHlA+a5wEFkTSpxX5iTvTUEJLZB1DOpHQWa8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eFjOCm1M3RKwP0P16nwcuauAFjrwrTYQ+taMe/+hB5g1yVgYvyCAk1Z4naOTJxYvK
 eLS6LVtt4WIfLDoZXA2PZBYctvKqTR4rxw9PWJC1V6Wr1OAIDplS2dpdBcC5kWtuNP
 0CaA693nDoRU+nOP7F3jrKi3bPwYbsVS2pN3btyn6GCykfUFA8eRekheWJj08oU/gl
 UpNgxpmTM1uGO+SpB/YaRX2NUqB67RUM9TDz0CYlaqvWATvMWuWdr/rEfik8kL9ZXo
 NB6fZP//E5OKfd5xM0XguZbKjMXKLt9y+lM2NVNIT+GimJVXR8JKCQB2FepnZVV2Uy
 vuTGbsonHAucA==
Message-ID: <sashiko-outbox-268934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/amd/display: Debounce HDMI HPD disconnects for
 sinks with the HPD pulse quirk
To: =?utf-8?b?Wm9sdMOhbiBCw7ZzesO2cm3DqW55aQ==?= <zboszor@gmail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214150703.1702299-3-zboszor@gmail.com>
References: <20261214150703.1702299-1-zboszor@gmail.com>
 <20261214150703.1702299-3-zboszor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:52:19 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amd/display: dc_lock deadlock in handle_hpd_irq_helper()
  during GPU reset
- [Medium] drm/amd/display: unlocked display_info.quirks read in
  handle_hpd_irq_helper()
- [Medium] drm/amd/display: quirk debounce misses DP++/DVI-to-HDMI sinks
- [Low] drm/amd/display: amdgpu_dm_connector_destroy() inspects private
  work.func
- [Low] drm/amd/display: hdmi_hpd_debounce_delay_ms=3D0 no longer disables
  quirk
--

commit 644ad966dac2c98a7d58616e9fa067ca3c9f7d5e
Author: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>

drm/amd/display: Debounce HDMI HPD disconnects for sinks with the HPD pulse=
 quirk

This commit enables a 2000 ms HDMI HPD disconnect debounce for sinks
flagged with DRM_EDID_QUIRK_HDMI_HPD_PULSE when the module parameter is
unset, and initializes the debounce delayed_work for every connector.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 74f54c89d71ab..cd93b3d60cdb8 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -2013,7 +2013,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_connector_destroy(s=
truct drm_connector *connecto
>  		drm_dp_mst_topology_mgr_destroy(&aconnector->mst_mgr);
> =20
>  	/* Cancel and flush any pending HDMI HPD debounce work */
> -	if (aconnector->hdmi_hpd_debounce_delay_ms) {
> +	if (aconnector->hdmi_hpd_debounce_work.work.func) {
>  		cancel_delayed_work_sync(&aconnector->hdmi_hpd_debounce_work);
>  		if (aconnector->hdmi_prev_sink) {
>  			dc_sink_release(aconnector->hdmi_prev_sink);

[Severity: Low]
Should this avoid inspecting the private work.func field of
struct delayed_work?

work.func is an internal workqueue implementation detail, so checking it
couples the driver to the internal struct layout.  Tracking
initialization with a driver-owned boolean, or initializing
hdmi_hpd_debounce_work before the fallible atomic_create_state() return
in amdgpu_dm_connector_init_helper() (and in KUnit destroy test
helpers), would avoid reaching into workqueue internals.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 30db276ec78b4..ed0ce5483fb53 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -1416,7 +1418,12 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct=
 amdgpu_dm_connector *aconnect
>  	/*
>  	 * Check for HDMI disconnect with debounce enabled.
>  	 */
> -	debounce_required =3D (aconnector->hdmi_hpd_debounce_delay_ms > 0 &&
> +	debounce_delay_ms =3D aconnector->hdmi_hpd_debounce_delay_ms;
> +	if (!debounce_delay_ms &&
> +	    drm_edid_has_quirk(connector, DRM_EDID_QUIRK_HDMI_HPD_PULSE))
> +		debounce_delay_ms =3D AMDGPU_DM_HDMI_HPD_QUIRK_DEBOUNCE_MS;

[Severity: Low]
Does treating debounce_delay_ms =3D=3D 0 as unset break the documented
0-to-disable contract for amdgpu.hdmi_hpd_debounce_delay_ms?

amdgpu_drv.c declares hdmi_hpd_debounce_delay_ms as a uint and documents
0 as disabling debouncing.  Overriding 0 with 2000 ms for quirked sinks
contradicts that description and leaves users no way to disable
debouncing if an EDID matches by mistake.  Switching the parameter to an
int with -1 for auto and 0 to disable (like nearby amdgpu parameters
such as rebar or user_queue) would preserve a way to opt out.

[Severity: Medium]
Can drm_edid_has_quirk() race with concurrent EDID updates to
connector->display_info.quirks?

handle_hpd_irq_helper() holds only aconnector->hpd_lock here, not
dev->mode_config.mutex which protects connector->display_info.  A
concurrent DRM_IOCTL_MODE_GETCONNECTOR probe updates display_info under
mode_config.mutex without taking hpd_lock:

CPU0                              CPU1
handle_hpd_irq_helper()           drm_helper_probe_single_connector_modes()
  lock(&aconnector->hpd_lock)       lock(&dev->mode_config.mutex)
                                    ...
                                      update_display_info()
                                        drm_reset_display_info()
                                          info->quirks =3D 0
                                        clear_eld()  (sleeps on eld_mutex)
  drm_edid_has_quirk()
    reads info->quirks =3D=3D 0  <-- data race, skips debounce
                                        info->quirks =3D edid_get_quirks(..=
.)

If the read lands during that window, handle_hpd_irq_helper() sees
quirks =3D=3D 0, skips debouncing, and tears down the HDMI link.  Caching
the quirk flag on aconnector under hpd_lock avoids both the data race
and an ABBA lock inversion with amdgpu_dm_connector_poll(), which
acquires hpd_lock while holding mode_config.mutex.

> +
> +	debounce_required =3D (debounce_delay_ms > 0 &&
>  			      dc_is_hdmi_signal(aconnector->dc_link->connector_signal) &&
>  			      new_connection_type =3D=3D dc_connection_none &&
>  			      aconnector->dc_link->local_sink !=3D NULL);

[Severity: Medium]
Does checking aconnector->dc_link->connector_signal miss quirked HDMI
sinks attached through passive DP++ or DVI-to-HDMI adapters?

link->connector_signal is fixed to the physical port type in
construct_phy() (SIGNAL_TYPE_DISPLAY_PORT or DVI), while passive DP++
and DVI-to-HDMI adapters drive TMDS directly and set
local_sink->sink_signal to SIGNAL_TYPE_HDMI_TYPE_A.  Checking
dc_is_hdmi_signal(aconnector->dc_link->local_sink->sink_signal) instead
would let the quirk trigger on those connections as well.

[ ... ]

> @@ -1454,7 +1461,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct =
amdgpu_dm_connector *aconnect
>  		/* Schedule delayed detection. */
>  		if (mod_delayed_work(system_percpu_wq,
>  				 &aconnector->hdmi_hpd_debounce_work,
> -				 msecs_to_jiffies(aconnector->hdmi_hpd_debounce_delay_ms)))
> +				 msecs_to_jiffies(debounce_delay_ms)))
>  			drm_dbg_kms(dev, "HDMI HPD: Re-scheduled debounce work\n");

[Severity: High]
Can enabling the debounce_required branch by default for quirked HDMI
sinks deadlock GPU reset on adev->dm.dc_lock?

Just above this mod_delayed_work() call, handle_hpd_irq_helper() takes
dc_lock unconditionally, unlike the sibling else branch which skips the
lock when amdgpu_in_reset(adev) is true:

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c:handle_hpd_irq_helper=
() {
    ...
	scoped_guard(mutex, &adev->dm.dc_lock) {
		aconnector->hdmi_prev_link_state_valid =3D
			aconnector->dc_link->link_state_valid;
	}
    ...
}

During GPU reset, dm_suspend() holds dm->dc_lock across
amdgpu_dm_commit_zero_streams() and amdgpu_dm_irq_suspend(), which
flushes the HPD workqueue:

CPU0                              CPU1
dm_suspend()                      handle_hpd_irq()
  lock(&dm->dc_lock)                handle_hpd_irq_helper()
  amdgpu_dm_commit_zero_streams()     /* debounce_required =3D=3D true */
  amdgpu_dm_irq_suspend()             lock(&adev->dm.dc_lock)  <-- blocks
    flush_work(&handler->work)  <-- waits for CPU1

This hangs GPU reset recovery indefinitely whenever a quirked HDMI sink
triggers an HPD disconnect during reset.  Guarding the dc_lock
acquisition with !amdgpu_in_reset(adev), matching the sibling else
branch, would avoid the deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214150703.1702=
299-1-zboszor@gmail.com?part=3D3
