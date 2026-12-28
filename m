Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FDA606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 14:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIMSGLE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94EFA10EEB1;
	Mon, 28 Dec 2026 14:13:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AF1910E230;
 Mon, 28 Dec 2026 14:13:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 36BED612EF;
 Mon, 28 Dec 2026 14:13:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95631F000DA;
 Mon, 28 Dec 2026 14:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798467200;
 bh=C3WiCyjKhwJ74rb+vP3X3YhUoZnRkG75/s3q/8AygUk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=cAIMSGLEH4MjQdW7QCm/zsWFDa5g0P0eG7ZP52JQLyTtoa0ssPvngo7k56fUXZ0Cb
 qO9bsxOpE6gRjpYlyqNMaUtBFtG3O/Uscx7gqAA2NOEeEHYbSjjqRIG/FqCwO+HsSj
 hbr9OoV4cKdw+JppuTYHdxGrLS5c8G4b+5F+6cYFsDDQrTtaTsX+OG5kHXUKE7/P9y
 MgC5N0VQeIC+fAUgZzYtsgEEc6aa6zHr/lsyXF1L0uvZMhC+s5cixTevpd2q+l+gPP
 5DHc4lc7gSDCDwSCLl3uTdvKswrTsvpmCq6bOKjvJ5hSPsRPxX/rAnGvnbMhEO3UUi
 sp1fPrW7YRiig==
From: Sasha Levin <sashal@kernel.org>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Philip Yang <Philip.Yang@amd.com>,
 Alex Sierra <alex.sierra@amd.com>
Subject: Re: [PATCH] drm/amdkfd: keep an SVM range whole if splitting it fails
 on unmap
Date: Mon, 28 Dec 2026 09:13:18 -0500
Message-ID: <20261228141318.337413-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140052.3384797-1-sashal@kernel.org>
References: <20261227140052.3384797-1-sashal@kernel.org>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 09:00:52AM -0500, Sasha Levin wrote:
> The notifier cannot report the failure, and a failed split leaves the
> old range unchanged. Keep that range, with the unmapped pages in it.

The bot has some good points, so lets drop this patch for now...

-- 
Thanks,
Sasha
