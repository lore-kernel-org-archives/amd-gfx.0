Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639CA606A681
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:03 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21D5811347E;
	Fri, 18 Dec 2026 09:08:56 +0000 (UTC)
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch
 [109.224.244.108])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B88E010E099
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 20:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verwilst.be;
 s=protonmail3; t=1797539257; x=1797798457;
 bh=DlQ0DE8uiBKUHjCv0O8lHzjLOCsssCbjDsIu2+eSQiY=;
 h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=alGF3oLBzbTEepi0m4uYmd1MIEi+alMinXnrG1t/KdLJuUxAOiWEZh7zzHACPB0MM
 4C7kP+qJEcUq3k4mwDMY6SUTSwivfocLYXow33vg8omIyyVCjK4oUGKyg3OMlgDb73
 Fl9IQqs5M8pKqLDt+XVZ53rTH3z4QA0l1g8JZV24OJej0ni8jNAsbqxHGJr2LWnFDJ
 ngxozs7yNvmqLQ1xDTlq5SfazIn1pfSoARQGasb6yKBMqgY/hkGpqNsEiG6GLFdC17
 9xdDLHzuuKJVeCY307C7QyefTZJ14/DwWz145tFR+878nkOGOMStC3qAT2BMZMrSJk
 NLgcxq/kOqA8Q==
X-Pm-Submission-Id: 4jr2QY0VHRz2ScN8
From: Bart Verwilst <bart@verwilst.be>
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, Wayne.Lin@amd.com
Subject: [PATCH v4 0/2] drm/amd/display: fix GPU hang on SST<->MST switch of
 the same sink
Date: Thu, 17 Dec 2026 21:26:42 +0100
Message-ID: <20261217202644.10361-1-bart@verwilst.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Toggling Picture-by-Picture on a Samsung Odyssey Neo G9 57" switches
the sink between SST (PbP) and MST (fullscreen) on the same UHBR link. On
an RX 9070 XT (DCN 4.0.1) it hard-locked the machine every time: the
stale stream of the previous mode is torn down after the new mode's
stream is lit, and that teardown powers the sink down and turns the PHY
off under the new stream. Analysis and logs are in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5671

Patch 2 fixes the teardown. Patch 1 makes the MST payload release in
amdgpu_dm safe against releasing a payload twice or one that was never
added. The tested sequences hit both, and without patch 1 payload_count
underflows.

Tested on 7.3.5 with the equivalent code in link_dpms.c, with DP AUX
debug logging: PbP off and on, and DPMS sleep/wake in both modes,
including a wake where the first UHBR13.5 training fails with channel EQ
timeouts and the link recovers after re-detection. No hangs, the payloads
always start at slot 0, and the "kept up" path only triggers when the
other mode's stream is enabled. The same patches on 7.3.9 also switch
PbP both ways without issues.

Changes in v4:
- Rebased on amd-staging-drm-next. v3 2/2 no longer applied because
  link_dpms_impl_get_vpg() was added in front of link_set_dpms_off_v1().
  No functional changes.

Note: link_set_dpms_off_v2() (1ae4b364) reuses the v1 teardown steps
unchanged, so it will need the same check once enable_dpms_v2 is
turned on. Happy to send a follow-up for that when v2 is in use.

Changes in v3:
- 1/2: when there are no time slots to release, still drop the port
  malloc reference of a deleted payload and mark it unallocated, as
  drm_dp_remove_payload_part2() does. drm_dp_mst_destroy_state() skips
  deleted payloads, so skipping part2 entirely leaked the reference.
  The two teardowns this guards against run on different MST state
  copies, so each copy still drops its own reference exactly once.
- 1/2: add Fixes: tag.
- 2/2: unchanged.

Changes in v2 (thanks to the Sashiko review of v1):
- Detect a stale stream by checking the current state for an enabled
  stream of the other mode on the same link, instead of comparing the
  signal with link->type. link->type is temporarily SST during
  detection, so v1 also skipped the teardown during destructive link
  verification on an MST link and released the payload twice.
- Use link_set_dsc_on_stream() for the stale stream so the sink's
  DP_DSC_ENABLE is left alone.
- Skip deallocate_usb4_bandwidth() for the stale stream.
- Clear the stale stream encoder's VC rate and hblank settings when the
  link runs 128b/132b.
- New patch 1/2.

v3: https://lore.kernel.org/amd-gfx/20261126173156.13147-1-bart@verwilst.be/
v2: https://lore.kernel.org/amd-gfx/20261126110042.14612-1-bart@verwilst.be/
v1: https://lore.kernel.org/amd-gfx/20261125184208.36789-1-bart@verwilst.be/


Bart Verwilst (2):
  drm/amd/display: don't release an MST payload that holds no time slots
  drm/amd/display: don't tear down a shared link for a stale SST/MST
    stream

 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 31 +++++-
 .../drm/amd/display/dc/link/link_dpms_v1.c    | 96 +++++++++++++++++--
 2 files changed, 118 insertions(+), 9 deletions(-)

-- 
2.56.1

