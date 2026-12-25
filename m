Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3401606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss8yvKSp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F44810E056;
	Fri, 25 Dec 2026 09:47:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0514A10E056
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:47:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C9FB9401B1;
 Fri, 25 Dec 2026 09:47:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9809F1F000D9;
 Fri, 25 Dec 2026 09:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798192028;
 bh=xjlC7Zga4KAvaR0CN1Tp+wRWV58rO2CNJLOgf1sDVhs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ss8yvKSp24Hv3B/kIZCmNz3Sj+Xwm7GtSdlV1zok/dwcoLXKstlWICrau4JBkDTJF
 4Vrcba4ByjhQC3PnsNAD7lcyMhmWe+AifvqEbmssFjzN7ZToWdTGYgYVdUmwH0fWPO
 noLO0G6cKu2WnP5O4sgmD8uMC8Ezchyk6aXXlfuoIg/rEAvJ4E3O5w/fusHyhxpmzA
 09kpdf6VRn8L6Znghxw2GXiNXWslcoN8IvphbxjJoqRBAKuz5trBlwmQzQ1C0+mTEF
 pjJSDqDKw+aeJv+6O0aQgZPzEHG7lKydkx3aVYeXYe4xGhwUW41F8sUHRLoUWrELTe
 itxKEfsa8Xs+A==
Message-ID: <sashiko-outbox-288128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amd/display: Test the DMUB wait
To: "Martin Schaaf" <martin@mascha.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <ff654d6e35fc72611f5e2f235aef04d75a0bd58c.1798037621.git.martin@mascha.me>
References: <cover.1798037621.git.martin@mascha.me>
 <ff654d6e35fc72611f5e2f235aef04d75a0bd58c.1798037621.git.martin@mascha.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:47:08 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/amd/display: dm_dmub_cmds_pending() skips wait with prior
  pending cmds
- [Medium] drm/amd/display: arch_irq_work_has_interrupt() breaks ARM
  modular KUnit build
--

commit 491a2e7240cb1b3122cad6107d4a91b148be1f40
Author: Martin Schaaf <martin@mascha.me>

drm/amd/display: Test the DMUB wait

This commit adds KUnit test cases for the DMUB wait loop in
dm_execute_dmub_cmd_list() against a fake DMUB service.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_t=
est.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
> index b2b4bb6df0a0b..795e7205bac0c 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c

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
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +		kunit_skip(test, "dmub_lock leaves interrupts on with PREEMPT_RT");
> +	if (!arch_irq_work_has_interrupt())
> +		kunit_skip(test, "irq_work has no self-interrupt here");

[Severity: Medium]
Does calling arch_irq_work_has_interrupt() break modular KUnit builds on
32-bit ARM?

DRM_AMD_DC_KUNIT_TEST is tristate and builds amdgpu_dm_dmub_test.ko on
32-bit ARM with GCC (such as ARCH=3Darm allmodconfig).  On ARM,
arch_irq_work_has_interrupt() is an inline wrapper around is_smp(), which
reads smp_on_up when CONFIG_SMP_ON_UP is enabled.

Because smp_on_up in arch/arm/kernel/head.S is not exported, modpost fails
with an undefined symbol error for amdgpu_dm_dmub_test.ko.

[ ... ]

> +static void dm_test_execute_dmub_cmd_wait_own_command(struct kunit *test)
> +{
> +	struct dm_test_dmub_wait wait =3D { .idle_after =3D 3, .foreign_at =3D =
2 };
> +	struct dc_context *ctx =3D dm_test_dmub_wait_ctx(test, &wait);
> +	union dmub_rb_cmd cmd =3D { 0 };
> +
> +	KUNIT_EXPECT_TRUE(test, dm_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYP=
E_WAIT));
> +	KUNIT_EXPECT_EQ(test, wait.reads, 3);
> +}

[Severity: High]
Does dm_dmub_cmds_pending() from commit "drm/amd/display: Take dmub_lock
per poll step in the DMUB wait" return early whenever an earlier command
is still pending in inbox1?

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c:dm_dmub_cmds_pending=
() {
	return (rb->rptr + rb->capacity - start) % rb->capacity <
	       (end + rb->capacity - start) % rb->capacity;
}

With dmub_lock dropped between polls, another caller can submit a
DM_DMUB_WAIT_TYPE_WAIT command while rptr is still behind start (for
example after a DM_DMUB_WAIT_TYPE_NO_WAIT submission or a concurrent
waiter).  With a 256-byte ring:

CPU0                              CPU1
dm_execute_dmub_cmd_list()
  queue cmd A at [0, 64)
  rptr =3D 0, wrpt =3D 64
  spin_unlock_irqrestore()
                                  dm_execute_dmub_cmd_list()
                                    start =3D 64
                                    queue cmd B at [64, 128)
                                    end =3D 128
                                    dm_dmub_cmds_pending()
                                      192 < 64 is false  <-- returns early

CPU1 then decrements dmub_waiters and returns true on the first poll
before DMCUB has even started command B, breaking the synchronous wait
guarantee and allowing a subsequent notify-idle command to race with
pending work.

The modular offset check also hits an ABA problem if a delayed waiter
sees rptr wrap back into [start, end), spinning until timeout (or forever
with disable_timeout), and a batch that fills the ring so end =3D=3D start
returns without waiting.

dm_test_execute_dmub_cmd_wait_own_command() only tests starting from an
empty ring (rptr =3D=3D start =3D=3D 0) with a later foreign command, so it=
 does
not catch these cases.  Waiting for dmub->inbox1.num_reported to reach
the monotonic dmub->inbox1.num_submitted recorded after queueing avoids
both the prior-pending premature return and ring-wrap issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/09d8981f4255575a50f=
ea4604f90114c967b0ba9.1798037621.git.martin@mascha.me?part=3D2
