Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2512E606A320
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bfJoLwrl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD9B310E3EC;
	Thu, 17 Dec 2026 05:05:19 +0000 (UTC)
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch
 [79.135.106.119])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6488810E3EC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 05:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797483908; x=1797743108;
 bh=wcEyu4fLktkW7WsWcLfBR1WW0FEGcZ5+HDd0WqorD3M=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=bfJoLwrl79wwe+/l5SD5mQk8wPuFBQMNnsenSt8svyNgaadA3elz7rRe1KhxNi0kL
 lJ6iz0pb4nVPGFQ5dGubAiIJAkxs5cpZ8NvsK3wvhzK+wsvqKxLzv3meyP3kFgZ8FC
 +E9dAlp5zBvawr0qeePPpRKZ30nMeaLTbD02kYfFfHIrYU9j3azECSek6LN+0XHOG+
 ra8P7dbJ0EKEswSTluhBUDEpehXHqgAfssVtxaJBtMiNC5gl3tq6UT+tKmzqf5Z/UW
 2FNHl1S6zDtAAyo5fFlweRkp4pb+NdIko6vPFGn6zf5bxkewIW/PbbUADWlzsYHybO
 KWf+RTAU9O1QA==
Date: Thu, 17 Dec 2026 05:05:03 +0000
To: erenozen@protonmail.com
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nirmoy Das <nirmoyd@nvidia.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9
 compute frames
Message-ID: <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
In-Reply-To: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 8cd3c72aa16c2ba1a6d051994656704ecc5c1499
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

Gentle ping on this series. Both patches still apply cleanly to
amd-staging-drm-next (e7b61e848adb).

Thanks,
Eren

