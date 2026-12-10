Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4787F606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 16:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQ3K3NbI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF4FD112C69;
	Thu, 10 Dec 2026 16:32:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3B63112C68;
 Thu, 10 Dec 2026 16:31:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AED4B400E8;
 Thu, 10 Dec 2026 16:31:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761461F0092B;
 Thu, 10 Dec 2026 16:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796920318;
 bh=QjtrNxAuTte9VmoMWVtVffrXyzXDkfCijWCZtO+WS10=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KQ3K3NbIOs7OO/5fHuA7QjQglgfZCLY1wA3ISjNzKiYfzQSPvsTF5u8fx08iUPiKt
 aQpJHFfyiPc3NcZRUqZQLcJ4bhKZeP0Owr7P2f5G9+56IAgNN/e/tDY1D201eKpAUn
 NwJRES8nXRIf9gpa8/h9D8Cal3XMIuSQQcyDY2LNp1MdTPBDnqqMQ385jKex2hXCcb
 Knred88z+Cg8IaA7ojEKcyb/JJczGRf37XG1z1sFt3WfnIGtW6AfMaN/9rp3Kgc1yn
 HVyrtR9eVHaXSNNHnBCxdhs9ftUXvPice2a4FVGlik9ZOdfy7usNQuSICaNbThTujj
 m44LgMXFkoNZg==
Message-ID: <sashiko-outbox-261608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdgpu: don't unmap legacy queues through
 MES during reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-amdgpu-devcoredump-fixes-v2-2-1ed5c3eed76b@gmail.com>
References: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
 <20261210-amdgpu-devcoredump-fixes-v2-2-1ed5c3eed76b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:31:58 +0000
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
- [Low] drm/amdgpu: wrong Fixes tag and inaccurate 7b1ebbe856fc
  description
--

commit 530756fecbcc7033e4b42ea1b3bbb9c51ecb0642
Author: Matt Turner <mattst88@gmail.com>

> drm/amdgpu: don't unmap legacy queues through MES during reset
>
> Commit 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
> made amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq() skip the
> KIQ unmap once a reset is in progress, since the reset tears down and
> rebuilds the queues anyway. It did not cover the MES branch that
> commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") had added
> to the same functions earlier.
>
> When MES is hung, each of those unmap requests waits out the MES
> submission timeout of about 2.1 seconds before failing, and the
> failure is ignored, so recovery stalls for that long per queue for
> nothing.
>
> Skip the MES unmap during reset as well, matching the KIQ path.
>
> With amdgpu_user_queue=3D2, gfx_v11_0_cp_resume() maps a gfx ring for a
> moment to set up the clear state, then unmaps it again so that its HQD
> is free for user queues. That runs after a reset too, when MES is back
> up, and has to happen then as well, so do it through MES directly.
>
> Fixes: 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
> Suggested-by: Jatin Kataria <jkataria@netflix.com>
> Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
> Signed-off-by: Matt Turner <mattst88@gmail.com>

[Severity: Low]
Should the Fixes tag point to f7fb9d677faf ("drm/amdgpu/mes12: fix suspend
issue") instead of 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during
reset")?

Commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") added the
adev->enable_mes branches in amdgpu_gfx_disable_kcq() and
amdgpu_gfx_disable_kgq() without a reset check, bypassing the KIQ guard
below.  Citing the wrong commit can mislead stable backport tracking.

Also, commit 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
only modified amdgpu_gfx_disable_kcq(); the amdgpu_in_reset() check in
amdgpu_gfx_disable_kgq() was added later by 11815bb0e309 ("drm/amdgpu:
partially revert \"reduce reset time\"").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-amdgpu-dev=
coredump-fixes-v2-0-1ed5c3eed76b@gmail.com?part=3D2
