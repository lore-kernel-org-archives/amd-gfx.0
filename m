Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AB7606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gx/FiBuA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 019B21131B5;
	Fri, 11 Dec 2026 08:00:45 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F500112B46
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 14:25:34 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so16914445e9.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 06:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796912732; x=1797517532; darn=lists.freedesktop.org;
 h=content-type:in-reply-to:from:content-language:references:cc:to
 :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/MaHg8A/qLY+VJ0j+aCT8OaU7kR5y8MC7N/wcASopMQ=;
 b=gx/FiBuAmAEAiFs4tYM1e+WNCovlVkvCIA/sTisKCybv7rvB3YXat/Kr3lnambt/A2
 6NMsx59tSUKsrq3+SeatOiOsUPPGUR6arNhVem2VfbIzK/VGBb17dxHPuHYIVLs7spsj
 0gBvmo0thPBjF7bsfDsUxfx1nFDJr2dm0m0ngTYUbda4/nnn3tNiQfS1Vn9rvfVacdm0
 IrWqgRcYPT2UAgbFO/KmwdtfWIxiJXEqUvOFeTIu3iG+Gs/dQu7f1H/BXbS7uEXa3C2B
 InwsVrGjfSHWsbzIbx6V4wQ6Na6nZSBrldk4u9rFcP3RAPLISkU7V8Gqgn40c6/LGRe8
 Owwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796912732; x=1797517532;
 h=content-type:in-reply-to:from:content-language:references:cc:to
 :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/MaHg8A/qLY+VJ0j+aCT8OaU7kR5y8MC7N/wcASopMQ=;
 b=W3e4Xrutu1zOCJYI/qstfnMtcK6hCbbZLXfRiajvbkv414X8HeZzFz6jaypFK/vooH
 aQlLfzKrRp6r67PZHWjrEc7IaAob0LX3NOCp+HV2lcudED5mKbKK1pbJ9OtfO75trJbi
 qNbxajJG1A3EcqoI/xmCGPwFalQqNjM8cnimMrvb/BSZhDsAEVdm30MynVyKbovEvSZa
 RfpDdGE9GIpqi0GJL0LYiEMqIlXYxiEXYglcfyD+xhPBce+OEj/g3sGaiFYwHBV5ZL8h
 zigigdPQEoMBCtbMxs6UHqnyTnM6TTbqSE0gvF46kdOOgNmKrPoVjEHQaeYOFecP5fIo
 vppA==
X-Gm-Message-State: APuU4Z9llbiymzJU8yh/yBVfmRgsE9yWprW9OVLtQ/rZNUFNW1mkT7D+
 K+AGoEXFm8FJNs+wU8Md0hru1Ev8tia63f8pOilmwmtjDkYbU4qAUAve
X-Gm-Gg: AZFdTZc8SalEwHzQMS685vpKI2H0nyo7KMJulDGFMvVaIa5JpkdyxJ7i9Icrs5x2ePU
 2XM26/LOu9V+OGmoi4/3Uk5FUz67nogn45NFBjh7QNctyvSUbrWhJEQwTDGLIGbQ8j/7YlW8zng
 fFog8Y4z2C+wmHam3zrv4OFXZ1yfXf2Nq9zSvpZVcDbiCJzDyWJSJ0/MhT8/MvGVVh11BqGk9vs
 vPsllGadNF1g0N6p0Pr7n/wNnRrKaLwRazaK1jye4Iz3impIe60qub0NZGGMJ6MU4u/uCcEdbmw
 9tWoI8jxfwtecenTU0rKvXHLcoPtrII0ycgd8cuo/epPlRmqx13usfQTc2OXSI+ky3c/1l383hR
 oSOrRXuZ6P26P5ADaAPb2JXscJck1W1XaEYCOoVTft1eLYXszSETY9yEVmb4kxbg7gN8x0Js7Gi
 OMIh6jGvRjMRsrKHoesMRO/kqyCgoUvbx9ehhMIkw34rkyJJZi6m5DIORBapFHmStuMAOOvIO8g
 fTRIts61TX3QJEsWu6wL2DxwArm8/jHBRzYzaiFnprP+95WPGWR56ZS9vUg+TFPWHGXaE2/6TYG
 jnw2GRewb6fuoJD9uMi3JeRTs63yBcQOsF/LKK/Ow7slsfbXzppwCaoInW/SqCJDbc+uoDa7Yt0
 r/srvaycmnZhA15A+QupPFFPq84/1udXy2uVwADE=
X-Received: by 2002:a05:600d:10f:b0:4bc:2463:d83d with SMTP id
 5b1f17b1804b1-4bc2463d86cmr11074825e9.15.1796912732125; 
 Thu, 10 Dec 2026 06:25:32 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a12c1f6sm67558725e9.0.2026.12.10.06.25.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:25:31 -0800 (PST)
Message-ID: <53bc6bb4-efff-4293-8ffa-7ff0a7ca8dcd@gmail.com>
Date: Thu, 10 Dec 2026 14:25:29 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261210133822.555802-1-julianbraha@gmail.com>
 <sashiko-outbox-261189@kernel.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <sashiko-outbox-261189@kernel.org>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------WHLSvRBRwP1uVllJCgRLxxuR"
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:44 +0000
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------WHLSvRBRwP1uVllJCgRLxxuR
Content-Type: multipart/mixed; boundary="------------WZWXiuQaoBiPit8cGUWct005";
 protected-headers="v1"; hp="clear"
Message-ID: <53bc6bb4-efff-4293-8ffa-7ff0a7ca8dcd@gmail.com>
Date: Thu, 10 Dec 2026 14:25:29 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261210133822.555802-1-julianbraha@gmail.com>
 <sashiko-outbox-261189@kernel.org>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <sashiko-outbox-261189@kernel.org>

--------------WZWXiuQaoBiPit8cGUWct005
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/10/26 13:46, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/amd/display: deleting dcn10_dwb.c leaves orphaned
>   dcn10_dwb.h
> --
>=20
> commit c7c0dcb318c027b43cab6dac71ae05cf831e790f
> Author: Julian Braha <julianbraha@gmail.com>
>=20
> drm/amd/display: cleanup dead dcn10_dwb.c
>=20
> This commit removes the unused file
> drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c, which is not built by=

> any Makefile or included anywhere.
>=20
>> diff --git a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c b/driver=
s/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
>> deleted file mode 100644
>> index e9efbb49586e1..0000000000000
>> --- a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
>> +++ /dev/null
>> @@ -1,131 +0,0 @@
> [ ... ]
>=20
>> -void dcn10_dwbc_construct(struct dcn10_dwbc *dwbc10,
>> -		struct dc_context *ctx,
>> -		const struct dcn10_dwbc_registers *dwbc_regs,
>> -		const struct dcn10_dwbc_shift *dwbc_shift,
>> -		const struct dcn10_dwbc_mask *dwbc_mask,
>> -		int inst)
> [Severity: Low]
> Should drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h be removed alon=
g
> with dcn10_dwb.c?
>=20
> Deleting dcn10_dwb.c removes the only definition of dcn10_dwbc_construc=
t(),
> leaving an orphaned prototype and unused DWB definitions in dcn10_dwb.h=
=2E
>=20
> The only remaining include in
> drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c uses non=
e of
> those definitions and can be dropped as well.
>=20
> -- Sashiko AI review =C2=B7 https://sashiko.dev/#/
> patchset/20261210133822.555802-1-julianbraha@gmail.com?part=3D1
>=20

There's always more dead code...

Anyway, yes it looks like Sashiko's findings are genuine. Will send a v2
to cleanup this header and the unnecessary #include too

- Julian Braha


--------------WZWXiuQaoBiPit8cGUWct005--

--------------WHLSvRBRwP1uVllJCgRLxxuR
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaxq2WQUDAAAAAAAKCRDElYPCBXNxICjC
AQD4WlI1BbLvLRJYqFJA4M0mSRmCK7xiJQ3akZFVGIqMrwD/ce4al7kWEd6OgEOFCZ8q23yIZD8S
9L5hYVajRbwqPw4=
=JlBO
-----END PGP SIGNATURE-----

--------------WHLSvRBRwP1uVllJCgRLxxuR--
