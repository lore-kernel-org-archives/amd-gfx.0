Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D3C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYGsmM8w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0693D11260A;
	Wed,  9 Dec 2026 19:36:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A27B711260A
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:36:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C9A6442B0;
 Wed,  9 Dec 2026 19:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19631F0092B;
 Wed,  9 Dec 2026 19:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844976;
 bh=VPBCPiTo0OH0odDy450NkEq93/4bMSs03H9EoNAt5so=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DYGsmM8wrbJeqmj0au+T5eJlKbdUHz6T4/7ZYEmGE69tKU7TQIxxJQQ6z/I8EOHgZ
 TNVXHvCpgO40VJIQvvX0eP6oUZmNEv5uu5vqYroU2A+DadA3EbofI5xXV4RKE+W3Jt
 XXWdM23yosostGsTuE+8m8PMYaCN0b5LABMfekjUyJdefRiKsZohheZU9/gGn3WK+R
 t+T3PObS2RiZzuf26uzUMwO0UfeF5i+nJ69o9VZbgrNbKU/Aj2XOQe7zqOmeOSdIvs
 5OEknqJOn1xGa3lDJvLYwe1o3il6Shj5OEKJnmR4CfIrjQ6ooNoERLElke9nnS0vbI
 rnCP8uALpNBKg==
Message-ID: <sashiko-outbox-259509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 25/52] drm/amd/display: Do not read unused HPO stream
 encoders in hw state log
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-26-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-26-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:36:15 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: dcn10_log_hw_state() reads unclocked HPO
  encoders in DPMS off
- [Low] drm/amd/display: missing Fixes trailers in dcn10_log_hw_state()
  fix
--

commit 1283ba4fa51b7d232cfbf2a8be257c1bce753983
Author: Eric Bernstein <eric.bernstein@amd.com>

> drm/amd/display: Do not read unused HPO stream encoders in hw state log
>
> dcn10_log_hw_state() reads the state of every HPO FRL and HPO DP stream
> encoder. At stream disable, DCCG stops DTBCLK_P for that OTG, so an
> unused encoder can have no clock.
> A read from an encoder without a clock can stall and corrupt later
> register reads, which can cause a later HDMI FRL or HPO DP mode set
> to fail with 'looking for VBLANK while OTG is disabled'.
>
> Read the state of an HPO stream encoder only when the current state
> has acquired it.
>
> Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
> Signed-off-by: Eric Bernstein <eric.bernstein@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This looks like a bug fix for dcn10_log_hw_state().  Should this include
Fixes tags for the commits that added the two encoder read loops?

  Fixes: 6cb49315791e ("drm/amd/display: Tie FRL programming together in HW=
SS")
  Fixes: 83228ebb82e4 ("drm/amd/display: Add DP 2.0 HPO Stream Encoder")

> diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/dr=
ivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
> index 10f755d7b1823..cac132ab552a5 100644
> --- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
> +++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
> @@ -766,6 +766,10 @@ void dcn10_log_hw_state(struct dc *dc,
>  		struct hpo_frl_link_encoder *hpo_frl_link_enc =3D dc->links[i]->hpo_fr=
l_link_enc;
>  		bool printed_header =3D false;
> =20
> +		/* An unused encoder can have its DTBCLK_P stopped; do not read it. */
> +		if (!dc->current_state->res_ctx.is_hpo_frl_stream_enc_acquired[i])
> +			continue;
> +
>  		hpo_frl_stream_enc->funcs->read_state(hpo_frl_stream_enc, &hpo_se_stat=
e);
>  		if (hpo_se_state.stream_enc_enabled)
>  			hpo_frl_link_enc->funcs->read_state(hpo_frl_link_enc, &hpo_le_state);
> @@ -803,6 +807,9 @@ void dcn10_log_hw_state(struct dc *dc,
>  				struct hpo_dp_stream_encoder_state hpo_dp_se_state =3D {0};
>  				struct hpo_dp_stream_encoder *hpo_dp_stream_enc =3D pool->hpo_dp_str=
eam_enc[i];
> =20
> +				if (!dc->current_state->res_ctx.is_hpo_dp_stream_enc_acquired[i])
> +					continue;
> +
>  				if (hpo_dp_stream_enc && hpo_dp_stream_enc->funcs->read_state) {
>  					hpo_dp_stream_enc->funcs->read_state(hpo_dp_stream_enc, &hpo_dp_se_=
state);

[Severity: Medium]
Can dcn10_log_hw_state() still read an unclocked HPO FRL or HPO DP stream
encoder when a stream is in DPMS off?

On DPMS off (commit_planes_for_stream() -> set_dpms_off()), DC retains
acquired resources in res_ctx, so is_hpo_*_stream_enc_acquired[i] stays
true while link_set_dpms_off_v1() stops DTBCLK_P and the stream clocks
via dce110_blank_stream() and dce110_disable_stream().

Reading amdgpu_dm_dtn_log during DPMS off will still call read_state() on
an unclocked encoder, causing the same register-read stall and corruption.
Should these guards also check that the owning pipe in
dc->current_state->res_ctx.pipe_ctx[] has !stream->dpms_off?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D25
