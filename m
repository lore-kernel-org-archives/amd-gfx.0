Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE46606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 21:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOJ+ab7a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97649112C64;
	Thu,  3 Dec 2026 21:28:57 +0000 (UTC)
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com
 [209.85.210.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74F6C112C5E
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 21:28:45 +0000 (UTC)
Received: by mail-ot1-f46.google.com with SMTP id
 46e09a7af769-7f421638271so30180a34.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 13:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796333324; cv=none;
 d=google.com; s=arc-20260327;
 b=dyIAbapj3v3T3c7X2z3O8CbOjnOa2Q688zZsccAlHa4cJc03w67vU/1w277JM5wq4q
 Ej7Wu7VZOREfcPTeQJj63fR0SyJ4Zx/zAw3NaLEBmPL+5T1uE52/ozzblp+dc8FbLZqb
 vl7YNzlrSF4gwFHt6dO4JLG059B8ztbAKpFEAJ/65RAHqHKc0+bxcLznrN0ZcpHnYBTI
 7IVG8PcVDnUwlaLkLKmZ7ErdUJVJi1CK6qZVEHQnhsWx7iTC52yUrwHI8aathXP3m88u
 tsa8MxSgKrrij5UY5j9fZX0WHQgJHQ7YxQ+EX0gBfN9SGk1lE5SmNvgeNs9kEYZwYMBA
 16Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vMrMwaHXg+aT/296reuDXsA26HpNELEz2im5cpoUCu4=;
 fh=LwndLMNirMjZH5cxmuHYHE8cK/EeFQHikA2ipOOus2I=;
 b=SR0ZqRYqgSWrhVF4dpihyKAMBgt/i5QngfTMdcDe0F36QxAw/4FBc0SILrmtTvLARO
 YfdSMAoBuUJZDfQd2y2VedpZMM65cbJZszByjB8EM/r+eqxGqollaXbqt71L5OJL4S+k
 yFiz6HcP4+zNxxAXaF06AcnhkulDw5WrmarAxTULIHByvG+Z1CY5OBMsfk+MEGY8J9n6
 EOTUi1ztfmIu6nP4WPIlUMCGc28NexyDyBvMNBr2AcFurd9+9EMDnWlJkFrUMUtZMawq
 JO1LwiDZ5OatWXG745i16n7FkF+IQ4xscSy6QkK1SK8VTp1VizDdZ43qpVwmJcOgtsLD
 ling==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796333324; x=1796938124; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vMrMwaHXg+aT/296reuDXsA26HpNELEz2im5cpoUCu4=;
 b=vOJ+ab7a2KLbWXd2000g+AK4MyFsztFnPH4/ktkiRFE1iwCqtpVEoeuPzjUohC4bKt
 vSKVTo8snVPV4ojdoifN0qycugU73wkvQ0TFzHz0E9jO6O/dwgbrax+phQGPDROy9Rt2
 w3fw7aglE9ZoKikGxFo5BEhuf6i4KdBfXVkt1YO7EdIUQsgjf6Hp2rIFRgijRYZ00o+j
 Jty5AcNGSwYu+b3tfRKCxT77HFjoju7JxOxRKAkae6JrZXoBGGFaz1qNQr1VZbiPWPVo
 aZRWz2562JxzVGpobEulpPVMBpHpjomdKLZHhakHNhrjypeRSBkYqb9p+OL4V6LwGdH4
 O6Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333324; x=1796938124;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vMrMwaHXg+aT/296reuDXsA26HpNELEz2im5cpoUCu4=;
 b=cBDWSjOZw5TRjR6revV38zYfNcfIw+4eIqoT9tYsneKBHTeEkVpQufR3VCVV0inhi1
 5OeJpjlyk0NR/h26x35hZvMIu94/aRqIYVtUKL5FjoR9Hg9B9jkzpOcNw/RRCoz8kFhl
 puUE9+fz/cJ1UzAsJUYZXQlEoholDGOIgT+f/7ZP+0zYEENoxdXe78S43w7LC+xvzHO/
 g6TqFUPhY1wBOc1nU7fIBeriaeM/3p+KanrX2cvRHSjzCRwSHMZgj+ePWCB3kPUOIOJC
 pYxl6huxSdAiMWC0M5+FE8Hy6b5rBWMBYLmVSALczvcMoPWOLoCoVM7zt/g1Ide5H4FY
 6Csw==
X-Forwarded-Encrypted: i=1;
 AL+hErGuwVTM3+xs2keP2/bXNqZW9N0jsl8mqxPV3amuUdACllkkFuYECNBr/LFoWUXwQeanWIRG6peb@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/F53F1nJHhF1KpegCeONOglYpH8ZdplO2F2QPpZSdCiLjc24fm
 ilqgUZ/DiGP1z48G1RF/mmzc65eLxkrUOygY2umS3b1Plijp9Vp2L9AxHqPMCOzKA5Gjv7E4V5k
 TX5Mu/YQ+cGJzAdaHc37usqH/YbDEO30=
X-Gm-Gg: AZFdTZf/fAHfcaI/GF96rY/MePIQ9J00HOZ/D6zhtyDA/OUlnFrcqmM/O0JtCwK6lTn
 BnVGHLmS8MqSTIc9MQrdR1GlzJyKaxRToaH3BsgRNOWp3DgRW8zU5IwawjEvvYvKrfJUaxOuxDo
 KKCkK0zCCJAbU2UIGZggfli/jT9vHAXPADu4QyxH0LeuNPBnT2NcHLRmD9WQoXIL9+8DYYJi2m9
 0VuPD5eEkY0o800y7mf2sIFXVehAXrxd0MbZltKijMj3pQXphjeNJWtY4jYr8fj0cvprmdnDkNO
 +Gn5x/TxMWvvatuauirQPB4NSjRK5BshzjYYAl3IURaWREuP86olNdfC7uFcHms7iltpEP91VeT
 l5cuYGyf+Izu5eHcdwlKiz1I8x9T29PDZuHutG5K/rrXyFVfYadrRRfFeiNCjTPvTbF6oRnyb2F
 d+I3t+7z3THqYIz4dM9SsAPXmc7TKuUsFajtH4cCqd9HWfrH/igVnwc0Jq8eY=
X-Received: by 2002:a05:6830:388a:b0:805:98ae:2160 with SMTP id
 46e09a7af769-863f8985d53mr129015a34.2.1796333324608; Thu, 03 Dec 2026
 13:28:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203010347.19707-1-pavee.zheng@gmail.com>
In-Reply-To: <20261203010347.19707-1-pavee.zheng@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:28:33 -0500
X-Gm-Features: Aa3M54pheCXNnxnKdNrvy6eq2pS12Z-MrNIdx5By4iJ0lUloytaQTdAgkHiCMWs
Message-ID: <CADnq5_P88HoshOfEu02SyAzn2r5ktwf+9se+pcqcHpigdRubTw@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: fix kernel-doc warnings in amdgpu_dm.h
To: Pavee Zheng <pavee.zheng@gmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 George Zhang <george.zhang@amd.com>, 
 Wayne Lin <Wayne.Lin@amd.com>, James Lin <pinglei.lin@amd.com>,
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 9:11=E2=80=AFAM Pavee Zheng <pavee.zheng@gmail.com> =
wrote:
>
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
> Fixes: e2c1e6c20106 ("drm/amd/display: Queue vblank control work to sleep=
able context")
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Acked and applied.  Thanks!

Alex

> ---
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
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
e set
>          * under dc_lock and sw_counter_lock.
> --
> 2.54.0 (Apple Git-157)
>
