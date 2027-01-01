Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58048606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 01:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QErxL9Ep
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D889F10E2C5;
	Fri,  1 Jan 2027 01:14:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 480E010E2C5;
 Fri,  1 Jan 2027 01:14:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CD77601F6;
 Fri,  1 Jan 2027 01:14:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7EC1F000C4;
 Fri,  1 Jan 2027 01:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798766082;
 bh=Ws5XX6hMJckhDBOxyPRuwZYVXcEV6EvKgbuy65zRCQA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QErxL9EpYtmp4G3CuP/QGZy7S/a1pxlarbVnL33TaEA/m4DRDO5VCq45RmKgZxzSo
 xp4KvRkgrK/MsmpFpTPoZd7nHPzOViXERQqVHD9rjTNT6RwWeN3SrnNFgJh/s8/bPK
 13PIO+DpalTAMlT8zBrg0l0rhG0ebXTl9YkmjHBDbRrZYoC0nqCNZCRmiSPBLYiCd3
 zwiqz0JC7VGIGE1SmZfbXdRwpeLw+KRPWyENd4K34EruqGGfbnGhXe5Wpc9xu1k3ur
 0+sHxVs5B7MAuc+uVacbGfzVfQqoOrRb6iMdnJ93X19gZEXdmluLpZTzjLxIq+fC5m
 EQwif5xvXOIiA==
Message-ID: <sashiko-outbox-294421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: drop the runtime PM reference on fault
 reserve errors
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20270101-amdgpu-fault-pm-leak-v1-1-806137e13113@gmail.com>
References: <20270101-amdgpu-fault-pm-leak-v1-1-806137e13113@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 01:14:41 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: pm_runtime_put_noidle() in amdgpu_gem_fault()
  misses autosuspend
--

commit 6111d2d1ea76dfb976b4a61b8abff74fb6fde355
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

drm/amdgpu: drop the runtime PM reference on fault reserve errors

This patch adds a pm_runtime_put_noidle() call to the error path of
amdgpu_gem_fault() when amdgpu_bo_fault_reserve_notify() fails, balancing
the pm_runtime_get_noresume() call taken earlier in the function.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gem.c
> index 3962b9f08dd67..b3c607a58ad06 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -133,6 +133,7 @@ static vm_fault_t amdgpu_gem_fault(struct vm_fault *v=
mf)
> =20
>  		ret =3D amdgpu_bo_fault_reserve_notify(bo);
>  		if (ret) {
> +			pm_runtime_put_noidle(ddev->dev);
>  			drm_dev_exit(idx);
>  			goto unlock;
>  		}

[Severity: Medium]
Can pm_runtime_put_noidle() here leave the GPU stuck awake without
scheduling autosuspend?

pm_runtime_put_noidle() only decrements usage_count without scheduling
autosuspend.  If another thread drops the last other runtime PM reference
while amdgpu_gem_fault() holds its reference, __pm_runtime_suspend()
returns early and relies on the final holder to arm autosuspend:

CPU0                              CPU1
amdgpu_gem_fault()
  pm_runtime_get_noresume()
  /* usage_count: 1 -> 2 */
                                  pm_runtime_put_autosuspend()
                                    /* usage_count: 2 -> 1, returns */
  pm_runtime_put_noidle()
  /* usage_count: 1 -> 0 */  <-- autosuspend never scheduled

The GPU then stays active until an unrelated runtime PM cycle runs.  The
normal exit path from commit 0bef0a6c2cb3 ("drm/amdgpu: prevent suspend
in fault handler") has the same issue; using pm_runtime_put_autosuspend()
on both paths avoids leaving the device awake.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-amdgpu-fau=
lt-pm-leak-v1-1-806137e13113@gmail.com?part=3D1
