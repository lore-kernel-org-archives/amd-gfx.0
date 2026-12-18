Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD18606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmIL4w1K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAF4A113892;
	Fri, 18 Dec 2026 16:38:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5BDD113892
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:38:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B720140677;
 Fri, 18 Dec 2026 16:38:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 893B21F000E7;
 Fri, 18 Dec 2026 16:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797611931;
 bh=qRvJoGVYtvKkKhk7whMFQcoiVFrGiCJM5YYYAaxvbfo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NmIL4w1KIFEJfjL/kqGwagW1rAXkpe6q/+gfLj6whbin9Cj6yziQtYbs+HnCmPLWZ
 s+oJNWAJ0eKVWgV48/xpAUikTx16fsQ2pLuaVugEL7Hk1P58xTi473BqA4/S1Ry6/8
 /4juhwpetiZBpN0rpkKDb1jCeQit8KvZMx2Uy49ZxbvarJB7n44SsOckCtjWZDEZEX
 bRQsS1ywJfnRl0AdzyNm3Jlz8gvc3glta//xqy1UvVaULZ2UwmekjckGcEsXocF0kL
 TQN7Ur5IlJsfDbMXGH7c8OP4Mv2c5SFGVcWVcrcDAwIhGTtSK0X4uJEGzWSWtnACm9
 IOew5+FP3mE9Q==
Message-ID: <sashiko-outbox-278187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/mes12: send MES limit_single_process change
 on the scheduler pipe
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218162808.817335-1-alexander.deucher@amd.com>
References: <20261218162808.817335-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:38:51 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu/mes12: missing Fixes trailer for commit 8521e3c5f058
--

commit 675f0b9225830654c29a2bb4b66a985c0ea88def
Author: Alex Deucher <alexander.deucher@amd.com>

> drm/amdgpu/mes12: send MES limit_single_process change on the scheduler p=
ipe
>
> MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
> AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
> limit_single_process.
>
> Cc: <asmslayer@proton.me>
> Cc: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
> Cc: Michael Chen <michael.chen@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes a bug in mes_v12_0_misc_op() introduced when the
limit_single_process change_config case was added without selecting the
scheduler pipe.  Should this include:

  Fixes: 8521e3c5f058 ("drm/amd/amdgpu: limit single process inside MES")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162808.8173=
35-1-alexander.deucher@amd.com?part=3D1
