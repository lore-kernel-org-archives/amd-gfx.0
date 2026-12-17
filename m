Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F133E606A32D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S573UBfr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8475F1121FC;
	Thu, 17 Dec 2026 06:58:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E8A31121FC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:58:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 86589609F4;
 Thu, 17 Dec 2026 06:58:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABB21F00936;
 Thu, 17 Dec 2026 06:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490728;
 bh=wqKt9+gwgcGSvTEHhw3NAYe5SeHmNvOeYDy66c4Hpg8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S573UBfrHQD4NB0R4LltCeY4H0KY95MjIcDdZIQmF97hw5/5A/T3UD5qcJNtowEZk
 CvnFV+JvZt94NoooX2hcRYS4VR4oa1tvmJHnLoIL36oqw4gcKi0pyb5RU9Eeywkrzp
 oPyP8nKUG0CIEnNMKy7D4WmnXq0CvoiZ1t3nQX2yuGlRFD80N4eJSU59ciL/MCeMSw
 v0uA7ATg81aMZj1PML8ZcIv6PHR5cTtCapYW9m8gwuAJldNAZwOOhch1AGbv6faKoz
 /P/7/CEflkLu8wISCNTO0Q7MClo7n0xWYIVrHrBa6fpONjor2jN/7D1KRuP085JwGz
 xpKavN7odmtlw==
Message-ID: <sashiko-outbox-274642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/14] drm/amdgpu/gfx11: add a gfx engine soft reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-9-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-9-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:58:47 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amdgpu: gfx_v11_0_cp_gfx_start() causes lock inversion in
  engine reset
- [High] drm/amdgpu: userq map/unmap and notify work race with GFX11
  engine reset
- [Medium] drm/amdgpu: gfx11 engine reset hides MES unmap errors and
  skips RESET_QUEUES
- [Medium] drm/amdgpu: gfx_v11_0_soft_reset_engine() lacks MES firmware
  version guards
- [Medium] drm/amdgpu: unsynchronized RLC safe mode in
  gfx_v11_0_soft_reset_gfx_cp()
- [Low] drm/amdgpu: soft_reset_engine shadows gfx_v11_0_soft_reset() as
  dead code
--

commit afa791576b2e10320293b42d0586c3fc775dc892
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx11: add a gfx engine soft reset

This commit implements soft_reset_engine() for the GFX11 graphics engine,
halting and pulsing CPF/CPG, restoring kernel graphics queues and user
queue HQDs, and wiring it into gfx_v11_0_ip_funcs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index a07e0f76f2e2d..032ea212b62c7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -6829,6 +6829,136 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu=
_ring *ring)

[ ... ]

> +/* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
> +static int gfx_v11_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
> +{
> +	u32 tmp, cntl, me_cntl;
> +	int i;
> +
> +	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);

[ ... ]

> +	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);

[Severity: Medium]
Can concurrent callers clear RLC safe mode mid-reset, or have their own
safe-mode hold dropped when this function exits it?

Because soft_reset_engine runs under down_read(&adev->reset_domain->sem)
and only holds adev->gfx.mec.reset_mutex, paths such as KFD profiler
ioctls (amdgpu_gfx_perfmon_clk_program()) now run concurrently with the
reset.  amdgpu_gfx_rlc_enter_safe_mode() and
amdgpu_gfx_rlc_exit_safe_mode() use an unlocked, non-refcounted
in_safe_mode[xcc_id] boolean:

CPU0                              CPU1
                                  amdgpu_gfx_perfmon_clk_program()
                                    amdgpu_gfx_rlc_enter_safe_mode()
gfx_v11_0_soft_reset_gfx_cp()
  amdgpu_gfx_rlc_enter_safe_mode()
    (sees in_safe_mode =3D=3D true)
  WREG32(..., regGRBM_SOFT_RESET)
                                    amdgpu_gfx_rlc_exit_safe_mode()
                                      <-- re-enables CG mid-reset

Re-enabling GFX clock gating during the CPF/CPG reset pulse can break
engine recovery and escalate to a full GPU reset.  Unconditionally calling
amdgpu_gfx_rlc_exit_safe_mode() also drops safe mode while an active UMD
stable pstate expects it to remain entered.

[ ... ]

> +static int gfx_v11_0_soft_reset_engine(struct amdgpu_ip_block *ip_block,
> +				       enum amdgpu_ring_type ring_type, u32 inst)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int i, r;
> +
> +	if (ring_type !=3D AMDGPU_RING_TYPE_GFX || inst)
> +		return -EOPNOTSUPP;

[Severity: Medium]
Should gfx_v11_0_soft_reset_engine() check MES firmware support and return
-EOPNOTSUPP on older GFX11 MES versions?

Unlike GFX12, GFX11 gates both suspend/resume-all and legacy queue mapping
on MES scheduler version.  When mes_rev < 0x63,
amdgpu_mes_suspend_resume_all_supported() returns false, so
amdgpu_mes_suspend() silently returns 0 and amdgpu_userq_save_hqds()
snapshots HQDs while MES is still scheduling and preempting queues.

When mes_rev < 0x47, mes_v11_0_kiq_hw_init() sets
adev->mes.enable_legacy_queue_map =3D false while mes_v11_0_hw_init() hands
KIQ to MES and clears kiq[0].ring.sched.ready.  amdgpu_gfx_enable_kgq()
then falls through to submitting kiq_map_queues directly onto the
disabled, MES-owned KIQ ring, corrupting MES/KIQ state.

> +	mutex_lock(&adev->gfx.mec.reset_mutex);
> +	amdgpu_gfx_off_ctrl(adev, false);
> +
> +	/* A hung gfx stream can keep MES from suspending: reset anyway. */
> +	amdgpu_mes_suspend(adev, 0);
> +	amdgpu_userq_save_hqds(adev, AMDGPU_HW_IP_GFX);
> +
> +	r =3D gfx_v11_0_soft_reset_gfx_cp(adev);

[Severity: High]
Can user queue map/unmap and the GFX11 unmap-notify worker race with
gfx_v11_0_soft_reset_engine()?

Wiring .soft_reset_engine switches amdgpu_device_ip_soft_reset() from
down_write to down_read on adev->reset_domain->sem.
amdgpu_userq_map_helper() and amdgpu_userq_unmap_helper() guard against
resets only with down_read(&adev->reset_domain->sem) and do not take
mec.reset_mutex, while gfx_v11_0_soft_reset_engine() drops the MES lock
between steps:

CPU0                              CPU1
gfx_v11_0_soft_reset_engine()
  amdgpu_mes_suspend()
  amdgpu_userq_save_hqds()
                                  amdgpu_userq_map_helper()
                                    down_read(&reset_domain->sem)
                                    mes_userq_map()
                                    queue->state =3D MAPPED
  gfx_v11_0_soft_reset_gfx_cp()
    (wipes all GFX HQDs)
  amdgpu_userq_restore_hqds()
    (skips queue; not saved)      <-- mapped queue left with wiped HQD

Because the newly mapped queue is not in saved_gfx_hqds[], it is left
marked AMDGPU_USERQ_STATE_MAPPED with a wiped HQD and never restored.

On GFX11, oversubscribed user queues also run
amdgpu_mes_userq_notify_unmap_work_handler() every 50 us.  Its
down_read_trylock(&adev->reset_domain->sem) now succeeds throughout the
engine reset, letting it send MES_MISC_OP_NOTIFY_WORK_ON_UNMAPPED_QUEUE
while gangs are suspended and HQDs are cleared.

[ ... ]

> +	/* The reset cleared the HQD of the kernel gfx queue: map it again. */
> +	r =3D amdgpu_gfx_disable_kgq(adev, 0);
> +	if (r)
> +		goto fail;
> +	for (i =3D 0; i < adev->gfx.num_gfx_rings; i++)
> +		amdgpu_gfx_mqd_reset_restore(&adev->gfx.gfx_ring[i]);

[Severity: Medium]
Does amdgpu_gfx_disable_kgq() hide MES unmap errors and use the wrong
unmap action after an HQD reset?

In amdgpu_gfx_disable_kgq(), the adev->enable_mes branch (always taken on
GFX11) discards the return value of amdgpu_mes_unmap_legacy_queue() and
always returns 0, so the if (r) goto fail check here is dead code.  If MES
rejects or times out on the unmap, the MQD is overwritten and KGQ is
remapped over inconsistent MES state instead of aborting to a full reset.

amdgpu_gfx_disable_kgq() also passes PREEMPT_QUEUES instead of
RESET_QUEUES, so mes_v11_0_unmap_legacy_queue() does not set
remove_queue_after_reset (unlike amdgpu_gfx_mes_reset_queue_start()),
asking MES to preempt an already-reset HQD rather than drop its internal
state.

> +	r =3D amdgpu_gfx_enable_kgq(adev, 0);
> +	if (!r)
> +		r =3D gfx_v11_0_cp_gfx_start(adev);
> +	if (r)
> +		goto fail;
> +
> +	r =3D amdgpu_userq_restore_hqds(adev, AMDGPU_HW_IP_GFX);

[Severity: High]
Can gfx_v11_0_cp_gfx_start() trigger a lock-ordering inversion on
userq_mutex and corrupt user queue HQD restoration when enforce_isolation
is enabled?

Unlike gfx_v12_0_cp_gfx_start(), gfx_v11_0_cp_gfx_start() submits
clear-state packets via amdgpu_ring_alloc(), which invokes
gfx_v11_0_ring_begin_use() ->
amdgpu_gfx_enforce_isolation_ring_begin_use() ->
amdgpu_gfx_kfd_sch_ctrl().  When enforce_isolation is enabled and KFD is
initialized, amdgpu_gfx_kfd_sch_ctrl() takes userq_sch_mutex and calls
amdgpu_userq_stop_sched_for_enforce_isolation(), which takes
uqm->userq_mutex.

Because amdgpu_device_ip_soft_reset() already holds
down_read(&adev->reset_domain->sem), this inverts the lockdep order
(userq_sch_mutex and userq_mutex nest outside reset_domain->sem) and can
ABBA deadlock if a reset writer queues between a userq ioctl and the
engine reset:

CPU0                              CPU1
----                              ----
down_read(&reset_domain->sem)
                                  lock(&uqm->userq_mutex)
                                  down_read(&reset_domain->sem)
                                    (blocks behind queued writer)
lock(&uqm->userq_mutex)

 *** DEADLOCK ***

CPU0: amdgpu_device_ip_soft_reset() -> gfx_v11_0_soft_reset_engine()
      -> gfx_v11_0_cp_gfx_start() -> amdgpu_ring_alloc()
      -> amdgpu_gfx_kfd_sch_ctrl()
      -> amdgpu_userq_stop_sched_for_enforce_isolation()
CPU1: amdgpu_userq_create() -> amdgpu_userq_map_helper()

In addition, amdgpu_userq_stop_sched_for_enforce_isolation() runs while
MES is suspended and before amdgpu_userq_restore_hqds(), moving mapped GFX
user queues out of AMDGPU_USERQ_STATE_MAPPED via
amdgpu_userq_preempt_helper().  amdgpu_userq_restore_hqds() then skips
those queues instead of restoring their HQDs or forcing fence completion
on connected queues.

[ ... ]

> @@ -7074,6 +7204,7 @@ static const struct amd_ip_funcs gfx_v11_0_ip_funcs=
 =3D {
>  	.suspend =3D gfx_v11_0_suspend,
>  	.resume =3D gfx_v11_0_resume,
>  	.wait_for_idle =3D gfx_v11_0_wait_for_idle,
> +	.soft_reset_engine =3D gfx_v11_0_soft_reset_engine,
>  	.soft_reset =3D gfx_v11_0_soft_reset,

[Severity: Low]
Does registering .soft_reset_engine make .soft_reset and
gfx_v11_0_soft_reset() unreachable dead code?

amdgpu_device_ip_soft_reset() is the only caller of .soft_reset and never
falls back to it when .soft_reset_engine is set, even on -EOPNOTSUPP.  If
engine soft reset supersedes IP-block soft reset on GFX11, .soft_reset and
gfx_v11_0_soft_reset() can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D9
