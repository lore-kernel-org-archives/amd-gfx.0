Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A5D606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=garrettmesmer.com header.i=@garrettmesmer.com header.a=rsa-sha256 header.s=s755781 header.b=CZLgXJnE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0571E10FC2B;
	Tue, 15 Dec 2026 08:05:31 +0000 (UTC)
X-Greylist: delayed 86445 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 00:14:32 UTC
Received: from a3i379.smtp2go.com (a3i379.smtp2go.com [203.31.37.123])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7497E10EC1D
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 00:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=garrettmesmer.com; i=@garrettmesmer.com; q=dns/txt; s=s755781;
 t=1797207256; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=9JVFidZ06X4h+EnUU5JMWWdX3UorwUE7WNYjlkUd+qY=;
 b=CZLgXJnEhoWeriTKrv/aoXCaMPG1YisaFeipCMoylovdqyWqvYX77ihqsBtV/cmi5Vu2F
 lsCXEUQFuhT/HNuxgiSOi4kHx5nAI5sX4pDMxmE8tF1hmvwKzMaHaYPNl+z9mDXHe4IOdLd
 eLevMe3fmYMocacauUG8X4dCP1PsUIY/c3BP1+55QBEqHxcgE9pNBqDBVrYRkfJbLH9anOd
 fJNm2Qyz+a23PSbR5EtzsSwCY7z7Ijt/Z0H38dU3LU3vnVdoBzYy8PT02tD8romBF2QuSda
 WbdII3ybtYKMRTUSi4a5NUEjw93zNuDp6AXbBNwxHLNs/anSSOjbtYX36eQw==
Received: from [10.215.242.251] (helo=garrett-desktop..)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <dev@garrettmesmer.com>)
 id 1xcthF-4o5NDgrlwKu-tKAX; Mon, 14 Dec 2026 00:13:41 +0000
From: Garrett Mesmer <dev@garrettmesmer.com>
To: Richard Lane <richardlanedev@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Christian Koenig <christian.koenig@amd.com>
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs (S3 resume leaves the secondary tile unlatched)
Date: Sun, 13 Dec 2026 19:13:17 -0500
Message-ID: <20261214001317.461407-1-dev@garrettmesmer.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ae2a2e6d-51f0-459c-8597-32fa8b4c96e2@gmail.com>
References: <ae2a2e6d-51f0-459c-8597-32fa8b4c96e2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 755781m:755781aEzQDjJ:755781spEQWyBtaj
X-smtpcorp-track: 76Jf5mAsSzrC.wnMoCHoHLHqM.ImywOA2xAsW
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard and Alex,

First, I want to mention that I haven't tested this series directly. I
tested it on Ubuntu's 26.04 kernel (7.0.0-48) with the v5 patches applied
by hand. 2/3 needed fuzz in amdgpu_dm.c, amdgpu_dm_helpers.c and dc.h in
order to apply. I can't say how it behaves on mainline, so I am not sending
Tested-by tags. Patch 1/3 (gmc_v7/v8) is not exercised on this GPU at all.
I tested on an Apple iMac17,1 (27" 5K, late 2015, panel APPAE06, AMD
Pitcairn 1002:6819, DCE 6 / gmc_v6). I can rebuild and retest against a
mainline tree if that would help.

With that in mind, I found one problem on S3 resume and have a suggested
fix, included inline below.

What works:
- Boot: both tiles come up at 2560x2880, the EDIDs of eDP-1 and DP-1
  both carry the DisplayID Tiled Display Topology block, and DPCD 0x4F1
  reads 1 on both links.
- DPMS off/on (3 cycles): both tiles return, 0x4F1 stays 1.

What broke:
After S3 resume the panel comes back stretched: the TCON is back in
single-pipe mode and scales one tile across the whole panel:

  - DPCD 0x4F1 reads 0 on the root link and AUX on the secondary does
    not answer at all (-EIO on every access).
  - dmesg: 12x "dpcd_set_link_settings ... core_link_write_dpcd
    (DP_DOWNSPREAD_CTRL/DP_LANE_COUNT_SET/DP_LINK_BW_SET) failed" and
    "enabling link 1 failed: 15".
  - Reproduced 4 times out of 4 on the series as applied.

I traced drm_dp_dpcd_write()/drm_dp_dpcd_read() with kprobes
(offset, value, return code) across suspend and resume:

  suspend: the root goes to D3 (0x600=2) and the secondary's HPD drops.
          A detect (DETECT_REASON_HPD) re-latches via the
          link_detect_connection_type() function and the secondary trains.
          amdgpu_dm_apple_imac_unlatch() then writes 0x310, 0x10A and
          0x4F1 on both links; all writes succeed.
  resume:  dm_resume() detects both links and latches the root (0x4F1=1);
          the secondary answers and even trains. The resume path then
          powers both links down (0x600=2 on both), brings the root up
          and trains it, and enables the secondary stream next. From
          that point every access on the secondary returns -5 and there
          is no further 0x4F1 write.

So the TCON drops the secondary when the root goes to D3, which at
runtime is recovered by the HPD handler, but not before the stream is
re-enabled during resume. Writing 0x4F1=1 to the root by hand
(/dev/drm_dp_aux0) brought the secondary's AUX back immediately, and a
DPMS off/on afterwards restored both tiles.

To fix this, what I did was re-assert the latch on the root right before
enabling the secondary link. It only affects links that have
apple_imac_peer set.

diff --git a/drivers/gpu/drm/amd/display/dc/link/link_dpms.c b/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
--- a/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
@@ -2676,7 +2676,22 @@ static enum dc_status link_set_dpms_on_enable_link(
 	DC_LOGGER_INIT(pipe_ctx->stream->ctx->logger);
 	struct dc_stream_state *stream = pipe_ctx->stream;
 	struct dc_link *link = stream->link;
-	const enum dc_status status = enable_link(state, pipe_ctx);
+	enum dc_status status;
+
+	/*
+	 * Apple 2x1 tiled panels: the TCON drops the secondary tile when the
+	 * root link is powered down. At runtime the HPD handler re-latches it,
+	 * but that does not run before the stream is re-enabled during S3
+	 * resume, so re-assert the latch on the root before bringing the
+	 * secondary link up.
+	 */
+	if (link->apple_imac_peer) {
+		core_link_write_dpcd(link->apple_imac_peer, 0x4F1,
+				     &(const uint8_t){1}, 1);
+		usleep_range(5000, 10000);
+	}
+
+	status = enable_link(state, pipe_ctx);

 	if (status == DC_OK)
 		return DC_DPMS_SUCCESS;

5 consecutive S3 suspend/resume cycles and 3 DPMS off/on cycles, 0x4F1=1 on
both links after every one, the secondary answers, both tiles enabled at
2560x2880, and no link errors in the kernel log. The panel looked correct
after resume. The 5 ms is my estimate (the secondary answered about 4 ms
after a latch in the trace). I did not look for the minimum.

Some additional notes:
- The DCE 6 resource table uses dce100_validate_bandwidth(), so the
  change in 3/3 ran here without any problem I could see. I did not
  check its intended effect (MCLK downclocking at idle); amdgpu's SI
  power management does not expose pp_dpm_mclk.
- On this boot there are "workqueue: dm_irq_work_func [amdgpu] hogged
  CPU for >10000us" warnings (5 per boot) that the stock kernel did not
  show on three earlier boots. It may just be the extra DPCD traffic in
  the detect path; I have not investigated.
- At suspend, the link_detect_connection_type() function fires because the
  secondary's HPD drops when the root goes to D3, and the secondary
  then gets a full detect and link training while the system is
  suspending. It was harmless in my testing, but you may want to look
  at it.
- The tiled monitors aren't supported KDE Plasma (so they show as two
  independent monitors). Not a bug in the kernel but just noting it.
  linking a couple of upstream kwin bug reports and MRs for reference
  https://bugs.kde.org/show_bug.cgi?id=427545
  https://invent.kde.org/plasma/kwin/-/merge_requests/1174
  https://invent.kde.org/plasma/kwin/-/work_items/78

Just to disclose, I've used AI tooling to assit with patch porting and
speedup some of my processes. I've validated the display behaviour myself
by eye.

Happy to do any further testing.

Thanks,
Garrett
