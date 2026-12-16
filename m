Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7141606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 22:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhpltJFi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 478A510EEEB;
	Wed, 16 Dec 2026 22:44:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B752510EEEB
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 22:44:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DDD096151E;
 Wed, 16 Dec 2026 22:44:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819EF1F00936;
 Wed, 16 Dec 2026 22:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461068;
 bh=VHL3kBfvNaD+xPyUg4wjPEn1+el/3PtosuBApjF1E9g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dhpltJFiy2IlJiRaA2JeEeHSRyidyjBie1hhC2F21ttBOKPMGQApIGgSIb4Viait7
 yWfbmPCP0LpvOn2//NmUYHbPiwdRp3ba2b0VvTUx2EdB6/vYLIM2kK2sTOXjhuR9EP
 UI8GlQXxVxE3HTGjFRM0gZjU7JEUvoZ2ABXUnoOKVh5mem9lLJdI1ZdGvnA9cmr7bL
 iQDOmdpLybFEFucqS8pD9994nUw25/xIVL5FffmhaI1Od2Sgp4/5fpcsLPpXN7AP7f
 n8tSsxiStnqOXk5H63cDS6gB55zAryQ2IDN5zEaNCUULXEFVkJ+anHomAB9s5Zx3xE
 pL8sVR1qya47Q==
Message-ID: <sashiko-outbox-274130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216222949.615093-8-ruijing.dong@amd.com>
References: <20261216222949.615093-1-ruijing.dong@amd.com>
 <20261216222949.615093-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:44:28 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE resets race with debugfs IB tests and sched
  wqueue
--

commit 2741bb7a41be64ea2cbcdb47dac2ac7c84b98af3
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit registers the NVE hardware ID in IP discovery, counts NVE
instances, and adds the NVE v0.5.0 and v0.5.1 IP blocks.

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
Can NVE ring resets race with debugfs IB tests once these IP blocks are
wired in?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem for writing
and calls drm_sched_wqueue_stop(), which does not cancel work_tdr.  Since
neither amdgpu_job_timedout() nor amdgpu_nve_ring_reset() takes
reset_domain->sem, an NVE timeout reset can race with a direct IB test:

CPU0                                    CPU1
amdgpu_debugfs_test_ib_show()           amdgpu_job_timedout()
  down_write(&reset_domain->sem)          amdgpu_nve_ring_reset()
  drm_sched_wqueue_stop()                   nve_v0_5_reset_queue()
  amdgpu_ib_ring_tests()
    amdgpu_nve_ring_begin_use()
      atomic_inc(&submit_cnt[q])
      /* queues_up & BIT(q): fast path */
                                              queues_up &=3D ~BIT(q)
                                              /* no smp_mb/drain */
                                              nve_reset_engine()
    amdgpu_ib_schedule()                      nve_v0_5_init_ring_ctx()
      /* writes ring & doorbell */              <-- concurrent corruption

Neither nve_v0_5_reset_queue() nor nve_v0_5_reset_instance() issues
smp_mb() or drains vinst->submit_cnt[] (unlike amdgpu_nve_idle_release())
before resetting hardware and reinitializing the ring context, so an
in-flight direct IB test can corrupt ring state and ring the doorbell.

Both reset paths also reopen the lockless fast path (vinst->gated and
vinst->queues_up) before nve_v0_5_validate_queue(), allowing a concurrent
IB test to run amdgpu_ib_schedule() on the same ring and potentially fail
the test, permanently clearing ring->sched.ready.

Because drm_sched_wqueue_stop() and drm_sched_wqueue_start() toggle a
non-refcounted pause_submit flag, the IB test and NVE reset can also
unpark each other's stopped schedulers mid-reset or after a failed
nve_v0_5_reset_instance().

Finally, MMIO accesses during NVE reset while amdgpu_debugfs_test_ib_show()
holds reset_domain->sem for writing hit
lockdep_assert_held(&adev->reset_domain->sem) in
amdgpu_device_skip_hw_access().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216222949.6150=
93-1-ruijing.dong@amd.com?part=3D7
