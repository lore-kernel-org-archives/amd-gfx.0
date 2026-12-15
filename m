Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C811606A33E
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwQh32Sw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED7C210EDBE;
	Tue, 15 Dec 2026 21:03:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 930C910EDBE
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:03:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4F30543C64;
 Tue, 15 Dec 2026 21:03:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2009B1F00936;
 Tue, 15 Dec 2026 21:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797368613;
 bh=U8qlMaGYYgCzLmDFeTro+8HBZu0v0iell+iCt9DUlZc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hwQh32SwlhjER3g+UNiv7ECbGg40nkJ7GxhZoPrP3F1d4j8pQaFw42RC6eItV9RX2
 618HnFZGdLaVamb2FvmQOjYsAW+5MlttN9mcWchgKYHzV3fAqGzU0r31d9J31UIUjT
 edUKMLBv08eKCYeEjU0WJNXvrFjz7BldeBcuE08yIHqUKvi4GmIJdTac4Q5Ozzmp08
 W6N0PFfpKVujZkdWynFJc+4XSoHURcII3+adVWWPZUTAGBJ5ggc07fxifYclm/PAHf
 +UGhv1LJND3FcE46YWUpxEcEiOkH/9m2o60kOloD83iNkkEPTJYAvWDE5REcfGhwNL
 8sWULem2J7LZA==
Message-ID: <sashiko-outbox-271447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Reject write faults on GPU read-only SVM
 ranges
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215205003.2256447-1-siwei.he@amd.com>
References: <20261215205003.2256447-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:03:32 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: missing Fixes trailer for svm_fault_allowed() commit
--

commit fe6a4894044b11522229fb5276a84b6d2074a530
Author: Siwei He <siwei.he@amd.com>

> drm/amdkfd: Reject write faults on GPU read-only SVM ranges
>
> svm_range_restore_pages() checks CPU VMA permissions to determine
> whether a GPU page fault is recoverable, but does not account for
> KFD_IOCTL_SVM_FLAG_GPU_RO.
>
> When the CPU VMA is writable but the SVM range is GPU read-only,
> a GPU write fault is incorrectly considered recoverable. KFD
> reinstalls the same read-only PTE and reports successful recovery,
> causing the GPU to retry the write indefinitely.
>
> Reject write faults on GPU read-only SVM ranges with -EPERM to
> allow the existing non-recoverable fault handling path to report
> the memory exception.
>
> Signed-off-by: Siwei He <siwei.he@amd.com>

[Severity: Low]
This looks like a bug fix for svm_fault_allowed() omitting the
KFD_IOCTL_SVM_FLAG_GPU_RO check.  Should this include:

  Fixes: ff891a2e6431 ("drm/amdkfd: check access permisson to restore retry=
 fault")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215205003.2256=
447-1-siwei.he@amd.com?part=3D1
