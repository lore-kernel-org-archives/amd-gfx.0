Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B364606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZLC/xG8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29BDF10EC57;
	Wed,  9 Dec 2026 19:23:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B06A1125C1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:22:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C6F14189E;
 Wed,  9 Dec 2026 19:22:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E8801F0092B;
 Wed,  9 Dec 2026 19:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844175;
 bh=Z7il079s9gGW4MLIibnzsBkiYh+JdPZBIrPkC7vH8oE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VZLC/xG8lIVIXuNTnqWrTUewp9Q4c/sVfwxEgcCYDAzhoCVk6F1ttGiDaVAT9gIAt
 L1ywQtSSRejbP0C6n1cKVVNOFBQmDorUjQ3DR8eoqre01zmBYGDjWQ17mZwBIL1lvK
 +JKBkAK1cO4BgoeETCWH8qOsXERsF8T87uvyeifejVDp8aMJ0QHxI4JUvVIRLkbCoF
 6zhRPsOqiOfnbciOhAW5HLhMlL2V6BDGHfk9QLzsDEx0n0cIqXOMuet8C4pPZ1+i11
 u0PSlHsboPDOhSrHlfnqH7zynzPPFJrOXWdQVnSja46MF0/Iw42UbeCf7LhbnjMp9G
 PbJHUruXQHakg==
Message-ID: <sashiko-outbox-259441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/52] drm/amd/display: End the connector list iteration
 in trigger_hpd_mst_set()
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-9-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-9-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:22:54 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for trigger_hpd_mst_set()
--

commit 6afc9511093b00164eca302b4950968bdf504108
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: End the connector list iteration in trigger_hpd_mst_set()
>
> [why]
> Both branches of trigger_hpd_mst_set() call
> drm_connector_list_iter_begin() without a matching
> drm_connector_list_iter_end(). The loops run to completion, so no
> connector reference leaks, but the lock_release() done by _end() is
> missed, and with CONFIG_PROVE_LOCKING the iteration stays recorded as
> held after the debugfs write returns.
>
> [how]
> Call drm_connector_list_iter_end() at the end of each branch.
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes the unbalanced drm_connector_list_iter_begin() calls introduced
when trigger_hpd_mst_set() was added.  Should this include:

  Fixes: 41efcd3879b1 ("drm/amd/display: Add MST capability to trigger_hotp=
lug interface")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D8
