Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A178606A325
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4v/G73J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3115510E9CD;
	Tue,  1 Dec 2026 14:59:01 +0000 (UTC)
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com
 [209.85.167.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6ED4910F980
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 14:58:55 +0000 (UTC)
Received: by mail-oi1-f178.google.com with SMTP id
 5614622812f47-4c1ff2eabc0so389278b6e.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 06:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137134; cv=none;
 d=google.com; s=arc-20260327;
 b=BwK9AgPZOwFk+wmVgrFaqfcQ2FBsk7+bR5LdTSXGaQ4S5IRml3okgJVvTz2z6UC2fX
 Cexv7xfmIFWFS60K6XmIdBcynD1Pnf5AbagrAcYjCYVwS9gAOJUT/bwTo0xd04GGuahZ
 TgaiA4jBf8zl0YSSocu70DXzM/qaYVmFZYTPGes6DJYz1eYCX2q4Ugqy8lPNG4SPfgp6
 5uzKfJoQcZp/vdKLs3m+kOzUvm92i8VlaDR/jB1IKoSwHJ35BJodTuy2nEpNVz65Czn7
 hUyD83JoEAui9OG8ulBIA7e3u2M3oaE7eSGpoWVoRgPLk0Ne0v2YW0aRRGtjr2nqDixI
 iQQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
 fh=wHlACwERoxJNBYbqLEDTOhaFlfwqWJ0smVxOlCdZsV4=;
 b=hKow4b7cEsZ0rv1QStZsKhJZpI+OAlFyP1ZGyBbRPXrE0lJq04yKBGckMn0Vn+Enp7
 MCcP/3uiri1WgxaJ4SiF8jLIAp6gzPm8pGFm+uwZ12685C1VUveAkdXT1gIqmp9/mT8c
 zZh2n4vkuPn5E+QRoKGoX2Fnm6tO35HQaK5OFUx729Vn83NqGljYpZu67QDPJkvRldJl
 yrBSpJsqIecej7YRDonOuMagAKWYVCRg65vFrzXHZd5RnF4H/nnXb8rcTLSJ23WUWS06
 TiIhLaC+v20oZFy7c/9ihoYzh6s2gn5QsKMlrJMgL0ED0bCMsuAK66yvPOqAwnpa4A41
 xSog==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137134; x=1796741934; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
 b=U4v/G73J+fX55wA4arH1vhbTWCtlyNUWYO7577CD4UELQn5jA8KMMIwpLkVCMlkdUh
 Kk51wx87+y0z1JF8a4vdyEmcRZI9yvvAuIX9HXyE7N/VfsWt/lZhsLvUreOQSWyNxOM5
 mmh+ivMqml0xXgn0gYOeOytVN/5ODltw0CbrJuvFlDa1sDVyAvp4DMrW8DhXYCcWvYQL
 Gkn9OxDYR1zUrm+IEJqdP3Ng0o/4DtBpRr9GmHXRdPjN64MQTOlxIqYNHjSWW/6vLzKR
 QKQqQga2q1BmxR8jz2Mmh6S6yFG3XFf7ame7IhKP1cXb2t+BxGr42Xgs47+EpVyCh6ye
 6pbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137134; x=1796741934;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
 b=FSgWxB9beyE3CCq2Y0gxoQDh1BEO8B7KIeF1OUkDmcsTP0xqjRtCWK72S3bVU8MWir
 MapfCJ5wSNlei6KBxG24xN1BCvx4bl9KJR3u1nyih9p4UVqJwYZDbJtHEba6KJWhyBRR
 aqcgwyar2ImznroXTz7RQU/k+Eh8Z//Gxc13EYWSuy4CiX3HFxJTnNo9hBKuFG82+wHY
 cD2zG6tOV0HgrjfHwZjsSPxSCq+ZawNFUCys3I8vkjHRegayNHnK+00s6P8bjJxd5Flk
 opTzo9RUnC7Tul2QOe6S3/LBM2qXS7zM0ZvqtYTpGaLlXBQN0QTREzNs4zezuUR505RD
 rlYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHEbXMWQxfo6LY8Dfdfqh63UDnVSh5kbKOLzsf0jLA0Fwb6lSXAEBY2fh84FuYnS6tnqsIv7JmF@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+8jE8mm269gmW2WLQAnF2Uca4dbvN/7J5X2x5jhO8DlklLvrk+
 ojV5tUJ/RidHe7p7hrLW5Y5IL3JfLaojpYsuP3Lbp1A+dZICk5L677YrJ/D0pVqR4EutOBhpsPE
 XA9VCTma11B4V+tBoaWxTovS9xkiYL90=
X-Gm-Gg: AZFdTZciEkdQwPOOoZy864bjauWPaapXzWq8ASmOfll/IoM3TKpzct2s6e58RKvt3MQ
 M1iFV4VrN3DoWO9H4eb+CbYi/XDG0H0mWbSPiF6vrkBOwYFurLI9xKi+SuMeEu0FaKvAHDXCACv
 isWAq/MOPAI6nU9mmkbrMGx25bsHPFWFEV9jKpXROLL232QGtYjUdj7cZ+2tDaDh5sJgGKiyE6Q
 uuJ56TrhTX/PiKNXgu2HoOSfyykhQ2zYcnPG9mO/bRiwUSVy2JLEtqAg/w5QlH46080JZuL1Q2f
 HdDSukCi00/ZEJ5VpMnzRTEXbBTBKHGb8YiJ+piUh5U2vqfFFJvSJAmu395Z8FEQ5q5GK5gP8f4
 Fgpv3/crHLwCQPy08aMQkuJ8VMVuKHOHDiCZw1oMhjvP388BYuUJW6F2EDlSLxZhBoFW5L1zCfP
 XLgn9QwmrMyLhVFE0o9hl1jY8MTCD2Tsz18c4zGpf0xKNIKcQ2ykXS4Gr6Avw=
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id
 5614622812f47-57a0bb52760mr55855061b6e.6.1796137134559; Tue, 01 Dec 2026
 06:58:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
In-Reply-To: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:58:43 -0500
X-Gm-Features: Aa3M54oTGFHhYGnmbdn32p17EolkfhPYZitUrOCJjWXSVq0HRr6u0qsl2ABpLe8
Message-ID: <CADnq5_OGd9LyxfE8UGVVe3_5GsFiwT6yvXFWTKoAsfcm+uLu6Q@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: Document DM IRQ return values
To: Baran Tuna <barant@fastmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel-janitors@vger.kernel.org, 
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

Reviewed and applied.  Thanks!

On Tue, Dec 1, 2026 at 8:46=E2=80=AFAM Baran Tuna <barant@fastmail.com> wro=
te:
>
> Add Return sections for amdgpu_dm_irq_init() and
> amdgpu_dm_irq_handler() to address two kernel-doc warnings.
>
> The initializer returns -ENOMEM if either workqueue allocation
> fails and 0 on success. The handler returns 0 both after dispatching
> a valid interrupt and after logging and ignoring an invalid source.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>
> ---
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 5b4ff079cd55..067632ba5f70 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -387,6 +387,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_unregister_interrupt);
>   *
>   * The low context table requires special steps to initialize, since han=
dlers
>   * will be deferred to a workqueue. See &struct irq_list_head.
> + *
> + * Return: 0 on success or -ENOMEM if workqueue allocation fails.
>   */
>  int amdgpu_dm_irq_init(struct amdgpu_device *adev)
>  {
> @@ -719,6 +721,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_ack);
>   *
>   * Calls all registered high irq work immediately, and schedules work fo=
r low
>   * irq. The DM IRQ table is used to find the corresponding handlers.
> + *
> + * Return: 0 after processing a valid interrupt or ignoring an invalid I=
RQ source.
>   */
>  STATIC_IFN_KUNIT int amdgpu_dm_irq_handler(struct amdgpu_device *adev,
>                                  struct amdgpu_irq_src *source,
>
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> --
> 2.53.0
>
