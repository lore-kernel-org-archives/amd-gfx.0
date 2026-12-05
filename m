Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872E9606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYqyO9nx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B48C10EABD;
	Mon,  7 Dec 2026 04:11:55 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A053D10E222
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 02:46:25 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-386ab9ab619so2601095eec.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 18:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796438785; x=1797043585; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tJeM1LDKpteSy7COT2AjMXymZHOIzsPPf5LLQNpuR5c=;
 b=bYqyO9nxoHKy2QTuc5bWd8QQtZv+bsPpmf7DRzaiQuug5TezI16w8x4f9JRYLTxG4B
 z8qpTpssohODhcaH95ux38ObqFKW0H1UfxYdPedPsHqob1y07tjk/usDwrfIXv++UMIR
 OP+eoeXnCM3QPtjDnuZegrZUQhPqRPqrhlmJDpdUTVn7IZLtDbavx0GpW0UkbA/EPn58
 anJaVfcfLwWG3AxW1z8efb0zLYtTske72rb+c1AOxFeSbxA7Is+v5x0fYwvxQtD9LRvj
 g3d0xASnvOYaQ05dVFiADZTvB2NE/r8nBxaQcO7GLhzp11RHtnrESMESLvaa+Ya1E/vB
 aT1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796438785; x=1797043585;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tJeM1LDKpteSy7COT2AjMXymZHOIzsPPf5LLQNpuR5c=;
 b=aAqf/if9n7d6RnVVS1W98zDK+3VsesYn1YO6WonkqLtCe/ZKimkZ/u+16kWpi33SRq
 kdN3jw/AAXhWpO7NEZG+02aQ5ZJTS4gW75zRvTl5cVrB5tmjFLWWN+L293foeVIUI/HM
 7Wup/6CvyNh0WulJ0QWdQbbwYW5Nq45v7EB5SQkWWc8CLDOL4U2ql8lYZeXcVAqDujPQ
 8/EQyBdmoF16vawbhgp+cqx6qi8tI4l65O9NY2QHc5S7ZxGHyzdR4zOGiWaiBGUYgPM0
 cPzA8xOMW8oRYY7Khhl7fTVzf30J7TsIw6lE8suXgKCGzwg9voZM+wH/zsMhlHPiDzJb
 Lh0w==
X-Forwarded-Encrypted: i=1;
 AL+hErEG9JVttWJG/9o56TfxdT4B6l34LPvJnlI82xg7sGBp4L+54CRHy2ERQdPacrScynY4u9YXIWF0@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG6G3vdHjthJX9TNFbBWwPGufj5oN8Fw1/tntGI0gOVzch2/a7U
 Z7vOrfAhnLYUc0D8a3phjVPt5ZLT/ualWcfsnH2QLxD0CLMsr3BRYFCVsQXob4SRrOWF
X-Gm-Gg: AZFdTZd5PqChS7ClD3QQrCsrsk/z+p1zxVE2CLCid8nMDtwcHr3EzEdeqHLQGx4qI17
 KI/Z0DeYAy32fMCN69zAJL5srNfGtpNCBLDLgYnmvGvFXG8Cs1+7vrh0EPfZCb7qWTT0chX6lDj
 heNMBckUXii9n5hAbge1MZ19ywAk/ygph+J/F6ScQ3kxKT5A+XeP++cr/UKKua+y+EqFirjja2t
 YLoh9hS1N0xrhvBUhU9ZKRzn0M/3jBUkYSHxsMk6peyh4Lixe+de5AV+V9gkReu3tJbyC+o6mIJ
 gwqSqJGveOBXGKK1kjVUH8baDdgdm6MRcXQb6WktVv1IcheEFxcQ1KApsucmeunB95d2AyjdwnQ
 otstURapi1r6XigLWoVSlGcooYkS1rhJCNw68x2GaM0OxOtFd5YwTJJZxidspa5z8991c2S8sRI
 bXhR+yAS2Oe11PGNWDKP6YXJaF0lUXN/eUVvFBdst0S+HKKTbipADYpPDmMqvwFqq3q2EdsyaFC
 aRM9r5GZVnedPG0YEzJtaLD1JLHwiqdeP69IjM1adAzP+Gf4bYDyh5tAW0mEXXvUxunsubxxcLd
 kgD6NMG8iSTXUbDaHxZwVNsbZq61CgQlovA+UC3ZrwTtr7BNV2+ZU+w4NrjYH6xIUeGoTA==
X-Received: by 2002:a05:7301:1a:b0:386:959c:11ac with SMTP id
 5a478bee46e88-387520b1bb3mr3749622eec.6.1796438784734; 
 Fri, 04 Dec 2026 18:46:24 -0800 (PST)
Received: from cachyos-x8664 ([179.182.114.114])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd23sm13276390eec.8.2026.12.04.18.46.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:46:24 -0800 (PST)
From: Rogerio Lucas <rogeriolucas@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Christian Koenig <christian.koenig@amd.com>
Cc: Huang Rui <ray.huang@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Alex Deucher <alexander.deucher@amd.com>, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 regressions@lists.linux.dev
Subject: [REGRESSION] drm/ttm/pool: amdgpu APU stalls in order-9 direct
 reclaim since dd8dde5745ea
Date: Fri,  4 Dec 2026 23:44:56 -0300
Message-ID: <20261205024457.1581691-1-rogeriolucas@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Since dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders"),
TTM allocates the beneficial order with __GFP_RETRY_MAYFAIL instead of
__GFP_NORETRY. amdgpu sets that order to 2 MiB, and on an APU most BOs
are system memory. Once compaction cannot form an order-9 block, each
new BO sends the allocating task through direct reclaim and the
reclaim/compaction retry loops instead of falling back to a smaller
order.

The code is unchanged in current mainline (2076c0591c1f) and in v7.3.5,
v7.3.6 and v7.3.7.

Seen twice on the same machine (Ryzen 9 9950X3D, Radeon 610M driving the
display, 96 GiB RAM, zram swap), once with each compositor. All kernels
below are CachyOS distribution builds and run tainted (S, O and E in the
November boots): clearcpuid=umip on the command line, and out-of-tree
nvidia-open, vboxdrv and mt7925e modules. The RTX 5090 that nvidia-open
drives has no display attached.

1. 7.3-rc4 (linux-cachyos-rc), KDE Plasma Wayland, after 13 days of
   uptime. Zone Normal had no free order-9 block with about 38 GB
   free, and window switching stalled. In 8 s, kwin_wayland,
   plasmashell and Qt render threads entered direct reclaim at order 9
   about 340 times.

2. 7.3.5 (linux-cachyos), GNOME 51 Wayland. The mouse cursor freezes
   for a few seconds at a time. Measured with a cargo build running:
   perf record -e vmscan:mm_vmscan_direct_reclaim_begin -a for 15 s
   gave 87 events from gnome-shell, every one with order=9
   gfp_flags=0x386dc2. The gnome-shell cgroup memory.pressure "full"
   grew by up to 514 ms in a one-second window. The compositor main
   thread is not in D state: it runs inside reclaim and compaction,
   which is why blocked-task tracing does not show it.

The 7.3-rc4 trace, recorded with perf -g, ends in:

  try_to_free_pages
  __alloc_pages_slowpath
  alloc_pages_node_noprof
  __ttm_pool_alloc
  ttm_pool_alloc
  amdgpu_ttm_tt_populate
  ttm_tt_populate
  ttm_bo_populate
  ttm_bo_handle_move_mem
  ttm_bo_validate
  ttm_bo_init_reserved
  amdgpu_bo_create
  amdgpu_bo_create_user
  amdgpu_gem_create_ioctl

Measured on 7.3-rc6 (linux-cachyos-rc) with a test module that pins one
page per pageblock of zone Normal, so compaction cannot form an order-9
block, and then makes 64 order-9 allocations with the TTM flags without
(NORETRY) and with (RETRY_MAYFAIL) the commit. Reclaim and swap are in
4 KiB pages:

                  p50       max      direct   kswapd    swap
                                     reclaim  reclaim   out
  NORETRY         0.1 ms    9.9 ms   0        59258     0
  RETRY_MAYFAIL   12.1 ms   103 ms   73184    605287    113491
  NORETRY         0.0 ms    22.8 ms  0        3992      3405
  RETRY_MAYFAIL   12.5 ms   321 ms   70817    1241209   96777

The retries got one 2 MiB page in 128 attempts.

The difference comes from __alloc_pages_slowpath() in mm/page_alloc.c
(same code in 2076c0591c1f and v7.3.7). A costly order tries direct
compaction first, and with __GFP_NORETRY | __GFP_THISNODE it goes to
nopage right after that single attempt, so TTM gets NULL and falls back
to a smaller order. Without __GFP_NORETRY, and with
__GFP_RETRY_MAYFAIL, the same allocation restores the default
compaction priority and goes on to direct reclaim and the
should_reclaim_retry() / should_compact_retry() loops before it fails.

I found no earlier report of this for amdgpu. The same kind of stall
was reported for xe in "Limit reclaim to avoid TTM desktop stutter
under mem pressure" (March 2026). Patch 01 of "drm/ttm, drm/xe: Avoid
foreground high-order reclaim and defragment sub-optimally backed BOs"
(v6, 3 December) adds a beneficial_reclaim_backoff flag, but it is a
no-op until a driver opts in, and only xe does. That is a 35-patch
series under review, and 7.3 is affected now, so the revert follows as
a reply, as the minimal fix for stable. If xe wants the retry, a
per-pool opt-in would keep amdgpu APUs out of it.

The revert is built into a linux-cachyos 7.3.6 kernel and booted here. A
perf trace of kmem:mm_page_alloc at order 9, taken while a VA-API job
runs on the amdgpu render node, shows the TTM allocation with
__GFP_NORETRY set again:

  GFP_HIGHUSER|__GFP_ZERO|__GFP_NOWARN|__GFP_RETRY_MAYFAIL|__GFP_NORETRY|
  __GFP_NOMEMALLOC|__GFP_THISNODE

That only checks the flags. With zone Normal showing no free order-9 or
order-10 block (MemFree 3.4 GiB, 48 GiB available), the same VA-API job
through the real TTM path ran four times in 3.03 to 3.21 s, with no direct
reclaim event at any order, allocstall_normal +0 and pgsteal_direct +0 in
every run. Two runs started with 0 free order-9 blocks, two with 61 and 240
(the job itself frees some). There is no control run on the unpatched kernel
in this state yet.

On the same kernel, with cargo builds running (load average 16 to 20 on
32 threads, MemAvailable 27 GiB, no free order-9 or order-10 block),
the gnome-shell cgroup had no one-second window with a memory stall of
150 ms or more in 34 minutes, and a 15 s perf trace of
vmscan:mm_vmscan_direct_reclaim_begin showed no event at any order. On
7.3.5 the same measurement logged 26 such windows in 3.5 h (worst
1007 ms), with 534 allocstall_normal and 168 compact_stall events
inside them, and the trace showed 87 order-9 direct reclaims from
gnome-shell in 15 s. The two loads were not identical.

That kernel then ran for 7 days of desktop use. The same measurement
logged 15 such windows, 12 of them on one day. None had an allocation
stall (allocstall_normal and allocstall_movable +0 in all 15, and 4
compact_stall events in total), and each came with system-wide io
pressure (139 to 715 ms of the same second) and file refaults.

#regzbot introduced: dd8dde5745ea
#regzbot title: drm/ttm/pool: amdgpu APU stalls in order-9 direct reclaim

Thanks,
Rogerio Lucas
