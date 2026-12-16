Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6411606A33C
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8Zmxgtl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 748E510ECF8;
	Wed, 16 Dec 2026 16:12:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8248210ECF8
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:12:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3CB5B44563;
 Wed, 16 Dec 2026 16:12:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4B81F01565;
 Wed, 16 Dec 2026 16:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437531;
 bh=5dn8mlgWGdv6XHxzEqnPf6B1oaRRpi2cJUPzZy+rlls=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=n8ZmxgtlCdhrgzMe5sry2a343zHjvGff8/kkp4R880cP3xf8BdN02pYUjwczV7YCq
 alRgsNnviJ1vtzyDHklgxzDTN629mYzRpggrDA96WZl3IqZd8+GKCdsZdyL8RhsOCV
 bF13CO7ryHpST4CzZ1ykKQEPe4TowQCv76YDzxcTC+2qtgaYZ6lYzbibVeZ++JpwWb
 Ii+GF8jQGOTn1+/9KqiFzdA4qGMDuHwZylxUkGUINDUdhk7jBTJhwbNp0mkDZ1mWP+
 LCeJZE23C29QMjX9AFhj2Us5s7Jq+IrjKWmoGY3R8uNKUGByBdYn9RdeamAfOaHgjD
 kk+ZlTuIItO0Q==
Message-ID: <sashiko-outbox-273433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Print mes_dbgext at firmware level
To: "Yongqiang Sun" <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216160309.443768-1-Yongqiang.Sun@amd.com>
References: <20261216160309.443768-1-Yongqiang.Sun@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:12:10 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: commit message contradicts dev_printk() usage and
  log replay
--

commit e9dda86cfc5ec0dd21728d4fde5ddb69d0f104b3
Author: Yongqiang Sun <Yongqiang.Sun@amd.com>

> drm/amdgpu: Print mes_dbgext at firmware level
>
> The MES firmware debug extension now sends a severity with each text
> message. The driver printed every item at info, so firmware errors and
> warnings looked the same as routine trace.
>
> Byte 7 of the 8-byte log item header holds 0x80 | LOGLEVEL_* (0 emerg
> through 7 debug). The driver passes that level to dev_printk_emit().
>
> Add a driver-side threshold, amdgpu_mes_dbgext_loglevel, which defaults
> to LOGLEVEL_ERR. Lines less severe than the threshold are dropped before
> they reach dev_printk_emit(), so the default shows emerg through err.
> The threshold is read and written through the debugfs file
> amdgpu_mes_dbgext_loglevel. It accepts 0-7 or the names emerg, alert,
> crit, err, warn (or warning), notice, info and debug. It resets to err
> when the driver is reloaded. The firmware still writes every level into
> the buffer, so raising the threshold shows lines that were already
> logged.
>
> Items from firmware that predates byte 7 leave it clear. For those,
> the driver falls back to the record type: ASSERT is printed as err, HALT
> as crit, and other text as info. With the default threshold those info
> lines are hidden until the threshold is raised. Byte 7 is not covered
> by the item signature, so item validation is unchanged.
>
> Update the item layout comment to describe byte 7 and what the signature
> covers. No new module parameter is added.
>
> Requires the matching mes_aux firmware change that sets byte 7. Without
> it, the fallback above applies to all items.
>
> Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>

[Severity: Medium]
Does raising amdgpu_mes_dbgext_loglevel really show lines that were
already logged?

In mes_dbgext_process_zone(), mes_dbgext_print_item() drops items less
severe than adev->mes.dbgext_loglevel and the loop still advances
zh->rptr.  As the comment above mes_dbgext_loglevel_names notes,
already-drained lines are dropped and not replayed.

Two other details in the commit message also differ from the code:
mes_dbgext_print_item() calls dev_printk() rather than dev_printk_emit(),
and before this patch it used dev_err() for MES_DBGEXT_MSG_ASSERT and
dev_warn() for non-MES_DBGEXT_MSG records rather than info for every item.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160309.4437=
68-1-Yongqiang.Sun@amd.com?part=3D1
