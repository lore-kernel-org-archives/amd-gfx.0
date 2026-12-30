Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BADA606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 18:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJMgoiPo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2431C10E2E3;
	Wed, 30 Dec 2026 18:13:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3241210E1DC;
 Wed, 30 Dec 2026 18:13:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3EFA361133;
 Wed, 30 Dec 2026 18:13:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA0A1F000C2;
 Wed, 30 Dec 2026 18:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798654404;
 bh=Q64HGWoGxuTyqsxH2kgrmJFTiPoUWgv4jQ+uAwR9wAI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FJMgoiPo3Yh5qi+lUj2xRB4Yuk0J2SGqHYLlfNePYoavt7KEuQyv+jNni0H9s0b4l
 r7vCEYJk4j2tKFgZhGXmc12UVgvposhtqNkPbnM4P56P3EJ9fM+XTwlaYtG131WkzO
 ywvLrMjndGaEuogp/C2GsjLngih9/KH/DGPe7TLhgpmpIPmtE9j7CjIg5QqpbjmWga
 04CrEqyuKpb6dG5P/CDhxGQVPvG7mIn6x3vFMw8T1VMFdVSm73tkC4VRkHNUrgs58s
 khvV0sKF+rPvFVyiNZf4FzWo2uXaOmjJa68RUsxu8oY9HqOJqxltnF6Xomvz/bgeuL
 pAibpqb92fGUg==
Message-ID: <sashiko-outbox-293175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] drm/amdgpu: compare the userptr pages with the
 BO locked
To: "Gyula Sebok" <gyula.sbk@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230175738.261074-3-gyula.sbk@gmail.com>
References: <20261230175738.261074-1-gyula.sbk@gmail.com>
 <20261230175738.261074-3-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 18:13:23 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: extra notifier_lock acquisition in
  amdgpu_cs_parser_bos()
- [Medium] drm/amdgpu: O(num_pages) userptr scan moved inside drm_exec
  lock section
--

commit 89b393e1e44d1f0b214aeb1b4f2e276effde014e
Author: Gyula Sebok <gyula.sbk@gmail.com>

drm/amdgpu: compare the userptr pages with the BO locked

This commit moves the userptr page comparison in amdgpu_cs_parser_bos()
after the BOs are locked via drm_exec and validates the collected HMM
ranges before updating ttm->pages, removing the user_invalidated field
from struct amdgpu_bo_list_entry.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 97914919b2948..71cd630998a43 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c

[ ... ]

> @@ -968,17 +958,42 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_pa=
rser *p,
>  		}
>  	}
> =20
> +	/* Another submission could have updated ttm->pages before we locked the
> +	 * BO. Check all the ranges before changing anything, otherwise we could
> +	 * replace the new pages with stale ones.
> +	 */
> +	if (p->num_ranges) {
> +		r =3D 0;
> +		mutex_lock(&p->adev->notifier_lock);
> +		for (i =3D 0; i < p->num_ranges; ++i)
> +			r |=3D !amdgpu_hmm_range_valid(p->ranges[i]);
> +		mutex_unlock(&p->adev->notifier_lock);
> +		if (r)
> +			return -EAGAIN;
> +	}

[Severity: Medium]
Does taking the device-wide adev->notifier_lock here add avoidable
contention on every userptr CS ioctl?

Every submission already acquires adev->notifier_lock in
amdgpu_cs_submit(), and amdgpu_hmm_invalidate_gfx() holds it across
dma_resv_wait_timeout().  Taking it while holding the VM PD and BO
dma_resv locks stalls submissions behind unrelated invalidation waits.

The loop also scans all ranges without breaking early on the first invalid
one.  Since the authoritative locked check still happens in
amdgpu_cs_submit(), could this use the lockless mmu_interval_check_retry()
with an early break instead?

> +
>  	j =3D 0;
>  	amdgpu_bo_list_for_each_userptr_entry(e, list) {
>  		struct amdgpu_hmm_range *range =3D p->ranges[j++];
> +		bool userpage_invalidated =3D false;
> +		struct amdgpu_bo *bo =3D e->bo;
>  		struct mm_struct *usermm;
> =20
>  		usermm =3D amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
>  		if (usermm && usermm !=3D current->mm)
>  			return -EPERM;
> =20
> +		/* ttm->pages is only stable while the BO is locked */
> +		for (i =3D 0; i < bo->tbo.ttm->num_pages; i++) {
> +			if (bo->tbo.ttm->pages[i] !=3D
> +			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
> +				userpage_invalidated =3D true;
> +				break;
> +			}
> +		}

[Severity: Medium]
Can moving this O(num_pages) scan inside the drm_exec critical section
regress multi-threaded submission scaling on large userptr BOs?

In steady state when no pages have changed, this loop walks every page
without breaking while holding the VM root PD and BO dma_resv locks,
turning the locked section from O(num_bos) into O(total_userptr_pages).
Concurrent submissions to the same VM then serialize on the root PD lock.

Recording the last installed notifier_seq on the userptr BO under the BO
lock when amdgpu_ttm_tt_set_user_pages() updates ttm->pages would allow
skipping this scan in O(1) when no invalidation has occurred.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230175738.2610=
74-1-gyula.sbk@gmail.com?part=3D2
