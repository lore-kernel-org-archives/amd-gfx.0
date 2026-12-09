Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C12606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHbgYNCJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 369BB11262B;
	Wed,  9 Dec 2026 19:43:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2E8E11261D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:43:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89E27403D3;
 Wed,  9 Dec 2026 19:43:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FAED1F0092B;
 Wed,  9 Dec 2026 19:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845412;
 bh=HgmkzNRVPeZpMCKaUEUQE5h7xW3nWsdkizhxmJ0Xtjk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BHbgYNCJLosQtutIgdoIFgAwPcwsVOHYW14SHH36tBK0QAiRErHqIcqHya9p5nZnv
 mS4NOxcAAJiTa8c+LyMyvsGA2TKYrof0amOk0ajjf9sAD3fIDpOVjn4S/WC7YeG0jT
 z+tplJM17aQzPEepaRMexhIqNLkTTzE8T8doHJw2enwu9YTHgHwfn5X5wOF1+aNdJx
 jbLVDU1GqtYJ9jfxCmv1TqcUu1u3JOsJl0Wg1ToVoqvRLMn1MRwsik/+gpS//2RWqy
 i22qwkK1oTr2dvebZqVbv4JWvDvaNKswPo/iEWaTEJUW4SK+d0HmBzgLdHig+7gHWs
 ZlsimMqN7X1rA==
Message-ID: <sashiko-outbox-259529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 39/52] drm/amd/display: Compute the refresh rate in 64
 bits in set_master_stream
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-40-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-40-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:43:31 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for set_master_stream()
  overflow fix
--

commit de02e189237994972d3b04d65fc3cee60e352505
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Compute the refresh rate in 64 bits in set_master_stream
>
> [why]
> set_master_stream() computes pix_clk_100hz * 100 in u32, which wraps
> for a pixel clock above about 4.29 GHz and ranks the streams by a wrong
> refresh rate.
>
> [how]
> Multiply in u64, divide with div64_u64() and keep the rates in u64.
>
> Found by CodeQL (CERT-C INT30-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a 32-bit overflow in set_master_stream() introduced when
multi-display synchronization was added.  Should this include:

  Fixes: fa2123dbccdc ("drm/amd/display: Multi display synchronization logi=
c")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D39
