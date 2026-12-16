Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF683606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2JcZEV3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AB601129F7;
	Wed, 16 Dec 2026 15:11:30 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1B391129F7
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:11:23 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a358881793so1306631f8f.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797433882; x=1798038682; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WWlQ2DLITMNsqIPTmqgVrG/sAiqJLXWXrHl79yVekHc=;
 b=V2JcZEV3j+BqkOKEhMDRKmvaWl6MlYjvIJxkMPjb+WOH4MTyQle0cvKVKoGdXAqafq
 mCMz+AC2iPa5hrYRPcDiciwailTjgMjm1Mz3dCXHvg6S6f9gBRLAbLe8bJn34EkOeMHu
 8cHt/2ZRQI6oP10CVoneaL7S/0OzNWawzj6G2Vi8YoiOpsHM+8zEY6EK6xIMVSGL9JIt
 936fQiZsRr66684fm/hxPs6nIAZWF0DgbOmIzY3vio2U+mmVEmCz1uihFZO1dMn/BqU0
 kJSQ5FP2MJH5JLilIXk8oTfiUbeQiAaw6DuDgg88it05V54kMGjFRbpWZk2cF0AXMveu
 AGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433882; x=1798038682;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WWlQ2DLITMNsqIPTmqgVrG/sAiqJLXWXrHl79yVekHc=;
 b=RL75n2t9Q6aZ33thV1y5RVhmkGkrC+LqGLKsVc3A1Yg5LG9qolPvEAoUaVI6NK5T3R
 /HFqStNdpMrPhUkaebLCcl5xPEc3iWG0QyDHmtYwz6vzEOr1TFCO/s47xvOGbRTEViHF
 0/wkqWfAJanelLjYkp3G65Sj1hAKAZ35/eMLirQfTB5EzNS2XCGEUv8K9E8WSQ7s40Nv
 UsO9DbvpDMLDeXG1N8j63elcrU02R43qalcSWJJ6AM/kMgf/5tnFu0DM1LJrTdFVi1pu
 7sVgOpOH/KhRje0HfgFw6en+Z3kjSgdDP5pGzYXNjCVr/7yz1Iai0pEt2vq2RCeqYmjV
 Sizg==
X-Forwarded-Encrypted: i=1;
 AL+hErEFGOlSRHzps86an6opIdCXTiPtQWepzXH+TDXOcw+ACdgmeik5vgQIq9/wPXBdILClUWMM2jY8@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7VmWdA4hDWCpFvPod4cMgamKo0Ib8aFQtQB7PZev0jPTNPVxT
 timeetQRoTOZ6EuY5Br8rqWtCgfCSvNrLj9hXesp36LyccEdbNOaj84B00gA4duM
X-Gm-Gg: AZFdTZdO+bxh+JQ+p7Nnuihf0q29W8PnshLQP2GX16VB6hdkh7F+i0X1y4JJTmFB/Yz
 WveTiUmCE2JEo9dJMn8U3bTuGgKYxAUeQJ/IqhlUbT5+hWmqKhoKOANklamhoCYV1iFTHabMyDo
 QrdqAOlq+G16SbvrY05ye9kRxQWtnq5JilMV3+00R5etGc66LVM9cGCKY/p9YiYsfOvl3shlwXY
 azvOpSTC/oAjEbCgDdB/7jaOURDMZDig0cKKrH16UCcW6Vf5UY7ZLAvnsVr+pB0fwiL4NLDfxLj
 umck8kR5bZNY+vhAx+qqPRt5+9c82Djn3gyc18+u3AZawSOPMUqq6EQQDJ9tr9BE3dd+4pAQH1X
 9HiGda2GUhj88TC+bOomv6L6SgE/zlAI4GukyEUamC8zh3+ViHzDkmR8qhICaGuvJuqBNRTrtxo
 QEcEfMl8S9X6Twulac2A1aGjiKjLv8gnnHOiv2QCLPenafEoIIBc9IBlQbRR7aRLCd4PjaM+Mox
 w8TG3K68aI/ESb9U6Wmt5CIMaCrWlA7gZwLmHXRkTQJcKjn0I8NVddHfiWhrb6TU092pgqEIR0s
 ptHJ2QTJXWoyXU//oGOE6NN0JTyi/pNZlH8XM+DSf6mXMr7woAMROo0Wh54TAlYalcwZaLaaXYh
 y42FjOsSHNROYFooZcZmu3X25xg==
X-Received: by 2002:adf:e002:0:10b0:4d8:d2c2:eef9 with SMTP id
 ffacd0b85a97d-4ea596e8d6dmr4750390f8f.5.1797433882035; 
 Wed, 16 Dec 2026 07:11:22 -0800 (PST)
Received: from [192.168.1.43] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41d11dsm7513354f8f.44.2026.12.16.07.11.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:11:21 -0800 (PST)
Message-ID: <cd69210ff64feb214ef1e0eeac4a61f60418da57.camel@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling
 on old DCE versions (v3)
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: =?ISO-8859-1?Q?B=F6sz=F6rm=E9nyi_Zolt=E1n?= <zboszor@gmail.com>, 
 amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>
Date: Wed, 16 Dec 2026 16:11:20 +0100
In-Reply-To: <cb91a680-3e3e-4200-8985-ccf99cb02434@gmail.com>
References: <20261216122332.860712-1-zboszor@gmail.com>
 <695074eb3ffebdb1634451041e15ccd1719e16dc.camel@gmail.com>
 <cb91a680-3e3e-4200-8985-ccf99cb02434@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 16:08 +0100, B=C3=B6sz=C3=B6rm=C3=A9nyi Zolt=C3=A1n w=
rote:
> 2026. 12. 16. 13:29 keltez=C3=A9ssel, Timur Krist=C3=B3f =C3=ADrta:
> > On Wed, 2026-12-16 at 13:23 +0100, Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9n=
yi wrote:
> > > When connected to a TV with this capability:
> > >=20
> > > =C2=A0=C2=A0 Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
> > > =C2=A0=C2=A0=C2=A0=C2=A0 ...
> > > =C2=A0=C2=A0=C2=A0=C2=A0 Supports scrambling for <=3D 340 Mcsc
> > > =C2=A0=C2=A0=C2=A0=C2=A0 ...
> > >=20
> > > DC only took the TV's capabilities for programming
> > > LTE_340MCSC_SCRAMBLE =3D 1.
> > >=20
> > > However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
> > > NANO AQ01), such TV cannot show a stable picture, even when
> > > using a low-ish resolution.
> > >=20
> > > In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
> > > low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
> > > resulting in the AMDGPU driver to tear down and re-program the
> > > HDMI signal, which in turn resulted in constant loss of signal,
> > > with the TV finally announcing "no signal".
> > >=20
> > > On the other hand, with kernel 7.3.x and using amdgpu.dc=3D0,
> > > the picture was stable at the TV's highest resolution, in this
> > > case, 4096x2160.
> > >=20
> > > The same TV in another mode (depending on its "Input Signal Plus"
> > > setting being on or off) does not announce the vendor-specific
> > > data block, and the highest resolution in this case is 3840x2160.
> > > Both DC and and amdgpu.dc=3D0 generated stable picture when this
> > > "Input Signal Plus" setting was off.
> > >=20
> > > As pointed out by Timur Krist=C3=B3f, a TODO comment in
> > > dce_stream_encoder.c
> > > says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
> > > it was programmed unconditionally for every DCE generation.
> > > On the other hand, dc=3D0 never programmed it.
> > >=20
> > > Change LTE_340MCSC_SCRAMBLE programming to do it only for
> > > DCE 11.0 or newer.
> > >=20
> > > v1: Narrowed down testing on DCE 8.3.
> > > v2: Cover DCE 6/8/10.
> > > v3: Use the Fixes: commit suggested by sashiko
> > >=20
> > > Signed-off-by: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.=
com>
> > > Assisted-by: LLM
> > > Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream
> > > LTE_340MCSC_SCRAMBLE value")
> > > Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
> > Thanks for your patience hunting down this bug. Nice work!
> >=20
> > Reviewed-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>
>=20
> Should I re-send a v4 with your RB added?

I think the maintainers can add it when they pick up the patch.
They will let you know if a new version is needed.

>=20
> >=20
> > > ---
> > > =C2=A0=C2=A0drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector=
.c | 3
> > > ++-
> > > =C2=A0=C2=A01 file changed, 2 insertions(+), 1 deletion(-)
> > >=20
> > > diff --git
> > > a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> > > b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> > > index 362a3c6ce7e3..2d4c2c0c98ba 100644
> > > --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> > > +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> > > @@ -1617,7 +1617,8 @@ create_stream_for_sink(struct drm_connector
> > > *connector,
> > > =C2=A0=C2=A0	stream->dm_stream_context =3D aconnector;
> > > =C2=A0=20
> > > =C2=A0=C2=A0	stream->timing.flags.LTE_340MCSC_SCRAMBLE =3D
> > > -		connector-
> > > > display_info.hdmi.scdc.scrambling.low_rates;
> > > +		connector-
> > > > display_info.hdmi.scdc.scrambling.low_rates &&
> > > +		sink->ctx->dce_version >=3D DCE_VERSION_11_0;
> > > =C2=A0=20
> > > =C2=A0=C2=A0	list_for_each_entry(connector_mode, &connector->modes,
> > > head)
> > > {
> > > =C2=A0=C2=A0		/* Search for preferred mode */
