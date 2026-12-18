Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33E8606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8r8ietK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BEEF10E758;
	Fri, 18 Dec 2026 18:42:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F4EC10E758
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:42:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1689E40622;
 Fri, 18 Dec 2026 18:42:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2131F000D9;
 Fri, 18 Dec 2026 18:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619331;
 bh=Y0D/Zh/4yFFvkbBolAnj0jlkO5YxRTlZW+j0MkY2Gwo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=i8r8ietK5CYTxNJRPuBxspqD4sdboCcLbi8z17A+8CR7T6V4CXEvnfeRNVDIgXvrL
 eFmFWZWP6eb1sHrwsJx+7cfIe93iAmDucJDzGpOBTWYSo1VaVt8oZx0lZSBRyv04Nr
 j2YUG3CGdMb2QT98PUuVEg5x9kOIxJrOidzBowqw0Xw5DYPEc6AHIfQ2zlp+822599
 TP7io6Awra2U5D/3R6HnrV3wa31bB+mJKOhScaMY20OAOrHCOiXhxVB/YW12k+jfQY
 RGVz47kH/7QW3HaUP8eYYAksQcxRhnSb4FRgLbHguywVkFD1Kc0IW99WXPl/TmnRx1
 hDqFsdlGGDEBQ==
Message-ID: <sashiko-outbox-278419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/amd/ras: handle NBIF v7_10 ATHUB fatal errors
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182615.1351840-3-alexander.deucher@amd.com>
References: <20261218182615.1351840-1-alexander.deucher@amd.com>
 <20261218182615.1351840-3-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:42:10 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amd/ras: nbif_v7_10 bypasses amdgpu_irq_get(), disabled
  after reset
- [Medium] drm/amd/ras: NBIF v7_10 ATHUB IRQ not disabled or restored on
  suspend/resume
- [Medium] drm/amd/ras: unsynchronized RMW race on NBIF v7_10
  BIF_DOORBELL_INT_CNTL
- [Medium] drm/amd/ras: lockless amdgpu_irq_add_id() in hw_init while
  IRQ is live
- [Low] drm/amd/ras: uncleaned IRQ funcs on amdgpu_irq_add_id() failure
--

commit ea9310dd001419010e6f50986f292aa45a652263
Author: Candice Li <candice.li@amd.com>

drm/amd/ras: handle NBIF v7_10 ATHUB fatal errors

This commit adds NBIF v7_10 ATHUB fatal error interrupt registration,
enable/disable control, and status clearing for UniRAS.

> diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c b/dr=
ivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c
> new file mode 100644
> index 0000000000000..1c55c77cfe3f6
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c
> @@ -0,0 +1,99 @@

[ ... ]

> +static int nbif_v7_10_set_ras_err_event_athub_irq_state(struct amdgpu_de=
vice *adev,
> +							struct amdgpu_irq_src *src,
> +							unsigned int type,
> +							enum amdgpu_interrupt_state state)
> +{
> +	uint32_t bif_doorbell_int_cntl;
> +
> +	bif_doorbell_int_cntl =3D RREG32_SOC15(NBIO, 0, regBIF_BX_PF0_BIF_DOORB=
ELL_INT_CNTL);
> +	bif_doorbell_int_cntl =3D REG_SET_FIELD(bif_doorbell_int_cntl,
> +					      BIF_BX_PF0_BIF_DOORBELL_INT_CNTL,
> +					      RAS_ATHUB_ERR_EVENT_INTERRUPT_DISABLE,
> +					      (state =3D=3D AMDGPU_IRQ_STATE_ENABLE) ? 0 : 1);
> +	WREG32_SOC15(NBIO, 0, regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL, bif_doorbell=
_int_cntl);
> +
> +	return 0;
> +}

[Severity: Medium]
Can this read-modify-write of regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL race with
nbif_v7_10_handle_ras_err_event_athub_intr_no_bifring()?

During amdgpu_device_fini_hw(), amdgpu_irq_disable_all() and
ras_nbio_hw_fini() both run before free_irq() in amdgpu_irq_fini_hw().
Neither nbif_v7_10_handle_ras_err_event_athub_intr_no_bifring() in hardirq
context nor nbif_v7_10_init_ras_err_event_athub_interrupt() acquires a
shared lock:

CPU0 (<hardirq>)                     CPU1
nbif_v7_10_handle_ras_err_event_...()
  RREG32(BIF_DOORBELL_INT_CNTL)
    -> STATUS=3D1, DISABLE=3D0
                                     amdgpu_irq_disable_all()
                                       nbif_v7_10_set_..._irq_state()
                                         RREG32(BIF_DOORBELL_INT_CNTL)
                                         WREG32(..., DISABLE=3D1)
  WREG32(..., CLEAR=3D1, DISABLE=3D0)    <-- clobbers DISABLE back to 0

The hardirq writeback clears RAS_ATHUB_ERR_EVENT_INTERRUPT_DISABLE back to
0, silently re-enabling the interrupt after it was disabled.

[ ... ]

> +static int nbif_v7_10_init_ras_err_event_athub_interrupt(struct ras_core=
_context *ras_core,
> +							bool state)
> +{
> +	struct amdgpu_device *adev =3D (struct amdgpu_device *)ras_core->dev;
> +	int r;
> +
> +	if (!state) {
> +		if (adev->nbio.ras_err_event_athub_irq.funcs)
> +			nbif_v7_10_set_ras_err_event_athub_irq_state(adev,
> +				&adev->nbio.ras_err_event_athub_irq, 0,
> +				AMDGPU_IRQ_STATE_DISABLE);
> +		return 0;
> +	}
> +
> +	if (!adev->nbio.ras_err_event_athub_irq.funcs) {
> +		adev->nbio.ras_err_event_athub_irq.funcs =3D
> +			&nbif_v7_10_ras_err_event_athub_irq_funcs;
> +		adev->nbio.ras_err_event_athub_irq.num_types =3D 1;
> +
> +		/* nbif v7_10 uses the same irq source as nbif v7_4 */
> +		r =3D amdgpu_irq_add_id(adev, SOC_V2_0_IH_CLIENTID_BIF,
> +				      NBIF_7_4__SRCID__ERREVENT_ATHUB_INTERRUPT,
> +				      &adev->nbio.ras_err_event_athub_irq);

[Severity: Medium]
Is it safe to call amdgpu_irq_add_id() here during hw_init phase 2 while
amdgpu_irq_handler() and IH dispatch are already active?

In amdgpu_device_ip_init(), ih_v8_0_sw_init() calls amdgpu_irq_init() and
amdgpu_device_ip_hw_init_phase1() enables IH before amdgpu_ras_mgr_hw_init()
runs in phase 2.  amdgpu_irq_add_id() allocates client[client_id].sources
and stores sources[src_id] with plain writes and no lock or release barrier,
while amdgpu_irq_dispatch() reads them locklessly in hardirq context.

On weakly ordered architectures, a concurrent BIF interrupt vector can
observe a partially initialized dispatch entry or src->funcs pointer and
dereference NULL or uninitialized memory.  Registering the IRQ source during
sw_init before amdgpu_irq_init() avoids mutating the table while live.

> +		if (r)
> +			return r;
> +	}

[Severity: Low]
Should this clear ras_err_event_athub_irq.funcs and num_types when
amdgpu_irq_add_id() fails?

Both the disable branch and subsequent retries use funcs as the registration
guard, and ras_nbio_hw_init() ignores the return value.  Leaving funcs set
after an allocation failure causes later retries to skip registration while
enabling the hardware interrupt, and teardown to write MMIO for an
unregistered source.

> +
> +	return nbif_v7_10_set_ras_err_event_athub_irq_state(adev,
> +			&adev->nbio.ras_err_event_athub_irq, 0,
> +			AMDGPU_IRQ_STATE_ENABLE);
> +}

[Severity: High]
Why does this call nbif_v7_10_set_ras_err_event_athub_irq_state() directly
instead of amdgpu_irq_get() and amdgpu_irq_put()?

amdgpu_irq_add_id() allocates a zero-initialized enabled_types array, and
soc_v2_0_common_late_init() skips amdgpu_irq_get() because adev->nbio.ras is
NULL for NBIF v7_10.  Calling the .set callback directly enables the
interrupt in hardware while leaving enabled_types[0] at 0.

On any GPU reset, amdgpu_device_reinit_after_reset() calls
amdgpu_irq_gpu_reset_resume_helper(), which runs amdgpu_irq_update() on
every registered IRQ source.  Seeing enabled_types[0] =3D=3D 0, it calls
.set(..., AMDGPU_IRQ_STATE_DISABLE) and permanently disables NBIF v7_10
ATHUB fatal-error interrupts until driver reload.

[Severity: Medium]
How is the ATHUB error-event interrupt disabled on suspend and restored on
resume?

nbif_v7_10_init_ras_err_event_athub_interrupt() is only called from
ras_nbio_hw_init() and ras_nbio_hw_fini().  amdgpu_ras_mgr_suspend() is a
no-op, amdgpu_ras_mgr_resume() only reloads PSP firmware, and
soc_v2_0_common_hw_fini()/soc_v2_0_common_late_init() skip
ras_err_event_athub_irq because adev->nbio.ras is NULL.

Because amdgpu_device_resume() does not call
amdgpu_irq_gpu_reset_resume_helper(), a system or runtime suspend/resume
cycle that powers down and re-POSTs the GPU leaves the interrupt enabled
during suspend and fails to reprogram RAS_ATHUB_ERR_EVENT_INTERRUPT_DISABLE
on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182615.1351=
840-1-alexander.deucher@amd.com?part=3D3
