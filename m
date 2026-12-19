Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EF6606A32F
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 18:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4DJACaH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F32D110F37C;
	Sat, 19 Dec 2026 18:07:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B61910F37C;
 Sat, 19 Dec 2026 18:07:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B74BD60D3A;
 Sat, 19 Dec 2026 18:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F481F000D9;
 Sat, 19 Dec 2026 18:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797703629;
 bh=Zku1iSOel2g2d8KvyTQp5QLYMsAUZQeihn9FpUx3K4U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=V4DJACaHihNb0vv1gGj7iNxrZyYxDAfwU8DZgK1lBqUPhkbMK6keAI39ejMneGYiw
 pc52aPOXNSPNrVC3pqdg6uLTLd1cTwUcPZjSFuJwhtaeYAZr0opVFHCq0S57sjZ1FK
 Wj/M4BYxThGLRpFms6ZV+CfNfa3zXVlScjI1bVxtAuZvJLNGhAVt8N0JYFrUIg5Kz2
 FEVOJioFbapBgD3B4A3spUHoMSR00fX6RMpDdmS6+E1JtWIWvvbKZgm3RrsnpKBcYh
 h452MbuN0EnoqDWABBGwOywQ8t71vxeLbqtjGYGNLNPT8XHtk9Y2YhVdeoc3U5N983
 /RpNsBnlAdT6Q==
Message-ID: <sashiko-outbox-279744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/amd/display: Apply requested TxFFE level
 right away in FRL training
To: =?utf-8?b?QW5kcnplaiBQacSFdHlzemVr?= <andrzej.piatyszek@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219175604.404346-2-andrzej.piatyszek@gmail.com>
References: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
 <20261219175604.404346-2-andrzej.piatyszek@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:07:08 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: FLT_UPDATE cleared before prog_eq_setting()
  in FRL training
--

commit f4b6ad773d9b881270cc3470aa1353f83fc6e924
Author: Andrzej Pi=C4=85tyszek <andrzej.piatyszek@gmail.com>

drm/amd/display: Apply requested TxFFE level right away in FRL training

This commit moves the prog_eq_setting() call in
hdmi_frl_perform_link_training() into the FLT_UPDATE handler so that
requested TxFFE level changes are programmed immediately instead of on a
subsequent poll.

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.=
c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
> index 2355881749408..e9f002f51ee6a 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
[ ... ]
> @@ -749,6 +729,16 @@ static enum link_result hdmi_frl_perform_link_traini=
ng(struct ddc_service *ddc_s
>  					ln1_pattern =3D pre_ln1_pattern;
>  					ln2_pattern =3D pre_ln2_pattern;
>  					ln3_pattern =3D pre_ln3_pattern;
> +
> +					/* Program the requested level now */
> +					dio_link_enc->funcs->prog_eq_setting(
> +						dio_link_enc, current_FFE,
> +						test_req.fields.TXFFE_DEEMPHASIS,
> +						test_req.fields.TXFFE_PRESHOOT,
> +						test_req.fields.TXFFE_NOFFE,
> +						link_settings);
> +					FRL_INFO("FRL LINK TRAINING:  TxFFE =3D %d.\n", current_FFE);
> +					override_FFE =3D false;
>  				}
> =20
>  				FRL_INFO("FRL LINK TRAINING:  Setting Training Pattern [ln0,ln1,ln2,=
ln3] =3D [%d,%d,%d,%d].\n",

[Severity: Medium]
Should FLT_UPDATE be cleared after prog_eq_setting() instead of before
it?

Earlier in the FLT_UPDATE block, hdmi_frl_perform_link_training() writes
HDMI_SCDC_UPDATE_0 to clear FLT_UPDATE before this prog_eq_setting() call
runs.  Clearing FLT_UPDATE notifies the sink that the source has finished
applying the requested update and may begin evaluating the lanes.

On DCN31+ ASICs, prog_eq_setting() calls link_transmitter_control() to
run a synchronous DMUB/VBIOS command, followed by PHY analog settling:

Host                              Sink
write HDMI_SCDC_UPDATE_0
  (clears FLT_UPDATE)
                                  sees FLT_UPDATE cleared
                                  evaluates lanes at old TxFFE
                                  sets FLT_UPDATE (0x0E or 0x0F)
prog_eq_setting()
  link_transmitter_control()      <-- new TxFFE applied too late

A fast sink can therefore evaluate the lanes while the PHY is still at
the previous TxFFE level or in transition, causing the next poll to skip
a working TxFFE level or fall back to a lower FRL link rate.

Both hdmi_frl_poll_status_flag() and the FLT_NO_TIMEOUT path in
hdmi_frl_perform_link_training() clear FLT_UPDATE only after
prog_eq_setting() and set_hdmi_training_pattern() complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219175604.4043=
46-1-andrzej.piatyszek@gmail.com?part=3D1
