Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D881B606A32D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUWI/8yg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78DED112832;
	Wed, 16 Dec 2026 12:29:32 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 840EB112816
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:29:26 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so19538975e9.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797424165; x=1798028965; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WA78ZOee5fcgnMkkVK/NiNDtThFc/C1RH2wrRpP/O/w=;
 b=uUWI/8yg4ymHhC+3Icw6194VndrHMTj7tmYnsFEU1eejHQzWfF72u6q9+ZPr/S4wNX
 95RHVB8QFyaud3FvJ8RwEkJpHzJxAjlZXXiKKUi97wRXwzxT08lE2XXsiHnHzt7Se/TG
 T6JHsolTtMpRzbcpg3rsSfyoLXe3nIyFaSrTenNcB1qAzH1UUBIwBFCjKRON6hT2KwPv
 iXG7u8fPd0pgVsziDroFa8uDgMke2V5v5b5CVeJyUpbKojMBD2HvdweuEYnjuu1rbtEG
 UWiwASn1jiOqcpDa0LEh8mPNvh6sjd5GWyy36oFVTVoF/evzRiQHzs796pshLJ4M5SY7
 g3zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424165; x=1798028965;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WA78ZOee5fcgnMkkVK/NiNDtThFc/C1RH2wrRpP/O/w=;
 b=gBg+F6LRtTgmkgjHd5cCh3HBwM7LlWEATV3SoYJJXTQl4FKfXWpiycxeRs/W0tEqWR
 tXQ9o+gHVakB0aIza6pxywwoFxgS1RBKXioapVq1R9YklmLwwjqBldp3VjQhsOU9bi3S
 ciKb5oegAj+OPGkdeAaXDf4ZO0oRwdyotQIkXuQGCu+pcaGNORPslQDfVBCzPoXszuvf
 IVy8rC/wM3qq07Y3DEjmOll7RNdKfr5WcknHPZpu/qeaTmMnxd4sxO08/mTlT/7s53DP
 8NctgA2gxHl7xPpmpz8Ej7wm7BovMNdf5gHrlZn6YTWxlOE8/oKKmQ3yuWR6e+v/Z+MS
 IE2w==
X-Forwarded-Encrypted: i=1;
 AL+hErHvT369+DppzJOramuHOTdPM6nNrOEQOAxyityKe/3VTy5/kVLdCFP7x6l8HMoSJzBmo02gYjiB@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzVAaCx6gbGd0SWmrCkXaamoCy/YwcLm4gOWeXwSewuRSZjq38
 cOedbxzJJvBvZowb2u0D7J/X2RzA36AdL/XpBY+jcaoXOfd4lR8liTq4
X-Gm-Gg: AZFdTZf7/iF8cmbpxYThikIl7yVdVECc66uKf3js2ijm3zGwT468NckB/AY+6oAT91I
 1FdzkMkClTqPuBKwcI5bXgCwC7nQuiOxNrDsD60tmfrJiFGoT5lYbuedmzxFCu68jjEHN3undlq
 eqsUHu3KK7ZBA6YBTs/Qc1gPfoh6mbXAvTnyfnxVyW3LzjfrgJ7Brupf+8LZisvltxPyuSP56tI
 Sj/xw75y0AmXMSFmhHvWNuyFSAbFvawZzZWBGSO35CB9cqaH2zz2c3T9MjAWpBWKisJilNqiXA1
 6vlgJnsCpVxgI0z5EOOvE6kTkkxeY+KW4UReBKEDtHWqVXhiFSm/uPFBVcznkG7y98mMxRB237b
 VhfROgEHDP/VeOgV2/fdjgkVZFW/URof7PaLRirdg1caRPIc5EtH0fGIC+KFMSCfxFktlxvQtoK
 eY7oXpli3rsgrwK028vKGwJs1gvJqUJBc+MLketqjeTenZWhBPyvf2fUwGC5tM2CgbSGlGO6liW
 1WdXgy3jLCHBXTs8i3/Q6pDT+FMrorAK7ghNkskYGLLuQh3q8aMacmcfcOzfxbFAEAXw518c1gW
 x/jQrFB5XeFFDgdz8LTns7vjybOlHfftbEiDp3RoPTzFC+lA8MXh6o4x+Zi20mRalvFrFhKtWCZ
 rOC7gEQ1YYHSNmMbuoOzLhhh6gg==
X-Received: by 2002:a05:600c:8b2b:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bd93a094d9mr45191005e9.4.1797424164685; 
 Wed, 16 Dec 2026 04:29:24 -0800 (PST)
Received: from [192.168.1.43] (115.red-2-136-224.staticip.rima-tde.net.
 [2.136.224.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c6f2sm5278400f8f.27.2026.12.16.04.29.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <695074eb3ffebdb1634451041e15ccd1719e16dc.camel@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling
 on old DCE versions (v3)
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: =?ISO-8859-1?Q?Zolt=E1n_B=F6sz=F6rm=E9nyi?= <zboszor@gmail.com>, 
 amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>
Date: Wed, 16 Dec 2026 13:29:23 +0100
In-Reply-To: <20261216122332.860712-1-zboszor@gmail.com>
References: <20261216122332.860712-1-zboszor@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 13:23 +0100, Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi w=
rote:
> When connected to a TV with this capability:
>=20
> =C2=A0 Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
> =C2=A0=C2=A0=C2=A0 ...
> =C2=A0=C2=A0=C2=A0 Supports scrambling for <=3D 340 Mcsc
> =C2=A0=C2=A0=C2=A0 ...
>=20
> DC only took the TV's capabilities for programming
> LTE_340MCSC_SCRAMBLE =3D 1.
>=20
> However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
> NANO AQ01), such TV cannot show a stable picture, even when
> using a low-ish resolution.
>=20
> In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
> low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
> resulting in the AMDGPU driver to tear down and re-program the
> HDMI signal, which in turn resulted in constant loss of signal,
> with the TV finally announcing "no signal".
>=20
> On the other hand, with kernel 7.3.x and using amdgpu.dc=3D0,
> the picture was stable at the TV's highest resolution, in this
> case, 4096x2160.
>=20
> The same TV in another mode (depending on its "Input Signal Plus"
> setting being on or off) does not announce the vendor-specific
> data block, and the highest resolution in this case is 3840x2160.
> Both DC and and amdgpu.dc=3D0 generated stable picture when this
> "Input Signal Plus" setting was off.
>=20
> As pointed out by Timur Krist=C3=B3f, a TODO comment in
> dce_stream_encoder.c
> says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
> it was programmed unconditionally for every DCE generation.
> On the other hand, dc=3D0 never programmed it.
>=20
> Change LTE_340MCSC_SCRAMBLE programming to do it only for
> DCE 11.0 or newer.
>=20
> v1: Narrowed down testing on DCE 8.3.
> v2: Cover DCE 6/8/10.
> v3: Use the Fixes: commit suggested by sashiko
>=20
> Signed-off-by: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>
> Assisted-by: LLM
> Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream
> LTE_340MCSC_SCRAMBLE value")
> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018

Thanks for your patience hunting down this bug. Nice work!

Reviewed-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>

> ---
> =C2=A0drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git
> a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 362a3c6ce7e3..2d4c2c0c98ba 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -1617,7 +1617,8 @@ create_stream_for_sink(struct drm_connector
> *connector,
> =C2=A0	stream->dm_stream_context =3D aconnector;
> =C2=A0
> =C2=A0	stream->timing.flags.LTE_340MCSC_SCRAMBLE =3D
> -		connector-
> >display_info.hdmi.scdc.scrambling.low_rates;
> +		connector-
> >display_info.hdmi.scdc.scrambling.low_rates &&
> +		sink->ctx->dce_version >=3D DCE_VERSION_11_0;
> =C2=A0
> =C2=A0	list_for_each_entry(connector_mode, &connector->modes, head)
> {
> =C2=A0		/* Search for preferred mode */
