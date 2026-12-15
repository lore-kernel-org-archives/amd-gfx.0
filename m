Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2712B606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtW2r9cU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B471510E076;
	Tue, 15 Dec 2026 16:18:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E12C10E076
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:18:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55B2543D5A;
 Tue, 15 Dec 2026 16:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D981F00936;
 Tue, 15 Dec 2026 16:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797351491;
 bh=J3lwtYCAYsdX1Jk0dk+Dl/4q1BZIvDB3q0QqeVfeUsc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=YtW2r9cUtFET0gmzUDwZ2eAD8D9T+STZ2bVCZbuRmzbKbMSc4qzY6aycsDuM13uxt
 bP0qq5oo3OD5Dq+3CU0Ky0GId4+/TF8m3LWQIIEIrt4bQtng5T5OR7oej6kgXfrKl+
 qyEm23Mx9XDbxd4nSn39BUd3eCyobf9YtNpSvC+6gtQ++Zl/laF7F//BqWjg6lPpHG
 tuigaPcNpkLqbtcQqWIsZJNpQjeEL7/OKCeUjmE4/oO9tfedTLNnkxewtadqYcflln
 bGi23qs1lW/22hOz8tA0L+oBiuXHQGEedsr9WtSGe9p0KKiopRukJKrB3YhewrMCj+
 hkRUhaJDVbRfw==
Message-ID: <212568fa-3078-44bc-be43-9bf7c7d14d45@kernel.org>
Date: Tue, 15 Dec 2026 10:18:09 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "drm/amd/display: Clean up FreeSync capability
 detection"
Content-Language: en-US
To: Alex Hung <alex.hung@amd.com>, amd-gfx@lists.freedesktop.org,
 alexander.deucher@amd.com, Haoming.Qi@amd.com, harry.wentland@amd.com,
 sunpeng.li@amd.com
Cc: Alex Huang <Alex.Huang2@amd.com>
References: <20261214225148.554179-1-alex.hung@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261214225148.554179-1-alex.hung@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 16:51, Alex Hung wrote:
> This reverts commit ee28f3446dde3049c23ff647fcdab2f9c4944876.
> 
> Pulling get_amd_vsdb() and applying the AMD VSDB refresh range globally
> in amdgpu_dm_update_freesync_caps() introduces several regressions:
> 
> - DP and eDP sinks report the AMD VSDB refresh range instead of the
>    base EDID Display Range Limits, breaking
>    igt@amdgpu/amd_vrr_range@freesync-parsing when the ranges differ.
> - Sinks with an AMD VSDB where freesync_supported is false skip the
>    monitor_range fallback, leaving min_vfreq/max_vfreq zero or stale.
> - DP sinks without allow_invalid_MSA_timing_param still populate
>    min_vfreq/max_vfreq.
> - The PCON path applies the VSDB range even when amd_vsdb_version is 0.
> 
> Revert to per-signal AMD VSDB lookup and refresh rate range handling.
> 
> Fixes: ee28f3446dde ("drm/amd/display: Clean up FreeSync capability detection")
> Cc: Alex Huang <Alex.Huang2@amd.com>
> Cc: Mario Limonciello <superm1@kernel.org>
> Signed-off-by: Alex Hung <alex.hung@amd.com>
> ---

This is one of those cases that went through drm-misc-next because it 
was part of a larger series.

Can we make sure that the failure happens on drm-next before reverting 
in ASDN?  If it doesn't happen on ASDN we probably need to rebase ASDN 
or bring more back from drm-next.

>   .../display/amdgpu_dm/amdgpu_dm_connector.c   | 198 ++++++++++--------
>   1 file changed, 109 insertions(+), 89 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 7385c146f1fb..afe84c6d0927 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -3861,7 +3861,7 @@ static bool amdgpu_dm_apply_hdmi_vrr_override(struct drm_connector *connector,
>   void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
>   				    const struct drm_edid *drm_edid, bool do_mccs)
>   {
> -	bool has_vsdb = 0;
> +	bool has_vsdb = false;
>   	struct amdgpu_dm_connector *amdgpu_dm_connector =
>   			to_amdgpu_dm_connector(connector);
>   	struct dm_connector_state *dm_con_state = NULL;
> @@ -3922,32 +3922,24 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
>   	     connector->display_info.monitor_range.max_vfreq == 0))
>   		parse_edid_displayid_vrr(connector, edid);
>   
> -	has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info) != 0;
> -	amdgpu_dm_connector->vsdb_info = vsdb_info;
> -
> -	if (has_vsdb) {
> -		/* copy refresh rate info as long as VSDB advertises FreeSync */
> -		if (vsdb_info.freesync_supported) {
> -			amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
> -			amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
> -
> -			connector->display_info.monitor_range.min_vfreq =
> -				vsdb_info.min_refresh_rate_hz;
> -			connector->display_info.monitor_range.max_vfreq =
> -				vsdb_info.max_refresh_rate_hz;
> -		}
> -	} else {
> -		/* fall back to the base EDID range when there is no VSDB */
> -		amdgpu_dm_connector->min_vfreq = connector->display_info.monitor_range.min_vfreq;
> -		amdgpu_dm_connector->max_vfreq = connector->display_info.monitor_range.max_vfreq;
> -	}
> -
>   	if (edid && sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT_MST &&
>   	    amdgpu_dm_connector->mst_output_port) {
>   		struct drm_dp_aux *aux = &amdgpu_dm_connector->mst_output_port->aux;
>   		u8 port_count = 0;
>   		int msa_ret;
>   
> +		has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info) != 0;
> +		amdgpu_dm_connector->vsdb_info = vsdb_info;
> +		if (has_vsdb && vsdb_info.freesync_supported) {
> +			amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
> +			amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
> +		} else {
> +			amdgpu_dm_connector->min_vfreq =
> +				connector->display_info.monitor_range.min_vfreq;
> +			amdgpu_dm_connector->max_vfreq =
> +				connector->display_info.monitor_range.max_vfreq;
> +		}
> +
>   		/* Read IGNORE_MSA from the downstream MST receiver. */
>   		msa_ret = drm_dp_dpcd_readb(aux, DP_DOWN_STREAM_PORT_COUNT, &port_count);
>   		mst_ignore_msa = msa_ret == 1 &&
> @@ -3963,86 +3955,105 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
>   			 msa_ret, mst_ignore_msa,
>   			 amdgpu_dm_connector->min_vfreq, amdgpu_dm_connector->max_vfreq,
>   			 freesync_capable);
> -	} else if (sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT ||
> -		   sink->sink_signal == SIGNAL_TYPE_EDP) {
> +	} else if (edid && (sink->sink_signal == SIGNAL_TYPE_DISPLAY_PORT ||
> +		     sink->sink_signal == SIGNAL_TYPE_EDP)) {
>   		if (amdgpu_dm_connector->dc_link &&
> -		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_param &&
> -		    amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
> -			freesync_capable = true;
> +		    amdgpu_dm_connector->dc_link->dpcd_caps.allow_invalid_MSA_timing_param) {
> +			amdgpu_dm_connector->min_vfreq = connector->display_info.monitor_range.min_vfreq;
> +			amdgpu_dm_connector->max_vfreq = connector->display_info.monitor_range.max_vfreq;
> +			if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
> +				freesync_capable = true;
> +		}
> +
> +		get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
>   
>   		if (vsdb_info.replay_mode) {
> +			amdgpu_dm_connector->vsdb_info.replay_mode = vsdb_info.replay_mode;
> +			amdgpu_dm_connector->vsdb_info.amd_vsdb_version = vsdb_info.amd_vsdb_version;
>   			amdgpu_dm_connector->as_type = ADAPTIVE_SYNC_TYPE_EDP;
>   		}
> -	} else if (has_vsdb && (sink->sink_signal == SIGNAL_TYPE_HDMI_TYPE_A ||
> -				sink->sink_signal == SIGNAL_TYPE_HDMI_FRL)) {
> +
> +	} else if (drm_edid &&
> +		  (sink->sink_signal == SIGNAL_TYPE_HDMI_TYPE_A ||
> +		   sink->sink_signal == SIGNAL_TYPE_HDMI_FRL)) {
>   		if (amdgpu_dm_apply_hdmi_vrr_override(connector, sink, &force_hdmi_vrr))
>   			goto update;
> +
>   		if (!force_hdmi_vrr) {
> +			has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
>   			amdgpu_dm_connector->vsdb_info = vsdb_info;
> -			sink->edid_caps.freesync_vcp_code = vsdb_info.freesync_mccs_vcp_code;
> +			if (has_vsdb) {
> +				sink->edid_caps.freesync_vcp_code =
> +					vsdb_info.freesync_mccs_vcp_code;
>   
> -			if (vsdb_info.freesync_supported) {
> -				amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
> -				amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
> -				if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
> -					freesync_capable = true;
> -
> -				connector->display_info.monitor_range.min_vfreq = vsdb_info.min_refresh_rate_hz;
> -				connector->display_info.monitor_range.max_vfreq = vsdb_info.max_refresh_rate_hz;
> +				if (vsdb_info.freesync_supported) {
> +					amdgpu_dm_connector->min_vfreq =
> +						vsdb_info.min_refresh_rate_hz;
> +					amdgpu_dm_connector->max_vfreq =
> +						vsdb_info.max_refresh_rate_hz;
> +					if (amdgpu_dm_connector->max_vfreq -
> +					    amdgpu_dm_connector->min_vfreq > 10)
> +						freesync_capable = true;
> +
> +					connector->display_info.monitor_range.min_vfreq =
> +						vsdb_info.min_refresh_rate_hz;
> +					connector->display_info.monitor_range.max_vfreq =
> +						vsdb_info.max_refresh_rate_hz;
> +				}
>   			}
> +
> +			drm_dbg_driver(adev_to_drm(adev),
> +				       "VRR: FreeSync hdmi_freesync=%d min=%d max=%d freesync_capable=%d\n",
> +				       vsdb_info.freesync_supported,
> +				       vsdb_info.min_refresh_rate_hz,
> +				       vsdb_info.max_refresh_rate_hz, freesync_capable);
>   		}
> -	}
>   
> -	drm_dbg_driver(adev_to_drm(adev),
> -		       "VRR: amd_vsdb fs_sup=%d min=%d max=%d fs_capable=%d\n",
> -		       vsdb_info.freesync_supported,
> -		       vsdb_info.min_refresh_rate_hz,
> -		       vsdb_info.max_refresh_rate_hz, freesync_capable);
> +		/*
> +		 * If AMD VSDB didn't provide a valid FreeSync range, fall back to
> +		 * the HDMI 2.1 VRR capability parsed from the HF-VSDB.
> +		 */
> +		if (!freesync_capable && connector->display_info.hdmi.vrr_cap.supported) {
> +			struct drm_hdmi_vrr_cap *vrr_cap =
> +				&connector->display_info.hdmi.vrr_cap;
>   
> -	/*
> -	 * If AMD VSDB didn't provide a valid FreeSync range, fall back to
> -	 * the HDMI 2.1 VRR capability parsed from the HF-VSDB.
> -	 */
> -	if (!freesync_capable && connector->display_info.hdmi.vrr_cap.supported) {
> -		struct drm_hdmi_vrr_cap *vrr_cap =
> -			&connector->display_info.hdmi.vrr_cap;
> +			drm_dbg_driver(adev_to_drm(adev),
> +				       "VRR: HDMI_VRR hdmi_vrr=1 vrr_cap[sup=%d min=%d max=%d] mrange_max=%d\n",
> +				       vrr_cap->supported, vrr_cap->vrr_min, vrr_cap->vrr_max,
> +				       connector->display_info.monitor_range.max_vfreq);
>   
> -		drm_dbg_driver(adev_to_drm(adev),
> -			       "VRR: HF-VSDB fallback: hdmi_vrr=1 vrr_cap[sup=%d min=%d max=%d] mrange_max=%d\n",
> -			       vrr_cap->supported, vrr_cap->vrr_min, vrr_cap->vrr_max,
> -			       connector->display_info.monitor_range.max_vfreq);
> -
> -		if (vrr_cap->supported && vrr_cap->vrr_min > 0) {
> -			amdgpu_dm_connector->min_vfreq = vrr_cap->vrr_min;
> -			amdgpu_dm_connector->max_vfreq = vrr_cap->vrr_max ?
> -				vrr_cap->vrr_max :
> -				connector->display_info.monitor_range.max_vfreq;
> +			if (vrr_cap->supported && vrr_cap->vrr_min > 0) {
> +				amdgpu_dm_connector->min_vfreq = vrr_cap->vrr_min;
> +				amdgpu_dm_connector->max_vfreq = vrr_cap->vrr_max ?
> +					vrr_cap->vrr_max :
> +					connector->display_info.monitor_range.max_vfreq;
>   
> -			/*
> -			 * VRRMAX = 0 in the HF-VSDB means "up to the Base
> -			 * Refresh Rate". If the EDID also did not provide a
> -			 * monitor range max, fall back to the Base Refresh
> -			 * Rate (the highest refresh rate of the preferred
> -			 * timing) so a valid VRR range is still reported to
> -			 * userspace.
> -			 */
> -			if (!amdgpu_dm_connector->max_vfreq) {
> -				struct drm_display_mode *brr_mode =
> -					amdgpu_dm_get_highest_refresh_rate_mode(amdgpu_dm_connector, true);
> +				/*
> +				 * VRRMAX = 0 in the HF-VSDB means "up to the Base
> +				 * Refresh Rate". If the EDID also did not provide a
> +				 * monitor range max, fall back to the Base Refresh
> +				 * Rate (the highest refresh rate of the preferred
> +				 * timing) so a valid VRR range is still reported to
> +				 * userspace.
> +				 */
> +				if (!amdgpu_dm_connector->max_vfreq) {
> +					struct drm_display_mode *brr_mode =
> +						amdgpu_dm_get_highest_refresh_rate_mode(amdgpu_dm_connector, true);
>   
> -				if (brr_mode)
> -					amdgpu_dm_connector->max_vfreq =
> -						drm_mode_vrefresh(brr_mode);
> -			}
> +					if (brr_mode)
> +						amdgpu_dm_connector->max_vfreq =
> +							drm_mode_vrefresh(brr_mode);
> +				}
>   
> -			if (amdgpu_dm_connector->max_vfreq -
> -			    amdgpu_dm_connector->min_vfreq > 10)
> -				freesync_capable = true;
> +				if (amdgpu_dm_connector->max_vfreq -
> +				    amdgpu_dm_connector->min_vfreq > 10)
> +					freesync_capable = true;
>   
> -			connector->display_info.monitor_range.min_vfreq =
> -				amdgpu_dm_connector->min_vfreq;
> -			connector->display_info.monitor_range.max_vfreq =
> -				amdgpu_dm_connector->max_vfreq;
> +				connector->display_info.monitor_range.min_vfreq =
> +					amdgpu_dm_connector->min_vfreq;
> +				connector->display_info.monitor_range.max_vfreq =
> +					amdgpu_dm_connector->max_vfreq;
> +			}
>   		}
>   	}
>   
> @@ -4050,15 +4061,24 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
>   	    sink->sink_signal != SIGNAL_TYPE_DISPLAY_PORT_MST)
>   		as_type = dm_get_adaptive_sync_support_type(amdgpu_dm_connector->dc_link);
>   
> -	if (has_vsdb && as_type == FREESYNC_TYPE_PCON_IN_WHITELIST) {
> -		sink->edid_caps.freesync_vcp_code = vsdb_info.freesync_mccs_vcp_code;
> +	if (as_type == FREESYNC_TYPE_PCON_IN_WHITELIST) {
> +		has_vsdb = get_amd_vsdb(amdgpu_dm_connector, &vsdb_info);
> +		if (has_vsdb) {
> +			amdgpu_dm_connector->vsdb_info = vsdb_info;
> +			sink->edid_caps.freesync_vcp_code = vsdb_info.freesync_mccs_vcp_code;
>   
> -		if (vsdb_info.freesync_supported && vsdb_info.amd_vsdb_version > 0) {
> -			amdgpu_dm_connector->pack_sdp_v1_3 = true;
> -			amdgpu_dm_connector->as_type = as_type;
> +			if (vsdb_info.freesync_supported && vsdb_info.amd_vsdb_version > 0) {
> +				amdgpu_dm_connector->pack_sdp_v1_3 = true;
> +				amdgpu_dm_connector->as_type = as_type;
>   
> -			if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
> -				freesync_capable = true;
> +				amdgpu_dm_connector->min_vfreq = vsdb_info.min_refresh_rate_hz;
> +				amdgpu_dm_connector->max_vfreq = vsdb_info.max_refresh_rate_hz;
> +				if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
> +					freesync_capable = true;
> +
> +				connector->display_info.monitor_range.min_vfreq = vsdb_info.min_refresh_rate_hz;
> +				connector->display_info.monitor_range.max_vfreq = vsdb_info.max_refresh_rate_hz;
> +			}
>   		}
>   	}
>   

