Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1622606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 23:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmNJ8vYf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87BCA10E6DC;
	Wed,  2 Dec 2026 23:03:07 +0000 (UTC)
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com
 [209.85.167.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D1F010E6DC
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 23:03:02 +0000 (UTC)
Received: by mail-oi1-f171.google.com with SMTP id
 5614622812f47-571d5d06fd5so404070b6e.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 15:03:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796252581; cv=none;
 d=google.com; s=arc-20260327;
 b=Lv95qF8OHd2/AAdH/obVo8weFaGss+0ASDcp5GpLogcT6EPUVRilSAPbwrLTxQqD1T
 6yetcGt3KF8tCg+GzlsznGku+OeMUJ80JIfQ00bd/Q5yXhxvTWk2Czifgzuc8a1crz2B
 iD2IVqe4WFOqTp049h/T4OVAHvvUMrHbZsG8WV2qy8sbDe0ocez2iGNJl5eOFg8u2cjF
 gkbcxMk+RTusKkq+gRappOC86vPyF8sJK69iIHJPcLSAZ6m75dQSRv3UrK39oX1BIRrJ
 7pybkz1iOOm27CwI63WX6xlCUUX227thjv4AwPDwyufmjM/hsYF7QMtMFZClpOEFWnlN
 YGnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=y42PsCFgy2sR4ej1FIakq5ns+SY49Rvicqj6oZD9jUc=;
 fh=u6nr3Q20OHPrtCbMqwgzuE2o89CcSHXCNJIkzyAZesw=;
 b=TQ3E+NEJf1froRVO3szHvF6BP/MFoWMD0MUorqDbHMMFojlfuU4sKDMhXbldGFY1j4
 XRgBdzsLtcxyFZpP9TrHvIO5Kf4dao5tRGqO4XSmTn71LPHf6ccIIkT82qN7RpAkI9jj
 bqMpl4hcqGp3d9vEdRgmuFQgpuvPBOvpl6OjuriIfPqzyjOIoeUhkXz0x/oVlfQFI5oN
 zxs6Qy8iEUEhZNnuTE4Qq7kSJJ+Mx20g2FVjdnkM2eaUawTxDUN0f2FzCfgvDR5HNneP
 Jd5SERjo6DjlswuutVUTCTo/OZZkXCVCv73KGRND97E96Z3C2fCrljYchtzQWpW3jCer
 /BBA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796252581; x=1796857381; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=y42PsCFgy2sR4ej1FIakq5ns+SY49Rvicqj6oZD9jUc=;
 b=QmNJ8vYfJnmxLPqvAuk8sgFj1rpbS+DCtJNIbYLIkhxP6yz3hWQLhwL6iPtHhWfHPk
 yt+HHKkiORCPZpMaHT7Laqn847mTVcpaOCaxZMrYlevoEpHRzCAaYMmK3cJamxJeStnT
 KhrLzUuQnlckdd69b5KTVodgYyge/A9CWqFPCoLCZu227ZScC/qnpy7SrvyY/bbesS0G
 TRf0KSOcKjDsBuqSX9b1n0uIYIZWtXY6uM0JubRn5WtTvvpxgyRGRkjfXKWs1arsutOz
 7XpDQ0v0cg0G5H8hl9Fc5lws/oPAJHqZihxg0JUijcBGPUWvXFQ2Ne6GdvYkHU8OI4aE
 cleQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252581; x=1796857381;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y42PsCFgy2sR4ej1FIakq5ns+SY49Rvicqj6oZD9jUc=;
 b=oIWIburexR2t9pHYf6Z9keZDjxZbQIRbsYMuIUqx2eZQIzxHDMh9/7fYAP4VK1G3qI
 f9d9ApbEav22C7tW8cuDrJyl5hzoGM5P1f0dgLg8EStCN3cqf/mbvP/iOscy9i67+6I7
 xf0mbWf4dFMBem7cscbG0+nSt0FpN+Kln1UpED+CZvBLNS9iCvMbEw7Knzc3pMpb2+03
 tvX5nbLL7SvtezsBISiuF/zOpmmscgZcaK9ImDnRMbq9DbgrxtZbmcIpQioUGtD+ji/f
 2g4ONzQ3RwhU4PutkYtEAyz5adWDSo48WsMuKu7GUDp5F1JNRiLyjoKoM09KTXwq00Bd
 As1g==
X-Forwarded-Encrypted: i=1;
 AL+hErGlnA8DOjATbQlW1W+PNEI30EqLfsB1MFmyvDm2tvhIn9g13/6XJLK/lwHsJb0Wiz0S/cvzxfua@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8LW7NqnslGyxZrx2kbFDSWKObbxiWNlYDj3hMC8lzqZdpgvoO1
 y5DgTUmApnUYxF5tOg7d+GZxecQ8yZJYUjf4G5X0/Ui1tk/BGFB42VlLGzdpetzw4FjziejB9jX
 fGNgNmPkADn7h1ytyfXSt6vflh5hHVZU=
X-Gm-Gg: AZFdTZc4pKhyV3t3/EDdrEGHAFfdpfPYaFf5djAFzxb6xwI6KSFWS8iXGPX8VfQWs3h
 UZpkFT+gk+05NOXyxKvVWAHr8roJMGt6fHzXRKNp8ShYPJXmM1PGMsajSFYLIY6mLRo0s+ke9En
 PUAnc/T8crdmRTrlgJFYBwPxxV9eQ51JYSIvv3ABCAsQw0ycS6Y74Z9It4ZCm/Jkk6u0lylv9gJ
 zCvNspU1Mk3qEXiVPP8pVVD6o7xs+PgTMfwnXYxCE+moosSgQq1O55ecIVjM33TB5zbrJlichVK
 fnKl6HLlxoRE5MEPsDNPJqbRkU6e7jp6l1yJwzErMAEQUZFi1gl630qOjQtp+eOATXe/l9Qx4vX
 Q8YMQBXHpUl5RyHs40ooH+MNxSBlqr6Qf7ouEjG0r63e9DMD9KAYelwzMFQS+vmBeQR9xRdtkEd
 0xEI7+hBEFq3doHpTfSJMe16tVJOzrVwCagmtuF2MVjgmI4eY86jonnHhiEqs=
X-Received: by 2002:a05:6808:1991:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57f059ad77cmr1539756b6e.3.1796252581103; Wed, 02 Dec 2026
 15:03:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
 <20261202155137.1102730-9-alexander.deucher@amd.com>
 <CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2@CH1PPF2C6B99E0C.namprd12.prod.outlook.com>
In-Reply-To: <CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2@CH1PPF2C6B99E0C.namprd12.prod.outlook.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 2 Dec 2026 18:02:49 -0500
X-Gm-Features: Aa3M54oDZavml8lnwDy4nkS8upc2Aw65rbIiWsr7KWx1fR8OD5WXb81S-Orkowg
Message-ID: <CADnq5_OTE8sF9cCnuZVH_YrpRcqha6CF_ORgitB_1m-uoZBkZw@mail.gmail.com>
Subject: Re: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
To: "Mohan Marimuthu, Yogesh" <Yogesh.Mohanmarimuthu@amd.com>
Cc: "Deucher, Alexander" <Alexander.Deucher@amd.com>, 
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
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

On Wed, Dec 2, 2026 at 11:26=E2=80=AFAM Mohan Marimuthu, Yogesh
<Yogesh.Mohanmarimuthu@amd.com> wrote:
>
> Public
>
>
> This patch is Acked-by: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd=
.com>

Do you have a link to the mesa MRs which use these?

Alex

>
> ________________________________
> From: Alex Deucher <alexander.deucher@amd.com>
> Sent: Wednesday, December 2, 2026 9:21 PM
> To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Mohan Marimuthu, Yoge=
sh <Yogesh.Mohanmarimuthu@amd.com>
> Subject: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
>
> Queues in a gang will schedule together.
>
> v2: leader/follower rename
>
> Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>  include/uapi/drm/amdgpu_drm.h | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.=
h
> index 2379618f5df1f..b805b05e9e45e 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -340,6 +340,7 @@ union drm_amdgpu_ctx {
>  /* user queue IOCTL operations */
>  #define AMDGPU_USERQ_OP_CREATE  1
>  #define AMDGPU_USERQ_OP_FREE    2
> +#define AMDGPU_USERQ_OP_CREATE_GANG    3
>
>  /* queue priority levels */
>  /* low < normal low < normal high < high */
> @@ -422,6 +423,15 @@ struct drm_amdgpu_userq_in {
>          __u64 mqd_size;
>  };
>
> +struct drm_amdgpu_userq_in_create_gang {
> +       /** AMDGPU_USERQ_OP_* */
> +       __u32   op;
> +       __u32   pad;
> +       /** Queue ids passed for operation USERQ_OP_CREATE_GANG */
> +       __u32   leader_queue_id;
> +       __u32   follower_queue_id;
> +};
> +
>  /* The structure to carry output of userqueue ops */
>  struct drm_amdgpu_userq_out {
>          /**
> @@ -435,6 +445,7 @@ struct drm_amdgpu_userq_out {
>
>  union drm_amdgpu_userq {
>          struct drm_amdgpu_userq_in in;
> +       struct drm_amdgpu_userq_in_create_gang in_cg;
>          struct drm_amdgpu_userq_out out;
>  };
>
> --
> 2.56.1
>
