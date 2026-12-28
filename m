Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18943606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 09:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsbIdQNY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF5FC10E946;
	Mon, 28 Dec 2026 09:00:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F6E410E946
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 09:00:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7C7CE605E5;
 Mon, 28 Dec 2026 09:00:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8011F000DB;
 Mon, 28 Dec 2026 09:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798448437;
 bh=HLaazk7+vFvg+au3B4BUmGgiDPBYzk8vKc4Y5vWIQC0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HsbIdQNYekEPmc8vXHIk6mlilRFpyj4YXaBug+Hbwd/sy1Lf+zj/kaxdbstNvzjG6
 Rey76un0h2n82JzQgP4oRN1CNUfxvAB4nnKo01kBQyoctfVmyHsKDjc+jVQjDo0GS2
 7TXjrXrxwFKrc/yqSZHkAVjwEh4ibhbnSQaRcXhWK60K/2lWDIDru0C6QyO1eJtVnD
 PuTYTcRWxP7EKE6RhWpn54A7nYFj/O7qN5ONGzFAixUuqyiHynJVN9nCLU+kGt/5Iv
 T+kVyG2Kf9KUjZG/uSMovhdr8DPnTLteQd16fj4X9wfWFpgnEbSZLbMObxk0DbsTD5
 psNdiyYeB1qdQ==
Message-ID: <sashiko-outbox-290171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/amd/display: Test the DMUB wait
To: "Martin Schaaf" <martin@mascha.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <60c70986738ffd3681babdded770e824caa1b56b.1798447476.git.martin@mascha.me>
References: <cover.1798447476.git.martin@mascha.me>
 <60c70986738ffd3681babdded770e824caa1b56b.1798447476.git.martin@mascha.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 09:00:36 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amd/display: inbox1.num_reported lags after IPS2 exit,
  stalling waits
- [Medium] drm/amd/display: dmub_waiters deferral races with wakes and
  drops idle
- [Medium] drm/amd/display: wait_prior_pending test skips intermediate
  rptr step
- [Low] drm/amd/display: mock foreign_at advances wrpt without
  num_submitted
--

commit 861d3e480b69ca5b7bfe35782e1f4ac6a6764c87
Author: Martin Schaaf <martin@mascha.me>

drm/amd/display: Test the DMUB wait

This commit adds KUnit tests for dm_execute_dmub_cmd_list() against a fake
DMUB to cover dmub_lock locking during polling, interrupt delivery between
polls, command completion tracking, notify-idle deferral, and timeout or
hardware-failure handling.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_t=
est.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
> index b2b4bb6df0a0b..3dbf6b9c42928 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c

[ ... ]

> +static uint32_t dm_test_dmub_get_inbox1_rptr(struct dmub_srv *dmub)
> +{
> +	struct dm_test_dmub_wait *wait =3D dmub->user_ctx;
> +	union dmub_rb_cmd *slot =3D dmub->inbox1.rb.base_address;
> +
> +	wait->reads++;
> +	if (!dm_test_dmub_lock_held(&wait->adev->dm.dmub_lock))
> +		wait->unlocked_reads++;
> +	wait->waiters =3D wait->adev->dm.dmub_waiters;
> +	if (wait->reads =3D=3D 1)
> +		wait->own_end =3D dmub->inbox1.rb.wrpt;
> +	if (wait->reads =3D=3D wait->foreign_at)
> +		dmub->inbox1.rb.wrpt =3D (dmub->inbox1.rb.wrpt + DMUB_RB_CMD_SIZE) %
> +				       dmub->inbox1.rb.capacity;

[Severity: Low]
Should this foreign_at simulation also increment dmub->inbox1.num_submitted?

Real command submission in dmub_srv_fb_cmd_queue() advances both
inbox1.rb.wrpt and inbox1.num_submitted together.  Without incrementing
num_submitted here, dm_test_execute_dmub_cmd_wait_own_command() would still
pass if dm_execute_dmub_cmd_list() polled against the live
inbox1.num_submitted instead of the snapshotted target.

[ ... ]

> +static void dm_test_execute_dmub_cmd_allow_idle_waits(struct kunit *test)
> +{
> +	struct dm_test_dmub_wait wait =3D { .idle_after =3D 1 };
> +	struct dc_context *ctx =3D dm_test_dmub_wait_ctx(test, &wait);
> +	struct dmub_rb *rb =3D &ctx->dmub_srv->dmub->inbox1.rb;
> +	union dmub_rb_cmd cmd =3D { 0 };
> +
> +	cmd.idle_opt_notify_idle.header.type =3D DMUB_CMD__IDLE_OPT;
> +	cmd.idle_opt_notify_idle.header.sub_type =3D DMUB_CMD__IDLE_OPT_DCN_NOT=
IFY_IDLE;
> +	cmd.idle_opt_notify_idle.cntl_data.driver_idle =3D 1;
> +
> +	wait.adev->dm.dmub_waiters =3D 1;
> +	KUNIT_EXPECT_FALSE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TY=
PE_NO_WAIT));
> +	KUNIT_EXPECT_EQ(test, rb->wrpt, 0);
> +
> +	wait.adev->dm.dmub_waiters =3D 0;
> +	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYP=
E_NO_WAIT));
> +	KUNIT_EXPECT_EQ(test, rb->wrpt, DMUB_RB_CMD_SIZE);
> +}

[Severity: Medium]
Can the dmub_waiters deferral loop in dm_execute_dmub_cmd_list() (from comm=
it
"drm/amd/display: Take dmub_lock per poll step in the DMUB wait") allow a
concurrent wake to overtake a deferred notify-idle command?

While a waiter without dc_lock (such as
amdgpu_dm_process_dmub_aux_transfer_sync()) polls with dmub_waiters > 0,
dc_dmub_srv_apply_idle_power_optimizations(dc, true) sets
idle_allowed =3D true before spinning unlocked in dm_execute_dmub_cmd_list(=
):

CPU0 (idle worker)              CPU1 (wake path)
dc_dmub_srv_apply_idle_power_optimizations(dc, true)
  idle_allowed =3D true
  dc_dmub_srv_notify_idle(true)
    ips_driver->signals =3D allow
    dm_execute_dmub_cmd_list()
      dmub_waiters > 0: unlock,
      spin in udelay(1)
                                dc_wake_and_execute_dmub_cmd_list()
                                  if (idle_allowed)
                                    ...
                                      ips_driver->signals =3D clear
                                      submit driver_idle=3D0
                                      idle_allowed =3D false
      dmub_waiters =3D=3D 0:
      queue stale driver_idle=3D1 <-- DMCUB may power-gate while active
    needs_idle_wake =3D true

Because the deferral loop busy-spins in udelay(1) without yielding, a
notify-idle caller that preempts a polling waiter on the same CPU also
stalls for the full 500 ms timeout before returning false.

On any timeout, dc_dmub_srv_notify_idle() ignores the false return from
dm_execute_dmub_cmd() and still sets needs_idle_wake =3D true with
idle_allowed and ips_driver->signals enabling IPS/PG while the command was
dropped.

[ ... ]

> +static void dm_test_execute_dmub_cmd_wait_prior_pending(struct kunit *te=
st)
> +{
> +	struct dm_test_dmub_wait wait =3D { .idle_after =3D 3 };
> +	struct dc_context *ctx =3D dm_test_dmub_wait_ctx(test, &wait);
> +	struct dmub_srv *dmub =3D ctx->dmub_srv->dmub;
> +	union dmub_rb_cmd cmd =3D { 0 };
> +
> +	dmub->inbox1.rb.wrpt =3D DMUB_RB_CMD_SIZE;
> +	dmub->inbox1.num_submitted =3D 1;
> +
> +	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYP=
E_WAIT));
> +	KUNIT_EXPECT_EQ(test, wait.reads, 3);
> +}

[Severity: Medium]
Does dm_test_execute_dmub_cmd_wait_prior_pending() actually test that the
wait does not end when only the prior command completes?

dm_test_dmub_get_inbox1_rptr() returns rptr =3D 0 on reads 1 and 2, then ju=
mps
straight to wait->own_end (2 * DMUB_RB_CMD_SIZE) on read 3 without ever
reporting the intermediate rptr =3D DMUB_RB_CMD_SIZE state (num_reported =
=3D=3D 1).

A wait that only counted count commands, or reverting commit
"drm/amd/display: Take dmub_lock per poll step in the DMUB wait" to poll
dmub_rb_empty(), still passes with wait.reads =3D=3D 3, contradicting the c=
ommit
message.

[Severity: High]
Can inbox1.num_reported permanently lag inbox1.num_submitted after an IPS2
exit, causing every later DM_DMUB_WAIT_TYPE_WAIT command to stall for 500 m=
s?

On IPSv1 ASICs (!dc->caps.ips_v2_support, such as DCN 3.5),
dc_dmub_srv_notify_idle(dc, true) submits DMUB_CMD__IDLE_OPT_DCN_NOTIFY_IDLE
with DM_DMUB_WAIT_TYPE_NO_WAIT, leaving num_submitted ahead of num_reported
before DMCUB enters IPS2.

On IPS2 exit, dc_dmub_srv_exit_low_power_state() calls
dmub_srv_sync_inboxes() -> dmub_srv_sync_inbox1(), which overwrites
inbox1.rb.rptr and wrpt from hardware without updating inbox1.num_reported
or holding dmub_lock.

Immediately afterward, dc_dmub_srv_notify_idle(dc, false) waits on the wake
command.  Because dm_execute_dmub_cmd_list() checks only
inbox1.num_reported >=3D target without dmub_rb_empty(), num_reported stays
permanently behind by at least 1 even after DMCUB empties the ring.

Every subsequent wait then spins for the full DMUB_CMD_DEFAULT_MAX_WAIT_US
(500 ms), or hangs indefinitely when dc_dmub_srv->disable_timeout is set.
This test assumes num_submitted - num_reported always matches ring occupancy
and does not cover waits after dmub_srv_sync_inboxes().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798447476.gi=
t.martin@mascha.me?part=3D2
