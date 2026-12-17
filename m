Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68444606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 07:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5lPpwf/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F10CE10E966;
	Thu, 17 Dec 2026 07:09:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDDED112C35
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 07:09:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F019160CE6;
 Thu, 17 Dec 2026 07:09:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CD41F00936;
 Thu, 17 Dec 2026 07:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491361;
 bh=tNC0tgwp6ekI9od6pMBRrwSuLW8rjXQSvUa1o/dhVVg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=P5lPpwf/rhT12l7YFyCzwBATaWjPY7hQFtAPKxmXS1r988tJa6rP7LRyGKN7yANF6
 33qY4hnvQdrJEa0CR4t8HUYtHqRnKtFHNkgNKyPH2S+UTfrTincDyZo4QNOEXkVzvO
 6ju6NQ7sT48gARJ3NNbqt2BcHy18TXw63vUJtTxV0c1qc3PzcCpvbOp7lPVPDIS1QH
 nlmwPOCvcWFUjzqe5FbrskFlxyp89e1A4xnUfW1ZqR1aD+pTSzE+PuOBMf7hWLsRsh
 DCEp2BT6bjItz9j7kXxcYSfIyXcgGRV+isTg/YEv/F1CilL0QwQVF1BAp6VCqZRnuk
 XyJBArhE+6hJA==
Message-ID: <sashiko-outbox-274660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/14] drm/amdgpu/gfx11: enable the gfx engine soft
 reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-13-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-13-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:09:21 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu/gfx11: userq map/unmap races with
  gfx_v11_0_soft_reset_engine()
- [Medium] drm/amdgpu: amdgpu_gfx_disable_kgq() ignores MES unmap errors
  in soft reset
- [Medium] drm/amdgpu/gfx11: RLC safe-mode race in
  gfx_v11_0_soft_reset_gfx_cp()
- [Medium] drm/amdgpu/gfx11: DB_RING_CONTROL not restored after
  SOFT_RESET_GFX
- [Low] drm/amdgpu/gfx11: missing MES fw version check for GFX engine
  soft reset
--

commit ce733deacb5364cd38173f86fce4a340f14ba7ab
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/gfx11: enable the gfx engine soft reset

This commit enables AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET for GFX on GC
11.5.1 and 11.5.3 non-VF devices with MES and kernel GFX queues enabled.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v11_0.c
> index 47f448c7dbf15..4a04cd30edeac 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
> @@ -1965,6 +1965,13 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_bloc=
k *ip_block)
>  		break;
>  	}
> =20
> +	/* Only on the GC versions it was verified on */
> +	if ((amdgpu_ip_version(adev, GC_HWIP, 0) =3D=3D IP_VERSION(11, 5, 1) ||
> +	     amdgpu_ip_version(adev, GC_HWIP, 0) =3D=3D IP_VERSION(11, 5, 3)) &&
> +	    !amdgpu_sriov_vf(adev) && adev->enable_mes && !adev->gfx.disable_kq=
 &&
> +	    !adev->debug_disable_ip_block_soft_reset)
> +		adev->gfx.gfx_supported_reset |=3D AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RES=
ET;

[Severity: Medium]
Can concurrent user queue map/unmap operations race with
gfx_v11_0_soft_reset_engine() in mixed mode?

This enables engine soft reset whenever !adev->gfx.disable_kq, which
includes mixed kernel and user queue mode (amdgpu_user_queue=3D1).
amdgpu_device_ip_soft_reset() takes only down_read(&adev->reset_domain->sem)
when soft_reset_engine is set, and amdgpu_userq_map_helper() and
amdgpu_userq_unmap_helper() also take only the read lock.

CPU0                                    CPU1
amdgpu_device_ip_soft_reset()
  down_read(&reset_domain->sem)
  gfx_v11_0_soft_reset_engine()
    amdgpu_mes_suspend()
    amdgpu_userq_save_hqds()
                                        amdgpu_userq_create()
                                          amdgpu_userq_map_helper()
                                            down_read(&reset_domain->sem)
                                            mes_userq_map()
    gfx_v11_0_soft_reset_gfx_cp()
      wipes GFX HQDs                    <-- newly mapped userq HQD lost

Because the newly mapped GFX user queue is not in the saved HQDs,
gfx_v11_0_soft_reset_gfx_cp() clears its hardware HQD while it stays in
AMDGPU_USERQ_STATE_MAPPED, leaving that queue permanently hung.  A
concurrent amdgpu_userq_unmap_helper() can also fail against the hung CP or
hold userq_mutex and cause amdgpu_userq_restore_hqds() to abort with -EBUSY.

[Severity: Medium]
Will gfx_v11_0_soft_reset_engine() miss MES unmap failures from
amdgpu_gfx_disable_kgq()?

Engine soft reset is only enabled when adev->enable_mes is true, and
gfx_v11_0_soft_reset_engine() relies on amdgpu_gfx_disable_kgq() returning
an error to abort before restoring MQDs and remapping KGQs.  However, the
MES path in amdgpu_gfx_disable_kgq() discards the error:

drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c:amdgpu_gfx_disable_kgq() {
    ...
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
    ...
}

If MES fails to unmap a legacy GFX queue after the CP soft reset, the reset
path continues on to overwrite the MQD buffer and remap the queue while MES
may still track it as mapped, instead of falling back to a full GPU reset.

[Severity: Medium]
Does gfx_v11_0_soft_reset_gfx_cp() race with
amdgpu_gfx_perfmon_clk_program() on RLC safe mode?

Both amdgpu_device_ip_soft_reset() and kfd_profiler_perfmon_clk() hold only
down_read(&adev->reset_domain->sem), and amdgpu_gfx_rlc_enter_safe_mode()
and amdgpu_gfx_rlc_exit_safe_mode() gate on an unlocked, non-refcounted
boolean adev->gfx.rlc.in_safe_mode[xcc_id].

CPU0                                    CPU1
kfd_profiler_perfmon_clk()              amdgpu_device_ip_soft_reset()
  down_read(&reset_domain->sem)           down_read(&reset_domain->sem)
  amdgpu_gfx_perfmon_clk_program()
    amdgpu_gfx_rlc_enter_safe_mode()
      in_safe_mode[0] =3D true
                                          gfx_v11_0_soft_reset_gfx_cp()
                                            amdgpu_gfx_rlc_enter_safe_mode()
                                              sees in_safe_mode[0] =3D=3D t=
rue
    amdgpu_gfx_rlc_exit_safe_mode()
      unset_safe_mode()
      in_safe_mode[0] =3D false
                                            rlc.funcs->stop()
                                            pulse SOFT_RESET_GFX
                                              <-- safe mode disabled

This lets SOFT_RESET_GFX execute with RLC safe mode turned off, which can
fail the engine soft reset or corrupt clock-gating state.  In the reverse
interleaving, amdgpu_gfx_rlc_enter_safe_mode() can poll a halted RLC F32
until timeout.

[Severity: Medium]
Is regDB_RING_CONTROL restored after SOFT_RESET_GFX on 2-pipe F32
configurations?

On GC 11.5.1 and 11.5.3 with F32 firmware and TMZ disabled, num_pipe_per_me
is 2 and gfx_v11_0_constants_init() clears DB_RING_CONTROL.COUNTER_CONTROL
to split occlusion counters across both GFX pipes.  Because
gfx_v11_0_soft_reset_gfx_cp() pulses SOFT_RESET_GFX and neither the reset
path nor gfx_v11_0_cp_gfx_start() reprograms regDB_RING_CONTROL, it reverts
to its reset default of 1 and breaks occlusion query counters on gfx_ring[1]
until a full GPU reset.

[Severity: Low]
Should this check that MES firmware supports suspend/resume before enabling
engine soft reset?

gfx_v11_0_soft_reset_engine() calls amdgpu_mes_suspend() before halting MES
and pulsing SOFT_RESET_GFX, but amdgpu_mes_suspend_resume_all_supported()
requires MES firmware version 0x63 or newer on GFX11 and turns suspend and
resume into silent no-ops on older versions.  On older MES firmware, active
compute and KFD queues stay mapped on MEC HQDs during the SOFT_RESET_GFX
pulse, so concurrent work submitted via doorbell can hang those queues.
Checking adev->mes.fw_version[0] >=3D 0x63 here would avoid enabling it on
unsupported firmware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D13
