Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4A7606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmFRuPQN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D688110E186;
	Wed,  9 Dec 2026 21:21:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67B3110E2AC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:21:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6808461DE3;
 Wed,  9 Dec 2026 21:21:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E84F1F0092B;
 Wed,  9 Dec 2026 21:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851310;
 bh=z67bG9X8HdrCSHIhQTYNBRPpUMEvuSmwuDagaQa9eCI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZmFRuPQNWdJMCdf2Ez5pzRCzhwJ2ooJYWD5VbvCJ9f2evMF4fgMdtpJE6ofIhDnRU
 Pzjq06H1t0y4j8t+FMHh1KUcUEub9ZcfkFW1BcoeDiPCVYOMDqiNQvodwy6k7J3tQ2
 fMHdcaZFXUTCIxcyia5Zy7noSDcxvZ1rt7j95xoQbhjCXid+FasULKF3d0WpWK3Nxz
 OqUvkUqqrrwGqFTZGO4fiMWCYiInYiS8Lp6vohqcbR33xwc/gFFm0eb7YR/fk+n4CJ
 vRcIayYmgzvKMp/W0ALiO9a3puMStV5IMdxh9sqZQEm83yJahycEH6K6Wj5XhmzDEm
 0dtUTswtx6Aiw==
Message-ID: <sashiko-outbox-259709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] drm/amdgpu: add NVE queue types and context support
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209210007.564033-9-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:21:49 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amdgpu: NULL engine name in amdgpu_show_fdinfo() for NVE
  queues
- [Medium] drm/amdgpu: missing release-acquire ordering on NVE
  vinst->gated
- [Medium] drm/amdgpu: data race between nve_v0_5_cold_init() and
  debugfs fwlog read
- [Low] drm/amdgpu: wrong comment and no-op NVE cases in
  amdgpu_ctx_get_hw_prio()
--

commit bca794121fe8fc32d3007688068755084e0e449f
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit enables user-mode context entities and hardware priority
mapping for the seven NVE queue types, sets their ring IB and scheduler
submission limits, and reports NVE ring reset support.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..34a884f332922 100644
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
Does enabling NVE context entities cause amdgpu_show_fdinfo() to emit
malformed drm-engine-(null) lines?

amdgpu_ip_name[] in drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c omits all
seven AMDGPU_HW_IP_NVE_* entries, leaving them NULL.  Once user-mode
contexts accumulate non-zero usage on an NVE queue, amdgpu_show_fdinfo()
passes amdgpu_ip_name[hw_ip] directly to drm_printf(), which prints
"drm-engine-(null):" and breaks the DRM fdinfo format for userspace
parsers.

[Severity: Medium]
Now that user-mode contexts can submit concurrently across sibling NVE
rings sharing power slices (such as NVE_DEC and NVE_JPEG), is there a
missing release-acquire ordering on vinst->gated?

On NVE 0.5.0 with clock-only gating, vinst->queues_up stays populated
while vinst->gated is true and vinst->cur_state is AMD_PG_STATE_GATE.
amdgpu_nve_ring_begin_use() publishes vinst->gated =3D false with a plain
WRITE_ONCE(), and amdgpu_nve_queue_ready() reads it with a plain
READ_ONCE():

CPU0 (NVE_DEC)                    CPU1 (NVE_JPEG)
amdgpu_nve_ring_begin_use()
  nve_v0_5_set_pg_state_clk_only()
    WRITE_ONCE(vinst->cur_state,
               AMD_PG_STATE_UNGATE)
  WRITE_ONCE(vinst->gated, false)
                                  amdgpu_nve_ring_begin_use()
                                    amdgpu_nve_queue_ready()
                                      !READ_ONCE(vinst->gated)
                                  nve_v0_5_ring_set_wptr()
                                    READ_ONCE(vinst->cur_state)
                                      !=3D AMD_PG_STATE_UNGATE
                                      <-- skips doorbell

On weakly-ordered architectures, CPU1 can see vinst->gated =3D=3D false,
bypass reset_mutex, and still observe stale cur_state in
nve_v0_5_ring_set_wptr(), stalling the job until the scheduler timeout
triggers an unnecessary reset.  Pairing smp_store_release() on
vinst->gated with smp_load_acquire() in amdgpu_nve_queue_ready() would
order cur_state before gated.

> @@ -153,6 +160,13 @@ static unsigned int amdgpu_ctx_get_hw_prio(struct am=
dgpu_ctx *ctx, u32 hw_ip)
>  		break;
>  	case AMDGPU_HW_IP_VCE:
>  	case AMDGPU_HW_IP_VCN_ENC:
> +	case AMDGPU_HW_IP_NVE_DEC: /* AMDGPU_RING_PRIO_0 for NVE */
> +	case AMDGPU_HW_IP_NVE_ENC:
> +	case AMDGPU_HW_IP_NVE_VPP:
> +	case AMDGPU_HW_IP_NVE_JPEG:
> +	case AMDGPU_HW_IP_NVE_AES_0:
> +	case AMDGPU_HW_IP_NVE_AES_1:
> +	case AMDGPU_HW_IP_NVE_VPP_ML:
>  		hw_prio =3D amdgpu_ctx_sched_prio_to_ring_prio(ctx_prio);
>  		break;
>  	default:

[Severity: Low]
Are these seven NVE cases and the AMDGPU_RING_PRIO_0 comment needed here?

nve_v0_5_sw_init() registers all NVE rings at AMDGPU_RING_PRIO_DEFAULT
(1), not AMDGPU_RING_PRIO_0 (0), so any other priority returned by
amdgpu_ctx_sched_prio_to_ring_prio() immediately falls back to
AMDGPU_RING_PRIO_DEFAULT when num_scheds is 0.  If a future NVE IP
followed the comment and registered rings only at AMDGPU_RING_PRIO_0,
HIGH and VERY_HIGH contexts would fall back to the empty
AMDGPU_RING_PRIO_DEFAULT bucket and fail amdgpu_ctx_init_entity() with
-EINVAL.  Dropping these cases lets NVE use the default branch like
VCN_JPEG and VPE.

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
Can reporting NVE reset support here race nve_v0_5_cold_init() against
amdgpu_debugfs_nve_fwlog_read()?

On job timeout, amdgpu_nve_ring_reset() calls nve_v0_5_reset_instance() ->
nve_v0_5_cold_init() while holding only vinst->reset_mutex, whereas
amdgpu_debugfs_nve_fwlog_read() reads the fw_log header unlocked and then
takes only sub->read_lock:

CPU0 (reset)                      CPU1 (debugfs)
nve_v0_5_reset_instance()
  mutex_lock(&vinst->reset_mutex)
  nve_v0_5_cold_init()
                                  amdgpu_debugfs_nve_fwlog_read()
                                    READ_ONCE(ctl->depth)
                                    ...
                                    mutex_lock(&sub->read_lock)
    amdgpu_nve_resume()
      memset_io(cpu_addr, 0, ...)   <-- zeroes ctl and sub->copy_buf
    nve_v0_5_init_inst_ctx()
      sub->rptr =3D 0;
                                    copy_to_user(..., sub->copy_buf, ...)
                                    sub->rptr =3D read_idx;  <-- clobbers 0

This data race can produce torn header offsets, zeroed or corrupted bytes
in the debugfs output, and a stale sub->rptr that causes later reads to
dump garbage ahead of hdr->wptr.  Synchronizing cold init and fwlog reads
under a shared lock would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209210007.5640=
33-1-ruijing.dong@amd.com?part=3D8
