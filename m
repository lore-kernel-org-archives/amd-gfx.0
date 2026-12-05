Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F19606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpLOKeed
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AD7510E73C;
	Mon,  7 Dec 2026 04:11:44 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 029DB10E0E8
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 02:56:08 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-386bd881d39so2799041eec.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 18:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796439367; x=1797044167; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XFa8mHNfW/QU+OXdsvpqpMN2uZJ9/uvyQYKJ0oHwajU=;
 b=wpLOKeedpFQzo6Yn5xqzN9Kv5pHrUiC63voQXsYTT7WJXKTRsOVCPMDVsfOhxWPyWh
 yrnDLw6/V/wIrw9gGrQwl/hEV5GG/B5+2m+PBW9E89EmwujtXVsJepc5cQr1yGlrBFe5
 1qij2EiZye9EEGY/cZKdTn/e1s8wHj3XWw62chcIyiSMb7aA/1zJh81gtzSSNBx9hOMl
 yNi7PfCYw5tSOslC/sRJnfengZd9i8Pm2Rgu9M0hERTHOPTf5oxgm7EXfWLEn9U9hBZ5
 AFQjprsN88hfQRxyGWfYQzUXghvuxI6eFeXaH6swTGYFD3FG9wZYqvC4l9cDj0hUVxol
 8AXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796439367; x=1797044167;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XFa8mHNfW/QU+OXdsvpqpMN2uZJ9/uvyQYKJ0oHwajU=;
 b=TUq4/TSyDTcjmwFTVtEav+WSob4l0KaT/rLjlbKxSGQzsyz3SJbt0EbVcPD3QeGUdh
 xy6axILNOiJZ48LIHfDlz4Pt49l5nk6DC2+CCLSK4lsndIGHJ4GpF+mLHjhEqSJ+KKGw
 iBeWUcsa2vqCusZq49aU9DiitkxINcvYaH1/9Hcjea7am/fQNkmXolQvwozb7TtfZJup
 Mjg2EagidHMDq+clhlQasSeUTvR+egW/eGJsVW/N+vu+zC4Hi+VIdyRr+mqo4HXAzu/m
 ILGsLGSebOckODYWN5kEyZ+nOCknXuQBSLEiRId0YsMhgf3BbxgzU5K1lQUbb5HZmr6c
 ON6w==
X-Forwarded-Encrypted: i=1;
 AL+hErEkYVxW3GfaMkN+2EUW/BM94eZNxpXFiPCD5ccwfBQexPoiSp5kWE3TF0FSlzFwKYyrrxLzmCcz@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/UZkIi+dI9JFO6OEwZ7t+lkmVoXXz4jB4J6BvSwnO1LkRsovC8
 RJk4iCaoU3lML0xqka2J+t4KUABfJdo74DCXMYxsPqk7zJj2x9ABWHhPosfQZvU5Hi+F
X-Gm-Gg: AZFdTZee3ZuCqihfB51TIV6KRy/RF+HSaew3J08oIXZf+/Wa4jpU7MyLHh66w1f5RyT
 xi8rW4kbXMlzKB+XmJ8DrSWjMXW13DKbm2CZDm3ihi87YWo/ikKi12E5yWvMHDIUB8vdrq/svhL
 gy/Uq84UcFCurP3hrM5AeITbHxliQEk5lGOJHrt3t0wh4niK0OkZ36Skg3xEMd4tEN4OnS6V6T3
 mXJx7IvOh9Qo1baPPZ3H6NIf7lirGNAyP2M9lsHFBbutQppW4q644eXCMGddRevix/Qhbl/gm9I
 xShzOXVjnNiYuLl/mbyN0PhHDCaGXZRyGdStX+XNt7zDjq9pazEalB1H6gYsnQIERlbup1HPvrX
 CASP+n0PSEYyWTRMCJvBzBOwP/38z3d/ub1aTsxoyRHs55YbNVpgZpaHcpufPln5QjOi4uCTP/v
 g+TT5GcAIPg3jQlJ10w6pxgpgu45y/2iPx2qOYfjaodAeApzM+idY6unhUTHhLD7dJdhEy03T++
 /0/p28djWeLXxiwjsmYqcex7+EbiCUP9FV7BtJ/qDYuFZduCRtj/d1DD6eK3nnrtzBGARAz5gPd
 2R9Et/OBXaWntILJpTTGyyhAs4fSIzfoNDbXlh1+Mou3hVsLszbsWmbXZAWWWUrvKQug
X-Received: by 2002:a05:693c:820a:b0:387:48ee:da5 with SMTP id
 5a478bee46e88-38752173a51mr4152791eec.34.1796439367186; 
 Fri, 04 Dec 2026 18:56:07 -0800 (PST)
Received: from cachyos-x8664 ([179.182.114.114])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd23sm13276390eec.8.2026.12.04.18.56.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:56:06 -0800 (PST)
From: Rogerio Lucas <rogeriolucas@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Christian Koenig <christian.koenig@amd.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Rogerio Lucas <rogeriolucas@gmail.com>, Huang Rui <ray.huang@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH] Revert "drm/ttm/pool: Try harder for beneficial orders"
Date: Fri,  4 Dec 2026 23:44:57 -0300
Message-ID: <20261205024457.1581691-2-rogeriolucas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205024457.1581691-1-rogeriolucas@gmail.com>
References: <20261205024457.1581691-1-rogeriolucas@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit dd8dde5745eaf7509d5565d539d0c0bf4148bfe7.

With __GFP_RETRY_MAYFAIL instead of __GFP_NORETRY, an allocation at the
beneficial order no longer fails fast when compaction cannot form a
block. It enters direct reclaim and the reclaim/compaction retry loops,
for every chunk of every new BO.

amdgpu sets the beneficial order to 2 MiB, and on APUs most BOs are
system memory. On a Radeon 610M with fragmented memory, the compositor
enters direct reclaim at order 9 from amdgpu_gem_create_ioctl(), and the
cursor and window switching stall. Seen on distribution kernels, with
kwin_wayland and plasmashell on 7.3-rc4 and with gnome-shell on 7.3.5:
87 direct reclaims in 15 s, all order 9 with gfp_flags 0x386dc2, the
gnome-shell cgroup spending up to 514 ms of each second stalled on
memory with its main thread running in reclaim and compaction rather
than blocked.

With one page pinned per pageblock on 7.3-rc6, 64 order-9 allocations
with the TTM flags took 12 ms at the median and up to 321 ms with this
commit, against 0.1 ms without it. Each run reclaimed about 280 MiB
directly, pushed about 0.4 GiB to swap, and the retries got one 2 MiB
page in 128 attempts.

Fixes: dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders")
Cc: stable@vger.kernel.org # v7.3+
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Cc: Huang Rui <ray.huang@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
Signed-off-by: Rogerio Lucas <rogeriolucas@gmail.com>
---
 drivers/gpu/drm/ttm/ttm_pool.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 1bf37023..48a7d5b6 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -183,11 +183,6 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
 	if (order && beneficial_order && order != beneficial_order)
 		gfp_flags &= ~__GFP_RECLAIM;
 
-	if (beneficial_order && order == beneficial_order) {
-		gfp_flags &= ~__GFP_NORETRY;
-		gfp_flags |= __GFP_RETRY_MAYFAIL;
-	}
-
 	if (!ttm_pool_uses_dma_alloc(pool)) {
 		p = alloc_pages_node(pool->nid, gfp_flags, order);
 		if (p) {
-- 
2.56.1

