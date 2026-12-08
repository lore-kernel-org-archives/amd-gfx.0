Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A48606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qowo9tRa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63C6110FD3E;
	Tue,  8 Dec 2026 17:02:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E593A10FD46
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:01:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 68FF3433F5;
 Tue,  8 Dec 2026 17:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC0F1F00A06;
 Tue,  8 Dec 2026 17:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796749317;
 bh=89mWDhQVOsezJ36piqrJsca8zs/P9W/+TAVAV8AzSwQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Qowo9tRagRc01sIDGqtvzmod0KxzJNzitbjbNdawcWGbHUDFCHbYpJK7pgEBzn2tg
 AnNX0edRFsXW/wPTSGZCYnztwfisYROD2IgwC45b3duxPA26tskWGj+986kxR6bnj1
 soTOJeOT+Gd6oBwD7AWwAhTNtNMgSm4bZuxzTzCShpeuBZWXwfaqYEG/M3RWzhfnE9
 r6LN4toOldSSMwDNk/Lqwa0rUWvyjaWKshfeG5EqopAaVsssLgm/a2NjE5PhumV9l2
 aiykbCpmGzSrPOCpKqoWv55qyF2XrwgDqUwg79iqiZ5joNwPxOkfxmKVspRwnVxfh/
 XYuzzaSVCnRpg==
From: Sasha Levin <sashal@kernel.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Sasha Levin <sashal@kernel.org>, amd-gfx@lists.freedesktop.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Jeroen Beerstra <jeroen@beerstra.org>
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
Date: Tue,  8 Dec 2026 12:01:27 -0500
Message-ID: <2026-12-08-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
References: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>> hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
>> sure: could you first verify if latest 6.18.y is still affected and if
>> reverting that commits there fixes the problem

A note on the bisect result:
4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
only adds a function and its prototype, and nothing calls it at that
point, so a kernel built at that step behaves like its parent. The
first caller is the next commit,
7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation").

So the bisect most likely went wrong at a step where the lockup didn't
show up reliably. Could you test the parent of
4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
and
7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation")
several times each? If the lockup follows the second one, please add
linux-xfs to Cc.

-- 
Thanks,
Sasha
