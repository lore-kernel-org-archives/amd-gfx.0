Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE62606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 19:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItnY75US
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8080E112BC7;
	Wed, 16 Dec 2026 19:03:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B0F2112BC7
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 19:03:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1359443693;
 Wed, 16 Dec 2026 19:03:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7ADE1F00936;
 Wed, 16 Dec 2026 19:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797447784;
 bh=+E/YTtwQshBAvrMNTz5/Mv79Xph/TwwRU60zFxRekrg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ItnY75USfdOAkOqIWkTXCCn9RZV8B+RCfPmync9KZp1T2MVleTynFgq7HH0TlCiks
 UAVxSkSw03onaZMRMT6Tqpm+A8AG0r4vQjhCy5lRjQHCGYyQmpvZO4joCX20oxtagR
 PzfMns+R17PgKWMq+i18qFwTSbMkPZ2ZXVk8w3u2i82o9IXGBz3lWB4Mvu/8Eq6w9/
 CYpnyr7XA/hWhrzKEVH/GfItJk5whUIbq9z7edaywLCcZOUcVWt13+euV7dHazO6Om
 fabwWb4P5u6DLNzlKnx+ZjzU0xbxHRY/o9b/Ux2TwDV/XIn6d32O+gkrymPH8J+B3v
 xt4JDQQr2orcw==
Message-ID: <sashiko-outbox-273684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 7/9] drm/amdgpu: wire NVE into IP discovery
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216184643.262366-8-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
 <20261216184643.262366-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:03:03 +0000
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
- [Medium] drm/amdgpu: NVE resets lack reset_domain->sem and submit_cnt
  drain
--

commit d0d7bd2a097b547f94d9233baa5c20f5ff6d771a
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit registers the NVE hardware ID in IP discovery, counts NVE
instances, and adds the NVE v0.5 IP block for detected v0.5.0 and v0.5.1
hardware.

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
Can an NVE ring reset race with amdgpu_debugfs_test_ib_show() and corrupt
the ring and context state?

Wiring these IP blocks exposes amdgpu_nve_ring_reset(), which neither
acquires adev->reset_domain->sem nor drains vinst->submit_cnt[].  Because
drm_sched_wqueue_stop() does not cancel work_tdr, a timed-out NVE job can
enter reset while a direct IB test is past the lockless fast path:

CPU0 (debugfs)                      CPU1 (reset_domain->wq)
amdgpu_debugfs_test_ib_show()
  down_write(&reset_domain->sem)
  drm_sched_wqueue_stop(...)
  amdgpu_ib_ring_tests()
    amdgpu_nve_ring_begin_use()
      atomic_inc(&submit_cnt[q])
      amdgpu_nve_queue_ready()
                                    amdgpu_job_timedout()
                                      amdgpu_nve_ring_reset()
                                        nve_v0_5_reset_instance()
                                          WRITE_ONCE(vinst->gated, true)
                                          nve_v0_5_cold_init()
    amdgpu_ring_write(...)          <-- corrupts ring/ctx state

In nve_v0_5_reset_instance(), setting vinst->gated without a memory barrier
or draining vinst->submit_cnt[] lets an in-flight direct IB test overwrite
ring and context state concurrently with nve_v0_5_cold_init().

nve_v0_5_reset_queue() has the same issue: it calls nve_reset_engine()
before clearing BIT(q) in vinst->queues_up, never drains submit_cnt[q], and
leaves vinst->cur_state ungated during teardown.

Both nve_v0_5_reset_instance() and nve_v0_5_reset_queue() also reopen the
lockless fast path before amdgpu_fence_driver_force_completion() and
nve_v0_5_validate_queue(), letting a concurrent direct IB test collide on
the same ring or have its fence force-completed with -ECANCELED.

In addition, drm_sched_wqueue_stop() and drm_sched_wqueue_start() toggle a
non-refcounted boolean, so amdgpu_debugfs_test_ib_show() can unpark NVE
schedulers mid-reset or after a failed reset, and MMIO accesses during
reset hit lockdep_assert_held(&adev->reset_domain->sem).

Acquiring adev->reset_domain->sem in amdgpu_nve_ring_reset() outside
vinst->reset_mutex and drm_sched_wqueue_stop(), and draining
vinst->submit_cnt[] while keeping the fast path closed until after
validation, would serialize these paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184643.2623=
66-1-ruijing.dong@amd.com?part=3D7
