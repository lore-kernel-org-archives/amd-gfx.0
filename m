Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E121606A338
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 10:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=XapPpEK9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00C3510F1A7;
	Wed, 23 Dec 2026 10:56:21 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEF6A10E256
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 10:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=EJ5dgkyJlroTZMAMZpJiTxMe/2lVvlAucQd/kT9s6hI=; t=1798023374; x=2113383374; 
 b=XapPpEK9GxuNmdyG/DMrlBRer/jqr3ip3PsuiA2YyhNLIEA7P48L46Qr8HrhRpz1OrixI8LS5HW
 PFuddz8gcZVdtyWJHUhkXZtK+wzW1OoBNGqJdJrjURsxen9lAey44TQAOq6HGv+fi6TJ+3mlQpJoK
 10nQpddDDvxD6XujS/NyfzYxrnvgtziuT2idtUVRNovcrQyvfiwMSAE+9qa/nHKa4bp7fXs8XL70v
 VQj6nB3iGoT4JU07WDpYJ1Vzc10Q+i0zm46AHheXJ9CcZIj+WrGUT/fjstLXYI1R3/tWXT+xT2ivs
 HNYHOr7Bds977B/bQnFlfITrJji7Bh/fEQrw==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xgK0z-00000009Rx1-0VQr; Wed, 23 Dec 2026 11:56:13 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Hung <alex.hung@amd.com>, Ray Wu <ray.wu@amd.com>,
 Tom Chung <chiahsuan.chung@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Dan Wheeler <daniel.wheeler@amd.com>
Subject: [PATCH v6 0/2] amdgpu display debugfs handling cleanup
Date: Wed, 23 Dec 2026 10:56:04 +0000
Message-ID: <20261223105606.31553-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I had some patches in this area ages ago so I re-visited them, tweaked and
decided to re-post.

First is a clear fix while second is a serious refactor which needs a lot of
scrutiny. Mostly closing in on the desired semantics and thinking whether
changing any of the existing (incosistent) semantics is likely to break any
(hypothetical) scripts used for debugfs configuration. In it probably desirable
in principle since it removes a lot of redundant and somewhat questionable code.

v6:
 * Since I've been sending a flavour of this series since September, and now AMD
   has fixed some of the bugs in the interim with different patches, the rebase
   of this v6 was somewhat involved and I wasn't too motivated to be too careful
   in case this again does not go anywhere. So it is possible I broke something.
   Sashiko will say for sure.

Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Ray Wu <ray.wu@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>
Cc: Ivan Lipski <ivan.lipski@amd.com>
Cc: Dan Wheeler <daniel.wheeler@amd.com>

Tvrtko Ursulin (2):
  drm/amd/display: Use memdup_user_nul in debugfs code
  drm/amd/display: Simplify debugfs token parsing

 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 575 ++++--------------
 1 file changed, 129 insertions(+), 446 deletions(-)

-- 
2.56.1

