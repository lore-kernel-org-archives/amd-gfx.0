Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59ADB606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 22:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K22lWPDs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1E1F112CA3;
	Wed, 16 Dec 2026 22:50:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BD2E112CA9
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 22:50:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BAD8E60D4E;
 Wed, 16 Dec 2026 22:50:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7451F00936;
 Wed, 16 Dec 2026 22:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461404;
 bh=5W1q2PVnzjPredHgJsJkkfnLLsnVzhlaqpD7tGNEk8c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K22lWPDsscjJjeb/pr0p7PluCjWdhuWQi1GFmYukZ83RNrvU/+E1+qS62O/Bp88+N
 mfYVhYjv1HDGpBgDyCp+AhV8IooUx+443wY7z0kr9pz6b7XEw4kCjbyUoPa8Fn/FBy
 kAxl0bM5ackJ6uZdq7u6kAG3EdzfQNZJPIIiqZWwJ6CuPrtvyJkFqopWr4W1QDpMsC
 R01gUFi/wPSmQ74TwGDb3bt5hkkx+FVmi6hiGt65U7lGnL2w7X6CFgvaPvEv8DeUBe
 Jb501h1n2OTm50JLnfuZzYt4KNgHUqERMYAd5FofmWkkemQmfAfP9IUbwM5eu6C1Rg
 zbRSm8f/lxmRg==
Message-ID: <sashiko-outbox-274136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 8/9] drm/amdgpu: add NVE queue types and context
 support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216222949.615093-9-ruijing.dong@amd.com>
References: <20261216222949.615093-1-ruijing.dong@amd.com>
 <20261216222949.615093-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:50:03 +0000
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
- [Medium] drm/amdgpu: NVE reset lacks direct-IB drain and
  reset_domain->sem sync
--

commit 3bc15da028d98b7a5660131b1befb5d5aba13778
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers context entities, fdinfo engine names, ring IB and
submission limits, and ring reset support for the NVE queue types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index ba09c8760bf83..349275e69200a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c

[ ... ]

> @@ -1144,6 +1160,16 @@ bool amdgpu_ring_is_reset_type_supported(struct am=
dgpu_ring *ring,
>  		if (ring->adev->jpeg.supported_reset & reset_type)
>  			return true;
>  		break;
> +	case AMDGPU_RING_TYPE_NVE_DEC:
> +	case AMDGPU_RING_TYPE_NVE_JPEG:
> +	case AMDGPU_RING_TYPE_NVE_ENC:
> +	case AMDGPU_RING_TYPE_NVE_VPP:
> +	case AMDGPU_RING_TYPE_NVE_AES_0:
> +	case AMDGPU_RING_TYPE_NVE_AES_1:
> +	case AMDGPU_RING_TYPE_NVE_VPP_ML:
> +		if (ring->adev->nve.supported_reset & reset_type)
> +			return true;
> +		break;
>  	default:
>  		break;
>  	}

[Severity: Medium]
Can enabling per-queue reset here let an NVE timeout reset race with a
concurrent direct IB test or PCI error recovery and corrupt the ring?

amdgpu_nve_ring_reset() does not take adev->reset_domain->sem, so it runs
while amdgpu_debugfs_test_ib_show() holds down_write(&reset_domain->sem)
and only stops work_run_job/work_free_job.  Neither reset path issues
smp_mb() or drains vinst->submit_cnt[] after clearing the ready state:

CPU0 (amdgpu_test_ib)             CPU1 (work_tdr)
amdgpu_debugfs_test_ib_show()
  down_write(&reset_domain->sem)
  drm_sched_wqueue_stop()
  amdgpu_ib_ring_tests()
    ...
    amdgpu_nve_ring_begin_use()
      atomic_inc(&submit_cnt[q])
      amdgpu_nve_queue_ready() =3D=3D true
                                  amdgpu_job_timedout()
                                    amdgpu_nve_ring_reset()
                                      nve_v0_5_reset_instance()
                                        WRITE_ONCE(vinst->gated, true)
                                        amdgpu_nve_pg_power_switch_off()
                                        nve_v0_5_cold_init()
                                          memset_io(context.cpu_addr, 0)
    amdgpu_nve_pg_power_switch_on()     <-- powers slices back on
    ring->ring[...] =3D ...               <-- races context zeroing / reinit

Because CPU0 took the lockless fast path, it skips vinst->reset_mutex and
mutates the ring while CPU1 zeroes and reinitializes it, risking command
stream corruption or a hang.  In nve_v0_5_reset_queue(), cur_state also
stays ungated, so an in-flight test can ring the doorbell during removal.

Both reset functions also re-open the fast path before
nve_v0_5_validate_queue(), letting a direct IB test race validation on
the same ring.

nve_v0_5_reset_instance() also calls drm_sched_wqueue_start() before
unlocking vinst->reset_mutex, so the restarted scheduler can race a
waiter whose amdgpu_ring_alloc() already set ring->count_dw.

Without reset_domain->sem synchronization, an NVE timeout reset can also
race amdgpu_pci_error_detected() on pci_channel_io_frozen and clear
sched->pause_submit mid-recovery.

Taking down_read_trylock(&adev->reset_domain->sem) in
amdgpu_nve_ring_reset(), draining vinst->submit_cnt[] after an smp_mb()
before tearing down queues, and unlocking vinst->reset_mutex before
restarting the scheduler would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216222949.6150=
93-1-ruijing.dong@amd.com?part=3D8
