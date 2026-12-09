Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF65606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/pn6VcI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 102DF10EC50;
	Wed,  9 Dec 2026 19:23:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 133E810EC48
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:23:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE4BB44DD0;
 Wed,  9 Dec 2026 19:23:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB611F00A04;
 Wed,  9 Dec 2026 19:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844205;
 bh=4x1twXLh3/5iFq6qKjxVUqbHvnVRKnnTykZ21PiTG4E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=P/pn6VcIWOuxVA2566Zsr6+Nwf4H4BpDR99xtc6s9pxamUSzC1rqBMfTfDmQrkEHw
 33rDKjeFpjiZ0mfGriTesyAt3fLVRgdqQdO6oHmCX5hU2UwhdX5z60sNxMAsbU5O7l
 tHhhxtyHp+UQvBsqopUUHapZryTBN5yQKgjoY6mUx0uPRgzV7hucRiVSh9fTcbWU+b
 SBXD+2mVlde9OquLGIoETtonvGy+RB1zs6MHRi6tE2A8BaqvMgzMiC5Xw5Fp3VwGrD
 QDiKOy8rAlEDwUBB2WoxEb2pQ6wSek3keW7jbdheEnSU17Loed09FUW1PQ5WxK5Dq0
 bLZHNHkMavvFg==
Message-ID: <sashiko-outbox-259445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/52] drm/amd/display: Compute FRL MST DSC bandwidth in
 64 bits
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-14-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-14-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:23:25 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: commit message claim contradicted by
  overwritten bw_range
--

commit c5ba1c3a6b328da93a60d55b95983d277298c050
Author: Tom Chung <chiahsuan.chung@amd.com>

drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits

This commit switches the max_kbps and min_kbps calculations in
build_frl_mst_dsc_params() from 32-bit arithmetic to 64-bit
DIV_ROUND_UP_ULL().

> build_frl_mst_dsc_params() computes the DSC bandwidth range as
> (bpp_x16 * pix_clk_100hz + 159) / 160 in 32 bits. The product wraps
> for pixel clocks above about 1.68 GHz, so 8K60 RGB behind an HDMI 2.1
> FRL PCON gets a max_kbps far below the real bandwidth, and the MST DSC
> fairness loop can allocate time slots for that value.

[Severity: Medium]
Can the MST DSC fairness loop actually see the max_kbps computed by
build_frl_mst_dsc_params()?

In compute_mst_dsc_configs_for_link(), the sole caller of
build_frl_mst_dsc_params(), dc_dsc_compute_bandwidth_range() is called
unconditionally right afterward on the same params[count].bw_range:

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c:compute_mst_dsc=
_configs_for_link() {
    ...
		if (stream->sink->dsc_caps.dsc_dec_caps.is_dsc_supported &&
				is_frl_endpoint_present &&
				frl_conv_dsc_bw_in_kbps &&
				stream->sink->dsc_caps.dsc_dec_caps.is_frl)
			build_frl_mst_dsc_params(aconnector, stream, &dsc_policy, &params[count]=
, frl_conv_dsc_bw_in_kbps);
		if (!dc_dsc_compute_bandwidth_range(
				...
				&params[count].bw_range))
    ...
}

dc_dsc_compute_bandwidth_range() calls decide_dsc_bandwidth_range(),
which starts with memset(range, 0, sizeof(*range)) and recomputes
max_kbps and min_kbps via dc_dsc_stream_bandwidth_in_kbps().  Under
normal operation, the values written by build_frl_mst_dsc_params() are
erased before the MST DSC fairness loop runs, so this patch only updates
dead stores and does not fix a live time-slot allocation bug on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D13
