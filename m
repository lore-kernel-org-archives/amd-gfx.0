Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B1A606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5jWPIzi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5988010E828;
	Mon, 14 Dec 2026 21:26:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8024210E828;
 Mon, 14 Dec 2026 21:26:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3C4F743D8F;
 Mon, 14 Dec 2026 21:26:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3CBC1F00936;
 Mon, 14 Dec 2026 21:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797283595;
 bh=H+XeOH+KtDRYRvVVSZhJ87NWBQ4Yx0Zw2bMvCTVr7KY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N5jWPIziPwBRbcaWiGcUEWUo+BZH0JPPSNozCQW2IU06T8gDu9MxXoUswExWq8YiW
 f9JsCCXxlsxEQ3N9slCmcAclVB2onEMoBxeEJ4/OC9PqhM6PCWvhDDlfwhig4hVpw9
 xAs2Dp/Ro+oGVQTQ/7hK+wYPhkVniZxBgih+b/zWAtXtmpM2jYfwzwz+JiCFxVDoPV
 kYhWdF5WmUI/wzSvZH7MNt6TX4u8gN+Aeih+1tHL7vBPlwUbWd3C0lmD7f9O2EqRK1
 9Tgw3hhPDHnPazTCjZO1QSq4neSY1vdP5y0IrJyT9QUCziYcPhCSKnsJ7/VCazdAYn
 xBADx/Ve7fV+A==
Message-ID: <sashiko-outbox-269488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] drm/amdgpu: queue the devcoredump worker once
 the recovery is done
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-2-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v5-2-20eb1499f00b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 21:26:34 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: teardown race in amdgpu_coredump_fini() against
  reset_domain->wq
- [Medium] drm/amdgpu: coredump worker reads VRAM after failed health
  check or ASIC reset
- [Medium] drm/amdgpu: amdgpu_job_timedout() queues coredump early on
  RAS recovery yield
- [Low] drm/amdgpu: race on adev->coredump and duplicate coredump_work
  queueing
--

commit acb5e7bd403315b4fa9d0f26876ae41da052a6d1
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: queue the devcoredump worker once the recovery is done

This commit defers queueing adev->coredump_work until after GPU recovery
completes in amdgpu_job_timedout() and amdgpu_device_gpu_recover(), and
queues any pending coredump in amdgpu_coredump_fini() before flushing
the worker.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index f093f924986be..46f21db293cb8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -634,8 +637,12 @@ void amdgpu_coredump(struct amdgpu_device *adev, boo=
l skip_vram_check,
>  	struct amdgpu_ring *ring;
>  	int i, idx;
> =20
> -	/* No need to generate a new coredump if there's one in progress alread=
y. */
> -	if (work_busy(&adev->coredump_work))
> +	/*
> +	 * No need to generate a new coredump if there's one in progress
> +	 * already, either waiting for the recovery to finish or being
> +	 * formatted.
> +	 */
> +	if (adev->coredump || work_busy(&adev->coredump_work))
>  		return;
> =20
>  	if (job && job->pasid)
> @@ -717,14 +724,26 @@ void amdgpu_coredump(struct amdgpu_device *adev, bo=
ol skip_vram_check,
>  	 * from a single thread)
>  	 */
>  	adev->coredump =3D coredump;
> -	/* Kick off coredump formatting to a worker thread. */
> -	queue_work(system_dfl_wq, &adev->coredump_work);
> =20
>  	drm_info(dev, "AMDGPU device coredump file has been created\n");
>  	drm_info(dev, "Check your /sys/class/drm/card%d/device/devcoredump/data=
\n",
>  		 dev->primary->index);
>  }
> =20
> +/**
> + * amdgpu_coredump_queue - format a captured coredump
> + * @adev: amdgpu_device pointer
> + *
> + * The worker that formats the coredump reads the GPU, so it is only que=
ued
> + * once the recovery from the hang has finished. Called after that recov=
ery,
> + * whether or not a coredump was captured.
> + */
> +void amdgpu_coredump_queue(struct amdgpu_device *adev)
> +{
> +	if (adev->coredump)
> +		queue_work(system_dfl_wq, &adev->coredump_work);
> +}
> +

[Severity: Low]
Can the plain reads of adev->coredump in amdgpu_coredump() and
amdgpu_coredump_queue() race with adev->coredump =3D NULL at the end of
amdgpu_devcoredump_deferred_work(), and re-queue coredump_work while it
is already running?

Because adev->coredump is only cleared after formatting completes while
the workqueue clears WORK_STRUCT_PENDING_BIT as soon as the worker
starts, a second amdgpu_coredump_queue() call sees adev->coredump still
non-NULL and schedules a spurious no-op second run.  This happens on
every job timeout that falls back to a full reset, where
amdgpu_device_gpu_recover() queues the worker at end_reset: and
amdgpu_job_timedout() then re-acquires hive->hive_lock and calls
amdgpu_coredump_queue() again at exit:.

Consuming adev->coredump via xchg(&adev->coredump, NULL) at the start of
amdgpu_devcoredump_deferred_work() with READ_ONCE()/WRITE_ONCE() in the
callers, and skipping the duplicate queue pass in amdgpu_job_timedout()
when amdgpu_device_gpu_recover() already ran, would avoid both the data
race and the extra workqueue round-trip.

>  void amdgpu_coredump_init(struct amdgpu_device *adev)
>  {
>  	INIT_WORK(&adev->coredump_work, amdgpu_devcoredump_deferred_work);
> @@ -733,6 +752,7 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
>  void amdgpu_coredump_fini(struct amdgpu_device *adev)
>  {
>  	/* Finish deferred coredump formatting before HW/IP teardown. */
> +	amdgpu_coredump_queue(adev);
>  	flush_work(&adev->coredump_work);
>  }
>  #endif

[Severity: Medium]
Is amdgpu_coredump_fini() safe against a concurrent reset on
adev->reset_domain->wq during device removal?

amdgpu_device_fini_hw() calls amdgpu_coredump_fini() while
adev->reset_domain->wq is still active (it is only destroyed later in
amdgpu_device_fini_sw()).  Reset workers such as
amdgpu_amdkfd_reset_work() and amdgpu_userq_mgr_reset_work() do not
check drm_dev_enter() or set AMDGPU_SKIP_COREDUMP, so they can race
with teardown:

CPU0 (pci_remove)                 CPU1 (reset_domain->wq)
amdgpu_device_fini_hw()
  amdgpu_coredump_fini()
    amdgpu_coredump_queue()
    flush_work(&coredump_work)
                                  amdgpu_amdkfd_reset_work()
                                    amdgpu_device_gpu_recover()
                                      amdgpu_coredump()
                                      amdgpu_coredump_queue()
  amdgpu_device_ip_fini_early()
  amdgpu_device_fini_sw()
                                  amdgpu_devcoredump_deferred_work()
                                    <-- runs during/after teardown

In the reverse ordering, amdgpu_coredump_fini() reads adev->coredump
without synchronization while amdgpu_coredump() is writing it mid-reset
and queues coredump_work before recovery finishes.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index d0ed92761ef94..babdc2aed9ad2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c

[ ... ]

> @@ -5923,6 +5924,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device=
 *adev,
>  	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
>  	amdgpu_ras_post_reset(adev, &device_list);
>  end_reset:
> +	/* Format the coredumps taken during the reset now that it is done. */
> +	list_for_each_entry(tmp_adev, &device_list, reset_list)
> +		amdgpu_coredump_queue(tmp_adev);
> +
>  	if (hive) {
>  		mutex_unlock(&hive->hive_lock);
>  		amdgpu_put_xgmi_hive(hive);

[Severity: Medium]
Should amdgpu_coredump_queue() avoid reading GPU VRAM when
amdgpu_device_health_check() or amdgpu_device_asic_reset() failed?

If amdgpu_device_health_check() fails because the device is lost from
the PCIe bus, amdgpu_device_gpu_recover() jumps directly to end_reset:
without unplugging the DRM device or setting adev->no_hw_access.
Similarly, a failed amdgpu_device_asic_reset() jumps to reset_unlock:
leaving IP blocks suspended and skipping amdgpu_device_gpu_resume(), and
amdgpu_job_timedout() also falls through to exit: when
amdgpu_device_gpu_recover() returns an error.

Unconditionally queueing coredump_work on those error paths makes the
worker perform BAR0 memcpy_fromio(), HDP invalidation, and
mmMM_INDEX/mmMM_DATA loops under mmio_idx_lock against a bus-lost or
suspended GPU, risking PCIe completion timeout stalls, lockups, or
0xffffffff garbage in the dumped IBs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 8689a3c933b27..0efb3a4c57c89 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c

[ ... ]

> @@ -190,6 +197,13 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(s=
truct drm_sched_job *s_job)
>  	}
> =20
>  exit:
> +	/*
> +	 * The recovery is done, so the coredumps can be formatted, which reads
> +	 * the GPU. Don't pass the job, which the recovery may have freed.
> +	 */
> +	if (!amdgpu_sriov_vf(adev))
> +		amdgpu_job_core_dump(adev, NULL, true);
> +
>  	amdgpu_vm_put_task_info(ti);
>  	drm_dev_exit(idx);
>  	/* This is needed to add the job back to the pending list */

[Severity: Medium]
Will this queue coredump_work before the GPU reset when
amdgpu_device_gpu_recover() yields to RAS recovery?

When a job timeout coincides with a RAS error state on bare metal,
amdgpu_device_gpu_recover() returns 0 early to yield to
ras->recovery_work without resetting the GPU or reaching end_reset:.
amdgpu_job_timedout() then falls through to exit: and queues
coredump_work right as RAS recovery runs:

CPU0 (reset_domain->wq)           CPU1 (system_dfl_wq)
amdgpu_job_timedout()
  amdgpu_job_core_dump(..., false)
  amdgpu_device_gpu_recover()
    -> yields to RAS, returns 0
  amdgpu_job_core_dump(..., true)
    -> queues coredump_work
amdgpu_ras_do_recovery()
  amdgpu_device_gpu_recover()     amdgpu_devcoredump_deferred_work()
                                    <-- reads VRAM during RAS reset

Leaving the coredump queued for amdgpu_ras_do_recovery()'s end_reset:
path instead of queueing it on a yielded recovery would keep the worker
from racing with the RAS reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v5-0-20eb1499f00b@gmail.com?part=3D2
