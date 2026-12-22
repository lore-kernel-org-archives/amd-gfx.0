Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BD4606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 13:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eyc9P0Hr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8A8010FAFF;
	Tue, 22 Dec 2026 13:56:00 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18E4610E850
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 13:55:55 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso6177845e9.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 05:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1797947753; x=1798552553;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUkcSzu4bjWhrAP4cpSaPIPfen1RUkNoIQWYx/xFZW4=;
 b=eyc9P0HrQ827p+aT1rhzd/vgXFIe3N++ZWRBe/CSAnuf1yZEz7ex2qpMdSgbRebxzM
 Fd6Z7UMQMEVezF3mjkQn2mGf/QHTMCskMAvdiE2v0JZ52tatXOcxMHWjZLso1bCh7RbY
 Wm1bP0iNCgvejlxp9ssdJ4M+rgVYMYhukb+azeyLQa/imgWpr65ZMzcs1WgA7R8X+qQt
 FM8mapJ56AkYA0ggbZ2XDByWT+18rGUo6dgdJVmTegCNmd9Ho5uk4zlQVmPnVpNOhQRD
 mPvAzeFHkXHSWaxpuYft8FTitFDLliuJV3IWbmmSrHtLNsfgsJQUD0hmhVzbIYQJe8Ty
 huEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947753; x=1798552553;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUkcSzu4bjWhrAP4cpSaPIPfen1RUkNoIQWYx/xFZW4=;
 b=pfTF0pBGCKtfLm+yQc0NEMJtHYMGB041zXfJztnA4nNpGFkiG5WfRYto5ryDFyZjcb
 ntWfr7NG4oMUo5DfBMiXhCY5z/acJMBmIpH5+DN2aiDCO6zP41YKZ41UBBcNXEO2BhJb
 dgSQzeBoC92bOy9SnT9QrsvmbBPgRREokwTw+/+YEnB6xfWC/1apnKpqQxvkMzYXmlKX
 +fUNnxsDnuapuS2IFPY3vcnW9WS863c79RcY99QPQnBlQzDbIlnY3Wx8uNxWOMO7+IaC
 UwA+1I5xFXf7btwoUe5O1g6XMY5kj49pKRRYtPTqJKVmM7WglTP5qxjNGheMLRq5BInp
 0GDQ==
X-Gm-Message-State: AB4q+uFHaxKLlLEf53OMN18LHu2cGc8tizDtK1lfsBF8IgPlxYIynSnZ
 iil047KDE13ftx7s41Sy12wFn1sk35J3juKx3e1CnNyTaYbG0MFa5kH2zHCAzYSBaIjlrqGCDJ3
 A4XOFpKo=
X-Gm-Gg: AZFdTZfiI4zuUuTkwCL9uTpoK8gSBPoHmHtGmOw+wXqAdO9W0/wPzeD35wGRBrjTNB/
 9bj17HCtmLIi3Y9lPF4stL/rgfl8iCRnRrHVOsSqMxgA8e2LfBfqOLpjwUA1YChYPkq/9cy6bX8
 xfRaa1AFHMWLqq+sBGhv5iUt8O6nuL2WfpTaSG+H5AhyXExQlm6F49O0uRlG2J3OBqBVTNqBnmo
 TdzQNViv8tF7CiCpkeI0T+TSOBWAwdWZKGv1o+CcYoId7scp9avPPsvOxl6rn6kjZINFUk1G/xI
 R06TK8Aw3YVGP88YVVUSzIi74noz85f6VaLWKZzxGtSJtr8Ru1IKKS43vdPl8ty12zOhNY+B818
 ZkMz7jSf5oxvzcoVN1jkLfzupyX2mt4W4HrbhaSxLp+hsidrhEEMgeIAq4Ex+lxJfsm2cj8JZEA
 HPt9jNu3n9FCDHRazLTDgaSixN95t5WE29WMKszX1xlQrgAB2ez5yqTKROYa8jwB6WqDN76F8uX
 MBSv5tMPeV+yMkAnrnj/dM6+pdPL4TdF9xhD0NGGUxScdtjbYJuR76LTao19rjfDYlrrpBv4Dk7
 aYADJMIgcnYySXPZbHLor9tHX8+CUwkAk2HANuyTbfjpUCP7czJ7QRYm8ABd/KalVJP8dkVeXK0
 dSqZmMw==
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bdcf8bffccmr42331665e9.33.1797947751582; 
 Tue, 22 Dec 2026 05:55:51 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm292592165e9.3.2026.12.22.05.55.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:55:51 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH RESEND 0/2] drm/amd/display: Don't keep interrupts off during
 the DMUB wait
Date: Tue, 22 Dec 2026 14:55:47 +0100
Message-ID: <20261222135549.3284432-1-martin@mascha.me>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this is a resend. My first submission on 2026-12-15 carried the patches
as attachments, so they did not reach patchwork. Rebased onto
amd-staging-drm-next e7b61e848adb; no other changes.

On my laptop (Ryzen AI 7 PRO 350, Radeon 860M, DCN 3.5) the system
stalls for a few milliseconds at a time, reported in [1].

dm_execute_dmub_cmd_list() holds dmub_lock with spin_lock_irqsave for
the submit and for the whole wait until DMUB is idle. After an IPS exit
that wait took up to 6.9 ms (rtla timerlat), and the CPU served no
interrupts for that long.

Patch 2 keeps the submit under the lock, then polls with the lock taken
for one 1 us step at a time, and ends with the existing check under the
lock:

  before: [lock: submit + wait, up to ~7 ms]
  after:  [lock: submit] [lock: poll] [lock: poll] ... [lock: final check]

Every read of the inbox status still holds the lock, because it updates
ring state that other submitters share. Commands with
DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY keep the old behaviour; the stalls I
measured came from WAIT commands.

Patch 1 adds KUnit tests. wait_lets_irqs_in and wait_polls_under_lock
fail without patch 2. The others pass with and without it; they cover
the error paths patch 2 adds (failed submit, hardware failure while
polling). All amdgpu KUnit tests pass with the series, except three
amdgpu_dm_mst_types cases that fail on amd-staging-drm-next without it
as well.

A second site, vblank enable under vblank_time_lock, is fixed by
"drm/amd/display: Queue vblank control work to sleepable context",
already in amd-staging-drm-next. I carry it and the two commits around
it on 7.3.8 for testing, and would be glad to see them in stable.

With both I ran 7.3.8 from 2026-12-14 to 2026-12-18, through video
calls under load, hibernation, lock screen and display off, with
bpftrace on the DMUB paths: no call over 1 ms with interrupts off
anymore. It also lets me drop the amdgpu.dcdebugmask=0x1010 workaround,
and battery draw goes back below 10 W. The patches were written with an
AI assistant over several iterations; I reviewed and tested them, and I
am happy to test further versions.

[1] https://gitlab.freedesktop.org/drm/amd/-/issues/6282

Martin

Martin Schaaf (2):
  drm/amd/display: Test the DMUB wait
  drm/amd/display: Take dmub_lock per poll step in the DMUB wait

 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |  31 ++-
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 202 ++++++++++++++++++
 2 files changed, 228 insertions(+), 5 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.53.0

