Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E106606A693
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIkO8R80
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 058F910E2FE;
	Mon,  7 Dec 2026 04:25:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B87610E2FE
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 04:25:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9B5F561B6D;
 Mon,  7 Dec 2026 04:25:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418821F00A07;
 Mon,  7 Dec 2026 04:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796617526;
 bh=kZj5/3KvrVRdv2C+ODOq3LTQxPL6v/0BSwZg/1lqMzo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OIkO8R80uf3e4sSy4uO2n5sCctQySfBkkJ9Zv8nWr53/3VvTcxfkrplwIFFKrEt2C
 JOCX74N1c1nLkyIbVg1wBvZSobf7/iz+2vtzjSpo+qPcuPy4596SbLVaQrLYjLfN8S
 lUY48ObYi/lCJLtqufJDGe6K3PZMXhRvA4TxhDF5UD5I9uiawK6aQmq4SVzV1kVplw
 fKl8ym1BQoVQh4kTPnsCvb+3yOeNqGDFcfiv0K4wWQIEol7OgHcWh+D3oGKIBmnJgr
 SfF38LyRP20tVz4Xt/5F16xnINU9GjoJp5Jm5TSwa+OHSlbk1OTMwIZjHChQJW/Tn7
 cAq/Q6yHCrXxA==
Message-ID: <sashiko-outbox-253263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: use disable_delayed_work_sync() for
 hang_detect_work teardown
To: "Harsh Parmar" <kaii02ctf@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261206102121.403566-1-kaii02ctf@gmail.com>
References: <20261206102121.403566-1-kaii02ctf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:25:25 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: disable_delayed_work_sync() before fence wait
  deadlocks teardown
--

commit 465deb03afc9df645f0a9ba4a9a7f0c8fd8f3f94
Author: Harsh Parmar <kaii02ctf@gmail.com>

drm/amdgpu: use disable_delayed_work_sync() for hang_detect_work teardown

This patch replaces cancel_delayed_work_sync() with
disable_delayed_work_sync() on queue->hang_detect_work in
amdgpu_userq_destroy() to stop IRQ handlers from re-queueing the work
before the doorbell is detached.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index ed6f3b67e8720..57589737cfa52 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -550,10 +550,11 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mg=
r, struct amdgpu_usermode_que
>  	trace_amdgpu_userq_destroy_start(queue);
> =20
>  	cancel_delayed_work_sync(&uq_mgr->resume_work);
> -	/* Cancel before taking userq_mutex: cancel_delayed_work_sync() waits
> -	 * for any running instance, which itself takes userq_mutex.
> +	/* Disable before taking userq_mutex: disable_delayed_work_sync() waits
> +	 * for any running instance, which itself takes userq_mutex, and
> +	 * atomically prevents the IRQ handler from re-queueing the work.
>  	 */
> -	cancel_delayed_work_sync(&queue->hang_detect_work);
> +	disable_delayed_work_sync(&queue->hang_detect_work);
> =20
>  	mutex_lock(&uq_mgr->userq_mutex);
>  	amdgpu_userq_wait_for_last_fence(queue);

[Severity: High]
Can calling disable_delayed_work_sync() on queue->hang_detect_work before
amdgpu_userq_wait_for_last_fence() hang teardown permanently?

amdgpu_userq_wait_for_last_fence() waits uninterruptibly with no timeout
in dma_fence_wait(f, false), relying on amdgpu_userq_hang_detect_work()
to reset a hung queue and force-complete queue->last_fence.  Once
disable_delayed_work_sync() runs, later queue_delayed_work() calls fail.

While commit 38f4fe785b5d ("drm/amdgpu: cancel hang_detect_work before
taking userq_mutex") already broke recovery for an already-hung queue,
disabling the work also drops re-arming during the wait when an earlier
fence completes in amdgpu_userq_process_fence_irq() or on a priv fault.

If queue->last_fence then hangs, amdgpu_userq_destroy() stays stuck in
D-state holding uq_mgr->userq_mutex, wedging teardown and stalling TTM
eviction in amdgpu_eviction_fence_suspend_worker().

Waiting in amdgpu_userq_wait_for_last_fence(queue) before calling
disable_delayed_work_sync() and before locking uq_mgr->userq_mutex
preserves hang recovery while avoiding both the lockdep inversion and
IRQ re-queueing, since queue->last_fence cannot change once kref hits 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102121.4035=
66-1-kaii02ctf@gmail.com?part=3D1
