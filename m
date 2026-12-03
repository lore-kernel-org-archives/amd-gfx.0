Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6EB606A32C
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMcZEsos
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D79C41128FE;
	Thu,  3 Dec 2026 14:04:07 +0000 (UTC)
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 039751126F1
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 01:10:39 +0000 (UTC)
Received: by mail-pj2-f4.google.com with SMTP id
 98e67ed59e1d1-3b426133d98so3571980a91.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 17:10:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796260238; cv=none;
 d=google.com; s=arc-20260327;
 b=SoRK42Kv7JDLHzEkH/nIf0AoBvoXmSlh+MEL65Y9R9SO03OYrgZyamIPYdwn4zlXS4
 Cya5LJVuFNYbOd2RqxK/PRnc69/1TYygK7nfRUxXuZEj+RxwKhgLxORSrK9aKk8tJMKJ
 rak/QxNXoTtV2RM0OFZNcO2o6GO4a7cPYfxlQ2kkG/oeMyeyP45PKbbw/6LpMtu3ZDAY
 HGvBPKoLQ+HAXiid/I1NO02XYcXnwCKsxlhYAXkQAdadofQe7WWC0iyXKjPiA6VeIPAP
 36Q7sCyq1JdSHSyLB8MgybwVaIxu7E7nWbykEz3kkCja2PMaHn400LBNxeYJatuLy6es
 E37g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=iQu6aEkZmj/dd53PiVLbjQsvxz41WrVMbubkJ2SP1o4=;
 fh=faScc4C3vPl0oAlCFmnZ1RKH8NGyI6+1uuMd8/VjDqs=;
 b=LhGnfLGiXmw5rUj2d6yZbJWKVA2STZvSaJgLDEsZ2c3zezz/yjGaVDjJX/mqrLYBsN
 v/edpK/OqdmNeSsStNCwAQb6Cwr8zwjqXY1DNA84/lCiiOaUALW+HGGRk8BT/CidMRuC
 cEoGT6NfVhgyYjwrgnwiS1+cxgbQjyKk/ovQ9cMDIEQ/Dx1zOIS+leWpzSZxMTi8EzkS
 3HuxokhLtPj/SqVSqDkceCW2Wan5uPR6o/Uk1OQ/cnd9iVO8El6V+7xFpaC5RFx2aEiZ
 TQggNFjUjTBdYd/EhLN5B/xtTnrNWH4Opvk0RwO/P8UwSf64rtcG8YUyIdGTu/34VhDN
 Dt2w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796260238; x=1796865038; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iQu6aEkZmj/dd53PiVLbjQsvxz41WrVMbubkJ2SP1o4=;
 b=PMcZEsos1EPBkcYvOrG9V75HVnSj9gpd7TF/3L1jAiJ//6oe1Eu8VF64ad6WwkdHl3
 i0kWY9MAhLvh4rsI2tLvHwvVit62U1Ec8Ai5ZY57yVypu0OsDGKsH2yliOActhQMtOKb
 sAhKp1NCUMjzhtq4uD2lj6QoOvseGeOh4m+Qdu/Q4yG9xwgMeBIpkT4A70Rurb46LQAt
 glAn275GuIEW4t6Kf9o6kVW04RE3+JhrGr/qbsXAPE9XXKi6CQ6/NY5XI5HIOXYUS5HC
 oTmv3HnbmnCydCFMZ3PlB8z0+lIospJtELT64f+nf+bEqBcBF3/PlfHpIwqkynROxTdu
 D5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796260238; x=1796865038;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iQu6aEkZmj/dd53PiVLbjQsvxz41WrVMbubkJ2SP1o4=;
 b=pPQm3pukAmcij8AatLSI+iLSNlNyBPjIUl0nVxtA5xIXb662YHJ/K7ozJ3gh5zvxYY
 yEJJQfDtL1DOtnpUM/txu5D/AUqD1wIJ0LWxJF9rA72CL/vznU95YpI39o+pM8YiC0dX
 sZLGVKxmpdJXOQSH/WQMDjuD9AqWCXOD5ZVM4iHJknKsT7WUyFgFIfdZ2KcPppkH/tHj
 p/Wyysp5NHsb5Wqd3DIytfrnPYF858WyIvL56UgUQHe7ECSjZv/Gz5YWWZ/WSMseM0ml
 DZM0S8cCGeGgUo+NrEKQcj7wiIxz1/flUZfXQuwZ7RqpxYZfKzPN/yb+T8J7Ei8VArIe
 lAfA==
X-Forwarded-Encrypted: i=1;
 AL+hErHH3gZg5xUaQmj027qECZgSLob9u9VW4L4fdm9Fgz2PPUNQjRAmBs38/ezs9foIeFfGX6Jdm070@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9kiOt/+ap2SqU9kbltNbM5evPygscDl/H/ZeRrbUmSZbzGR5cM
 L2/uAE8JDwYZgeK0fGPzZlRV+SEkLR5Q+IPhkQEhgKWYrYtm+SwDemPKKth/Wk78/c5Xf/Ad8KY
 KVceC9EPwGp/1UXAuLjyzCmgzOAQ8+4Q=
X-Gm-Gg: AZFdTZfPmZehSaRW0hApT3FaGH2VN03FRgjG9AFh1TuA4TmAS+fshqsZ3Rq5og643m3
 FoZB4jbI+WQwRI6flgX7KiH02y9OhT9lmF5gQYlM5mWles6/DEzqZfE4sIXIDGEsGH7IFXj7KOE
 oZLE4DD5U4cWs1d6x7B64sJlEN4RDWJKQN2YbcKjSrMes2uh9FICg4yAHwhV27iF16NLc55sZwJ
 kjtGei7SJyvKFrAYaxzJTH3QhrZXc7bZT5GMy8Yu4cprX5a2FmQ7qb1ASfq5pEAMoQTRfAAABnF
 EglZx8jPGVGGmrn1OlcZevXf6CAavOHgRFeO67yZSZOW/TCf9cH3jTVcjocuyFJBisUVROKTNrt
 reDsXXLL1S96w5G0gJi+UO1dO8uZD2U1C2NLyuuOGE3ph6Q==
X-Received: by 2002:a05:6a20:c992:b0:3f9:a6b6:e16f with SMTP id
 adf61e73a8af0-4014d15a281mr44410831637.65.1796260238268; Wed, 02 Dec 2026
 17:10:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203010749.21924-1-pavee.zheng@gmail.com>
In-Reply-To: <20261203010749.21924-1-pavee.zheng@gmail.com>
From: Pavee <pavee.zheng@gmail.com>
Date: Thu, 3 Dec 2026 09:10:27 +0800
X-Gm-Features: Aa3M54rK11zgw9WwslT76Wnv1-1jne9NaSihv_XbZJ7BBnGIIxixL0uIw0OPdf0
Message-ID: <CA+razEO-ZKrKRJr38YiBRwWjh3jxEvAdMQZHXac8YvaKnARW6Q@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: fix kernel-doc warnings in amdgpu_dm.h
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 George Zhang <george.zhang@amd.com>, Wayne Lin <Wayne.Lin@amd.com>, 
 James Lin <pinglei.lin@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000006d1c2e0661b06d9a"
X-Mailman-Approved-At: Thu, 03 Dec 2026 14:04:01 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006d1c2e0661b06d9a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry for the accidental duplicate email. Please ignore this copy and refer
to the earlier thread.

Thanks,
Pavee

On Thu, Dec 3, 2026 at 9:07=E2=80=AFAM Pavee Zheng <pavee.zheng@gmail.com> =
wrote:

> Add the missing trailing colons to the inline kernel-doc member comments
> for @sw_counter_lock and @use_sw_vblank_counter in struct
> amdgpu_display_manager. Without the colons, kernel-doc fails to parse
> both member descriptions and emits four warnings when processing
> Documentation/gpu/amdgpu/display/display-manager.rst:
>
>   492: Incorrect use of kernel-doc format: * @sw_counter_lock
>   499: Incorrect use of kernel-doc format: * @use_sw_vblank_counter
>   809: struct member 'sw_counter_lock' not described in
>        'amdgpu_display_manager'
>   809: struct member 'use_sw_vblank_counter' not described in
>        'amdgpu_display_manager'
>
> Detected with tools/docs/kernel-doc and an AI coding assistant
> (Antigravity/Gemini), which was also used to check sibling files and
> draft this patch and commit message. Verified in a Linux container
> (Sphinx 9.0.4) with "make SPHINXDIRS=3Dgpu/amdgpu/display htmldocs"
> (4 warnings on amdgpu_dm.h before, 0 after; verified rendered HTML for
> both members), tools/docs/kernel-doc -none -internal -Wall -Werror, and
> scripts/checkpatch.pl --strict. Full-tree "make htmldocs" and kernel C
> compilation were not run.
>
> Fixes: e2c1e6c20106 ("drm/amd/display: Queue vblank control work to
> sleepable context")
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index ad7e7d1a5051..c34185641695 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -490,14 +490,14 @@ struct amdgpu_display_manager {
>         struct mutex dc_lock;
>
>         /**
> -        * @sw_counter_lock
> +        * @sw_counter_lock:
>          *
>          * Guards sw_vblank counter.
>          */
>         spinlock_t sw_counter_lock;
>
>         /**
> -        * @use_sw_vblank_counter
> +        * @use_sw_vblank_counter:
>          *
>          * use sw vblank counter instead of hw vblank counter. Can only b=
e
> set
>          * under dc_lock and sw_counter_lock.
> --
> 2.54.0 (Apple Git-157)
>
>

--0000000000006d1c2e0661b06d9a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Sorry for the accidental duplicate email. Please ignore th=
is copy and refer to the earlier thread.<div><br>Thanks,<br>Pavee</div></di=
v><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Thu, Dec 3, 2026 at 9:07=E2=80=AFAM Pavee Zheng &lt;<a=
 href=3D"mailto:pavee.zheng@gmail.com">pavee.zheng@gmail.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Add the missing=
 trailing colons to the inline kernel-doc member comments<br>
for @sw_counter_lock and @use_sw_vblank_counter in struct<br>
amdgpu_display_manager. Without the colons, kernel-doc fails to parse<br>
both member descriptions and emits four warnings when processing<br>
Documentation/gpu/amdgpu/display/display-manager.rst:<br>
<br>
=C2=A0 492: Incorrect use of kernel-doc format: * @sw_counter_lock<br>
=C2=A0 499: Incorrect use of kernel-doc format: * @use_sw_vblank_counter<br=
>
=C2=A0 809: struct member &#39;sw_counter_lock&#39; not described in<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;amdgpu_display_manager&#39;<br>
=C2=A0 809: struct member &#39;use_sw_vblank_counter&#39; not described in<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;amdgpu_display_manager&#39;<br>
<br>
Detected with tools/docs/kernel-doc and an AI coding assistant<br>
(Antigravity/Gemini), which was also used to check sibling files and<br>
draft this patch and commit message. Verified in a Linux container<br>
(Sphinx 9.0.4) with &quot;make SPHINXDIRS=3Dgpu/amdgpu/display htmldocs&quo=
t;<br>
(4 warnings on amdgpu_dm.h before, 0 after; verified rendered HTML for<br>
both members), tools/docs/kernel-doc -none -internal -Wall -Werror, and<br>
scripts/<a href=3D"http://checkpatch.pl" rel=3D"noreferrer" target=3D"_blan=
k">checkpatch.pl</a> --strict. Full-tree &quot;make htmldocs&quot; and kern=
el C<br>
compilation were not run.<br>
<br>
Fixes: e2c1e6c20106 (&quot;drm/amd/display: Queue vblank control work to sl=
eepable context&quot;)<br>
Signed-off-by: Pavee Zheng &lt;<a href=3D"mailto:pavee.zheng@gmail.com" tar=
get=3D"_blank">pavee.zheng@gmail.com</a>&gt;<br>
---<br>
=C2=A0drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h | 4 ++--<br>
=C2=A01 file changed, 2 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gp=
u/drm/amd/display/amdgpu_dm/amdgpu_dm.h<br>
index ad7e7d1a5051..c34185641695 100644<br>
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h<br>
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h<br>
@@ -490,14 +490,14 @@ struct amdgpu_display_manager {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct mutex dc_lock;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /**<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 * @sw_counter_lock<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * @sw_counter_lock:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Guards sw_vblank counter.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 spinlock_t sw_counter_lock;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /**<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 * @use_sw_vblank_counter<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * @use_sw_vblank_counter:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* use sw vblank counter instead of hw vbl=
ank counter. Can only be set<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* under dc_lock and sw_counter_lock.<br>
-- <br>
2.54.0 (Apple Git-157)<br>
<br>
</blockquote></div>

--0000000000006d1c2e0661b06d9a--
