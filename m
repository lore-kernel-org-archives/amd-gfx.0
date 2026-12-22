Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED352606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 13:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MlEQyiQM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8A6710FAFE;
	Tue, 22 Dec 2026 13:56:00 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6D8910E80E
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 13:55:54 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso6260575e9.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 05:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1797947753; x=1798552553;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j1X8AnjEUNukjGRWHMOSHTnNljdbszHbAMKjxNcT1Ls=;
 b=MlEQyiQMyjGBPI6fHvTejYQFMRkab2D2ad39cSY3gjS9FmH+tqOEpw5ZT0vqMuSelS
 tNitbHZo/a2HsAUxl+rxxC/m/vWH19aYlBhfxvHDC5DUQr9BJTbdDvAdn7xBliNVOekJ
 mW0MeGlGhtkkWevPXj5e3jXwSj7Zyv3QbD+zXez0qggRvacpyUsyLSaEBip/Xsv6ZInv
 cFPzYhSx4c7b9ixYAeV3cH2Zd862oaEbLCN8dcgoH9ZZRBeMTYAg2Wx7KvVJN5FwUl8L
 dKUM+dJ4SIF8OwjmHr3RFa391Q6TQvbwVqheyU5X+wMjXGqyzLSQKo8d+vD8xz/uLp6l
 a7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947753; x=1798552553;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j1X8AnjEUNukjGRWHMOSHTnNljdbszHbAMKjxNcT1Ls=;
 b=sorfR3d/n2zhNF16W4AI06miF9WEDBYAeqMsueBbA42MvZJECZ997w0VK86UcZoxck
 6J1QnCSiPi1R88P5CAuBn24c8ZZGH0wiMqOJgje1KSM+5UqzBKU71bVWLN5ByKTRZ8Ph
 T4l6pbpaShHl2w6RmM0zgiITjYjDyml5L6lFgOGVMFSNEZGUfKmkCqoLEt4yoj/whBoq
 jc7bPsrPHB3pQWtdp5h2zqbpaCJ1tjWgr0SHbje0TW0gLbkKye4PoXsQiSASZdRTrkCr
 64hOl4yt8GKAdCcPElHbPCSBvyxlnnqZI5BMY06UsCtrVRrA67in+pbm7Oik/3jZD7+j
 c0kw==
X-Gm-Message-State: AB4q+uE/XbhqHLvYgNlaHrwbnqa9kVyIXbeZMPgZwwiK9zBQMNNlkl5z
 kmtsPRePE9kdqefPmzEK1nJQjcu5XtZs2NuNn7F668X7qOQVU6Lsmse6w7PcAgScdaKOzE3p6GU
 3LVjkwVg=
X-Gm-Gg: AZFdTZfzgPBnP+yOtWKsjEvyatE6As5egNZw5YDbTYoArEbDhLE3N8nH7Phy0cMfIkx
 NsTG2HbkFuqMGBRm5QcTJlg+3200it+r3On+VtWUMCt5+7ODT8+Go+n73uqOw3WYh0sue0CN3HE
 n/cagBFC1Dj1m/GNdX/aCqZ34rWZkd7v6so0TjCw/pGjAd6mlnaVs+lBDzykGWWzopEU6qY42VY
 sJ75yIg9WFTtWREJvdMEQV8Ds3DpwKczYd5ItEbrLn3gmDdc0hblYYhOgFMelh6th5oyH2588+l
 QqXzUJHM8Wbhx9agjiStMK1vb+ShkZtghYitP22xfPmlQMH1zbv935GihWmCGq9YHBOnXRcsPhN
 D1Rqaq0e1qdZ6QvvR2dlS0jP3IQupx5kWEo+g+uwOh9gBdRm+XUZzrRBZZTwNngO/JsFR2EkLjk
 JOc5fXNlUsDH5hwYG9hHitNByREWbqmaXBjVuw7eWowJ0lk+KrEoswX9q3mXTYVV96Pmla9TZmy
 fONOBzzl9lueTBXsY2HDZWawmae6t6IfadFTfM/KNNP2KkM/spRYUN2LSKMaDSWQ+Gj3dFfCiWP
 34tUT4NQw1+f4efJVyKkatUfqRS1JygttUBU5mEAEuIxukeC9mttzQitUEVJ
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id
 5b1f17b1804b1-4bdcf8d67e4mr39277235e9.21.1797947752897; 
 Tue, 22 Dec 2026 05:55:52 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm292592165e9.3.2026.12.22.05.55.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:55:52 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH RESEND 1/2] drm/amd/display: Test the DMUB wait
Date: Tue, 22 Dec 2026 14:55:48 +0100
Message-ID: <20261222135549.3284432-2-martin@mascha.me>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222135549.3284432-1-martin@mascha.me>
References: <20261222135549.3284432-1-martin@mascha.me>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dm_execute_dmub_cmd_list() keeps dmub_lock, and with it interrupts, for
the whole wait for DMUB to go idle. Add KUnit cases for that wait against
a fake DMUB:

* every read of the inbox read pointer holds dmub_lock, since it updates
  ring state that other submitters share; a plain wait, a wait that times
  out and a wait with reply never read it unlocked
* an interrupt raised during one poll runs before DMUB goes idle
  (wait_lets_irqs_in)
* a command that cannot be submitted is not waited for and records no
  timeout
* a hardware failure seen while polling ends the wait at once instead of
  after the timeout
* the timeout is recorded, and a reply is copied back into the command

wait_lets_irqs_in fails on the current code: the interrupt runs only after
the whole wait. wait_polls_under_lock fails too, because it counts the
final status read under the lock that the next patch adds. Both pass with
the next patch.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Martin Schaaf <martin@mascha.me>
---
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 202 ++++++++++++++++++
 1 file changed, 202 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
index b2b4bb6df0a0..8397ff6aa117 100644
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
@@ -1140,6 +1142,200 @@ static void dm_test_execute_dmub_cmd_null_dmub_srv(struct kunit *test)
 			   dm_execute_dmub_cmd(ctx, cmd, DM_DMUB_WAIT_TYPE_NO_WAIT));
 }
 
+#define DM_TEST_RB_CMDS		4
+#define DM_TEST_REPLY_MARKER	0x5a
+
+struct dm_test_dmub_wait {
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
+static uint32_t dm_test_dmub_get_inbox1_rptr(struct dmub_srv *dmub)
+{
+	struct dm_test_dmub_wait *wait = dmub->user_ctx;
+	union dmub_rb_cmd *slot = dmub->inbox1.rb.base_address;
+
+	wait->reads++;
+	if (!irqs_disabled())
+		wait->unlocked_reads++;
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
+	return dmub->inbox1.rb.wrpt;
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
+ * not hold it. The final check under the lock sees the command done.
+ */
+static void dm_test_execute_dmub_cmd_wait_polls_under_lock(struct kunit *test)
+{
+	struct dm_test_dmub_wait wait = { .idle_after = 3 };
+	struct dc_context *ctx = dm_test_dmub_wait_ctx(test, &wait);
+	union dmub_rb_cmd cmd = { 0 };
+
+	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT));
+	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
+	KUNIT_EXPECT_EQ(test, wait.reads, 4);
+}
+
+/**
+ * dm_test_execute_dmub_cmd_wait_timeout - Test a plain wait gives up on a hung DMUB
+ * @test: The KUnit test context
+ *
+ * A DMUB that never becomes idle fails the command and records the timeout,
+ * without ever reading the inbox status unlocked.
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
 /* Tests for amdgpu_dm_process_dmub_aux_transfer_sync() */
 
 /**
@@ -2329,6 +2525,12 @@ static struct kunit_case amdgpu_dm_dmub_tests[] = {
 	KUNIT_CASE(dm_test_dmub_get_vbios_bounding_box_default_null),
 	/* dm_execute_dmub_cmd() */
 	KUNIT_CASE(dm_test_execute_dmub_cmd_null_dmub_srv),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_polls_under_lock),
+	KUNIT_CASE_SLOW(dm_test_execute_dmub_cmd_wait_timeout),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_with_reply),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_lets_irqs_in),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_not_submitted),
+	KUNIT_CASE(dm_test_execute_dmub_cmd_wait_hw_failure),
 	/* amdgpu_dm_process_dmub_aux_transfer_sync() */
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_engine_acquire),
 	KUNIT_CASE(dm_test_process_dmub_aux_transfer_sync_protocol_error),
-- 
2.53.0

