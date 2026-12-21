Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5157607B8C3
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHP2OL0o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84EEC10EE62;
	Mon, 21 Dec 2026 18:09:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95BEB10EE4C;
 Mon, 21 Dec 2026 18:09:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 47CBD403B4;
 Mon, 21 Dec 2026 18:09:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DA371F000DA;
 Mon, 21 Dec 2026 18:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797876574;
 bh=x95ywTfyWrd782v4wxURwbTfyWaEvXF38t6mdnOmHYQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QHP2OL0o1qA6jiU71ecy6mG+cEk4+X/VFqlsukdc8CdYo7hnu0oQRv/JN9FvnNvmd
 bcTSAyGYMMeooObGpdDfncLwbEVW1GBikSb5rEhmRXfWDbrJBn4z99LFhk6u8Q3H9X
 R+0GXt3EeM9cl/qXoEo7B6jwStInQ5rWfsAIfciBMEHZoPdgAs8e/y6JG8GG+2xu8I
 0TWT3qpk6SymXwIo7hXo2TKaHNNE2CRs9O4BW7WIUoJzmvW85Q2ehF6DE5Qu1nQCmn
 WRLM6UIfSQro6Ms7dfP65jN5331+vyQoOq1791nZRmoLALWoN51ens/lOIz05AcLAU
 5F6x4stGs7dFw==
Message-ID: <sashiko-outbox-282296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amdgpu: declare MEC_1 and RLC firmware
 in gfx_v12_1
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-294-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-294-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:09:33 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: backport declares unrequested gc_12_1_0_mec_1.bin
  firmware
--

commit 8a7d3e2ee324b4dcfc0760e2a67195ce2f18c710
Author: Candice Li <candice.li@amd.com>

drm/amdgpu: declare MEC_1 and RLC firmware in gfx_v12_1

This patch backports MODULE_FIRMWARE() declarations for gc_12_1_0_rlc.bin
and gc_12_1_0_mec_1.bin in gfx_v12_1.c so modinfo and firmware packaging
tools include them.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v12_1.c
> index b26ba60ae00c0..cd76ce7ffe1b3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
> @@ -61,6 +61,8 @@
>  #define regCP_HQD_IB_CONTROL_DEFAULT                                    =
          0x00100000
> =20
>  MODULE_FIRMWARE("amdgpu/gc_12_1_0_mec.bin");
> +MODULE_FIRMWARE("amdgpu/gc_12_1_0_rlc.bin");
> +MODULE_FIRMWARE("amdgpu/gc_12_1_0_mec_1.bin");

[Severity: Low]
Should this backport declare amdgpu/gc_12_1_0_mec_1.bin when nothing in
this stable tree requests it?

In this branch, gfx_v12_1_init_microcode() unconditionally requests only
amdgpu/%s_mec.bin and lacks the upstream commit that loads mec_1.bin for
revision 0.  Declaring an unrequested firmware file in .modinfo can cause
initramfs generators to emit missing-firmware warnings.

Either backport the prerequisite MEC loader commit as well, or drop the
gc_12_1_0_mec_1.bin declaration from this backport.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-294-sashal@kernel.org?part=3D1
