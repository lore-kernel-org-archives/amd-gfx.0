Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A224606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aorKpV62
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9999710EC06;
	Mon, 14 Dec 2026 16:24:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39BE010E885;
 Mon, 14 Dec 2026 16:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797265466; x=1828801466;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=2Oi5s4epZZIGhQY+cen+kuusfysEh2l3C3iEwv6yq1Q=;
 b=aorKpV62VAmLXxEKmQH/EwX5oguBdMemrSib/o8UQjoQ/ctUFus9VkpP
 7bBnB+bsWb1XufomTSWUR9jWN9E7gDINKXHZeUQhzhScmcOKmFfATs4Gd
 QsWQpmW+1MpEb/RD0pg4woxhP8lj8seKdL7mdoCPZaOu+AO5yLZXwgyPF
 vcNFhjTBjD+QZziVLi8OShaWWxKwf94XExStEhABcgzVJyoy99VUyDAAc
 Onoj81ZQm/OUT8OqULRIBfyzcg6TvLoyBQLaQb3cCZx+3o3Nwb23AWdkd
 l+AZstMmmUs6azaQkeDn4jSXDNxEy7YkCO2MyJYWenVkYhOl2OSIDPNji Q==;
X-CSE-ConnectionGUID: tSsE3OgSQ5OYZaG6ZLa/Qw==
X-CSE-MsgGUID: zZnURqkGQKGkhRKW5lx4Og==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6310772"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6310772"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 08:24:25 -0800
X-CSE-ConnectionGUID: yjtYavsqRYKrgismflb4dg==
X-CSE-MsgGUID: JQ1g8aVWQlubyjiuXiTbuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16889721"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 08:24:22 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Adriano Vero <litaliano00.contact@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: alexander.deucher@amd.com, harry.wentland@amd.com, sunpeng.li@amd.com,
 siqueira@igalia.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org, Adriano Vero
 <litaliano00.contact@gmail.com>, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH v2 1/2] drm/edid: populate monitor_range from DisplayID
 v2r0 Dynamic Video Timing block
In-Reply-To: <20260401230735.4866-1-litaliano00.contact@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20260328132027.22383-1-litaliano00.contact@gmail.com>
 <20260401230735.4866-1-litaliano00.contact@gmail.com>
Date: Mon, 14 Dec 2026 18:24:19 +0200
Message-ID: <5c61006932319fea325fec2cca6f70165b61a098@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 02 Apr 2026, Adriano Vero <litaliano00.contact@gmail.com> wrote:
> Some eDP panels report their VRR limits only via a DisplayID v2r0
> Dynamic Video Timing Range Limits block (tag 0x25), without setting
> DRM_EDID_FEATURE_CONTINUOUS_FREQ, causing monitor_range to remain
> zeroed after drm_get_monitor_range().
>
> Add displayid_is_dynamic_video_timing_block() and
> displayid_parse_dynamic_video_timing(), following the pattern of
> displayid_is_tiled_block(), to separate block identification from
> parsing. Add a __packed struct for the block payload. Call
> drm_get_monitor_range_displayid() from update_display_info() near
> drm_update_mso().
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202603300847.vflE6oJO-lkp@i=
ntel.com/
> Cc: Jani Nikula <jani.nikula@linux.intel.com>
> Cc: dri-devel@lists.freedesktop.org
> Signed-off-by: Adriano Vero <litaliano00.contact@gmail.com>

Thanks for the patch. Pushed this one patch to drm-misc-next, as it
fixes [1].

BR,
Jani.

[1] https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9914

> ---
>  drivers/gpu/drm/drm_displayid_internal.h | 14 +++++
>  drivers/gpu/drm/drm_edid.c               | 67 +++++++++++++++++++++++-
>  2 files changed, 79 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/d=
rm_displayid_internal.h
> index 5b1b32f73..5988e9b89 100644
> --- a/drivers/gpu/drm/drm_displayid_internal.h
> +++ b/drivers/gpu/drm/drm_displayid_internal.h
> @@ -145,6 +145,20 @@ struct displayid_formula_timing_block {
>  #define DISPLAYID_VESA_MSO_OVERLAP	GENMASK(3, 0)
>  #define DISPLAYID_VESA_MSO_MODE		GENMASK(6, 5)
>=20=20
> +/*
> + * DisplayID v2r0 =C2=A74.9 - Dynamic Video Timing Range Limits Block
> + * num_bytes must be 9, rev bits [7:1] must be zero.
> + * When rev bits [2:0] are nonzero, max_vfreq is a 10-bit value
> + * formed by max_vfreq_lo and bits [1:0] of max_vfreq_hi_flags.
> + */
> +struct displayid_dynamic_video_timing_block {
> +	struct displayid_block base;
> +	u8 reserved[6];
> +	u8 min_vfreq;
> +	u8 max_vfreq_lo;
> +	u8 max_vfreq_hi_flags;
> +} __packed;
> +
>  struct displayid_vesa_vendor_specific_block {
>  	struct displayid_block base;
>  	u8 oui[3];
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index ff432ac6b..24aa37bea 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -6504,6 +6504,70 @@ void get_monitor_range(const struct detailed_timin=
g *timing, void *c)
>  	}
>  }
>=20=20
> +static bool
> +displayid_is_dynamic_video_timing_block(const struct displayid_iter *ite=
r,
> +					const struct displayid_block *block)
> +{
> +	return displayid_version(iter) =3D=3D DISPLAY_ID_STRUCTURE_VER_20 &&
> +		block->tag =3D=3D DATA_BLOCK_2_DYNAMIC_VIDEO_TIMING;
> +}
> +
> +static void
> +displayid_parse_dynamic_video_timing(struct drm_connector *connector,
> +				     const struct displayid_block *block)
> +{
> +	const struct displayid_dynamic_video_timing_block *dvt =3D
> +		(const struct displayid_dynamic_video_timing_block *)block;
> +	struct drm_display_info *info =3D &connector->display_info;
> +	u16 min_vfreq, max_vfreq;
> +
> +	/* Already populated from classic EDID descriptor */
> +	if (info->monitor_range.min_vfreq && info->monitor_range.max_vfreq)
> +		return;
> +
> +	/* Specification requires exactly 9 payload bytes */
> +	if (block->num_bytes !=3D 9)
> +		return;
> +
> +	/* Specification requires rev bits [7:1] to be zero */
> +	if (block->rev & 0xFE)
> +		return;
> +
> +	min_vfreq =3D dvt->min_vfreq;
> +
> +	/* rev bits [2:0] nonzero: max_vfreq is a 10-bit value */
> +	if (block->rev & 0x07)
> +		max_vfreq =3D dvt->max_vfreq_lo | ((u16)(dvt->max_vfreq_hi_flags & 0x3=
) << 8);
> +	else
> +		max_vfreq =3D dvt->max_vfreq_lo;
> +
> +	if (!min_vfreq || !max_vfreq)
> +		return;
> +
> +	info->monitor_range.min_vfreq =3D min_vfreq;
> +	info->monitor_range.max_vfreq =3D max_vfreq;
> +
> +	drm_dbg_kms(connector->dev,
> +		    "[CONNECTOR:%d:%s] DisplayID dynamic video timing range: %u-%u Hz\=
n",
> +		    connector->base.id, connector->name,
> +		    min_vfreq, max_vfreq);
> +}
> +
> +static void
> +drm_get_monitor_range_displayid(struct drm_connector *connector,
> +				const struct drm_edid *drm_edid)
> +{
> +	const struct displayid_block *block;
> +	struct displayid_iter iter;
> +
> +	displayid_iter_edid_begin(drm_edid, &iter);
> +	displayid_iter_for_each(block, &iter) {
> +		if (displayid_is_dynamic_video_timing_block(&iter, block))
> +			displayid_parse_dynamic_video_timing(connector, block);
> +	}
> +	displayid_iter_end(&iter);
> +}
> +
>  static void drm_get_monitor_range(struct drm_connector *connector,
>  				  const struct drm_edid *drm_edid)
>  {
> @@ -6691,10 +6755,8 @@ static void update_display_info(struct drm_connect=
or *connector,
>  	info->height_mm =3D edid->height_cm * 10;
>=20=20
>  	drm_get_monitor_range(connector, drm_edid);
> -
>  	if (edid->revision < 3)
>  		goto out;
> -
>  	if (!drm_edid_is_digital(drm_edid))
>  		goto out;
>=20=20
> @@ -6757,6 +6819,7 @@ static void update_display_info(struct drm_connecto=
r *connector,
>  		info->color_formats |=3D DRM_COLOR_FORMAT_YCBCR422;
>=20=20
>  	drm_update_mso(connector, drm_edid);
> +	drm_get_monitor_range_displayid(connector, drm_edid);
>=20=20
>  out:
>  	if (drm_edid_has_internal_quirk(connector, EDID_QUIRK_NON_DESKTOP)) {

--=20
Jani Nikula, Intel
