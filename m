Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D6D606A325
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 21:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecixXRy4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69F9110EDC6;
	Thu, 10 Dec 2026 21:14:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE56610EDC6
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 21:14:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE1EB6159A;
 Thu, 10 Dec 2026 21:14:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB78B1F00936;
 Thu, 10 Dec 2026 21:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796937272;
 bh=5hMioVKhtMOWz16YQb3xbkI7v+uokOgpw4FFeH8dUAs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ecixXRy4MvEusk6jVOV/vsMwq7udMBbncR97duDP6NKPJw2mvUUyU8MWePwjAruI3
 RHbIyKzgdkvKmxGweS4pBua7NHfi/1JOoOmnnvUWVVf28yG3Z2p8HvoJJ9oCZo4Gii
 rnEOhmuOaHtCV/DTegjdtfoa8XiyFKxpf0/M40Wuub4FtqGY5KCdQ3RdDCYfyqxO/Y
 nuhNziBfKO5idMkloG/tIYCX2AV9jeeA/1MTPLppa0m6PXYPPr2kLJcBv/128RnvWR
 381h3RUpySLl64e18RaX/7kOVABVQ2dFqD5LiDbe8Rz1Y79h93U8ABtyJWjn8nMGNB
 Z03+nNmSGVPOQ==
Date: Fri, 11 Dec 2026 08:14:13 +1100
From: Dave Chinner <dgc@kernel.org>
To: Jeroen Beerstra <jeroen@beerstra.org>
Cc: Sasha Levin <sashal@kernel.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 amd-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 regressions@lists.linux.dev, linux-xfs@vger.kernel.org
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
Message-ID: <axsWJZRlVHgGJpm2@dread>
References: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
 <2026-12-08-1-daily-reply-0024@kernel.org>
 <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:08:09PM +0100, Jeroen Beerstra wrote:
> Op 8 dec 2026, om 18:01 heeft Sasha Levin <sashal@kernel.org> het volgende geschreven:
> > 
> >>> hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
> >>> sure: could you first verify if latest 6.18.y is still affected and if
> >>> reverting that commits there fixes the problem
> > 
> > A note on the bisect result:
> > 4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
> > only adds a function and its prototype, and nothing calls it at that
> > point, so a kernel built at that step behaves like its parent. The
> > first caller is the next commit,
> > 7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation").
> > 
> > So the bisect most likely went wrong at a step where the lockup didn't
> > show up reliably. Could you test the parent of
> > 4b963fddf470 ("xfs: factor out xfs_attr3_leaf_init")
> > and
> > 7ea3850b9ce0 ("xfs: close crash window in attr dabtree inactivation")
> > several times each? If the lockup follows the second one, please add
> > linux-xfs to Cc.
> > 
> > -- 
> > Thanks,
> > Sasha
> 
> Ofcourse: 6.18.67 (latest) seems stable, it boots, its reboots and it runs the Windows 11 VM and can halt it and start it again.
> I could say: problem solved but that sounds a bit as the easy way out :)
> 
> Pretty sure 4b963fddf470 was the last one I booted and marked as bad, 7ea3850b9ce0 does has the problem (system locks up completely at the moment gdm should exit). This time I attached a netconsole to capture kernel messages, which probably confirms it is xfs related:
> 
> [  523.972409] XFS: Assertion failed: new_size <= XFS_ISIZE(ip), file: fs/xfs/xfs_inode.c, line: 1051

This is a bug that only exists in LTS franken-kernels because of a
botched automated backport.

i.e. the recent backport of commit b854e1c4eff3 ("xfs: close crash
window in attr dabtree inactivation") failed to include commit
e942498385bf ("xfs: only assert new size for datafork during
truncate extents").

<checks>

Yup, that missing commit was pushed to the LTS kernel ~1O days ago:

https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/fs/xfs?h=linux-6.18.y&id=d4e0f75acf267a7dcb3c1c2d363315b21144d89d

so all the 6.18 LTS kernels released between 21-10-26 and 1-12-26
have this bug in them. The 6.12 LTS kernel has the same issue, too.
I haven't looked any further, but I'd say all LTS kernels in this
period have this bug.

-Dave.
-- 
Dave Chinner
dgc@kernel.org
