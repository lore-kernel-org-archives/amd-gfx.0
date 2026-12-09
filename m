Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3B9606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbJuFCWi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA87910EC36;
	Wed,  9 Dec 2026 19:41:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B764310EC36
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:41:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0307C601CA;
 Wed,  9 Dec 2026 19:41:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8221F0092B;
 Wed,  9 Dec 2026 19:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845308;
 bh=hO/fRMKKmWPEb41eJnKlr5MQRkUcyq44me2/ABsmafs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hbJuFCWiiyIt+4nB0nrDehGjGa3uKn041TU+gNgUgjV/gWp342Z6MqDYKBJOxK8uO
 8NLEqAX0KkMQurP7t//lR2A0I1ItRWS58U9FL/uxbzh/juHl35zHv/XGjyIb8Sxhg2
 ubSfvXo5m4IlI9SquA5FFLEoMVTVLrftuAt9kmB2Yx2btos8okjYSMO/MMSItufi4V
 uMYBWAVwx59mYJHfQ+GOO7dp+q5Vams6yaYEUSH0kDdT7aNESWSg6301GOTeBJYKM5
 W9Cw95WY3aZO7LFcuIKcH0R/PY3uew8ysm5MUQ9C0Gk0p476VAiipHaFQH3AYL/OZP
 4fd2s0uP6gcCw==
Message-ID: <sashiko-outbox-259525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 42/52] drm/amd/display: Saturate the fixed refresh rate
 to u32
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-43-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-43-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:41:48 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: U32_MAX saturation wraps in
  build_vrr_infopacket_data_v3()
- [Low] drm/amd/display: missing Fixes trailer referencing commit
  a85ba00538cd
--

commit b4a72ea8afc016de223f570607a41d4625a2208a
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Saturate the fixed refresh rate to u32
>
> [why]
> amdgpu_dm_set_freesync_fixed_config() stores a u64 refresh rate in uHz
> into the u32 fixed_refresh_in_uhz. For a degenerate timing above
> 4294 Hz the value is truncated.
>
> [how]
> Saturate it to U32_MAX before the store.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a u64-to-u32 truncation bug in
amdgpu_dm_set_freesync_fixed_config().  Should this include:

  Fixes: a85ba00538cd ("drm/amdgpu/display: re-enable freesync video patche=
s")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b=
/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> index 318b0c5c1dcbd..e55c0b08c4b80 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> @@ -96,6 +96,8 @@ void amdgpu_dm_set_freesync_fixed_config(struct dm_crtc=
_state *dm_new_crtc_state
>  	      (unsigned long long)new_crtc_state->mode.vtotal;
> =20
>  	res =3D div_u64(num, den);
> +	if (res > U32_MAX)
> +		res =3D U32_MAX;
>  	dm_new_crtc_state->freesync_config.fixed_refresh_in_uhz =3D res;
>  }
>  EXPORT_IF_KUNIT(amdgpu_dm_set_freesync_fixed_config);

[Severity: Medium]
Can saturating fixed_refresh_in_uhz to U32_MAX overflow the 32-bit rounding
addition in build_vrr_infopacket_data_v3()?

vrr->fixed_refresh_in_uhz is uint32_t, and build_vrr_infopacket_data_v3()
adds 500000 to it in 32-bit unsigned arithmetic before dividing:

drivers/gpu/drm/amd/display/modules/freesync/freesync.c:build_vrr_infopacke=
t_data_v3() {
	...
	fixed_refresh =3D (vrr->fixed_refresh_in_uhz + 500000) / 1000000;
	...
	infopacket->sb[7] =3D min_programmed & 0xFF;
	...
	infopacket->sb[11] =3D (min_programmed >> 8) & 0x0F;
}

When fixed_refresh_in_uhz is U32_MAX, U32_MAX + 500000 wraps to 499999 and
divides down to 0 Hz, which is written into the FreeSync v3 InfoFrame via
sb[7] and sb[11] when vrr->state is VRR_STATE_ACTIVE_FIXED.

This is reachable with amdgpu.freesync_video=3D1 on a FreeSync v3 sink
(max_vfreq > 255) when a mode sets vscan > 1 or DRM_MODE_FLAG_DBLSCAN,
since drm_mode_vrefresh() divides by vscan or 2 to pass the range check
while amdgpu_dm_set_freesync_fixed_config() does not.

Even without the 32-bit wrap, U32_MAX uHz rounds to 4295 Hz, which still
overflows the 12-bit InfoFrame field (max 4095 Hz) and truncates to 199 Hz.
Clamping fixed_refresh_in_uhz to 4095000000 (or widening the rounding and
clamping min_programmed to 0xFFF) would avoid encoding a wrapped rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D42
