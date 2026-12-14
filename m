Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97096606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=uvTVhVAx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1921610FC23;
	Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
X-Greylist: delayed 431 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 16:39:46 UTC
Received: from mail3-relais-sop.national.inria.fr
 (mail3-relais-sop.national.inria.fr [192.134.164.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CB2210E44C
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inria.fr; s=dc;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=mwfSDCN3StX0Zie1ULAB0WEEYU65pn6NRv/AT0GVdSs=;
 b=uvTVhVAx3TbGSgE6XyDDrLJX280kogcMEDr16u6rgRlGbIeEofDs0Y+5
 ITwmV/kNJ5dLpSC7X0Yf053S4HN+gbT8fZjHUr8wdT458I9+VDGFUkDda
 On/2gKmfyYraXuWeJTlO1a775/9ZU84/N5XpsUpQMFhIFJnneAD5tIz0c k=;
X-CSE-ConnectionGUID: 7fI9YOMwR8m/IohHZ10jsQ==
X-CSE-MsgGUID: SrcmFKzMQBmZkhtuA/qmmw==
Authentication-Results: mail3-relais-sop.national.inria.fr;
 dkim=none (message not signed) header.i=none;
 spf=SoftFail smtp.mailfrom=zakaria.belkadi@inria.fr;
 dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; d="scan'208";a="165645233"
Received: from unknown (HELO Dellisimo.rennes.centralesupelec.fr)
 ([192.70.40.1]) by mail3-relais-sop.national.inria.fr with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 17:32:33 +0100
From: Zakaria <zakaria.belkadi@inria.fr>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
	amd-gfx@lists.freedesktop.org
Subject: drm/amdgpu: userptr BOs can be mmapped after their creator has exited
Date: Mon, 14 Dec 2026 17:32:31 +0100
Message-Id: <20261214163231.55223-1-zakaria.belkadi@inria.fr>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

It is already known on this list that amdgpu_ttm_tt_get_usermm() returns
NULL once the thread which created a userptr BO has exited (commit
7a56d929dc23 for the user fence, and the review comments of 25 November
and 9 December for the bo_va unlink and the placement change).

The checks which refuse mmap, export and pin of a userptr BO use the
same test, and I have not seen them mentioned.

What I observed, as an ordinary user on the render node:

 - a userptr BO is created with AMDGPU_GEM_USERPTR_READONLY over a
   read-only mapping of a root-owned file;
 - after the creating thread exits, DRM_IOCTL_AMDGPU_GEM_MMAP and mmap()
   of that BO succeed;
 - a write that goes through vm_ops->access (ttm_bo_vm_access) on this
   mapping is copied into the file's page: 16 bytes chosen by the user
   showed up when the file was read back.

Tested on Ubuntu 26.04.1, kernel 7.0.0-30-generic. I did not test
mainline, but the callers look unchanged in mainline and
amd-staging-drm-next.

Tvrtko, I saw your mail of 10 December about converting the call sites
to an immutable flag. These callers may be worth including. Until then,
would replacing the test with amdgpu_ttm_tt_is_userptr() in them be
acceptable as a small change for stable? I can send that patch.

I have a reproducer, which needs no race, and can send it privately on
request.

Thanks,
Zakaria
