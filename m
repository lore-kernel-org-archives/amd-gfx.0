Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09D0606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 01:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDkfeexf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4441810E0B9;
	Wed, 30 Dec 2026 01:03:43 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 357C310E0B9
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 01:03:37 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so3045396f8f.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 17:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798592615; x=1799197415; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Yxh2hnAZxrdeV8Z6OOhH3ifK1HKaku4CRdUS7o5em9M=;
 b=JDkfeexfhlXTfXTA4lF/UDMwjgJf0fkE5LwEbmhLwEqGATd8JmamkBkSAHg8yseWh1
 ZdQTifbkPJ/PEXUgw8E249QPbY+yr6fpGSmb1UjGT6EvqXSksQGrUxbm7AeoPrjuxyqB
 U5T2ikIBBr1Ee9w4Oc+Js+U8KPczglWI1uDDieGubGA25kNmEcxAE4TKAwu3Epe3FqTz
 DMdHOs8IVOstOtiPeECfT8grzJ8p6fqGZ1LZmErH/wswpvHLOAbYZ03J1cdE7vxkqaOw
 vbZYFsMh0qWzxkOuaGhdJrStiIz+HDNEbZMMRQ4/YRR5AEXnAZnf1U7UiZx3a8FZNhje
 S8Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798592615; x=1799197415;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yxh2hnAZxrdeV8Z6OOhH3ifK1HKaku4CRdUS7o5em9M=;
 b=geruN2otj6hM9i7ypUOodaTXPFNceRZ9YfMbwNTXbnsb7Pe5sVWVI/ojWbNBR2Es1l
 efJQb0SRb3AtX+av+XSeu7chQotwXnklRbabfW7R+XMbWy81Q+kBbM7xcQsGUJWGmgM7
 vmZxH0g5UzdyJO6cYXD1v80x0tRJl6TGZVOdqdHb0ujeVUH+qhtuBeeF1Dvn7HWsLuX0
 TXueXp9cOgo5tXypAITjVsluStsuiUMOyadQUOUr4TpWx6KkaLle6Txhb3nZEx9ZN7yc
 xPcPDVMnIS/0MY2eTymZG0cfyCTI/LNEf1OciQ9/GFIp5UpsiCy0g/2xNP9UKbsWy7Dy
 6Zlg==
X-Forwarded-Encrypted: i=1;
 AL+hErFrMjXps+r2L/wZxFg2qnFGA3p9PpQCVi/401ZjQIKrIZtn+vzE67w65KsnF4xzJdssJZLSWpYB@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHDaTpqB908SNQjGEM1cNendCVkL0UR9+MjIA82EjKCv+stvus
 Bxtv8WLVRdIgZtKykdSgTC8nQnCaJ8x4agLGXtE9lcRkL1Lo0ZrnztFB
X-Gm-Gg: AZFdTZcM77K7T13BsHc6Ze2CHogSFSrHN9ExHLwDW4znV39QzFkjGmv8qb2JR5rSimJ
 apKNVEtxDAml2dxO7bmmhtHZBP9NzNjtd3HbhAenmsZRo+918Kw0YIlf0vgvZoEvBkPSWj/zLLN
 KhmHfvkKYRZuFVFy+t0O0DThUGdzGXifz6e1p8Lr0O8A8xNyXkm2eYdg7FRRPjBpnf7PoqfFTEp
 uwM4XXwV4pbs6ISqRzOzuLJFlhjHsDoFJaujIhQdmvP2kxG23c5Yo5Hzpeft6UA+jeSsXsz+OyN
 2CrQYPTLYSu6arCqjC9iDfa33oWgCABF4sSig49/11Qsi+v4IJ6S4tSnqsRPAd1UeWK4vIs4JPk
 8RNqxZN8dUmhGNrR51tbN7hggZrqIvoXby3xhOCzaVLUERmN0C15/KKvJntOUUTi9BDo6X7l2+M
 Lkv9khiq6l5pLx7dBvfGPO2nQip1zIy8Iz/GN6Lhc7VB8r9TkE+5H5bmPjCBpXV10SgTTO536zB
 hPQQsTkDA27gZfxdWwUZP609t2mBWoSYV1RNasNGpr2Gv1EispnixgEzWdIAqhtHyzLYBbBFICo
 zpzfQ+SsT72Bv/56T/9dgKFJCy2UJkxchCkvjycxiWhyfEFpsDQVxE+jBtkG
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id
 5b1f17b1804b1-4bdcf8cb7demr408541985e9.13.1798592615524; 
 Tue, 29 Dec 2026 17:03:35 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm808603105e9.14.2026.12.29.17.03.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:03:34 -0800 (PST)
Message-ID: <8260f76355d28066157a89f8ab4a1709837545fc.camel@gmail.com>
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling
 on old DCE versions (v3)
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: =?ISO-8859-1?Q?Zolt=E1n_B=F6sz=F6rm=E9nyi?= <zboszor@gmail.com>, 
 amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>, Harry Wentland	
 <harry.wentland@amd.com>, Mario Limonciello <mario.limonciello@amd.com>,
 Dan Wheeler <daniel.wheeler@amd.com>, Alex Hung <alex.hung@amd.com>
Date: Wed, 30 Dec 2026 02:03:34 +0100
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding some people from AMD's display team on CC.

Could you guys please pick up the patch below?

This is an important fix for DCE6, DCE8 and DCE10 that makes those GPUs
work with some TVs. Would be nice if it could be backported to stable
kernels as well.

Thanks & best regards,
Timur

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
