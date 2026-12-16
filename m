Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4302360A260C
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWAO+xQT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A633112C4D;
	Wed, 16 Dec 2026 20:56:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9948D112C5F;
 Wed, 16 Dec 2026 20:56:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5199146C10;
 Wed, 16 Dec 2026 20:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129F31F01562;
 Wed, 16 Dec 2026 20:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797454612;
 bh=+z/GMdJbepBh9H6LllYL3izIB7MpRFC1f9ilcu9t+aE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EWAO+xQTNhlTOC7sFdTE4gWLgZzjCX46WvhJopbQdP71ULo0VZQp+TGYO6Mv4bLNm
 hEykZql5OGIujVtFCFuvg7AJngAtJQ7s0Jj4DKHPeOAtIQ6zi48lqYNN/1C4QLJbpd
 F/vFcqFlnme7qg1KtePeYHgZF/2BYxKx17/VGfg/b1LI8sKfUZfyPKFI5DL+nvGYGd
 a3q+YDNhSUbJG+43kwlgh1y9SSiMDTDBDkQXn4vhRHuGJL2VabkNt06PrumW/PWetg
 QNtefpDY0TxsCKpB3ZwC+MA+G7QXwttWVVXH9SiZxXHQv+xl5zkQWKAnITsXaOcfyS
 o18bbvUGVIXyQ==
Message-ID: <sashiko-outbox-273865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 7/8] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-7-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
 <20261216-amdgpu-devcoredump-fixes-v7-7-e74b556769ce@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:56:51 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: per-device vram_blocked aborts remaining IB reads
--

commit fe7400f657816a8db9d16e0112e263f238786f8d
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't read VRAM for the devcoredump during a reset

This commit moves VRAM IB reads in the devcoredump worker into
amdgpu_devcoredump_read_vram_ibs() under a read trylock of
reset_domain->sem, pre-allocating IB buffers up to a size budget and
skipping IBs whose backing device lost VRAM since the hang.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 70d07b9e09ed4..c399235041377 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> @@ -269,20 +269,192 @@ static bool amdgpu_devcoredump_vram_blocked(struct=
 amdgpu_device *adev)

[ ... ]

> +/* The BOs are still reserved, so they are still in VRAM. */
> +static void
> +amdgpu_devcoredump_read_vram_ibs(struct amdgpu_coredump_info *coredump,
> +				 struct amdgpu_devcoredump_ib *ibs)
> +{
> +	struct amdgpu_reset_domain *reset_domain =3D coredump->adev->reset_doma=
in;

[ ... ]

> +	for (int i =3D 0; i < coredump->num_ibs; i++) {

[ ... ]

> +		while (cursor.remaining) {
> +			/*
> +			 * The MM_INDEX/MM_DATA fallback for CPU invisible VRAM
> +			 * keeps interrupts disabled for the whole call, so read
> +			 * 4 KiB at a time.
> +			 */
> +			u64 len =3D min_t(u64, cursor.size, SZ_4K);
> +
> +			/*
> +			 * Reading through MM_DATA is slow; don't hold up a
> +			 * reset or a suspend.
> +			 */
> +			if (amdgpu_reset_pending(reset_domain) ||
> +			    amdgpu_devcoredump_vram_blocked(bo_adev)) {
> +				aborted =3D true;
> +				break;
> +			}
> +
> +			amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
> +						     &ib->content[off], len);
> +			off +=3D len / 4;
> +			amdgpu_res_next(&cursor, len);
> +			cond_resched();
> +		}
> +		mutex_unlock(&bo_adev->coredump_vram_lock);
> +		ib->valid =3D !aborted;
> +
> +		if (pm > 0)
> +			pm_runtime_put_autosuspend(bo_adev->dev);
> +exit:
> +		drm_dev_exit(idx);
> +		if (aborted)
> +			break;
> +	}

[Severity: Low]
Should amdgpu_devcoredump_vram_blocked(bo_adev) break out of the outer
per-IB loop, or only skip the current IB?

amdgpu_reset_pending(reset_domain) applies to the shared reset_domain,
while amdgpu_devcoredump_vram_blocked(bo_adev) is per-device.  In an
XGMI hive, a suspending peer device will abort reads for remaining IBs
on coredump->adev and other active peers, omitting them from the dump.

Breaking out of the outer loop only when amdgpu_reset_pending() fired
would match the other per-device checks in this loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amdgpu-dev=
coredump-fixes-v7-0-e74b556769ce@gmail.com?part=3D7
