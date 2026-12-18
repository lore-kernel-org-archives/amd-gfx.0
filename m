Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09F7606A6A1
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 12:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI3suvnR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CC4A10E0F5;
	Fri, 18 Dec 2026 12:42:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6597F10E0F5;
 Fri, 18 Dec 2026 12:42:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 143B542A27;
 Fri, 18 Dec 2026 12:42:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A451F000D9;
 Fri, 18 Dec 2026 12:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797597740;
 bh=pQKWdSjnKBPr2YJtwZ3QIh0Z9cYb5ZAM39lCEsYd0F8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LI3suvnRrhreIqwbovBiSA46aUYzgUN/tGiOO5wTjAytpTscqAITW+ie8nxhu7+lS
 q+kO/ItklSonOfAm4pCJTiksMfWWbFa97jVS76mdllge63HqwH9gfkx0wphnpf/0LC
 ws9Nnlv0nHgaxwgWu9fIMI/wVvFvr5vvFxF2+hh1mhqF+wuwQVL/vT8wm3mipsbFTV
 JEfIu6InPmyooVdgG3ghGEtftT84/tllgAi3KDtAER+VMLVJ0S6TBRvMnFrKYfej94
 1qJOmlk9IM1tvVmuInK84a42fC85ImhHc76CyZQK/jiLWjucv3C0hi658iCy/BsCJu
 PyvWpa6tge73g==
Message-ID: <sashiko-outbox-277647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/sa: Stop reclaiming once the allocation fits
To: "Mikhail Gavrilov" <mikhail.v.gavrilov@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
References: <20261218123037.170216-1-mikhail.v.gavrilov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:42:19 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/sa: early reclaim exit defeats empty-tail fast path and
  keeps lock stalls
--

commit 89c2d9442d904d40da79009c3cce468be341c77d
Author: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>

drm/sa: Stop reclaiming once the allocation fits

This commit stops drm_suballoc_try_free() from reclaiming signaled entries
once the aligned request fits before the next entry, while passing the full
pool size during drm_suballoc_manager_fini().

> diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballo=
c.c
> index b74277bbc14bf..50371b2c48e7c 100644
> --- a/drivers/gpu/drm/drm_suballoc.c
> +++ b/drivers/gpu/drm/drm_suballoc.c

[ ... ]

> @@ -135,6 +137,10 @@ static void drm_suballoc_try_free(struct drm_suballo=
c_manager *sa_manager)
> =20
>  	sa =3D list_entry(sa_manager->hole->next, struct drm_suballoc, olist);
>  	list_for_each_entry_safe_from(sa, tmp, &sa_manager->olist, olist) {
> +		/* Leave later entries for the next request once this one fits. */
> +		if (sa->soffset >=3D start && sa->soffset - start >=3D size)
> +			return;
> +
>  		if (!sa->fence || !dma_fence_is_signaled(sa->fence))
>  			return;

[Severity: Medium]
Does returning early in drm_suballoc_try_free() defeat the empty-tail fast
path (sa_manager->hole->next =3D=3D &sa_manager->olist) on every steady-sta=
te
allocation?

Before this change, wrap-around drains signaled entries once and later
drm_suballoc_insert() calls exit immediately on the hole->next check.
Leaving signaled entries ahead of sa_manager->hole forces every allocation
to run reclaim under sa_manager->wq.lock on cold entries from a full lap ag=
o.

That doubles the live slab and fence working set (up to ~65K entries in Xe's
16-byte-aligned 1 MiB kernel_bb_pool) and matches the non-KASAN steady-state
regression (median VA update up from 11 us to 14 us, and ~11% slower direct
runs on default boot).

Because drm_suballoc_remove_locked() still calls dma_fence_put() and kfree()
under sa_manager->wq.lock, large requests arriving after many small ones
still hit the same non-preemptible lock-hold stalls.

Would moving unlinked entries onto a local list under sa_manager->wq.lock
and running dma_fence_put() and kfree() after spin_unlock() fix the lock
stalls for both small and large requests while keeping the empty-tail fast
path?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218123037.1702=
16-1-mikhail.v.gavrilov@gmail.com?part=3D1
