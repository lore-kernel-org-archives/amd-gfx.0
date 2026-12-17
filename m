Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCD8606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 07:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SawaWTfq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2307810E799;
	Thu, 17 Dec 2026 07:06:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 279FB10E799
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:06:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B514840C12;
 Thu, 17 Dec 2026 07:06:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8520B1F01564;
 Thu, 17 Dec 2026 07:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491179;
 bh=qvJ6Qd3yD+PS1CeiBwULOR1kbQdA2MMqbAA9PhXfBOo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SawaWTfqrMwghUyUCAoQb5rIBHrQ3Hq9XdedjxVs4LZWTwMoF7TFqpBhH2+yjGGnO
 pBAGveO39/CgLxnHkZTVg5jY8yQslVlPOdSZ5Bn8Ft/FR1UV9OZu5/C8jYf0MPh1xz
 dcd3SHpY1HSvYHB4fGzu6lXJJYfVRh7sRuZOKDKsNS67PLdDOZeqBO+L3FtbQqjrQp
 P0A4CPi32r79r6xfRuNO4/Wg5yjaS3Nn2WzICLPGCOr/+ZBSr/YbX62vhlX6sfOMgH
 x8fOH76IUD28wfQNZkzYJm9k/MKp+TAnpa4NMjq9p5S94CEDclwANA6Gg0vl31AzgT
 KJsBpQFMBVjlg==
Message-ID: <sashiko-outbox-274657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/14] drm/amdgpu/gfx12: enable the gfx engine soft
 reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-12-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-12-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:06:19 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amdgpu: MES TLB flush races with MES halt in
  gfx_v12_0_soft_reset_gfx_cp()
- [Medium] drm/amdgpu: GFX12 engine soft reset races with userq
  map/unmap and active HQDs
- [Medium] drm/amdgpu: unmasked CP_GFX_MQD_BASE_ADDR_HI in
  gfx_v12_0_save_hqd()
- [Medium] drm/amdgpu: amdgpu_gfx_disable_kgq() drops MES errors and
  uses wrong action
- [Medium] drm/amdgpu: full reset skipped after failed soft reset if
  fence signaled
- [Medium] drm/amdgpu: RLC safe-mode race in
  gfx_v12_0_soft_reset_gfx_cp()
- [Medium] drm/amdgpu: TOCTOU race lets SDMA/MEC run during
  SOFT_RESET_GFX pulse
- [Medium] drm/amdgpu: missing golden register restore after
  SOFT_RESET_GFX
--

commit ad9bf7204fef7448f27040d3cd4af121ede52de8
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx12: enable the gfx engine soft reset

This commit sets AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET in
gfx_v12_0_sw_init() for non-SR-IOV GFX12 devices with MES enabled,
allowing a failed kernel gfx ring reset to fall back to a gfx engine
soft reset before a full GPU reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_0.c
> index e9eebefda80cf..096797eef7c38 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> @@ -1600,6 +1600,10 @@ static int gfx_v12_0_sw_init(struct amdgpu_ip_bloc=
k *ip_block)
>  		break;
>  	}
> =20
> +	if (!amdgpu_sriov_vf(adev) && adev->enable_mes &&
> +	    !adev->debug_disable_ip_block_soft_reset)
> +		adev->gfx.gfx_supported_reset |=3D AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RES=
ET;
> +

[Severity: High]
Can MES PASID TLB invalidations race with MES_HALT and
SOFT_RESET_CPF/CPG/GFX once gfx_v12_0_soft_reset_engine() is enabled?

amdgpu_device_ip_soft_reset() takes only down_read(&adev->reset_domain->sem)
and leaves compute, KFD, and SDMA engines active.  On GC 12.0.x with
enable_uni_mes and MES sched_version >=3D 0x84, gmc_v12_0_flush_gpu_tlb_pas=
id()
submits MES_SCH_API_INV_TLBS through mes_v12_0_inv_tlbs_pasid() without
acquiring amdgpu_mes_lock(&adev->mes):

CPU0                              CPU1
amdgpu_device_ip_soft_reset()
  down_read(&reset_domain->sem)
  gfx_v12_0_soft_reset_gfx_cp()
    amdgpu_mes_lock(&adev->mes)
    halt MES (MES_HALT)
                                  amdgpu_tlb_fence_work()
                                    down_read_trylock(&reset_domain->sem)
                                    gmc_v12_0_flush_gpu_tlb_pasid()
                                      mes_v12_0_inv_tlbs_pasid()
    pulse SOFT_RESET_CPF/CPG/GFX        <-- races with halted MES/reset
                                    error ignored; dma_fence_signal()
                                    pages freed  <-- DMA use-after-free

An in-flight TLB invalidation through CPF during the reset pulse can hang
MES or time out.  Because gmc_v12_0_flush_gpu_tlb_pasid() discards the retu=
rn
value, amdgpu_tlb_fence_work() signals the TLB fence without error, allowing
host pages to be freed while surviving compute and SDMA engines retain stale
TLB entries.

[Severity: Medium]
With amdgpu_user_queue=3D1, can gfx_v12_0_soft_reset_engine() race with
concurrent GFX user queue map and unmap operations?

amdgpu_device_ip_soft_reset() and amdgpu_userq_map_helper() /
amdgpu_userq_unmap_helper() all take only the read side of
adev->reset_domain->sem, and the userq helpers do not take mec.reset_mutex.
In gfx_v12_0_soft_reset_engine(), amdgpu_mes_suspend() releases
amdgpu_mes_lock() and its error is ignored, leaving a window around
amdgpu_userq_save_hqds() and after gfx_v12_0_soft_reset_gfx_cp():

CPU0                              CPU1
gfx_v12_0_soft_reset_engine()
  amdgpu_mes_suspend()
  amdgpu_userq_save_hqds()
                                  amdgpu_userq_create()
                                    amdgpu_userq_map_helper()
                                      rwsem_read(&reset_domain->sem)
                                      mes_userq_map()
  gfx_v12_0_soft_reset_gfx_cp()
    GFX_HQD_REG_RESET             <-- wipes newly mapped HQD
  amdgpu_userq_restore_hqds()     <-- queue not in saved_gfx_hqds[]

A queue mapped in that window is never saved or remapped, leaving MES
tracking a wiped HQD.  If amdgpu_mes_suspend() fails due to a hung GFX
stream, active GFX user queues can also mutate HQD state after
amdgpu_userq_save_hqds(), causing amdgpu_userq_restore_hqds() to write stale
pointers into the MQD.  Finally, a concurrent amdgpu_userq_destroy() or
amdgpu_userq_evict_all() after gfx_v12_0_soft_reset_gfx_cp() releases
amdgpu_mes_lock() can unmap against a wiped HQD or suspended MES, triggering
a spurious full GPU reset or -EBUSY from mutex_trylock(&mgr->userq_mutex).

[Severity: Medium]
Does gfx_v12_0_save_hqd() corrupt hqd->mqd_addr by shifting the unmasked
regCP_GFX_MQD_BASE_ADDR_HI register left by 32 bits?

In gc_12_0_0_sh_mask.h, regCP_GFX_MQD_BASE_ADDR_HI packs BASE_ADDR_HI in
bits [15:0] (0x0000FFFF) and APP_VMID in bits [31:28] (0xF0000000), and
gfx_v12_0_save_hqd() also omits amdgpu_gmc_sign_extend() on the 48-bit
address.  Whenever APP_VMID is non-zero or queue->mqd.gpu_addr is
sign-extended above AMDGPU_GMC_HOLE_START, the hqd.mqd_addr =3D=3D mqd_addr
check in amdgpu_userq_save_hqds() fails, so active GFX user queues are
skipped before GFX_HQD_REG_RESET clears their HQDs and are left wedged.

[Severity: Medium]
Is amdgpu_gfx_disable_kgq() the right helper for post-reset KGQ teardown in
gfx_v12_0_soft_reset_engine()?

When adev->enable_mes is true, amdgpu_gfx_disable_kgq() ignores the return
value of amdgpu_mes_unmap_legacy_queue() and always returns 0, making the
error check in gfx_v12_0_soft_reset_engine() dead code.  It also passes
PREEMPT_QUEUES instead of RESET_QUEUES; as mes_v12_0_unmap_legacy_queue()
documents, RESET_QUEUES is needed on MES >=3D 0x5a to set
remove_queue_after_reset so MES drops its internal state instead of asking
CP to preempt an already-reset queue and timing out.

[Severity: Medium]
If a timed-out job signals its hw_fence before a failing engine soft reset,
will amdgpu_device_gpu_recover() skip the full ASIC reset and leave GFX CP
halted or wiped?

Neither amdgpu_job_timedout() nor amdgpu_device_ip_soft_reset() checks
whether job->hw_fence has already signaled before calling
gfx_v12_0_soft_reset_engine().  If the slow job completes before
gfx_v12_0_soft_reset_gfx_cp() halts PFP/ME and the soft reset then fails
(for instance, gfx_v12_0_wait_gc_idle() times out leaving PFP/ME halted, or
amdgpu_userq_restore_hqds() returns -EBUSY after SOFT_RESET_GFX wiped the
HQDs and ring), fallback amdgpu_device_gpu_recover() sees
dma_fence_get_status(&job->hw_fence->base) > 0, skips
amdgpu_device_asic_reset(), and restarts the schedulers on a broken GFX CP.

[Severity: Medium]
Can gfx_v12_0_soft_reset_gfx_cp() race on adev->gfx.rlc.in_safe_mode[0] and
regRLC_SAFE_MODE with perfmon and UMD stable pstate callers?

amdgpu_gfx_rlc_enter_safe_mode() and amdgpu_gfx_rlc_exit_safe_mode() operate
on an unlocked, non-refcounted boolean, while callers such as
soc24_update_umd_stable_pstate(), amdgpu_gfx_perfmon_clk_program(), and
gfx_v12_0_update_gfx_clock_gating() synchronize only with
adev->gfx.perfmon_clk_mutex:

CPU0                              CPU1
                                  amdgpu_gfx_perfmon_clk_program()
                                    mutex_lock(&perfmon_clk_mutex)
                                    amdgpu_gfx_rlc_enter_safe_mode()
gfx_v12_0_soft_reset_gfx_cp()
  amdgpu_gfx_rlc_enter_safe_mode()  (no-op: in_safe_mode already true)
  rlc.funcs->stop(adev)
                                    amdgpu_gfx_rlc_exit_safe_mode()
  pulse SOFT_RESET_GFX              <-- RLC safe mode cleared mid-reset

An active UMD stable pstate also has RLC safe mode unconditionally cleared
when gfx_v12_0_soft_reset_gfx_cp() exits, and concurrent safe-mode callers
can spin-timeout polling RLC_SAFE_MODE.CMD while RLC F32 is halted.

[Severity: Medium]
Can concurrent SDMA or compute submissions hit GC memory interfaces during
the 50us GRBM_SOFT_RESET.SOFT_RESET_GFX pulse?

amdgpu_device_ip_soft_reset() stops only AMDGPU_RING_TYPE_GFX schedulers,
and gfx_v12_0_soft_reset_gfx_cp() never halts SDMA or MEC.  On GC
12.0.0/12.0.1, SDMA kernel rings share AMDGPU_GFXHUB(0) and use direct
doorbells outside MES (while amdgpu_mes_suspend() only sets
suspend_all_sdma_gangs on IP 12.1.0), and MEC queues remain active whenever
amdgpu_mes_suspend() fails.  After gfx_v12_0_wait_gc_idle() sees an idle
snapshot, a new SDMA or compute submission can ring its doorbell before or
during the SOFT_RESET_GFX pulse, dropping in-flight memory requests and
hanging that client until a full GPU reset.

[Severity: Medium]
Should gfx_v12_0_soft_reset_engine() re-apply golden registers after pulsing
GRBM_SOFT_RESET.SOFT_RESET_GFX?

Unlike a full IP block soft reset that re-runs gfx_v12_0_hw_init(),
gfx_v12_0_soft_reset_engine() only restores PFP/ME ucode addresses,
CP_MAX_CONTEXT, CP_DEVICE_ID, and HQDs after SOFT_RESET_GFX resets the GFX
fixed-function pipeline.  It never calls gfx_v12_0_init_golden_registers()
(which programs regDB_MEM_CONFIG and regCB_HW_CONTROL_1) or restores
fixed-function constants like regDB_RING_CONTROL, leaving those workaround
settings at hardware reset defaults until a full GPU reset or
suspend/resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D12
