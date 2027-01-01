Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42BC606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 23:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xm0gS5wQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A21310EA6D;
	Fri,  1 Jan 2027 23:55:24 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC5BC10EA6D
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 23:55:17 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so82051945e9.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 01 Jan 2027 15:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798847716; x=1799452516; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0/DxF35C23Z8j8wLoCYqrxxDvCVehrK2qK4hUnR1HfI=;
 b=xm0gS5wQ1XRyWssSWHJKfc58+S9FtJlPDUNa/hGS8W0KqTS2MqjceAvEGseAMCPvIs
 mblhE+qL8rmEVQAktXLUMBeurUZE95XUMYcdS7Q5mzf1jgbt4i6TkhL90dgM3tpweHEz
 T9fXBBgjXWP911RnqufDJm5hF4qD/oFc3P4Q3DP5iKD3gyvF1SUXJy/PZa7pNhdy+SAi
 wOru7VHtwQRILHIKZ72XiM6S4/TFchBd49vvgfmSGqfPnWgEzXSdnITeT4JxkCq5lBIS
 ing7rH3orjIc4DZCdBtgbsIi82z4n47iPQ3yFlavnStdXl2UmExPRBGR2liT3oQVmICF
 99SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798847716; x=1799452516;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0/DxF35C23Z8j8wLoCYqrxxDvCVehrK2qK4hUnR1HfI=;
 b=lPCxmnAVkSR5QaccLz7PFxKzmEXPZkQGCY/bS2j/gB65k9TkTkWUbE9i/rq6tJCdE1
 DeIqyHhMCq6L2fZlRZg1C6MzFbuvHVgSbSrGpGeFZcmeOVzO8eiPHkwdMaXOyQhlEmGR
 PH82ci1jJU6vyzXAUqCLZ1KV0QZtgzM6xe2U9hFroQcCAkwuRgqsKPubpdT9u4NEuFFO
 wAK0rmPvoCidvEeUtwn4Cv5icSQZR7MY3BEnWXz6AzX5UTgYIxNCRkc3jXvR60cDGhpH
 USOck8lPJPA47yGy4ZgbZ2trekQtgLmlsh/Fx/IMueNtq/8kPhZivQ2MJUXgDKk7IoT2
 4kjw==
X-Forwarded-Encrypted: i=1;
 AL+hErE6VeNd8lql0YKzBy8tBKmS4y5HkuDQEBakCUSHHfPuU0gpLHKX7wPIryMM8L+lB1X5sMxrlHdA@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH3cpQ2be2EYkUnwRSYH1KZBrewAvkB/ntJSHOj6ZnkCT6Z2PNZ
 H+6zKHn/1HyRs16ppSqzPQKtqgi5l5beq4uFdmDep9Ozn2XUxwOxWHrG
X-Gm-Gg: AZFdTZcNTSgQjs4XojwD0EWJjqF9QMzTHeyUa++FvoFTzBc+RnJWzQgHUQkJpvdJyPr
 9KUuznoJ6U2LilpnVsCBhvyVMCmIUVV7ONESR6VI5CTEt8e4iP4+w3rJeO3GYfbBwI4DBBBfm4x
 Lg8FOnZznUTBy+QMhRn5FWekqmMY+In851OHxWvqqMYTGLqw1ezZdcKUBwQkLtHUijDeD4IrrjA
 pV5RMOODdtV+hg/zjiZkj/udZaF7LKiL6k9BexM7Cgp80ltsfagoKqrcG2iGhivOrdiPPe/DpvF
 MdQazUbhK+HfvM7MyOk91U8ZDLS7IAilkNmXJ8iidd6eao/G5HVff7iLsl7vCS9FJwysdPF2jmq
 Fj28K1QvDVbQwRpopsdQYj/Ixdk3KoOtWePMrEED/ZUXALqMrRn/IhICsGMKUPhrx5oWg7rL9Uw
 DGDElizOExghehvd1iaidNSd+7j/ovx3aGfjts/LknPXUg22jm46x8vlekY/i4EcBqO9sOynCnW
 VCM3JG1NBQMgZhwJKbQPwUABTItdVxBhlOOkpePI2jiRd5WCZ9cd8Vt2zrmRFavZR1T7brCM4BR
 YxGEsrR/iTGgUXLDse0a9lZ3ozJfCm552h5WJyqXPSUelogbsMMTNqxVMZq3zB2W06f3Gvwm3Zd
 U7fiEFVg2jIYyWPgleuSKcT5nxse0PHO/
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id
 5b1f17b1804b1-4bdd23e5ed3mr501485075e9.15.1798847716126; 
 Fri, 01 Jan 2027 15:55:16 -0800 (PST)
Received: from ?IPv6:2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5?
 ([2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm1024851895e9.11.2027.01.01.15.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 15:55:14 -0800 (PST)
Message-ID: <f6d38a03c03809042287737758bb0ce62677dccd.camel@gmail.com>
Subject: Re: [PATCH 02/11] drm/amdgpu/ring: preserve pending backups across
 reset escalation
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Christian Koenig <christian.koenig@amd.com>, 
 Lijo.Lazar@amd.com
Date: Sat, 02 Jan 2027 00:55:12 +0100
In-Reply-To: <20261222090629.653594-2-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
 <20261222090629.653594-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On Tue, 2026-12-22 at 17:05 +0800, Jesse Zhang wrote:
> From: Timur Krist=C3=B3f <timur.kristof@gmail.com>
>=20
> A failed queue or pipe reset may already have cleared a ring whose
> commands are still needed for replay. Comparing guilty fences cannot
> tell whether that backup is still pending or was replayed on a
> previous
> timeout of the same fence.
>=20
> Track pending backups per ring. Preserve the first backup on
> escalation,
> including an empty backup that suppresses replay of a repeated guilty
> fence. Keep the guilty fence for error completion in that case.
>=20
> Consume the backup after a successful ring test and replay decision.
> A failed ring test leaves the backup available to the next recovery
> step. Discard it when full recovery forces fence completion or when
> pipe recovery leaves the original ring running.
>=20
> v2: Skip the begin helper for a guilty ring already backed up by the
> =C2=A0=C2=A0=C2=A0 failed ring reset (Jesse).
> v6: Preserve each ring's backup across reset escalation, even if
> empty.
> =C2=A0=C2=A0=C2=A0 Clear the pending flag before schedulers resume.

I see that you've reworked this patch so I took a look.
I mainly have two concerns about the current version:

1. Now that we introduce the ring_backup_pending field, we can remove
the guilty_fence field to avoid some confusion because the two are
somewhat redundant.

2. I think the gfx pipe reset change is unnecessary because
amdgpu_ring_reset_helper_begin() already handles the case when the
backup is pending so we don't need to add any special casing there.
Note that amdgpu_gfx_pipe_reset_prepare() already excludes the guilty
ring from the loop so there is also no need to add any extra code
there. We just need to make sure to mark the backup as not pending for
the queues where we didn't call amdgpu_ring_reset_helper_end().

I pushed a new version of this patch here:
https://gitlab.freedesktop.org/Venemo/linux/-/commit/286f33a80c59c9e3b55329=
c76a41aabfa5919cbf

Please let me know what you think.

Thanks & best regards,
Timur
