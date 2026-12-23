Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B952C606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NB+y/QBz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 484C510F1E5;
	Fri, 25 Dec 2026 09:34:12 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF1C710E06B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 14:57:18 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so1454323f8f.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798037837; x=1798642637;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gGVPTqNLOS97SGFm0OiCloM4r8OivpBZsRRKFx2NjNk=;
 b=NB+y/QBz2o9p6rs5Xu2Gkz+oQgKaxJETxCBv2gOGtMkrgCKEHbEe67j59CTHqXhEJe
 /0gadreCkzU47G2VpDR3IIVBPkByiRKfbPOlzd54OvDFEBFgeXI8rH18qqpD7Y2frX4M
 OZvmlfLHszW2jtjJCci+Px+N9S9ad6nJzUqMm4wmPZ5rWP3b9wJ6KYgdERRnnsUgKZ3Z
 RLgD522I2xRZpm82vJJRRJOYEd9KTL0Jptc7+BRcP3QldUzks1ZB8kApIuf11CXCqbWU
 azgVFIDrxa/dQB3qc0Cc1EsKQ2J5E7BsFX8sIJbtsAdDg326n9KGWoWWZ4aRj2uGx4IC
 XLMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037837; x=1798642637;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gGVPTqNLOS97SGFm0OiCloM4r8OivpBZsRRKFx2NjNk=;
 b=pRJCwRArKUg1wDvIPejl3LkfJFpZhci9nr+X/hb/p6rjdFbtY38q5lRwf4GKr+Be3O
 UGs7Q2HF2Bn+XCNOoUThYEQCsbVe7uWaJNb4Nzc0pZC7fXAZmu+t31zk6cFLm0ZpXUy2
 HC8Xzrc4JonGakjM5UhtVIvQl3Eu1QyEvJ/AYvghV7VyEcohqdGmrhZqWE64do2qi1j9
 VvNSOHLSWx+BRT+/BI2jLgTMyDGwHpt60+aBqGagl6I2qMwxvNFYnh7qOg0Wo3tgTi5v
 jciHPzR2X4cx+7X0NSF1X9/XG4OgpZS5W15pXis2uB+NMH2GuRtQXhEsLZTgUfO8btQI
 Xlyw==
X-Gm-Message-State: AB4q+uGUCoCbIlA/8DZKrQiBJskvNtqqu1VYiGFrXeNtdZt+Bjo9GU0l
 jWFuw1qSwGnu+37XzVbdkbpi2ohO23hN4v0sFF1dJxQaxjSZGHosVEcaYE6aEzKp6k431H/uT7H
 l1KkwtH8=
X-Gm-Gg: AZFdTZec+8HqbdaOsx7RD47IJj7bdjcV9gdRkjb77iGQAVPjvwS0REP0Is9rxW9ITmA
 FhWux55jcDx/acRcWRO4uXMi9m1xhHLTXaIr4La7MSR51T2PZ8/ITxhR/Ije8R3GY6PgDc/Gri7
 mkSGSJHMkFmYu85T0+Bg2qgnMQYV7fsQbEovCootPyD14qRlpG3Dm/HwNHLnoSyiB2pyhbz/iJx
 8gEAv4aORly039uhycoUvelbsu2RJjGfDrQTa8clLhr+0E5olgZJ9V3GyQIZRR25+z0W8+bnWjA
 QyecUZOZtb/y8uYauCIkYMhp82qpMyo6myxp++64LS8y6ubJqhxoIjIAPPY4tCDYmc5w2VcaNlF
 h3HDJC/W/+PjP/sMT+OyhEh+w4RT02iuT+b1XCYpwPtEugYaoFeXsn9ruRJAanrVMFYD6f19EjN
 Pp4yFSSBdDQRjUQkcBVaeuN1lADQFGGXy+U6R5dZSvHl2V2ofUpoCgtAYac1iOQdEs5MoRF2JhA
 NGD9bIRxnIQicMg3p+/G0cpinRY52QSQoeQuWUTUMUjVqLzVhsUAEFX0Lz6k8nFRKgjYOysjxgd
 wdpdZ0bblYGu98OhatvRKmASyo18+6fRxBOjL8bRR8zsCKyJ+G4=
X-Received: by 2002:a05:6000:2003:b0:4ef:e992:1baf with SMTP id
 ffacd0b85a97d-4f00dc002dbmr11210522f8f.30.1798037837209; 
 Wed, 23 Dec 2026 06:57:17 -0800 (PST)
Received: from kif.hq.sprd.net ([145.253.240.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm4926683f8f.35.2026.12.23.06.57.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:57:16 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH v2 1/2] drm/amd/display: Take dmub_lock per poll step in the
 DMUB wait
Date: Wed, 23 Dec 2026 15:57:13 +0100
Message-ID: <09d8981f4255575a50fea4604f90114c967b0ba9.1798037621.git.martin@mascha.me>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798037621.git.martin@mascha.me>
References: <cover.1798037621.git.martin@mascha.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dm_execute_dmub_cmd_list() holds dmub_lock with interrupts disabled for
the whole wait for DMUB to go idle. On DCN 3.5 that wait takes several
milliseconds after an IPS exit (6.9 ms measured with rtla timerlat), so
the CPU runs that long with interrupts off.

For DM_DMUB_WAIT_TYPE_WAIT on the inbox1 ring, queue the commands under
the lock as before, then poll for them with the lock held only for each
status read, and wait the 1 us between two reads outside of it:

* The wait ends once DMCUB has read the caller's own ring entries, not
  once the whole ring is empty, so commands that others queue meanwhile
  neither prolong the wait nor fail it.
* A failed or timed out poll goes to the existing failure handling
  without a second full timeout. With disable_timeout the poll keeps
  going, as the old wait did.
* DMCUB may power-gate after a notify-idle command, and a caller still
  polling would then read a power-gated DMCUB_INBOX1_RPTR. Count the
  polling callers, and queue a notify-idle command only when none is
  left. If callers keep polling for a whole timeout, the notify-idle
  command fails and DMCUB stays awake.

DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY and the register inbox keep the old
path, where nobody can queue between the command and the read of its
reply.

Fixes: 3c108046e1d6 ("drm/amd/display: Add power module on Linux")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6282
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Martin Schaaf <martin@mascha.me>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  8 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    | 80 +++++++++++++++++--
 2 files changed, 82 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc45a..21db2a19f8f3 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -520,6 +520,14 @@ struct amdgpu_display_manager {
 	 */
 	spinlock_t dmub_lock;
 
+	/**
+	 * @dmub_waiters:
+	 *
+	 * Callers polling DMUB for their command with dmub_lock released between
+	 * polls. Protected by dmub_lock.
+	 */
+	unsigned int dmub_waiters;
+
 	/**
 	 * @audio_lock:
 	 *
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
index 31dbbedf6c93..ffd658dbe62f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -1054,17 +1054,85 @@ EXPORT_IF_KUNIT(amdgpu_dm_process_dmub_set_config_sync);
 
 bool dm_execute_dmub_cmd(const struct dc_context *ctx, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
 {
-	struct amdgpu_device *adev = ctx->driver_context;
-
-	guard(spinlock_irqsave)(&adev->dm.dmub_lock);
-	return dc_dmub_srv_cmd_run(ctx->dmub_srv, cmd, wait_type);
+	return dm_execute_dmub_cmd_list(ctx, 1, cmd, wait_type);
 }
 EXPORT_IF_KUNIT(dm_execute_dmub_cmd);
 
+/* DMCUB may power-gate once it has taken one of these commands. */
+static bool dm_dmub_cmd_allows_idle(const union dmub_rb_cmd *cmd, unsigned int count)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++)
+		if (cmd[i].cmd_common.header.type == DMUB_CMD__IDLE_OPT &&
+		    cmd[i].cmd_common.header.sub_type == DMUB_CMD__IDLE_OPT_DCN_NOTIFY_IDLE &&
+		    cmd[i].idle_opt_notify_idle.cntl_data.driver_idle)
+			return true;
+
+	return false;
+}
+
+/* Whether DMCUB has yet to read the ring entries from start up to end. */
+static bool dm_dmub_cmds_pending(const struct dmub_rb *rb, u32 start, u32 end)
+{
+	return (rb->rptr + rb->capacity - start) % rb->capacity <
+	       (end + rb->capacity - start) % rb->capacity;
+}
+
 bool dm_execute_dmub_cmd_list(const struct dc_context *ctx, unsigned int count, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
 {
 	struct amdgpu_device *adev = ctx->driver_context;
+	struct dc_dmub_srv *dc_dmub_srv = ctx->dmub_srv;
+	enum dmub_status status;
+	struct dmub_srv *dmub;
+	u32 start, end;
+	unsigned long flags;
+	unsigned int us;
+	bool done, ret;
+
+	spin_lock_irqsave(&adev->dm.dmub_lock, flags);
+
+	/* A waiter must not read DMCUB registers after DMCUB power-gated. */
+	for (us = 0; adev->dm.dmub_waiters && dm_dmub_cmd_allows_idle(cmd, count); us++) {
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		if (us == DMUB_CMD_DEFAULT_MAX_WAIT_US)
+			return false;
+		udelay(1);
+		spin_lock_irqsave(&adev->dm.dmub_lock, flags);
+	}
 
-	guard(spinlock_irqsave)(&adev->dm.dmub_lock);
-	return dc_dmub_srv_cmd_run_list(ctx->dmub_srv, count, cmd, wait_type);
+	if (wait_type != DM_DMUB_WAIT_TYPE_WAIT || !dc_dmub_srv || !dc_dmub_srv->dmub ||
+	    dc_dmub_srv->dmub->inbox_type != DMUB_CMD_INTERFACE_FB) {
+		ret = dc_dmub_srv_cmd_run_list(dc_dmub_srv, count, cmd, wait_type);
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		return ret;
+	}
+
+	dmub = dc_dmub_srv->dmub;
+	start = dmub->inbox1.rb.wrpt;
+	if (!dc_dmub_srv_cmd_list_queue_execute(dc_dmub_srv, count, cmd)) {
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		return false;
+	}
+	end = dmub->inbox1.rb.wrpt;
+	adev->dm.dmub_waiters++;
+
+	/* Only the status read needs the lock, interrupts run between two reads. */
+	for (us = 0;; us++) {
+		status = dmub_srv_update_inbox_status(dmub);
+		done = status == DMUB_STATUS_OK &&
+		       !dm_dmub_cmds_pending(&dmub->inbox1.rb, start, end);
+		if (done || (!dc_dmub_srv->disable_timeout &&
+			     (status != DMUB_STATUS_OK || us >= DMUB_CMD_DEFAULT_MAX_WAIT_US)))
+			break;
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		udelay(1);
+		spin_lock_irqsave(&adev->dm.dmub_lock, flags);
+	}
+	adev->dm.dmub_waiters--;
+
+	/* Logs and handles the failure, unless DMCUB went idle meanwhile. */
+	ret = done || dc_dmub_srv_wait_for_idle(dc_dmub_srv, wait_type, cmd, 1);
+	spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+	return ret;
 }
-- 
2.53.0

