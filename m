Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99637606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=E1RTiNud
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E37A6112D87;
	Thu, 17 Dec 2026 08:05:59 +0000 (UTC)
X-Greylist: delayed 2250 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 15:39:33 UTC
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch
 [79.135.106.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E690D10E935
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797435561; x=1797694761;
 bh=1YtpOE93FEIgktxrGJhaioSvAm3gPy2gmcINurisskQ=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=E1RTiNudnqtvIZTC1Fj4ixhipFcbCeB5fujMZCLnZ5kQRNKR3lZjUh9Qxfet6E74U
 5egDYSipYgbyZTULzHHZ4k17sudmbhbWX8mtC3Ulp7NAjl+/Z8uwUlTgorAayabtkb
 W5mOrLHwMBZJ9dQ7IGHsXnd0BRVVO3xx3PYQNNCrRx54wCsmAmVC+5LeLjnxIg8HzM
 3QT1QQVWO8MbP79I1m5ydzQy/kjDaCu7z6aQa5thW+FL4kIBswepKVQ27ZXbsoVlz6
 V27O5TZnf7AWn1h30+r1dF1ylSgRpnhHMGVCziBUGEkCxRm8MdmHmCFiYxP9wfufBh
 /lWjSKc5JpixQ==
Date: Wed, 16 Dec 2026 15:39:17 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Zaeem Mohamed <zaeem.mohamed@amd.com>, Ovidiu Bunea <ovidiu.bunea@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Duncan Ma <duncan.ma@amd.com>, Alex Hung <alex.hung@amd.com>,
 Charlene Liu <charlene.liu@amd.com>, Roman Li <Roman.Li@amd.com>
From: Ali Burak Sert <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 0/3] drm/amd/display: Bound the waits that disable_timeout
 makes infinite
Message-ID: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: b7f1822be5aa2359874e7ae6486fd19066e0c25a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On DCN 3.5, 3.6, 4.2 and 4.2b, debug.disable_timeout is set by default.
With that flag set, the DMUB waits in dc_dmub_srv.c and the SMU response
waits in dcn35_smu.c and dcn42_smu.c retry with no upper limit. If the
firmware never answers, the driver spins forever, often with dmub_lock
held and interrupts disabled. The timeout and error handling written for
that case are never reached.

I hit this on an ASUS ROG Zephyrus G14 (Radeon 880M, DCN 3.5): the
machine froze completely four times in ten days. One trace shows
dc_dmub_srv_wait_for_idle() spinning for over 20 minutes while holding
the DC lock. Another shows the same wait triggering the NMI hard lockup
detector, followed by soft lockups on every CPU. Details are in patch 2.

The series keeps the intent of 7c70e60fbf4b ("drm/amd/display: Disable
DMCUB timeout for DCN35"): a slow DMCUB is still waited for instead of
the driver carrying on while IPS may be active. It only adds an upper
bound, so that firmware that has stopped responding is logged and handled
instead of taking the whole system down.

 - Patch 1 makes the IPS exit path stop treating a failed power-up wait
   as success. On its own this changes nothing, because the wait cannot
   fail yet.
 - Patch 2 bounds the DMUB waits with a 2 second budget per submission.
 - Patch 3 bounds the dcn35/dcn42 SMU waits the same way as dcn31 and
   its derivatives.

Changes in v2:
 - Patch 2: the budget is now shared across a whole submission
   (queueing and completion in dc_dmub_srv_cmd_run_list(), and all
   commands in a list) instead of starting again for every wait. Each
   attempt is clamped to the time left. After a budget has run out,
   waits make a single attempt until DMCUB responds again, so CPUs
   queued on dmub_lock do not each spend another full budget with
   interrupts disabled.
 - Patch 2: corrected the commit message. The default per-call timeout
   is 500 ms, not 100 ms, so 2 seconds is four times the default.
 - New patch 1: dc_dmub_srv_is_hw_pwr_up() can now fail, and the IPS
   exit path previously ignored that and cleared idle_allowed anyway.
 - Patch 3: v1 only removed the counter cancellation, which would still
   have left a 20 second udelay() loop per wait. The waits now use the
   same 200000-retry (about 2 second) bound as dcn31, dcn314, dcn315 and
   dcn316. Corrected the commit message, which wrongly said these
   already used the same bound. Added the missing Fixes: tag for dcn42.
 - Thanks to the Sashiko review for pointing these out.

Not addressed here: Sashiko also found that IS_SMU_TIMEOUT() in
dcn42_smu.c checks for 0x0 while the dcn42 wait returns 0xFC on timeout,
and that the send_msg functions return the stale argument register after
a post-send timeout. Those bugs are not caused by disable_timeout. I can
send separate fixes if wanted.

Testing:
 - Each patch builds on its own against amd-staging-drm-next
   (e7b61e848) with clang and W=3D1, with no new warnings.
   checkpatch --strict reports only four alignment checks on function
   signatures that follow the existing style of dc_dmub_srv.c.
 - An earlier version of this approach, backported to 7.2, has been in
   daily use on the affected laptop since September 2026, with no
   freezes since.
 - The DMUB hang itself has not recurred since then, so the new error
   paths have not yet run on real hardware. When DMCUB responds, each
   wait exits on its first attempt as before.

v1: https://lore.kernel.org/all/20261216-dmub-bound-waits-v1-0-535d96192bb2=
@protonmail.com/

Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
Ali Burak Sert (3):
      drm/amd/display: Don't treat a failed IPS exit as complete
      drm/amd/display: Bound DMUB waits when disable_timeout is set
      drm/amd/display: Bound the DCN 3.5 and 4.2 SMU response waits

 .../drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c   |   9 +-
 .../drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c   |   9 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c       | 195 +++++++++++++++++=
----
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h       |   1 +
 4 files changed, 168 insertions(+), 46 deletions(-)
---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261216-dmub-bound-waits-b0ca7be5270b

Best regards,
-- =20
Ali Burak Sert <lckt0@protonmail.com>



