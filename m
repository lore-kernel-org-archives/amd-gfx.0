Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7807606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bu9e0sCe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53C4110E3B5;
	Mon, 28 Dec 2026 08:45:11 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D18DB10E3B5
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 08:45:03 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so3103934f8f.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 00:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798447502; x=1799052302;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YtUCEPUUkl6IrgHHuN0RxX0eSfYqBno/yTWLMKzJcFg=;
 b=bu9e0sCeljh6fgDDTX3Q4Mj/duRq9C3EVR6yGhNvxUznZBF34gPnBCaIehGwyPSghx
 8khbips6gKoD+aXozjf6MYwkYiwAzXQtdrw4jHB6Tbb9a87dxX1Vx0GCU1hQPOsyoez+
 g7PcdOmq+BiOPO60IDFT/No6WYu3qFzoJSFHRsoPPB7jjHCh7LIE2TsGQpylCHj7JyTQ
 41SYiS1xk+rIVZ5ww+9kMarXcI+i21j57GUOu3HhaVb9hzuyfFF8NOcvDNmSdu9Vmi9g
 aIq946T68RVml3dfbgVir5jphTIcF1TP2zADrtz2+LjSxJYn2F97oKXHepuTYL+HEe44
 ZWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798447502; x=1799052302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YtUCEPUUkl6IrgHHuN0RxX0eSfYqBno/yTWLMKzJcFg=;
 b=EWanGj1FnujmO3o8EMoqsL67i4E4g8b6RS8Hh/fDAknGANSwiK/U3wrEVXz+vktTNz
 h169v6VYzMkttNgH5LyaYo5qKhGoSMXckDOv7y7IFDWjIh6A3ZHnway81DuQkZaZs9PM
 8BqW7JQd4y4u0XRiC6nfUzOPAnK0gLIgC3G2CqvrPLjjq+mJSRsTAod8RqNExHfWVDiN
 ODucpJ3OVhxhaxxjCuEQPltPMB9UE5K8XU428ozXpmpZT+8tTtqgIM6+XvHmZZl8Sahl
 9Aqwnqkq/02vmEPD+WyZj/nhnp3zf2YMYn62ENTFbCu/Vw2cYrCONVGj4BSIbcNDTiN/
 NUUw==
X-Gm-Message-State: AB4q+uFajLlApBYC9zgbW2WV/UeD3InSPUxtji9FKof7IDy4AItxBLlt
 x9LIgZy1O3uIdLfCof3vDMpzu4+n8FCRoAo/B1cLaTXxvE6TtIjz6wKCntTmcizneoVg2Cf8K+D
 JrMiILL0=
X-Gm-Gg: AZFdTZdY0tbO5nfUamNwJ3oIId7PLrp+5tEVoWMZMT9X6vUzO9I9X061FCu90g+3C1f
 SEC/cMoe6u+3eXGhIp4nrd8W9CkXV40IKZhZnrJ8YdtfYk8L49kuYIkbso+mu2YXTxOXSAFhY+y
 nFEqshKtf2WIuxX9CHDiW5QSB5tRNtncHI9ewAY3I7Fm87qvnAdT8sjnb0wgeGMuSqXnpV9snqD
 +Buvn0dLWnpDpuulkvmOpU7s8rV2OtByUEarSrQMlsHmAPNfH7s+BleMF9Q7IA2hnmeBsebSrs7
 NCy8aocHGmVEm1Toh3sFfkydglLaXYxopq7TXYDqXnZkIOY1cTDbXwQy2efM2zh9d5PFxPrdJea
 b7IsBr3PN6z+2yfefE29kmC7P2jYd2X5dzWd/PWVcth2zMGI6e/BoUUJwB1HMc8A73Rv4ixH3xI
 LZnNAIB+TW5s5E2x4lM2pUPQxE89KTZO2He1A+kZdXf3sUHAMg8IysYwLyjOGxW3b6FE2Qlpcgq
 NVW9buY9xVpnYeIbNKG9wDmTJhQwwgAKpPr4op7svgl4LkbyE7CwQFWTd2OE31KtiDxMc3rs3wT
 No4wv7+yPOZ2paNOLuEdcjblUOcxjulasSgffpNSZjnr0bNJuZwlyACXxeZtjg==
X-Received: by 2002:a05:6000:2c06:b0:4f1:4c5a:43f5 with SMTP id
 ffacd0b85a97d-4f14c5a4474mr20969170f8f.49.1798447501744; 
 Mon, 28 Dec 2026 00:45:01 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm57428313f8f.23.2026.12.28.00.45.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 00:45:01 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH v3 1/2] drm/amd/display: Take dmub_lock per poll step in the
 DMUB wait
Date: Mon, 28 Dec 2026 09:44:57 +0100
Message-ID: <085e4c25e363df18964c539d7392e139b665710f.1798447476.git.martin@mascha.me>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798447476.git.martin@mascha.me>
References: <cover.1798447476.git.martin@mascha.me>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

* The wait ends once DMCUB has reported as many commands as were
  submitted up to and including the caller's own, counted with the
  monotonic inbox1.num_submitted and num_reported. Commands queued
  before or after the caller's, and a wrap of the ring, neither end the
  wait early nor prolong it.
* A failed or timed out poll goes to the existing failure handling
  without a second full timeout. With disable_timeout the poll keeps
  going, as the old wait did.
* DMCUB may power-gate after a notify-idle command, and a caller still
  polling would then read a power-gated DMCUB_INBOX1_RPTR. Count the
  polling callers, and queue a notify-idle command only when none is
  left. If callers keep polling for a whole timeout, the notify-idle
  command is not queued.

DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY and the register inbox keep the old
path, where nobody can queue between the command and the read of its
reply.

Fixes: 3c108046e1d6 ("drm/amd/display: Add power module on Linux")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6282
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Martin Schaaf <martin@mascha.me>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  8 +++
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    | 72 +++++++++++++++++--
 2 files changed, 74 insertions(+), 6 deletions(-)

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
index 31dbbedf6c93..f3100f72272d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -1054,17 +1054,77 @@ EXPORT_IF_KUNIT(amdgpu_dm_process_dmub_set_config_sync);
 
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
 bool dm_execute_dmub_cmd_list(const struct dc_context *ctx, unsigned int count, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
 {
 	struct amdgpu_device *adev = ctx->driver_context;
+	struct dc_dmub_srv *dc_dmub_srv = ctx->dmub_srv;
+	enum dmub_status status;
+	struct dmub_srv *dmub;
+	u64 target;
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
+
+	if (wait_type != DM_DMUB_WAIT_TYPE_WAIT || !dc_dmub_srv || !dc_dmub_srv->dmub ||
+	    dc_dmub_srv->dmub->inbox_type != DMUB_CMD_INTERFACE_FB) {
+		ret = dc_dmub_srv_cmd_run_list(dc_dmub_srv, count, cmd, wait_type);
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		return ret;
+	}
+
+	dmub = dc_dmub_srv->dmub;
+	if (!dc_dmub_srv_cmd_list_queue_execute(dc_dmub_srv, count, cmd)) {
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		return false;
+	}
+	/* Counts commands, so it holds when others queue or the ring wraps meanwhile. */
+	target = dmub->inbox1.num_submitted;
+	adev->dm.dmub_waiters++;
+
+	/* Only the status read needs the lock, interrupts run between two reads. */
+	for (us = 0;; us++) {
+		status = dmub_srv_update_inbox_status(dmub);
+		done = status == DMUB_STATUS_OK && dmub->inbox1.num_reported >= target;
+		if (done || (!dc_dmub_srv->disable_timeout &&
+			     (status != DMUB_STATUS_OK || us >= DMUB_CMD_DEFAULT_MAX_WAIT_US)))
+			break;
+		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+		udelay(1);
+		spin_lock_irqsave(&adev->dm.dmub_lock, flags);
+	}
+	adev->dm.dmub_waiters--;
 
-	guard(spinlock_irqsave)(&adev->dm.dmub_lock);
-	return dc_dmub_srv_cmd_run_list(ctx->dmub_srv, count, cmd, wait_type);
+	/* Logs and handles the failure, unless DMCUB went idle meanwhile. */
+	ret = done || dc_dmub_srv_wait_for_idle(dc_dmub_srv, wait_type, cmd, 1);
+	spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
+	return ret;
 }
-- 
2.53.0

