Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57604606A33F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 11:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dO+H7Yho
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E05241127B2;
	Wed, 16 Dec 2026 11:35:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 113B011278B
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 11:35:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BABDD40181;
 Wed, 16 Dec 2026 11:35:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B141F01569;
 Wed, 16 Dec 2026 11:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797420940;
 bh=N284S1qOvla9tvo1jMJPH+uvuqijIFudxdGvLyB7x8E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dO+H7YhoLjM57ML2zpkKNXO96p+RS7bvgNVBoMaWmnMhpOr2BUbBHJdHzHRPFAqdI
 shZ7YijlQm0XaMituWZEO9jNftoCPHeEIJxze27XvXfGFsQeHMGfJJyWfpAR2Q/CvR
 XCpEX/F4YgInf5UkJZgQJgJNOnVMum1YfL9q8ehs74zEvh0/Xjar9bWwoQxPjc1WNq
 goO59V0QO2sj3Wxso8AecoMTf2kQn9qktFVByqJAHMwmA1UFzTM0zia8/eIT4DCh6A
 u9aVUM3nsL45lGmRQvBRUnjsXbAEX9wE52qXefrhmsrgYczkiONDlKOCeKVFH8rihg
 1LHL00se9789w==
Message-ID: <sashiko-outbox-272905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling
 on DCE 8.3
To: =?utf-8?b?Wm9sdMOhbiBCw7ZzesO2cm3DqW55aQ==?= <zboszor@gmail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216112652.636430-1-zboszor@gmail.com>
References: <20261216112652.636430-1-zboszor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:35:40 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/display: create_stream_for_sink() accesses DC-internal
  resource_caps
- [Low] drm/amd/display: missing Fixes trailer for commit 4a36fcbaec4e
--

commit e3f35ab743c162219f58194bc8f3018dee82c1b3
Author: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>

> drm/amd/display: Disable unsupported signal scrambling on DCE 8.3
>
> When connected to a TV with this capability:
>
>   Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
>     ...
>     Supports scrambling for <=3D 340 Mcsc
>     ...
>
> DC only took the TV's capabilities for programming
> LTE_340MCSC_SCRAMBLE =3D 1.
>
> However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
> NANO AQ01), such TV cannot show a stable picture, even when
> using a low-ish resolution.
>
> In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
> low after ~7.5 seconds, then pulling it up after ~1.3 seconds,
> resulting in the AMDGPU driver to tear down and re-program the
> HDMI signal, which in turn resulted in constant loss of signal,
> with the TV finally announcing "no signal".
>
> On the other hand, with kernel 7.3.x and using amdgpu.dc=3D0,
> the picture was stable at the TV's highest resolution, in this
> case, 4096x2160.
>
> The same TV in another mode (depending on its "Input Signal Plus"
> setting being on or off) does not announce the vendor-specific
> data block, and the highest resolution in this case is 3840x2160.
> Both DC and and amdgpu.dc=3D0 generated stable picture when this
> setting was off.
>
> Apparently, DCE 8.3 cannot scramble low-rate HDMI data.
> dc=3D0 never programmed LTE_340MCSC_SCRAMBLE =3D 1.
>
> Add a capability flag (bool no_scrambling) in struct resource_caps,
> and consider it when initializing low-rate scrambling for a stream.
>
> Set the flag for DCE 8.3.
>
> Other old DCE generations may also need the same flag, but I only
> have access to this AMD Kabini based system.
>
> Signed-off-by: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>
> Co-authored-by: Copilot
> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018

[Severity: Low]
This fixes a bug where DC enables low-rate HDMI scrambling on pre-DCE 11.0
hardware that lacks scrambling support.  Should this include:

  Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream LTE_340MCSC_SCRAMBL=
E value")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index c0ff0e1788ffa..ec6f3154c8546 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -31,6 +31,7 @@
>  #include "dc/dc_state.h"
>  #include "dc/dc_stream.h"
>  #include "dc/inc/core_types.h"
> +#include "dc/inc/resource.h"
>  #include "link_enc_cfg.h"
>  #include "link/protocols/link_dpcd.h"
>  #include "link_service_types.h"

[ ... ]

> @@ -1544,7 +1545,8 @@ create_stream_for_sink(struct drm_connector *connec=
tor,
>  	stream->dm_stream_context =3D aconnector;
> =20
>  	stream->timing.flags.LTE_340MCSC_SCRAMBLE =3D
> -		connector->display_info.hdmi.scdc.scrambling.low_rates;
> +		connector->display_info.hdmi.scdc.scrambling.low_rates &&
> +		!stream->ctx->dc->res_pool->res_cap->no_scrambling;
> =20
>  	list_for_each_entry(connector_mode, &connector->modes, head) {
>  		/* Search for preferred mode */
> diff --git a/drivers/gpu/drm/amd/display/dc/inc/resource.h b/drivers/gpu/=
drm/amd/display/dc/inc/resource.h
> index 5dc6173b39487..75917f0273890 100644
> --- a/drivers/gpu/drm/amd/display/dc/inc/resource.h
> +++ b/drivers/gpu/drm/amd/display/dc/inc/resource.h
> @@ -64,6 +64,7 @@ struct resource_caps {
>  	int num_mpc;
>  	int num_rmcm;
>  	int num_aux;
> +	bool no_scrambling;
>  };
> =20
>  struct resource_straps {

[Severity: Low]
Should create_stream_for_sink() reach into DC-internal res_pool->res_cap?

No other non-test code in amdgpu_dm includes dc/inc/resource.h or reads
res_pool->res_cap.  struct resource_caps holds DC-internal block counts,
while feature capabilities exposed to DM belong in struct dc_caps.

Reaching through stream->ctx->dc->res_pool->res_cap couples DM to DC
internals and duplicates capability knowledge DC already tracks via
se_mask->HDMI_DATA_SCRAMBLE_EN and dce_version.

Gating low-rate scrambling inside DC, or exposing a flag in dc->caps
derived from hardware support, would keep the DM/DC boundary intact and
cover all pre-DCE 11.0 ASICs without per-ASIC flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216112652.6364=
30-1-zboszor@gmail.com?part=3D1
