Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D5C606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 19:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDl4mJrT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0979D10EBF6;
	Tue, 29 Dec 2026 19:31:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5854510EBF6
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 19:31:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E91EE43891;
 Tue, 29 Dec 2026 19:31:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B926C1F000DC;
 Tue, 29 Dec 2026 19:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798572678;
 bh=BvDBN6HX2CRrxI+4ULVV/rjDneM1BXoybCAsRwyaoRs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XDl4mJrTb1FgXbJgb9j24jcV+niVu+eKki5XHFrdGOmUA6AJ19Kr8J/4tHvORC/y/
 E/5xK9Hm2bfF67cWO1OCe4Ctc7c7IwsgR5WIBY7zc6KujkyYVd6bG0eQ9inniwDi8K
 0iKlSSu9GiokRBMFHfSOixRxo7G70e8fcicR8lCiN+Xn++2wA84p6EgEREeszqQsue
 vLEuvbRQq7ulHD99bHkFmiJvqjlXvZreMwpZIJiq5i0U1/WHxlcWp3Xa1tJMGRpiS1
 SK2iSXfLrWi2k3LUDn8S9WnP/Q73g8HtBUFUiKYHWtVfoB/sIETjF0MudowvQOZWMx
 z5k5cwxlBIInw==
Message-ID: <sashiko-outbox-292010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Move iMac secondary tile unlock into
 the link service
To: "Fangzhi Zuo" <jerry.zuo@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261229192245.12407-1-jerry.zuo@amd.com>
References: <20261229192245.12407-1-jerry.zuo@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:31:18 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amd/display: secondary tile HPD and pipe ordering broken on
  boot/resume
- [High] drm/amd/display: skip DPCD 0x310 in
  dpcd_set_source_specific_data() on detect
- [Medium] drm/amd/display: unlocked local_sink UAF in
  edp_disable_secondary_tile()
- [Medium] drm/amd/display: DPCD AUX crash on non-DP link in
  edp_disable_secondary_tile()
--

commit 533b2252571cbb05e9428a451c93ba382aa3ecd9
Author: Fangzhi Zuo <jerry.zuo@amd.com>

drm/amd/display: Move iMac secondary tile unlock into the link service

This commit refactors the Apple 4K/5K iMac 2x1 tiled panel handling by
replacing dc_link::apple_imac_peer with DMI and EDID quirks and moving the
secondary tile enable and disable DPCD sequences into link_edp_panel_contro=
l.c.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c60..fef7610e71c23 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -1791,7 +1776,11 @@ static int dm_suspend(struct amdgpu_ip_block *ip_b=
lock)
> =20
>  	amdgpu_dm_hpd_rx_irq_work_suspend(dm);
> =20
> -	amdgpu_dm_apple_imac_unlatch(dm->dc);
> +	for (unsigned int i =3D 0; i < dm->dc->link_count; i++) {
> +		if (!dc_link_disable_secondary_tile(dc_get_link_at_index(dm->dc, i)))
> +			drm_dbg_kms(adev_to_drm(adev),
> +				    "Failed to disable secondary tile on link %u\n", i);
> +	}
> =20
>  	dc_set_power_state(dm->dc, DC_ACPI_CM_POWER_STATE_D3);

[Severity: Medium]
Can dc_link_disable_secondary_tile() hit a use-after-free on link->local_si=
nk
here?

dm_suspend() drops dm->dc_lock just above this loop and does not hold any
connector hpd_lock.  Inside edp_disable_secondary_tile(),
edp_is_embedded_tiled_panel() dereferences local_sink on the eDP link and on
every other dc->links[] entry without a lock or a dc_sink reference.

When amdgpu_hdmi_hpd_debounce_delay_ms is non-zero,
amdgpu_dm_hdmi_hpd_debounce_work() runs on the non-freezable system_percpu_=
wq
and is not cancelled by dm_suspend() or amdgpu_dm_irq_suspend():

CPU0                                    CPU1
dm_suspend()
  amdgpu_dm_irq_suspend()
  /* dc_lock already dropped */
  dc_link_disable_secondary_tile()
    edp_disable_secondary_tile()
      edp_is_embedded_tiled_panel(tile)
                                        amdgpu_dm_hdmi_hpd_debounce_work()
                                          lock(&aconnector->hpd_lock)
                                          lock(&dm->dc_lock)
                                          dc_link_detect()
                                            link_disconnect_sink()
                                          ...
                                          dc_sink_release() /* frees sink */
        tile->local_sink->edid_caps...  <-- use-after-free

The same unlocked access can also race with debugfs trigger_hotplug() freei=
ng
local_sink under aconnector->hpd_lock during non-frozen suspend or shutdown
paths.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drive=
rs/gpu/drm/amd/display/dc/link/link_detection.c
> index 0880b2bf5d19b..3744bdcfcb8ac 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c

[ ... ]

> @@ -1656,11 +1663,6 @@ bool link_detect_connection_type(struct dc_link *l=
ink, enum dc_connection_type *
>  		}
>  	}
> =20
> -	if (*type =3D=3D dc_connection_none && link->apple_imac_peer) {
> -		core_link_write_dpcd(link->apple_imac_peer, 0x4F1, &(const uint8_t){1}=
, 1);
> -		*type =3D dc_connection_single;
> -	}
> -
>  	return true;
>  }

[Severity: High]
Can removing the link_detect_connection_type() fallback leave the secondary
tile undetected or unlit on boot and resume?

During boot, amdgpu_dm_initialize_drm_device() probes dc->links[] in BIOS
connector order before display IRQ handlers are registered or
amdgpu_dm_hpd_init() enables HPD interrupts.  If the secondary DP link has a
lower index than eDP, it is probed while HPD is still low and marked
disconnected, and any HPD edge raised when eDP later calls
edp_enable_secondary_tile() is lost.

On S3/S4 resume, dm_resume() runs connector detection and
dm_destroy_cached_state() before amdgpu_dm_irq_resume_late() re-enables
long-pulse HPD interrupts, so a secondary link probed before eDP is
disconnected after dm_suspend() disabled the secondary tile.

Even when eDP is probed first, if the panel only asserts secondary HPD once
enable_link() trains eDP (as the new comment in link_dpms_v1.c states), boot
and resume probing still see dc_connection_none, and fast or seamless boot
paths returning DC_DPMS_SKIPPED_HANDSHAKE in link_set_dpms_on_v1() skip
enable_link() altogether.

Finally, when both tiles are enabled in a single commit,
dce110_apply_ctx_to_hw() enables pipes in pipe_ctx index order without
ensuring eDP precedes the secondary DP pipe, so the secondary link can be
trained before eDP calls edp_enable_secondary_tile().

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capabi=
lity.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> index e9ac5f154e79e..5cef504de6141 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
> @@ -1483,7 +1483,8 @@ void dpcd_set_source_specific_data(struct dc_link *=
link)
>  				sizeof(link->dc->vendor_signature.data.raw));
>  	}
> =20
> -	if (link->apple_imac_peer)
> +	if (link->connector_signal !=3D SIGNAL_TYPE_EDP &&
> +	    edp_is_embedded_tiled_panel(link))
>  		core_link_write_dpcd(link, DP_SOURCE_TABLE_REVISION,
>  				     (const uint8_t[]){0x04, 0x1d, 0x03}, 3);
>  }

[Severity: High]
Does gating this DP_SOURCE_TABLE_REVISION write on
edp_is_embedded_tiled_panel() skip writing DPCD 0x310 during secondary link
detection?

In detect_link_and_local_sink(), link_disconnect_sink() clears
link->local_sink to NULL before detect_dp() -> detect_dp_sink_caps() ->
retrieve_link_cap() calls dpcd_set_source_specific_data().  link->local_sink
is only created and its EDID quirks parsed afterward, so
edp_is_embedded_tiled_panel() always returns false during retrieve_link_cap=
().

link_detect() then runs destructive verify_link_capability() ->
dp_verify_link_cap() on the secondary SIGNAL_TYPE_DISPLAY_PORT link without
calling dpcd_set_source_specific_data().  If the TCON requires DPCD 0x310 to
expose receiver caps or pass training, detection fails or verified_link_cap
falls back to fail-safe settings, regressing commit ce7a11ca83c5
("drm/amd/display: unlock secondary tile on Apple 4K/5K iMac panels").

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel=
_control.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_c=
ontrol.c
> index b1858e80b44aa..97dd3e6c9898b 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_contro=
l.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_contro=
l.c

[ ... ]

> +bool edp_is_embedded_tiled_panel(const struct dc_link *link)
> +{
> +	return link->ctx->dce_version < DCE_VERSION_12_0 && link->local_sink &&
> +	       link->local_sink->edid_caps.panel_patch.embedded_tiled_slave;
> +}
> +

[ ... ]

> +	/* Reset the secondary tile before the eDP root disables it. */
> +	for (i =3D 0; i < link->dc->link_count; i++) {
> +		struct dc_link *tile =3D link->dc->links[i];
> +
> +		if (tile =3D=3D link || !edp_is_embedded_tiled_panel(tile))
> +			continue;
> +
> +		if (core_link_write_dpcd(tile, DP_SOURCE_TABLE_REVISION,
> +					 zeros, sizeof(zeros)) !=3D DC_OK)
> +			success =3D false;

[Severity: Medium]
Can edp_disable_secondary_tile() issue DPCD AUX transfers on a non-DP link =
and
crash during suspend?

Neither apply_edid_quirks() nor edp_is_embedded_tiled_panel() checks
dc_is_dp_signal(link->connector_signal).  If an HDMI, DVI, VGA, or LVDS
connector on a DCE < 12 system with a matching eDP panel exposes an EDID wi=
th
one of the matched Apple panel IDs, edp_disable_secondary_tile() will call
core_link_write_dpcd() on it.

Because amdgpu_dm_connector_init() only calls
amdgpu_dm_initialize_dp_connector() for DP signals, non-DP connectors leave
dm_dp_aux.aux.hw_mutex uninitialized and dm_dp_aux.aux.transfer NULL, causi=
ng
drm_dp_dpcd_access() to lock an uninitialized mutex and dereference a NULL
function pointer.  Checking dc_is_dp_signal(link->connector_signal) in
edp_is_embedded_tiled_panel() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229192245.1240=
7-1-jerry.zuo@amd.com?part=3D1
