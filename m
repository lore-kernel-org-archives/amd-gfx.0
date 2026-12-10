Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F93C606A325
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQM9cPIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F7E5112AD3;
	Thu, 10 Dec 2026 13:46:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D2BE112AD3;
 Thu, 10 Dec 2026 13:46:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8762B6285B;
 Thu, 10 Dec 2026 13:46:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222C91F0092B;
 Thu, 10 Dec 2026 13:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796910373;
 bh=Xwsthmxu8A5HPQIJfoo7R5sNMwazX6Y2IDUmc5lKq64=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CQM9cPIWSAWCS4+6CJbYt4KYyZkRFbd/O9LWdPZ91bQ4uadBS13OaUkbW1oKOJG/K
 Pc6wfcsMuuvMqkg+az8rtaHDscVc6+VuSJUqtxD8iA1st74RsucVxz5ekBbZ4d+xo4
 coOTgLz50ZNLxf/lHEkLOB5pVjoDssla9tTr/62vvbI3gwI633Yv1l0QQYC/vlB6sn
 5rbP3/UM7Sw2olKKTZ3wC3D7MgkEXYJrENkk+AJSXBsZoeCUaGjhY+2cHP6v11x3FC
 MW8UC6iIYjbKB1fqUyQR0VXSWdK8QZzWc6XEKMy/KkxuTAcft3krqJko6TYYtw7dZm
 R8pI1bbOk1cJg==
Message-ID: <sashiko-outbox-261189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
To: "Julian Braha" <julianbraha@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210133822.555802-1-julianbraha@gmail.com>
References: <20261210133822.555802-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:46:12 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: deleting dcn10_dwb.c leaves orphaned
  dcn10_dwb.h
--

commit c7c0dcb318c027b43cab6dac71ae05cf831e790f
Author: Julian Braha <julianbraha@gmail.com>

drm/amd/display: cleanup dead dcn10_dwb.c

This commit removes the unused file
drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c, which is not built by
any Makefile or included anywhere.

> diff --git a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c b/drivers/g=
pu/drm/amd/display/dc/dcn10/dcn10_dwb.c
> deleted file mode 100644
> index e9efbb49586e1..0000000000000
> --- a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
> +++ /dev/null
> @@ -1,131 +0,0 @@

[ ... ]

> -void dcn10_dwbc_construct(struct dcn10_dwbc *dwbc10,
> -		struct dc_context *ctx,
> -		const struct dcn10_dwbc_registers *dwbc_regs,
> -		const struct dcn10_dwbc_shift *dwbc_shift,
> -		const struct dcn10_dwbc_mask *dwbc_mask,
> -		int inst)

[Severity: Low]
Should drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.h be removed along
with dcn10_dwb.c?

Deleting dcn10_dwb.c removes the only definition of dcn10_dwbc_construct(),
leaving an orphaned prototype and unused DWB definitions in dcn10_dwb.h.

The only remaining include in
drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c uses none of
those definitions and can be dropped as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210133822.5558=
02-1-julianbraha@gmail.com?part=3D1
