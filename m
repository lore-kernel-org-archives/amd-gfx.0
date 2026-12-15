Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76770606A33D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqt8gqNi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DF2E10FFEF;
	Tue, 15 Dec 2026 16:50:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 010F910FFEF
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:50:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF9A544D07;
 Tue, 15 Dec 2026 16:50:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809831F00936;
 Tue, 15 Dec 2026 16:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797353408;
 bh=tdDiAdW5fhfo0oOB7BKjIhKKGTmyX1FJ4pJYzNQ25PI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lqt8gqNi4K98tJbV9PICyFZXi4cVhB8D0DiZDV6aqa1+tVcTeP//s6HcJ7ROANaCb
 AqDD+bb5KUsBHPDOA5Jkp6DK9jnpZyRu0PKt5+sDrBiBiBlI1RfHhfC1bCDtLw2+c4
 OgzszXsfTc7X6qVR9DPZn/cODP5N9z62EHjFGSYhvtlsqPobSl5GbNX8c9Gx6XFyXM
 OhMibcJPW4Jav87+U3FkQC4VjQUiklQylCUIUAD1RotxCkctg8t1NftZEx9K6SaaSC
 epZfYCEz+BFCKwNolDGGrU6hs7GGZ7cyUBT0kKpcAGLr3lP5aBddsAzgYk/b+Tkq8f
 rsnwXRrVpwhZg==
Message-ID: <sashiko-outbox-271111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215163457.2543856-8-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
 <20261215163457.2543856-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:50:08 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE reset paths race with debugfs IB tests and
  sched wqueue
--

commit 97b0c8662bf110151c7e119fa59a3add7f23080b
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit registers the NVE hardware ID in IP discovery, counts NVE
instances, and adds the NVE v0.5.0 or v0.5.1 IP block when detected.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index fa734ace703b6..9972806aed852 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

> @@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks(s=
truct amdgpu_device *adev)
>  	return 0;
>  }
> =20
> +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *adev)
> +{
> +	u32 ver =3D amdgpu_ip_version(adev, NVE_HWIP, 0);
> +
> +	switch (ver) {
> +	case IP_VERSION(0, 5, 0):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
> +		break;
> +	case IP_VERSION(0, 5, 1):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
> +		break;

[Severity: Medium]
Can wiring the NVE v0.5 IP blocks expose races between NVE resets and
concurrent debugfs IB tests in amdgpu_debugfs_test_ib_show()?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem while parking
schedulers and running amdgpu_ib_ring_tests().  amdgpu_job_timedout() ->
amdgpu_nve_ring_reset() does not take adev->reset_domain->sem, and
drm_sched_wqueue_stop() does not cancel work_tdr.

In amdgpu_nve_ring_begin_use(), direct IBs bypass vinst->reset_mutex when
!vinst->gated and BIT(q) is set in vinst->queues_up.  Unlike
amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets vinst->gated with=
out
an smp_mb() or draining vinst->submit_cnt[] before nve_v0_5_cold_init():

CPU0 (amdgpu_test_ib)             CPU1 (work_tdr)
amdgpu_debugfs_test_ib_show()     amdgpu_job_timedout()
  down_write(&reset_domain->sem)    ... -> nve_v0_5_reset_instance()
  drm_sched_wqueue_stop()             mutex_lock(&vinst->reset_mutex)
  amdgpu_ib_ring_tests()
    amdgpu_nve_ring_begin_use()
      atomic_inc(&submit_cnt[q])
      /* fast path: !gated */
                                      WRITE_ONCE(vinst->gated, true)
                                      /* no smp_mb() or submit_cnt drain */
    write ring[] / ring_ctx->wptr     nve_v0_5_cold_init()  <-- data race

An in-flight direct IB test can corrupt ring->ring[], ring->wptr, and
ring_ctx->wptr while nve_v0_5_cold_init() zeroes context.vcpu_bo and resets
the ring state.

nve_v0_5_reset_queue() has the same gap: it calls nve_reset_engine() before
clearing BIT(q) in vinst->queues_up and never drains vinst->submit_cnt[q]
before nve_v0_5_remove_queue() and nve_v0_5_init_ring_ctx().

Both reset paths also reopen the fast path before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(), letti=
ng
concurrent direct IB tests collide with validation IBs or have newly emitted
fences force-completed with -ECANCELED.

Finally, because drm_sched_wqueue_stop()/start() toggle a non-refcounted
pause_submit flag without reset_domain->sem serialization,
amdgpu_debugfs_test_ib_show() can unpark NVE schedulers mid-reset or after a
failed nve_v0_5_reset_instance() that intended to leave rings stopped.

Serializing NVE resets with adev->reset_domain->sem, draining submit_cnt[]
after closing the fast path, and reopening it only after force-completion a=
nd
queue validation would close these windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163457.2543=
856-1-ruijing.dong@amd.com?part=3D7
