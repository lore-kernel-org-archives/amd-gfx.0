Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCD4606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gbMjfBvN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AB00112D8C;
	Thu, 17 Dec 2026 08:06:01 +0000 (UTC)
X-Greylist: delayed 2254 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 15:39:42 UTC
Received: from mail-05.mail-europe.com (mail-05.mail-europe.com [85.9.206.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E0D710E935
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797435569; x=1797694769;
 bh=EtV6djFPURZ62cKGXeuRvRSbWexzsJ4f2H9xUXUSLeA=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=gbMjfBvNbtLCwqgvv/T4oG1WUxM8cXf1duHcghwL2YoO2k4LPh1jtBFCL6h1Jqdc9
 OmV5gHf1ivKT2AkeMtS+RWDSU0XxC08kLxfqOKFUG5yO3VKBb9/u86nQUIy6RxLCz5
 /9/0WNOB8y7XQ6dsd4nY1t5j5DLU7kzFqWG5Qru4dv69iA9U3EBCqKYyJELemzyyFK
 72LOp7rrhSxIa50SPZs3lAa8NLBoJOXwWf8A1YtuhrYbOD7xi7oYkUq+v2qS8BskFi
 mGMIVDV/t5ciBCbVyo8bmzNg++zcTroED0PItf4l7y8f7A/SwQcjgfmls2pOjnSwo6
 jK+KF98DBAbTw==
Date: Wed, 16 Dec 2026 15:39:26 +0000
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
 linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>
Subject: [PATCH v2 1/3] drm/amd/display: Don't treat a failed IPS exit as
 complete
Message-ID: <20261216-dmub-bound-waits-v2-1-2dbea3e09f00@protonmail.com>
In-Reply-To: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: cc4a2ee6329a7b91ef82c61c414589d4ac72800d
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
dc_dmub_srv_exit_low_power_state() waits twice for DMCUB to report the
hardware as powered up, through dc_dmub_srv_is_hw_pwr_up(dc_dmub_srv,
true). If that fails it only hits ASSERT(0), and
dc_dmub_srv_apply_idle_power_optimizations() then clears idle_allowed as
if the exit had succeeded. Later hardware accesses skip the exit
sequence and touch DCN while it may still be powered down.

On ASICs that set debug.disable_timeout (DCN 3.5, 3.6, 4.2 and 4.2b)
the wait cannot fail today, because it retries until DMCUB answers. The
next patch bounds that wait, which makes this failure path reachable.

[How]
Return whether the hardware was reported as powered up. If it was not,
leave idle_allowed set so that the next hardware access runs the exit
sequence again. The existing comment already notes that the sequence is
safe to run more than once.

Nothing changes when DMCUB powers up normally.

Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c | 27 +++++++++++++++++++++---=
---
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/drm=
/amd/display/dc/dc_dmub_srv.c
index 220e3fc34..6ce01b1c6 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
@@ -1508,13 +1508,18 @@ static void dc_dmub_srv_notify_idle(const struct dc=
 *dc, bool allow_idle)
 =09=09dc_dmub_srv->needs_idle_wake =3D true;
 }
=20
-static void dc_dmub_srv_exit_low_power_state(const struct dc *dc)
+/*
+ * Returns false if DMCUB did not report the hardware as powered up, in wh=
ich
+ * case the caller must not consider idle exited.
+ */
+static bool dc_dmub_srv_exit_low_power_state(const struct dc *dc)
 {
 =09struct dc_dmub_srv *dc_dmub_srv;
 =09uint32_t rcg_exit_count =3D 0, ips1_exit_count =3D 0, ips2_exit_count =
=3D 0, ips1z8_exit_count =3D 0;
+=09bool powered_up =3D true;
=20
 =09if (!dc->ctx->dmub_srv || !dc->ctx->dmub_srv->dmub)
-=09=09return;
+=09=09return true;
=20
 =09dc_dmub_srv =3D dc->ctx->dmub_srv;
=20
@@ -1600,8 +1605,10 @@ static void dc_dmub_srv_exit_low_power_state(const s=
truct dc *dc)
 =09=09=09=09=09ips_fw->signals.bits.ips1_commit,
 =09=09=09=09=09ips_fw->signals.bits.ips2_commit);
=20
-=09=09=09=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true))
+=09=09=09=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true)) {
 =09=09=09=09=09ASSERT(0);
+=09=09=09=09=09powered_up =3D false;
+=09=09=09=09}
=20
 =09=09=09=09DC_LOG_IPS(
 =09=09=09=09=09"resync inbox1 (ips1_commit=3D%u ips2_commit=3D%u)",
@@ -1631,8 +1638,10 @@ static void dc_dmub_srv_exit_low_power_state(const s=
truct dc *dc)
 =09=09}
 =09}
=20
-=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true))
+=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true)) {
 =09=09ASSERT(0);
+=09=09powered_up =3D false;
+=09}
=20
 =09DC_LOG_IPS("%s exit (count rcg=3D%u ips1=3D%u ips2=3D%u ips1z8=3D%u)",
 =09=09__func__,
@@ -1640,6 +1649,8 @@ static void dc_dmub_srv_exit_low_power_state(const st=
ruct dc *dc)
 =09=09ips1_exit_count,
 =09=09ips2_exit_count,
 =09=09ips1z8_exit_count);
+
+=09return powered_up;
 }
=20
 void dc_dmub_srv_set_power_state(struct dc_dmub_srv *dc_dmub_srv, enum dc_=
acpi_cm_power_state power_state)
@@ -1737,17 +1748,21 @@ void dc_dmub_srv_apply_idle_power_optimizations(con=
st struct dc *dc, bool allow_
 =09if (!allow_idle) {
 =09=09dc_dmub_srv->idle_exit_counter +=3D 1;
=20
-=09=09dc_dmub_srv_exit_low_power_state(dc);
 =09=09/*
 =09=09 * Idle is considered fully exited only after the sequence above
 =09=09 * fully completes. If we have a race of two threads exiting
 =09=09 * at the same time then it's safe to perform the sequence
 =09=09 * twice as long as we're not re-entering.
 =09=09 *
+=09=09 * If DMCUB did not report the hardware as powered up, idle is
+=09=09 * left allowed so that the next hardware access runs the exit
+=09=09 * sequence again instead of assuming it succeeded.
+=09=09 *
 =09=09 * Infinite command submission is avoided by using the
 =09=09 * dm_execute_dmub_cmd submission instead of the "wake" helpers.
 =09=09 */
-=09=09dc_dmub_srv->idle_allowed =3D false;
+=09=09if (dc_dmub_srv_exit_low_power_state(dc))
+=09=09=09dc_dmub_srv->idle_allowed =3D false;
=20
 =09=09dc_dmub_srv->idle_exit_counter -=3D 1;
 =09=09if (dc_dmub_srv->idle_exit_counter < 0) {

--=20
2.56.1



