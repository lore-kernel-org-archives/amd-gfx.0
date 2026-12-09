Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55F9606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhPDRW26
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73F4611261F;
	Wed,  9 Dec 2026 19:40:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51B7011261C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:40:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A61060E29;
 Wed,  9 Dec 2026 19:40:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213F61F0092B;
 Wed,  9 Dec 2026 19:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845217;
 bh=H0+8gNEQ3yUfGA23JIZgETfhPbiPutmlmOEdKWEmMhQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NhPDRW26REmaT/RhEH4OoPQrsbp7tJr14wfds4PmXrI9PbrJhfSxeaBuaFYMG7xJX
 pR58uFexoCETz67/sOIAWxz9ppflyaSuAKAioa3T9Z6YYCGAIdTxWIJYVdQlZfX3al
 2z4bNMnYNI2j4V6Hc43PDfwH10NS+asdF8YIdrb/bvTsmb9QzHw6xnZHvUxV+yoyf4
 cQJbZTmxaYPgceIAeCwFxffFCpBCxTWPGB6/hDad3U8yOisPMgYC2cEAtpVtV3ozv6
 AEYYHxNiW6KSwtFcBXuRE+zFvzEwtpQzSd3Pa1XYLETvRTME9P1fLt45vt4jkLwecf
 Fs/9qx/rFieIA==
Message-ID: <sashiko-outbox-259521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 29/52] drm/amd/display: Require a stream scope for
 one-shot probes
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-30-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-30-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:40:16 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: DC_PROBE_PEAK_MEM_BW_STRESSED still reads
  stream_status[0]
- [Low] drm/amd/display: dcn60_get_ref_tg_for_hubbub_probe() comment
  contradicts code
--

commit bcf633d8c4637d9ef65c07ee766f8cbee4b386bf
Author: Wenjing Liu <wenjing.liu@amd.com>

drm/amd/display: Require a stream scope for one-shot probes

This commit requires one-shot (DC_PROBE_MEASURED) probes to use
DC_PROBE_SCOPE_STREAM in resource_validate_probe_set(), checks per probe
type whether windowed stream scopes are supported, and updates the scope
documentation and reference OTG comment.

> diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/=
gpu/drm/amd/display/dc/core/dc_resource.c
> index bea7d68f9cd61..4fda2626559f6 100644
> --- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
> +++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c

[ ... ]

> @@ -4735,6 +4737,9 @@ enum dc_status resource_validate_probe_set(struct d=
c *dc,
>  				return DC_NOT_SUPPORTED;
>  			break;
>  		case DC_PROBE_MEASURED:
> +			/* A one-shot measurement is timed by the frame edges of a stream. */
> +			if (probe->scope.type !=3D DC_PROBE_SCOPE_STREAM)
> +				return DC_NOT_SUPPORTED;
>  			/* A window must end on a line. Without lines, one whole frame is mea=
sured. */
>  			if (dc_probe_scope_is_windowed(&probe->scope) && probe->scope.u.strea=
m.end_line =3D=3D 0)
>  				return DC_NOT_SUPPORTED;

[Severity: Medium]
Does DC_PROBE_PEAK_MEM_BW_STRESSED still pull its LSDMA contention plane
from context->stream_status[0] when a caller probes another stream?

drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c:dcn60_build_hubbub_=
perfmon_sequence() {
    ...
	if (probe->type =3D=3D DC_PROBE_PEAK_MEM_BW_STRESSED) {
		struct dc_plane_state *plane =3D (context->stream_status[0].plane_count >=
 0) ?
				context->stream_status[0].plane_states[0] : NULL;
    ...
}

Now that DC_PROBE_PEAK_MEM_BW_STRESSED takes DC_PROBE_SCOPE_STREAM,
probing a non-zero stream skips the LSDMA contention copy whenever stream 0
has no active planes and reports unstressed bandwidth as valid, or copies
stream 0's surface instead of the selected stream's.  Looking up the
dc_stream_status from probe->scope.u.stream.stream_id via
dc_state_get_stream_from_id() and dc_state_get_stream_status() would match
the reference OTG lookup.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/dr=
ivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
> index 0bc4e8a8aa400..6ef513d0d36fc 100644
> --- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
> +++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
> @@ -995,9 +995,9 @@ static struct pipe_ctx *dcn60_get_otg_master_pipe(
>   * @context: committed dc state to resolve streams from
>   * @probe:   probe to resolve the OTG master for
>   *
> - * All probe types gate their measurement window to frame edges of the O=
TG
> - * master of the probe's stream, or of stream 0 when the probe has no st=
ream.
> - * Returns NULL when that stream is not active.
> + * A one-shot probe gates its measurement window to frame edges of the O=
TG
> + * master of the probe's stream. A continuous probe has no stream and us=
es
> + * stream 0. Returns NULL when that stream is not active.
>   */
>  static struct timing_generator *dcn60_get_ref_tg_for_hubbub_probe(
>  		struct dc_state *context,

[Severity: Low]
Does this comment match how DC_PROBE_MEASURING is validated and executed?

In resource_validate_probe_set(), DC_PROBE_MEASURING still accepts a
non-windowed DC_PROBE_SCOPE_STREAM (unlike DC_PROBE_NOT_MEASURING, which
requires DC_PROBE_SCOPE_GLOBAL), and struct dc_probe_scope in dc_probe.h
still describes DC_PROBE_MEASURING under stream-scope line parameters.

In dcn60_build_hubbub_perfmon_sequence(), every DC_PROBE_MEASURING case
returns before ref_tg is ever read, so continuous probes do not use
stream 0's OTG and the context->streams[0] fallback in
dcn60_get_ref_tg_for_hubbub_probe() is unreachable for validated probes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D29
