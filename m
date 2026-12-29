Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA20606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laou/yym
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74FD810E6EB;
	Tue, 29 Dec 2026 15:27:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AACF10E6EB
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 15:27:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4A74761301
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 15:27:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23C81F000DA;
 Tue, 29 Dec 2026 15:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798558041;
 bh=RizEKqKuZJTqVqTAZhPV9MAdrxSCPo0c/LRJMEU2BkQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=laou/yymHU6deRYZUatZF/OUnALVE4q/x6IvKOLdSeailGqZ2HQcwwBFnGJbu4XH3
 VbBnMYru+WyReQBFeQxJsQvubLjVGnWaTo0bGd/kwkk0+f8k5xrwl3wJkNFd8nnjEf
 Ouq4wjKi8FCIlPUb5olRfFZBK7gKK74eN2GjZrHE89xnXEyznNZSHBWzot9yB0tVaz
 lvXmZIjYEHUEhqXT3XjzRfD9tz5w9DaUsSL/PQEe73Lsw7ZAn9cHj+LHtWwhdaOtZg
 q4IY8qNyo0d9WnnbJC19e3S5wGNZtGp2oeP+Rd5pckx4Q25PlPjz2RsgP40nzI5WTl
 j7QxgmmMNTxmQ==
Message-ID: <sashiko-outbox-291733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: ignore writeback connectors in runtime idle
 display check
To: "Mario Limonciello" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261229-fdo-6383-v1-1-950f56d961e0@kernel.org>
References: <20261229-fdo-6383-v1-1-950f56d961e0@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:27:20 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: runtime suspend races with deferred writeback BO
  cleanup
--

commit 28bf751ec58cf9a0fb7b43a3a0ed62524c302e9e
Author: Mario Limonciello <superm1@kernel.org>

drm/amdgpu: ignore writeback connectors in runtime idle display check

This commit skips DRM_MODE_CONNECTOR_WRITEBACK connectors during the
connected-connector check in amdgpu_runtime_idle_check_display() so that a
probed writeback connector does not block runtime suspend once all CRTCs are
inactive.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_drv.c
> index 5bd34ee2717b1..f2a3a93e8dc89 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2826,6 +2826,9 @@ static int amdgpu_runtime_idle_check_display(struct=
 device *dev)
>  			mutex_lock(&drm_dev->mode_config.mutex);
>  			drm_connector_list_iter_begin(drm_dev, &iter);
>  			drm_for_each_connector_iter(list_connector, &iter) {
> +				if (list_connector->connector_type =3D=3D DRM_MODE_CONNECTOR_WRITEBA=
CK)
> +					continue;
> +
>  				if (list_connector->status =3D=3D connector_status_connected) {
>  					ret =3D -EBUSY;
>  					break;

[Severity: Medium]
Can runtime suspend now race with deferred writeback BO cleanup on
system_long_wq?

amdgpu_dm_wb_prepare_job() pins and GART-binds the writeback BO without
taking a runtime PM reference.  drm_writeback_signal_completion() defers
job->cleanup_work to system_long_wq, and amdgpu_dm_atomic_commit_tail()
drops the CRTC runtime PM reference without flushing it.

CPU0 (commit / runtime PM)    kworker (system_long_wq)
amdgpu_dm_wb_prepare_job()
  wb_bo_pin()
...
drm_writeback_signal_completion()
  queue_work(system_long_wq, ...)
amdgpu_dm_atomic_commit_tail()
  pm_runtime_put_autosuspend()
amdgpu_pmops_runtime_suspend()
  amdgpu_device_evict_resources()
  [GPU suspends]
                              drm_writeback_cleanup_job()
                                amdgpu_dm_wb_cleanup_job()
                                  wb_bo_unpin() / wb_bo_unref()
                                    ...
                                    amdgpu_gart_unbind()  <-- GPU suspended

If the GPU suspends before cleanup_work runs, amdgpu_dm_wb_cleanup_job()
unpins and unrefs the BO without waking the device.  Dropping the last
reference on a GART-bound BO reaches amdgpu_gart_unbind(), which writes
GART PTEs via adev->gart.ptr and issues HDP/TLB MMIO flushes while suspende=
d.

For a VRAM-backed writeback BO, the pin also causes
amdgpu_device_evict_resources() to skip it during suspend, losing the
captured framebuffer contents across dGPU power-off.

Holding a runtime PM reference from amdgpu_dm_wb_prepare_job() until
amdgpu_dm_wb_cleanup_job() finishes would keep the GPU awake until cleanup
completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-fdo-6383-v=
1-1-950f56d961e0@kernel.org?part=3D1
