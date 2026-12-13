Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80484606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 22:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gP8tDtUD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2772110E0A4;
	Sun, 13 Dec 2026 22:34:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1930110F2C2
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 22:34:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C41D144174;
 Sun, 13 Dec 2026 22:34:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921261F00936;
 Sun, 13 Dec 2026 22:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797201243;
 bh=7S4EuKzTqw24ejRhuXRL0zXEMIe8CLQDLs9gssPUjGI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gP8tDtUDAIXpRG/JQ3T577p4ZxWD9/xpfbuDLLTCKha+3PcCARSXuoYto1i7CT3Uf
 x0ZFsBtFWze3gC9vy3lVXVINlHztjDaBCvFYkzyVY80vjH+P8McHNHTQdroDPplwgq
 mQyz7II3T2AYTb4pInyrbsfj4+zcDSXOzrtt/A81uUH1+yaE7vhrr0fyBiHPhl+hfy
 ti0RRYvsbkftUAy2x+YytfJl6DjpWxxSYo61L/FrjHfRCFWsYLCWKlsHcAUIGKftTe
 chW6e11+XNynshqXHsrXLAy9pIZVbpFC/XoDM02g6u6XbIULVR0W59mINTIzcrv7sY
 ugtYTnkO/ut6Q==
Message-ID: <sashiko-outbox-267358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213221627.25841-1-tribbin@gmail.com>
References: <20261213221627.25841-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:34:03 +0000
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
- [Medium] drm/amd/display: resume guard violates FAMS UCLK pin and
  watermark contract
- [Medium] drm/amd/display: skipped UCLK pin omits dramclk floor and
  desyncs P-State cache
- [Medium] drm/amd/display: dcn3_update_clocks() prematurely clears
  resume_uclk_pin_guard
- [Medium] drm/amd/display: FAMS guard in dcn3_update_clocks()
  mismatches commit trace
--

commit 879fb3bd5517ccc1d44c8fd1b6d861756c558930
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume

This commit adds a resume_uclk_pin_guard flag to dcn3_update_clocks() to
skip pinning PPCLK_UCLK to its maximum frequency on the first post-resume
transition into firmware-based MCLK switching.

> The captured post-resume state
> has p_state_change_support and fw_based_mclk_switching clear and
> dramclk_khz at the lowest level, and the probe trace shows
> dcn3_update_clocks() sending UCLK min=3Dmax=3D1124 twice through the
> !p_state_change_support branch.

[Severity: Medium]
Can the new guard suppress either a commit with fw_based_mclk_switching
clear or the second UCLK min=3Dmax send reported in this trace?

dm_resume() calls dcn3_init_clocks() only once per S3 resume, and the
first dcn3_update_clocks() call populates a non-zero dispclk_khz via
dcn2_read_clocks_from_hw_dentist(), so resume_uclk_pin_guard can arm at
most once.  Reaching the !p_state_change_support send a second time
requires either an intervening p_state_change_support =3D=3D true call (whi=
ch
clears resume_uclk_pin_guard) or a dc_mode_softmax update with
prev_p_state_change_support =3D=3D false, so the second send still pins UCLK
to max.

In addition, the guard requires
context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching to be true, so when the
post-resume context has fw_based_mclk_switching clear, even the first send
is not skipped.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c=
 b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> index 80bdaf762a236..de3a18eff086f 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> @@ -216,6 +216,13 @@ static void dcn3_update_clocks(struct clk_mgr *clk_m=
gr_base,
>  		/* this is from resume or boot up, if forced_clock cfg option used, we=
 bypass program dispclk and DPPCLK, but need set them for S3. */
>  		force_reset =3D true;
> =20
> +		/* Resume only: boot keeps the stock pin, which a mode that
> +		 * genuinely lacks P-State switching needs. update_clocks_done
> +		 * marks the first post-probe call as boot rather than resume.
> +		 */
> +		if (clk_mgr_base->clks.dispclk_khz =3D=3D 0 && clk_mgr->update_clocks_=
done)
> +			clk_mgr->resume_uclk_pin_guard =3D true;
> +
>  		dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
> =20
>  		/* force_clock_mode 0x1:  force reset the clock even it is the same cl=
ock as long as it is in Passive level. */
> @@ -252,6 +259,10 @@ static void dcn3_update_clocks(struct clk_mgr *clk_m=
gr_base,
>  	clk_mgr_base->clks.prev_p_state_change_support =3D clk_mgr_base->clks.p=
_state_change_support;
>  	p_state_change_support =3D new_clocks->p_state_change_support;
> =20
> +	/* P-State support observed; close the resume guard */
> +	if (p_state_change_support)
> +		clk_mgr->resume_uclk_pin_guard =3D false;
> +

[Severity: Medium]
Does the two-phase S3 resume commit disarm resume_uclk_pin_guard before
real planes are attached?

amdgpu_dm_atomic_commit_tail() commits streams via dc_commit_streams()
before amdgpu_dm_commit_planes().  Because dc->current_state has zero
streams after resume, dc_commit_streams() validates with plane_count =3D=3D=
 0,
where dcn20_populate_dml_pipes_from_context() caps the synthetic viewport
to 1920x1080 and dcn20_calculate_dlg_params() forces
p_state_change_support =3D true.

That first dcn3_update_clocks() call arms resume_uclk_pin_guard, reads a
non-zero dispclk_khz (preventing re-arming), and immediately clears
resume_uclk_pin_guard before Phase 2 attaches the real planes that enter
FAMS.  Even if Phase 1 enters fw_based_mclk_switching,
legacy_commit_state_hw() runs optimize_bandwidth() before returning and
clears the guard before Phase 2.

Clearing resume_uclk_pin_guard directly from
new_clocks->p_state_change_support also disarms it on safe_to_lower =3D=3D
false calls where should_update_pstate_support() returns false, before
clks.p_state_change_support is actually established.

[ ... ]

> @@ -265,8 +276,14 @@ static void dcn3_update_clocks(struct clk_mgr *clk_m=
gr_base,
>  			update_pstate_unsupported_clk) {
>  		clk_mgr_base->clks.p_state_change_support =3D p_state_change_support;
> =20
> -		/* to disable P-State switching, set UCLK min =3D max */
> -		if (!clk_mgr_base->clks.p_state_change_support) {
> +		/* to disable P-State switching, set UCLK min =3D max; skip the
> +		 * firmware-MCLK-switching entry pin for the first unsupported
> +		 * transition after a resume while the guard is armed
> +		 */
> +		if (!clk_mgr_base->clks.p_state_change_support &&
> +				!(clk_mgr->resume_uclk_pin_guard &&
> +					clk_mgr_base->clks.prev_p_state_change_support &&
> +					context->bw_ctx.bw.dcn.clk.fw_based_mclk_switching)) {

[Severity: Medium]
Is it safe to skip the PPCLK_UCLK min=3Dmax pin during FAMS entry while
DMUB delegation is disabled and dummy P-State watermarks are active?

dcn30_fpu_calculate_wm_and_dlg() only enables fw_based_mclk_switching when
natural hardware MCLK switching is unsupported, and
dcn30_setup_mclk_switch_using_fw_based_vblank_stretch() sets WM_A P-State
watermark to 4 seconds so DCHUB never asserts ALLOW_DRAM_CLK_CHANGE
naturally.  dcn30_prepare_bandwidth() disables DMUB FAMS delegation via
dc_dmub_srv_p_state_delegate(dc, false, context) and relies on this UCLK
pin until dcn20_optimize_bandwidth() enables delegation.

Skipping the pin leaves PMFW free to attempt uncoordinated MCLK switches
once dcn20_post_unlock_program_front_end() clears
force_pstate_change_control, risking SMU MCLK switch stalls, display FIFO
underflow, or visual corruption.  In the release-failure case targeted by
the commit message where dcn20_optimize_bandwidth() never runs, this
unpinned and un-delegated state persists indefinitely rather than being
bounded to a resume window.

Adding two DCN30-only workaround booleans (resume_uclk_pin_guard and
update_clocks_done) to the shared struct clk_mgr_internal also spreads
generation-specific state across all DCE and DCN clock managers instead of
fixing why dcn20_optimize_bandwidth() or P-State support fails on resume.

[Severity: Medium]
Does latching clks.p_state_change_support =3D false while skipping the SMU
UCLK pin omit the dramclk floor and desynchronize the P-State cache from
PMFW?

Right below this block, dcn3_update_clocks() caches clks.dramclk_khz =3D
new_clocks->dramclk_khz, but gates dcn30_smu_set_hard_min_by_freq(clk_mgr,
PPCLK_UCLK, ...) on clks.p_state_change_support, which was just set to
false.  Zero PPCLK_UCLK hard-min messages are sent, leaving SMU UCLK at
post-resume DPM0 during active scanout even on FAMS modes that require a
higher dramclk_khz floor, such as Navi 24 FPO modes in
dcn30_fpu_calculate_wm_and_dlg() requiring DRAMSpeed above 1700 MT/s to
avoid bandwidth underflow.

If dcn20_optimize_bandwidth() does not run afterward (for example on an
early return in dc_post_update_surfaces_to_stream() when a flip is
pending, or the post-resume release failure), clks.p_state_change_support
remains false while SMU UCLK was never pinned.  Any later non-softmax
commit to a mode genuinely lacking P-State switching then sees
should_update_pstate_support() return false, permanently suppressing both
the UCLK min=3Dmax pin and raised dramclk_khz updates until a
P-State-supported mode is committed.

Conversely, dcn3_set_hard_min_memclk() reads the stale
clks.p_state_change_support =3D=3D false and pins UCLK to max anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213221627.2584=
1-1-tribbin@gmail.com?part=3D1
