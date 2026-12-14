Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12162606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 22:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNafzwXW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A335610ECD0;
	Mon, 14 Dec 2026 22:44:39 +0000 (UTC)
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com
 [209.85.161.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E160D10ECD0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 22:44:32 +0000 (UTC)
Received: by mail-oo1-f51.google.com with SMTP id
 006d021491bc7-71acd8968cdso20796eaf.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288272; cv=none;
 d=google.com; s=arc-20260327;
 b=TsDV5AaoMVcIlCucoIvwoOpOth33K9Ah2HYFpmPIn6G0t/cVpXiiOIUliypbA9sg17
 skVG6nTC0huJvAux88/BzyiGgW/KSCsklzPke2lsqB4WBuHx7858eJBhL40DdLi7X6cq
 8KilkO2cD+KZLy+tznVE3orrDWqvukCAIgSMlcMisU/vD7hfduSQmbma4d/GW0yoB/LS
 kL4naA9s/HgOxsK1hliJExVjBWVcUt8GPJ9EAzhOSv3hgPEyvn4uD5pJfvA6JRFc+cyM
 WWttVnityyOYIKeqWYbsDEq8lsJu7ZB/IXmyKzvvUn+YJoWiDVI3vX+bFZUhlKo0Lt54
 g0Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CyQ7nhIr3z7ZXlcYEp8dame0QZiCz3RVSMRzVB4rZmQ=;
 fh=CEUeixQ7/eVlnwUbcWSKXLfevlOCLifpSs5g9t+BFIg=;
 b=aodDvQF73KrohKC+6OD6/7WswoD48dfGR2u61/rhO8qTC79S0Qb0J5tP6VAwt5uUcI
 2dBlPPOQW59sxvw6u+/jhipIkfJaBVh0+dPNytRj4nMpVFChhbm/nhk1ksl0euowVvk7
 QR97mHRYQIVPkGPjeWKqQzC5kHPW4hH43ZUT1PzzcCUCLVCoiT07OgqvnhNwS5Hw4i0W
 ulhUpH2tf0f4hzRTGsius1piQFXnBvEZAoSpgi8j6hPofbHX/KG9XEZcduTOF5YUEYOC
 EW1m6mIWk8NSqdPjZb/jJesee6hbklxYDAxoUyOQGGjgXwg4K49S5jJmnfX3XHNsB7Tc
 MlJQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797288272; x=1797893072; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CyQ7nhIr3z7ZXlcYEp8dame0QZiCz3RVSMRzVB4rZmQ=;
 b=BNafzwXWzu0q2EXCAQoDzmfrNwfJDcJZJtrCrn1xfeMckuxhPX5jDFzyikX2vuRgV+
 uL37QnrMD6jjf2U64OAlggNm6QiXWjHMiLPpse6dudTlSgvvDtSQ1Iz3yRBmMgdnYftp
 tkJa+EJrBvyohUzgLZZ9z9ubQegY1wPgFoqbrAndi4iUn9V7D8LL40CxlODEo3Jr9diq
 HE1VVqczWZpJjHBAdzKMrRxkWoife5/0WZqBSI+9q2gliCOAQtEOCiRcZoLRN2zl9+7d
 QrTNGy+RDvvtOfAVajEogeXFkGSAZ4tY2Y5dfB50tiA6qztYxRFXfbfyHLUf8H0lluJo
 vU7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288272; x=1797893072;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CyQ7nhIr3z7ZXlcYEp8dame0QZiCz3RVSMRzVB4rZmQ=;
 b=YImLwQColzJDU6larFddxrB1MKCB8ZfUiyGoiWJHLy9guxcDepwKr8B6L164UYK5Rq
 PzQ51cI7L4/NOjRwxpXJNEPWsc3oYPyMbXS5kG6d9wrp8kXT5vOmPUp8YPJ4w+6Ms4LR
 AiS80bYiMP5wUSydsTGPOHDkYUeekVh4BZWNkk3zMWovVcT95pB+BTsFZyLVXd/QbGJH
 SJ36vXMQGwSUay7RI1s6vfokXWAW8DzxS4gU3jy+Qjsl2RiKTCg+aOC77cngFo5+lZIq
 ga4E70nT0jBbxa2E/RiA35VZTDPFMLkUIiMEorHX8+lhkh+HcN6yGBgdtUcjBS6lvPHb
 KRXg==
X-Gm-Message-State: APuU4Z+LuWqB6ADbu7OEQwJ2KbpuWBMgr3RBqPK5LM1JPaVg/2DZIIbT
 SmBXtn3oIG0J59e2Bzoo2OulPhFNWMioUo27HZL3I6oD04OnJfNOhs5bgQmPCHxXHTYENRzga4/
 6KblgXW+JlOpVHqAC1LlZ5gmMO/shJJg=
X-Gm-Gg: AZFdTZeRwlIoDG6CW8/fd06XKXPJkplmH+cRSn7H38m6BAhHCKRBTeUfOsihPsAhFLt
 5h4VyMHQ1XTJd/T9EqGbFpl8cDn9n/YuItRQ+Mb4DRDxdg8QSCSdpRNq+BPK9H0LqeWrjZYWlQE
 01XcmsO9TCH9lsxbMJwxr9X8CNASX4m+8l0Q35T7z50Q9CCFORcjaUD6Sx/0PeAGLQYxtAle7/3
 XClhzimwtbLLYlK31u/wiVFQrn9fkx0n/HyfCqHsMxzHSPQFW2CjsjMS+tHSsOwq3oljND3k7IF
 1S0otBuhILT+rMHMZ6JBOUwNqKGRCE7HKiQWpgGAKPb+kuhfFR1/rxK1tNb/SG9cR0602UNwbs0
 ZRSQW+LrcqXbtOL8AL8bFh8i3jAsRlr+oncCljBIYeeM8nMVYGWDtVvDIOt87mDoX2mqRrd7Ums
 4QCbnnqZi1y3pWl2zRww/+Sz9mhGmoCJpL43jSggxjopdSJEDtKesN2FjC3hg=
X-Received: by 2002:a05:6820:339a:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71c52a935a1mr12956843eaf.2.1797288271950; Mon, 14 Dec 2026
 14:44:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214202456.259178-1-michael.chen@amd.com>
In-Reply-To: <20261214202456.259178-1-michael.chen@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 17:44:20 -0500
X-Gm-Features: Aa3M54r_qT28aED7DZI672fimGA96eMM2JegdfLVR7lA72iZnX6-7uZ3mISm7-c
Message-ID: <CADnq5_OU5fmAEz_537xwXmGgdKVK6YtUz_RS=aa-pnxsOzo0rw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: send MES limit_single_process change on the
 scheduler pipe
To: Michael Chen <michael.chen@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Alex.Sierra@amd.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:31=E2=80=AFPM Michael Chen <michael.chen@amd.com>=
 wrote:
>
> MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
> AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
> limit_single_process.
>
> Signed-off-by: Michael Chen <michael.chen@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd=
/amdgpu/mes_v12_1.c
> index 54657c958dc5..a64dc96a01c8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c

Does mes_v12_0.c need a similar fix?

Alex

> @@ -660,6 +660,8 @@ static int mes_v12_1_misc_op(struct amdgpu_mes *mes,
>                         MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PR=
OCESS;
>                 misc_pkt.change_config.option.bits.limit_single_process =
=3D
>                         input->change_config.option.limit_single_process;
> +               /* The scheduler pipe is the one that enforces this. */
> +               pipe =3D AMDGPU_MES_SCHED_PIPE;
>                 break;
>         case MES_MISC_OP_SETUP_MES_DBGEXT:
>                 /* The log buffer attaches to the pipe that receives this=
 packet. */
> --
> 2.34.1
>
