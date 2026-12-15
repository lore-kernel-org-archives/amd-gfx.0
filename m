Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707A1606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3xlhC1Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BFE810E54F;
	Tue, 15 Dec 2026 03:23:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33B3110E54F;
 Tue, 15 Dec 2026 03:23:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7012436AF;
 Tue, 15 Dec 2026 03:23:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB0D1F00936;
 Tue, 15 Dec 2026 03:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797304990;
 bh=EvVJIQzyRYlayIR5vOylNgPfmrtTw6sFCAJzMjRPYeY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=K3xlhC1QPGmCb9ifJq/xoVvw5/M+HBvbty4i02U++xRsT33iUE7cVrXZaDsMHyxNY
 XniwNR/5d1MpMhiEs///SIhdXgTtKnS+cWVlA4/ISr21Pgquip9YIdWDWDO9+J+JCh
 7WhGDxP+VrgXJxOt7WCWz146wxxZ5185DSw9TxmYAydIEz6ZXKcl9Ki2ZDPs0OvaPF
 Itd+lmJ5Wmrt9hgy1n/pSDmAJYJetdDPq4j52oiHtzqYXf1TuTILmZSKGL6/4r8aSm
 RsQjK2O84iJ4d4nU9h/YDd8Uw6t/AUFsNwSyHtkjfY5ozaXov7vbRFSvR2d0t5VVDU
 oTA4gsWhIkIRw==
Message-ID: <sashiko-outbox-269915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdgpu: cancel SR-IOV bad-page works in
 fini_hw before teardown
To: "Ziheng Wei" <zihengw03@163.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215030755.276310-2-zihengw03@163.com>
References: <20261215030755.276310-1-zihengw03@163.com>
 <20261215030755.276310-2-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:23:10 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/amdgpu: concurrent replay of SR-IOV bad-page works breaks
  PF2VF handshake
- [Medium] drm/amdgpu: amdgpu_device_suspend() drops queued bad-page
  works on cancel
- [Medium] drm/amdgpu: amdgpu_device_suspend() early exits stall
  deferred bad-page works
- [Medium] drm/amdgpu: amdgpu_device_resume() early exits stall deferred
  bad-page works
- [Medium] drm/amdgpu: amdgpu_device_suspend() unwind replays bad-page
  work out of runtime
- [Medium] drm/amdgpu: 1-byte xchg() on bool pending flags breaks
  non-x86 builds
- [Low] drm/amdgpu: duplicate open-coded lockless bad-page work state
  machine
--

commit 76e0dd476250aa90e950f970f218e14fc9dbf9ee
Author: Ziheng Wei <zihengw03@163.com>

drm/amdgpu: cancel SR-IOV bad-page works in fini_hw before teardown

This commit consolidates the SR-IOV bad-page work handlers into
amdgpu_virt.c, initializes them once in amdgpu_virt_init(), and cancels
them during hardware teardown and suspend while deferring notifications
that arrive during suspend into pending flags for later replay.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 557292ea265f7..bdef55f7bda68 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -4664,11 +4672,13 @@ int amdgpu_device_suspend(struct drm_device *dev,=
 bool notify_clients)
> =20
>  	amdgpu_vm_flush_entities(adev);
> =20
> -	adev->in_suspend =3D true;
> +	WRITE_ONCE(adev->in_suspend, true);
> =20
>  	if (amdgpu_sriov_vf(adev)) {
>  		if (!adev->in_runpm)
>  			amdgpu_amdkfd_suspend_process(adev);
> +		cancel_work_sync(&adev->virt.req_bad_pages_work);
> +		cancel_work_sync(&adev->virt.handle_bad_pages_work);
>  		amdgpu_virt_xchg_stop_work(adev);
>  		r =3D amdgpu_virt_request_full_gpu(adev, false);
>  		if (r)

[Severity: Medium]
Can discarding the return value of cancel_work_sync() permanently drop an
already-acknowledged bad-page notification?

When IDH_RAS_BAD_PAGES_NOTIFICATION arrives right before suspend, the
mailbox IRQ handler ACKs the host, clears req_bad_pages_pending back to
false, and queues req_bad_pages_work.  If suspend cancels that work before
it starts executing, the worker never sets req_bad_pages_pending again:

CPU0 (suspend)                    CPU1 (mailbox IRQ)
                                  xgpu_nv_mailbox_rcv_irq()
                                    xgpu_nv_mailbox_send_ack()
                                    req_bad_pages_pending =3D true
                                    !in_suspend && xchg(..., false)
                                    schedule_work(&req_bad_pages_work)
amdgpu_device_suspend()
  in_suspend =3D true
  cancel_work_sync(&req_bad_pages_work)  <-- dequeues work, returns true
                                             (return value ignored)

On resume, req_bad_pages_pending is false and amdgpu_device_resume() never
calls amdgpu_virt_request_bad_pages(), so the newly retired VRAM pages are
never queried or reserved.  On suspend unwind, a canceled
handle_bad_pages_work is similarly lost.

[Severity: Medium]
Do the early error returns in amdgpu_device_suspend() leave adev->in_suspend
stuck at true and skip the pending bad-page replay?

If amdgpu_virt_request_full_gpu(adev, false) fails here, or if a recovery
step in the unwind path (such as amdgpu_userq_resume() or
amdgpu_virt_request_full_gpu(adev, true)) returns an error, the function
returns r directly before clearing adev->in_suspend and replaying the
pending flags.  Deferred and future SR-IOV bad-page notifications then
remain stalled while vf2pf_work stays stopped.

> @@ -4768,7 +4778,15 @@ int amdgpu_device_suspend(struct drm_device *dev, =
bool notify_clients)
>  		}
>  	}
> =20
> -	adev->in_suspend =3D adev->in_s0ix =3D adev->in_s3 =3D false;
> +	WRITE_ONCE(adev->in_suspend, false);
> +	if (amdgpu_sriov_vf(adev) && !READ_ONCE(adev->shutdown)) {
> +		if (xchg(&adev->virt.req_bad_pages_pending, false))
> +			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (xchg(&adev->virt.handle_bad_pages_pending, false))
> +			schedule_work(&adev->virt.handle_bad_pages_work);
> +	}
> +	adev->in_s0ix =3D false;
> +	adev->in_s3 =3D false;
> =20
>  	return r;
>  }

[Severity: Medium]
Does this unwind path replay runtime bad-page workers while the VF is still
out of SR-IOV runtime mode?

Earlier in amdgpu_device_suspend(), amdgpu_virt_request_full_gpu(adev,
false) clears AMDGPU_SRIOV_CAPS_RUNTIME, and unwind_sriov calls
amdgpu_virt_request_full_gpu(adev, true) without a matching
amdgpu_virt_release_full_gpu(adev, true).  Scheduling req_bad_pages_work
here sends IDH_REQ_RAS_BAD_PAGES while still holding exclusive full-GPU
access, and the host's IDH_RAS_BAD_PAGES_READY reply is then dropped by the
mailbox IRQ handler because amdgpu_sriov_runtime(adev) is false.

> @@ -4909,7 +4927,13 @@ int amdgpu_device_resume(struct drm_device *dev, b=
ool notify_clients)
>  	}
> =20
>  	amdgpu_vram_mgr_clear_reset_blocks(adev);
> -	adev->in_suspend =3D false;
> +	WRITE_ONCE(adev->in_suspend, false);
> +	if (amdgpu_sriov_vf(adev) && !READ_ONCE(adev->shutdown)) {
> +		if (xchg(&adev->virt.req_bad_pages_pending, false))
> +			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (xchg(&adev->virt.handle_bad_pages_pending, false))
> +			schedule_work(&adev->virt.handle_bad_pages_work);
> +	}
> =20
>  	if (amdgpu_acpi_smart_shift_update(adev, AMDGPU_SS_DEV_D0))
>  		dev_warn(adev->dev, "smart shift update failed\n");

[Severity: Medium]
Can early error returns in amdgpu_device_resume() leave adev->in_suspend
set after SR-IOV runtime mode has already been restored?

At the exit label, amdgpu_device_resume() calls
amdgpu_virt_xchg_start_work() and amdgpu_virt_release_full_gpu(adev, true),
restoring AMDGPU_SRIOV_CAPS_RUNTIME, and then returns early if r is
non-zero (for example when amdgpu_amdkfd_resume_process() fails).  Because
adev->in_suspend is never cleared, deferred and subsequent bad-page
interrupts are latched into the pending flags and never scheduled.

[Severity: Medium]
Does scheduling req_bad_pages_work and handle_bad_pages_work back-to-back
break the two-stage PF2VF bad-page handshake?

Both pending flags can be set while adev->in_suspend is true, and both
amdgpu_virt_req_bad_pages_work() and amdgpu_virt_handle_bad_pages_work()
acquire only a shared read lock via down_read_trylock(&adev->reset_domain->=
sem),
allowing them to run concurrently:

CPU0 (kworker)                   CPU1 (kworker)
amdgpu_virt_req_bad_pages_work() amdgpu_virt_handle_bad_pages_work()
  down_read_trylock(sem)           down_read_trylock(sem)
  amdgpu_virt_xchg_stop_work()
  amdgpu_virt_request_bad_pages()
                                   amdgpu_virt_xchg_stop_work()
                                   amdgpu_virt_xchg_start_work()
                                     <-- reads PF2VF during host update

This lets handle_bad_pages_work read PF2VF and re-arm vf2pf_work while the
host is populating bad pages into the shared exchange region, risking torn
bad-page data, PF2VF checksum mismatches, and spurious FED/GPU resets.  The
same concurrent replay occurs on the amdgpu_device_suspend() unwind path,
and amdgpu_device_resume() has also already called
amdgpu_virt_xchg_start_work() before replaying handle_bad_pages_pending.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_virt.h
> index 7b00667581190..942f094bb6bdc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
> @@ -319,6 +319,8 @@ struct amdgpu_virt {
>  	struct work_struct		flr_work;
>  	struct work_struct		req_bad_pages_work;
>  	struct work_struct		handle_bad_pages_work;
> +	bool				req_bad_pages_pending;
> +	bool				handle_bad_pages_pending;
> =20
>  	struct amdgpu_mm_table		mm_table;
>  	const struct amdgpu_virt_ops	*ops;

[Severity: Medium]
Will calling xchg() on these 1-byte bool fields break builds on non-x86
architectures?

DRM_AMDGPU has no architecture restriction in Kconfig, and architectures
that do not implement 1-byte xchg() -- such as sparc64
(arch/sparc/include/asm/cmpxchg_64.h), sparc32, and 32-bit ARM with
CONFIG_CPU_V6 (arch/arm/include/asm/cmpxchg.h) -- fail to link with an
undefined reference to __xchg_called_with_bad_pointer or __bad_xchg.
Using atomic_t with atomic_set()/atomic_xchg() or unsigned long flags with
set_bit()/test_and_clear_bit() would be portable across all architectures.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_ai.c
> index 77c9119651b5a..fd5cb4875726c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c

[ ... ]

> @@ -370,13 +339,23 @@ static int xgpu_ai_mailbox_rcv_irq(struct amdgpu_de=
vice *adev,
>  	switch (event) {
>  	case IDH_RAS_BAD_PAGES_READY:
>  		xgpu_ai_mailbox_send_ack(adev);
> -		if (amdgpu_sriov_runtime(adev))
> -			schedule_work(&adev->virt.handle_bad_pages_work);
> +		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
> +			WRITE_ONCE(adev->virt.handle_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (!READ_ONCE(adev->in_suspend) &&
> +			    xchg(&adev->virt.handle_bad_pages_pending, false))
> +				schedule_work(&adev->virt.handle_bad_pages_work);
> +		}
>  		break;
>  	case IDH_RAS_BAD_PAGES_NOTIFICATION:
>  		xgpu_ai_mailbox_send_ack(adev);
> -		if (amdgpu_sriov_runtime(adev))
> -			schedule_work(&adev->virt.req_bad_pages_work);
> +		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
> +			WRITE_ONCE(adev->virt.req_bad_pages_pending, true);
> +			smp_mb(); /* Order pending store before in_suspend re-check */
> +			if (!READ_ONCE(adev->in_suspend) &&
> +			    xchg(&adev->virt.req_bad_pages_pending, false))
> +				schedule_work(&adev->virt.req_bad_pages_work);
> +		}
>  		break;

[Severity: Low]
This open-coded lockless pending/barrier/xchg sequence is duplicated four
times across xgpu_ai_mailbox_rcv_irq() and xgpu_nv_mailbox_rcv_irq(), and
the corresponding in_suspend re-deferral, cancellation, and replay blocks
are also duplicated across amdgpu_virt.c and amdgpu_device.c.  Since these
are cold RAS and power-management paths, moving scheduling, cancellation,
and replay into shared helpers in amdgpu_virt.c synchronized with an
IRQ-safe spinlock would eliminate the duplication and avoid fragile
open-coded lockless ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215030755.2763=
10-1-zihengw03@163.com?part=3D2
