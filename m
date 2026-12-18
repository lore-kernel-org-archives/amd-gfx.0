Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8587606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oihR57HF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E2171139D2;
	Fri, 18 Dec 2026 18:36:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E43EF1139D2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:36:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DBCDE60924;
 Fri, 18 Dec 2026 18:36:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810C41F000D9;
 Fri, 18 Dec 2026 18:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797618981;
 bh=qZ7wBJ542X2X8X0AmngTHPCWKfw1Wrvh+cOozttzi6U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oihR57HFnsj/GaR7cfco9l/5cIovFZqwJeiI3mjKMPdzGbqnazAQ8jrFYEogu8fSm
 2OrS5qdWAAbrH9X7C584HR238BmESAZSGft8w2q23VJQiLTbscRge7EFoYLpk6an2C
 iwlGOdBrCaAec17pZiZ2di5G5PHJQwbPVD0zIGjyaCwsLlPW4Fc3B5aCGqDBEyFDxu
 rS7UdiSxrUckF8Ii4Mi4ZVnJvj8eICfWgk4+/JdUU96tBi7tpUDqcvXb9pqByHfvAU
 PKatqmitgKozwEYJyLRU+opg5gf63Xe1bz+7rDwv9qoeGEGV4VtLmvmWarBNLMFvbO
 CeTerLfTZZuSQ==
Message-ID: <sashiko-outbox-278397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/amdgpu: skip IH RB1 client cfg write on VF for
 IH v8
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182518.1351640-3-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
 <20261218182518.1351640-3-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:36:21 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for commit 327edf9e92d8
--

commit 5f0341b664497c87925792769c134e0d4de1e415
Author: Tong Liu01 <Tong.Liu01@amd.com>

> drm/amdgpu: skip IH RB1 client cfg write on VF for IH v8
>
> [why]
> IH_RING1_CLIENT_CFG_INDEX and IH_RING1_CLIENT_CFG_DATA are PF only
> registers, and the redirect they configure is global to the GPU rather
> than per function. The VF write is rejected by the register access
> policy and is logged as a security violation at guest driver load.
>
> [how]
> Gate the IH RB1 client cfg block on !amdgpu_sriov_vf(). Under SR-IOV the
> PF programs the redirect instead. ih1 is still allocated and enabled on
> the VF, so interrupts the PF redirects there are still handled.
>
> Signed-off-by: Tong Liu01 <Tong.Liu01@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This looks like a bug fix for IH v8 SR-IOV VF initialization.  Should this
include:

  Fixes: 327edf9e92d8 ("drm/amdgpu: Add ih v8_0 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182518.1351=
640-1-alexander.deucher@amd.com?part=3D3
