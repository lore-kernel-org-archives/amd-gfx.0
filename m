Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECE5606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHMpkHx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F29310F8CC;
	Mon, 14 Dec 2026 17:25:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D4E510F8CF;
 Mon, 14 Dec 2026 17:25:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7710D61B35;
 Mon, 14 Dec 2026 17:25:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FDA1F00936;
 Mon, 14 Dec 2026 17:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269127;
 bh=ffYK13wK2FS4HNtIJp4yJbHRLJOGzz3wtqPzkcaMq+Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fHMpkHx2NfnEEXfCAu9VWkCB8MDUuGNLRD7/mXPLIgmxYv0dPpszrWKM2JezyeG+J
 vqznb1E99uuj4n53H34q1XSqdQ8RsiBaQ0RZs5I1l3nDFd5S7rfFb/T+n8wllUJpZA
 VZjpGT7YV505aUA4hy2Kv4LuEYUpn7w5ZOlFeGb9m2LihoLyoZTDZVjCeyvgYf18qz
 Obviahq6LOXIr/fH8d1TqSsbVPWb/AF1Fwda+wIv9HxXzJfmAnCUyOzp+5/lyr6zy7
 HI8lrjfkQn3rsJy7e4xpAP7pnD16mIr1hT9f1YYlNAOD/Atwm2R+70QfmDIeohi65d
 wveGl1oV2iKmw==
Message-ID: <sashiko-outbox-269142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] drm/amdgpu: don't unmap legacy queues through
 MES during reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-3-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-3-e9f6e2f55a06@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:25:26 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: gfx_v11_0_cp_resume() only unmaps gfx_ring[0]
  with disable_kq
--

commit 4c6b862b32680f743b321dafd2ac91ac6457b1b0
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't unmap legacy queues through MES during reset

This commit skips unmapping legacy KCQ and KGQ queues through MES in
amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq() while a GPU reset is
in progress, matching the KIQ path.  In gfx_v11_0_cp_resume(), it replaces
amdgpu_gfx_disable_kgq() with a direct amdgpu_mes_unmap_legacy_queue() call
so the temporary GFX ring is still unmapped after a reset when kernel queues
are disabled.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 570f0f3a2ea5e..b2b291bab14b2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -4661,7 +4661,13 @@ static int gfx_v11_0_cp_resume(struct amdgpu_devic=
e *adev)
>  			if (r)
>  				return r;
>  		}
> -		amdgpu_gfx_disable_kgq(adev, 0);
> +		/*
> +		 * amdgpu_gfx_disable_kgq() skips the MES unmap during a reset,
> +		 * but this also runs after the reset, when MES is back up, and
> +		 * the HQD belongs to the user queues.
> +		 */
> +		amdgpu_mes_unmap_legacy_queue(adev, &adev->gfx.gfx_ring[0],
> +					      PREEMPT_QUEUES, 0, 0, 0);

[Severity: Medium]
Does this leave adev->gfx.gfx_ring[1] mapped when adev->gfx.num_gfx_rings
is greater than 1?

On non-RS64 GFX 11 devices with disable_kq set, gfx_v11_0_sw_init() still
sets num_pipe_per_me to 2.  amdgpu_gfx_graphics_queue_acquire() then
overwrites num_gfx_rings from 1 to 2, and
gfx_v11_0_cp_async_gfx_ring_resume() maps both rings.

Hardcoding gfx_ring[0] leaves gfx_ring[1] mapped on pipe 1 HQD 0, and
gfx_v11_0_hw_fini() skips amdgpu_gfx_disable_kgq() under disable_kq, so
that HQD leaks from MES user queues.  Looping over adev->gfx.num_gfx_rings,
as amdgpu_gfx_disable_kgq() did, would unmap all mapped rings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v4-0-e9f6e2f55a06@gmail.com?part=3D3
