Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217EC606A337
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fa7yHh3R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B52DE10E161;
	Tue, 22 Dec 2026 14:08:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F160510EFEE
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:07:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 536396142D;
 Tue, 22 Dec 2026 14:07:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB93F1F000D9;
 Tue, 22 Dec 2026 14:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948479;
 bh=GrVKYV7V8U3YySAebKbYZZ/f9vBYQaC81tg0fdJ1wRw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fa7yHh3RkUtnR/uMbXYsfWTjTxUmMpU5NcmIiP3XfOJFBPkxnoCzMKj90a52Ddywk
 rMIb34YHaGJrNm9TH9rdxfX/PixdAyi9hiLyl6rS8Gh5TR3nfKGJNfVbR2iEAxby1e
 mO7JiB1rA+PRrjwGb9y/NrkQNAjqzxw1+vNOcS0zfwwYgy3PC/XJoKVY2YqPWDhAiS
 LE5l6GUX+jpZVjXC4aTzQppu00gsvfeRwF1g/Qz9RqTlSrKGAqoMBA213UXu8vydQC
 2X7JYvQqZQoVYqKkCbYci6H2fSU2Y+TCBrwDBrUBzXLhB7cYyRhGl8aXpZ2jnlPR+f
 dMc5AMnSQvoXg==
Message-ID: <sashiko-outbox-284444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND 1/2] drm/amd/display: Test the DMUB wait
To: "Martin Schaaf" <martin@mascha.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222135549.3284432-2-martin@mascha.me>
References: <20261222135549.3284432-1-martin@mascha.me>
 <20261222135549.3284432-2-martin@mascha.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:07:58 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amd/display: DMUB wait KUnit tests break on PREEMPT_RT
- [Medium] drm/amd/display: DMUB IRQ wait test fails without self-IPI
- [Low] drm/amd/display: new DMUB wait KUnit tests fail at patch 1/2
--

commit 70869cdafa6584633725ff7cec82ed6d10af4702
Author: Martin Schaaf <martin@mascha.me>

drm/amd/display: Test the DMUB wait

This patch adds KUnit tests exercising dm_execute_dmub_cmd() waiting paths
against a fake DMUB, covering lock and IRQ behavior during polling,
timeouts, replies, unsubmitted commands, and hardware failures.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_t=
est.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
> index b2b4bb6df0a0b..8397ff6aa1174 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c

[ ... ]

> @@ -1140,6 +1142,200 @@ static void dm_test_execute_dmub_cmd_null_dmub_sr=
v(struct kunit *test)
>  			   dm_execute_dmub_cmd(ctx, cmd, DM_DMUB_WAIT_TYPE_NO_WAIT));
>  }

[ ... ]

> +static uint32_t dm_test_dmub_get_inbox1_rptr(struct dmub_srv *dmub)
> +{
> +	struct dm_test_dmub_wait *wait =3D dmub->user_ctx;
> +	union dmub_rb_cmd *slot =3D dmub->inbox1.rb.base_address;
> +
> +	wait->reads++;
> +	if (!irqs_disabled())
> +		wait->unlocked_reads++;

[Severity: Medium]
Does checking irqs_disabled() break these tests on CONFIG_PREEMPT_RT?

adev->dm.dmub_lock is a standard spinlock_t, so spin_lock_irqsave() does
not disable hardware interrupts under CONFIG_PREEMPT_RT.  Every inbox read
then increments wait->unlocked_reads, failing all four tests expecting it
to be zero.

Checking dmub_lock directly (with lockdep_is_held() or spin_is_locked())
would verify lock ownership instead.

For the same reason, IRQ_WORK_INIT_HARD() in
dm_test_execute_dmub_cmd_wait_lets_irqs_in() can run while dmub_lock is
held on CONFIG_PREEMPT_RT, letting the test pass even if the lock is never
dropped between polls.

[ ... ]

> +static void dm_test_execute_dmub_cmd_wait_polls_under_lock(struct kunit =
*test)
> +{
> +	struct dm_test_dmub_wait wait =3D { .idle_after =3D 3 };
> +	struct dc_context *ctx =3D dm_test_dmub_wait_ctx(test, &wait);
> +	union dmub_rb_cmd cmd =3D { 0 };
> +
> +	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYP=
E_WAIT));
> +	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
> +	KUNIT_EXPECT_EQ(test, wait.reads, 4);
> +}

[Severity: Low]
Will adding these tests before the locking fix break git bisect?

At this commit, dm_execute_dmub_cmd() still holds dmub_lock with
interrupts disabled across the whole wait, so wait.reads is 3 here and
wait.reads_after_irq is 0 in dm_test_execute_dmub_cmd_wait_lets_irqs_in().

Both tests fail until commit "drm/amd/display: Take dmub_lock per poll
step in the DMUB wait", so ordering the test patch after the fix would
keep the series bisectable.

[ ... ]

> +static void dm_test_execute_dmub_cmd_wait_lets_irqs_in(struct kunit *tes=
t)
> +{
> +	struct dm_test_dmub_wait wait =3D {
> +		.idle_after =3D 5,
> +		.irq_at =3D 2,
> +		.work =3D IRQ_WORK_INIT_HARD(dm_test_dmub_irq_work),
> +	};
> +	struct dc_context *ctx =3D dm_test_dmub_wait_ctx(test, &wait);
> +	union dmub_rb_cmd cmd =3D { 0 };
> +
> +	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYP=
E_WAIT));
> +	irq_work_sync(&wait.work);
> +	KUNIT_EXPECT_GT(test, wait.reads_after_irq, 0);
> +	KUNIT_EXPECT_EQ(test, wait.unlocked_reads, 0);
> +}

[Severity: Medium]
Can dm_test_execute_dmub_cmd_wait_lets_irqs_in() pass on architectures
without irq_work self-IPI support, such as User Mode Linux?

When arch_irq_work_has_interrupt() is false (including UML, the default
kunit.py target), irq_work_queue() does not raise a self-IPI and instead
defers the callback to irq_work_tick() on the next timer tick.

Because dmub_srv_wait_for_idle() polls at 1 us intervals, the remaining
three polls finish microseconds before that tick, leaving
wait.reads_after_irq at 0 and failing the test.  Skipping the test with
kunit_skip() when !arch_irq_work_has_interrupt() would avoid this failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222135549.3284=
432-1-martin@mascha.me?part=3D1
