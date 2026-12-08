Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFA1606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 18:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+bHbt5b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 429A010E11C;
	Tue,  8 Dec 2026 18:08:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6BA010E11C
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 18:08:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29141618C9;
 Tue,  8 Dec 2026 18:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C0E1F00936;
 Tue,  8 Dec 2026 18:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753327;
 bh=55zBRAA5CdZUP5zeyF2mlRBMvBs9aDj3kMmp1MPItPg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=D+bHbt5bb5JmaojsM8q567nU89/W1qX247PkNB0lqmB6UcdlIp9EFwt4PEyO5KbP3
 mTodUd9WoBslboNsTU/HFJO9Q21EJzzvfdCHd9Up0NsL/3Id/Mo8g5/TVLc7E8O+5L
 pC62mjorLxeooW2zB4i0pbSwGWvUPpnwza/U/UTQREkWh4otAAsUNu2A3ARx8zVe4o
 6mGLyl+mQ5ogMyHBGf1b+1+D9mkJLTcBBa3Dcl/n2uV+z46JJKCNG8YpEfwVwBBnqt
 Da4CzIhe0uWqvQNlMd/UBdvFfCNmVKMvmXLK+5i7tyMbpjEI8LrR/VSGsmPhgxNIQb
 yBfTtyoowsLMQ==
Message-ID: <sashiko-outbox-257224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] drm/amdgpu/sdma8: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208174002.1861453-7-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
 <20261208174002.1861453-7-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:08:47 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for sdma_v8_0_mqd_init()
  register read fix
--

commit fdcfd028c089ba27f4fd628667442d5bd1f4bffc
Author: Alex Deucher <alexander.deucher@amd.com>

> drm/amdgpu/sdma8: don't access registers in MQD setup
>
> No need to read the register state from the hardware, just
> program the settings explicitly.  This could also cause
> problems when gfx is powered off.
>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes a register read in sdma_v8_0_mqd_init() that can happen while
gfx is powered off.  Should this include:

  Fixes: 461bdf6ca72c ("drm/amdgpu: Add sdma v8 ip block")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174002.1861=
453-1-alexander.deucher@amd.com?part=3D7
