Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD56F606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3drbFvu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B76410ECCC;
	Sat,  2 Jan 2027 10:52:39 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDD6010E04B
 for <amd-gfx@lists.freedesktop.org>; Sat,  2 Jan 2027 07:02:02 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b7d6fd7eb6so73833597b3.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 01 Jan 2027 23:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798873321; cv=none;
 d=google.com; s=arc-20260327;
 b=oejvLDvjXRdlKlDJX4aKWe3CpHExVmvnhHUK6QW80BIoWH6oP2mpr1POe0kpoEEu79
 NUlhOviOkvPyNCdaIgu2J7QvEQPwKowMoco3BaiI8wncbOZSZ2sFyrndRd6myVPcKMth
 bBb5M7oDlyjcjwKdZMpGZPdos38HgsPdgSPwA5TPWXMtlpr8h0dRAj1dHFaRGMHEQ0fi
 zacSOHFUuhzeE7kZGbNwXYmgMaazBjA9doMvSZtfuoKBUJFdtisDNY0m72WLYVxEf7TS
 cXlGUoNJ7wFIFQp8jNnqHjUVasteZxr1gRtuKFFKSuliaJAQ5G+VFbZxC5ML5B8+cojp
 PkFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LmFYTSh3zTjScZ+PxchUptzFDww9YURbG3vn9ggihOc=;
 fh=PrCrjWW0VrOJ/ha4kr9IbgKt3AtHu2a67mAkdqJaCfM=;
 b=qRHSuK+y5kj0phvEWbOuRIx5qda4/UXF3307mDqNvW3X0paVuOMbpKjRoNvv5jdNgs
 sK9vx/pqjYn23zYDaGQZOp3/u1C85tMdDAoPN0JZ2uIct8hRuBhQb11fGXF8Rsjtt/3h
 oXXhnISY1GramJxdzW+TFKTMBWtTGx0tGMvc6kxjdTALRyxzXCjWJRMqdkycqCCtP1Mj
 lWD5kG/k3ZFHfUFyovuSU40U9c2GOWrvo5dVyWUZ2j/nE3EOir1ZH0PNNQr6DS3Ph/mJ
 itpzk/a1+/sihQKgdb2yYwVaQsa+DOKk2luR2pmLHLass07QQPbETxoD5Aut3oRl4Ius
 7H3g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798873321; x=1799478121; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LmFYTSh3zTjScZ+PxchUptzFDww9YURbG3vn9ggihOc=;
 b=P3drbFvucsbl/1I5C2SRNZYN9GbOXvtWOgVeLyGfN+eJbfJm2Vb33PRVFNft9xlgoy
 LbAHZU8KVYB9rm+pWdYKkH52oogtRDKYtLHTuzhuqfmLxmwdShJUzK95WL977vRANRlP
 nbOqMpMXzEmBAH1j2t4xuMuxB0eO5mwZjm8CbOBhmJtEjUh9EeCNOXg2o/gpMF+nt3df
 YqAis1W5h/AbbZGmbcfj9CXVgYNspamT8/Np3ATETMpcHyHAfk89vW55I3QN5IA3YXQz
 +HsaOLi8m60+u/Ts49WN/0eJyynczu01YJQCJnKe/C6CsglOOzP5HGc6/cxTYnTrjaPY
 RwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798873321; x=1799478121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LmFYTSh3zTjScZ+PxchUptzFDww9YURbG3vn9ggihOc=;
 b=gqFo6yS9XCHjU0iemBVvzuqoLNbc3AbZnFwjfk++MbAe1RiD0CSGkFK2FkJdVFdvNT
 mdVTcAeOfRpmqWmM5ORv+9ljIIUKGyXbzKxzq7EtLkKxfSQLpP8D8IzPZU2hCBvpvhJL
 5cX3jO9gFvlVQUePwkL5OLMhTcB+VZ48ULCVw5kwSqcBgYD4tDnD6b+qr6N+g/4lhYTY
 h7KPGaXqgJNpvcdrqiYfrRaHxSF4Zn15ElZMsE7r1rXp1P9WHlIMyrOK+cB+Xub9kkaF
 1D7arystefpKi7tXZ+Z/xUFzvFwpNeB5wObA/wc4oueVT5e/LfH2a+K4XSGhDVoEelHi
 sdZA==
X-Gm-Message-State: AB4q+uFHWk77hSAwO5kMAACXT67UZVvMXGjInrzxxanb6J8WT2TihwcN
 EeWPibPzBR18Xem1Bfq7hQ08FhGxHHhtGoAJbH/6b7Q6eFqF/fc/1n5B4ZW9SE1zMFKJWxRjgGj
 WkLk+fXK9QAmQnuDCg3zYlYItYXoUCtE=
X-Gm-Gg: AZFdTZdKnxJ7XZbWPu3uEGlHSpgyvVLR7574rlTEzzNlqKLfQvW4RDK4FR+sO8r8KdY
 f+3OpauXUo3YvDPnJEh1gt6sBP4f9pslNhaXynGytOgAgQoqVrZqTAX4IVYcMZ4tLHBdmuJydea
 GtZHydDrqropsqHkspP1erSBvP0AFCOtr5tv4+10sWg1Dr9zhwfPBzccMv2Q/OC0g/1SxyaU++3
 UiT6ScZbVmaYfnJk3DF78rlV64ra1KAEJ0E5CTurs72eemu5kiAIY834Ag9Sk2eUGk2IkiAoftO
 KmVQVaiJNqLgsXn2kl2GmVWvlVeh1xquiWVfD/OVPnKcYv8sXQcPkQOMBYE7X0qXhvDEwugdzxn
 sy2fO1Vkelzdqpup00+5qdXKqrJ9uHxqhMJKdzd1lRtXaorJ0AEQRTav5BT+m
X-Received: by 2002:a05:690e:1202:b0:67c:1557:7b4f with SMTP id
 956f58d0204a3-6820ebf2ef2mr8001802d50.141.1798873321448; Fri, 01 Jan 2027
 23:02:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
 <20261228174233.90250-3-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261228174233.90250-3-tvrtko.ursulin@igalia.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 2 Jan 2027 16:01:49 +0900
X-Gm-Features: Aa3M54oS64VCN62Bggny34K_2x9Nqx937bZcIx5T_9GjHNAKTc1kKx8KdVpMdJU
Message-ID: <CAKbEznukdF9M7+PcyL+AT5kLC2V+b9Y8HSn2A0VeGvETXv+K=g@mail.gmail.com>
Subject: Re: [PATCH v2 02/10] drm/sched: Mark drm_sched_entity_init() as
 __must_check
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 kernel-dev@igalia.com,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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

Hi Tvrtko,

> -int drm_sched_entity_init(struct drm_sched_entity *entity,
> -                         enum drm_sched_priority priority,
> -                         struct drm_gpu_scheduler **sched_list,
> -                         unsigned int num_sched_list,
> -                         atomic_t *guilty);
> +int __must_check drm_sched_entity_init(struct drm_sched_entity *entity,
> +                                      enum drm_sched_priority priority,
> +                                      struct drm_gpu_scheduler **sched_l=
ist,
> +                                      unsigned int num_sched_list,
> +                                      atomic_t *guilty);

This adds two new build warnings when msm and etnaviv are enabled:

drivers/gpu/drm/etnaviv/etnaviv_drv.c: In function =E2=80=98etnaviv_open=E2=
=80=99:
drivers/gpu/drm/etnaviv/etnaviv_drv.c:91:25: warning: ignoring return
value of =E2=80=98drm_sched_entity_init=E2=80=99 declared with attribute
=E2=80=98warn_unused_result=E2=80=99 [-Wunused-result]

gpu/drm/msm/msm_submitqueue.c: In function =E2=80=98msm_submitqueue_create=
=E2=80=99
pu/drm/msm/msm_submitqueue.c:230:17: warning: ignoring return value of
=E2=80=98drm_sched_entity_init=E2=80=99 declared with attribute =E2=80=98wa=
rn_unused_result=E2=80=99
[-Wunused-result]

Maybe we need to check the return value in these two drivers first?

--=20
Thanks,
Gyeyoung
