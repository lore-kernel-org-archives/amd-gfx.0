Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B22606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTEB1AyC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 597ED10E5CC;
	Wed,  9 Dec 2026 22:03:43 +0000 (UTC)
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com
 [209.85.161.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F13E10ECA3
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:03:37 +0000 (UTC)
Received: by mail-oo1-f46.google.com with SMTP id
 006d021491bc7-71adbc33515so62071eaf.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 14:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796853816; cv=none;
 d=google.com; s=arc-20260327;
 b=S+y7wQYpMGQEZzTxfCOUhLxFA0K6uWNnpU6qXhylXditG2H266ZDm6hbM7SzsHTSDW
 gl7kFV72KPkLrOBt/9VQX2dnPhHP/TuUs5d/IOaalU6dku0JDWA1lmp5RjpIqQgv8Hjz
 2PG/fG9mzj7qpi9QQrZs8OO6npe98m8/z1eoj7V5m1ts1k7Z+gn9XLP467kp7GNmd0eZ
 TtnHKg1FZKvE+qOAaqY+r4lgykZfhIJ1WVRBVBUux8TNqGlVNMl/yvAVWd8X4+ES0ff8
 CPzfxKM2pJKP3kgtg6rNeLG+pELOxd0l56RInFMOuadI7kBzVVMgXcR1VVrBPn2VFgPb
 IHHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
 fh=Iz+YTapn+3sZKCp3dPhpIB01RxVeYh4hvgKnUd2dbag=;
 b=KGeU9KfOqf3A4mujzaFjgJtv87TNbY8MjDatCEqhDo/ryWgkpEZpZx0tHIYa3Pj+jQ
 y9//zOkzU8fBoBctcWE4vt3hMdMfjwmqjUYMQqGrlH743gphTPPv8O7Nv92kjUoyMnPE
 Of8mPFOl9RsVSuPU+K4iTXC0KIsHqM2Et1uTIBou96LPadiu/QQxnn8EiE1FQ6UyczKt
 8j3i460+RXGMetoAWflcDnrAKcUGLpJD6sHgB39AJGLHNa1CI7RyHzpJDsAZT9JHtHy9
 1HM+70BNWnCTo+VWeCGMc21Wx5pyE28/CvIjhLsyCCV9nS6ZMRtoH4Dog6F9wAX3v7Oz
 CY4Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853816; x=1797458616; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
 b=zTEB1AyCqF8Q3JDLfqqamVCbCQr5XvEeXRmHlaXPx5F/rXPjRO2bZ1aL29+Z/0ii5U
 RWKygObJwTZmNC8lKiwDA6dJ+ApEaQheBanQmNiHe36LqR1R5NJ7hHJlH082PutTdCDl
 ur/IFHyYvYbgvAdcPFv12dMOmBlHCwt/QkYPWGorYglqzieqUaKr8WPHDhx4Rn2XLc/K
 xiexjJMg1+U8DYIWtMlk9iklY202XbkUhI/dXXQBvjTDvSJYO3k3zNd7b3cHTS6ZPx+Q
 BGXpzIQY19rIBx6UNnIu2GrGLaaKWJFTuiw2UGyjWnglSWnATToNBp9eGbTVtOsr8qML
 vqCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853816; x=1797458616;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dLTlq6i9Qex6uKflqsXumeWrAkarfuG+11zZ1Xtqk2U=;
 b=wr9dwy2jxPBz9mJhJGTM903afJbdcfxmtbiSECewoz+A5cXMfj4li8p1iLO6IAqYw9
 kjSK/JidosREReETcFH8/M/29leJPGSMgej4CfMlX094+shTKinS5Z8XsrbFqeq0e3ml
 wv33N94C1Ye9usFRGkdhtDQwgd5fiE9LfBcG3VmZLBPLIFBHyKRdMhv3ACkVH51HxWt/
 tUvA5wlNV5xjAHRw57RO0WS+DzZ+V0nJSzyhye1nrSSEjwrR1T/vxllwu0LKcrgM9zKV
 zauGpEo8gWQyLkCA7/WhdSqGTxfE1F/gQcofsGtCeHBvqOhTTg/ZiRyqWJAPEg4Y0i9M
 KLTA==
X-Forwarded-Encrypted: i=1;
 AL+hErEezZY9WiUMZ/eGmBOlo1Et+O9t1ueU1hm1zwmNkDHzFf2cx8w29Ch/AQfSySU6Ur8GhfQYsEfN@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8UbdDtMhKQXkfyvo0/ZjF09rYZJHDrkNToY6HZCUqt5+hkE49T
 7uiQYRLIMORp1+BvLXU6ZLQEojbJtKhvRRQHAx/AF5TDiaL3qCNE7zmwymu7uce6AwLihRUR4rD
 psa3wzXVwYDSD4Yacp6pceDxl8yevFlE=
X-Gm-Gg: AZFdTZeBXDC3DbDQKH4wz/x/IelP01EcmtYjjwDg2iY5ztQH40/6lAAXQf2nAOlgX8R
 IJM+saQgcmSxagBofx+eRkyyBVCgvE0ONEAuPrj5gSw5m3v7LehficMvxKYFEzoET1bVbBG1jHu
 kY4WMhn3ciWjp6YspgjbhOnlHAT5aktl8irI4gCUyJkZYHRoQ8e3SUE0/u5viaHVrTW1lMD0Sbm
 hiaHsQexPOPN6Uiap+tzuWuTaJwADMqyWZbcOgc1KkssGg8l1ROWOkOmL81ISKB3UKYkPgHjXZu
 r8X+1Vo0jBE2o5NJzDdNZe3F6g/ffZCQvzwh0zOA1sy+m7Wv890UYFS11/ABJBxQTzgaiTdiSij
 ByRPmoSo7pf6eCU4ppc30tDTjNiZ/hM+/rI9vR3/t//zsY8Jk7tDZLDMuRUjZcewlij7bAjMrBu
 gg72uWvezP+39YBBdIHpW4Q/bO08Xsy4eEW3GKQNe+61Q3SidKkyUP7W2n54iiPLzazpF/p5bSQ
 JdUJzT8TQ==
X-Received: by 2002:a05:6820:f168:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71c2aa75cf6mr3833582eaf.2.1796853816044; Wed, 09 Dec 2026
 14:03:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ngwYR5Nt4Ml-S-hCvIPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0PuicEm-Cs7xce2ZYQMw=@proton.me>
 <sashiko-outbox-253262@kernel.org>
In-Reply-To: <sashiko-outbox-253262@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 17:03:24 -0500
X-Gm-Features: Aa3M54oIJqh0s6zv3ko1HcTqQCl56nVtZk0Fg677878vVITXb1jt6a88H5zmjXk
Message-ID: <CADnq5_MZNOJ9hL-ni+Lg+BxPVtjMA-UohBQORvSzyWZKd5bnRQ@mail.gmail.com>
Subject: Re: [PATCH] drm/radeon: enable DP_VIDEO_ON and fractional PLL on
 iMac10, 1
To: sashiko-reviews@lists.linux.dev
Cc: Tom60chat <contact.tom60@proton.me>, 
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 11:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/radeon: unscoped iMac10,1 quirk in
>   radeon_atom_encoder_dpms_dig()
> --
>
> commit 92710580d0eeb4314a2371ad8a3b2562100b26b5
> Author: Tom60chat <contact.tom60@proton.me>
>
> drm/radeon: enable DP_VIDEO_ON and fractional PLL on iMac10, 1
>
> This commit adds DMI_PRODUCT_NAME "iMac10,1" alongside "iMac11,1" in
> atombios_adjust_pll() and radeon_atom_encoder_dpms_dig() to enable
> RADEON_PLL_USE_FRAC_FB_DIV above 165 MHz and ATOM_ENCODER_CMD_DP_VIDEO_ON
> after DP link training.
>
> > diff --git a/drivers/gpu/drm/radeon/atombios_encoders.c b/drivers/gpu/d=
rm/radeon/atombios_encoders.c
> > index 5b9c72bf40994..3150dd8963809 100644
> > --- a/drivers/gpu/drm/radeon/atombios_encoders.c
> > +++ b/drivers/gpu/drm/radeon/atombios_encoders.c
> > @@ -1739,7 +1739,9 @@ radeon_atom_encoder_dpms_dig(struct drm_encoder *=
encoder, int mode)
> >               if (ENCODER_MODE_IS_DP(atombios_get_encoder_mode(encoder)=
) && connector) {
> >                       /* DP_SET_POWER_D0 is set in radeon_dp_link_train=
 */
> >                       radeon_dp_link_train(encoder, connector);
> > -                     if (ASIC_IS_DCE4(rdev) || dmi_match(DMI_PRODUCT_N=
AME, "iMac11,1"))
> > +                     if (ASIC_IS_DCE4(rdev) ||
> > +                         dmi_match(DMI_PRODUCT_NAME, "iMac10,1") ||
> > +                         dmi_match(DMI_PRODUCT_NAME, "iMac11,1"))
> >                               atombios_dig_encoder_setup(encoder, ATOM_=
ENCODER_CMD_DP_VIDEO_ON, 0);
>
> [Severity: Medium]
> Can this unqualified iMac10,1 DMI match regress iMac10,1 machines with an
> RV730 (DCE 3.2) GPU?
>
> Apple also shipped iMac10,1 with the Mobility Radeon HD 4670 (CHIP_RV730)=
,
> as noted in radeon_atom_apple_edp_pwrseq_restore() in this file.  Because
> ASIC_IS_DCE4(rdev) is false for CHIP_RV730, this check newly invokes
> atombios_dig_encoder_setup() with ATOM_ENCODER_CMD_DP_VIDEO_ON on DPMS-on=
.
>
> For pre-DCE4 GPUs, atombios_dig_encoder_setup2() dispatches to the legacy
> DIG1EncoderControl or DIG2EncoderControl table, whose v1
> DIG_ENCODER_CONTROL_PARAMETERS ucAction only defines ATOM_DISABLE (0) and
> ATOM_ENABLE (1), not the DCE4 ATOM_ENCODER_CMD_DP_VIDEO_ON (0x0d) action.
>
> Passing an unsupported action to the RV730 VBIOS can break working intern=
al
> eDP or external DisplayPort output on those models.  Gating the iMac10,1
> check on rdev->family =3D=3D CHIP_RV770 (or !ASIC_IS_DCE32(rdev)) would a=
void
> changing behavior on RV730 iMac10,1 hardware.

@Tom60chat can you verify whether there are different iMac10,1
variants that might need different behavior?

Alex

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ngwYR5Nt4Ml-S-hCv=
IPj5F8QfmAxJSy5-LRc5H4m9DMhBlVEp8M8hWMaEwH-TM9NfSv8lP4uadxZR1DXfTdyoPI0Puic=
Em-Cs7xce2ZYQMw=3D@proton.me?part=3D1
