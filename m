Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F5B607C694
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 17:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgJbuend
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85B3610F8B5;
	Mon, 21 Dec 2026 17:33:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A42C610F8B5;
 Mon, 21 Dec 2026 17:33:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8DCB845369;
 Mon, 21 Dec 2026 17:33:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5106F1F000E4;
 Mon, 21 Dec 2026 17:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797874389;
 bh=ednIE1felZuYIJmIzGLYYJdrmNmdGV8krswPq18SdEk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hgJbuendys+BTKjE8cSCUDxciyLmskpqU4HkylPFfKQm7mvDnREuXjejU1HRRrQPj
 2XBOglDXpBSiHbtM9Dy7hngvsqJVVa8YLvJBQ9PB121ngA3n7I6v/uHQkpP+9DFQ2c
 1oOz9M7ntvpuBhsSqlXit2ZkpnPjwBysJq+9YwIuZMtqdUsm4ARrq8gSBHysOKAt1Z
 7zgI5aChqgaTFQ8sNc5UDCdJl21rPzapKn4Cx62NEMq9KNPIlwtDkrl7vDWWSh6loG
 wNw7Bbo3H3mhFkuHMhrlsDUqCcpvf4Bf469yDdnZEaVZEjEdZ6wgIOF2SMlN1XPcMr
 syO6mhBKQAP0A==
Message-ID: <sashiko-outbox-282102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amdgpu: reserve root PD fence slots for
 userq eviction-fence rearm
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-62-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-62-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:33:08 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: backport double-counts TTM_NUM_MOVE_FENCES in
  amdgpu_vm_lock_pd()
--

commit 577d436b86848be3ae17669ee3363def6e3ee958
Author: Vitaly Prosyak <vitaly.prosyak@amd.com>

drm/amdgpu: reserve root PD fence slots for userq eviction-fence rearm

This commit increases the caller-requested fence slot count passed to
amdgpu_vm_lock_pd() in amdgpu_userq_vm_validate_and_restore_queue() from 1
to TTM_NUM_MOVE_FENCES + 1.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 6f461608c1e29..bf24cbe189a5c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -1041,7 +1041,11 @@ amdgpu_userq_vm_validate_and_restore_queue(struct =
amdgpu_userq_mgr *uq_mgr)
>  retry_lock:
>  	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 0);
>  	drm_exec_until_all_locked(&exec) {
> -		ret =3D amdgpu_vm_lock_pd(vm, &exec, 1);
> +		/*
> +		 * Rearm adds one BOOKKEEP fence and validation may queue move fences
> +		 * on the root PD BO, so reserve caller-side slots accordingly.
> +		 */
> +		ret =3D amdgpu_vm_lock_pd(vm, &exec, TTM_NUM_MOVE_FENCES + 1);
>  		drm_exec_retry_on_contention(&exec);
>  		if (unlikely(ret))
>  			goto unlock_all;

[Severity: Medium]
Does this backport double-count TTM_NUM_MOVE_FENCES on the root PD
reservation object?

This tree already contains commit 8d7596781e79 ("drm/amdgpu/vm: reserve
TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd"), upstream commit 27612b9588d3
("drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd").

In this branch, amdgpu_vm_lock_pd() already passes
2 + TTM_NUM_MOVE_FENCES + num_fences to drm_exec_prepare_obj(), so passing
TTM_NUM_MOVE_FENCES + 1 here reserves 19 fence slots instead of 11.

In dma_resv_reserve_fences(), requesting 19 slots instead of 11 doubles
the initial dma_resv_list allocation from 16 to 32 slots and triggers
reallocation earlier on existing tables.  The added comment also
contradicts amdgpu_vm_lock_pd() and its other callers in this tree.

Since that commit already resolves the root PD move-fence shortage
centrally, this backport should be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-62-sashal@kernel.org?part=3D1
