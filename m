Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D47C606A68A
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bb3Omvgi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21AAE10E3C4;
	Mon,  7 Dec 2026 21:02:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88E0F10E011
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:02:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 17E2F40D86;
 Mon,  7 Dec 2026 21:02:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1351F00A07;
 Mon,  7 Dec 2026 21:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796677346;
 bh=H+XDfnXV0SecfTnpoDA0MSwi6r63rtPJZTLJMJaNN7Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Bb3Omvgiusu++ooaykVKDXf4Tr8NQeI2sDg6IbsmOY4OE3boWl5mgPggc1FDIL6x/
 jilailvE01qIHO25cBv2kjXp4+HjAxxYCY1eU2VHMO6pv6o0Vh1GbfIOMmSocFysOl
 W2MLvLBpk2n3IZbSsgx2XqOySfKnRbbC+RE6zWdl5VcLJPI0d/zzNi08X8uxVCYMGE
 SxqeeIguexB0SQOA41eVO1mLofOLiG3BHfhIpfGmbDzY3214NCg8clJAkwP/birdM0
 vICJ6dk+/P9//L3PrdCYnq8epNgvNJLGOOETLTN6JiMzqGge5aGWmRzzZyrTI/SyRS
 RLP22sgyNZGmw==
Message-ID: <sashiko-outbox-255096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: ratelimit doorbell_bo errors
To: "Harish Kasiviswanathan" <Harish.Kasiviswanathan@amd.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207204156.3017098-1-Harish.Kasiviswanathan@amd.com>
References: <20261207204156.3017098-1-Harish.Kasiviswanathan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:02:20 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdkfd: amdgpu_bo_create_reserved() defeats doorbell
  error ratelimiting
--

commit 8ad97eb82ca9313158f0609777f82401865359c1
Author: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>

drm/amdkfd: ratelimit doorbell_bo errors

This commit switches the process doorbell allocation failure log in
kfd_alloc_process_doorbells() to dev_err_ratelimited() and includes the
process pid and error code.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c b/drivers/gpu/drm/=
amd/amdkfd/kfd_doorbell.c
> index 6af268a031f22..d0c5c741d77a0 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
> @@ -288,7 +288,9 @@ int kfd_alloc_process_doorbells(struct kfd_dev *kfd, =
struct kfd_process_device *
>  				    NULL,
>  				    NULL);
>  	if (r) {
> -		DRM_ERROR("Failed to allocate process doorbells\n");
> +		dev_err_ratelimited(kfd->adev->dev,
> +				    "Failed to allocate process doorbells for pid %d (%d)\n",
> +				    pdd->process->lead_thread->pid, r);
>  		goto err;
>  	}

[Severity: Medium]
Does amdgpu_bo_create_kernel() still flood the kernel log when doorbell
allocation fails?

kfd_alloc_process_doorbells() calls amdgpu_bo_create_kernel() ->
amdgpu_bo_create_reserved(), where every error path logs with an
un-ratelimited dev_err():

drivers/gpu/drm/amd/amdgpu/amdgpu_object.c:amdgpu_bo_create_reserved() {
	...
	if (!*bo_ptr) {
		r =3D amdgpu_bo_create(adev, &bp, bo_ptr);
		if (r) {
			dev_err(adev->dev, "(%d) failed to allocate kernel bo\n",
				r);
			return r;
		}
		free =3D true;
	}
	...
}

When unprivileged userspace spawns more processes than the doorbell range
can support and creates queues, each failed allocation still emits an
un-ratelimited error from amdgpu_bo_create_reserved(), defeating the
ratelimiting here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207204156.3017=
098-1-Harish.Kasiviswanathan@amd.com?part=3D1
