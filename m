Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301F5606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US+kLthT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF18F11262E;
	Wed,  9 Dec 2026 19:45:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BC1F11262E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:45:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E4E5D60CBA;
 Wed,  9 Dec 2026 19:45:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0E11F0092B;
 Wed,  9 Dec 2026 19:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845550;
 bh=9181MMQlDQQXqM7n9KCXmZmDh754DglUUynv5xHs7d4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=US+kLthTCY6ZN7yhOr8lF1YWqriIwFnfmv17O1b8DJha/u0Gi1wUHTY8EB86kRdT2
 IWkWln7kEDO+QRc6KHStJRRNNBNTtYdS7ZIXglZW6/3sPK9JtI1M8uJCFyN7/VzwdL
 XRAyNMPZgbeMzbVk+rR53wBiwqRbAwUA0SZnb4LWEAMAAcVASArWgW3Y58tEitARjf
 PsX6HV1X8P1UOj6iy8soWq6wtlqqnjN4FSMaFmd1TnaIKtfL9C5cIKPneh6gKuBAJy
 U/Y4O1/NEnO0beVn/+vAHb/dK3wbzU5GMEGbovTBrr6UA5665hn496k/5LmwXE+40U
 Qu/GS6UOeOVuA==
Message-ID: <sashiko-outbox-259541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 43/52] drm/amd/display: Compute the max refresh in uHz
 in 64 bits
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-44-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-44-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:45:50 +0000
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
- [Medium] drm/amd/display: U32_MAX saturation wraps FreeSync + 500000
  rounding
--

commit b710f619ad15791e84e491eabf1a0a8dc3fe0e99
Author: Tom Chung <chiahsuan.chung@amd.com>

drm/amd/display: Compute the max refresh in uHz in 64 bits

This commit widens the max_vfreq * 1000000 multiplication in
amdgpu_dm_get_freesync_config_for_crtc() to u64 and saturates
config.max_refresh_in_uhz to U32_MAX.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b=
/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> index e55c0b08c4b80..4a99ade8b2e75 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
> @@ -181,11 +181,14 @@ void amdgpu_dm_get_freesync_config_for_crtc(
>  	new_crtc_state->stream->allow_freesync =3D new_crtc_state->vrr_supporte=
d;
> =20
>  	if (new_crtc_state->vrr_supported) {
> +		u64 max_uhz;
> +
>  		new_crtc_state->stream->ignore_msa_timing_param =3D true;
>  		fs_vid_mode =3D new_crtc_state->freesync_config.state =3D=3D VRR_STATE=
_ACTIVE_FIXED;
> =20
>  		config.min_refresh_in_uhz =3D aconnector->min_vfreq * 1000000;
> -		config.max_refresh_in_uhz =3D aconnector->max_vfreq * 1000000;
> +		max_uhz =3D (u64)aconnector->max_vfreq * 1000000;
> +		config.max_refresh_in_uhz =3D max_uhz > U32_MAX ? U32_MAX : max_uhz;

[Severity: Medium]
Can saturating config.max_refresh_in_uhz to U32_MAX wrap the 32-bit
+ 500000 rounding arithmetic in freesync.c?

An HDMI 2.1 sink with vrr_max =3D=3D 0 and no monitor range descriptor lets
amdgpu_dm_update_freesync_caps() set aconnector->max_vfreq up to U16_MAX
from the base refresh rate.  At 4295 Hz or above, U32_MAX reaches
mod_freesync_build_vrr_params() unchanged:

drivers/gpu/drm/amd/display/modules/freesync/freesync.c:mod_freesync_build_=
vrr_params() {
    ...
		uint64_t rr_tmp =3D div_u64(in_out_vrr->max_refresh_in_uhz + 500000, 1000=
000) -
				div_u64(in_out_vrr->min_refresh_in_uhz + 500000, 1000000);
		ASSERT(rr_tmp <=3D 0xFFFFFFFF);
		refresh_range =3D (unsigned int)rr_tmp;
    ...
}

Because in_out_vrr->max_refresh_in_uhz + 500000 is evaluated as uint32_t
before widening to u64, U32_MAX + 500000 wraps to 499999U (0 Hz).
Subtracting the non-zero min refresh rate then underflows rr_tmp, firing
ASSERT() and corrupting refresh_range.

The same 32-bit + 500000 wraparound in vrr_refresh_hz_u8() and
build_vrr_infopacket_data_v3() encodes 0 Hz into FreeSync InfoPackets.
Saturating config.max_refresh_in_uhz below U32_MAX - 500000 (such as
4294000000U) would avoid the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D43
