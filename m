Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965A9606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtDjmsbi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A04C10E5EE;
	Sun, 13 Dec 2026 21:05:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4CEE10E5EE
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:05:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8524C411A8;
 Sun, 13 Dec 2026 21:05:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5309D1F00936;
 Sun, 13 Dec 2026 21:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797195900;
 bh=aliE/Cn0TtlVD0KpFqKw9YCQ4bjxer1DkvluoCq6Yjg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AtDjmsbiEJQeEZbcgdABGF66+pA1XC8SFJIpwMjQ48iWfsuamT/kkIRk8WwwDMYIh
 4iYJvoG7F7n0qGMrXTQoCk7+2L251y3KlDutQfSiYxVYRigxJubyzIkB8NXNeX+/X5
 EBE3mNsNBy9ZVT5+qRskIWjAHyK38yKgz6wprVN7Jkv0HhE1ArEbLvrUBJus72RW2s
 5f6/MIMZZtpCsHjmdU/8r3ZAL+0xFR5tJzGpYHRr2WekYmLvpZJcmt66duA0QnaM24
 F7lh477ISYuJRuNdKlqKDu+73WcadlyWPQmb5l3LEXOYAdcM49+3IyB6XsPdUf92gk
 3KcFXzPcVGBGw==
Message-ID: <sashiko-outbox-267261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213204851.10581-1-tribbin@gmail.com>
References: <20261213204851.10581-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:04:59 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amd/display: resume_uclk_pin_guard leaves UCLK unprogrammed
  after resume
- [Medium] drm/amd/display: resume_uclk_pin_guard breaks FPO/FAMS
  bring-up UCLK pin
- [Medium] drm/amd/display: resume_uclk_pin_guard fails to clear in
  steady resume state
- [Medium] drm/amd/display: dcn3_update_clocks() prematurely clears
  resume_uclk_pin_guard
- [Low] drm/amd/display: dispclk_khz=3D=3D0 heuristic arms resume guard
  outside S3 resume
--

commit a10dd09c1df73f80f0d1370edadb1183fe617b94
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume

This commit adds resume_uclk_pin_guard and update_clocks_done to
struct clk_mgr_internal so dcn3_update_clocks() skips setting the SMU
PPCLK_UCLK hard minimum to the maximum memory clock on the first 1-to-0
p_state_change_support transition after S3 resume.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c=
 b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> index 80bdaf762a236..41cbf2465253c 100644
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

[Severity: Low]
Can this dispclk_khz =3D=3D 0 check arm resume_uclk_pin_guard outside S3
resume?

During GPU reset recovery, dm_resume() under amdgpu_in_reset() calls
dc_set_power_state(DC_ACPI_CM_POWER_STATE_D0) -> dcn30_init_hw() ->
dcn3_init_clocks(), which zeroes clks.dispclk_khz while leaving
update_clocks_done set.  A later dc_commit_streams() then arms the guard
during GPU reset rather than S3 resume.

The same heuristic also leaves clks.dispclk_khz at zero after a 0-display
S3 resume, arming the guard arbitrarily late on a future monitor hotplug.
Tracking the S3 resume window explicitly would avoid firing on unrelated
resets or late hotplugs.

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
>  	// invalidate the current P-State forced min in certain dc_mode_softmax=
 situations

[Severity: Medium]
Does clearing resume_uclk_pin_guard here disarm it before planes are
committed on S3 resume?

amdgpu_dm_atomic_commit_tail() restores display state in two phases:
amdgpu_dm_commit_streams() -> dc_commit_streams() runs first with zero
planes attached, and amdgpu_dm_commit_planes() attaches planes later.

In the first phase, dcn20_calculate_dlg_params() forces
p_state_change_support =3D true whenever active_hubp_count is zero.
dcn3_update_clocks() therefore arms and immediately clears the guard in
the same call (or via dcn20_optimize_bandwidth() before phase two).

When amdgpu_dm_commit_planes() then evaluates real bandwidth with planes
attached, dispclk_khz is already non-zero and resume_uclk_pin_guard is
false, so the guard does not suppress the UCLK pin for that commit.

Separately, clearing the guard on new_clocks->p_state_change_support
before should_update_pstate_support() checks safe_to_lower disarms it on
safe_to_lower =3D=3D false calls while clks.p_state_change_support is still
false and unprogrammed.

[Severity: Medium]
Can resume_uclk_pin_guard ever clear in the steady post-resume state that
actually latches UCLK high?

In unpatched dcn3_update_clocks(), if p_state_change_support is only
transiently false and later turns true (for example in
dcn20_optimize_bandwidth()), the existing check on
clks.p_state_change_support && !clks.prev_p_state_change_support already
unpins PPCLK_UCLK back to dramclk_khz.

UCLK can therefore stay latched at max only when p_state_change_support
remains false in the steady post-resume state, as captured in the commit
message.  In that steady state, this if (p_state_change_support) branch
never runs, so resume_uclk_pin_guard stays armed.

Because clks.p_state_change_support is already false,
should_update_pstate_support() returns false on later non-softmax
!p_state_change_support mode changes, keeping UCLK pinning suppressed for
the rest of the session.

[ ... ]

> @@ -265,8 +276,13 @@ static void dcn3_update_clocks(struct clk_mgr *clk_m=
gr_base,
>  			update_pstate_unsupported_clk) {
>  		clk_mgr_base->clks.p_state_change_support =3D p_state_change_support;
> =20
> -		/* to disable P-State switching, set UCLK min =3D max */
> -		if (!clk_mgr_base->clks.p_state_change_support) {
> +		/* to disable P-State switching, set UCLK min =3D max; skip the
> +		 * first unsupported transition after a resume while the guard
> +		 * is armed
> +		 */
> +		if (!clk_mgr_base->clks.p_state_change_support &&
> +				!(clk_mgr->resume_uclk_pin_guard &&
> +					clk_mgr_base->clks.prev_p_state_change_support)) {
>  			if (dc->clk_mgr->dc_mode_softmax_enabled &&
>  				new_clocks->dramclk_khz <=3D (int)(dc->clk_mgr->bw_params->dc_mode_s=
oftmax_memclk * 1000))
>  				dcn30_smu_set_hard_min_by_freq(clk_mgr, PPCLK_UCLK,

[Severity: High]
Does this skip leave PPCLK_UCLK completely unprogrammed after resume for
modes that genuinely lack P-State switching?

On every D0 resume, dc_set_power_state() -> dcn30_init_hw() ->
dcn3_init_clocks() zeroes clks and resets both p_state_change_support and
prev_p_state_change_support to true, erasing any pre-suspend false state:

drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c:dcn3_init_cloc=
ks() {
	memset(&(clk_mgr_base->clks), 0, sizeof(struct dc_clocks));
	clk_mgr_base->clks.p_state_change_support =3D true;
	clk_mgr_base->clks.prev_p_state_change_support =3D true;
}

When resuming a genuinely P-State-unsupported mode, dcn3_update_clocks()
therefore still sees a 1-to-0 transition, contradicting the commit
message claim that modes with P-State support 0 before resume never
trigger the skip.

It commits clks.p_state_change_support =3D false while skipping the UCLK
min=3Dmax pin, and the subsequent dramclk_khz floor update is also skipped
because it is gated on clks.p_state_change_support.  Meanwhile,
dcn30_fpu_calculate_wm_and_dlg() programs dummy-P-State watermarks
assuming UCLK is pinned at max memclk_mhz.

Leaving PPCLK_UCLK unprogrammed at DPM0 under those watermarks can cause
display FIFO underflow, flicker, or blanking.  Because
clks.p_state_change_support is latched to false, later
!p_state_change_support commits also never update PPCLK_UCLK.

In addition, a later move to a P-State-supported mode requiring higher
dramclk_khz skips raising PPCLK_UCLK until optimize_bandwidth runs after
pipes are enabled.  If the first post-resume call arrives with
safe_to_lower =3D=3D true and p_state_change_support =3D=3D false, both
clks.p_state_change_support and resume_uclk_pin_guard stay true after
dispclk_khz becomes non-zero, so an arbitrary future transition to an
unsupported mode skips the pin.

[Severity: Medium]
Does skipping the UCLK pin here break the temporary pin required during
firmware-assisted MCLK switching (FPO/FAMS) bring-up?

On S3 resume into an FPO mode, dcn30_prepare_bandwidth() intentionally
sets p_state_change_support =3D false and disables DMUB delegation via
dc_dmub_srv_p_state_delegate(dc, false, context), while
dcn30_setup_mclk_switch_using_fw_based_vblank_stretch() programs 4-second
HUBBUB watermarks that block natural MCLK switches.

Suppressing the temporary UCLK min=3Dmax pin leaves UCLK unpinned across
the prepare_bandwidth-to-optimize_bandwidth window while DMUB delegation
is disabled, risking transient FIFO underflow or P-State handshake
stalls.

Mutating clks.p_state_change_support to false without pinning SMU also
desynchronizes the shadow state read by dcn30_hardware_release() and
dc_get_power_feature_status().  Moreover, dcn20_optimize_bandwidth()
already sets p_state_change_support =3D true and unpins UCLK in stock code,
so the FAMS entry pin itself does not leave UCLK latched high.

Finally, resume_uclk_pin_guard and update_clocks_done are DCN30-only
fields added to the shared struct clk_mgr_internal used across all DCE
and DCN generations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213204851.1058=
1-1-tribbin@gmail.com?part=3D1
