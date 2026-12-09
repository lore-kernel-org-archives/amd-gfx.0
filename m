Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F318C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcdQLjkX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95BCB10E1B5;
	Wed,  9 Dec 2026 19:53:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C04310E1B5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:52:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D180943DCD;
 Wed,  9 Dec 2026 19:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18AE1F0092B;
 Wed,  9 Dec 2026 19:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845976;
 bh=tW0aXR4uZlgNhXMn48o+iVA1ExwiP/xpruPAcfcOsZA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fcdQLjkXLGWVXiky1c+usLHhvW27je+d6Sb1lhizcqLuXgsBg/N9Fx2/TtdEsaqrh
 qK6MyyoFh5FNUZ81TG7k+s9+Jw4obbIYH3OLIYxD+ia4DeQ35dQop0YyM6+hcPOisg
 dU+5hhhM45HxCPwFWcQtQF7PK2gmL/x1mjOLJYAmdpvGtXe9Y+8wnzS81JkBPCwsq7
 gJvUYPHdf4TRaRrvThxIzqHhYpaxS6mdwKN5+fMFodMJsBGe+yntYM2IHytktJ4QnY
 o4JxSzuKSvRNW0M+uDSxuT/1KNkeW3KX3mevdd5wOdauk85nLg6n1c73+eyMNCS/2h
 xyncvjHhpWzJA==
Message-ID: <sashiko-outbox-259561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 49/52] drm/amd/display: Manage Apple secondary DP links
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-50-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-50-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:52:56 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amd/display: manage_secondary_link quirk leaks across
  sinks and races
- [Medium] drm/amd/display: unlocked tile check in
  amdgpu_dm_manage_secondary_link()
- [Medium] drm/amd/display: nested AUX retry loop in
  amdgpu_dm_manage_secondary_link()
- [Medium] drm/amd/display: IPS race in
  amdgpu_dm_manage_secondary_link() DPCD access
--

commit 7936ef2505ee3dd76f54c1bfe6e60d8d1d6872d8
Author: Fangzhi Zuo <jerry.zuo@amd.com>

drm/amd/display: Manage Apple secondary DP links

This commit adds EDID quirks for Apple XDR panels (AE22/AE2E) and programs
DPCD 0x427 on the primary tile during connector detection based on DSC and
FEC support.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index 68f4d6e500d1a..b17bc1bfc45a2 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -910,6 +910,7 @@ struct amdgpu_dm_connector {
>  	struct dc_sink *dc_em_sink;
> =20
>  	/* DM only */
> +	bool manage_secondary_link;
>  	struct drm_dp_mst_topology_mgr mst_mgr;
>  	struct amdgpu_dm_dp_aux dm_dp_aux;
>  	struct drm_dp_mst_port *mst_output_port;

[Severity: Medium]
Can storing manage_secondary_link on struct amdgpu_dm_connector leak the
quirk across sinks and race with other EDID parsing paths?

apply_edid_quirks() is the only place that clears manage_secondary_link, and
the disconnect path in amdgpu_dm_update_connector_after_detect() leaves it
set.  If an Apple XDR is unplugged and a later DisplayPort sink fails EDID
reading, dm_helpers_read_local_edid() clears connector->has_tile and returns
without calling apply_edid_quirks(), while detect_link_and_local_sink() sti=
ll
retains a DisplayPort local_sink for fail-safe mode.
amdgpu_dm_manage_secondary_link() then issues Apple DPCD 0x427 writes to the
unrelated sink.

In addition, link_add_remote_sink() and amdgpu_dm_connector_funcs_force()
call dm_helpers_parse_edid_caps() -> apply_edid_quirks() under
dev->mode_config.mutex without holding aconnector->hpd_lock, racing with
amdgpu_dm_manage_secondary_link() and mutating manage_secondary_link on an
MST root connector.  Storing this flag in dc_sink->edid_caps.panel_patch
alongside disable_second_tile would tie it to the sink lifetime and avoid
both problems.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index f074f0dd16d48..362a3c6ce7e38 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c

[ ... ]

> +STATIC_IFN_KUNIT void amdgpu_dm_manage_secondary_link(struct amdgpu_dm_c=
onnector *aconnector)
> +{
> +	struct dc_link *link =3D aconnector->dc_link;
> +	u8 secondary_link_ctrl;
> +	u8 read_link_ctrl;
> +	unsigned int retry;
> +	bool dsc_available;
> +
> +	if (!aconnector->manage_secondary_link || !link || !link->local_sink ||
> +	    link->local_sink->sink_signal !=3D SIGNAL_TYPE_DISPLAY_PORT)
> +		return;
> +
> +	if (aconnector->base.has_tile &&
> +	    (aconnector->base.tile_h_loc || aconnector->base.tile_v_loc))
> +		return;

[Severity: Medium]
Can this secondary-tile check race with concurrent EDID updates and allow a
secondary Apple XDR tile to write DPCD 0x427?

amdgpu_dm_manage_secondary_link() is called at the start of
amdgpu_dm_update_connector_after_detect() without dev->mode_config.mutex,
before aconnector->drm_edid is updated.  Userspace connector probing via
DRM_IOCTL_MODE_GETCONNECTOR holds dev->mode_config.mutex without
aconnector->hpd_lock and calls drm_edid_connector_update() through
amdgpu_dm_connector_detect() -> amdgpu_dm_hide_secondary_tile_from_userspac=
e(),
which clears connector->has_tile before reparsing DisplayID blocks:

CPU0 (HPD)                        CPU1 (GETCONNECTOR)
handle_hpd_irq_helper()
  lock(&aconnector->hpd_lock)
                                  amdgpu_dm_connector_detect()
                                    lock(&dev->mode_config.mutex)
                                    ...
                                    drm_edid_connector_update()
                                      _drm_update_tile_info()
                                        connector->has_tile =3D false;
  ...
  amdgpu_dm_manage_secondary_link()
    if (base.has_tile && ...)
      <-- sees false, bypasses guard
    dm_helpers_dp_write_dpcd(...)

Running before the aconnector->dc_sink =3D=3D sink early return also trigge=
rs
redundant DPCD 0x427 polling and writes on unchanged-sink DP short pulses.
Snapshotting the tile status under dev->mode_config.mutex after
drm_edid_connector_update() in the changed-sink branch and running the DPCD
write after unlocking avoids both issues.

[ ... ]

> +	for (retry =3D 0; retry < DP_APPLE_SECONDARY_LINK_CTRL_RETRIES; retry++=
) {
> +		if (dm_helpers_dp_read_dpcd(link->ctx, link, DP_APPLE_SECONDARY_LINK_C=
TRL,
> +					    &read_link_ctrl, sizeof(read_link_ctrl)) &&
> +		    !(read_link_ctrl & DP_APPLE_SECONDARY_LINK_CTRL_BUSY)) {
> +			if (!dm_helpers_dp_write_dpcd(link->ctx, link,
> +						      DP_APPLE_SECONDARY_LINK_CTRL,
> +						      &secondary_link_ctrl,
> +						      sizeof(secondary_link_ctrl)))
> +				drm_dbg_driver(aconnector->base.dev,
> +					       "Failed to update Apple secondary link control\n");
> +			return;
> +		}
> +
> +		fsleep(1000);
> +	}

[Severity: Medium]
Should this loop abort immediately when dm_helpers_dp_read_dpcd() fails
instead of retrying as if DP_APPLE_SECONDARY_LINK_CTRL_BUSY were set?

drm_dp_dpcd_access() already retries a failing AUX transfer up to 32 times.
Retrying the outer loop 20 times on read failure amplifies a single AUX err=
or
into 640 attempts while holding aconnector->hpd_lock, and on USB4/Thunderbo=
lt
DPIA links each timeout in amdgpu_dm_process_dmub_aux_transfer_sync() can
wait up to 10 * HZ under adev->dm.dpia_aux_lock.  The trailing fsleep(1000)
also runs even after the final retry attempt.

[ ... ]

> @@ -518,6 +571,7 @@ void amdgpu_dm_update_connector_after_detect(
>  	if (sink)
>  		dc_sink_retain(sink);
> =20
> +	amdgpu_dm_manage_secondary_link(aconnector);

[Severity: Medium]
Can calling amdgpu_dm_manage_secondary_link() here race with IPS re-entry on
DCN35+ hardware?

Detection callers such as handle_hpd_irq_helper() release adev->dm.dc_lock
before calling amdgpu_dm_update_connector_after_detect(), leaving up to 20
DPCD AUX reads and a write running without dc_lock or
dc_exit_ips_for_hw_access():

CPU0 (HPD)                        CPU1 (idle_worker)
                                  amdgpu_dm_idle_worker()
                                    lock(&dm->dc_lock)
                                    dc_allow_idle_optimizations(dc, false)
                                    unlock(&dm->dc_lock)
                                    fsleep(HPD_DETECTION_TIME_uS)
handle_hpd_irq_helper()
  lock(&dm->dc_lock)
  dc_exit_ips_for_hw_access(dc)
  dc_link_detect(...)
  unlock(&dm->dc_lock)
                                    lock(&dm->dc_lock)
                                    dc_allow_idle_optimizations(dc, true)
  amdgpu_dm_update_connector_after_detect()
    amdgpu_dm_manage_secondary_link()
      dm_helpers_dp_read_dpcd(...)
        <-- unlocked IPS exit / AUX access racing with IPS entry

When amdgpu_dm_idle_worker() wakes, connector->status is still disconnected
and idle_work->enable is still true, so it re-allows IPS under dc_lock.  The
subsequent unlocked AUX transfers can then access DCN AUX registers during
IPS entry or race dc_dmub_srv_apply_idle_power_optimizations() against lock=
ed
IPS entry on non-atomic IPS state and SMU mailbox accesses, and on DMUB/DPIA
AUX can re-allow IPS before the async reply completes.  The debugfs
trigger_hotplug() path similarly drops dc_lock before this call and omits
dc_exit_ips_for_hw_access().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D49
