Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C34606DA7B
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAfQ8lYG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1097910EE34;
	Mon, 21 Dec 2026 18:00:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2611810EE34;
 Mon, 21 Dec 2026 18:00:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E1D4C401C2;
 Mon, 21 Dec 2026 18:00:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A091F000DD;
 Mon, 21 Dec 2026 18:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797876033;
 bh=K9Q6UEytWdoxbecEiv3R6WNT+QQXsU8cH6ylcHGzzOo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iAfQ8lYGC3rupP/4ASXG/uZd1tfSv8RFtfFf3Mu1Ohj/WAGuuAK95ho/Cd7TvQi/P
 VQNY7xQLhJc49zNPR80CgqsnCRKl2sPUh5S6deQyuAwg1Q2oevZlOU+vjAF1U+h2M8
 vrtHgcxp3JOs0tH3ErILDATsj1iO0HCScO3+W/uwJREtdmLXFUVBSEfH9rIgXhoMzY
 k5JUmT7mT4GzNEh6cS1ohnT7O8GcDHoIzVcBUY0/fI5bq3Nf4gR7ONnejigb/dOFij
 Yfj6sohho5wxd2AybGlNnwU8+TrVE9KD5ShzRSct5tVeRdJEI/8g5NX1zMMYhsRrCJ
 OKgPY/gqj4X2w==
Message-ID: <sashiko-outbox-282233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amdkfd: set CP_HQD_PQ_CONTROL.SCOPE to
 SYSTEM for GFX 12.1
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-230-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-230-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:00:33 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: redundant SCOPE bit in update_mqd() from
  out-of-order backport
--

commit 3dc106482a475f8f0c494b27d155afad50adf106
Author: Mukul Joshi <mukul.joshi@amd.com>

drm/amdkfd: set CP_HQD_PQ_CONTROL.SCOPE to SYSTEM for GFX 12.1

This commit sets CP_HQD_PQ_CONTROL.SCOPE to 3 (system scope) in
mes_v12_1_mqd_init() and in the AQL branch of update_mqd() on GFX 12.1
so queue fetches pick up the latest packets from non-coherently cached
ring buffers.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c b/drivers=
/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
> index 864d9963d31c1..4845dce757958 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
> @@ -310,6 +310,7 @@ static void update_mqd(struct mqd_manager *mm, void *=
mqd,
>  		/* GC 10 removed WPP_CLAMP from PQ Control */
>  		m->cp_hqd_pq_control |=3D CP_HQD_PQ_CONTROL__NO_UPDATE_RPTR_MASK |
>  				2 << CP_HQD_PQ_CONTROL__SLOT_BASED_WPTR__SHIFT |
> +				3 << CP_HQD_PQ_CONTROL__SCOPE__SHIFT |
>  				1 << CP_HQD_PQ_CONTROL__QUEUE_FULL_EN__SHIFT;
>  		m->cp_hqd_pq_doorbell_control |=3D
>  			1 << CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_BIF_DROP__SHIFT;

[Severity: Low]
Should this kfd_mqd_manager_v12_1.c hunk be dropped from the backport?

Commit abcba4db31be ("drm/amd: set CP_HQD_PQ_CONTROL.SCOPE for PM4 and
KCQs on GFX 12.1") is already in this tree and unconditionally sets
3 << CP_HQD_PQ_CONTROL__SCOPE__SHIFT earlier in update_mqd() for all
queue formats.

ORing the same bits again here has no runtime effect, but leaves
redundant code that diverges from upstream and can cause context
conflicts for future stable backports touching update_mqd().  Only the
mes_v12_1.c hunk is needed in this tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-230-sashal@kernel.org?part=3D1
