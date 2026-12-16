Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1E9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoOjqiwR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5C5B10E9AD;
	Wed, 16 Dec 2026 16:43:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C827810E9AD
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:43:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C593662D30;
 Wed, 16 Dec 2026 16:43:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697871F00936;
 Wed, 16 Dec 2026 16:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797439387;
 bh=L3R2i/SQSmzEmJY6sb+n7pF+nJtkYdy8vOC9R+Z8qwQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JoOjqiwRRsi2G+S4ApTdm9WM7HPKIGKLMxcmZqn2kw/NDX2Ps+II3MpICrkEMI4Vv
 3npMnDA2+HW9AxoQ7b3s8sre5zXTc/cGuJ9Q/aHLNsCEEbprpPjDi0HbwHFegqgspY
 zKYmmqkfxaBCg0fXtbrkQHahFqPdouMYPEX0T8tRwhe3V78bTCXTIu68x4sIu0P/13
 Cvrh69i00cey06pDrV6MTLDwSQC3Sqx7URntgzg0IyQsmmonl/sDtEITe+lVyiy78F
 653Dt2QrBneUyrNaiuj0w9KWR96+3Yu6RdOQZukC19lL5JsMeRQGnoAFo81xsgKTyl
 9iZP3ARe6NLyw==
Message-ID: <sashiko-outbox-273505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when
 reset fails
To: "Gang Ba" <gang.ba@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216162641.306170-1-gang.ba@amd.com>
References: <20261216162641.306170-1-gang.ba@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:43:07 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdkfd: bad-queue fallback suppresses GPU recovery and
  suspend/resume_all
- [Medium] drm/amdkfd: unconditional fallback causes redundant MES
  busy-wait on ih_wq
- [Low] drm/amdkfd: missing Fixes trailer for bad queue removal fix
- [Low] drm/amdkfd: commit message omits double decrement_queue_count()
  fix
--

commit 6a67476657869fec0b7ce67780ce791bb1479932
Author: Gang Ba <gang.ba@amd.com>

> drm/amdkfd: Fix bad queue not removed from MES when reset fails
>
> When a packet error occurs, kfd_dqm_suspend_bad_queue_mes() calls
> reset_queues_mes() but ignores its return value. If reset fails
> (e.g., gpu_recovery=3D0 or MES reset not supported), the queue is
> marked inactive in driver bookkeeping but never removed from MES
> firmware, causing:
>
> 1. MQD freed while firmware still has queue scheduled
> 2. Next process gets queues mapped under VMID 0 (kernel space)
> 3. Page faults requiring reboot to recover
>
> Fix by checking reset_queues_mes() return value and falling back to
> remove_queue_mes_on_reset_option() when reset fails. Only mark the
> queue inactive after successful removal from firmware.
>
> Signed-off-by: Gang Ba <Gang.Ba@amd.com>
> Assisted-by: Claude:Sonnet-4-5

[Severity: Low]
This fixes a regression introduced when remove_queue_mes() was removed from
kfd_dqm_suspend_bad_queue_mes().  Should this include:

  Fixes: a665d09b10af ("drm/amdkfd: Pass known bad queue info to reset")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index b0f2baf138d7e..3c49e38c28ecc 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -3837,12 +3837,17 @@ int kfd_dqm_suspend_bad_queue_mes(struct kfd_node=
 *knode, u32 pasid, u32 doorbel
>  					convert_to_amdgpu_ring_type(q->properties.type);
>  				queue_input.xcc_id =3D ffs(dqm->dev->xcc_mask) - 1;
> =20
> -				if (reset_queues_mes(dqm, pdd, &queue_input, NULL))
> -					dev_dbg(knode->adev->dev,
> -					"Fail to remove bad queue. doorbell_id 0x%x\n", q->doorbell_id);
> +				ret =3D reset_queues_mes(dqm, pdd, &queue_input, NULL);
> +				if (ret)
> +					ret =3D remove_queue_mes_on_reset_option(dqm, q,
> +							qpd, true, false);
> +				if (ret)
> +					break;

[Severity: High]
Does passing is_for_reset =3D true here suppress GPU reset recovery when
fallback queue removal fails?

In remove_queue_mes_on_reset_option(), is_for_reset returns early before the
dev_err() log and kfd_hws_hang(dqm) call.  Because event_interrupt_wq_v11()
and event_interrupt_wq_v12_1() ignore the return value of
kfd_dqm_suspend_bad_queue_mes() and this break leaves q->properties.is_acti=
ve
set, a failing bad queue never triggers recovery and subsequent CP_BAD_OPCO=
DE
interrupts repeatedly re-enter this failing MES path on ih_wq.

On older GFX11/GFX12 firmware and GFX13 where
amdgpu_mes_queue_reset_by_mes_supported() is false, reset_queues_mes() retu=
rns
-ENOTRECOVERABLE without suspending queues, so this fallback also issues a
bare remove_hw_queue() without the suspend_all/resume_all sequence expected=
 by
MEC firmware (see eb067d65c33e ("drm/amdkfd: Update BadOpcode Interrupt
handling with MES")).

Calling remove_queue_mes_on_reset_option() directly instead of
remove_queue_mes() also skips cancelling dqm->notify_unmap_work on GFX11 wh=
en
active_cp_queue_count drops to or below get_cp_queues_num(dqm).

[Severity: Medium]
Can falling back on any non-zero reset_queues_mes() return stall ih_wq with=
 a
redundant MES busy-wait?

When amdgpu_mes_queue_reset_by_mes_supported() is true and
amdgpu_gfx_reset_mes_compute() fails after already calling remove_hw_queue()
(for instance with amdgpu_gpu_recovery =3D=3D 0) or timing out on an unresp=
onsive
MES, remove_queue_mes_on_reset_option() immediately issues another
remove_hw_queue() RPC.  MES completion polling busy-waits in
amdgpu_fence_wait_polling() for 2.1s on bare metal or 9.0s on SR-IOV VF whi=
le
holding dqm_lock(dqm) and adev->mes lock on the high-priority ih_wq worker,
blocking other KFD interrupts and MES operations.

Restricting the fallback to ret =3D=3D -ENOTRECOVERABLE would avoid the dup=
licate
timeout when amdgpu_gfx_reset_mes_compute() already attempted removal.

>  				q->properties.is_evicted =3D true;
> -				q->properties.is_active =3D false;
> -				decrement_queue_count(dqm, qpd, q);
> +				if (q->properties.is_active) {
> +					q->properties.is_active =3D false;
> +					decrement_queue_count(dqm, qpd, q);
> +				}

[Severity: Low]
Should the commit message mention this q->properties.is_active guard?

The outer loop already checks q->properties.is_active under dqm_lock(dqm), =
so
re-checking it here is a separate fix on the reset_queues_mes() success pat=
h:
when a hung queue is reset via reset_queue_mes() -> set_queue_as_reset(),
set_queue_as_reset() already clears is_active and calls
decrement_queue_count().  Without this guard, dqm->active_queue_count could
underflow, which is distinct from the fallback removal described in the com=
mit
message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216162641.3061=
70-1-gang.ba@amd.com?part=3D1
