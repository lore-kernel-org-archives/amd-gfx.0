Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677EE606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 18:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1xOU6hY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E590710E2E2;
	Sun, 20 Dec 2026 18:51:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8B6D10E2A2;
 Sun, 20 Dec 2026 18:51:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ECF1160D9D;
 Sun, 20 Dec 2026 18:51:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873FB1F000DA;
 Sun, 20 Dec 2026 18:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797792698;
 bh=TPyBo/pvNdsben2HR9hIlDV5yXM3zrFFFixiykstT2Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i1xOU6hYPnOqiaTnLGFn56Ow+QFeuBWi/ZQKlhSn42xiy8GKR286AoUFR5VWaJdQE
 PKE6nER0411cM5GrzdsNGoAv1XVO2mmTiBjSejLdgwgK2EsD5myZRQ5emSKjZstKRg
 UAlmf8ufp3DF8UHS5WgpitU7pWY0vo9WZnia/wIOOii5mpO4Lf4kOj3yNWuDc3MFFw
 hEXvzmuCYYTTifER0W3YRwY681m9mx+94ZtkTjw/HDZlxx/i8GrkRNew3d5ubCtI+P
 J0t99AavsFhsTBS3y40TVZCUpMiFIXZ9VzlV6Cm30Fd3NqBf53vXuN8uOPoblKAcr9
 D3wmHInbASeuQ==
Message-ID: <sashiko-outbox-280628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/amd/display: Apply requested TxFFE level
 right away in FRL training
To: =?utf-8?b?QW5kcnplaiBQacSFdHlzemVr?= <andrzej.piatyszek@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220183843.344130-2-andrzej.piatyszek@gmail.com>
References: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
 <20261220183843.344130-2-andrzej.piatyszek@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:51:38 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 4470737d462b4b2bf78d93bdec399340a8240986
Author: Andrzej Pi=C4=85tyszek <andrzej.piatyszek@gmail.com>

drm/amd/display: Apply requested TxFFE level right away in FRL training

This commit moves TxFFE level programming in hdmi_frl_perform_link_training=
()
into the FLT_UPDATE handling path so requested FFE levels are applied
immediately instead of being deferred to a later poll.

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

[Severity: Medium]
Does clearing FLT_UPDATE earlier in this block allow the sink to evaluate
the link before prog_eq_setting() takes effect?

In hdmi_frl_perform_link_training(), FLT_UPDATE is cleared over SCDC I2C
right after reading HDMI_SCDC_LTP_REQ, before prog_eq_setting() and
set_hdmi_training_pattern() run.  In the FRL LTS:3 handshake, clearing
FLT_UPDATE signals that the new TxFFE level and training patterns are activ=
e.

On DCN31+, prog_eq_setting() invokes a synchronous VBIOS/DMUB command via
link_transmitter_control() followed by analog PHY settling.  A fast sink can
sample the previous TxFFE level or transitional output and immediately
request another TxFFE step or a lower link rate, skipping a working level.

Both hdmi_frl_poll_status_flag() and the FLT_NO_TIMEOUT path in
hdmi_frl_perform_link_training() clear FLT_UPDATE after both calls complete.
Moving the clear after set_hdmi_training_pattern() (while still clearing it
on early return and continue paths) would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220183843.3441=
30-1-andrzej.piatyszek@gmail.com?part=3D1
