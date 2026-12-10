Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14391606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 18:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQJaebQk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E33D10ED74;
	Thu, 10 Dec 2026 18:40:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20A1B10ED74
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 18:40:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E0B3F45642;
 Thu, 10 Dec 2026 18:40:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026F41F0092B;
 Thu, 10 Dec 2026 18:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796928051;
 bh=xBuKtGER2ItC7kMVg4IrdIcxb5tn42hhubngeJJMoRs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IQJaebQk8phqMouXvcZiY6dXyg9lNABEJBSlYhhclCe3jq2gw/Sn6uBpcZ6ua89ax
 9MrXCImstujLvVv6JQMJabASqU65dHpkwyovxQhEVILG7v0S5qHQStBpwuWSUqTiW+
 UcX7MXOrMJQM/YMO8l/XF5eELaboivg/3MgyXZrAEGAddISlX5L8yx5yT87CIsBf95
 BjVnIQoWwvBZLgHwOmRikV20qFDU/LNJ8jBJZR4KMH9OvpR050mY+yQeMbT6dhq/H8
 NMH3zMJbihc2EZBHqAvXq8X3jM4LIavG8mSoXMNz8ROENeCYaEY2iOYMQNcNwERJLj
 IklctXshVqt8A==
From: Sasha Levin <sashal@kernel.org>
To: Jeroen Beerstra <jeroen@beerstra.org>
Cc: Sasha Levin <sashal@kernel.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 amd-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 regressions@lists.linux.dev, linux-xfs@vger.kernel.org
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
Date: Thu, 10 Dec 2026 13:40:35 -0500
Message-ID: <2026-12-10-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
References: <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Pretty sure 4b963fddf470 was the last one I booted and marked as bad, 7ea3850b9ce0 does has the problem (system locks up completely at the moment gdm should exit).

> [  523.972409] XFS: Assertion failed: new_size <= XFS_ISIZE(ip), file: fs/xfs/xfs_inode.c, line: 1051

Thanks, that settles it. The lockup is an XFS assertion hit in the
inodegc worker, not a graphics bug.
b854e1c4eff3 ("xfs: close crash window in attr dabtree inactivation")
went into 6.18.58 without its prerequisite
e942498385bf ("xfs: only assert new size for datafork during truncate extents").
That one reached 6.18 in 6.18.66, which is why 6.18.67 works for you.
Nothing left to queue.

#regzbot fix: d4e0f75acf26

-- 
Thanks,
Sasha
