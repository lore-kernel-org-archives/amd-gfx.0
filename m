Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A61606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 07:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAau62FI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A66BA10ED20;
	Mon, 28 Dec 2026 07:00:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7A7310ED20
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 06:59:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 42D4A60DED;
 Mon, 28 Dec 2026 06:59:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC01B1F000D9;
 Mon, 28 Dec 2026 06:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798441197;
 bh=Fm1JKDwMAaTmdNUrpJwjegkDaZHJ48prrzRsCyB3GXo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IAau62FIQ4UhvvG4dS3R4mv+BtaNsq47ZWXIJngfIpKn6gcY+AoxnmrTwtph1nkuV
 0p1PFzWRKGw5iQfJHG2ZojbncNpUaZWWnHy4/3ICe7u+8Meb2kexN5aUjz1LeLaEkV
 Y107XaEDk3oYaUMpQOIwOvdSKa2xd/3p30D572WwWdtuFSOjsNPezoStMdoe2sPIi8
 vFtVyHArUhNXkr5AkMUUcqlnfXAbfUkhmi4OEtL85QAAQ0emdteud3joJBrjaXSChx
 b5QLbuo99ahfSIdVWplD7ge+mEAvb77zgIG3JAOqwziMF/xVIBTk/ySoyT0rQCgtXB
 Cp+Yl4xDmBOsg==
Message-ID: <sashiko-outbox-290089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch
To: "Amber Lin" <amber.lin@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261228064550.3078996-1-amber.lin@amd.com>
References: <20261228064550.3078996-1-amber.lin@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:59:56 +0000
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
- [High] drm/amdkfd: dropping dqm_lock in clean_process_queues_cpsch()
  breaks exclusion
--

commit b1b9d1df6e7b26b3386bf98677199944e8e1878a
Author: Amber Lin <amber.lin@amd.com>

drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch

This commit drops dqm_lock() around hqd_gfx_clean_fault() in
clean_process_queues_cpsch() when adev->gfx.enable_cleaner_shader is set,
to avoid a self-deadlock when enforce isolation halts the KFD scheduler.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index 676484df4c426..8535c475e0d99 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -1693,7 +1693,22 @@ static int clean_process_queues_cpsch(struct devic=
e_queue_manager *dqm,
>  			    false);
> =20
>  	if (!retval) {
> -		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +		/* The fault cleaner runs a shader through a direct IB submission
> +		 * on the GFX ring. With enforce isolation enabled (
> +		 * adev->gfx.enable_cleaner_shader =3D true), the ring's begin_use
> +		 * handler stops the KFD scheduler, which ends up in halt_cpsch()
> +		 * and takes the (non-recursive) DQM lock. Holding the lock here
> +		 * would deadlock against ourselves, so drop it while the shader
> +		 * runs. Meanwhile, with enforce isolation enabled, only one process
> +		 * can run, which is gfx, so it's safe to drop the dqm lock until
> +		 * hqd_gfx_clean_fault finishes.
> +		 */
> +		if (dqm->dev->adev->gfx.enable_cleaner_shader) {
> +			dqm_unlock(dqm);
> +			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +			dqm_lock(dqm);
> +		} else
> +			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
>  		retval =3D map_queues_cpsch(dqm);
>  	}
>  	up_read(&dqm->dev->adev->reset_domain->sem);

[Severity: High]
Can dropping dqm_lock(dqm) around hqd_gfx_clean_fault() allow KFD queues to
be remapped before the fault-cleaner shader finishes?

adev->gfx.enable_cleaner_shader is a static firmware capability flag set at
init time (for example in gfx_v9_4_3_sw_init()), not whether enforce
isolation is active.  Enforce isolation is controlled per partition by
adev->enforce_isolation[idx], which defaults to
AMDGPU_ENFORCE_ISOLATION_DISABLE.

When enforce isolation is disabled,
amdgpu_gfx_enforce_isolation_ring_begin_use() never calls halt_cpsch(), so
dqm->sched_halt stays false across hqd_gfx_clean_fault():

CPU0 (interrupt_wq)              CPU1 (KFD ioctl)
clean_process_queues_cpsch()
  unmap_queues_cpsch()
  dqm_unlock(dqm)
                                 create_queue_cpsch()
                                   dqm_lock(dqm)
                                   execute_queues_cpsch()
                                     map_queues_cpsch() <-- remaps queues
                                   dqm_unlock(dqm)
  hqd_gfx_clean_fault()
    gfx_v9_clean_shaders() <-- waves already running

That defeats the TCP XNACK scoreboard workaround from commit a6332b847187
("drm/amdkfd: Fix TCP XNACK scoreboard reset race"), allowing unrelated
waves to inherit stale XNACK state and silently drop VMEM operations.

Even with enforce isolation enabled,
amdgpu_gfx_enforce_isolation_ring_begin_use() can sleep in
amdgpu_gfx_enforce_isolation_wait_for_kfd() before calling halt_cpsch(),
leaving a window to remap queues.

Also, gfx_v9_clean_shaders() submits per XCC on compute_ring[] (not the
GFX ring) and waits on each fence, so ring end_use after XCC 0 can
schedule amdgpu_gfx_enforce_isolation_handler() to unhalt KFD before the
remaining XCCs are cleaned.

Holding a KFD-side halt or cleaning guard across the dqm_lock(dqm) drop
would keep queues unmapped until hqd_gfx_clean_fault() completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228064550.3078=
996-1-amber.lin@amd.com?part=3D1
