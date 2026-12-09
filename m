Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3285A606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeDf2Wks
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1A8710EC31;
	Wed,  9 Dec 2026 19:22:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03A1910EC31
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:22:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CEE960008;
 Wed,  9 Dec 2026 19:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FE61F0092B;
 Wed,  9 Dec 2026 19:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844134;
 bh=Fj/517A0RGYnQPiPtlgzHCvNj3cI4dmYijOANFDeV8k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WeDf2WksCM7YXk7VRF01NWnz4LReHGyowmd095UPuBQWsK3hf7xPMMq97IZpPgcQU
 rCxMDKj9PE91Oh03uWnTjFuhdsPziMLxQ/osbn8SSbky+ZrawLLfLVydFTpCzmVXCv
 qC6XKDEZ5B4tiPJ7diyxnELrltUUxAKo3QhL0YxldscsBgDVotoYQkLCeCVsUSkx+u
 dFMFNGC3Jg6LVReJ++HefxpNXIVcPpIc3UA/YpPBPH4KJ6/HftCW/Fr05LZgDOGbwu
 VUg1DGLA6bX//uMJZOuRwwgVBVs+fQCu9vdc3LHbxNb56SYIuySv1+JU9oXGb+/VhC
 ueLC6wINojDbA==
Message-ID: <sashiko-outbox-259439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/52] drm/amd/display: Replace DISABLE_AUDIO_STREAM
 with AUDIO_AZ_DISABLE
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-23-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-23-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:22:13 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: missing Fixes trailer for DPMS-off audio
  disable bug
--

commit 813dddfa1f3ea0dd054c907448edb9d0ad79c749
Author: Rafal Ostrowski <rafal.ostrowski@amd.com>

> drm/amd/display: Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE
>
> [Why]
> - On DPMS off the block sequence ran disable_audio_stream(), which
>   link_set_dpms_off_v1() had already done, so the step did nothing.
>   The legacy path releases the audio endpoint with az_disable().
> - The step carried a pipe_ctx.
>
> [How]
> - Add AUDIO_AZ_DISABLE with a struct audio handle in the enum slot of
>   DISABLE_AUDIO_STREAM. The adder returns false without a handle or
>   hook.
> - Emit it on DPMS off when the stream has an audio instance and
>   az_endpoint_mute_only is clear.
> - Leave LINK_SET_DPMS_ON/OFF unchanged: they run the whole link
>   sequence from a pipe_ctx and wait for DPMS v2.
>
> Cc: Alvin Lee <alvin.lee2@amd.com>
> Signed-off-by: Rafal Ostrowski <rafal.ostrowski@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes the DPMS-off audio teardown bug in
commit_planes_do_stream_update_sequence() where the Azalia endpoint was
left enabled instead of calling az_disable().  Should this include:

  Fixes: 9f49d3cd7e71 ("drm/amd/display: Implement block sequencing infrast=
ructure for modular hardware operations.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D22
