Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6B1606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERqItnEs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63B2B112608;
	Wed,  9 Dec 2026 19:26:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A7241125FA
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:26:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 130B24399A;
 Wed,  9 Dec 2026 19:26:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61F31F00936;
 Wed,  9 Dec 2026 19:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844398;
 bh=22XqLHOS3+AhjrPokPbkWt+sTZFxyLiPhyVZZrac4qQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ERqItnEs1Gj+qy30Vca0kBggiQXRJsrJ7O/1rFmA9Yaz1hmC1AiwFFj5Z5dRrhkwy
 MCsAqIjDiV1ePxPGI4aIU5zAUYlUXK5NGmzu8bJAVm72RlD5HyhUT9FkXNK6i69Jtb
 YM49QjVNKbdb8NTwtVkkuIqAmljLzqO5pQ0BMmiWUtOoGFGmt5EPzo9GE1QOFnYPVa
 JZKhxQMvHwx88Lfv6drG4/mX+FeVRdbIIMsZESvw+jKCsOIfWK4nSOcIJesmDrJCsv
 D6j5qXrBbpfoLxlZOBXMMKFdb6J4cQiGBejNyDkZ+P9UUqWxLgMWNhjfBIfWcosjFd
 Ik8g2OhJTNjAw==
Message-ID: <sashiko-outbox-259458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/52] drm/amd/display: Give an unallocated MST payload
 no old time slots
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-15-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-15-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:37 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for commit 9031e0013f81
--

commit bfdef6c693498bb295e8fdc6ba7ebce7bc02ffe1
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Give an unallocated MST payload no old time slots
>
> [why]
> dm_helpers_construct_old_payload() stores the payload start slot in a
> u8. A payload that was never added still has vc_start_slot =3D=3D -1,
> which becomes 255, so the rebuilt time_slots wraps to
> next_start_slot + 1. drm_dp_remove_payload_part2() then subtracts that
> from mgr->next_start_slot and from every other payload's start slot,
> corrupting the slot accounting. This happens when a stream whose
> payload was never added is removed.
>
> [how]
> Give such a payload zero time slots and zero PBN. Payloads with a
> valid start slot are unchanged.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes the vc_start_slot wraparound in dm_helpers_construct_old_payload=
()
introduced when it was rewritten to compute slots from mst_state.  Should t=
his
include:

  Fixes: 9031e0013f81 ("drm/amd/display: Fix mst hub unplug warning")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D14
