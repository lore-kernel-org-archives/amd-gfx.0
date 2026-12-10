Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DC6606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvRW6JZO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C018910E696;
	Thu, 10 Dec 2026 04:49:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9DF110E696
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:49:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E0E761D7E;
 Thu, 10 Dec 2026 04:49:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72171F00A06;
 Thu, 10 Dec 2026 04:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878172;
 bh=CaizXDyRtsJaBn8xojliZtHvWs+8IAFyJlznER1YSkk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VvRW6JZOTchWHNzM7glzg8EeBswPoDCaLMHvPObDTE7eUFQyR8MHjykQeHQGcJElq
 gCW3UdRCn47hESgQKMbB86HINULJjM3DpXSbEnfsr2antsh91am6l5p5xamZ0KqkCH
 epU+aAhtdPwWHIox2PrxUrIe0nvFA/9il/QIlU72HfbwHGzJCo+drl0SlduZkQuU3v
 zQ3PkMc7vxwo+FCJptREvW5CuzUJYRYn71FQMSgyWx9AOdthL7Hk7CkPUWqO+BZ8OI
 lgeKKLPj09FcfGKvyLi23lnzp1SShZbvF5OEPnSKmfepn5TLBWWgSyh6b6gD2T6vhr
 h87Gfy9Yck2RQ==
Message-ID: <sashiko-outbox-260203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210042743.1253273-9-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:49:31 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE wake in nve_v0_5_cold_init() races peer ring
  submission
--

commit 99fedf97dcf3473bce9deefe4e8c4be21900dad1
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit registers one context entity per NVE queue type, adds NVE
engine names to fdinfo, sets the ring IB limit and scheduler submission
depth for NVE rings, and reports NVE ring reset support.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..6d0f9d0a1975e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -44,6 +44,13 @@ const unsigned int amdgpu_ctx_num_entities[AMDGPU_HW_I=
P_NUM] =3D {
>  	[AMDGPU_HW_IP_VCN_ENC]	=3D	1,
>  	[AMDGPU_HW_IP_VCN_JPEG]	=3D	1,
>  	[AMDGPU_HW_IP_VPE]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_DEC]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_JPEG]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_ENC]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_VPP]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_AES_0]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_AES_1]	=3D	1,
> +	[AMDGPU_HW_IP_NVE_VPP_ML]	=3D	1,
>  };

[Severity: Medium]
Now that userspace can submit concurrently to multiple NVE queues, can a
wake in nve_v0_5_cold_init() wipe a peer ring's state while that peer is
emitting packets?

Each NVE ring has its own scheduler worker and no cross-ring lock covers
amdgpu_ib_schedule().  When NVE is idle-gated and queue A's wake fails in
amdgpu_nve_ring_begin_use(), cur_state remains AMD_PG_STATE_GATE, but
begin_use() returns void so amdgpu_ring_alloc() still succeeds and queue A
proceeds into amdgpu_ib_schedule().

CPU0 (queue A)                        CPU1 (queue B)
amdgpu_ib_schedule()
  amdgpu_ring_alloc()
    amdgpu_nve_ring_begin_use()
      lock(&vinst->reset_mutex)
      set_pg_state() -> error
      unlock(&vinst->reset_mutex)
    return 0
  /* emits packets into ring A */
                                      amdgpu_nve_ring_begin_use()
                                        lock(&vinst->reset_mutex)
                                        nve_v0_5_set_pg_state_full()
                                          nve_v0_5_cold_init()
                                            nve_v0_5_init_ring_ctx(qA)
                                              <-- wipes ring A mid-submit

nve_v0_5_init_inst_ctx() reinitializes every active queue without stopping
peer scheduler workers, zeroing ring_ctx[qA], rb_frame_start_wptr[qA], and
ring A's wptr and ring buffer while queue A is writing to them.  This can
trigger WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame()
and leave corrupted frame headers and ring_ctx->wptr for NVE firmware when
queue A is next added or rung.

Even when set_pg_state() succeeds, amdgpu_ring_alloc() reads ring->wptr
and writes ring->wptr_old before begin_use() takes vinst->reset_mutex,
creating a data race with nve_v0_5_init_ring_ctx() zeroing both fields on
a concurrent peer wake.

Should begin_use() be able to fail amdgpu_ring_alloc(), or should
nve_v0_5_cold_init() avoid resetting peer rings while their schedulers
are running?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042743.1253=
273-1-ruijing.dong@amd.com?part=3D8
