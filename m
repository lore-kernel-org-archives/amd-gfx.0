Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB634606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekbgb3KL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 494E91131CC;
	Thu, 17 Dec 2026 15:45:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F07231131CC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:45:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A62162754;
 Thu, 17 Dec 2026 15:45:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14D31F000D9;
 Thu, 17 Dec 2026 15:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797522328;
 bh=hq5niSpQqJh2MBhZbZrPoVjzR4YuWdmupV5TYPYR2AE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ekbgb3KLFUwjGhBLnHiKW3SMJbiYVJacC6BwOwvpw3nFE3D2bIfMBz39eF+QxMO/A
 EJsKVsGI5zKifJSumt9OzCTKOstP/rPpwpX7q4MlM1UDr+jj5NFjNCCLzudJb0ZOI3
 IFTicjyd6bNhQsEzSqTA1g+hZl4zjYr32xDXRACCyE5zQfJU7wMX9RVbJggCh4B566
 QS3dfdJWRr6wMCVaU7qRLNxepIqQjpdpozQBSLjYk0BWXoyZjQxkYLHy87JKSFQ2I+
 5neV2lIkrlVR/K2K9DDjY4y0ZPQva58YCBr3vCOomoedU3yYHS4YHm5+heiHvasNhV
 I5HTMbmCqsN3Q==
Message-ID: <sashiko-outbox-275589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: retry svm set attr during CRIU restore
To: "David Francis" <David.Francis@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217153139.1998825-1-David.Francis@amd.com>
References: <20261217153139.1998825-1-David.Francis@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:45:28 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdkfd: kfd_criu_resume_svm() frees metadata on -EAGAIN
  retry exhaustion
- [Low] drm/amdkfd: missing Fixes trailer for commit 2a909ae71871
--

commit 04d6b40e9efda8d9a790205e5adce32ede649bfd
Author: David Francis <David.Francis@amd.com>

> drm/amdkfd: retry svm set attr during CRIU restore
>
> svm_range_set_attr can return -EAGAIN if it is called while
> another svm operation is in progress.
>
> When this is called from the svm ioctl, userspace does this
> retry, but when called from within the kernel during CRIU
> restore, there is no retry
>
> Put a modest 3 retries into the CRIU path
>
> Signed-off-by: David Francis <David.Francis@amd.com>

[Severity: Low]
This looks like a bug fix for CRIU SVM restore.  Should this include:

  Fixes: 2a909ae71871 ("drm/amdkfd: CRIU resume shared virtual memory range=
s")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index 3356894ded960..3517bf3f3e1b5 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c

[ ... ]

> @@ -4239,11 +4239,19 @@ int kfd_criu_resume_svm(struct kfd_process *p)
>  		set_attr[num_attrs].type =3D KFD_IOCTL_SVM_ATTR_CLR_FLAGS;
>  		set_attr[num_attrs].value =3D ~set_flags;
> =20
> -		ret =3D svm_range_set_attr(p, mm, criu_svm_md->data.start_addr,
> -					 criu_svm_md->data.size, num_attrs + 1,
> -					 set_attr);
> +		for (retries =3D 3; retries > 0; retries--) {
> +			ret =3D svm_range_set_attr(p, mm, criu_svm_md->data.start_addr,
> +						 criu_svm_md->data.size, num_attrs + 1,
> +						 set_attr);
> +			if (ret =3D=3D 0)
> +				break;
> +			if (ret !=3D -EAGAIN) {
> +				pr_err("CRIU: failed to set range attributes\n");
> +				goto exit;
> +			}
> +		}
>  		if (ret) {
> -			pr_err("CRIU: failed to set range attributes\n");
> +			pr_err("CRIU: ran out of retries setting range attributes\n");
>  			goto exit;
>  		}

[Severity: Medium]
Can exhausting these 3 retries silently drop SVM ranges if userspace
retries KFD_CRIU_OP_RESUME?

The loop retries immediately without backoff, so a concurrent MMU
notifier invalidation (such as page reclaim) can keep
amdgpu_hmm_range_get_pages() returning -EAGAIN across all 3 attempts.

Jumping to exit then frees every entry on svms->criu_svm_metadata_list
while still returning -EAGAIN through criu_resume().  If userspace
retries KFD_CRIU_OP_RESUME, kfd_criu_resume_svm() sees an empty list and
returns 0, letting criu_resume() resume queues with those ranges lost.

Unlinking and freeing each criu_svm_md entry only after
svm_range_set_attr() succeeds would preserve un-restored ranges on retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217153139.1998=
825-1-David.Francis@amd.com?part=3D1
