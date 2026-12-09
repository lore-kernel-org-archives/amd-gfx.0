Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1101D606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5mxOLlb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6CB910EC64;
	Wed,  9 Dec 2026 19:38:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4AEA10EC64
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:38:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E1CB44606;
 Wed,  9 Dec 2026 19:38:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3111F0092B;
 Wed,  9 Dec 2026 19:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845085;
 bh=X2HKUhN/zyAJbXUyi7EbquQ1kUfEuoB+s/AOopVQapw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=j5mxOLlbru3EhknclNyixsOiYjYZf8cVObj7c+8H9UKb2KLxhTUL36gH7j/Qesl4D
 5XTKk4NbZHQCh95coI2+58NN3WwOI1fQsjkbXBYStdgn2UAhA+jM+R0GNTswp6MIfv
 t5PkUlKOQnZa3BRmPqHpYjNRPZyj4cmR4Af3F62jUYSsfBfkKswCMpJ+4N/GmHBFD5
 uqjiaIfO189DTa9F+42lcVkmD/06UgOvLTtBQs6mFWOIhzOvIWO2O3wCKBOQGQ96TA
 wy8qOX2GcCoSWQgqmDJKyUSurrbS0mv+sKv4ND8NyZsyOx8yFqZVD5OE13RZ0tcaKv
 f+3M1JKX9LqnA==
Message-ID: <sashiko-outbox-259514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 37/52] drm/amd/display: Keep the HDMI VRR max refresh
 within the u16 range
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-38-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-38-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:38:04 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for HDMI VRR fallback fix
--

commit 300b59fecbe129aae7512ec076ac69b9590ab41c
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Keep the HDMI VRR max refresh within the u16 range
>
> [why]
> When the HF-VSDB gives no VRR max and the EDID no monitor range,
> amdgpu_dm_update_freesync_caps() falls back to drm_mode_vrefresh() of
> the base refresh rate mode, an int truncated from an unbounded u64
> quotient. A crafted EDID or DisplayID timing can make it negative or
> larger than 65535, which overflows max_vfreq - min_vfreq and is
> truncated when stored in the u16 monitor_range.max_vfreq.
>
> [how]
> Compute the max refresh in a local, accept the fallback only in
> 1..U16_MAX, and use the local for the stores and the range check.
> Compute the range check in add_freesync_modes() in 64 bits.
>
> Found by CodeQL (CERT-C INT31-C, INT32-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes the HF-VSDB base refresh rate fallback in
amdgpu_dm_update_freesync_caps().  Should it include:

  Fixes: 8f727f15a2ba ("drm/amd/display: Add HDMI 2.1 VRR support for HF-VS=
DB")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D37
