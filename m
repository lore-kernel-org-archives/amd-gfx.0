Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF70F606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuY/VD76
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49AE010E077;
	Thu, 17 Dec 2026 16:21:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC5001131FF
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:21:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 30F33605EF;
 Thu, 17 Dec 2026 16:21:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD5E1F000D9;
 Thu, 17 Dec 2026 16:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797524505;
 bh=CctVb3+p45C63OvYq7FFBx27EwbGLd/ZXMgmYl6C5m8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PuY/VD76+L5cBoK/zPaRHWmghbjwzY22xAw2y45yCWkQY0FP0MmzatgnPIZBkCJPO
 WeVqp/aG8iX6JWYpNMovpJouFf2TeFh7jmsqmXAJ1MoF8FGM/FZ0waOIStv12vSfM9
 fOazBkfIP0riW2hWzDx+vZyIroSDUAoC+yLEPPQIGCa6ZCOdN/+N85nLvNOrUKG/td
 l5Qe6JYcHZo3LZc+93ju8XIcQrrr6or4kmUr2r26WWz/922xnZ6V83Hq6keV996HnO
 8aDLwnrXynwG/4y+rANIuqurA2pMPTG2+PAd8kckkDSwBGyhE91aOjpcxgZ1CnY6Mj
 mPB2ZmCLGmvGA==
Message-ID: <sashiko-outbox-275644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when
 reset fails
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217160011.15062-1-gang.ba@amd.com>
References: <20261217160011.15062-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:21:45 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdkfd: commit message contradicts remove_queue_mes() and
  gpu_recovery=3D0
- [Medium] drm/amdkfd: bad-queue fallback omits MES suspend/resume_all
  on older FW
--

commit b4886490ddb26b4b3cc3c4d731eabdbc78c75656
Author: Gang Ba <gang.ba@amd.com>

drm/amdkfd: Fix bad queue not removed from MES when reset fails

This commit checks the return value of reset_queues_mes() in
kfd_dqm_suspend_bad_queue_mes(), falls back to remove_queue_mes() on
-ENOTRECOVERABLE, and guards clearing is_active and calling
decrement_queue_count() with a check on q->properties.is_active.

> When a packet error occurs, kfd_dqm_suspend_bad_queue_mes() calls
> reset_queues_mes() but ignores its return value. If reset fails
> (e.g., gpu_recovery=3D0 or MES reset not supported), the queue is
> marked inactive in driver bookkeeping but never removed from MES
> firmware, causing:

[ ... ]

> Fix by checking reset_queues_mes() return value and falling back to
> remove_queue_mes() (with suspend_all/resume_all) only when reset is
> not supported (-ENOTRECOVERABLE).

[Severity: Medium]
Does this commit message accurately describe remove_queue_mes() and the
gpu_recovery=3D0 behavior?

remove_queue_mes() delegates to remove_queue_mes_on_reset_option(), which
calls remove_hw_queue() directly without suspending or resuming MES queues;
suspend_all_queues_mes() and resume_all_queues_mes() were removed in
b789664e3e30 ("drm/amdkfd: Clean up suspend_all and resume_all mes").

Also, since 90dae6c09d0e ("drm/amdkfd: Move gpu_recovery location"),
reset_queues_mes() no longer returns -ENOTRECOVERABLE when gpu_recovery=3D0.
On supported firmware, amdgpu_gfx_reset_mes_compute() suspends MES, removes
the bad queue, and resumes MES even with amdgpu_gpu_recovery=3D0.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index b0f2baf138d7e..9b9dca3e24a6e 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -3837,12 +3837,16 @@ int kfd_dqm_suspend_bad_queue_mes(struct kfd_node=
 *knode, u32 pasid, u32 doorbel
>  					convert_to_amdgpu_ring_type(q->properties.type);
>  				queue_input.xcc_id =3D ffs(dqm->dev->xcc_mask) - 1;
> =20
> -				if (reset_queues_mes(dqm, pdd, &queue_input, NULL))
> -					dev_dbg(knode->adev->dev,
> -					"Fail to remove bad queue. doorbell_id 0x%x\n", q->doorbell_id);
> +				ret =3D reset_queues_mes(dqm, pdd, &queue_input, NULL);
> +				if (ret =3D=3D -ENOTRECOVERABLE)
> +					ret =3D remove_queue_mes(dqm, q, qpd);
> +				if (ret)
> +					break;

[Severity: Medium]
Should the -ENOTRECOVERABLE fallback suspend and resume all MES queues
around removing the bad queue?

On GPUs where amdgpu_mes_suspend_resume_all_supported() is true but
amdgpu_mes_queue_reset_by_mes_supported() is false (such as GFX11 with
0x63 <=3D mes_rev < 0x8c, older GFX12 firmware, and GFX13.0.1/13.0.4),
reset_queues_mes() returns -ENOTRECOVERABLE without suspending MES.

Calling remove_queue_mes() directly submits remove_hw_queue() while all
queues remain mapped on MEC, omitting the suspend/resume sequence added in
eb067d65c33e ("drm/amdkfd: Update BadOpcode Interrupt handling with MES").

If direct unmap fails on the faulted queue,
remove_queue_mes_on_reset_option() re-enters reset_queues_mes() and
escalates to a full GPU reset via kfd_hws_hang(), or leaves is_active set
when amdgpu_gpu_recovery=3D0.

Since amdgpu_mes_suspend() and amdgpu_mes_resume() are no-ops when
unsupported, wrapping the fallback removal in suspend and resume avoids
this on older firmware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217160011.1506=
2-1-gang.ba@amd.com?part=3D1
