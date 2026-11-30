Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63F6606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XN5LVNlG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73F5610F29A;
	Mon, 30 Nov 2026 16:58:58 +0000 (UTC)
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com
 [209.85.160.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E4B410F29A
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:58:52 +0000 (UTC)
Received: by mail-oa1-f48.google.com with SMTP id
 586e51a60fabf-4a75fe043b6so459962fac.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:58:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057931; cv=none;
 d=google.com; s=arc-20260327;
 b=f5eM/ZENTtHU8DNcWHmWN8imyQ4B1ZiCVq7o8Tpkvej/RFcy7aUczcK+iqEBYnzQoX
 ichLd02VvLzbdYvBcYwUo3oZEroDX6U96S4dU+/RvCTB7Gw4YkzPKsg4GKgEddwvaQGN
 bAuXAkXdubutRwSuou5/1xXP12i7G3ixflDPGN1Th+1LRfImATJx25+1g378iEwmLeEn
 ZguRjcFvHSzjfmRJXMdwEafoQxGRESmS7/zERyU0V5N348GYuUjA7MbSatv+YJVHhfcT
 A0GOD6qzt09YyPYPb2xzudiyi6hzSH6iEH71jq9UWOdMnyBJD59fE3phPcW/wSU7sV9S
 Gj2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
 fh=SBnZ8AzRvoiL+Jvd15vm7AGLWOf9vn3uOIp3juhIaD0=;
 b=sp9yRmVnaVUiSEgsTl+szkW5Y4llY5ey3j6O37AEJAM6hl3RBgCBXUCTE1TnUNaAbD
 tzqu3EkPJ7lJbMKJ8/WDMgEv9jOD1XCoQcqQagAMeZ8xlHjc8mu7EfxCsXarh/N+6irY
 A4u/buI0uD+GsSkKH0md8zL4ChgaLaO/qw8anpO1CmScIa3cJ4Ab3MuQl7cb+q8DdkWX
 ByTtnRtX/Agkfxg8u0O5RvK/AtDdJPSwEDtlAYhYX94ZqKlLaTSBpXRj8Qesq66+7+UF
 ovtmi7Bs9KiE3rsOjYTPBQy5tsPOxAp8Ar+gSRpNJNxesBeAqU6MsSrIg/jtsuK1yS4M
 Vr+Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057931; x=1796662731; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
 b=XN5LVNlGQ45U+b+MyCGpJCM12elz8A6xVbfh6GfZ5MG4x9rYSP8Ijil3v8uay/fzdh
 NIUR2OqlZwIkrsOCLdDgN6J7FlQ2k2415QYcPyjy/1zVggJFAQYGlP/keUi2IUMKea96
 Qso79L56q3ehQZ7mClhoB01EHtIxT4o4oN6QZ99JmSLHJrdUsBPhfx3U4MIucaWhWybG
 0ac5iWuOCRZ8q/HMV4IaB0y79aOAnfPBTi08Fu8EExMg/jPr+7T5cZpDBPmEyWLRBcft
 2S4DwkBfp6B7H8y2asA0dJui85n4Tgxxs0x+vI8X0KOlPoF/xFwy1Ef9kgu+M0oFfc6O
 6ugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057931; x=1796662731;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
 b=vy3iNJ7BwcgYYr+e4m47EZJSQSki1dt2qS63dn0amULe7tbryY64uJBBavhm1ciqKi
 1QrzUFXqGwaY2j+jD7NE+FHXt5cFLVVT6YPEFqNLUBqWFvStvhDjTqxPZ1THjzd4D1cl
 D9Q6dsatKh3H0WY99l6S40dY+kThvdYVggxJEvUIGRRuPO8d+xpHJWiKto9resJApZhi
 B+FlOKEu/+cBb3/Vnoc+dxlg4qkx5/3b2TpmPAAgrj4QBX9dMPO0kaZW2PptOQnQVChA
 QTCHjDzM5VQWPfPZmiYWq/mDmO3xPtGCzIuSqofjf1O/tTBDIG9ffDnRZjxBebU0vkJu
 Zsrw==
X-Forwarded-Encrypted: i=1;
 AL+hErGUMN/hYyeehM4FSnlfJxAqIhcSCJTGrRAQD/EzM4A6hUPFYh254dfE+Gox5EiGeW/JYL+/RVXF@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Y9OP2ssrigW9K1vVaSDcugkzEwtV+b2EPEiWnteq1UbExA9dt
 6vYf7o0dIKdR4JMSQS0kanQrSnB5gvNLggomdB7VfFDlFlGu7Nnr09XeiJwr1kTwPEeCHJj/Jen
 s17ttP25Slqf7nnSV43cY5ajFwxT+Rmc=
X-Gm-Gg: AZFdTZe8174s8QK64hgNvrqjsUfCczyZePtCPfZSy5S6PUQbM1KcS8/2G+WH1hhvDht
 q5vf9xVZinwabUC5ibJcV8k+UdWHcJqubnHTxq4VmNWQvx6sSIkjx2BJcK4tGnB5I9Tq3ODP6zo
 6rpRQFQaSpDFmpP+CTi4N+OF0lApqRJCJllMX6NSZFAXpx0dQ57A+ELwffLb5shBsscoECVDvAL
 Qch/XNmujH3nv9UMtoqEs9LuolQv8hk9yeHZDwrbI3oQbrG1nY3FjqRyE91cbIuBusWaurw3soL
 cWbeQEtcBR01zQCfnjqzY3Rm2ncBpkruHwIQ2aoMplheAtUIWtoRsNmVL6HI5O+w2UUM8NzubKE
 onjthTmvQiflNpE1YojVy+0ko1n2w4PFFpXSWS8R4aamULEHOw79h2xrcvfO5Fk2BBUU+zYIKWb
 Xa7wSniUhYtgTsViXhQAlRlKqZJJsyj0rq1sRA0ygiZcXQJwsnvu23n6elykE=
X-Received: by 2002:a05:6808:c123:b0:53a:5069:cdef with SMTP id
 5614622812f47-57a09b0c52emr53798720b6e.4.1796057931201; Mon, 30 Nov 2026
 08:58:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
In-Reply-To: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 11:58:38 -0500
X-Gm-Features: Aa3M54qQ2_t2r-Q7H-5aY0bYIlzSx6zMcVw42E7jPjHHu6xolRDIcN7gyiFX_GQ
Message-ID: <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Initialize data to NULL in
 imu_v13_0_program_rlc_ram()
To: Nathan Chancellor <nathan@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Frank Min <Frank.Min@amd.com>,
 Likun Gao <Likun.Gao@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 llvm@lists.linux.dev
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 11:26=E2=80=AFAM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> Clang warns (or errors with CONFIG_WERROR=3Dy / W=3De):
>
>   drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' i=
s uninitialized when used here [-Werror,-Wuninitialized]
>     264 |                         program_imu_rlc_ram(adev, data, (const =
u32)size);
>         |                                                   ^~~~
>
> It is not wrong that data is passed to program_imu_rlc_ram()
> uninitialized but since this warning happens early in clang's frontend,
> it cannot see program_imu_rlc_ram() is meber called due to r being
> -EINVAL and even if it were, data would not be dereferenced because size
> is 0, so it is never actually used uninitialized.
>
> It is bad form to pass uninitialized values to functions even if they
> are not used, so just initialize data to NULL to silence the warning, as
> it will need to be properly set up when support for calling
> program_imu_rlc_ram() is added.
>
> Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>

I already squashed the identical change into the original patch last week.

Thanks,

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/imu_v13_0.c
> index aea418be444a..eb18c7d3e120 100644
> --- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> @@ -253,7 +253,7 @@ static void program_imu_rlc_ram(struct amdgpu_device =
*adev,
>  static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
>  {
>         u32 reg_data, size =3D 0;
> -       const u32 *data;
> +       const u32 *data =3D NULL;
>         int r =3D -EINVAL;
>
>         WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
>
> ---
> base-commit: fc652f23f1c3c727e561ca66bafd58000208e3a9
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.=
git master
> change-id: 20261128-amdgpu-uninitialized-data-imu_v13_0-956b94f659dd
>
> Best regards,
> --
> Cheers,
> Nathan
>
