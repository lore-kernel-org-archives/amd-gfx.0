Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7464606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jz4JYGZ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6293610E569;
	Sun, 13 Dec 2026 20:03:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CAC110E569
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:02:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 369F26021D;
 Sun, 13 Dec 2026 20:02:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEBE31F00936;
 Sun, 13 Dec 2026 20:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797192172;
 bh=bCCYLn5rtAYtZaDERFou6AMm+Qr4uBZy8rM8xMwJGTs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jz4JYGZ/TUjFmatQWGlT/NP/BlBTmUvkV/IZT97p32WygFPdb5tMEHOZX3z2N0+wt
 MvTMkg5AAfPASVe9DW9UgoyVhRye9YiBm+HAIsCoXzeMS/3Iw3p47aafQIVWUFD2As
 8MvYSOIih06b+yTKsy4WvQIrjmotAPMs0q2yOoRMfAHtHp0t1m2sjWfUmbgElmQJuZ
 vbqJkEaiapCwcUIgMMm8I4g6aCoatz53jxiU4xHTfyURjfA9nmNsNNYYz26CoQBGuL
 OwhMpHCXVqSeyiW5lW5Vke9mHqk3w/zKa2BwOMSR9eVedRdQA8RQEBOmOKEOW+awRa
 3HZTVxibr5KWw==
Message-ID: <sashiko-outbox-267208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213195202.15901-1-tribbin@gmail.com>
References: <20261213195202.15901-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:02:52 +0000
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
- [High] drm/amd/display: resume_uclk_pin_guard breaks DCN30
  UCLK/watermark invariants
- [Medium] drm/amd/display: resume_uclk_pin_guard breaks FPO bring-up
  UCLK pin
- [Medium] drm/amd/display: resume_uclk_pin_guard fails to clear in
  steady state
- [Low] drm/amd/display: force_clock_mode permanently re-arms
  resume_uclk_pin_guard
--

commit 3f365831b2b9e6b6e4eda76972d4aeb2eea15e7a
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume

This commit adds a resume_uclk_pin_guard flag to struct clk_mgr_internal,
sets it on the boot/resume force_reset path in dcn3_update_clocks(), clears
it when p_state_change_support is true, and skips the SMU UCLK min=3Dmax pin
while the guard is set.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c=
 b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> index 80bdaf762a236..9d6aa6e98dc99 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> @@ -216,6 +216,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mg=
r_base,
>  		/* this is from resume or boot up, if forced_clock cfg option used, we=
 bypass program dispclk and DPPCLK, but need set them for S3. */
>  		force_reset =3D true;
> =20
> +		/* Resume/boot: hold off the UCLK min=3Dmax pin (resume_uclk_pin_guard=
). */
> +		clk_mgr->resume_uclk_pin_guard =3D true;
> +
>  		dcn2_read_clocks_from_hw_dentist(clk_mgr_base);
> =20
>  		/* force_clock_mode 0x1:  force reset the clock even it is the same cl=
ock as long as it is in Passive level. */

[Severity: Low]
Should setting resume_uclk_pin_guard be restricted to the dispclk_khz =3D=
=3D 0
case rather than the combined condition with dc->debug.force_clock_mode &
0x1?

When dc->debug.force_clock_mode & 0x1 is enabled, every dcn3_update_clocks()
call enters this block and re-arms resume_uclk_pin_guard, permanently
suppressing the SMU UCLK min=3Dmax pin on any runtime !p_state_change_suppo=
rt
transition even after P-State support was established.

> @@ -252,6 +255,10 @@ static void dcn3_update_clocks(struct clk_mgr *clk_m=
gr_base,
>  	clk_mgr_base->clks.prev_p_state_change_support =3D clk_mgr_base->clks.p=
_state_change_support;
>  	p_state_change_support =3D new_clocks->p_state_change_support;
> =20
> +	/* P-State support observed; close the resume guard */
> +	if (p_state_change_support)
> +		clk_mgr->resume_uclk_pin_guard =3D false;
> +
>  	// invalidate the current P-State forced min in certain dc_mode_softmax=
 situations
>  	if (dc->clk_mgr->dc_mode_softmax_enabled && safe_to_lower && !p_state_c=
hange_support) {
>  		int softmax_memclk_khz =3D dc->clk_mgr->bw_params->dc_mode_softmax_mem=
clk * 1000;

[Severity: Medium]
Can resume_uclk_pin_guard ever clear in the post-resume steady state this
patch targets?

If p_state_change_support were only transiently false during S3 resume and
later became true, the existing unpin path below already restores PPCLK_UCLK
to dramclk_khz when p_state_change_support && !prev_p_state_change_support.

UCLK therefore stays latched high only when p_state_change_support remains
false in steady state, in which case this check never clears the guard.
resume_uclk_pin_guard then stays armed for the rest of the session,
suppressing the pin on later mode changes and masking the root cause.

> @@ -265,8 +272,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mg=
r_base,
>  			update_pstate_unsupported_clk) {
>  		clk_mgr_base->clks.p_state_change_support =3D p_state_change_support;
> =20
> -		/* to disable P-State switching, set UCLK min =3D max */
> -		if (!clk_mgr_base->clks.p_state_change_support) {
> +		/* to disable P-State switching, set UCLK min =3D max; skip while guar=
d open */
> +		if (!clk_mgr_base->clks.p_state_change_support &&
> +				!clk_mgr->resume_uclk_pin_guard) {
>  			if (dc->clk_mgr->dc_mode_softmax_enabled &&
>  				new_clocks->dramclk_khz <=3D (int)(dc->clk_mgr->bw_params->dc_mode_s=
oftmax_memclk * 1000))
>  				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,

[Severity: High]
Does skipping the UCLK min=3Dmax pin here break the DCN30 watermark and UCLK
contract on boot or S3 resume for modes that genuinely lack MCLK P-State
switching support (such as multi-monitor or short-vblank setups)?

After dcn3_init_clocks(), the first dcn3_update_clocks(..., false) arms the
guard, sets clks.p_state_change_support to false, and skips the SMU UCLK
pin.  Because clks.p_state_change_support is now false, the later
dramclk_khz update is also skipped, leaving PPCLK_UCLK unprogrammed.

Meanwhile, dcn30_fpu_calculate_wm_and_dlg() computes dummy P-State
watermarks assuming UCLK is pinned at max memclk_mhz, and
dcn20_prepare_bandwidth() immediately forces them into HUBBUB.  With SMU
still free to switch UCLK or run below dramclk_khz, scanout can underflow.

Until a P-State-supported mode is entered, resume_uclk_pin_guard stays armed
and clks.p_state_change_support stays false, so later !p_state_change_suppo=
rt
mode changes and dc_mode_softmax_enabled transitions also skip PPCLK_UCLK.

[Severity: Medium]
Does resume_uclk_pin_guard also break the temporary UCLK pin during boot or
S3 resume into a firmware-assisted MCLK switching (FPO/FAMS) mode?

In dcn30_prepare_bandwidth(), entering fw_based_mclk_switching clears
p_state_change_support before calling dcn3_update_clocks(..., false) and
disables DMUB delegation via dc_dmub_srv_p_state_delegate().  HUBBUB is then
programmed with 4-second pstate_change_ns watermarks to block MCLK switches.

With resume_uclk_pin_guard set, UCLK stays unpinned until
dcn20_optimize_bandwidth() enables DMUB delegation, risking underflow or
P-State handshake stalls.  Clearing clks.p_state_change_support without
pinning SMU also desynchronizes dcn30_hardware_release().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213195202.1590=
1-1-tribbin@gmail.com?part=3D1
