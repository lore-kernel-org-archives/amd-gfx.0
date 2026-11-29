Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9B6606A31C
	for <amd-gfx@archiver.kernel.org>; Sun, 29 Nov 2026 19:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXaaXBIp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F1BF10E249;
	Sun, 29 Nov 2026 19:00:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA5DA10E249
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 19:00:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 87350411FE;
 Sun, 29 Nov 2026 19:00:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C951F00896;
 Sun, 29 Nov 2026 19:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795978832;
 bh=qlPDFkAVDeiWK7prXUP6ILGH7k46Ajx9fLsTO9jqQU0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=gXaaXBIpxQWcryirFFrw6EVZCcY3G/t5n/RQZwVEW7kjtPt+qgWi2kTX4SkHdHTG+
 60z2By7L/GOEhKB0KUeGlyREVLrWD7jdKas6ROJIBNYg1+kkdx07SueqR2RWCMuAOS
 xVAnHIUWsxLaqoy3EjDE/tMjsEtvkcsMhL9j1vu5tBeSPbDcViEpbWwcLSu4P0q6E3
 gJ6Sq2VzAkix2TvG115LUKnEnQoUmZ0uwpWSFUG9nSDfBv98U3djKLmkyqtQSaVFCR
 6iqeyQ3bD7tyB9rBajYJZkOiSS/Yq54Tj2rhjKxkuIuxgKF4v/7M65Exxxxd7oNn9v
 EokoHKt6iexjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Boyuan Zhang <boyuan.zhang@amd.com>,
 David Rosca <david.rosca@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] drm/amdgpu/vcn4: avoid rereading IB param length
Date: Sun, 29 Nov 2026 13:59:49 -0500
Message-ID: <2026-11-28-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-amdgpu-vcn4-61c-v1-1-0f4b00ae33c2@certik.com>
References: <20261128-amdgpu-vcn4-61c-v1-1-0f4b00ae33c2@certik.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> commit 3b4082fabc67c9780b06eb959e59dd92fa79c0f0 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
