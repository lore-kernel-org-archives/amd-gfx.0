Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693C7606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKXyTEsx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 088DE10E344;
	Mon, 14 Dec 2026 14:06:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 022C910E344
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:05:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6F9A1618F9;
 Mon, 14 Dec 2026 14:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1094C1F00936;
 Mon, 14 Dec 2026 14:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257154;
 bh=toAGLWWAiepYvDYEQ1MocGKzZ3XBp7eszdJBY2YNlvY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BKXyTEsxpIQSY8Y6HgCbFZpp1Z2UiaLoms48lq/hTkgza4JeFcLwzNaysQ7kd25+k
 owRRYOYKYNk/g1/HqMiU74erYLhjJ3eYRtLFSw9Ptg8jdUQcdJueUXvqBJLgUI3y6D
 ucus++EBIh3A2eBKbtoRs1G6PZ5151b1zlcvyWNcNjIg9ofnAP3pjCH2Dcp0ZsI7XK
 b/2O1gRz4IdbsrNMWDL8QknyPcm0bhIujSTFxbB0olXvnMtfSrEF+zCjtnHdxl9LtT
 uw746WOnoo8x9tJSE03aoLPSFcAQ1tzV1EzU2Rtny2SKYrlCxMgvYIH/6MUeO0Gr4S
 TgxdaNi8/mkyQ==
Message-ID: <sashiko-outbox-268666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: skip the UCLK min=max pin on S3 resume
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213164644.5549-1-tribbin@gmail.com>
References: <20261213164644.5549-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:05:53 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amd/display: resume_uclk_pin_guard never cleared in
  dcn3_update_clocks()
- [High] drm/amd/display: dcn3_update_clocks() desyncs
  p_state_change_support from SMU
--

commit e065a1bb242f110e8a614f8c516db7abc1c0e269
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: skip the UCLK min=3Dmax pin on S3 resume

This commit adds a resume_uclk_pin_guard flag to struct clk_mgr_internal,
sets it in dcn3_update_clocks() on boot and resume, and skips pinning
PPCLK_UCLK to its maximum frequency while the flag is set.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c=
 b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> index 80bdaf762a236..9f21349e519bf 100644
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

[Severity: High]
Is resume_uclk_pin_guard ever cleared back to false?  Nothing in the tree
clears it, contradicting the commit message and field comment.  Even if
a later force_reset did clear it, force_reset only fires when dispclk_khz
is 0 or force_clock_mode & 0x1 is set, not during normal runtime.

On boot, dcn3_init_clocks() zeroes clk_mgr_base->clks, so the first
dcn3_update_clocks() latches resume_uclk_pin_guard to true.  That makes
the PPCLK_UCLK min=3Dmax lockout permanently dead code, leaving SMU free to
switch MCLK on P-state-unsupported modes and risking display underflows.

> @@ -265,8 +268,9 @@ static void dcn3_update_clocks(struct clk_mgr *clk_mg=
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
Does setting clk_mgr_base->clks.p_state_change_support to false before
checking resume_uclk_pin_guard desynchronize the cached clock state from
the SMU?

Just below, dcn3_update_clocks() caches new_clocks->dramclk_khz but only
sends the PPCLK_UCLK hard-min floor when clks.p_state_change_support is
true.  While the guard skips the max-UCLK pin, SMU gets neither the pin
nor the required dramclk_khz floor, risking display underflow or flicker.

Even if resume_uclk_pin_guard were cleared later,
should_update_pstate_support() returns false while
clks.p_state_change_support is already false, so the skipped pin is never
sent retroactively until p_state_change_support cycles through true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213164644.5549=
-1-tribbin@gmail.com?part=3D1
