Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C04606A32C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLJHi/89
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74731113061;
	Thu, 17 Dec 2026 13:18:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C77CB11305D;
 Thu, 17 Dec 2026 13:18:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B054640353;
 Thu, 17 Dec 2026 13:18:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7718A1F00936;
 Thu, 17 Dec 2026 13:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513532;
 bh=7cDnEBkpxlAQZEm32Ho+ebqLFP/LZ78PDRRm15IBboc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OLJHi/89tF2xf8TXowXxVEn6GDReiBdOnrvJTS7PPA8MaoJJf9OCE+TJZdjn9GnIb
 busSmNtoPOixu28FpMVSvPYeLXK/Dy5AfWgwesU+I6USJuxvJ0r5MF+RbzjAeDbwdO
 vwo2tVW27WcMYvHtkSf/MD7p+aGV6xgtvWpK3aJuEAS/0n/axcYsegg0kPR4Sn1njK
 2VUann9Vwjai6JCpJWtmq/Ayf4Dg44KwAN4jUqwknz7MBhrVq2FiCc4wOVW7wH+FhI
 XUAJsXwC43UDJ9LMdWyzffE7dy/H2DvpFVMyc9MDYtgoR+8JTvu23ecaQOrsNNg873
 gXE5dhyfC17Nw==
Message-ID: <sashiko-outbox-275324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/gfx9: don't run isolation hooks under spinlocks
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217130408.2741153-1-sashal@kernel.org>
References: <20261217130408.2741153-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:18:52 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: MCBP real-ring hook skip breaks KFD isolation on
  timer replay
--

commit ea5c9c5fe9670a61cf95c00bca52d1f2567494a8
Author: Sasha Levin <sashal@kernel.org>

drm/amdgpu/gfx9: don't run isolation hooks under spinlocks

This patch skips the enforce_isolation begin_use/end_use hooks on the
hardware gfx ring when MCBP is enabled, and moves the gfx ring allocation
in gfx_v9_0_ring_preempt_ib() outside kiq->ring_lock.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index 8d778061df624..8439a9bb6c9b4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c

[ ... ]

> @@ -7608,6 +7610,18 @@ static void gfx_v9_0_ring_end_use_compute(struct a=
mdgpu_ring *ring)
>  	amdgpu_gfx_enforce_isolation_ring_end_use(ring);
>  }
> =20
> +static void gfx_v9_0_ring_begin_use_gfx(struct amdgpu_ring *ring)
> +{
> +	if (!ring->adev->gfx.mcbp)
> +		amdgpu_gfx_enforce_isolation_ring_begin_use(ring);
> +}
> +
> +static void gfx_v9_0_ring_end_use_gfx(struct amdgpu_ring *ring)
> +{
> +	if (!ring->adev->gfx.mcbp)
> +		amdgpu_gfx_enforce_isolation_ring_end_use(ring);
> +}

[Severity: High]
Does skipping the isolation hooks on the real gfx ring break
enforce_isolation when the muxer replays preempted work from its timer?

Under MCBP, user GFX jobs emit fences on sw_gfx_ring[], not gfx_ring[0].
sw_gfx_ring's end_use schedules amdgpu_gfx_enforce_isolation_handler()
within GFX_SLICE_PERIOD_MS (250 ms), which only counts fences on gfx_ring[]
and compute_ring[], so it sees zero fences and resumes KFD.

When a high-priority job on sw_gfx_ring[1] preempts a low-priority job on
sw_gfx_ring[0], amdgpu_mcbp_handle_trailing_fence_irq() arms
mux->resubmit_timer for AMDGPU_MUX_RESUBMIT_JIFFIES_TIMEOUT (HZ / 2,
500 ms):

kworker                           <softirq>
amdgpu_gfx_enforce_isolation_handler()
  checks gfx_ring[] / compute_ring[]
  fences =3D=3D 0 (sw_gfx_ring[] ignored)
  amdgpu_amdkfd_start_sched()
                                  amdgpu_mux_resubmit_fallback()
                                    amdgpu_mux_resubmit_chunks()
                                      amdgpu_ring_alloc(real_ring, ...)
                                        begin_use skipped  <-- runs with KFD

The replayed GFX chunk then runs on the hardware ring concurrently with
active KFD compute queues and without a cleaner-shader transition between
processes.

Counting sw_gfx_ring[] fences and pending mux->s_resubmit state in
amdgpu_gfx_enforce_isolation_handler(), or moving resubmission to a
workqueue that runs the isolation hooks, would keep KFD paused until
replayed chunks complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130408.2741=
153-1-sashal@kernel.org?part=3D1
