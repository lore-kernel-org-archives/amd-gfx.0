Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8233E606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=VWq2xvV3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2386310E66C;
	Mon, 14 Dec 2026 17:16:29 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A39D10E66C
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=RvsACB8/rN1xh2cRZT/SpN1efQxfHWp8yc/POcfgnE0=; t=1797268582; x=2112628582; 
 b=VWq2xvV3PAUVwK3byOUMEjd+n5cguU7oGAKf48iJh/odxCeP7DINpKwJ2tv02tXjFWtUIF36jP5
 cSVOmpH0vudTLCI1cbIzTGCMDvEdNPVGeS+YfIhGqK0l85TBoEk2EyN/ZDtWL3yhWeLXE7lC6ppqp
 kmgZ9qXPZ1jDHXOXlMmCjBAHaveDnAVafuC041zJ0d60/x5hRwKvvYsg3yn5XaaoyAE24TzVTjc+R
 KNJ9b6v5Z0muHFl8bFf8Ihahp6a5DxS3iJ6Av4UhgdnDav3R/zE5skjDkM2Tiz5OzOCOuPzIwdVUT
 QBNegjgBCVtNLF0J72sshlLSVgxQkSplj8cA==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xd9eu-00000005y5Z-3td2; Mon, 14 Dec 2026 18:16:20 +0100
Message-ID: <07c3d6e7-cd97-43ba-b0ff-3f66354159ab@igalia.com>
Date: Mon, 14 Dec 2026 17:16:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: drm/amdgpu: userptr BOs can be mmapped after their creator has
 exited
To: Zakaria <zakaria.belkadi@inria.fr>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261214163231.55223-1-zakaria.belkadi@inria.fr>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261214163231.55223-1-zakaria.belkadi@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 14/12/2026 16:32, Zakaria wrote:
> Hi,
> 
> It is already known on this list that amdgpu_ttm_tt_get_usermm() returns
> NULL once the thread which created a userptr BO has exited (commit
> 7a56d929dc23 for the user fence, and the review comments of 25 November
> and 9 December for the bo_va unlink and the placement change).
> 
> The checks which refuse mmap, export and pin of a userptr BO use the
> same test, and I have not seen them mentioned.

Those are among the ones I am fixing, yes.

> What I observed, as an ordinary user on the render node:
> 
>   - a userptr BO is created with AMDGPU_GEM_USERPTR_READONLY over a
>     read-only mapping of a root-owned file;
>   - after the creating thread exits, DRM_IOCTL_AMDGPU_GEM_MMAP and mmap()
>     of that BO succeed;
>   - a write that goes through vm_ops->access (ttm_bo_vm_access) on this
>     mapping is copied into the file's page: 16 bytes chosen by the user
>     showed up when the file was read back.
> 
> Tested on Ubuntu 26.04.1, kernel 7.0.0-30-generic. I did not test
> mainline, but the callers look unchanged in mainline and
> amd-staging-drm-next.
> 
> Tvrtko, I saw your mail of 10 December about converting the call sites
> to an immutable flag. These callers may be worth including. Until then,
> would replacing the test with amdgpu_ttm_tt_is_userptr() in them be
> acceptable as a small change for stable? I can send that patch.

I removed 11 amdgpu_ttm_tt_get_usermm() calls in total so far. Just did 
not get round finishing up the patch yet. But it may be a good idea to 
fix the most critical subset first and push to stable. I can easily 
rebase on top.

> I have a reproducer, which needs no race, and can send it privately on
> request.

You are probably not adding any security by keeping it under wraps in 
this day and age. :) Anyway, I am not asking you to send it, just 
commenting how the cat already was out of the bag for a while.

Tvrtko

