Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D0A606A684
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUCNHJiV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57E3C10EC35;
	Mon, 14 Dec 2026 17:23:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B52CD10E23E;
 Mon, 14 Dec 2026 17:22:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53EB644549;
 Mon, 14 Dec 2026 17:22:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B961F00936;
 Mon, 14 Dec 2026 17:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797268976;
 bh=vt9O/i3ZhhSioTfHgdbVuyfz5WmEwZp6jdrewiBs0Xw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mUCNHJiVls7+RQ1eDf8Eqa7l2B0KUgNQR7g0m+vLzAYJMHJIjR/RnV863OdHq37/T
 Vyg9pbSykb2+iLQ1LNSqS6o+QI7IXZLtEjRW3zKQFd5mULl8ILbgsb+Ko9e9yG3X9R
 1aE47lqUKt05bJqZQHeGMimsJ9FBtngSOETIP0QTxJJE7Z1qYuNX8wZg/TZ8TWx7nS
 kKikUoS+q4ceuyHZ9vuhpp+9nLKQ/jxrEz1Xb06MbQ7eNT/ePRqb+CEoW9Qce/QS90
 zIYpvb3R3DsYzuV44aM9Won73lfsgkZvMmSgRVAQKemE42OwV0oqTbwTqyQKYMcQhf
 563/cg8Mp1+fg==
Message-ID: <sashiko-outbox-269139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] drm/amdgpu: fix IB content read in the devcoredump
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-1-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-1-e9f6e2f55a06@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:22:55 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: inconsistent big-endian IB dump via
  amdgpu_device_vram_access()
--

commit 1a5edede23c90b6d1a7552fe755cc49f6dc25d8f
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: fix IB content read in the devcoredump

This commit reworks amdgpu_devcoredump_print_ibs() to validate IB mappings
and BO resources before reading them, dispatch reads by placement type, and
read VRAM through amdgpu_device_vram_access() in 4 KiB chunks.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 30a8b4c5591dd..ae8cc076b635e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -271,51 +283,106 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,

[ ... ]

>  			while (cursor.remaining) {
> -				amdgpu_device_mm_access(adev, cursor.start,
> -							&ib_content[off], cursor.size,
> -							false);
> -				off +=3D cursor.size / 4;
> -				amdgpu_res_next(&cursor, cursor.size);
> +				/*
> +				 * The MM_INDEX/MM_DATA fallback for CPU invisible
> +				 * VRAM keeps interrupts disabled for the whole
> +				 * call, so read 4 KiB at a time.
> +				 */
> +				u64 len =3D min_t(u64, cursor.size, SZ_4K);
> +
> +				amdgpu_device_vram_access(bo_adev, cursor.start,
> +							  &ib_content[off], len,
> +							  false);
> +				off +=3D len / 4;
> +				amdgpu_res_next(&cursor, len);
> +				cond_resched();
>  			}

[Severity: Low]
Can amdgpu_device_vram_access() produce mixed byte orders in ib_content[] on
big-endian hosts?

amdgpu_device_aper_access() copies visible VRAM with memcpy_fromio() as raw
little-endian bytes, whereas the amdgpu_device_mm_access() fallback reads
invisible VRAM via RREG32_NO_KIQ(mmMM_DATA) -> readl(), converting each dwo=
rd
to host byte order.

Since amdgpu_devcoredump_print_ibs() prints ib_content[j] directly as
host-endian u32, an IB straddling visible_vram_size mixes opposite byte ord=
ers
in the same dump, and visible-VRAM AMDGPU_GEM_CREATE_NO_CPU_ACCESS BOs regr=
ess
to byte-swapped output on CONFIG_CPU_BIG_ENDIAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v4-0-e9f6e2f55a06@gmail.com?part=3D1
