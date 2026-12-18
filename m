Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C292F606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jq0A3Guo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5ADFA1139D6;
	Fri, 18 Dec 2026 18:36:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58B201139D6
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:36:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2E8F60924;
 Fri, 18 Dec 2026 18:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B13B1F000D9;
 Fri, 18 Dec 2026 18:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797618999;
 bh=BWOc4KJJxBchYi5l2iQIOflAjE36M63ZrluIJeXAEhM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jq0A3GuoAmMC3UHutrKr688IuLga5OwdWZ5/Z76eu3cHYRd8Zj/gh+4tq3EC6O1gg
 7r65ChrM/TEUB0k6+25S0l2eOhh9APkiuU79QSkul+6xQ49V/ec6msHC5Wgi8S4Xbn
 0TGacfxM/UbiETI0l8P0svVk2vdSm44w6PBeQPa+w721nlytp4hiaWlSdyuW6HKld7
 +wMwdWFQde2+Zes/I0ZgEDUyefGYsUQkB739gcY8EQIQZxQDLSVbH0PigjdrDTgOsS
 /Tun+4p3bslubaL0dBBOFkPs8b4NLxlll9r++P/PITsF0EJSz9OH7JMHJKfRG800Ht
 ga1G1rmORPyZQ==
Message-ID: <sashiko-outbox-278400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/amdgpu/gmc13: read IH_VMID LUT directly in
 PASID TLB flush
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182518.1351640-4-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
 <20261218182518.1351640-4-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:36:39 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amdgpu: missing Fixes trailer for
  gmc_v13_0_get_vmid_pasid_mapping_info()
- [Low] drm/amdgpu: commit message wrongly claims gmc_v11_0 uses MES
  INV_TLBS
--

commit a4afd218e2904d676129008e73c2edbeb4ecc5a4
Author: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

> drm/amdgpu/gmc13: read IH_VMID LUT directly in PASID TLB flush
>
> [why]
> On an SR-IOV VF at runtime, RREG32() goes through amdgpu_mes_rreg(),
> which needs a writeback slot and an MES round trip. A PASID TLB flush
> reads IH_VMID_n_LUT for VMID 1..15, so concurrent TLB fence work
> exhausts the writeback pool and the reads fail ("too many mes
> readers", "failed to read reg"). A failed read returns 0, which is
> treated as "no mapping", so the flush for that VMID is silently
> skipped.
>
> The LUT can be read directly from a VF: it is a per-VF copy register,
> it is not RAP-protected, and the VF MMR fence allows reads.
>
> [how]
> Read the LUT with RREG32_NO_KIQ(). LUT writes and bare-metal behavior
> are unchanged.
> The LUT lookup should eventually be replaced by the MES INV_TLBS command,
> as gmc_v11_0/gmc_v12_0 already do, once MES v13 supports it.

[Severity: Low]
Does gmc_v11_0 actually use the MES INV_TLBS command?

gmc_v11_0_flush_gpu_tlb_pasid() still loops over VMIDs using
gmc_v11_0_get_vmid_pasid_mapping_info(), and mes_v11_0_funcs does not
implement invalidate_tlbs_pasid.  Only gmc_v12_0 and gmc_v12_1 use MES
INV_TLBS, so this should refer to gmc_v12_0/gmc_v12_1 instead.

>
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes a runtime bug on SR-IOV VFs introduced with the initial GMC
v13.0 support.  Should this include:

  Fixes: 41a7a8f5012e ("drm/amdgpu: Add gmc v13_0 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182518.1351=
640-1-alexander.deucher@amd.com?part=3D4
