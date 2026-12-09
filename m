Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226C8606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldHYWQpM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3F7A10EC7B;
	Wed,  9 Dec 2026 19:38:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CFE710EC7E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:38:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 16A1B40AB1;
 Wed,  9 Dec 2026 19:38:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCACE1F00A04;
 Wed,  9 Dec 2026 19:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845117;
 bh=JLDVMt7Jp+cruzBEMJWrpnrRr3PV3UcdrYttxSgVrXI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ldHYWQpMKR+MZuK/Jib9M8ldZl4xcgTTanVLP9IYe3WDMHOadxyS+7cwcf5U9xKYp
 Bt7MqVgTX+rjln10e+N3y2j8ZT14bS72RrtVVOxTGSpCDZuNVX/AlxQ+jhQhweA8KA
 iMcmsZy2ig4PKy+AkE3lBJMA1Yu+5cwtvg94NpQbPjgbEoJCbtj6umZfd/woV9/m8P
 CWNs9SiLcDeLf/TsZk3ANqI8SgRrXdqj8oSWYWR0XckH08jGhYUeXMH9t8L/s7EmwE
 6lmqYtCKrDWKbCwaUBbfCWEcA2E+x+DReql9yuVUoHGZaKvOZm8sQpTd/APMZ8Vk0Q
 Qr+dJA0yWGiQA==
Message-ID: <sashiko-outbox-259516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 31/52] drm/amd/display: Keep the freesync mode vtotal
 difference signed
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-32-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-32-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:38:36 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for add_fs_modes() bug
  fix
--

commit 8e18cec3372beae43218f751e2350a774cd557c5
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Keep the freesync mode vtotal difference signed
>
> [why]
> add_fs_modes() computes target_vtotal - m->vtotal in u64. target_vtotal
> can be below vtotal, since drm_mode_vrefresh() rounds and doubles the
> rate for interlaced modes. When the difference exceeds vsync_start or
> vsync_end, the illegal-mode checks wrap past their bound and accept the
> mode. The new timings are also u16, so a target_vtotal above U16_MAX is
> truncated.
>
> [how]
> Skip a rate whose target_vtotal does not fit u16, and compute the
> difference and the checks as int. Every mode generated before with
> valid timings is unchanged.
>
> Found by CodeQL (CERT-C INT30-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes unsigned underflow and u16 truncation bugs in add_fs_modes().
Should this include a Fixes tag for the commit that re-introduced this
code?

  Fixes: a85ba00538cd ("drm/amdgpu/display: re-enable freesync video patche=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D31
