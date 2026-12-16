Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA5D606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CLy/PeLy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77635112D6C;
	Thu, 17 Dec 2026 08:05:59 +0000 (UTC)
X-Greylist: delayed 2268 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 15:39:53 UTC
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D95CF10E373;
 Wed, 16 Dec 2026 15:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797435581; x=1797694781;
 bh=h05+aGY12NHhCUKfMc2+lyBdjjYyeyXSQwT8z8UWvSg=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=CLy/PeLyjcl1PgIsgwFiRhwZO6r8QZ3tHhLWpKl1B98y+/CIJvSu19YlVFFegoCuE
 DK+YDsLd53RcPKdm/jL4D2rbw1wtoyx5fDGpxcOid1/gf8tC9Ow+kBtOhmKr7a/zFw
 psEf16LDUZ1Br0xOWivAKicmUR2EGIXpVp+x58uFhAkMO8htkffpMkL/9pg0AFGOaT
 Kwdnwe06fwa9syPBmsWp6zhMiop52DXgsJrD0LYeGsSwZ5FmgLC64APKRPKQhIYDZf
 WJDf35W9tfBFvo+ZEpkOE1raJDGlcAsBCXFxa0JQYeVLI232HO1L7CzSG6Y0lwrk2p
 830SqXRGMknCA==
Date: Wed, 16 Dec 2026 15:39:33 +0000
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
Subject: [PATCH v2 2/3] drm/amd/display: Bound DMUB waits when disable_timeout
 is set
Message-ID: <20261216-dmub-bound-waits-v2-2-2dbea3e09f00@protonmail.com>
In-Reply-To: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: 7a666cce46aa594b9a575977ad4aa1afc8780682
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
not accessible. The flag is now set by default for DCN 3.5, 3.6, 4.2 and
4.2b.

The retries have no upper bound. If DMCUB stops responding instead of
being slow, the loop never exits, and the error handling below each wait
(DC_ERROR(), dc_dmub_srv_log_timeouts(), dc_dmub_srv_handle_failure()) is
never reached. The affected waits are in dc_dmub_srv_wait_for_pending(),
dc_dmub_srv_reg_cmd_list_queue_execute(),
dc_dmub_srv_fb_cmd_list_queue_execute(), dc_dmub_srv_wait_for_idle() and
dc_dmub_srv_is_hw_pwr_up().

The original commit assumed that the waits only run at low interrupt
levels. That is not the case: dm_execute_dmub_cmd() and
dm_execute_dmub_cmd_list() hold dmub_lock with spin_lock_irqsave()
around the whole submission. On an ASUS ROG Zephyrus G14 (GA403, Radeon
880M, DCN 3.5) running 7.1 and 7.2 kernels, the system froze four times
in ten days:

 - dc_dmub_srv_wait_for_idle(), reached from dcn20_pipe_control_lock() ->
   dmub_hw_lock_mgr_cmd(), spun for at least 1228 seconds in state R
   while holding the DC lock. The hung task detector reported a
   backlight writer blocked behind that lock four times, always on the
   same kworker. No DMUB error was logged, because the loop never exited.

 - The same wait, reached from amdgpu_dm_crtc_vblank_control_worker() ->
   dmub_psr_enable(), triggered the NMI hard lockup detector. The stuck
   CPU stopped acknowledging TLB shootdown IPIs. Within 37 seconds, 27
   soft lockups were reported across 15 CPUs and the machine had to be
   power cycled.

Waiting forever does not avoid the hang that the original commit was
preventing. It turns a possible display hang into a certain hang of the
whole machine, and nothing is logged.

[How]
Keep retrying while DMCUB is busy, but within a time budget of 2 seconds,
which is four times the default per-call timeout
(DMUB_CMD_DEFAULT_MAX_WAIT_US, 500 ms). When the budget runs out, return
through the existing failure path.

Because the waits run with interrupts disabled, the budget is enforced
on the total time rather than per wait:

 - One deadline covers a whole call. dc_dmub_srv_cmd_run_list() shares
   it between queueing and waiting for completion, and the queue helpers
   share it across all commands in the list.

 - Every attempt is clamped to the time left before the deadline, so the
   last attempt does not run a full 500 ms past it.

 - After a budget has run out, later waits make a single attempt each,
   which is the behaviour of ASICs without disable_timeout, until DMCUB
   responds again. A CPU that was spinning on dmub_lock behind a dead
   DMCUB therefore waits at most one timeout instead of another full
   budget.

dc_dmub_srv_is_hw_pwr_up() had its own unbounded branch. It now uses the
same bounded retry and reports a failure through its existing DC_ERROR()
and false return value, which the previous patch makes the IPS exit path
handle.

Nothing changes when disable_timeout is clear. When DMCUB responds
normally, each wait exits on its first attempt as before.

This patch does not fix whatever makes DMCUB stop responding. It makes
that condition visible and survivable instead of fatal.

Fixes: 7c70e60fbf4b ("drm/amd/display: Disable DMCUB timeout for DCN35")
Cc: stable@vger.kernel.org
Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c | 168 ++++++++++++++++++++++-=
----
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h |   1 +
 2 files changed, 141 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/drm=
/amd/display/dc/dc_dmub_srv.c
index 6ce01b1c6..8f3326294 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
@@ -41,6 +41,65 @@
 #define DC_LOGGER CTX->logger
 #define GPINT_RETRY_NUM 20
=20
+/*
+ * With disable_timeout set, a DMUB wait that times out is retried instead=
 of
+ * failed: DMCUB can take longer than one wait to respond, and carrying on
+ * while it is still busy can race with IPS. The retries are bounded so th=
at a
+ * DMCUB that has stopped responding reaches the error handling below each
+ * wait instead of spinning forever.
+ *
+ * Command submission runs with dmub_lock held and interrupts disabled, so=
 the
+ * budget covers a whole submission rather than each wait, and every attem=
pt
+ * is clamped to what is left of it. Once a budget has run out, waits fall=
 back
+ * to a single attempt each, as on ASICs without disable_timeout, until DM=
CUB
+ * responds again. This keeps CPUs queued on dmub_lock behind a dead DMCUB=
 from
+ * each spending a full budget with interrupts disabled.
+ */
+#define DC_DMUB_RETRY_BUDGET_NS (2000ULL * 1000 * 1000)
+
+static unsigned long long dc_dmub_srv_retry_deadline(const struct dc_dmub_=
srv *dc_dmub_srv)
+{
+=09return dm_get_timestamp(dc_dmub_srv->ctx) + DC_DMUB_RETRY_BUDGET_NS;
+}
+
+static unsigned int dc_dmub_srv_wait_us(const struct dc_dmub_srv *dc_dmub_=
srv,
+=09=09=09=09=09unsigned int timeout_us,
+=09=09=09=09=09unsigned long long deadline_ns)
+{
+=09unsigned long long now_ns;
+=09u64 left_us;
+
+=09if (!dc_dmub_srv->disable_timeout || dc_dmub_srv->wait_budget_exhausted=
)
+=09=09return timeout_us;
+
+=09now_ns =3D dm_get_timestamp(dc_dmub_srv->ctx);
+=09if (now_ns >=3D deadline_ns)
+=09=09return 1;
+
+=09left_us =3D div_u64(deadline_ns - now_ns, 1000) + 1;
+
+=09return min_t(u64, timeout_us, left_us);
+}
+
+static bool dc_dmub_srv_should_retry(struct dc_dmub_srv *dc_dmub_srv,
+=09=09=09=09     enum dmub_status status,
+=09=09=09=09     unsigned long long deadline_ns)
+{
+=09if (status =3D=3D DMUB_STATUS_OK) {
+=09=09dc_dmub_srv->wait_budget_exhausted =3D false;
+=09=09return false;
+=09}
+
+=09if (!dc_dmub_srv->disable_timeout || dc_dmub_srv->wait_budget_exhausted=
)
+=09=09return false;
+
+=09if (dm_get_timestamp(dc_dmub_srv->ctx) < deadline_ns)
+=09=09return true;
+
+=09dc_dmub_srv->wait_budget_exhausted =3D true;
+=09return false;
+}
+
 static void dc_dmub_srv_construct(struct dc_dmub_srv *dc_srv, struct dc *d=
c,
 =09=09=09=09  struct dmub_srv *dmub)
 {
@@ -85,6 +144,8 @@ bool dc_dmub_srv_wait_for_pending(struct dc_dmub_srv *dc=
_dmub_srv)
 =09struct dmub_srv *dmub;
 =09struct dc_context *dc_ctx;
 =09enum dmub_status status;
+=09unsigned long long deadline_ns;
+=09unsigned int wait_us;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
 =09=09return false;
@@ -92,9 +153,12 @@ bool dc_dmub_srv_wait_for_pending(struct dc_dmub_srv *d=
c_dmub_srv)
 =09dc_ctx =3D dc_dmub_srv->ctx;
 =09dmub =3D dc_dmub_srv->dmub;
=20
+=09deadline_ns =3D dc_dmub_srv_retry_deadline(dc_dmub_srv);
 =09do {
-=09=09status =3D dmub_srv_wait_for_pending(dmub, DMUB_CMD_DEFAULT_MAX_WAIT=
_US);
-=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK);
+=09=09wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, DMUB_CMD_DEFAULT_MAX_WA=
IT_US,
+=09=09=09=09=09      deadline_ns);
+=09=09status =3D dmub_srv_wait_for_pending(dmub, wait_us);
+=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_ns));
=20
 =09if (status !=3D DMUB_STATUS_OK) {
 =09=09DC_ERROR("Error waiting for DMUB idle: status=3D%d\n", status);
@@ -147,11 +211,13 @@ void dc_dmub_srv_send_inbox0_cmd(struct dc_dmub_srv *=
dc_dmub_srv,
 static bool dc_dmub_srv_reg_cmd_list_queue_execute(struct dc_dmub_srv *dc_=
dmub_srv,
 =09=09unsigned int count,
 =09=09const union dmub_rb_cmd *cmd_list,
-=09=09unsigned int timeout_us)
+=09=09unsigned int timeout_us,
+=09=09unsigned long long deadline_ns)
 {
 =09struct dc_context *dc_ctx;
 =09struct dmub_srv *dmub;
 =09enum dmub_status status =3D DMUB_STATUS_OK;
+=09unsigned int wait_us;
 =09unsigned int i;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
@@ -163,8 +229,9 @@ static bool dc_dmub_srv_reg_cmd_list_queue_execute(stru=
ct dc_dmub_srv *dc_dmub_s
 =09for (i =3D 0 ; i < count; i++) {
 =09=09/* confirm no messages pending */
 =09=09do {
-=09=09=09status =3D dmub_srv_wait_for_idle(dmub, timeout_us);
-=09=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK)=
;
+=09=09=09wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, timeout_us, deadline=
_ns);
+=09=09=09status =3D dmub_srv_wait_for_idle(dmub, wait_us);
+=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_ns))=
;
=20
 =09=09/* queue command */
 =09=09if (status =3D=3D DMUB_STATUS_OK)
@@ -190,11 +257,13 @@ static bool dc_dmub_srv_reg_cmd_list_queue_execute(st=
ruct dc_dmub_srv *dc_dmub_s
 static bool dc_dmub_srv_fb_cmd_list_queue_execute(struct dc_dmub_srv *dc_d=
mub_srv,
 =09=09unsigned int count,
 =09=09const union dmub_rb_cmd *cmd_list,
-=09=09unsigned int timeout_us)
+=09=09unsigned int timeout_us,
+=09=09unsigned long long deadline_ns)
 {
 =09struct dc_context *dc_ctx;
 =09struct dmub_srv *dmub;
 =09enum dmub_status status;
+=09unsigned int wait_us;
 =09unsigned int i;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
@@ -219,8 +288,9 @@ static bool dc_dmub_srv_fb_cmd_list_queue_execute(struc=
t dc_dmub_srv *dc_dmub_sr
 =09=09=09=09return false;
=20
 =09=09=09do {
-=09=09=09=09=09status =3D dmub_srv_wait_for_inbox_free(dmub, timeout_us, c=
ount - i);
-=09=09=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_=
OK);
+=09=09=09=09wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, timeout_us, deadl=
ine_ns);
+=09=09=09=09status =3D dmub_srv_wait_for_inbox_free(dmub, wait_us, count -=
 i);
+=09=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_n=
s));
=20
 =09=09=09/* Requeue the command. */
 =09=09=09status =3D dmub_srv_fb_cmd_queue(dmub, &cmd_list[i]);
@@ -247,18 +317,21 @@ static bool dc_dmub_srv_fb_cmd_list_queue_execute(str=
uct dc_dmub_srv *dc_dmub_sr
 =09return true;
 }
=20
-bool dc_dmub_srv_cmd_list_queue_execute_timeout(struct dc_dmub_srv *dc_dmu=
b_srv,
+static bool dc_dmub_srv_cmd_list_queue_execute_deadline(struct dc_dmub_srv=
 *dc_dmub_srv,
 =09=09unsigned int count,
 =09=09const union dmub_rb_cmd *cmd_list,
-=09=09unsigned int timeout_us)
+=09=09unsigned int timeout_us,
+=09=09unsigned long long deadline_ns)
 {
 =09bool res =3D false;
=20
 =09if (dc_dmub_srv && dc_dmub_srv->dmub) {
 =09=09if (dc_dmub_srv->dmub->inbox_type =3D=3D DMUB_CMD_INTERFACE_REG) {
-=09=09=09res =3D dc_dmub_srv_reg_cmd_list_queue_execute(dc_dmub_srv, count=
, cmd_list, timeout_us);
+=09=09=09res =3D dc_dmub_srv_reg_cmd_list_queue_execute(dc_dmub_srv, count=
, cmd_list,
+=09=09=09=09=09=09=09=09     timeout_us, deadline_ns);
 =09=09} else {
-=09=09=09res =3D dc_dmub_srv_fb_cmd_list_queue_execute(dc_dmub_srv, count,=
 cmd_list, timeout_us);
+=09=09=09res =3D dc_dmub_srv_fb_cmd_list_queue_execute(dc_dmub_srv, count,=
 cmd_list,
+=09=09=09=09=09=09=09=09    timeout_us, deadline_ns);
 =09=09}
=20
 =09=09if (res)
@@ -268,6 +341,19 @@ bool dc_dmub_srv_cmd_list_queue_execute_timeout(struct=
 dc_dmub_srv *dc_dmub_srv,
 =09return res;
 }
=20
+bool dc_dmub_srv_cmd_list_queue_execute_timeout(struct dc_dmub_srv *dc_dmu=
b_srv,
+=09=09unsigned int count,
+=09=09const union dmub_rb_cmd *cmd_list,
+=09=09unsigned int timeout_us)
+{
+=09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
+=09=09return false;
+
+=09return dc_dmub_srv_cmd_list_queue_execute_deadline(dc_dmub_srv, count, =
cmd_list,
+=09=09=09=09=09=09=09   timeout_us,
+=09=09=09=09=09=09=09   dc_dmub_srv_retry_deadline(dc_dmub_srv));
+}
+
 bool dc_dmub_srv_cmd_list_queue_execute(struct dc_dmub_srv *dc_dmub_srv,
 =09=09unsigned int count,
 =09=09const union dmub_rb_cmd *cmd_list)
@@ -318,13 +404,15 @@ static void dc_dmub_srv_log_timeouts(struct dc_dmub_s=
rv *dc_dmub_srv,
 =09dc_dmub_srv_log_timeout(dc_dmub_srv, &dmub->debug.latest_timeout_info, =
cmd);
 }
=20
-bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_dmub_srv,
+static bool dc_dmub_srv_wait_for_idle_deadline(struct dc_dmub_srv *dc_dmub=
_srv,
 =09=09enum dm_dmub_wait_type wait_type,
 =09=09union dmub_rb_cmd *cmd_list,
-=09=09unsigned int timeout_us)
+=09=09unsigned int timeout_us,
+=09=09unsigned long long deadline_ns)
 {
 =09struct dmub_srv *dmub;
 =09enum dmub_status status;
+=09unsigned int wait_us;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
 =09=09return false;
@@ -334,8 +422,9 @@ bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_d=
mub_srv,
 =09// Wait for DMUB to process command
 =09if (wait_type !=3D DM_DMUB_WAIT_TYPE_NO_WAIT) {
 =09=09do {
-=09=09=09status =3D dmub_srv_wait_for_idle(dmub, timeout_us);
-=09=09} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK)=
;
+=09=09=09wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, timeout_us, deadline=
_ns);
+=09=09=09status =3D dmub_srv_wait_for_idle(dmub, wait_us);
+=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_ns))=
;
=20
 =09=09if (status !=3D DMUB_STATUS_OK) {
 =09=09=09DC_LOG_DEBUG("No reply for DMUB command: status=3D%d\n", status);
@@ -354,6 +443,18 @@ bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_=
dmub_srv,
 =09return true;
 }
=20
+bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_dmub_srv,
+=09=09enum dm_dmub_wait_type wait_type,
+=09=09union dmub_rb_cmd *cmd_list,
+=09=09unsigned int timeout_us)
+{
+=09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
+=09=09return false;
+
+=09return dc_dmub_srv_wait_for_idle_deadline(dc_dmub_srv, wait_type, cmd_l=
ist, timeout_us,
+=09=09=09=09=09=09  dc_dmub_srv_retry_deadline(dc_dmub_srv));
+}
+
 bool dc_dmub_srv_cmd_run(struct dc_dmub_srv *dc_dmub_srv, union dmub_rb_cm=
d *cmd, enum dm_dmub_wait_type wait_type)
 {
 =09return dc_dmub_srv_cmd_run_list(dc_dmub_srv, 1, cmd, wait_type);
@@ -361,10 +462,20 @@ bool dc_dmub_srv_cmd_run(struct dc_dmub_srv *dc_dmub_=
srv, union dmub_rb_cmd *cmd
=20
 bool dc_dmub_srv_cmd_run_list(struct dc_dmub_srv *dc_dmub_srv, unsigned in=
t count, union dmub_rb_cmd *cmd_list, enum dm_dmub_wait_type wait_type)
 {
-=09if (!dc_dmub_srv_cmd_list_queue_execute(dc_dmub_srv, count, cmd_list))
+=09unsigned long long deadline_ns;
+
+=09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
+=09=09return false;
+
+=09/* Queueing and completion share one budget: callers hold dmub_lock acr=
oss both. */
+=09deadline_ns =3D dc_dmub_srv_retry_deadline(dc_dmub_srv);
+
+=09if (!dc_dmub_srv_cmd_list_queue_execute_deadline(dc_dmub_srv, count, cm=
d_list,
+=09=09=09=09=09=09=09 DMUB_CMD_DEFAULT_MAX_WAIT_US, deadline_ns))
 =09=09return false;
=20
-=09return dc_dmub_srv_wait_for_idle(dc_dmub_srv, wait_type, cmd_list, DMUB=
_CMD_DEFAULT_MAX_WAIT_US);
+=09return dc_dmub_srv_wait_for_idle_deadline(dc_dmub_srv, wait_type, cmd_l=
ist,
+=09=09=09=09=09=09  DMUB_CMD_DEFAULT_MAX_WAIT_US, deadline_ns);
 }
=20
 bool dc_dmub_srv_optimized_init_done(struct dc_dmub_srv *dc_dmub_srv)
@@ -1351,6 +1462,8 @@ bool dc_dmub_srv_is_hw_pwr_up(struct dc_dmub_srv *dc_=
dmub_srv, bool wait)
 {
 =09struct dc_context *dc_ctx;
 =09enum dmub_status status;
+=09unsigned long long deadline_ns;
+=09unsigned int wait_us;
=20
 =09if (!dc_dmub_srv || !dc_dmub_srv->dmub)
 =09=09return true;
@@ -1358,16 +1471,15 @@ bool dc_dmub_srv_is_hw_pwr_up(struct dc_dmub_srv *d=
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
-=09=09=09status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 500000)=
;
-=09=09=09if (status !=3D DMUB_STATUS_OK) {
-=09=09=09=09DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n=
", status);
-=09=09=09=09return false;
-=09=09=09}
+=09=09deadline_ns =3D dc_dmub_srv_retry_deadline(dc_dmub_srv);
+=09=09do {
+=09=09=09wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, 500000, deadline_ns)=
;
+=09=09=09status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, wait_us=
);
+=09=09} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_ns))=
;
+
+=09=09if (status !=3D DMUB_STATUS_OK) {
+=09=09=09DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n", =
status);
+=09=09=09return false;
 =09=09}
 =09} else
 =09=09return dmub_srv_is_hw_pwr_up(dc_dmub_srv->dmub);
diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h b/drivers/gpu/drm=
/amd/display/dc/dc_dmub_srv.h
index 6c1e1b8f6..2b030e873 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
@@ -54,6 +54,7 @@ struct dc_dmub_srv {
 =09bool needs_idle_wake;
 =09bool cursor_offload_enabled;
 =09bool disable_timeout;
+=09bool wait_budget_exhausted;
 =09bool enable_dmu_recovery;
 };
=20

--=20
2.56.1



