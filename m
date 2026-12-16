Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68883606A32D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e05yEJ/j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6885C112D91;
	Thu, 17 Dec 2026 08:06:00 +0000 (UTC)
Received: from mail-106109.protonmail.ch (mail-106109.protonmail.ch
 [79.135.106.109])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4A2910E982
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797433317; x=1797692517;
 bh=P34mBN21DZ5j2EkpKVMBMtNZXu3ltx8C/8tcMsxuawI=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=e05yEJ/jUs0Px5L2ez4SQxYO/Fu6/Enj3lPGUrHHZgoYaOc4WRMLSQPVe7gfTAswE
 rc91neCUOKd7fvPV4fUej1w7BxW0jAJNL+ueIgvfZFSusiyAh0VSecgTCut1pndn6l
 ubXYyjt4obYqP1WJG8Iw7aQSRClG2jrmeGR9JAKjZXh5+PjnSn4NUkD/mah4H2I/HS
 o0S5OcT2T9JvEqoTl1iR4mb9GFVrdni34aFCsenaY8zVrHCZJM3SGyHSVE14oqihh9
 kxT93ObLNincP3IIhWUXRyVTlZtxQZlxDNzusdp1GDKWGmmAZOPv2Bn07UNC2aTnUn
 Yfp3em9MZhQ6A==
Date: Wed, 16 Dec 2026 15:01:48 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
From: Ali Burak Sert <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>,
 stable@vger.kernel.org, Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Subject: [PATCH 1/2] drm/amd/display: Bound DMUB waits when disable_timeout is
 set
Message-ID: <20261216-dmub-bound-waits-v1-1-535d96192bb2@protonmail.com>
In-Reply-To: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
References: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: 0e0fd11835882b3a971c3996963f692c184bcdc5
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

[Why]
Commit 7c70e60fbf4b ("drm/amd/display: Disable DMCUB timeout for DCN35")
made the DMUB waits in dc_dmub_srv.c retry until DMCUB answers, because
continuing after a timeout could race with IPS and touch DCN while it is
not accessible. The flag is now set for DCN 3.5, 3.6, 4.2 and 4.2b.

The retries have no upper bound. If DMCUB stops responding instead of
merely being slow, the loop never exits: the per-call timeout is never
honoured and the error handling below each loop (DC_ERROR(),
dc_dmub_srv_log_timeouts(), dc_dmub_srv_handle_failure()) is never
reached. The waits affected are the ones in
dc_dmub_srv_wait_for_pending(), dc_dmub_srv_reg_cmd_list_queue_execute(),
dc_dmub_srv_fb_cmd_list_queue_execute(), dc_dmub_srv_wait_for_idle() and
dc_dmub_srv_is_hw_pwr_up().

The original commit assumed the waits only run at low interrupt levels.
That is no longer true. On an ASUS ROG Zephyrus G14 (GA403, Ryzen AI 9
465, Radeon 880M, DCN 3.5) running 7.1 and 7.2 kernels, the full system
froze four times in ten days:

 - dc_dmub_srv_wait_for_idle(), reached from dcn20_pipe_control_lock() ->
   dmub_hw_lock_mgr_cmd(), spun for at least 1228 seconds in state R
   while holding the DC lock. The hung task detector reported a
   backlight writer blocked behind that lock four times, always on the
   same kworker. No DMUB error was logged, because the loop never exited.

 - The same wait, reached from amdgpu_dm_crtc_vblank_control_worker() ->
   dmub_psr_enable() with interrupts disabled, triggered the NMI hard
   lockup detector. The stuck CPU stopped acknowledging TLB shootdown
   IPIs. Within 37 seconds, 27 soft lockups were reported across 15 CPUs
   and the machine had to be power cycled.

Waiting forever does not avoid the hang the original commit was
preventing. It replaces a possible display hang with a certain hang of
the whole machine, and it hides the problem because nothing is logged.

[How]
Keep retrying while DMCUB is busy, but stop after a fixed time budget of
2 seconds. After that, return through the existing failure path.

The budget is measured in time, not in retries, because the call sites
pass different per-call timeouts (100 ms by default, 500 ms for the
hardware power-up wait, and caller-provided values through
dc_dmub_srv_cmd_list_queue_execute_timeout()). 2 seconds is 20 times the
default timeout, so the slow responses that the original commit was
written for are still waited out. It is also well below the 10 second
hard lockup threshold for the waits that run with interrupts disabled.

dc_dmub_srv_is_hw_pwr_up() had a separate unbounded branch. It now uses
the same bounded retry, and a failure is reported through its existing
DC_ERROR() and false return value.

When disable_timeout is not set, behaviour does not change. When DMCUB
responds normally, behaviour does not change either: each loop exits on
its first iteration.

This patch does not fix whatever causes DMCUB to stop responding. It
makes that condition visible and recoverable instead of fatal.

Fixes: 7c70e60fbf4b ("drm/amd/display: Disable DMCUB timeout for DCN35")
Cc: stable@vger.kernel.org
Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c | 59 +++++++++++++++++++++---=
----
 1 file changed, 45 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/drm=
/amd/display/dc/dc_dmub_srv.c
index 220e3fc34..254d105c7 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
@@ -41,6 +41,30 @@
 #define DC_LOGGER CTX->logger
 #define GPINT_RETRY_NUM 20
=20
+/*
+ * When disable_timeout is set, a DMUB wait that times out is retried inst=
ead
+ * of failing, because DMCUB can legitimately take longer than the per-cal=
l
+ * timeout and proceeding while it is still busy races with IPS. The retri=
es
+ * are bounded so that a DMCUB that has stopped responding is reported thr=
ough
+ * the existing error paths instead of spinning forever. The bound is far
+ * above any observed legitimate latency and well below the hard lockup
+ * threshold, since some of these waits run with interrupts disabled.
+ */
+#define DC_DMUB_RETRY_BUDGET_NS 2000000000ULL
+
+static bool dc_dmub_srv_should_retry(const struct dc_dmub_srv *dc_dmub_srv=
,
+=09=09=09=09     enum dmub_status status,
+=09=09=09=09     unsigned long long start_ns)
+{
+=09struct dc_context *ctx =3D dc_dmub_srv->ctx;
+
+=09if (!dc_dmub_srv->disable_timeout || status =3D=3D DMUB_STATUS_OK)
+=09=09return false;
+
+=09return dm_get_elapse_time_in_ns(ctx, dm_get_timestamp(ctx), start_ns) <
+=09       DC_DMUB_RETRY_BUDGET_NS;
+}
+
 static void dc_dmub_srv_construct(struct dc_dmub_srv *dc_srv, struct dc *d=
c,
 =09=09=09=09  struct dmub_srv *dmub)
 {
@@ -85,6 +109,7 @@ bool dc_dmub_srv_wait_for_pending(struct dc_dmub_srv *dc=
_dmub_srv)
 =09struct dmub_srv *dmub;
 =09struct dc_context *dc_ctx;
 =09enum dmub_status status;
+=09unsigned long long start_ns;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
 =09=09return false;
@@ -92,9 +117,10 @@ bool dc_dmub_srv_wait_for_pending(struct dc_dmub_srv *d=
c_dmub_srv)
 =09dc_ctx =3D dc_dmub_srv->ctx;
 =09dmub =3D dc_dmub_srv->dmub;
=20
+=09start_ns =3D dm_get_timestamp(dc_ctx);
 =09do {
 =09=09status =3D dmub_srv_wait_for_pending(dmub, DMUB_CMD_DEFAULT_MAX_WAIT=
_US);
-=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK);
+=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, start_ns));
=20
 =09if (status !=3D DMUB_STATUS_OK) {
 =09=09DC_ERROR("Error waiting for DMUB idle: status=3D%d\n", status);
@@ -152,6 +178,7 @@ static bool dc_dmub_srv_reg_cmd_list_queue_execute(stru=
ct dc_dmub_srv *dc_dmub_s
 =09struct dc_context *dc_ctx;
 =09struct dmub_srv *dmub;
 =09enum dmub_status status =3D DMUB_STATUS_OK;
+=09unsigned long long start_ns;
 =09unsigned int i;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
@@ -162,9 +189,10 @@ static bool dc_dmub_srv_reg_cmd_list_queue_execute(str=
uct dc_dmub_srv *dc_dmub_s
=20
 =09for (i =3D 0 ; i < count; i++) {
 =09=09/* confirm no messages pending */
+=09=09start_ns =3D dm_get_timestamp(dc_ctx);
 =09=09do {
 =09=09=09status =3D dmub_srv_wait_for_idle(dmub, timeout_us);
-=09=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK)=
;
+=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, start_ns));
=20
 =09=09/* queue command */
 =09=09if (status =3D=3D DMUB_STATUS_OK)
@@ -195,6 +223,7 @@ static bool dc_dmub_srv_fb_cmd_list_queue_execute(struc=
t dc_dmub_srv *dc_dmub_sr
 =09struct dc_context *dc_ctx;
 =09struct dmub_srv *dmub;
 =09enum dmub_status status;
+=09unsigned long long start_ns;
 =09unsigned int i;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
@@ -218,9 +247,10 @@ static bool dc_dmub_srv_fb_cmd_list_queue_execute(stru=
ct dc_dmub_srv *dc_dmub_sr
 =09=09=09if (status =3D=3D DMUB_STATUS_POWER_STATE_D3)
 =09=09=09=09return false;
=20
+=09=09=09start_ns =3D dm_get_timestamp(dc_ctx);
 =09=09=09do {
-=09=09=09=09=09status =3D dmub_srv_wait_for_inbox_free(dmub, timeout_us, c=
ount - i);
-=09=09=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_=
OK);
+=09=09=09=09status =3D dmub_srv_wait_for_inbox_free(dmub, timeout_us, coun=
t - i);
+=09=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, start_ns))=
;
=20
 =09=09=09/* Requeue the command. */
 =09=09=09status =3D dmub_srv_fb_cmd_queue(dmub, &cmd_list[i]);
@@ -325,6 +355,7 @@ bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_d=
mub_srv,
 {
 =09struct dmub_srv *dmub;
 =09enum dmub_status status;
+=09unsigned long long start_ns;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
 =09=09return false;
@@ -333,9 +364,10 @@ bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_=
dmub_srv,
=20
 =09// Wait for DMUB to process command
 =09if (wait_type !=3D DM_DMUB_WAIT_TYPE_NO_WAIT) {
+=09=09start_ns =3D dm_get_timestamp(dc_dmub_srv->ctx);
 =09=09do {
 =09=09=09status =3D dmub_srv_wait_for_idle(dmub, timeout_us);
-=09=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK)=
;
+=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, start_ns));
=20
 =09=09if (status !=3D DMUB_STATUS_OK) {
 =09=09=09DC_LOG_DEBUG("No reply for DMUB command: status=3D%d\n", status);
@@ -1351,6 +1383,7 @@ bool dc_dmub_srv_is_hw_pwr_up(struct dc_dmub_srv *dc_=
dmub_srv, bool wait)
 {
 =09struct dc_context *dc_ctx;
 =09enum dmub_status status;
+=09unsigned long long start_ns;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
 =09=09return true;
@@ -1358,16 +1391,14 @@ bool dc_dmub_srv_is_hw_pwr_up(struct dc_dmub_srv *d=
c_dmub_srv, bool wait)
 =09dc_ctx =3D dc_dmub_srv->ctx;
=20
 =09if (wait) {
-=09=09if (dc_dmub_srv->disable_timeout) {
-=09=09=09do {
-=09=09=09=09status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 5000=
00);
-=09=09=09} while (status !=3D DMUB_STATUS_OK);
-=09=09} else {
+=09=09start_ns =3D dm_get_timestamp(dc_ctx);
+=09=09do {
 =09=09=09status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 500000)=
;
-=09=09=09if (status !=3D DMUB_STATUS_OK) {
-=09=09=09=09DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n=
", status);
-=09=09=09=09return false;
-=09=09=09}
+=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, start_ns));
+
+=09=09if (status !=3D DMUB_STATUS_OK) {
+=09=09=09DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n", =
status);
+=09=09=09return false;
 =09=09}
 =09} else
 =09=09return dmub_srv_is_hw_pwr_up(dc_dmub_srv->dmub);

--=20
2.56.1



