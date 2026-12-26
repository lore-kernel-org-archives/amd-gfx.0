Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FA5606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 14:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhihQcnA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26FAC10E41E;
	Sat, 26 Dec 2026 14:47:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9031D10E41E;
 Sat, 26 Dec 2026 14:47:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDAFE600ED;
 Sat, 26 Dec 2026 14:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2C51F000D9;
 Sat, 26 Dec 2026 14:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798296449;
 bh=iJTxjNONRZCCoMfQn2bBgrhlK6yVltGg20UsNT797Q4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WhihQcnApJoO56q2YLi2YeSz8L14vgzrP98l05LHm0d5FdZfbyVEr3bcmrv7WEKBs
 bV7ZCZJObYOBqZJ5XKDCjZ7SyTjBR+sbssPNgSCS7H9pP0cPdXKJnMdnqsefr3gyy/
 +76KnNPmum+S8IkNYjaXtOLLbnW4SnMBjiD+Udl3hTaNes4qjrzgk7cHGyYTAyQlM9
 +JSpzmWKFMrxI6Pb6AQo+Dv1HvB4RPe/kQ3LynI/0tdAQTiGyZjvdvAjeI0f2cOEQW
 XMNz1iXlSZyQ4FHak7bC2qmhBu7OCuS61XAz52Glx8WcDGjvtbwz7JoFcbHPQ7e60I
 n2/Qgz7XaA3QQ==
Message-ID: <sashiko-outbox-289047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Wait for all Aldebaran mode2 reset workers
 on failure
To: "Baran Tuna" <barant@fastmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <1ab911378917bcf79c91d88253e8d542443c7ae5.1798295520.git.barant@fastmail.com>
References: <1ab911378917bcf79c91d88253e8d542443c7ae5.1798295520.git.barant@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 14:47:28 +0000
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
- [Low] drm/amdgpu: missing Fixes trailer for commit 142600e854b1
--

commit 06120184b494b260d39d61d7cb6c89e17ceffeee
Author: Baran Tuna <barant@fastmail.com>

> drm/amdgpu: Wait for all Aldebaran mode2 reset workers on failure
>
> Aldebaran mode2 reset queues asynchronous reset work for each device
> in an XGMI hive. If one device reports a reset failure, the completion
> loop exits early, potentially leaving other reset workers outstanding.
>
> This allows the reset locks to be released and active_reset to be
> cleared while other workers may still be running.
>
> Continue flushing all reset workers while preserving the first error
> reported by a device.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>

[Severity: Low]
This fixes a concurrency bug in aldebaran_mode2_perform_reset() where the
completion loop breaks early on reset failure.  Should this include:

  Fixes: 142600e854b1 ("drm/amdgpu: Add mode2 reset support for aldebaran")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1ab911378917bcf79c9=
1d88253e8d542443c7ae5.1798295520.git.barant@fastmail.com?part=3D1
