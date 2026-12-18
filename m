Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ED1606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 13:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whzma1J4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 479C31136C1;
	Fri, 18 Dec 2026 13:17:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E65C51136C1;
 Fri, 18 Dec 2026 13:17:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 774F341901;
 Fri, 18 Dec 2026 13:17:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0F41F000DB;
 Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797599824;
 bh=oeNBB4d6vsrR36ux4UES0dIVxb9km68xxrjprVSfXlo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Whzma1J4VbPPmipJRdrchUNl5q8sms+KqY698Vk6JYuCXWBbownFWrxmaltH5wcXg
 1UXYnUpQMxl7ok3Pa34w9h0wynO0wzD1dCGWsz57+CxL266v+fgTECgiD4oLKdoxHE
 X4Y5iS+bIvWEIFnZKYZIKR681gr2Z787HcE8buGOI78HnwYGX7j+nbX5gepzP1Y2DS
 9E/pQbwfU7IPgYZGA97MWlISwsI/BJODFfdneqteza1GRqySvlcumEwDOGOb8cbNZn
 9i4M+Du1MBbRiW2+NxNow5Y4DoB1w5y10seLnXg+wI1mIajl/FnJ3jinUmtrNrBVtf
 S0H4Rv4MC82wQ==
From: Sasha Levin <sashal@kernel.org>
To: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: Re: [PATCH] drm/amdgpu: release the isolation reference taken by
 begin_use
Date: Fri, 18 Dec 2026 08:17:02 -0500
Message-ID: <20261218131702.2915862-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <7e2ee444-5450-4f31-808b-710f974e37bc@amd.com>
References: <20261218011024.1678754-1-sashal@kernel.org>
 <7e2ee444-5450-4f31-808b-710f974e37bc@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 10:57:07AM +0100, Christian König wrote:
> At least the last time I looked the enforce_isolation sysfs file made
> sure that this couldn't happen by stopping the gfx and compute
> schedulers for changing anything.
>
> So all of that here shouldn't be necessary.

I don't see that in the current code. amdgpu_gfx_set_enforce_isolation()
only updates the setting under the mutex and tells MES; it doesn't stop
the gfx or compute schedulers, in mainline or in linux-next. So if the
setting changes while a submission is between ring alloc and commit, the
begin_use hook sees the old value and the end_use hook sees the new one.

-- 
Thanks,
Sasha
