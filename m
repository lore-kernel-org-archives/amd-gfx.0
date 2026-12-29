Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071E2606A684
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 12:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olafiKr0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96E1710E57E;
	Tue, 29 Dec 2026 12:42:14 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FC0510E57E
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 12:42:08 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so50125305e9.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548126; x=1799152926; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e9uARgoK6iE7XSyRmQMWQEmSpZJtCxOdXLQgtXOM7/o=;
 b=olafiKr0XseueHLFPcLuwMYleqGtE8iMDh3Ns1kgqZlxdJ5Ac0g5qXp+S0OYnzS8w5
 I3rosLEFHMsFGhfzGNykvn+A/hfWHFnw7BkrsFC2LHUZk1iVHUP94S+4uyxZVtHitBXP
 KYmREbu4h1Mv5wrjlzp8dQec1HxFm9JSQHqtmNA78xUk7s4+qWiptKGlNZH6H5JMA5FN
 5zkW540aylLADt7EV3HXu7GnEALS+dHVg617P7j91espIgZMtesyO6zAB5HUzGHQ/FEz
 RndnSh9XlkH+ToJtZpCHnKlWy0L+ltFMkYta/5WGOARwXy+bfc+TTHdcLmVipgVR2/Oe
 X+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548126; x=1799152926;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e9uARgoK6iE7XSyRmQMWQEmSpZJtCxOdXLQgtXOM7/o=;
 b=0uB2/mGwo4CDLZN092LMj/CSrS47BFgKokUM6nkYPFMRTdZN1GbVr0uuj8R77I+fY+
 9OWBdmJdGZO1gYddGBi1qL9n7aBMtbVAkmVC5XELevGa046VbFcBxoYEclOqsn7/kXdQ
 R5vDCdpXfZy6cs22v5tQLdL0ByURgu2X+AsjGM5Q42osf2Wy9k/d+ZG47vyRGtUSNXzL
 x/RNK+YbMMzxyjwY0Q9bY40yTMSCguBajOFN8yT9ytYbeZMOPsuvCW9dCXamB920LDmV
 OCNvwwEEYNPvtg5tGlMCGEtezqnVkg+chCNSEv1JQoJooj69RzwpDnNTzw9GwQXkeyTp
 Mi8Q==
X-Gm-Message-State: AB4q+uGHnMRt1stBFk4VgVbWJqMQ0ltHHlwk1hXxj/xIB/D93OH7dhpL
 E/l7pslddbgHAWKH+afWeWng402TtyEenqdFhxB0InTP5qYWLtIbaiDR
X-Gm-Gg: AZFdTZche6KKLTGci3+mGyDF9HAS/jC9faz2+u+KT/OFx/GR34N/XXIo+2M329wVwhk
 Wt9NdwQP+GVOm7LX/ezlLAJFOeB527xvkt49+s7wH7VoLs4rJ3u8GOLKUTdJBwSDPJBtnFPLQdL
 B55g5vqw0W3vPVw0xoCg3IC54pIZ0Pz7x+q6mKvWBvLfFx98WzIjOP10fTMd+NlVxDWCXX0pQ98
 24BtFnudJylqE7n3XHQ1ojhPX7zuK/VnI7imVY/EcAo7s7nyzaQLZ1P1CHXd6MpCMrYUm2bLV/o
 +Ae0Ah82NvbYO8K/XqEG+gHkfcFTMk91wYDUmPudg2UMgmV+A/1PCL5YtIfQcyiczK8YqKdO28z
 DBjz4AOQFQd97ot4CpTIAF2tRFHjw6XRAxYBt/OWgUW60NzimFm/9a5MxANBDluv+Y5zrysKtcD
 jBUGOVOuxYKYatL/bk48AzbTCOoJh4Ki7OJ+JkPnP4OW8AEkPOibqo0b0sQwYNw0VJ+h1Och8ww
 0aOSsK7Qy7XC2oUXxmql0nJp1jmILboMHL4dNkESyngkDQANWtbqSMSr3c1mPoVsEUNzaVKw2Gr
 q6nRHv+jQyB9/4EcyKlQIWMjwOjlQex7sXEeu5qOPLljQXrd6qS2AsnWFayeks71Qt9opEtXXmF
 WN8AyWQWTddvRg1qYiUsELvGRCDqt0bK9PQ==
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id
 5b1f17b1804b1-4bf3cc1a675mr47965545e9.11.1798548126458; 
 Tue, 29 Dec 2026 04:42:06 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:42:06 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [PATCH v2 0/2] drm/amdgpu: fix PTEs for GDS/GWS/OA and doorbell BOs
Date: Tue, 29 Dec 2026 13:40:40 +0100
Message-ID: <20261229124042.63203-1-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a GDS, GWS, OA or doorbell BO mapped, an unprivileged process with
access to the render node can read and write VRAM of other processes,
and in some configurations system memory too. I have a reproducer and
can send it and the details off-list.

I tested this on an RX 6900 XT passed through to a VM. With the patches
GPU accesses through the GDS and the doorbell mapping fault, and radv's
primitives generated query, which uses a GDS BO on this card, still
works. For GWS and OA I only checked that the PTEs are no longer valid.

Changes in v2:
- 2/2: also drop AMDGPU_PL_DOORBELL from the system check. The test
  above was done with v1, this change is only build tested.

v1: https://lore.kernel.org/all/20261227190710.877490-1-gyula.sbk@gmail.com/

Gyula Sebok (2):
  drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
  drm/amdgpu: don't set the valid bit for doorbell PTEs

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

-- 
2.56.1

