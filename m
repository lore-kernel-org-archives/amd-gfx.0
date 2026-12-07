Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C4F606A31C
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 20:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt/UHzP3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E8B910F65E;
	Mon,  7 Dec 2026 20:04:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F93010F658;
 Mon,  7 Dec 2026 20:04:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6AB6343737;
 Mon,  7 Dec 2026 20:04:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED2C1F0093B;
 Mon,  7 Dec 2026 20:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796673890;
 bh=QgrrOy8nST/U1JN12M2tJ8MVLFwjX7X09L4glQB8kWo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dt/UHzP3/mnPHr27TQjOwqek3Zvhzx8dKIFLMftUu3sdvZHLSHINCwcO2AHemio3p
 2/3uUBSof2BVWkuJ+8m9BuBRzuGRECGAugqfDpjHIkD9/FzrQtBjQEytBeWiaz6WIp
 hJ24f2eX1iILo9ElcLMgHpe2lwgN7kImQqHC4ujmmWSOyNkNcohzQtcgcqZhuaSKn5
 RJUNT8YSVcFkpcsxFhCfICt052wPX/WdXKD0OAp3M5kSRxlvP8UdZBHiPfY1BEcYBY
 Kz40u2s3yrV0BfwKgeFq2yxSw6hYJgJzHUlz03HSJhLWljtxjGuK37wFx0CbKhzQYI
 CSL7gvoW5HUyA==
Message-ID: <sashiko-outbox-254967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Report USR retraining support
 correctly in DML2
To: "Baran Tuna" <barant@fastmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <407032eaa3e64e86a518eaa1c5b6b0b6c474e8e6.1796670858.git.barant@fastmail.com>
References: <407032eaa3e64e86a518eaa1c5b6b0b6c474e8e6.1796670858.git.barant@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:04:49 +0000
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: missing Fixes trailer for
  dml_print_mode_support() bug fix
--

commit f2e3292bfd8535a9746cea4b292fb53a34390705
Author: Baran Tuna <barant@fastmail.com>

> drm/amd/display: Report USR retraining support correctly in DML2
>
> dml_print_mode_support() tests the address of USRRetrainingSupport[j].
> The address is always non-NULL, so the diagnostic reports "Supported"
> even when USR retraining is required and the support flag is clear.
>
> Read the flag directly, as the mode validation code already does, so
> the diagnostic reports "NOT Supported" in that case.
>
> Found by Coccinelle using scripts/coccinelle/misc/test_addr.cocci.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>

[Severity: Low]
This fixes a bug in dml_print_mode_support() where taking the address of
USRRetrainingSupport[j] always evaluated to true.  Should this include:

  Fixes: 7966f319c66d ("drm/amd/display: Introduce DML2")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/407032eaa3e64e86a51=
8eaa1c5b6b0b6c474e8e6.1796670858.git.barant@fastmail.com?part=3D1
