Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F45E606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoiOrzEs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 824EB10FC5B;
	Tue, 22 Dec 2026 19:29:05 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9316C10E585
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:23:02 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso383109a91.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 06:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797949382; x=1798554182; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :in-reply-to:user-agent:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SmsuElda3ENWz7yJVrVbBPo7JA8Xp6xCU1+dwsV1+sI=;
 b=eoiOrzEsZu6QhnbRk5TyYcXiu9s/8wnQ0LhsClPVRKZYZhP9TzoGbvMWS1g4Xl8hcs
 bm0bF1LF9C+2DI7/QUMEqPTlobb6GDh/uDkkvwR43HFmume0eKICjZMl03eKcUB1mihl
 1dJm8Mt3sFqqxsLGxsqtdPfHxXrbmiIdnzahkZ3EPK+PJMtcspogvuW+VuuoBO3SYIb4
 i7VhScx3yZqLjYebzd3rze5yIf5RPC9vkSsobMSVs8xXTNg7FwVVHXqBjnH9DRAtaRZr
 yKB+jZ86SmcDTfOrusdsp2+l78GPcvX/hQ9Iph/i+1J2CsSF2gQNONBlBsuUK2ep19uk
 Y+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949382; x=1798554182;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SmsuElda3ENWz7yJVrVbBPo7JA8Xp6xCU1+dwsV1+sI=;
 b=a62kuE4nkvm5f/IhFDMNPFdyCTyr6X98VBam7G+PqxN8VDEqp061aM1UrFNuKIvbSL
 /OUh0P0UzmiiFV+LeXE3adHzA1lxfewv8XTvAESES91YdR4ch5+GxCwGMlZqoTIs05IP
 /pCtV3RHX4na4Xxz1rTL2j5i2R3oQN9D/wwUgc4HHA9PNVxvTXDlyIQvttEgMEiUIMMr
 zhXjx06UrT9zWRchlE9dDqNq30TU/eQwBqRSvAQZhLTx2c70H7ao18MXzqqU3FBS7RQt
 oM+YNSyCBgEsi6lD2x1QnyxnrZti/8RhgRQcyDbV3NytkFW6oBiQWC/GMsOME24gr/x9
 cy9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGtPsj/UwgfH0gQ7fSp/gsuBIo572lJM5b6VrXGk8d+6QE0iBWyyNVBq87n1+DQD1qFLwqOCaQN@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmo1LDuxWenUz380w1gs5IhlOdgg/VmyCFcDANaX0vC2lIEyH9
 iAQVos28UorB5RHN/4h2XpbtObySxhqZCLBWCvV8tDtJYD52raZkuQgp
X-Gm-Gg: AZFdTZc92n3qrDzl/XuZICW3mSC9MOfBtti2mpl4xHu2JwIbEopvtelzdkN767gnRFT
 wMjqXRZqwMqK3zRTJP1dZYyieqZRQ2+lYg3kafM8PHJHC8Ibtgo+xCJqMGPZn9b/guMnQFbHAsl
 AryOcw/nGquHIGDFqfYYXyKeIbQXfNYGAWaxX5cpm3tatPTxbyuJFp/9m5KUIqH8m2tBCH8Ruob
 qlG+wvIIqrXGlojYKQV49fJ/nF//em6PjNHepRFhJZoZNjATJJeKCT9wffcFq9rMhILKYjJ8/JJ
 MwMZTo+IpM0PQQSdzOt0OQDzUjhpRtcrhGARxxa8FcqX6Ye7K9qPItztou4hdgZCA3bK1PRS8MR
 fdydR+26L8rJa9SVDQdt+DTLFRB1PbUmGl6TcCWH6AyXBr5jCklP+9uq8WJdCLvblkFIoBYqSDN
 z/vGdsTlT6/Uau/vHRGGwsq2dR9AAlUt+UVBqwHA+eUFAjPq2S+ZQ1fdVIrIP9KNDP7eEhW6qTL
 UCVp3GWPlU5VbPWnZaSx+GjZCYRLQiKYACFFHCyNWiKna0zBqeJzq0DG0scCJ9tsenwq+gxYXKB
 vgxt7iAZGc6I9lwoyMHPM++Xn789OKEWNrOXHjXI05PpiIcV5Jd+2f7uSXSpJFX5S+KZy/DY5z0
 =
X-Received: by 2002:a17:90b:224c:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3bbbb7cc9c2mr1971478a91.55.1797949381861; 
 Tue, 22 Dec 2026 06:23:01 -0800 (PST)
Received: from ehlo.thunderbird.net ([2409:40e2:11da:ad77:8000::])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm4146801a91.8.2026.12.22.06.23.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 06:23:01 -0800 (PST)
Date: Tue, 22 Dec 2026 19:52:58 +0530
From: Sourav Nayak <nonameblank007@gmail.com>
To: devnull+advnpzn.proton.me@kernel.org
CC: advnpzn@proton.me, airlied@gmail.com, alexander.deucher@amd.com,
 amd-gfx@lists.freedesktop.org, christian.koenig@amd.com,
 dri-devel@lists.freedesktop.org, harry.wentland@amd.com, simona@ffwll.ch,
 siqueira@igalia.com, sunpeng.li@amd.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_drm/amd/display=3A_fix_bac?=
 =?US-ASCII?Q?klight_control_on_BOE094D_LCD_panels?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261222-boe094d-backlight-v1-1-df358bca0677@proton.me>
Message-ID: <232CDA72-C170-4408-9907-621F66320AE1@gmail.com>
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aadhavan,

Tested this on an HP Victus 15-fb0xxx (8A3D, AMD Cezanne, BOE 0x094D)
running Linux 7=2E4=2E0=2E It fixes the backlight regression completely
max_brightness returns to normal curves and brightness works as expected=
=2E

Tested-by: Sourav Nayak <nonameblank007@gmail=2Ecom>

Thanks,
Sourav
