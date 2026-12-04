Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D4606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vPh0Nh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 783D5112CD7;
	Fri,  4 Dec 2026 19:50:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D339112DAE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 19:50:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4FA3C61225;
 Fri,  4 Dec 2026 19:50:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310551F0093B;
 Fri,  4 Dec 2026 19:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796413800;
 bh=zFPeGBgAiexV/3/wWqhlJrbTdImoimHwKQ80Id7/2RQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=B8vPh0NhmPXD/kN+byVx9IxFdu7eilRVqmG66zJ3ZBMpeHOOiCqchG3pd2QnS7PS0
 d799ZzF5JtXVTB2gNoyeBvJucGNYouHu3GJK0y7PUNGCPbL0otJuDgI0eMuLVUmDb3
 O8a/3xvVbjptj1itPEZlMT+I7rWtU570sMBA7KWGwpZPD4EBIsrOA/CJgdFMk1Q+FD
 UlMZZs6qL+NEFC7u5zWDxYLgzYtlkSw5icki4c0s8YGQUJ86CvxTBh58mamOuNUnN8
 qMYOU1Snv1PMSVzLTmYD3BEQ6hT2pRQtbtjaS9Mki5ua1SkLZ8DxHVWD3vCk8t6o/V
 ZSIgGwDhGAF8Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Subject: Re: [PATCH 7.3, 6.18, 6.12, 6.6,
 6.1] drm/amdgpu: clear the entire mapping when partially unmapping
Date: Fri,  4 Dec 2026 14:49:42 -0500
Message-ID: <2026-12-04-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203210330.1038116-1-cascardo@igalia.com>
References: <20261203210330.1038116-1-cascardo@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> commit 8b899b15cb3f210f476e044760f0208f3182f9a5 upstream.
>
> When we partially clear a BO mapping, we only add the partially unmapped
> region to the freed list.

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
