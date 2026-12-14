Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33522606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEWiktLI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C72AC10F7C7;
	Mon, 14 Dec 2026 16:24:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A64210F7C7
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:24:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E7405400AC;
 Mon, 14 Dec 2026 16:24:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70731F01565;
 Mon, 14 Dec 2026 16:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265479;
 bh=TbaxWjSexXfvcBvKM+jOh5+w3AwbXL7KXiY2GBfPqpg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kEWiktLIvm50n/TFt78BHhNlBqS875qDRivXJkQMbf+qXex/bxULrAUyIhrMOYNJ+
 rYKbLoT+fD+4xCWB6EYR1pDEjdPpH8Jex7B+y67YtnjmQhtxZRX0wcFhHwdk3RDdSq
 JLKuO615PdgwEBgCAyxhijCtEedTQuAhNw5cZCA3uMcrpyK7ryFSVZyvvN3gXrYvkA
 7ahUAPvgiWLbq623RcpqekAiLTHw45qCMllCBCsFKVH8Y6TrXkcql1mnINFhdTMZxc
 Q2jTFPvUiMpHHZDTHpP8/QbZgS94BBObgqUGjGq3g8iuTC19YBLydibRvlqxFsCqdn
 2HAFRmyqJJwdw==
Message-ID: <sashiko-outbox-268999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] drm/amdgpu/sdma: explicitly set SWITCH_INSIDE_IB
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:24:39 +0000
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
- [Low] drm/amdgpu: omit SWITCH_INSIDE_IB in sdma_v4_4_2_page_resume()
--

commit 02a2903a0e241069b19b12fbd6afb0a1ad852b03
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/sdma: explicitly set SWITCH_INSIDE_IB

This commit explicitly sets SWITCH_INSIDE_IB in the SDMA IB control
registers during queue resume across SDMA v4 through v8.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c b/drivers/gpu/drm/a=
md/amdgpu/sdma_v4_4_2.c
> index 6135c6bf54ec6..6c18e29a65213 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c
> @@ -738,6 +738,7 @@ static void sdma_v4_4_2_gfx_resume(struct amdgpu_devi=
ce *adev, unsigned int i)
> =20
>  	ib_cntl =3D RREG32_SDMA(i, regSDMA_GFX_IB_CNTL);
>  	ib_cntl =3D REG_SET_FIELD(ib_cntl, SDMA_GFX_IB_CNTL, IB_ENABLE, 1);
> +	ib_cntl =3D REG_SET_FIELD(ib_cntl, SDMA_GFX_IB_CNTL, SWITCH_INSIDE_IB, =
1);
>  #ifdef __BIG_ENDIAN
>  	ib_cntl =3D REG_SET_FIELD(ib_cntl, SDMA_GFX_IB_CNTL, IB_SWAP_ENABLE, 1);
>  #endif

[Severity: Low]
Should sdma_v4_4_2_page_resume() also set SWITCH_INSIDE_IB on
regSDMA_PAGE_IB_CNTL?

sdma_v4_0_page_resume() was updated alongside sdma_v4_0_gfx_resume(), and
SDMA_PAGE_IB_CNTL defines the same SWITCH_INSIDE_IB field.  Paging queues
are currently disabled on SDMA 4.4.2, so this is dormant today, but
setting it there avoids a latent gap if paging queues are enabled later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.1195=
9-1-alexander.deucher@amd.com?part=3D1
