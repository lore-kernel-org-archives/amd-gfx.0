Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECE9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9mmPbVI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E275F11292F;
	Wed, 16 Dec 2026 14:40:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AE0311292F;
 Wed, 16 Dec 2026 14:39:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 08E24627E2;
 Wed, 16 Dec 2026 14:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9214D1F00936;
 Wed, 16 Dec 2026 14:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797431994;
 bh=VF2xsGBEs6d68/iZ4bUvWFvvxtoSskfnfpYJlm0wSK8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W9mmPbVII42wx5OWcioOVykG+hKY/3ajc2xng5vr8M6hmZ74kSUcHzNOIZrgi0nDS
 iAMhgkXXGkXD/lpCMM/zNdk0h70aYhgMHjBiUIgpUuxUgauEFt+3kb6GzKtMNmLNdi
 Yw4YOp0T93vQsY2sw0VclT9sDoJjm21iFDlPmDoG0hK+m8wp2S4t2IRusMbPfRfeg7
 U9syFCFa2iRNFxKAybc8aXzzKkt5qlwmRrJo3MjOrYI//dZYYZrAS2Mka7KZDFcR+A
 qXo7lN0SO6mvxNVotYEz4i57N3oqBy8iUeATDtKJrqt+/hA1p6qq3TCXIt07L70Bhq
 FOO1gX7da0mwQ==
Message-ID: <sashiko-outbox-273236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] drm/amdgpu: clear asic_reset_res when a GPU
 reset fails
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216135941.1116114-2-aaron.p.dyck@gmail.com>
References: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
 <20261216135941.1116114-2-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:39:54 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for 11bb33766f66 in commit
  message
--

commit f6f1d79b6c171a5d6183db3c93e28a104686c8d8
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

> drm/amdgpu: clear asic_reset_res when a GPU reset fails
>
> amdgpu_device_asic_reset() and amdgpu_device_reinit_after_reset() store
> the error of a failed reset in adev->asic_reset_res for each device. The
> field is cleared only in amdgpu_device_sched_resume(). When the ASIC reset
> fails, amdgpu_device_gpu_recover() goes to reset_unlock without calling
> amdgpu_device_sched_resume(), so the field keeps the error.
>
> The next recovery of the device then reaches amdgpu_device_sched_resume()
> with the stale value. The function logs "GPU reset(...) failed", returns
> the old error, and sets reset_res to it, even when that recovery's reset
> succeeded.
>
> Clear asic_reset_res for each device of the reset domain on the failure
> path, before the reset lock is released.
>
> Testing: RHEL 9 backport of this series (5.14.0-741.29.1.el9_9), not
> mainline, on a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with an RX 5700
> XT dGPU. A test-only patch skipped the per-ring reset, so a full MODE2
> reset ran and failed on the hardware (vcn_dec_0 ring test, -110).
> The machine was then suspended to RAM and resumed, which power-cycles
> the VCN, and a recovery was started through debugfs. Without this patch
> (patches 2 and 3 only), that reset worked but the recovery logged
> "GPU reset(2) failed with error -110" and returned -110 (3 of 3 runs).
> With this patch the recovery logged "GPU reset(2) succeeded!" and
> returned 0 (3 of 3). S3 is only the means of making the later reset
> succeed. On v7.0 the series compiles with DRM_AMD_DC on and off; it was
> not run there.
>
> Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>

[Severity: Low]
Commit 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
split amdgpu_device_gpu_recover() and added the early jump on
amdgpu_device_asic_reset() failure that skips amdgpu_device_sched_resume(),
leaving asic_reset_res set.  Should this include:

  Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135941.1116=
114-1-aaron.p.dyck@gmail.com?part=3D1
