Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91B3606A325
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bbg+txN/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5507310E16C;
	Mon, 30 Nov 2026 16:47:19 +0000 (UTC)
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com
 [209.85.167.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7611610E921
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:47:13 +0000 (UTC)
Received: by mail-oi1-f179.google.com with SMTP id
 5614622812f47-53b7a2ec68bso374885b6e.3
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:47:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057232; cv=none;
 d=google.com; s=arc-20260327;
 b=TbtlYvo504/Fi3PRW95+ARlQOKHwafmib3uyb5Rx4Yox5a8NxB/ptachACa0ibQumy
 Wo9F/DKY2xyllAbmKecns92wnHBaO3ONkXAmlWddzMI0zsupUSItN83tIpX6t96XhRNh
 ZQpCefN+fqJNa2xiatTdePd8VXJbJnuOCDXkN8mx/FM4NWPC0izFaFIGerXqt19jYdPa
 YoPGvksk1JkGIICH+2TxrM3EgTMASnHe8qN7hV799bdz1EiYVSYClCRS7PLPkrnGPH5T
 iB41HehZns9q3ZcsZUZX+sGN+EyJgS0b2C3LVMCHttRXPTj/9mxe3k1eaW5UOJz5kvi5
 eKJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IEB+cU5oJXsCNhJq4ipJf65wmy6PJeXg1KSGvODS3ck=;
 fh=4Dmkd5E4hoLJ+Fhz0kwcD1S1LMd20EW5rRMo+2qUdgI=;
 b=HAgSGwVfzit9n/HXAY9JsfrPhy92lEDLZLlV6byNOPYHiK5YU+B8eMhQQNI0+T5pkW
 mhorxFEpcF7U8xxpJYQV16Z+0ZLDLLjpEaZbz9I7snPkFk7VtHYghL474pSoktMdHUZV
 PRAZsJfM+WJMbkioFNuMB3cFzMD7v4KPOQ8HY4ufdBYoVJy0VutkNOgvcNQT9eAhQdVO
 m/yeVauBGZDb2SRHuzAnUK4F3lIr3ub6BiKMA4bkAkTaDaMRZks/GXeNoCS4Fn9RGnKr
 whOjYQfrNgPkDDJPKcvsy1sWSWRncgiTGSADtSUj82jtpl+4Kg2nkKcWZJWtkBwiwTFF
 EAag==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057232; x=1796662032; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IEB+cU5oJXsCNhJq4ipJf65wmy6PJeXg1KSGvODS3ck=;
 b=Bbg+txN/PJ9HPL8MuO3HV82ZkxwkvSaMBC5zuLfd1wzQHC3U12wrWYUcpqqjDO3Dt+
 nExoHz0n5rwt4aLeUQF/URmiOuCu3SIL4tJV/Ws3hgjER4c9rwHafcxePaQJhTH7raIG
 pSepXQtg9qe8qMzgSVgrFgQH63aJ78p1l3+0LRd9AM31fQkaOR2Vl6/88A7WBUojIYYZ
 1INPCwlIiFcpf1mpwKvPf/cd03DzrEyWkzz37PmUrWL3HUkIqOLgrzZBFguX3vI6vNAC
 qsmH2A+VkN/30IfqG9oBi+VwXFhyTIkvgDRXq/Hs93V8oA+41j1Ze8bThszAhILAre9v
 qOrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057232; x=1796662032;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IEB+cU5oJXsCNhJq4ipJf65wmy6PJeXg1KSGvODS3ck=;
 b=1P/g0g+b6zS8Nps7ynGYYpLPC/ifJ/Un6R+7alZkXV9a8EcKycIswfGGHQbk833AKz
 PgeDUxIr0LrB0bKLaDVMP37mEKVcSul3K7YZHS7q1udk5+tDFJ7mGheWJY0N2+unVElS
 eDhJRwJ6vRc+m/343uQfqVCPMQvICyiGBEGF257ljRvGKak1Dbdslj3AZW3o6SxlIxwp
 gWqpWx2x2IsHgUTGfPbFzdMa7ds2AV9dfVWCfzPBwWEGlUnAEe+svTdRb8SdFL76saHg
 4FB1BZ/MMOfTZONDf5zxzcjYam2ZcONxfU+MWA1RJmziIedqxRdFz5D0+Dja6lhwLwTw
 JCDw==
X-Forwarded-Encrypted: i=1;
 AL+hErFcxrHt4UGrTuL/lXLo3Wy9/6jd10PaZBCxT6pX/rgndyO/WpUZBZtGbkUxQIUpLZ0FXp/KSSxu@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8pXbpvs1qhEhiprIMzIV62GOMxRlH9JQU7WDXkkcDitA/5Z5BW
 +qi5nmRjSXiB7GKXf3b3yyB4N8anzcaLhcXj9FV3QvpIyPtFp5OaWdcbAiKRRZdsY9Q9sho/PHb
 qRZOm2cdPtTm75Rl5JCv9najIqguZ9ps=
X-Gm-Gg: AZFdTZeFtbJ61JwE65C44qrqWx+uyrhmBBW4ZgTT6NghD/ayzZbyuEB4F2p1iWPfzdf
 GwrVw63TO+RPESiev1JNmocVnIYNQjSC8oP7kVDDGhxbktbeOsZWm7uvEWrjJaVnJKdG8ja/4vP
 N2LBCV4uvxZ8AVoWihrAHE88sHstefQ5jZLU6YeNoDq9YjcJBZZ8Xh+p8MizMQM9NpCMCkjInwd
 a1zRxO/xiAFAkSqUvbqOAAEpVcwFbTEqz6M0aD1DVYkvlljQaEIPfWpwbO9/R4hoATSyS8tZ8kK
 tRDyLJLRNCzSFeIy8I25ZBVXcIybYz04+eO9+yxdOEbUSUE4B0oZpiH/PxBTh0aqtSCiqF4cwFs
 veJ48FvCsVY+pBdog2m6aagtLVjft3xB6iTPeZyQZGYaPWX6kZVU8e7Qh2CwThIfDf3XzIRaKUK
 mdMpKY+Sg73cciIvMN2bjuFGPOJULTBVgSvts10GVL53MI
X-Received: by 2002:a05:6808:4fc7:b0:4c0:c8ee:adb0 with SMTP id
 5614622812f47-57a035c3666mr52300161b6e.0.1796057232577; Mon, 30 Nov 2026
 08:47:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <321392d0d9dba36777ec771663c677509fb49c15.1795702369.git.barant@fastmail.com>
In-Reply-To: <321392d0d9dba36777ec771663c677509fb49c15.1795702369.git.barant@fastmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 11:47:00 -0500
X-Gm-Features: Aa3M54oa3a3sf3SPWsEtSQEbgX-u1FNHKbP-62J17NhXny1ezpJNLjjyamEts_M
Message-ID: <CADnq5_NADsBWeyj17_C=cNjD1pUdDhFEdXcmUs3ecqv92WuyYA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: Use str_enable_disable() helper
To: Baran Tuna <barant@fastmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 3:41=E2=80=AFAM Baran Tuna <barant@fastmail.com> wr=
ote:
>
> Replace the open-coded enable ? "enable" : "disable" ternary with
> the str_enable_disable() helper from <linux/string_choices.h>.

I personally find these helpers to make the code less clear and they
still take just about as much space to type out.

Alex

>
> Found by scripts/coccinelle/api/string_choices.cocci.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>
> ---
> Compile-tested only.
>
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 5d1b010bec9b..870b4653314f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -85,6 +85,7 @@
>  #include <linux/firmware.h>
>  #include <linux/component.h>
>  #include <linux/sort.h>
> +#include <linux/string_choices.h>
>
>  #include <drm/drm_privacy_screen_consumer.h>
>  #include <drm/display/drm_dp_mst_helper.h>
> @@ -1468,7 +1469,7 @@ STATIC_IFN_KUNIT void dm_gpureset_toggle_interrupts=
(struct amdgpu_device *adev,
>                         rc =3D amdgpu_dm_irq_set(adev, irq_source, enable=
) ? 0 : -EBUSY;
>                         if (rc)
>                                 drm_warn(adev_to_drm(adev), "Failed to %s=
 pflip interrupts\n",
> -                                        enable ? "enable" : "disable");
> +                                        str_enable_disable(enable));
>
>                         if (dc_supports_vrr(adev->dm.dc->ctx->dce_version=
)) {
>                                 if (enable) {
>
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> --
> 2.53.0
>
