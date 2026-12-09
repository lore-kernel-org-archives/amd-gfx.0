Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7212606A868
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPA/fSi/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D91010EC33;
	Wed,  9 Dec 2026 19:27:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DA6E10EC33
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:27:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29C1A627CD;
 Wed,  9 Dec 2026 19:27:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00871F00A2B;
 Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844437;
 bh=tivGOQ5FclDfq88FxrxiPmTsT3/1Wv/di7RRODxEwFQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HPA/fSi/i+mz3Io4MnkYW6cePv+1WtP+FNPKlVVVh1UiMnz7MX610ZDz5Wm7r9Ogn
 Xei9BBBPoEnGMcvfqS+UYZvwKRbLO+mVb625y4zTs+A9A6LRBk8dumPLBCqz+g9nTm
 gffMGNnIdLeVjMoJO+aNZoKL/SqLxNZc7lyOIM/nrZfFqJNTBcjycC6qjUdxPOFDEU
 yYGOXXA6KxqDmsppneUdZEPSwUgUkWGWCew+al0zOnrdTjaMkrkVTrN6qi+KlGcmTy
 ye06/hmbtfMlrZqGkRDltv6b8E2uhOWnJBlRQbylHZDdF4UNEMVF5yL9dVmvREIi6e
 eAK4wM8LrL3VA==
Message-ID: <sashiko-outbox-259471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/52] drm/amd/display: Do not report a failed DSC
 enable DPCD write as success
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-16-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-16-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:27:16 +0000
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
- [Low] drm/amd/display: missing Fixes trailers for uint8_t ret
  truncation bug fix
--

commit 1db7fe1ce6deb3d8b0ffb2c990a116998320c082
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Do not report a failed DSC enable DPCD write as success
>
> [why]
> write_dsc_enable_synaptics_non_virtual_dpcd_mst() and
> dm_helpers_dp_write_dsc_enable() keep the ssize_t result of
> drm_dp_dpcd_write() in a uint8_t, so -EIO becomes 251. A failed
> DP_DSC_ENABLE write is then returned as true, and dp_set_dsc_on_rx()
> is told DSC was enabled or disabled on the receiver.
>
> [how]
> Keep the result in an ssize_t and return ret > 0, since every write
> here is one byte. The Synaptics helper now returns bool, and the debug
> messages print the result with %zd.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a bug where negative error codes from drm_dp_dpcd_write() are
truncated to uint8_t and reported as success.  Should this include:

  Fixes: bd0c064c161c ("drm/amd/display: Add return code instead of boolean=
 for future use")
  Fixes: 9cc370435cde ("drm/amd/display: Add DSC Enable for Synaptics Hub")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D15
