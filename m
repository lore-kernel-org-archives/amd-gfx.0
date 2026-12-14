Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4ED606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 22:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3wqnnjM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DDAC10ECD4;
	Mon, 14 Dec 2026 22:51:22 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17B1910ECD4
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 22:51:16 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so874785e9.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797288674; x=1797893474; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Koaul1z4IYQjZIWrDlXYTY0hpUlubSOE1HvnV3WqUA0=;
 b=j3wqnnjMQz3MyQ0LDh0L3dbJTPzMlVZtPYm1JtSYtjBK2nki0+Jceqeik8VSgTsSnl
 Kg4uWqvIl0wFagvGyhlA/h9DsX+3WgBQUGxArco2JAz9q8AW9AmYsHBGi2bio5tqUh2U
 4tq9MwgeVY0JvPDX+Om97LEdVf2Oo3znyZ45Fx7fvzTjg4G5WSuCdmmnjp651BCFEbCs
 q0Wq2UOwryxB5kDcQL8MW8vEQjVl8244qyqpQu5EUYETjf6kef9CaHxAt/tgXVbeqvNd
 BdtQ6uwc9Wcbu2M6eJYbj/yW+JDVuVELhrS4jPATgWBIkusEEct4WkJvZOyzLJ6bbtU3
 eF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288674; x=1797893474;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Koaul1z4IYQjZIWrDlXYTY0hpUlubSOE1HvnV3WqUA0=;
 b=ND/vJbojVzDyw9Xc6DNQNLcAkggquTzp/W7pgx+xvcX6R1qDCrIPVZ4iYfw8BVRHxO
 OnhhySJeUAE/YZ3KyBGDOZqy46HhG8laVY6LTwyrX8APJqugZoZMtEREaV1+tYYEfBLf
 4LRKYfTkRF0gjNr/BewlkINMwX2RE8GaidJ5xBuOCGwtECgNlyw0r4s5hpxlr20+Wu5E
 1Le9TpXRm3fYrwjlIAgITUAi16JGvm/4LcuYk2S5aUJOV2a4m8XyS3dZwocEBJjiiy0V
 eMnBqQr59czagq2AsMMmyYvzVCJTXdZDIoTfdZ0RzgDh0/xjubjIBeCOjK7kZx2+E/JU
 AHog==
X-Forwarded-Encrypted: i=1;
 AL+hErGeGxsGYA3WMlh5oNhKsi566NCdr4V70Tdgh6ETG+YHYpsCegmFfR74gMSymoDpA8nBHXUmds4z@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/HaepkbehdBj7tc/U3o6pT4QLJdYwyYeTdQ0Iu1541aP4+dN6+
 iOTJ8Kj1gvFh31rMf3EgPsXn3ym5o+pGCxTVvZWt542T8U4SKVU4Ua2o
X-Gm-Gg: AZFdTZftBhJKf4YccfAGA4T3rlixE1gRx5jRv0iTsxiWbKS4mf9ug0XUY4r040Qrrjc
 AsKBAYYi0no9duCe905NMVH+PtL1dQhrIhp4ikTCRSIEJ32kqB6+0wNbnPgiWSkTxFa4F2NaC3t
 3+kFjnTh7FH7PKIkyjH1utGSLaipRijKbWiOTBFGZgQE6E71iR8m3lU2xsZP7U3y+/z4Q0KcOLu
 Fgq0DE0NC+nfNbr1SYmqpKqHptANKyh85f2AcLvudec0LSRHhUsIu7iUo2ASCpouNjFL5PBnbHV
 4Wvgq1KzTkE739pMZ8Ed1uJLFzvgHeVS/WTS0HXXVbeJj0L6f4tYnLxZuBUuDYWsAIXX1n4uXrj
 yochDUn133tLMBPbEQaKEIqity4cbuSabSzfbvJhMZyQalTT0Qwi2NbSnSaD8p5ZMeOtQdibOno
 G2eEdG7j3I8e9X7fV2yagrGQllDc7tTJ/g5WsgUcSFi1aCPs4qV1ZZZcYSqx/JvHREU+CGt7rwg
 Yp7FG/+TaHs3ia83g4d9cJqROQKwp4KCzyw+lzr3eHBfsaXCrk0WsaAYm8AhYpyts4pLeQuP7Pf
 TpULx01LawGIr02tQ03dBNboFH6uu0Sb6ivRBLM=
X-Received: by 2002:a05:600c:8a18:b0:4bd:848b:553c with SMTP id
 5b1f17b1804b1-4bd848b56ddmr60341205e9.8.1797288674352; 
 Mon, 14 Dec 2026 14:51:14 -0800 (PST)
Received: from [10.131.91.174] ([79.117.174.17])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd87fca15csm28224715e9.4.2026.12.14.14.51.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:51:13 -0800 (PST)
Message-ID: <9ea3fde76266464fe55ef95b95dedb862264da0d.camel@gmail.com>
Subject: Re: [PATCH v5 02/15] drm/amdgpu/ring: During multi-queue reset,
 only call begin helper if needed
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Christian Koenig <christian.koenig@amd.com>, 
 Lijo.Lazar@amd.com, Mario.Novales@amd.com, Manu.Rastogi@amd.com, 
 Jiongyu.Zhu@amd.com
Date: Mon, 14 Dec 2026 23:51:11 +0100
In-Reply-To: <20261126093417.192538-2-Jesse.Zhang@amd.com>
References: <20261126093417.192538-1-Jesse.Zhang@amd.com>
 <20261126093417.192538-2-Jesse.Zhang@amd.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 17:33 +0800, Jesse Zhang wrote:
> From: Timur Krist=C3=B3f <timur.kristof@gmail.com>
>=20
> This is necessary to make soft reset work after a failed queue
> reset. Otherwise the ring reset begin helper would clear out
> the guilty fence and the backed up ring contents.
>=20
> v2: skip the begin helper only for the guilty ring already backed up
> by
> =C2=A0=C2=A0=C2=A0 the failed ring reset, and keep backing up the other r=
ings
> (Jesse).
>=20
> Signed-off-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

This commit should have a fixes tag because it fixes a real issue:

Fixes: 1fc76380c6ce ("drm/amdgpu: Add IP block soft reset as a GPU recovery=
 method")

@Alex, could you please take a look at this patch and maybe pick it up
independently of the other patches in this series?

> ---
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index be91143d9aed..40cf8342eee9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -1036,8 +1036,10 @@ void
> amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
> =C2=A0		 * Backup current contents of the ring.
> =C2=A0		 * The helper takes care to only reemit unsignalled
> fences
> =C2=A0		 * so we don't have to worry about that here.
> +		 * A failed ring reset of the same job already
> backed it up.
> =C2=A0		 */
> -		amdgpu_ring_reset_helper_begin(ring,
> ring_guilty_fence);
> +		if (ring !=3D guilty_ring || ring->guilty_fence !=3D
> guilty_fence)
> +			amdgpu_ring_reset_helper_begin(ring,
> ring_guilty_fence);
> =C2=A0	}
> =C2=A0}
> =C2=A0
