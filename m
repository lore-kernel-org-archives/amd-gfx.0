Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9D1606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDZc7EtQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C24DA10E84F;
	Wed,  9 Dec 2026 19:49:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 081B910E84F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:49:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2F9241901;
 Wed,  9 Dec 2026 19:49:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733561F0092B;
 Wed,  9 Dec 2026 19:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845765;
 bh=IaVPVfxGvZczWa2GetkDYjYEf4I2Vvf2wuz1NGIC9wg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LDZc7EtQwjRIN6Zmn/WLkQI0FVWCfpufdByvoTHvI97UMwSTeoci/tM0jyMd+NYXU
 wZfPEb9b1ril1xuJKb2bWZXJmLb7nU04xlJNYAA3MQYoxbDXCRg4EhjUhwnMyiv7Hm
 xb8zQXB6ddg529hMeS8dH4kQG9vs99M34275jzO5rViu2cNEWPpzt2iVoFYi7PBYst
 53zashcd04vdWIoGuy1eulN0AGMfYTjrZSKUBoFJ1hgujafpPcKP206J/GwKswiv3e
 mfeXUH4c3BujAYLC5Df2aIygZRYBv6QviR4C67qkbPkbEIO9Al+UcB0I3TL7nKuyKE
 X8aB6K07jVMwg==
Message-ID: <sashiko-outbox-259552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 35/52] drm/amd/display: Clamp out-of-order timings when
 filling the stream
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-36-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-36-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:49:25 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: clamping v_front_porch to 0 masks wrapped
  atomic modes
--

commit 07f7af69e5109e91fed72289a45f057d09180df7
Author: Tom Chung <chiahsuan.chung@amd.com>

drm/amd/display: Clamp out-of-order timings when filling the stream

This commit clamps out-of-order vertical front porch and sync width
timings to 0 and bounds crtc_clock before multiplying by 10 in
fill_stream_properties_from_drm_display_mode().

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c =
b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 6422ff86cf4ef..9f9ec11fcd74c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c

[ ... ]

> @@ -973,9 +977,17 @@ STATIC_IFN_KUNIT void fill_stream_properties_from_dr=
m_display_mode(
>  		timing_out->h_front_porch =3D mode_in->crtc_hsync_start - mode_in->crt=
c_hdisplay;
>  		timing_out->v_total =3D mode_in->crtc_vtotal;
>  		timing_out->v_addressable =3D mode_in->crtc_vdisplay;
> -		timing_out->v_front_porch =3D mode_in->crtc_vsync_start - mode_in->crt=
c_vdisplay;
> -		timing_out->v_sync_width =3D mode_in->crtc_vsync_end - mode_in->crtc_v=
sync_start;
> -		timing_out->pix_clk_100hz =3D mode_in->crtc_clock * 10;
> +		v_start =3D mode_in->crtc_vsync_start;
> +		v_end =3D mode_in->crtc_vsync_end;
> +		v_disp =3D mode_in->crtc_vdisplay;
> +		timing_out->v_front_porch =3D v_start >=3D v_disp ? v_start - v_disp :=
 0;
> +		timing_out->v_sync_width =3D v_end >=3D v_start ? v_end - v_start : 0;

[Severity: Medium]
Does clamping timing_out->v_front_porch to 0 mask u16-wrapped atomic modes
instead of rejecting them?

For an atomic modeset with DRM_MODE_FLAG_DBLSCAN, drm_mode_set_crtcinfo()
can wrap crtc_vsync_start below crtc_vdisplay while v_sync_width and
v_blank remain valid.  Because optc1_validate_timing() does not check
v_front_porch, the wrapped mode still passes dc_validate_stream().

On DCN1, dcn_validate_bandwidth() previously rejected this mode because the
wrapped v_front_porch made v_sync_plus_back_porch negative; clamping it to
0 is a regression that lets it pass validation.  OTG programming then
silently bumps v_front_porch to 1 and writes the wrapped timing to hardware.

Should out-of-order crtc timings be rejected during atomic check instead of
clamping v_front_porch here?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D35
