Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E758606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrcKixy9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EB94112609;
	Wed,  9 Dec 2026 19:33:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18E6C112606
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:33:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 010EC4452C;
 Wed,  9 Dec 2026 19:33:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C686B1F0092B;
 Wed,  9 Dec 2026 19:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844784;
 bh=SfUlF8CFJf0+06CxMZftn/cWw3UzFX8rxREKm/QWHiw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WrcKixy96tBNlNcxnEvnCY+IXl33F34sGrUekN1DZ8j7wpc6rV/HdkdPKqRfwMOA7
 jCOQAOJsCVo/q2v0O9eEbbM/d0mGgWx6qQEpPmVrBxQ5XAjJO74/n/5dtZumh7GKkt
 w57erKZnt6NmRwnbXZtII2dqVBtZN+898ThLkejVRouibwo+Wg7coCA2oF5bQ0MCfG
 Nn37kRkejQb2sG13UMe6Epxoooo1j7RYjHT9U8y2r6dDZchJ0DKCrCHXjs833Avmfu
 ye+rdtJn0wWi/jsaa/aFnZaUz4kMrpZ0NExWL7qCsMlhymeDaTeTVsEVOs9HOaAPn6
 llDihr9AcC93g==
Message-ID: <sashiko-outbox-259482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/52] drm/amd/display: Skip writeback connectors in
 update_phy_id_mapping()
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-18-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-18-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:33:04 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for
  update_phy_id_mapping() bug fix
--

commit 2ae72d6151f7eaf854805df279fc70b23459b968
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Skip writeback connectors in update_phy_id_mapping()
>
> [why]
> update_phy_id_mapping() passes every connected connector to
> to_amdgpu_dm_connector(), a container_of() with no type check. On DCN
> 3.0 and later the writeback connector also reports connected, and it
> is smaller than an amdgpu_dm_connector: dc_link reads back as a
> fabricated non-NULL pointer that the mapping loop dereferences, and
> mst_root is read from past the end of the object.
>
> [how]
> Skip DRM_MODE_CONNECTOR_WRITEBACK right after the status check, as
> amdgpu_dm_crtc_set_crc_source() does, so a writeback connector no
> longer takes one of the AMDGPU_DM_MAX_CRTC slots either.
>
> Found by CodeQL (CERT-C ARR39-C). The rule reports the container_of()
> itself and will keep reporting it.
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a type-confusion and out-of-bounds read introduced when
update_phy_id_mapping() was added.  Should this include a Fixes tag for
stable backport tracking?

  Fixes: 34b6c4b1306d ("drm/amd/display: Fix phy id mapping issue for secur=
e display")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D17
