Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E86606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCzZ6Ipn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A05110E0BD;
	Thu, 17 Dec 2026 06:52:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7B9A10E60E
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:51:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 634E643650;
 Thu, 17 Dec 2026 06:51:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A441F00936;
 Thu, 17 Dec 2026 06:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490313;
 bh=SBPqsuv9Ja59fgtG4J5ywGR/O0gS/3JdRu6hI4zULbw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MCzZ6Ipn+Ygq29NpHwgKqibS03vUf99TjLg4i+Ob4erw+2l5aQ2nqDX3RV5oT8oig
 w7rgH2YG9Zm18q58gcAfUQe9EtlmJ+U329C4svAvGv4XtAl2cluQGjKvwx1kOi+pnA
 Sf/MOeXZjfbZGSL2CJWkY/2QmTK/QScGssopuYkSokMsKFXEwUJ98rpafsLyUiL9NZ
 F2JuYes6qM7ZnZb0oZivG8m5/MlPN8HxZezrpEuRLdbTKvaI9eFBQeqacGDd/JYo8u
 liJ0FNC/gpxoYdq60AuriRYDQMQJApZwtnyjpoOaUERpPmCDgsz1xsOSVzfcNmBCLM
 TYWqvNnu6rJvA==
Message-ID: <sashiko-outbox-274629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/14] drm/amdgpu/gfx12: add a gfx engine soft reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-8-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-8-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:51:52 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdgpu: userq map/unmap races with
  gfx_v12_0_soft_reset_engine()
- [Medium] drm/amdgpu: stale MAPPED state on unmap error in
  amdgpu_userq_restore_hqds()
- [Medium] drm/amdgpu: amdgpu_gfx_disable_kgq() hides MES errors and
  skips RESET_QUEUES
- [Medium] drm/amdgpu: gfx_v12_0_soft_reset_gfx_cp() ignores CP memory
  drain timeouts
- [Medium] drm/amdgpu: unsynchronized RLC safe mode calls in
  gfx_v12_0_soft_reset_gfx_cp()
- [Medium] drm/amdgpu: gfx_v12_0_soft_reset_gfx_cp() unlocks MES before
  PFP/ME reboot
- [Low] drm/amdgpu: long non-yielding udelay() loops in
  gfx_v12_0_soft_reset_gfx_cp()
--

commit ae2a90697468a9572d6df29befbf7449e7fa2095
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx12: add a gfx engine soft reset

This commit implements soft_reset_engine() for GFX 12 to reset CPF/CPG,
PFP/ME, and the graphics HQDs while keeping MEC, MES, and compute queues
running, then restarts PFP/ME and restores the kernel and user graphics
queues.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_0.c
> index fb0d1065f6cae..7b1aa93ed3f51 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> @@ -3882,6 +3882,138 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_=
ip_block *ip_block)

[ ... ]

> +/* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
> +static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
> +{
> +	u32 tmp, cntl, me_cntl;
> +	int i;
> +
> +	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
> +	/* MES fetches its queues through CPF: keep it out of the reset. */
> +	amdgpu_mes_lock(&adev->mes);

[Severity: Medium]
Can these amdgpu_gfx_rlc_enter_safe_mode() and
amdgpu_gfx_rlc_exit_safe_mode() calls race with concurrent safe-mode users
or clear an active UMD stable pstate safe mode?

amdgpu_gfx_rlc_enter_safe_mode() and amdgpu_gfx_rlc_exit_safe_mode() toggle
the unlocked, non-refcounted boolean adev->gfx.rlc.in_safe_mode[0].  Because
amdgpu_device_ip_soft_reset() holds only down_read(&adev->reset_domain->sem)
and this path does not take adev->gfx.perfmon_clk_mutex, concurrent callers
such as soc24_update_umd_stable_pstate() or amdgpu_gfx_perfmon_clk_program()
can race on in_safe_mode[0] and regRLC_SAFE_MODE:

CPU0                              CPU1
gfx_v12_0_soft_reset_gfx_cp()     soc24_update_umd_stable_pstate()
  amdgpu_gfx_rlc_enter_safe_mode()  mutex_lock(&perfmon_clk_mutex)
  WREG32(regGRBM_SOFT_RESET, ...)   amdgpu_gfx_rlc_exit_safe_mode()
                                      <-- clears safe mode mid-reset

Even without concurrency, if a UMD stable pstate session already holds RLC
safe mode, enter_safe_mode() is a no-op and the later exit_safe_mode()
unconditionally clears safe mode while the session still expects it active.

[ ... ]

> +	/* A CP DMA in flight during the reset leaves the ME busy after it. */
> +	for (i =3D 0; i < adev->usec_timeout; i++) {
> +		if (!(RREG32_SOC15(GC, 0, regCP_STAT) & GFX12_CP_STAT_MEM_BUSY))
> +			break;
> +		udelay(1);
> +	}

[Severity: Medium]
Should this drain loop check for timeout instead of continuing into the
GRBM_SOFT_RESET pulse with CP memory requests still in flight?

Neither this loop nor the post-reset GFX12_CP_STAT_MEM_BUSY loop checks
whether it timed out.  If a CP DMA or memory interface transaction does not
drain, pulsing SOFT_RESET_CPF | SOFT_RESET_CPG anyway can leave ME stuck
busy or wedge shared memory interfaces while MEC and MES keep running.
Aborting on timeout before the pulse (after unlocking MES and exiting RLC
safe mode) lets recovery escalate cleanly to a full GPU reset, and checking
the post-reset loop avoids spinning through another full timeout.

[ ... ]

> +	/* The halted PFP stays busy: only wait for the memory requests. */
> +	for (i =3D 0; i < adev->usec_timeout; i++) {
> +		if (!(RREG32_SOC15(GC, 0, regCP_STAT) & GFX12_CP_STAT_MEM_BUSY))
> +			break;
> +		udelay(1);
> +	}
> +	/* A VMID reset the hung PFP didn't handle survives the reset. */
> +	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
> +	amdgpu_mes_unlock(&adev->mes);
> +
> +	gfx_v12_0_set_pfp_ucode_start_addr(adev);
> +	gfx_v12_0_set_me_ucode_start_addr(adev);

[Severity: Medium]
Is amdgpu_mes_unlock(&adev->mes) called too early here, while PFP and ME
are still halted?

Because amdgpu_device_ip_soft_reset() holds only
down_read(&adev->reset_domain->sem), a concurrent KFD or userqueue thread
can acquire amdgpu_mes_lock() immediately after this unlock and submit MES
commands before PFP/ME start addresses are programmed and the engines are
unhalted:

CPU0                              CPU1
gfx_v12_0_soft_reset_gfx_cp()     add_queue_mes()
  amdgpu_mes_unlock(&adev->mes)
                                    amdgpu_mes_lock(&adev->mes)
                                    add_hw_queue()  <-- PFP/ME halted
  gfx_v12_0_set_pfp_ucode_...()
  WREG32(regCP_ME_CNTL, ...0)

That can cause MES command timeouts or CPF activity that makes the final
regCP_STAT idle poll fail.  Existing GC 12.0 reset paths such as
mes_v12_0_reset_queue_mmio() already take adev->srbm_mutex under
amdgpu_mes_lock(), so keeping the MES lock until PFP/ME are unhalted and
idle avoids this window.

[ ... ]

> +	for (i =3D 0; i < adev->usec_timeout; i++) {
> +		if (!RREG32_SOC15(GC, 0, regCP_STAT))
> +			return 0;
> +		udelay(1);
> +	}
> +	return -ETIMEDOUT;
> +}

[Severity: Low]
Can these three sequential udelay(1) loops in gfx_v12_0_soft_reset_gfx_cp()
use a sleeping poll helper such as read_poll_timeout() or usleep_range()?

This function runs in sleepable workqueue context, and adev->usec_timeout
is 100 ms on bare metal (1 s in emulation mode).  When regCP_STAT stays
busy, three non-yielding udelay(1) loops monopolize a CPU core for 300 ms+
on non-preemptible kernels while holding amdgpu_mes_lock() across the first
two loops and stalling concurrent KFD/compute MES operations.

> +static int gfx_v12_0_soft_reset_engine(struct amdgpu_ip_block *ip_block,
> +				       enum amdgpu_ring_type ring_type, u32 inst)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int i, r;
> +
> +	if (ring_type !=3D AMDGPU_RING_TYPE_GFX || inst)
> +		return -EOPNOTSUPP;
> +
> +	mutex_lock(&adev->gfx.mec.reset_mutex);
> +	amdgpu_gfx_off_ctrl(adev, false);
> +
> +	/* A hung gfx stream can keep MES from suspending: reset anyway. */
> +	amdgpu_mes_suspend(adev, 0);
> +	amdgpu_userq_save_hqds(adev, AMDGPU_HW_IP_GFX);
> +
> +	r =3D gfx_v12_0_soft_reset_gfx_cp(adev);

[Severity: High]
What prevents concurrent GFX userqueue map or unmap operations from racing
with gfx_v12_0_soft_reset_engine()?

amdgpu_userq_map_helper() and amdgpu_userq_unmap_helper() serialize against
resets with guard(rwsem_read)(&adev->reset_domain->sem) and do not take
adev->gfx.mec.reset_mutex.  Because amdgpu_device_ip_soft_reset() also
takes only down_read(&adev->reset_domain->sem), userqueue operations can
run throughout this sequence:

CPU0                              CPU1
gfx_v12_0_soft_reset_engine()     amdgpu_userq_create()
  amdgpu_mes_suspend()              amdgpu_userq_map_helper()
  amdgpu_userq_save_hqds()            down_read(&reset_domain->sem)
                                      mes_userq_map()  <-- new GFX HQD
  gfx_v12_0_soft_reset_gfx_cp()
    GFX_HQD_REG_RESET =3D 1  <-- wipes HQD not in saved_gfx_hqds[]
  amdgpu_userq_restore_hqds()  <-- never remaps or marks it hung

The newly mapped queue loses its HQD without being recorded in
saved_gfx_hqds[], leaving MES and hardware out of sync.  Similarly, a
concurrent amdgpu_userq_destroy() can unmap a queue against a suspended MES
or cleared HQD and schedule a full GPU reset.

[ ... ]

> +	/* The reset cleared the HQD of the kernel gfx queue: map it again. */
> +	r =3D amdgpu_gfx_disable_kgq(adev, 0);
> +	if (r)
> +		goto fail;

[Severity: Medium]
Does amdgpu_gfx_disable_kgq() propagate MES errors or pass RESET_QUEUES on
GC 12.0?

GC 12.0 unconditionally sets adev->enable_mes, so amdgpu_gfx_disable_kgq()
takes the MES branch:

drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c:amdgpu_gfx_disable_kgq() {
	if (adev->enable_mes) {
		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
			for (i =3D 0; i < adev->gfx.num_gfx_rings; i++) {
				j =3D i + xcc_id * adev->gfx.num_gfx_rings;
				amdgpu_mes_unmap_legacy_queue(adev,
						      &adev->gfx.gfx_ring[j],
						      PREEMPT_QUEUES, 0, 0, xcc_id);
			}
		}
		return 0;
	}
}

Because the return value is discarded and 0 is always returned, the
"if (r) goto fail;" check is dead code and an unmap failure silently
proceeds to overwrite the live MQD and double-map the queue.  Passing
PREEMPT_QUEUES instead of RESET_QUEUES also prevents
mes_v12_0_unmap_legacy_queue() from setting remove_queue_after_reset, so
MES asks CP to preempt an already-reset queue rather than dropping its
internal state as amdgpu_gfx_mes_reset_queue_start() does.

[ ... ]

> +	r =3D amdgpu_userq_restore_hqds(adev, AMDGPU_HW_IP_GFX);
> +	if (r)
> +		goto fail;

[Severity: Medium]
If userq_funcs->unmap(queue) fails inside amdgpu_userq_restore_hqds(),
does leaving queue->state as AMDGPU_USERQ_STATE_MAPPED cause a duplicate
unmap during the fallback full GPU reset?

When userq_funcs->unmap(queue) returns an error,
amdgpu_userq_restore_hqds() unlocks mgr->userq_mutex and returns without
transitioning queue->state to AMDGPU_USERQ_STATE_HUNG (unlike
amdgpu_userq_unmap_helper()).  When the engine reset fails and escalates to
amdgpu_device_gpu_recover(), amdgpu_userq_pre_reset() sees
AMDGPU_USERQ_STATE_MAPPED and calls userq_funcs->unmap(queue) a second
time.

On GFX 12 this issues a redundant failing remove_hw_queue request to MES;
on RS64-mem MES ASICs, mes_userq_unmap() frees queue->gang_ctx_array_index
from mes->gang_ctx_bitmap even on error, so the second unmap can double
free a slot already reassigned to another user's queue.  Marking the queue
AMDGPU_USERQ_STATE_HUNG and force-completing its fence on unmap error
before returning would prevent the duplicate unmap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D8
