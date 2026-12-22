Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2117D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XE+FDhSO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A486E10F03C;
	Tue, 22 Dec 2026 19:29:02 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42B3910E2BC
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:16:20 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f76bb5e893so5857685ad.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 06:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797948980; x=1798553780; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=h0bt+APEL273HoSpz92jyLXwSFYFPdRiJA4V48XpasY=;
 b=XE+FDhSOxqrLpk8UvaTfFAhDdK25aYOx11e1W+4Z8hjIQd8AFTMHubSv7pXAs4lxhr
 UJoG5cNXCnhWqx1F9MvrXL5m5pEkJaOGrwe/hfBt5z9hbfXyrzptAm5glmKBPUL+/a1R
 94XknR8e1eiI5wUzz5deaDIju+Gfl+0CnG4jE0CBa5BbiSPUEbhPtzh7eGj+H9LD5HM0
 U1KTES+ipMCPOFrxdsAZMSEvOgKRvUlKbHQ1bW2o8L7y2APHEOPyyNseDWRvbWJoREiT
 qmxcVyrMIFssQB75uhwPU4OKGsAOQ2wclLfwGFlmJNIAi8nsm/84aquIf/z9vaDATy2x
 96nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797948980; x=1798553780;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h0bt+APEL273HoSpz92jyLXwSFYFPdRiJA4V48XpasY=;
 b=pI+DRxk/jmV7PStJrTRKIm4nvnGRtj+uKV4rv2rGguwn9pFxgIza0QyeLxDcvkHiMX
 ZX47Mkrv2PPa94mDzVpmgVmN4JAeo0oP6I65M7uihsMNV+A7UsS/KyfT4TDLDn6f9r6F
 n3VsWgWOvNIdCXbByAy4k7Y5lsioLVSU9XFeZ7+SjkaZDdQvXo7hJsAxwJcX+E8hNqt4
 hQAmPhh7ouV2jXdOAJEe6tjCNipzs7AWDdt7/r9olIOw6hiTdjGhTZxBR0is4AgyTplb
 prdCz7+07R9Va14Z2iAH7v2MbnY/2Eoaog7aHkFuqI3dnXPylgiyIr2i1dr3w6OPyFr9
 1Szg==
X-Forwarded-Encrypted: i=1;
 AL+hErGwEuQG/PsWiyyHCLQ7qbrbsBERc0dku3zkQQFthR7ygc58BXo1xerENf+jUxF5HvJMeYUqpvWz@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFeN9G56f7lygPB2lnqj7yyIhoE9et88EDfXzyW6FYTV0LqCpqG
 7H0CjfZLcmZgOH0aEcfuylOqyKoiYojfm8C+WDl5AZkXvRZDQs1w+n4r
X-Gm-Gg: AZFdTZdydwclc3y5fGhGifS5j7+hLJrrBTLrY+dmOpuY0r5DrdKyV4EQuNasSu9x8o8
 g+vrtSjzk11KpSt29nKGw9rWknm9lKHs2ni+FUR/P9dAOvvPXs2aVIuNfO4rUT88jSKa/sRnz3z
 Z8vvzetQa4pJDTerRZZmsG/eq29GOaufYk23lnHghg9B0h/JDjjmLF7G12Gj01GBJaXWUD1axIl
 BdHeLPzqEeBBSN8YUeKmFh439yluI/QQ36ZEyHYTgPKkQCT3LRxlkyk3+6rnNKb0QSjfTnaFjgN
 tGPQxhAbmemZy4GgU9ObSLi7Ome5gx8RLCIkttQpEMx0qQU2zrE31TL9Iwm/ha9lE4Uw9Mr5ldr
 5UQDoNp7uu6jU4w1PR6IKuuSOvNlLIB8zr/w9+jMSHLAxgj/8Y43A8JycrS6APjvOaxAjU5LpY5
 pGEBMaVG46ikbDwwSOY0ph26GRl0xa4yYx2D4h2j7u50MR0KzKR6YZmt0Qovinka29kjxHFrQnl
 blXR8ENZr1vdAtzTRnxgOfn3YukPqYPWzZSbu+gxCTpChJSdefA0cNQZUJwe5hmGozcYGrH5niW
 eWF1PUhZ08XKLo86uO+Hj/sL413WglXwwR/99X5MD3xfvEtmxGGB3g==
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id
 d9443c01a7336-2f772326206mr18776985ad.34.1797948979659; 
 Tue, 22 Dec 2026 06:16:19 -0800 (PST)
Received: from ehlo.thunderbird.net ([2409:40e2:11da:ad77:8000::])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dcd3sm70443675ad.11.2026.12.22.06.16.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 06:16:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:46:15 +0530
From: Sourav Nayak <nonameblank007@gmail.com>
To: Aadhavan Pazhani <advnpzn@proton.me>
CC: Chenyu Chen <chen-yu.chen@amd.com>, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <linux@leemhuis.info>,
 =?ISO-8859-1?Q?Christian_K=F6nig?= <christian.koenig@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>
Subject: =?US-ASCII?Q?Re=3A_=5BREGRESSION=5D_drm/amd/displa?=
 =?US-ASCII?Q?y=3A_brightness_control_broken_on?=
 =?US-ASCII?Q?_BOE_0x094D_=28HP_Victus_15-fb0xx?=
 =?US-ASCII?Q?x_=288A3D=29=29=2C_since_7=2E3-rc1_=28CACP=29?=
User-Agent: Thunderbird for Android
In-Reply-To: <NVNgDjj-uKRaG7eqsbHGvHmkRFBBvsGRfd3JPmcf9peWtbptjfEjZYNwKnv5F4_Wl7Mhnj2RmkL9A8VUzGGqu7EdN5Ix36-LMS_DTruKpA0=@proton.me>
References: <12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com>
 <NVNgDjj-uKRaG7eqsbHGvHmkRFBBvsGRfd3JPmcf9peWtbptjfEjZYNwKnv5F4_Wl7Mhnj2RmkL9A8VUzGGqu7EdN5Ix36-LMS_DTruKpA0=@proton.me>
Message-ID: <3634786A-96D7-4D84-8D66-D09DDA403851@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 22 Dec 2026 19:28:51 +0000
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22 December 2026 6:07:12=E2=80=AFpm IST, Aadhavan Pazhani <advnpzn@prot=
on=2Eme> wrote:
>
>On my HP Victus 15-fb0xxx (8A3D), repeated post-boot reads of
>DPCD 0x317 consistently returned 0xd7, which has both the OLED
>and MiniLED capability bits set according to dpcd_sink_ext_caps,
>despite the panel being an LCD=2E
>
Hello Aadhavan,
I haven't checked on the returns or what it is making it do so, from my un=
derstanding it was due to the cacp being called without a fallback on our b=
oard that seems to have stale oled bit set, making it seem a oled display h=
aving aux support while we use pwm=2E

>With the existing remove_sink_ext_caps quirk applied, the panel
>is correctly identified as LCD, max_brightness changes from
>512000 to 65535, and actual_brightness reads successfully=2E
>Both the brightness keys and desktop slider work with automatic
>backlight selection=2E
Yes, your panel quirk works and seems to handle it=2E
>
>I had also tried forcing PWM using amdgpu=2Ebacklight=3D0 without
>success=2E Given that the panel reports incorrect capabilities,
>I think reusing the existing quirk, as done for BOE092A, is
>appropriate here since it also corrects the panel classification=2E
>
Agreed=2E
>
>Could you also reply to the original patch thread with your
>Tested-by tag so that it can be picked up there?
>
Sure, will do=2E

Thanks,
Sourav
