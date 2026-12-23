Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C2D606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KWySI0oK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71D2D10F2FB;
	Fri, 25 Dec 2026 09:34:06 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA2C410E646
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 14:57:19 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so14803985e9.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 06:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798037838; x=1798642638;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lxA/x/y/NVXDg/F4gsHgnczZeIJuPFHuYABheqv/jMA=;
 b=KWySI0oKF293RmMB8Wik6vmW0Q613JIF1IIzuJQP+7TbaZ2ev6T0rayY9ZAdzPOh1J
 NID32HejuJAfP08DyaZoE3alW3lRNzbqJaYOczJMV7MxOzC8QxGr2FPa254pJ2XHyZRK
 JO6KBY6fv4Gjz+LrqEy82CtL1ZeuWpfiXhC2bQn53DPcfTOOJFUs1G8qRNmqx9GYWueJ
 +rSJmbsHVeGhGagfi1AL0MhB6imErgNg1lJSgFq4KQkgwKwSI/d4ZUuz4rfXDPzy3lSm
 2v3MmAF6cy9aoEGQ/dQx/dXFHMeOYPDoCVGVaFdQYPuIiYffJo2j6jalegO+OcTMHYDR
 Uj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037838; x=1798642638;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lxA/x/y/NVXDg/F4gsHgnczZeIJuPFHuYABheqv/jMA=;
 b=EUDsr8JtuUa+6FTfGznSZXu9vLoeGS36IjJ/cy59NpJoNxxlPkeJKcA3NKfjR6myEK
 ZMHSyY5bzQi2vIbfYExgG/PX4P6HGdchJPZr8z12hOGSwGmuQRYcqHiZpKVIa9w+eYTu
 IDdzmqAWLLlowiLqRaLxUL1VdK/VtOprkCTPrIGQvoddENQn10Zojf8MtTNDMHK42buM
 GLyhPGqBkOF6ozMr16Pf/vm0GiAc3bDvHxehXa7qoPFbXiIy5RWFK5oyimXHwsS2G7yf
 1jA1n1a+ectLGdxEwOoM81WPh+AuwJypqZzLhxc+RYvYNwBF6GNph1HFzzrvmvGFp46q
 rUoQ==
X-Gm-Message-State: AB4q+uHVhBcEB1XsTXLec3zZFgosc8mdry3q/DLSv4LokpJgmAPXgRVE
 IO8ilTTSgHP1hX51IySQWbVVpPELv+7wXzXaRLPAucmkK8uDixntm+KK5Q35DUhzg9PLqUahvts
 du3pTjA8=
X-Gm-Gg: AZFdTZcEI/tLZfzjas1kssFciN03t2UUeIMHy5/N6MToRLdQFk3wo8AYIQjft4I2Hck
 ss9eW25mx2W/tAEdKZN2QitOLnXT4+vR7FWzCb0hNarqeDYKzzUdhEvJyLmbjJ6dX9/HywGFhzH
 5TI9aYuGhs84L4tAtfP/Pi2wn8yUf87voYEXKxYdDKjqbwbg1KdzmVgLA86xjIHbnkEygkLmmOT
 s5a+uctkwKaDWEFxi9cBdLHTBPFlMsCiEqCQZ7okBCFL8E3CAYZzS2Qv2wWWUaxQDPBEPXWiFoz
 /lNuARs/u93pwcvre6accER8wP20z9VPYGFuNUiuAHKSZeX85sbE2rLMj+AlTWeZOOPMkXCm4xn
 sc/rTZKhIeUpvFqilGx0sx4uw2aLJSixGcaduoJ3G7cEIHddkpAPqxY4B45K7H7SSmrApQEbpYv
 H6XUnmPby4gv3OFr5xLKckNra3HuaH+9cZyquSKQQQabuvfK20SqWZBsYgox7uTG64ywxGM/0hR
 7Q/fD0uHpOapaNn34JciHOrfZGD2HXEB52TQJAU8+Tq9KHZBvuvbfNCoEfCtqNY9cDftSSQp/dM
 5K19gQNrupPtO0Y+/sHU3cUZzCE2jnsAa5z8UdqTgfXLPOqsCgo=
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id
 5b1f17b1804b1-4bdcf8ba046mr111008505e9.11.1798037837927; 
 Wed, 23 Dec 2026 06:57:17 -0800 (PST)
Received: from kif.hq.sprd.net ([145.253.240.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm4926683f8f.35.2026.12.23.06.57.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:57:17 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH v2 2/2] drm/amd/display: Test the DMUB wait
Date: Wed, 23 Dec 2026 15:57:14 +0100
Message-ID: <ff654d6e35fc72611f5e2f235aef04d75a0bd58c.1798037621.git.martin@mascha.me>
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

Add KUnit cases for the wait in dm_execute_dmub_cmd_list() against a fake
DMUB:

* every read of the inbox read pointer holds dmub_lock, since it updates
  ring state that other submitters share; a plain wait, a wait that times
  out and a wait with reply never read it unlocked
* an interrupt raised during one poll runs before DMUB goes idle
  (wait_lets_irqs_in); skipped with PREEMPT_RT, where dmub_lock leaves
  interrupts on, and where irq_work has no self-interrupt
* the wait ends with the caller's own command, also when another command
  is queued while the lock is free (wait_own_command)
* a timeout costs one wait budget and is recorded (wait_timeout)
* a notify-idle command is not queued while another caller polls
  (allow_idle_waits)
* a command that cannot be submitted is not waited for and records no
  timeout
* a hardware failure seen while polling ends the wait at once
* a reply is copied back into the command

wait_lets_irqs_in, wait_own_command, wait_timeout and allow_idle_waits
each fail when the matching part of the previous patch is reverted.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Martin Schaaf <martin@mascha.me>
---
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 279 ++++++++++++++++++
 1 file changed, 279 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
index b2b4bb6df0a0..795e7205bac0 100644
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
@@ -1140,6 +1142,275 @@ static void dm_test_execute_dmub_cmd_null_dmub_srv(struct kunit *test)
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
+		.idle_after = 5,
+		.irq_at = 2,
+		.work = IRQ_WORK_INIT_HARD(dm_test_dmub_irq_work),
+	};
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		kunit_skip(test, "dmub_lock leaves interrupts on with PREEMPT_RT");
+	if (!arch_irq_work_has_interrupt())
+		kunit_skip(test, "irq_work has no self-interrupt here");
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
 /* Tests for amdgpu_dm_process_dmub_aux_transfer_sync() */
 
 /**
@@ -2329,6 +2600,14 @@ static struct kunit_case amdgpu_dm_dmub_tests[] = {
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
+	KUNIT_CASE_SLOW(dm_test_execute_dmub_cmd_allow_idle_waits),
 	/* amdgpu_dm_process_dmub_aux_transfer_sync() */
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_engine_acquire),
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_protocol_error),
-- 
2.53.0

