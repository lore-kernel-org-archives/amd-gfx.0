Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64AB606A332
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRV2RG2P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 502331139BB;
	Fri, 18 Dec 2026 18:31:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1D111139AE
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:31:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 526AE440EC;
 Fri, 18 Dec 2026 18:31:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A381F000DC;
 Fri, 18 Dec 2026 18:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797618692;
 bh=HXqKKQSfFZVJFKqQYRjl7ZALTKBk268cBsQzB06LFyw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iRV2RG2PMsvviBMNHguOtdXglftibJnkYev9v028R7qLgp9HkvvHCOWBtuyWhO46r
 HTUaTBjCLQqUa1/c0DfwtBMx8K3amHPz6B+7dnhsDRxi85XVmnzTgkWQn2Fe3Bgz39
 1+E86Qcnr4PPysvGbStsIUvXIbQMJjqDyVmF/CSiY3uaXCnbQH/l2GljXoyyKQlLT3
 Dhb/Un6GwK2y9mIZELa7QNxv/AZHdMVB9QXuedOqHdpBJoniCQCQ1Iuca6j3w2HS3j
 y5Ys/CuCxJFGI0LPtX+zPsxjDPRefFBDZw/PyodF+qNh7AuIhQA35fQAcTd4lXS06p
 HceHrherAkDLg==
Message-ID: <sashiko-outbox-278388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/amdgpu: skip DF NCS config write on VF
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182518.1351640-1-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:31:31 +0000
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
- [Low] drm/amdgpu: missing Fixes trailer for df_v4_15_hw_init() VF
  guard
--

commit cea0798551a2ed32e85951cfe728232fc3a8dcfd
Author: Tong Liu01 <Tong.Liu01@amd.com>

> drm/amdgpu: skip DF NCS config write on VF
>
> The VF cannot write NCSConfigurationRegister1, which is blocked by the
> policy. Under SR-IOV the PF programs it instead, so skip it here.
>
> Signed-off-by: Tong Liu01 <Tong.Liu01@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes an unguarded VF write to NCSConfigurationRegister1 in
df_v4_15_hw_init().  Should this include:

  Fixes: 73048bda46c3 ("drm/amdgpu: Fix atomics on GFX12")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182518.1351=
640-1-alexander.deucher@amd.com?part=3D1
