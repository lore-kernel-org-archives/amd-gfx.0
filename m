Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39937606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=FUt9E0bm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBA1610F389;
	Fri, 25 Dec 2026 09:34:36 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3F1510E6FA
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 16:12:25 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b589050416so1850703c88.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:12:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798042345; cv=none;
 d=google.com; s=arc-20260327;
 b=QVC4BdSB+XVrlvRr2Aqj6NFuja1MAQNboQgHOueQPocXm0u5BrXs2bFNmCfJIRN/Xb
 489f5Ufpi8HRSGQvMOdO4YwTy5GCpHKRckwcvdLRQmT325WNciAddGrdH9F6p9X+s4Ia
 TNevUnLZ2j4uDH9pEIO0azq1Dp+niXTiQqnyeJnp5hCW04kOAOSLe+5WlZVs7+R38u7V
 9s1PDetJRS+QKCLWMkgdtZJ0ywgxzHwG+IFHYI1/oj3US8VpEwRm0T4hnfClErtC3wX3
 btXKKTyt6Q51zThxVMsGnlJQWC7ZJlKK9bUNKwwHGNsW/wCSxze4aJ90GGklojFkgP1b
 vRbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
 fh=Srw6CyOJEdWWWJnguWXJALcTw++WcWKkxRG6bYuuGRI=;
 b=EOXLrYGNxeEw2MPuL8ybwoKFHuDK6k1eXhFgitT1w9BIzx9OAsND1jlFthNbnTEsNL
 qyuX9sb8E/ExT2kkvgecAULCbCjRwg3QKc+rZk8c5tIYZ+CIxnPzLVuj+WRZ0TsXa2Yj
 ZQ44mVJl7/eS/NGc0yN9bmyDUEeEefyuPOXU0Lyoz+lH8zHqoBxReQyk4PLi1RPghu/N
 tx9i5xyLE50ttI0te2VjnS3TUg0QJQNnDpEMgBByc6BpfiflGDQ4OrOU1Ctg4mi+KNl2
 CfiwyFOizZaLEGbgw3YIHujCk4jEGGaYzF4D80v/BL4ed6WesoQcRdt/t8QcRCwM35ue
 PQeA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=0x0f.com; s=google; t=1798042345; x=1798647145; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
 b=FUt9E0bmwLW8lwkIxmb+teEuS7slz2h64daMX35irNHahineQA6fuhLG8j5gZU920n
 x1w5ApuJFXmxphLSvac1T5Kyas1EympcABxqoCNa2FPoHdqje+Cd7pYpgSv5dRwSov5U
 jx58G684UZksfXA/DPAhbk2BV/xiSiH/KnBKg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798042345; x=1798647145;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
 b=Tyd+I/4viCQtQNdzIny40ue/IB5HLEkxDuCNQH3ikRFsn1pvjURTJbcvcP0a7j04AO
 GPvTl1SkC8lRlAfqDFbVAG3l2pGbrHiN01cZGqvOKw1QvcxfcjxQruq0MBV0fvIPK5Ju
 2opPnBdkoU5KjbqEbrvtnw3hhmZv2E47HT3lcd8JgZE1lMvThd5JJAv1zuWAxrLo92W4
 oQ5vQjjUqheMCk2J22onIlioOgSX1qoQiUxxDgZbWUKWs4En/rjHqGSl7qEelwGUfmmA
 jLCIc8eoGqkT4p+k/bNAMDkzxw3OCoTPyRkZ/9+OEa7AmR6DUmnUstHhxyUvdzc7KRAT
 Je9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFs9DS9a5bidkRiCybk/YGKqbu9KVXHFDATkuxoz9w3xe8XC2xO8bd51H/u71WsNMZqYqNJmuOr@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH2xDV11I3gJPvBvEH7FU2kS0w5Omm1iwwErqFz3ptPce0p+BjK
 QNjrG+9Hj98dm3Rqoj2Gxjx2awrKaQHT+7VLbnYfyUuEyKFnbggsaYMJggj/7M14eN8dpRD2AgT
 dmOVCLtztE4mceC8uKgE8iHMGXC2gqga6GK3vW3zVMA==
X-Gm-Gg: AZFdTZeDttizjGBTNEs9gTYhwCu2z4/kpLAlDl11gzTKIVG0G2QgyCXltat6qQOq4eV
 TX9K6NSQOuwHVt+K5Z8dm5WTToZKgzdFuS5lKNRr/txlGPZcwt7kcC8qZk3bbVH4tJOaDeG8KyZ
 lFClCdz9kOGAZcuM2GyJtFKDtV4qyI2l8lVpMLA+FyRg4AniQsQ2/wzU1S4ShOZZsBCMDNSR+xg
 /tkdzi4BMEuQuvz4cblvrBigOIvjCAXe18WEIwyE+H/PFCXbJIRerC18rgUVtqKRxx/p9eJ2HNc
 R1JAv8jjJeXwUyrbPjBoTD6Dimry2ZeM16nzejQjmB9Ko99zWRhPh153gjuWDnnCMB89Uy1r8AP
 RkaVwZpl4pdD/bO7lFDarUXoXv9b80djsZtIcBqc+O8+bkUJA57rb/kdR+pOykiY2szOt4V/umw
 55tCFxYxxmOPDFg7q+
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1c9b6b6c44dmr4848304c88.16.1798042344856; Wed, 23 Dec 2026
 08:12:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 01:12:13 +0900
X-Gm-Features: Aa3M54qUDG2wurucFOeHrLTuNycFwImecSS21cixb-S2SmWTseVRvUBSgO21yr8
Message-ID: <CAFr9PXk-D4Q=4h0qhzrukZ-R_TZQEZ-JLCUv12hk4ucv5UwR6w@mail.gmail.com>
Subject: Re: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, 
 Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
> R300, SI and CIK changes and patch 5 are only build-tested. If you have
> an SI or CIK card in a big-endian machine, please try patch 2.

I have a HD2400 (RV610 apparently) running on m68k in an Amiga 4000.
I have my own set of patches for the radeon driver (big-endian fixes,
reducing the load on the CPU side, disabling any memory access outside
of the VRAM as PCI devices cannot see the Amiga's main memory) and
fixes to mesa.
It works well enough to have 3D boingballs bouncing around the screen.

I will merge your patches and test.

Thanks,

Daniel
