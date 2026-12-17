Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBED606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbwFdxCJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3322610E992;
	Thu, 17 Dec 2026 06:56:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50BE810E992
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:56:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8816E609F4;
 Thu, 17 Dec 2026 06:56:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0DC1F01576;
 Thu, 17 Dec 2026 06:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490591;
 bh=8ae30kE/quhWG9aAhrJ/eyAy+W+/u8/Rlyof9Rz8g/4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MbwFdxCJUc44p2jYILrLFAHzslHglTSevu1y8Hwqf5UgwuUWT+vPNEYdio7Xs2SR1
 j274g8jVzHVkB03Ur7lHBPPzyedbbG3n6vpAJV7R1M6C41GCvya2wP+Zkpwj7joncZ
 EmitHsBUFvuI7xbXTqhEYRIEdM+uep3aDNHGV/SfNZqgJ118eqq8e41dKmgisD0/vE
 7a4Off8vQd8J5sFy0EoNz1ND2XeFYk/a3RjPlmFG+8Yo+MrFoYGZ+7K8+ZVz50ve4y
 9u6dSW2k4nk1uoU9vYxFYhWM6BDlM+xUFnz7kM3ltmEKNOAzZCEmG8aEjlplXvTCOF
 xK4kEVz55QHJw==
Message-ID: <sashiko-outbox-274638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/14] drm/amdgpu/doc: document GFX user queue
 recovery after an engine reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-14-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-14-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:56:30 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu/doc: userq.rst references undefined
  AMDGPU_USERQ_OP_QUERY_STATUS
--

commit 85cbf556be417999c3eb693376014bc7c2ca749f
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/doc: document GFX user queue recovery after an engine reset

This commit updates Documentation/gpu/amdgpu/userq.rst to describe how
GFX user queues are handled after a GFX engine reset and notes the
current USERQ ioctl behavior for status queries.

> diff --git a/Documentation/gpu/amdgpu/userq.rst b/Documentation/gpu/amdgp=
u/userq.rst
> index 88f54393b2201..ed9813e4eb4fb 100644
> --- a/Documentation/gpu/amdgpu/userq.rst
> +++ b/Documentation/gpu/amdgpu/userq.rst
> @@ -145,10 +145,13 @@ the queues are preempted, if the queue is hung, the=
 preemption will fail.
>  Driver will then look up the queues that failed to preempt and reset the=
m and
>  record which queues are hung.
> =20
> -On the UMD side, we will add a USERQ QUERY_STATUS IOCTL to query the que=
ue
> -status.  UMD will provide the queue id in the IOCTL and the kernel driver
> -will check if it has already recorded the queue as hung (e.g., due to fa=
iled
> -peemption) and report back the status.
> +A GFX engine reset cancels any pending work on a user queue that is still
> +connected to a pipe. The driver leaves the queue unmapped, marks it as h=
ung
> +and signals its outstanding fences. The same applies if the driver cannot
> +remap a queue after the reset. The UMD must create a new queue to contin=
ue.
> +
> +The USERQ ioctl currently returns ``-EINVAL`` for
> +``AMDGPU_USERQ_OP_QUERY_STATUS``.

[Severity: Low]
Should this reference AMDGPU_USERQ_OP_QUERY_STATUS when that macro is not
defined in the UAPI headers?

include/uapi/drm/amdgpu_drm.h only defines AMDGPU_USERQ_OP_CREATE and
AMDGPU_USERQ_OP_FREE, and amdgpu_userq_ioctl() rejects any other opcode
with -EINVAL.  Naming a non-existent symbol in code formatting can
mislead userspace authors into using a macro that fails to compile; it
might be clearer to state that no queue-status query opcode is currently
defined in the USERQ UAPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D14
