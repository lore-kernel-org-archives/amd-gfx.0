Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C81606A683
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 01:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34udbjg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AFAC10E18F;
	Wed, 30 Dec 2026 01:20:11 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33B0310E18F
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 01:20:05 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so39839665e9.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 17:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798593603; x=1799198403; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
 b=G34udbjgyKVT1YXjkAJKX/sS2f2DaKeeizDV7sJstXd3fQ7gwjf40iR1ZLJChuqPAZ
 ojz8UD8//rS41slHOCZtHZfGWtd0CjTN6dBJcCa+JiBy5MnOU+i/TG1DCqDJ2nMunyhK
 8VwioT5dkGxuiw98/79xubJxAAvk/90KRWinK/60gim8mQkfC/K7kiNhhUtg5OLzJElW
 n6V8XoeUUlzy4m8MkaBX6u7pAVtVA/2Ht+qxuEx/d76e6kxifLOXS++7S4T/SL6hYKb1
 rcMMGI/UYgB2QzFh73yvogkh2P+gw5TojXBHjdmH2WMI0UltalASnnDqEa6OLKtJ5Jap
 efpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593603; x=1799198403;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
 b=IbY2oT3EdXN7CS8B8NdLdhUq3TAvQ+n46mub/+c7jGP67/qOihKfmWgIiu/v6kRqSq
 vWg9Lu2uBUgMe9UPbPpDJsgj8Jhq7UL/3ct8vbnxyQrgbqNiVY2Hts24MwpjwKCVpRPq
 yBkKHA5mAg4vWSFsiN02+PYlYbVc0cgKc0vcOnqoBsv70VTs4zpZeo65aVljUj4IT53T
 KlJ9tC1+Nn8tIjNCP6DotW6MIgJkxJo/YYPmpipzqt9GA8morw8g16eQQlri7Itf38Lw
 kgSuoY0V9yjOLWPkNfzy6MjWzyZNZpfL2eePocNTDWd1gQy9D1ZzYQjvoFGoH/d48Sem
 WSkA==
X-Gm-Message-State: AB4q+uECmo98m1eFVImBQIzGIzDa/WazqWvMhhmebqceheXILPL1JZtP
 uEqQGFpWWWX6JV1Hrz8T+NEsAQCEagKxAptCGq0VeL4XJrMKk3RZw8Mm9Fb78rS1
X-Gm-Gg: AZFdTZeMqcwRWz/nDyXVZeQKQ3twjKZ0M0R486Zz3ufKThiKXfpR0SNzR5iQVY0K1DS
 fL1KVaIIuBpiUfHm5Ni+n7tKHsTRSkt70Vd0KTGuHkm1qQuX3DY5T569nbrc9EVqklXwJG+BsdP
 SxDwyiqK+3/6NUTTEsBp0vGBuTu6+3zMkESFrKXRU3TIASk80OAM6T3L2Gs/jsRRMpl/LgskCsX
 p0z4pipZsiBhirrEviGc7/ipunfs4hIoq/+gs095rjHHIPHxK0lpW5s/350wFZqNYM8Sj7X6X/Z
 zYcIJQaYhWbt9rykQHRriJnyd5C0ZmzAguY7BO6e3QOqHhRiJaax/Mn0XMehcDIirq1JPrqY7mj
 rddiuQxXCmcDvaruoxxnpSnXCMWIx1BVYnVcri3ZVq0jXhb25eTXyT0nqZqQg3ZT476KzGvtx+7
 LzobRHy/J+2pBZDIRMwHdIJw4VXjus4xks2AHLZzwMFyouU/3iSFwJP1+zpKH94D8xBwpcUDYnS
 ZKR0XH+ZE/FQQTPUqAbdJnu6mLYwWOFdxh1L6AdSfCnSBoJPwEBQNjSEPJ5c9BsBdfBu+97GGVm
 4bcH2+ewRl6O00UnxTVfFqgCYs9x6xZr9EbdNpXTUIl3+cFpaoTqsHTuWPDG
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id
 5b1f17b1804b1-4bdcf85bc2emr371570935e9.4.1798593603568; 
 Tue, 29 Dec 2026 17:20:03 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf43731596sm10754415e9.3.2026.12.29.17.20.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:20:03 -0800 (PST)
Message-ID: <c5ac9aa02bad30dde14273cb0654b6e710895e4c.camel@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/amdgpu: don't set the valid bit for
 GDS/GWS/OA PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula Sebok <gyula.sbk@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>,  Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Natalie Vock <nat@pixelcluster.dev>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 02:20:02 +0100
In-Reply-To: <20261229124042.63203-2-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
 <20261229124042.63203-2-gyula.sbk@gmail.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-29 at 13:40 +0100, Gyula Sebok wrote:
> When userspace maps a GDS, GWS or OA BO into its VM we write a valid
> PTE for it. GDS, GWS and OA are on-chip memory and not VRAM, but the
> PTE still gets a VRAM address and ends up pointing at the start of
> VRAM, at memory owned by other BOs.
> radv maps every BO it creates, GDS and OA included, so we can't just
> refuse the mapping. Leave the valid bit off instead.

Adding Natalie on the CC because it seems like this is the kind of
problem she would be interested in.

That sounds like there is a RADV bug as well. It looks like RADV indeed
allocates VA space and maps these BOs. I was under the impression that
GDS can indeed be mapped into the address space (otherwise the mapping
would be refused). If GDS in fact can't be mapped into the GPUVM
address space, then I think we need to decide what to do. I think we
can handle it in one of the following ways:

(1) the proposed solution to not set the valid bit would work, but it
feels wasteful as the end result is the same as leaving the PTEs
unmapped

(2) we could refuse the mapping, which feels like the correct thing to
do, but as you noted, it would break RADV (though I think we also need
to acknowledge that RADV is wrong to try to map these BOs in the first
place, if they in fact cannot be mapped)

(3) we could make the mapping a no-op for memory domains that cannot
actually be mapped and return 0 without actually writing anything to
the page tables

I would personally lean towards suggesting (3) but would also accept
the other solutions. I'm curious what Natalie and Christian think about
this issue, maybe they will have a different idea.

Thanks & best regards,
Timur

>=20
> Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
> ---
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 9ad3b6fa6853..91b43c3a8815 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1451,7 +1451,11 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt
> *ttm, struct ttm_resource *mem)
> =C2=A0{
> =C2=A0	uint64_t flags =3D 0;
> =C2=A0
> -	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM)
> +	/* GDS, GWS and OA offsets are not memory addresses */
> +	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_GDS &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_GWS &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_OA)
> =C2=A0		flags |=3D AMDGPU_PTE_VALID;
> =C2=A0
> =C2=A0	if (mem && (mem->mem_type =3D=3D TTM_PL_TT ||
