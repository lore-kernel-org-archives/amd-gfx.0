Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AAE606A322
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxpV2btP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D97681121DC;
	Tue, 15 Dec 2026 19:04:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF71E1121DC
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:04:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 077DA625F5;
 Tue, 15 Dec 2026 19:04:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3E81F01564;
 Tue, 15 Dec 2026 19:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797361488;
 bh=W748E2rsjpEAqiC6OSYyhhflABifOquERS9F9kRY/SE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dxpV2btPmddE1/mRf+05a4dSy+yuLFmubE1TzwBBKWXT4aykz8Lm/BLfAFkfr+ZK3
 4sk2VYo8hLFvpZqviKpC+BCsnExU0RxAPmd+0JjhAl1fDWo+xiqsfT/fjGM6zvrD9A
 miL4DEfUAIHc2bBpweBTjKvAK3NQJQCcBcE9u22XJ/eCDeSJxf0NnUK+9j5/bafbnV
 hHf/lJcLlzgBbtz6eUjuyylnBDzmFCG2saGPKeaOJicIJX9bxOvxl2HRwe2KR/ReE/
 Mu232Ff2v4/CXx0gXC5NlDul2D7UNujywu9wkrvWNLE0gIcNmA490Ri9oszvPbIJ/M
 drT5Q3A4egfWA==
Message-ID: <sashiko-outbox-271307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215184936.2742365-8-ruijing.dong@amd.com>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:04:48 +0000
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

commit 7f577a7f6f5234d26a5b3bb8c053698b44f5cc82
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit detects NVE hardware instances during IP discovery and adds
the NVE v0.5.0 and v0.5.1 IP blocks.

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
Can wiring these IP blocks expose a race between NVE resets and debugfs IB
tests that corrupts ring and context state?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem across
drm_sched_wqueue_stop() and amdgpu_ib_ring_tests(), but neither
amdgpu_job_timedout() nor the NVE reset callbacks take reset_domain->sem,
and drm_sched_wqueue_stop() does not cancel work_tdr.

Because amdgpu_nve_ring_begin_use() takes a lockless fast path when
!vinst->gated and vinst->queues_up has BIT(q), a direct IB test can run
concurrently with nve_v0_5_reset_instance(), which sets vinst->gated but
never issues smp_mb() or drains vinst->submit_cnt[] before
nve_v0_5_cold_init():

CPU0 (debugfs_test_ib_show)          CPU1 (amdgpu_job_timedout)
down_write(&reset_domain->sem)
amdgpu_ib_ring_tests()
  amdgpu_nve_ring_begin_use()
    atomic_inc(&vinst->submit_cnt[q])
    /* !gated && queues_up: lockless */
                                     nve_v0_5_reset_instance()
                                       mutex_lock(&vinst->reset_mutex)
                                       WRITE_ONCE(vinst->gated, true)
                                       /* no barrier or submit_cnt drain */
  amdgpu_ib_schedule()                 nve_v0_5_cold_init()
    writes ring->ring[], wptr            resets ring->ring[], wptr
                                           <-- concurrent ring corruption

nve_v0_5_reset_queue() has the same missing barrier and submit_cnt[q]
drain, and also resets the engine before clearing BIT(q) in queues_up
while leaving vinst->cur_state ungated so a direct submission can ring
the doorbell during queue teardown.

Both reset paths also reopen the lockless fast path before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(), so
a concurrent direct IB test can collide with validation or have its fence
force-completed with -ECANCELED.

Finally, because drm_sched_wqueue_stop() and drm_sched_wqueue_start()
toggle a non-refcounted pause flag without reset_domain->sem
serialization, amdgpu_debugfs_test_ib_show() can unpark NVE schedulers
mid-reset or after a failed instance reset meant to leave them stopped.

Serializing NVE resets with reset_domain->sem, or draining submit_cnt[]
after a full barrier and keeping the lockless fast path closed until
after fence completion and queue validation, would avoid these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184936.2742=
365-1-ruijing.dong@amd.com?part=3D7
