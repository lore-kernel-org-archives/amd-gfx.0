Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECE7606A325
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEMxFMwv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1839F10FA41;
	Tue,  1 Dec 2026 20:45:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A60210FD0C
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:45:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB4924432E;
 Tue,  1 Dec 2026 20:45:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F061F00897;
 Tue,  1 Dec 2026 20:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796157924;
 bh=hxO+AWjGsoSaV57pO/fM6UET+flqa9dWcEwZ2374YyE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YEMxFMwvulJvYjf7zdqyqMUDAedtHTggpaCPF3RErhZ8WlzdHq4Kd/60ilK5wHq2C
 a6ZEgfGS3FMYMeNxHGQ+wape2YAlmHXaB5VVUCwOY5P1jjEnpVOT4ZssEejTqmLt9Q
 dhwMJAjy4oFLNNUvP831nw1Q1dfMvb1EQseikd1IxMGtH457R6Qc7ZvLyboaaEjyZB
 qj7mdWzQT/MOHmPEb81PQA+iEf2ipWnkZkNvVU4o/Hke0bJE8XAl1h0dbyKXISjI7A
 lp1wxcCYadXGGq4rzI2GY5ZJSsgdA6CfoMEopFdmBAhCt5RGN3eMBx15/fPMmDTUoQ
 rSjGk006KJVKA==
Message-ID: <sashiko-outbox-244240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 30/30] drm/amd/display: Promote DC to 3.2.410
To: "George Zhang" <george.zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261201202451.463794-32-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
 <20261201202451.463794-32-george.zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:45:24 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: DC 3.2.410 promotion changelog mismatch with
  series commits
--

commit d44c142751175f69f49e5d3c3e1947c837955596
Author: Taimur Hassan <Syed.Hassan@amd.com>

drm/amd/display: Promote DC to 3.2.410

This commit bumps the Display Core version macro DC_VER to 3.2.410 and
summarizes the changes included in the promotion series.

> - Disable Replay and PSR across GPU reset and correctly block Panel
>   Replay on MST

[Severity: Low]
Does this changelog summary match the commits in the 3.2.410 promotion
series?  The series includes commit "drm/amd/display: block pr in mst
right", but has no commit disabling Replay and PSR across GPU reset, and
the summary omits commit "drm/amd/display: Allow disabling CRC capture
when the stream is gone".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201202451.4637=
94-2-george.zhang@amd.com?part=3D30
