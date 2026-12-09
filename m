Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E7B606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZafgBi8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1156E10E603;
	Wed,  9 Dec 2026 19:54:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C16810E603
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:54:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B3FCF6013A;
 Wed,  9 Dec 2026 19:54:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7161F0092B;
 Wed,  9 Dec 2026 19:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796846070;
 bh=N63pqYrSZcDjS65cSLGwlbiPLf1mu0boCzE1DsPoKBY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bZafgBi8q/+XEAfCLyHd1lmWvhQ++h6+cWz0aVmYOUjo+huQDusiMNhXkrq68mjAQ
 0+o29buATdisfHBVARNz3xAdcwawo0XllAgoI2bNtBpR1MyJk9uUG+yImsQz3LWJym
 pifXhPltCZYtXCN1Qd70oBZLIOQIcwU6+sQ4Vw5/UOKuVl03MRwKENROQZudI5lQZw
 mOIn3sV6gbUML12C+i+bsUKFrbot9Yui2PGJ3XmrPXYNRv9pFHqYGFdyuhRk2y+Hm0
 vLWOk2Qxmz76KOugISOg9gwDYZH7CPz6toWwrFvd9GkxsU2H2CfQmxmZ9Mats8+U2f
 vDA7/CO5SvNkQ==
Message-ID: <sashiko-outbox-259566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 50/52] drm/amd/display: Disable FEC for 6K tiled displays
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-51-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-51-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:54:29 +0000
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
- [Medium] drm/amd/display: panel_patch.disable_fec bypassed when boot
  FEC is active
--

commit d706e712642a20cce09dfc825885ae8bf860ee84
Author: Fangzhi Zuo <jerry.zuo@amd.com>

drm/amd/display: Disable FEC for 6K tiled displays

This commit sets the panel_patch.disable_fec EDID quirk for Apple 6K
tiled displays with panel IDs AE22 and AE2E in apply_edid_quirks().

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> index 26bb45d838058..2bab812dd0bc9 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> @@ -148,6 +148,7 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_lin=
k *link, struct edid *edid,
>  		break;
>  	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE22):
>  	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE2E):
> +		edid_caps->panel_patch.disable_fec =3D true;
>  		aconnector->manage_secondary_link =3D true;
>  		break;
>  	/*

[Severity: Medium]
Can dp_should_enable_fec() bypass panel_patch.disable_fec when firmware
leaves FEC active at boot?

In dp_should_enable_fec(), link->fec_state =3D=3D dc_link_fec_enabled takes
precedence over panel_patch.disable_fec:

drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c:dp_shoul=
d_enable_fec() {
	...
	if (link->dc->debug.disable_fec)
		force_disable =3D true;
	else if (link->fec_state =3D=3D dc_link_fec_enabled)
		force_disable =3D false;
	else if (link->connector_signal !=3D SIGNAL_TYPE_DISPLAY_PORT_MST &&
			link->local_sink &&
			link->local_sink->edid_caps.panel_patch.disable_fec)
		force_disable =3D true;
	...
}

When VBIOS/GOP boots with FEC enabled on an AE22 or AE2E link, init_hw()
sets link->fec_state =3D dc_link_fec_enabled while leaving DPHY_FEC_EN set.
Boot detection via dc_link_detect() then runs dp_perform_link_training()
and dp_set_fec_ready() before power_down_encoders() has run.

Because dp_should_enable_fec() returns true, dp_set_fec_ready() writes
DP_FEC_CONFIGURATION =3D 1 and overwrites link->fec_state to
dc_link_fec_ready without clearing DPHY_FEC_EN.  On the first modeset,
power_down_encoders() and dp_set_fec_enable() both skip disabling it.

That leaves DPHY_FEC_EN stuck enabled in hardware while the sink has
DP_FEC_CONFIGURATION =3D 0 and software tracks FEC as not ready, defeating
the workaround.  Checking panel_patch.disable_fec before fec_state in
dp_should_enable_fec(), matching debug.disable_fec, avoids this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D50
