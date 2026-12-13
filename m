Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14447606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTiPYyif
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F88810E734;
	Sun, 13 Dec 2026 21:50:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A56110E734
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:50:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 17DA960108;
 Sun, 13 Dec 2026 21:50:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC061F00936;
 Sun, 13 Dec 2026 21:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797198633;
 bh=pYZHv8qvre/Afrvf4WOCD5FU9f1RBSrg+zbkw5XoEvM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GTiPYyifwMg+VkCyNesnucRfQKoFxqoKy4tlhS0HY8mb2AF4QOH8Dsj+rzki6jLjQ
 B+7Vi6deMOFFH4LFLUuFHY7gdKLKpIHaIcDpa8s5WifjSgAx+m+K4l2X/O7kAraM5I
 AgUSBNtriAk2ZmtysHx3ZF7U/IKps8pqIWMWnCosRZUwknmj96LLGc8Tai8pyVqYuG
 aUd0TpuP1fkBmaosB/7vwY/WFir0/7/jJTTGybpV7VdZay/wMrBz98lbYP8c5eqgg8
 1p2v97M+XGaaxQESZxS7IBRkZUhlHnGfNys43p4yk43+wIsxC2ehL+bXBqdIsa59I2
 eUS/nXNnr9i2Q==
Message-ID: <sashiko-outbox-267327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213212943.9475-1-tribbin@gmail.com>
References: <20261213212943.9475-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:50:33 +0000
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
- [Medium] drm/amd/display: skipped UCLK pin desyncs
  clks.p_state_change_support state
- [Medium] drm/amd/display: dcn3_update_clocks() prematurely clears
  resume_uclk_pin_guard
- [Low] drm/amd/display: update_clocks_done misses S3 resume after
  headless boot
--

commit e62bd848d266f54731c43646385492280a041b64
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume

This commit adds resume_uclk_pin_guard and update_clocks_done flags to
struct clk_mgr_internal so dcn3_update_clocks() skips the SMU PPCLK_UCLK
min=3Dmax pin on the first post-resume 1-to-0 P-State support transition
that enters firmware-based MCLK switching.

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

[Severity: Low]
Does checking update_clocks_done miss an S3 resume after a headless boot?

With no displays connected at boot, dcn30_init_hw() only calls
dcn3_init_clocks(), and on suspend dc_commit_streams() returns early when
the stream set is unchanged (0 to 0).  update_clocks_done stays false
across S3, so the first post-resume display commit is misclassified as boot
and never arms resume_uclk_pin_guard.

[ ... ]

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
Isn't resume_uclk_pin_guard disarmed during the two-phase S3 resume before
planes are committed?

amdgpu_dm_atomic_commit_tail() calls amdgpu_dm_commit_streams() ->
dc_commit_streams() before amdgpu_dm_commit_planes().  For newly created
streams dc_stream_get_status() returns NULL, so phase 1 validates with zero
planes and dcn20_calculate_dlg_params() forces p_state_change_support to
true.  dcn3_update_clocks() arms resume_uclk_pin_guard, populates
dispclk_khz from the dentist registers, and immediately clears the guard
(or legacy_commit_state_hw() runs dcn20_optimize_bandwidth() before phase 2
starts), leaving the guard inactive when real planes later enter
fw_based_mclk_switching.

Clearing the guard directly on p_state_change_support also runs before
should_update_pstate_support(), so a safe_to_lower =3D=3D false call disarms
the guard even when clks.p_state_change_support stays false.  In addition,
the commit message's trace shows p_state_change_support and
fw_based_mclk_switching clear with UCLK min=3Dmax sent twice, whereas this
guard only skips a single 1-to-0 transition with fw_based_mclk_switching
set.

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
Can skipping the UCLK min=3Dmax pin here violate the firmware-MCLK-switching
watermark and delegation contract?

When entering fw_based_mclk_switching, dcn30_prepare_bandwidth() clears
p_state_change_support specifically to pin UCLK while DMUB delegation is
disabled via dc_dmub_srv_p_state_delegate(dc, false, context), and
dcn30_setup_mclk_switch_using_fw_based_vblank_stretch() sets WM_A P-State
watermarks to 4 seconds with dummy WM_C latencies.  Skipping the pin leaves
SMU UCLK unpinned at post-resume DPM0 during active scanout until
dcn20_optimize_bandwidth() runs, or permanently if optimize_bandwidth()
fails to run as in the targeted failure case, risking display FIFO
underflow or SMU P-State handshake stalls.

Also, resume_uclk_pin_guard and update_clocks_done in struct
clk_mgr_internal are DCN30-only flags placed in a struct shared across all
DCE and DCN generations.

[Severity: Medium]
Does latching clk_mgr_base->clks.p_state_change_support to false when the
SMU pin is skipped desynchronize cached state from PMFW?

Because clks.p_state_change_support is now false, the dramclk_khz update
just below skips sending PPCLK_UCLK to SMU, leaving modes that need a floor
above DPM0 (such as NV24 FPO modes in dcn30_fpu_calculate_wm_and_dlg())
scanning out at post-resume DPM0.

If dcn20_optimize_bandwidth() then fails to run (for instance after an
error return in legacy_commit_state_hw()), clks.p_state_change_support
stays false with SMU unpinned and resume_uclk_pin_guard still armed.  A
later commit to a mode that genuinely lacks P-State switching then sees
should_update_pstate_support(safe_to_lower, false, false) return false and
never sends the UCLK min=3Dmax pin, contradicting the commit message.
Meanwhile, dcn3_set_hard_min_memclk(clk_mgr, true) or a dc_mode_softmax
threshold crossing reads the latched false state and pins UCLK to max
anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212943.9475=
-1-tribbin@gmail.com?part=3D1
