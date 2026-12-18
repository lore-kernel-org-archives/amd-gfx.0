Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE9C606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeRg84qE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B03AB113534;
	Fri, 18 Dec 2026 09:26:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F760113534
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 09:26:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 974DA60F67;
 Fri, 18 Dec 2026 09:26:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9DB1F000D9;
 Fri, 18 Dec 2026 09:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585962;
 bh=tP7FKr1TCxKSlnwq+EfWOYU3/Yd2U7dGfd53igGuFEM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QeRg84qEHJF+4/jTw6mP+wFAVVO/sSK0EBjt62IYJlETEiEwelqMpIgYlZd1vcwnr
 GZQ3L/iFHK/frZ2AehISgLD4NnmIlBKHKPXkx5axiytS5uL4zKSIwaPQ9DV+Gk5IrR
 LJ3g3/U0/GRQSreQeWfUmAYo7cEP/+da6BSvK/oHIDUiL5h2giPzCsveRlnlH9Nc2a
 PSHljRQAxaUMl07CHI7xSd/L7+pcs17Yf1QZSg4Q57lteNJydU6a5RUyeLg6Oc2Mhp
 hhfdx3pfhAmIN0Ke7W3X+L+Y2sCY0AOJgom58GX6eTe/aDHtTtvm4tVxqAq94lt4gB
 Wk1E2FpyLjgrg==
Message-ID: <sashiko-outbox-277167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/amd/display: don't tear down a shared link
 for a stale SST/MST stream
To: "Bart Verwilst" <bart@verwilst.be>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217202644.10361-3-bart@verwilst.be>
References: <20261217202644.10361-1-bart@verwilst.be>
 <20261217202644.10361-3-bart@verwilst.be>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:26:01 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amd/display: link_in_use_by_other_mode() misclassifies live
  streams
- [High] drm/amd/display: simultaneous disable inverts teardown onto
  stale stream
- [Medium] drm/amd/display: NULL deref in link_set_dsc_on_stream() via
  stale_on_link
- [Medium] drm/amd/display: link_in_use_by_other_mode() suppresses
  link-loss teardown
- [Medium] drm/amd/display: stale_on_link skips link encoder disable and
  clock gating
--

commit 6d8186d0dc1b5518dee17fa0f95484537925affc
Author: Bart Verwilst <bart@verwilst.be>

drm/amd/display: don't tear down a shared link for a stale SST/MST stream

This commit adds a helper to detect when a DP link is already in use by an
active stream of the opposite SST/MST mode and skips shared link teardown
when disabling the stale stream.

> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c b/drivers=
/gpu/drm/amd/display/dc/link/link_dpms_v1.c
> index 4677ad4a2cd01..26e355ab21fbe 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
> @@ -2487,6 +2487,42 @@ struct vpg *link_dpms_impl_get_vpg(struct pipe_ctx=
 *pipe_ctx)
>  	return get_vpg(pipe_ctx);
>  }
> =20
> +/*
> + * A sink can switch between SST and MST on the same link, e.g. a monitor
> + * toggling Picture-by-Picture. The stream of the previous mode stays in=
 the
> + * state until userspace disables its CRTC, which can happen after a str=
eam of
> + * the new mode is already lit on this link. Returns true if such a stre=
am of
> + * the other mode is enabled on the link, i.e. the link must stay up.
> + */
> +static bool link_in_use_by_other_mode(const struct dc_link *link,
> +				      const struct dc_stream_state *stream)
> +{
> +	const struct dc *dc =3D link->dc;
> +	bool is_mst =3D stream->signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT_MST;
> +	int i;
> +
> +	if (!dc_is_dp_signal(stream->signal) || !dc->current_state)
> +		return false;
> +
> +	for (i =3D 0; i < dc->res_pool->pipe_count; i++) {
> +		const struct pipe_ctx *pipe =3D
> +				&dc->current_state->res_ctx.pipe_ctx[i];
> +		bool other_is_mst;
> +
> +		if (!pipe->stream || pipe->stream =3D=3D stream ||
> +		    !is_master_pipe_for_link(link, pipe) ||
> +		    pipe->stream->dpms_off ||
> +		    !dc_is_dp_signal(pipe->stream->signal))
> +			continue;
> +
> +		other_is_mst =3D pipe->stream->signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT_=
MST;
> +		if (other_is_mst !=3D is_mst)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: High]
Can link_in_use_by_other_mode() misclassify a live stream of the current
mode as stale?

The check is symmetric: while a stale previous-mode stream remains in
dc->current_state with dpms_off =3D=3D false (for example during the SST/MST
switch window, or on 8b/10b MST-capable links where
should_verify_link_capability_destructively() skips destructive
verification), this returns true for the live stream as well.

If userspace disables or modesets a live current-mode stream before
disabling the stale CRTC, link_set_dpms_off_v1() skips
deallocate_mst_payload() / update_sst_payload(), sink DSC disable, USB4
bandwidth deallocation, and disable_link().  For MST, software bookkeeping
still removes the stream from link->mst_stream_alloc_table and DRM's MST
manager without updating the branch device or hardware allocation table,
leaving software state out of sync with hardware and the PHY powered on.

Checking link->type (such as dc_connection_mst_branch vs. SST) to confirm
that stream belongs to the inactive mode would avoid this.

[Severity: Medium]
Does checking dc->current_state here suppress link teardown during
link-loss recovery?

dp_handle_link_loss() (and dp_retrain_link_dp_test()) gathers all active
master pipes via link_get_master_pipes_with_dpms_on() and calls
set_dpms_off(pipes[i]) in a loop without clearing pipes[i]->stream or
setting pipes[i]->stream->dpms_off between iterations.

If a link-loss IRQ occurs while both a stale stream and a live
opposite-mode stream have dpms_off =3D=3D false, every iteration sees the
other pipe still active and takes stale_on_link =3D true.  Neither pipe runs
disable_link() or hardware payload deallocation, leaving the PHY active
and payload tables out of sync when set_dpms_on() retrains the link.

[ ... ]

> @@ -2502,6 +2539,17 @@ enum dc_status link_set_dpms_off_v1(struct pipe_ct=
x *pipe_ctx)
>  		/* No real hardware to program for virtual signals. */
>  		return DC_DPMS_SKIPPED_HANDSHAKE;
> =20
> +	/*
> +	 * Tearing down the stale stream of a previous SST/MST mode must not
> +	 * touch what the new mode's stream shares with it: sink power
> +	 * (DP_SET_POWER), sink DSC, the PHY, USB4 bandwidth, or the link
> +	 * encoder's payload allocation. Only release the stream's own resource=
s.
> +	 */
> +	stale_on_link =3D link_in_use_by_other_mode(link, stream);
> +	if (stale_on_link)
> +		DC_LOG_WARNING("%s: stale signal %x on link %u, link in use, kept up\n=
",
> +			       __func__, stream->signal, link->link_index);

[Severity: High]
When both the stale stream and the live stream are disabled in one commit
(for example on unplug, suspend, or disabling both CRTCs), can this invert
teardown so the stale stream drives disable_link()?

dcn401_reset_hw_ctx_wrap() (and sibling dcn*_reset_hw_ctx_wrap() helpers)
iterates pipes from pipe_count - 1 down to 0, calling
reset_back_end_for_pipe() and clearing pipe_ctx_old->stream one pipe at a
time (link_set_all_streams_dpms_off_for_link() has the same sequential
behavior).  When the live stream is on a higher pipe index than the stale
stream (e.g., stale SST on pipe 0 and live MST with DSC on pipe 1), pipe 1
runs first, hits stale_on_link =3D true, and skips MST payload teardown,
sink DSC disable, and disable_link().

Pipe 0 then runs with pipe 1 already cleared, sees stale_on_link =3D false,
and executes full link teardown using its own stale link_res, signal, and
DSC flags.  That either dispatches disable_link() to the wrong DIO/HPO
link_hwss (leaving hpo_dp_link_enc active) or runs
update_sst_payload(false) against an MST sink while leaving sink DSC
enabled.

[ ... ]

> @@ -2556,7 +2635,9 @@ enum dc_status link_set_dpms_off_v1(struct pipe_ctx=
 *pipe_ctx)
>  		}
>  	}
> =20
> -	if (stream->signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT &&
> +	if (stale_on_link) {
> +		dc->hwss.disable_stream(pipe_ctx);
> +	} else if (stream->signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT &&
>  			!dp_is_128b_132b_signal(pipe_ctx)) {

[Severity: Medium]
Does skipping disable_link() here leak the stale stream's link encoder
hardware and clock gating when the link switched encoding between
128b/132b and 8b/10b?

When a new 8b/10b stream replaces an active 128b/132b link, enable_link()
calls disable_link(link, &pipe_ctx->link_res, ...) using the new stream's
link_res (where hpo_dp_link_enc is NULL), so it dispatches to
dio_link_hwss and never calls disable_hpo_dp_link_output().

Skipping disable_link() when the stale 128b/132b stream is later disabled
leaves hpo_dp_link_enc->funcs->link_disable() and
set_symclk32_le_root_clock_gating(..., false) uncalled even after
resource_remove_stream_from_ctx() returns hpo_dp_link_enc to the pool.
Symmetrically, an 8b/10b-to-128b/132b transition never calls
link_encoder_disable() on the DIO link encoder.

[ ... ]

> @@ -2575,7 +2656,10 @@ enum dc_status link_set_dpms_off_v1(struct pipe_ct=
x *pipe_ctx)
>  	edp_set_panel_assr(link, pipe_ctx, &panel_mode_dp, false);
> =20
>  	if (stream->timing.flags.DSC) {
> -		if (dc_is_dp_signal(stream->signal))
> +		if (stale_on_link)
> +			/* release our DSC, leave the sink's DSC_ENABLE alone */
> +			link_set_dsc_on_stream(pipe_ctx, false);
> +		else if (dc_is_dp_signal(stream->signal))
>  			link_set_dsc_enable(pipe_ctx, false);
>  		else if (dc_is_hdmi_frl_signal(stream->signal))
>  			link_set_dsc_on_stream(pipe_ctx, false);

[Severity: Medium]
Can calling link_set_dsc_on_stream() directly here trigger a NULL pointer
dereference when pipe_ctx->stream_res.dsc is NULL?

link_set_dsc_enable() checks if (!dsc) before calling
link_set_dsc_on_stream(), whereas link_set_dsc_on_stream() unconditionally
dereferences dsc->ctx->logger in DC_LOGGER_INIT() and
odm_pipe->stream_res.dsc->funcs->dsc_disconnect().  On a non-DSC ASIC
(such as DCN 1.0) where stream_res.dsc is NULL, stream->timing.flags.DSC
can still be forced on via debugfs in apply_dsc_policy_for_stream().

Guarding this call with pipe_ctx->stream_res.dsc (or checking dsc inside
link_set_dsc_on_stream()) would avoid the oops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202644.1036=
1-1-bart@verwilst.be?part=3D2
