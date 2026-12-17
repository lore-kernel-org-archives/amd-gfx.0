Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E499F606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jnaOEVr2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80A5810E443;
	Thu, 17 Dec 2026 05:05:24 +0000 (UTC)
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch
 [185.70.43.100])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D73410E443
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 05:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797483914; x=1797743114;
 bh=YpC+G6G3Mv7v2apy1iGZfeBkYqi6LJHVZB3rHrLld44=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=jnaOEVr2ODRmW22gNlO3/0v5ORcly1jN66cMrxyIEGX+2V2v+OgiVcadX0yonKVXq
 iZ+jPPgo3uFOm/Xg5mceeEJSLg1BxwoOB0Hj/Goijna3i5SnHJdQnJetbQiy7ASmw9
 dUwyXPB3saIfombZbCyEEa0AUU1yeDcX1tTsP+UdY8A14WV5Tj1trWuuMsax0OzuG/
 8FlFnKmOttMXG+Y8ixuGBZv3XtAQA9Ldf9Hsrs+MoTM1kGLSLgVuj2inD5uodIHwfn
 gGPV9brLsMscqkEBrqrVOfUeTHQ48K4EaPqwxN8Z0qbKwcFl6OK8xczQ+kSSDstGla
 IL5D+7C4VDUtA==
Date: Thu, 17 Dec 2026 05:05:09 +0000
To: erenozen@protonmail.com
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Huang Rui <ray.huang@amd.com>, Luben Tuikov <ltuikov89@gmail.com>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame
 and IB sizes
Message-ID: <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
In-Reply-To: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
References: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 8a30a0d4c0a9fb83000fb5e990d5edc100070ce6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex, Christian,

Gentle ping on this one. It still applies cleanly to
amd-staging-drm-next (e7b61e848adb).

Alex, v2 leaves gfx13 to your "drm/amdgpu/gfx13: remove frame cntl",
which hasn't landed yet, so gfx13 still writes FRAME_CONTROL without
counting it.

Thanks,
Eren

