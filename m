Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3E2606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=CmS6ypzw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1489310EA6B;
	Mon, 28 Dec 2026 08:25:41 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F10D10E907
 for <amd-gfx@lists.freedesktop.org>; Sat, 26 Dec 2026 23:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798328621; x=1798587821;
 bh=QcFmw7/8R9wa3flKymc/FfYvizPTMiRmbEIugNb3CZs=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=CmS6ypzwvpewmVYNwnf71emD7E2idrMIFlZGx7GsE+GI+m2oQyCDRIQDiRPuuwgPg
 +IH0lfB3v0Yga+V0TRi+HvM3TVoCVg3tqW2NYB9ILGBZVIc3jOeXiL76b5IEKxTUDU
 Ol8ECLeDVE+WtqV0LxmRv4DUxhBwo4Ug/LAS5jQLDVTHe7INn0jmrpF8QaQuq2uy/h
 ol2/EYa7KqeqQe73Gugjk7wr85jDV6iwxuFq0NATFFqkdoyAobIZRUted1VPGicife
 2BmGknm4WC8LpSjPGqR87OrAomrxeLj+X1JBNh4db3npHPmo3+LHfJ6LD7Nfrizzff
 3LVH76arOaSOQ==
Date: Sat, 26 Dec 2026 23:43:37 +0000
To: "zappel@simple-co.de" <zappel@simple-co.de>
From: Techlm77 <dominicy77@proton.me>
Cc: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "Felix.Kuehling@amd.com" <Felix.Kuehling@amd.com>,
 "alexander.deucher@amd.com" <alexander.deucher@amd.com>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>
Subject: Re: [PATCH 0/8] drm/amdkfd: keep queue storage until MES has retired
 the queue
Message-ID: <X66vb7kHop4er3o0dFta1rbIWGhQUDI7fsUfgkWprVDj5US4_sXAZK5XU8Z62Id2PBJuZqwwsnCpWTa28z3NhXcRqr_Q-gv1OZ_zp0D1hVg=@proton.me>
Feedback-ID: 226550198:user:proton
X-Pm-Message-ID: 369e6d6b72ac68748804f63ada7827ca21b28fcb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Armas,

On Fri, 4 Dec 2026 13:52:42 +0100, Armas Spann wrote:
> Failure paths reached during testing: sticky -EIO (6/8), reconciliation
> after restart (8/8), per-queue MES state tracking (3/8). Not reached:
> quarantine (4/8, 5/8), late completion polling (1/8), reaper (4/8).
> These require a REMOVE_QUEUE that MES does not answer within the
> timeout, which did not occur during the test runs.

I have a default-configuration reproducer that makes REMOVE_QUEUE and
SUSPEND fail on a single Radeon AI PRO R9700 (gfx 12.0.1), and I ran it
on this series. Those paths were not reached here either, for a
different reason: MES does answer, it rejects the commands. So the path
in 3/8 that fences MES off and lets the GPU reset take over is not
taken; the per-queue reset runs, fails, and the device is left wedged
without a GPU reset.

Setup:
- One R9700 (gfx 12.0.1), driving no display (the monitor is on the
  CPU's integrated GPU), Ryzen 7 7800X3D, MES firmware 0x97,
  linux-firmware 20261224.
- Two kernels from amd-staging-drm-next f0e06b8eb4bb: as it is, and with
  the eight patches (git am, no conflicts). Arch's 7.3.11 config through
  localmodconfig, no debug info. cwsr_enable and gpu_recovery at their
  defaults; amdgpu.ppfeaturemask=3D0xfff7ffff and
  lockup_timeout=3D30000,60000,10000,10000 on the command line.
- User space: PyTorch 2.11.0+rocm7.2 (HIP 7.2.26015), stock hipBLASLt.
- Reproducer: tools/hang_ab.py in
  https://github.com/Techlm77/gfx1201-hipblaslt-workaround, run as

  python3 hang_ab.py --case 9279 --rows 100 --expect MT128x128x32 \
      --allow-stock --evict copyonly --seconds 600

  A tight loop of small bf16 GEMMs on one compute queue while a second
  thread copies 4 MiB of pageable host memory to the GPU every 20 ms. At
  some point the GEMMs stop completing (GPU 100 % busy, no kernel
  message); the MES errors appear when the process is killed.

Results:
- f0e06b8eb4bb as it is: no hang in three 10-minute runs. On 7.3.11 the
  same script hung in 1 of 3 runs and on 7.3.9 in 3 of 3, so this may
  just be luck; the series does not touch that side.
- With the series: the first run hung after 2 min 49 s. Killed 60 s
  later, the log was:

  MES(0) rejected msg=3DREMOVE_QUEUE (opcode 3), status 0x8100030100000000
  MES(0) rejected msg=3DSUSPEND (opcode 6), status 0x8100060200000000
  failed to suspend all gangs
  reset compute queue (1:1:2)
  failed to wait on hqd deactivate
  queue id 0x1 at pasid 2828 is reset
   Process python pid 2828 thread python pid 2828
  Queues reset on process python tid 2828 thread python pid 2828
  [drm] device wedged, but no recovery needed

  The GPU stayed 100 % busy. A new process (one 2048x2048 matmul) never
  completed, and when it was killed after 60 s the same sequence
  repeated for its queue (pasid 3784), again "rejected". No GPU reset,
  no devcoredump, no quarantine message at the default log level. Only a
  reboot recovered the card.
- A read-only snapshot of the wedged card: GRBM_STATUS 0xa840782c (the
  same value as in every hang on 7.3.9 and 7.3.11), no active runlist in
  the kfd debugfs, and umr listed no active waves (without halting
  them). I can send the kfd hqd dump if it helps.

As far as I can tell: without 1/8 this case is logged as "failed to
respond". Another user ran the same script on stock 7.4.0 (RX 9070 XT)
and got "failed to respond to msg=3DREMOVE_QUEUE fence_wait_ret=3D531154
status=3D0x81000300_0", so MES answers with a failure status rather than
not answering. On that machine the card that drives a display went from
"failed to suspend all gangs" straight to a MODE1 reset and recovered;
the compute-only R9700 here never got that reset, on 7.3.11 or on these
two kernels.

So what this card is missing is an escalation to a GPU reset when the
per-queue reset cannot deactivate the HQD after a rejected REMOVE_QUEUE.
If you or anyone has a patch along those lines, I'm happy to run it on
this card with the same script. The full logs are in
https://github.com/ROCm/TheRock/issues/10783

This report was written with the help of an AI assistant (Claude); the
logs and numbers are from my own machine.

Thanks for the series,
Techlm77
