Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC65606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 12:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFkPlRZa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A471210E792;
	Tue, 29 Dec 2026 12:54:44 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 117E410E792
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 12:54:38 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso58219795e9.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 04:54:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548876; cv=none;
 d=google.com; s=arc-20260327;
 b=KyQdEozxd3xQRyLe+3nSCi2mZj5xzK39r/+cbu/Qnj3uIjFE2jVfe0FsLJwtlEqer0
 sNpUprz3BM6YqNH2ujdMFQM7m8PjTKbBglzlH9f1D7Ny9af3PUafU7qbjIb7HXSOjTQ0
 xAHOCvHkzYFN+2tN3ghUg3E+tw0CK3gBcFviQUUaakgrOiQT7YpLAkE1kIn7KiTF5jQT
 ccaDie67HzIVFaK/QqVX0UeSYUdFjsliFZF8m531BwsWEoB+ohc73C76e7tO2bezW0Fq
 kX+dZR/M2u4HVOHVwmUbPKzNP3EG5i0YdcJmzgXW0S9QqXlvupVUDTD4KJs8OrRimBQy
 LyTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
 fh=gcgiPxL8ZTQ4h7it06UzYPu9Iy4zrGoVImuEvhRWMIA=;
 b=ZfUTgDTpW5Sf0628PEv/i4rZD7IyC29eMbaq4D5HQSW3OcHZzwEzEdOPAkVzBP8x8l
 sDDOQ1N56KlgrxU5vfVXXdf2dsyw3bCBSl6QCOSVhFXyzWLbyB5SouuoRrTbl9V29x8k
 Lj3z4E2/qwaiYkZDYfyCQdk77KZg5SXTDQm2xpJafiL5LGKgSmJTxnhw8vYWARtv5Sjr
 7Udxyz3LdLFwM2n7qBMrN8eXferxyDcyNo+hyZnUFqkXu1lSsB5ssoqjTLjq5jtzj9qK
 wMRTQai1yzgWxesIvBndnCQE3rTaO+Lsc47r2lrMZ9hNozWNp0EhqN8co8qs+9LsIKUB
 NMZw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548876; x=1799153676; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
 b=QFkPlRZayD+phMI1FH4ua59gA2b9uFbrpkCgZhyi786LmcePgzUTop6Ui1/oHR1cyW
 unwsKXlj3+FbNR5mJgqJDMYAosit74nsbF6AozvP4+71puvbDejYxg4RuSGTrJP3abh5
 htyJu2eyJYm1k+TnIWzT8Ha6aHNT7sttQhT8Tbwh6OepZvKTmNL3cJ0bZxNq5CbolDiQ
 q8uJeuQpOBGMd4McphwCSG6dt9xUggCdguSeNUBNkN/uuKzkhV+UEei5e5gDOgBWRtw2
 OtUnVZHbwSg4P6c9zO4HOkujlX7oZGYqVO/u8a7pFiCVkVTwnucvr7CGWbM9FjRqR0tS
 3+VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548876; x=1799153676;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KFT8t0y/8cAFn73DYlYpZwowLvjugUOqCFtJsWfVnlo=;
 b=bzzaAdXSBpQBqCEIu7jtEupoPJiupu5qHp3G3tgNCBD0pZuC0uHdBS+JSNtIxsEIaP
 nzvOdh+Jb2tiPzUeqAK9TkoKjvHY6CglkIRvRHuLiyLjMOWmB3UonFCWwBwrZExVsdK+
 336d3IYCUaoYFMUvtDzK2xpnT0R2r/Y4bNA1FhM0v4LYLwVQPxEyWClqh66a+6bvpsX3
 yvYNvGVg2htDDLX9YAtUUGlMFuliaOXaspQg20EqKgohy3Tnsrymhc6MJDSnGRUv/Ezj
 YNBjhECGp1dbK6KWUAy8eregLN+gCU1+4k7VYR7XG0AYgmabyieDAkPmTat97yxLIrWy
 LmwA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJmxsclPMG9Mkji2qzUNlC2/Wx7rGl1vazk2nZM54j8J1zUZQ1sxG6ajeJ53YbxvgCbATL6FOz@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG+i3NoIErs3RycQgGCVP55GWn2hua1G3/1QzlCkESiAEYqVBm7
 /AHziVQM242aLXz/RRBin1sGIFoHHNDflJonhmG1iBk/Nji577sF8NhsJ3j9KhtTrbyhxV5S7lS
 uNgyA8uG7RoEr4PuyR2qscvYuVp/4xSlRpuJd
X-Gm-Gg: AZFdTZezUbq06jbgn0uHqBa+5f4z7v7dTQvGTCR4ME0ZFpEqjB142NhsFynCKNvi17i
 LmyuKZNB/g2UsEgL0eOJCH9b9wm0Ctf/YXy6c4QqqFRoxwqEHXUirbP4HJBxGNkzWrqEez4Mj6i
 Ca4oHUtJeTAO9bGB5CNrTiruGmYKYZDqM0IkhUpKlouQovxGpUs+cBvSg4MYz5pPJ9q7h3xHUkh
 rdk/SY/H6fAo5cbLWkhTLQdiVQ6Rp+j+GrZoA0nhUnW9SdgsJ/gEBw3/Ocb550RGwYw4yEZS8/o
 dYGZZgUrQUgy/i2JDEbmT+Frmc8jPqZK6LQU4k4rSEka0F2SfNq1qiV2bh1S4t96wu6EXqIzWGL
 uJIOdZlE1a99kG5JRWYES2gNCJpMMaJbTbAaQdCZFAVNc06FKtcvPgHc1dQ55rC52Pt7BmKZvWD
 gpfNMVNEj8gzUundE=
X-Received: by 2002:a05:600c:e554:b0:4bd:b2e4:9896 with SMTP id
 5b1f17b1804b1-4bdcf85eba8mr315328465e9.3.1798548876426; Tue, 29 Dec 2026
 04:54:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
 <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
In-Reply-To: <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Tue, 29 Dec 2026 13:54:25 +0100
X-Gm-Features: Aa3M54rxLeJmdawuyfHkvtyZ1L8-J5Ky8lNefrzM43-r7uvkTMqxiwJChC1Htcc
Message-ID: <CADpv5=26Hx=XU20n79o2ABtzLQ6SfC-T9OQ--EibFV52MH_qOg@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can you give more details why? As far as I remember, retry faults used
> to be enabled by default on GFX12.1 a while ago. They seem to be
> working fine on GFX12.0 at least, so I'm very surprised to hear they
> are broken on 12.1.

You're right, it used to be on, so "always" was wrong. What I had in
mind is f16f5f0ca1d5 ("drm/amdgpu: Disable XNACK retry on GFX12.1") from
7.4-rc5, which forces noretry=1 on GC 12.1.0. Its commit message just
says it "cannot be properly supported", nothing more.

> Unfortunately the bot can't reply to your response.

Right, so I went ahead with the v2 I offered there. It drops the system
bit for doorbells too, so the entry looks like a cleared one:
https://lore.kernel.org/all/20261229124042.63203-1-gyula.sbk@gmail.com/
