Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93AC606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tQyHTpxk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C3AE10EA34;
	Mon, 28 Dec 2026 08:45:14 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72A4410E9BD
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 08:45:04 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so29834855e9.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 00:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798447502; x=1799052302;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7pdnkTtOhyz7wfmbGQBvV5BKV+fx4Gs5gJyqIwc4aRI=;
 b=tQyHTpxkcVu3mroHOEvgy9mC+xHuU946eSztmO607aFQcyJExbhNA43Tndtp7ZQmJD
 JgOa4uW3lVHNU77UqmhjMJZY+qtG4YrSuXJm+L8UDlE5Mn1Jr8SyQxbZjEAm5omkFyC9
 PE6+5Lb1f27I9K2uABW49DhdO0pWJ7qOq4E0k38/rn4cgXQLNaxBQ6QD4zR8++NYaZCt
 TgZt5GlXS0mIRR54J3Aj1Q4WrxhvgsegWxYVU2+zg/eXJ1NKdHt3JLVH8pCaPnGGQxPn
 iZR3soDlpipD+ekHP0baWpGRBaV1EKPxt0NrnBMHn94Je2q0tJvwdBLs8O26Z7Fl5nkh
 HdTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798447502; x=1799052302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7pdnkTtOhyz7wfmbGQBvV5BKV+fx4Gs5gJyqIwc4aRI=;
 b=os25UewOYHduRqCmjzKJGtgUXIvuS8rUNyYvdiEMgToBJJrS+SYIQZ1HQYWkUPcKlH
 2ZHDGdAJrzJTQqA3f90hh++UaivXQMco/NWzyfNM95KfpPqwYz2gMqbRJhnk4wDWzeOq
 tzU1aDKM/dsdkTNQRBPiKEuytjacnYMzg0WjXQNYnZdavVdfqszQWy4yID6WKmoCbZ7P
 QGMod5tqqHDYTEEqZtmYzEJLpl8SZbd7h5mkFj+1u/n+y7TSrCKQr2Uwt0C45OKkCwGr
 lI7HqhWMSWOk7SFNCsnMcIno0KB0RxSTMygoHJJJD/8cK2MhzA37CYTF3Rtddb/svu/t
 b5kg==
X-Gm-Message-State: AB4q+uHAJa01KEm1LagGFzorHyBXsY1et4eFhfsqDwW3jJ2gSoTlPEIz
 Rw4PucH8c1XFuEljqDH7F+4fsbtQdZ7SSq/KOGsH7dLh0rODGQvGBKN3LfCSZtA0ogA9qc+vulR
 0/KB9Fl4=
X-Gm-Gg: AZFdTZf6/dVbJoWTUO3T4wMJ6zCw4wvLdGn/pzfQjliJb88aQJCLuZ7RlFcW5WlH0QC
 WHn2xpamh9IBgxSRjhb4TEzfOD0HkcKGrKhR08ZQ1MY/6xGzsKNy2hJAaFSGmt4G3zK3AR5Rzle
 GIQJjvF1sxuDlc4XppTVIlp6EFHJwz7bQc5QXoDtHzCx/xhqjBCfrOJKQnPybizbLNxg16Cbgj9
 3zrvSBIXVzMUgjH/JTItdBbwyYs9D4pQ34cAw+OTJx7qytIa1rFdcF5UhTCb/xloEffNeLe2O2W
 aPKEScdyo/0VmwBXrCxQjS9Ar8EO+LvSHeqiqmaCfgmPIlC/zyf94rdfH+w/L0mTws8QvhiZ+/3
 y3QFB5OzF7oB2InLCIDdm8vsw4ees2jKVtVBfzqgE1vSn78sLsBAEt43rgG034gbIULyDxRICaS
 1/B32o6QemDfoPPcX+lRh/KRMurcUAyv8folqXbSu8V5MFhN9uusLySkuY01TSrcgp9nA/vOWno
 qGDk6Wj8DmF7smP0vp/b9tROINs8Jt80g0SNCnpkM15zh4iyMcldlwQTSOW4E/l2LG5slFtDaD6
 yBzDTeyGcuKnUE+89/bj7/rvgsqa4ALm1uStz9qks0KqXbLE8Is0r9RWGi6V
X-Received: by 2002:a05:600c:4caa:b0:4bd:b4e9:adb3 with SMTP id
 5b1f17b1804b1-4bdccf7088bmr191681555e9.19.1798447502395; 
 Mon, 28 Dec 2026 00:45:02 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm57428313f8f.23.2026.12.28.00.45.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 00:45:02 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH v3 2/2] drm/amd/display: Test the DMUB wait
Date: Mon, 28 Dec 2026 09:44:58 +0100
Message-ID: <60c70986738ffd3681babdded770e824caa1b56b.1798447476.git.martin@mascha.me>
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

Add KUnit cases for the wait in dm_execute_dmub_cmd_list() against a fake
DMUB:

* every read of the inbox read pointer holds dmub_lock, since it updates
  ring state that other submitters share; a plain wait, a wait that times
  out and a wait with reply never read it unlocked
* an interrupt raised during one poll runs before DMUB goes idle
  (wait_lets_irqs_in); the wait is long enough for a timer tick to run
  the interrupt where irq_work has no self-interrupt, and the case is
  skipped with PREEMPT_RT, where dmub_lock leaves interrupts on
* the wait ends with the caller's own command, also when another command
  is queued while the lock is free (wait_own_command)
* the wait does not end early when an earlier command is still unread
  (wait_prior_pending)
* a timeout costs one wait budget and is recorded (wait_timeout)
* a notify-idle command is not queued while another caller polls
  (allow_idle_waits)
* a command that cannot be submitted is not waited for and records no
  timeout
* a hardware failure seen while polling ends the wait at once
* a reply is copied back into the command

wait_lets_irqs_in, wait_own_command, wait_prior_pending, wait_timeout and
allow_idle_waits each fail when the matching part of the previous patch
is reverted.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Martin Schaaf <martin@mascha.me>
---
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 300 ++++++++++++++++++
 1 file changed, 300 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
index b2b4bb6df0a0..3dbf6b9c4292 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
@@ -7,6 +7,7 @@
 
 #include <kunit/test.h>
 #include <linux/firmware.h>
+#include <linux/irq_work.h>
 
 #include "dc.h"
 #include "dc/inc/core_types.h"
@@ -18,6 +19,7 @@
 #include "dm_services.h"
 #include "dmub/dmub_srv.h"
 #include "amdgpu_dm_dmub.h"
+#include "dc/dc_dmub_srv.h"
 
 /*
  * The PSP footer probing in dmub_srv_get_fw_meta_info_from_raw_fw() walks back
@@ -1140,6 +1142,295 @@ static void dm_test_execute_dmub_cmd_null_dmub_srv(struct kunit *test)
 			   dm_execute_dmub_cmd(ctx, cmd, DM_DMUB_WAIT_TYPE_NO_WAIT));
 }
 
+#define DM_TEST_RB_CMDS		4
+#define DM_TEST_REPLY_MARKER	0x5a
+
+struct dm_test_dmub_wait {
+	struct amdgpu_device *adev;
+	u32 own_end;
+	unsigned int foreign_at;
+	unsigned int waiters;
+	unsigned int reads;
+	unsigned int unlocked_reads;
+	unsigned int idle_after;
+	unsigned int irq_at;
+	unsigned int reads_after_irq;
+	unsigned int fail_from;
+	bool irq_ran;
+	struct irq_work work;
+};
+
+static void dm_test_dmub_irq_work(struct irq_work *work)
+{
+	struct dm_test_dmub_wait *wait = container_of(work, struct dm_test_dmub_wait, work);
+
+	WRITE_ONCE(wait->irq_ran, true);
+}
+
+static bool dm_test_dmub_lock_held(spinlock_t *lock)
+{
+	/* A recording, not an assertion: lockdep_assert_held() cannot count. */
+	/* On UP without spinlock debugging spin_is_locked() is always false. */
+	if (IS_ENABLED(CONFIG_SMP) || IS_ENABLED(CONFIG_PREEMPT_RT) ||
+	    IS_ENABLED(CONFIG_DEBUG_SPINLOCK))
+		return spin_is_locked(lock);
+	return irqs_disabled();
+}
+
+static uint32_t dm_test_dmub_get_inbox1_rptr(struct dmub_srv *dmub)
+{
+	struct dm_test_dmub_wait *wait = dmub->user_ctx;
+	union dmub_rb_cmd *slot = dmub->inbox1.rb.base_address;
+
+	wait->reads++;
+	if (!dm_test_dmub_lock_held(&wait->adev->dm.dmub_lock))
+		wait->unlocked_reads++;
+	wait->waiters = wait->adev->dm.dmub_waiters;
+	if (wait->reads == 1)
+		wait->own_end = dmub->inbox1.rb.wrpt;
+	if (wait->reads == wait->foreign_at)
+		dmub->inbox1.rb.wrpt = (dmub->inbox1.rb.wrpt + DMUB_RB_CMD_SIZE) %
+				       dmub->inbox1.rb.capacity;
+	if (READ_ONCE(wait->irq_ran))
+		wait->reads_after_irq++;
+	if (wait->reads == wait->irq_at)
+		irq_work_queue(&wait->work);
+	if (wait->fail_from && wait->reads >= wait->fail_from)
+		return dmub->inbox1.rb.capacity + DMUB_RB_CMD_SIZE;
+
+	if (wait->reads < wait->idle_after)
+		return dmub->inbox1.rb.rptr;
+
+	slot->cmd_common.cmd_buffer[0] = DM_TEST_REPLY_MARKER;
+	return wait->own_end;
+}
+
+static struct dc_context *dm_test_dmub_wait_ctx(struct kunit *test,
+						struct dm_test_dmub_wait *wait)
+{
+	struct amdgpu_device *adev;
+	struct dc_dmub_srv *dc_dmub_srv;
+	struct dmub_srv *dmub;
+	struct dc_context *ctx;
+
+	adev = kunit_kzalloc(test, sizeof(*adev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, adev);
+	spin_lock_init(&adev->dm.dmub_lock);
+	wait->adev = adev;
+
+	dmub = dm_test_alloc_dmub_srv(test);
+	dmub->inbox_type = DMUB_CMD_INTERFACE_FB;
+	dmub->inbox1.rb.capacity = DM_TEST_RB_CMDS * DMUB_RB_CMD_SIZE;
+	dmub->inbox1.rb.base_address = kunit_kzalloc(test, dmub->inbox1.rb.capacity,
+						     GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dmub->inbox1.rb.base_address);
+	dmub->hw_funcs.get_inbox1_rptr = dm_test_dmub_get_inbox1_rptr;
+	dmub->user_ctx = wait;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx);
+	ctx->dc = kunit_kzalloc(test, sizeof(*ctx->dc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx->dc);
+	ctx->logger = kunit_kzalloc(test, sizeof(*ctx->logger), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ctx->logger);
+
+	dc_dmub_srv = kunit_kzalloc(test, sizeof(*dc_dmub_srv), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dc_dmub_srv);
+	dc_dmub_srv->dmub = dmub;
+	dc_dmub_srv->ctx = ctx;
+
+	ctx->driver_context = adev;
+	ctx->dmub_srv = dc_dmub_srv;
+
+	return ctx;
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_polls_under_lock - Test a plain wait reads DMUB status locked
+ * @test: The KUnit test context
+ *
+ * Every inbox status read writes ring state shared with other submitters, so
+ * each one must run with dmub_lock held, even though the wait as a whole does
+ * not hold it. The wait ends at the read that sees the command done.
+ */
+static void dm_test_execute_dmub_cmd_wait_polls_under_lock(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 3 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
+	KUNIT_EXPECT_EQ(test, wait.reads, 3);
+	KUNIT_EXPECT_EQ(test, wait.waiters, 1);
+	KUNIT_EXPECT_EQ(test, wait.adev->dm.dmub_waiters, 0);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_timeout - Test a plain wait gives up on a hung DMUB
+ * @test: The KUnit test context
+ *
+ * A DMUB that never becomes idle fails the command and records the timeout
+ * after one wait budget, without ever reading the inbox status unlocked.
+ */
+static void dm_test_execute_dmub_cmd_wait_timeout(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = UINT_MAX };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	KUNIT_EXPECT_FALSE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
+	KUNIT_EXPECT_TRUE(test, ctx->dmub_srv->dmub->debug.first_timeout_info.timeout_occured);
+	/* One budget of polls, the final check and the failure diagnostics. */
+	KUNIT_EXPECT_LT(test, wait.reads, DMUB_CMD_DEFAULT_MAX_WAIT_US + 10);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_with_reply - Test a reply is copied back into the command
+ * @test: The KUnit test context
+ */
+static void dm_test_execute_dmub_cmd_wait_with_reply(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 3 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	KUNIT_EXPECT_TRUE(test,
+			  dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY));
+	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
+	KUNIT_EXPECT_EQ(test, cmd.cmd_common.cmd_buffer[0], DM_TEST_REPLY_MARKER);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_lets_irqs_in - Test interrupts run between two polls
+ * @test: The KUnit test context
+ *
+ * An interrupt raised during the first poll must run before DMUB goes idle,
+ * not only after the whole wait, so the wait cannot keep interrupts off for
+ * milliseconds.
+ */
+static void dm_test_execute_dmub_cmd_wait_lets_irqs_in(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = {
+		/* Long enough for a timer tick to run the work without a self-IPI. */
+		.idle_after = 20000,
+		.irq_at = 2,
+		.work = IRQ_WORK_INIT_HARD(dm_test_dmub_irq_work),
+	};
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		kunit_skip(test, "dmub_lock leaves interrupts on with PREEMPT_RT");
+
+	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	irq_work_sync(&wait.work);
+	KUNIT_EXPECT_GT(test, wait.reads_after_irq, 0);
+	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_not_submitted - Test a command DMUB cannot take is not waited for
+ * @test: The KUnit test context
+ */
+static void dm_test_execute_dmub_cmd_wait_not_submitted(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 1 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	ctx->dmub_srv->dmub->power_state = DMUB_POWER_STATE_D3;
+
+	KUNIT_EXPECT_FALSE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_FALSE(test, ctx->dmub_srv->dmub->debug.first_timeout_info.timeout_occured);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_hw_failure - Test the wait stops on a DMUB failure
+ * @test: The KUnit test context
+ *
+ * A read pointer outside the ring is a hardware failure. The wait ends at the
+ * poll that sees it, without polling on until the timeout, and fails the
+ * command.
+ */
+static void dm_test_execute_dmub_cmd_wait_hw_failure(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = UINT_MAX, .fail_from = 2 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	KUNIT_EXPECT_FALSE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_LE(test, wait.reads, 3);
+	KUNIT_EXPECT_TRUE(test, ctx->dmub_srv->dmub->debug.first_timeout_info.timeout_occured);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_own_command - Test the wait ends with the caller's command
+ * @test: The KUnit test context
+ *
+ * A command another caller queues while dmub_lock is free neither prolongs
+ * the wait nor fails it.
+ */
+static void dm_test_execute_dmub_cmd_wait_own_command(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 3, .foreign_at = 2 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_EQ(test, wait.reads, 3);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_allow_idle_waits - Test DMCUB is not let idle under a waiter
+ * @test: The KUnit test context
+ *
+ * DMCUB may power-gate after a notify-idle command, and a caller still
+ * polling would then read a power-gated register. The command is not queued
+ * while another caller waits for its command.
+ */
+static void dm_test_execute_dmub_cmd_allow_idle_waits(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 1 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	struct dmub_rb *rb = &ctx->dmub_srv->dmub->inbox1.rb;
+	union dmub_rb_cmd cmd = { 0 };
+
+	cmd.idle_opt_notify_idle.header.type = DMUB_CMD__IDLE_OPT;
+	cmd.idle_opt_notify_idle.header.sub_type = DMUB_CMD__IDLE_OPT_DCN_NOTIFY_IDLE;
+	cmd.idle_opt_notify_idle.cntl_data.driver_idle = 1;
+
+	wait.adev->dm.dmub_waiters = 1;
+	KUNIT_EXPECT_FALSE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_NO_WAIT));
+	KUNIT_EXPECT_EQ(test, rb->wrpt, 0);
+
+	wait.adev->dm.dmub_waiters = 0;
+	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_NO_WAIT));
+	KUNIT_EXPECT_EQ(test, rb->wrpt, DMUB_RB_CMD_SIZE);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_prior_pending - Test the wait covers a command queued behind others
+ * @test: The KUnit test context
+ *
+ * A command still unread from an earlier caller sits before the caller's own
+ * one. The wait must not end before DMCUB has read up to the caller's command.
+ */
+static void dm_test_execute_dmub_cmd_wait_prior_pending(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 3 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	struct dmub_srv *dmub = ctx->dmub_srv->dmub;
+	union dmub_rb_cmd cmd = { 0 };
+
+	dmub->inbox1.rb.wrpt = DMUB_RB_CMD_SIZE;
+	dmub->inbox1.num_submitted = 1;
+
+	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_EQ(test, wait.reads, 3);
+}
+
 /* Tests for amdgpu_dm_process_dmub_aux_transfer_sync() */
 
 /**
@@ -2329,6 +2620,15 @@ static struct kunit_case amdgpu_dm_dmub_tests[] = {
 	KUNIT_CASE(dm_test_dmub_get_vbios_bounding_box_default_null),
 	/* dm_execute_dmub_cmd() */
 	KUNIT_CASE(dm_test_execute_dmub_cmd_null_dmub_srv),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_polls_under_lock),
+	KUNIT_CASE_SLOW(dm_test_execute_dmub_cmd_wait_timeout),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_with_reply),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_lets_irqs_in),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_not_submitted),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_hw_failure),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_own_command),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_prior_pending),
+	KUNIT_CASE_SLOW(dm_test_execute_dmub_cmd_allow_idle_waits),
 	/* amdgpu_dm_process_dmub_aux_transfer_sync() */
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_engine_acquire),
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_protocol_error),
-- 
2.53.0

