Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FCC60A2604
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzoY8vXM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1832110EC6B;
	Wed,  9 Dec 2026 19:27:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFB401125F9
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D63C245774;
 Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48E11F00936;
 Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844419;
 bh=Y19yNVboaD48oFV1+4FUyaN+g7LTPrDgMLlFsejCFyY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gzoY8vXMLzuaCy/LrOvCvA2euCQo5YaxBbY1r5M+cGvQWeOuncTGvnTW/IcaUHQBw
 U6xj1CTDLQlOayUtnF5Ext5Ti6x32B4NoY6pNcID8W/z9h0l75CR4la6f9pAcW/urx
 7BXeyzD3UJQipuZu4capB3PhxfDrMqrpwmZp5fGsiqARreQLIyEVBFKVww42u/uKBq
 JTO0X8rcXejQQprY76YYNIZICDk4EQ8L5xUklhZB90Wdxm7ZNcrUj0yRpchr11sEP7
 UGwfaytvlyA8ducOA1UVgaUnYrzWqIviYG2NLPEI0juH1NDRdL5mlKR5/2LxDA+7FW
 UP5pKo566z7LQ==
Message-ID: <sashiko-outbox-259469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/52] drm/amd/display: Set Replay frame skip enable
 DPCD per support
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-21-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-21-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:59 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/amd/display: commit message claims omitted link unit test
  additions
- [Low] drm/amd/display: missing Fixes trailer for commit 7d5668d63466
- [Low] drm/amd/display: edp_setup_freesync_replay() unconditionally
  sets 0x37B bit 4
--

commit fbf266e1168083cc2028041c95c9e0aae6ff6a14
Author: ChunTao (Chun-Tao) Tso <chuntao.tso@amd.com>

> drm/amd/display: Set Replay frame skip enable DPCD per support
>
> why:
> edp_setup_freesync_replay() always set DPCD 0x37B bit 5 (Source enable
> Frame Skipping Mode), even when frame skipping is not supported because
> of the ASIC, refresh range, a driver configuration override, or EDID
> AMD VSDB. Customers read 0x37B bit 5 to check whether frame skipping is
> enabled, so it showed enabled on platforms where it is disabled.
>
> how:
> Set FRAME_SKIPPING_ENABLE from replay_settings.config.frame_skip_supporte=
d,
> as dp_setup_panel_replay() already does for VESA Panel Replay.
> Add a per-address DPCD write capture to the link unit test helpers and
> tests that check 0x37B bit 5 with frame skipping supported and not
> supported.

[Severity: Low]
This commit only changes edp_setup_freesync_replay() and does not add any
link unit test helpers or unit tests.  Should this sentence be removed from
the commit message?

>
> Cc: Robin Chen <robin.chen@amd.com>
> Signed-off-by: ChunTao (Chun-Tao) Tso <chuntao.tso@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a bug introduced when DPCD 0x37B bit 5 was enabled
unconditionally.  Should this include:

  Fixes: 7d5668d63466 ("drm/amd/display: Enable frame skipping in 0x37B")

> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel=
_control.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_c=
ontrol.c
> index 3f8063f6f06c5..b1858e80b44aa 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_contro=
l.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_contro=
l.c
> @@ -1063,7 +1063,8 @@ bool edp_setup_freesync_replay(struct dc_link *link=
, const struct dc_stream_stat
>  		replay_config.bits.TIMING_DESYNC_ERROR_VERIFICATION =3D 0;
>  		replay_config.bits.STATE_TRANSITION_ERROR_DETECTION =3D 1;
>  		replay_config.bits.FRAME_SKIPPING_ERROR_DETECTION =3D 1;
> -		replay_config.bits.FRAME_SKIPPING_ENABLE =3D 1;
> +		replay_config.bits.FRAME_SKIPPING_ENABLE =3D
> +			link->replay_settings.config.frame_skip_supported ? 1 : 0;
>  		dm_helpers_dp_write_dpcd(link->ctx, link,
>  			DP_SINK_PR_ENABLE_AND_CONFIGURATION,
>  			(uint8_t *)&(replay_config.raw), sizeof(uint8_t));

[Severity: Low]
Should replay_config.bits.FRAME_SKIPPING_ERROR_DETECTION (DPCD 0x37B bit 4)
also be gated on link->replay_settings.config.frame_skip_supported?

Commit 7d5668d63466 ("drm/amd/display: Enable frame skipping in 0x37B")
carved both bits 4 and 5 out of the reserved field and set both to 1.
Because amdgpu_dm_set_replay_caps() leaves frame_skip_supported false,
every eDP FreeSync Replay link now writes bit 4 set with bit 5 clear.

This writes a frame-skipping bit to sinks that may not support it, while
handle_hpd_irq_replay_sink() does not check or clear
FRAME_SKIPPING_ERROR_STATUS.  By contrast, dp_setup_panel_replay() leaves
bit 4 clear when frame_skip_supported is false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D20
