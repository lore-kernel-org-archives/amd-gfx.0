Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7A1606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5Sxtmr8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB62810EFEE;
	Tue, 22 Dec 2026 14:09:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D0A010EFEE
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:09:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E14DD40A9E;
 Tue, 22 Dec 2026 14:09:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25861F000DA;
 Tue, 22 Dec 2026 14:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948593;
 bh=OzHh3iUeHaGjLRlOIb557ROXc8dbm/ZuRh4T2BogHSQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g5Sxtmr85M0vr4mZD4IYP6i+5sB+3WKf24MNpCYj0sMyms2z7IPtkZHExiLiQY4Fd
 nhHSMceftQ6VdhnSZeq2BovQEu5FIey52EWI4OOwIf3fAWm8swoXE8QrlTADoe0ims
 EuBbz4fSj1PWFA/8+viC5vvqAWeXPmSw1kxB+c+TXMTnWM4ILEUs5LSv+dMMA+3i/l
 HFvkE6FfmTKtQB7XcS5lsmBL6VDbLhRIpW2ikJmfWcqrtYb5qm4eyBZ3tOvAiAek98
 qTJZ4k12ncOS92WhPrhY4sm5KjdloqSWkaCtUF+rgxoLcGuPR9EVTBCUkbhkQS1j3z
 1CVSfuMkvaIXQ==
Message-ID: <sashiko-outbox-284447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND 2/2] drm/amd/display: Take dmub_lock per poll
 step in the DMUB wait
To: "Martin Schaaf" <martin@mascha.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222135549.3284432-3-martin@mascha.me>
References: <20261222135549.3284432-1-martin@mascha.me>
 <20261222135549.3284432-3-martin@mascha.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:09:53 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amd/display: dm_dmub_poll_idle() races with IPS idle
  power-gating
- [Medium] drm/amd/display: unlocked poll in dm_execute_dmub_cmd_list()
  races submitters
- [Medium] drm/amd/display: dm_execute_dmub_cmd_list() doubles timeout
  under dmub_lock
- [Medium] drm/amd/display: dm_dmub_poll_idle() runs udelay(1) inside
  spinlock_irqsave
- [Medium] drm/amd/display: WAIT_WITH_REPLY bypasses poll and
  contradicts commit message
- [Low] drm/amd/display: missing Fixes tag for commit 3c108046e1d6
--

commit a208bf10a6b3c1b91f239086d5c29c9b4f0c66d2
Author: Martin Schaaf <martin@mascha.me>

> drm/amd/display: Take dmub_lock per poll step in the DMUB wait
>
> dm_execute_dmub_cmd_list() holds dmub_lock with interrupts disabled for
> the whole wait for DMUB to go idle. On DCN 3.5 that wait takes several
> milliseconds after an IPS exit (6.9 ms measured with rtla timerlat), so
> the CPU runs that long with interrupts off.
>
> Submit the commands under the lock as before, then poll for idle with the
> lock taken for one 1 us step at a time, and finish with the existing
> wait under the lock, which sees the command done and copies the reply.
> Every inbox read still holds the lock, as the previous patch tests.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6282
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Martin Schaaf <martin@mascha.me>

[Severity: Low]
This fixes the multi-millisecond interrupt-off stall introduced when
dmub_lock was wrapped around dm_execute_dmub_cmd() and
dm_execute_dmub_cmd_list().  Should this include:

  Fixes: 3c108046e1d6 ("drm/amd/display: Add power module on Linux")

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/dri=
vers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> index 31dbbedf6c938..48967d51e0a57 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> @@ -1054,17 +1054,38 @@ EXPORT_IF_KUNIT(amdgpu_dm_process_dmub_set_config=
_sync);

[ ... ]

> +static void dm_dmub_poll_idle(struct amdgpu_device *adev, struct dmub_sr=
v *dmub)
> +{
> +	enum dmub_status status =3D DMUB_STATUS_TIMEOUT;
> +	unsigned int us;
> +
> +	for (us =3D 0; us < DMUB_CMD_DEFAULT_MAX_WAIT_US && status =3D=3D DMUB_=
STATUS_TIMEOUT; us++) {
> +		guard(spinlock_irqsave)(&adev->dm.dmub_lock);
> +		status =3D dmub_srv_wait_for_idle(dmub, 1);
> +	}
> +}

[Severity: Medium]
Doesn't dmub_srv_wait_for_idle(dmub, 1) execute udelay(1) before returning
DMUB_STATUS_TIMEOUT, keeping dmub_lock held with interrupts disabled for
the entire delay?

Inside dmub_srv_wait_for_idle(), udelay(1) runs after
dmub_srv_update_inbox_status() when the inbox is still busy, so dmub_lock
is only dropped for a few nanoseconds across the loop back-edge.  Concurrent
submitters such as amdgpu_irq_update() -> dm_irq_state() will almost always
contend on a held lock and bounce its cacheline every microsecond.

Checking inbox idle status under dmub_lock and running udelay(1) outside
the lock would keep interrupts enabled and the lock free during the delay.

>  bool dm_execute_dmub_cmd_list(const struct dc_context *ctx, unsigned int=
 count, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
>  {
>  	struct amdgpu_device *adev =3D ctx->driver_context;
> =20
> +	if (wait_type !=3D DM_DMUB_WAIT_TYPE_WAIT) {
> +		guard(spinlock_irqsave)(&adev->dm.dmub_lock);
> +		return dc_dmub_srv_cmd_run_list(ctx->dmub_srv, count, cmd, wait_type);
> +	}

[Severity: Medium]
Does this check leave DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY on the
uninterrupted irqsoff path, contradicting the commit message?

The commit message says the new split wait finishes by copying the reply,
but DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY takes this early branch and still
holds dmub_lock with interrupts disabled for the entire wait across all
reply-bearing callers (such as execute_fused_io()).  Meanwhile,
DM_DMUB_WAIT_TYPE_WAIT never calls dmub_srv_cmd_get_response() in
dc_dmub_srv_wait_for_idle().

Because dmub_rb_get_return_data() reads the ring slot immediately before
rb->rptr, WAIT_WITH_REPLY cannot share the unlocked poll without protecting
slot ownership; either handle reply ownership or document the exclusion in
the commit message.

> +	scoped_guard(spinlock_irqsave, &adev->dm.dmub_lock) {
> +		if (!dc_dmub_srv_cmd_list_queue_execute(ctx->dmub_srv, count, cmd))
> +			return false;
> +	}
> +
> +	dm_dmub_poll_idle(adev, ctx->dmub_srv->dmub);
> +
>  	guard(spinlock_irqsave)(&adev->dm.dmub_lock);
> -	return dc_dmub_srv_cmd_run_list(ctx->dmub_srv, count, cmd, wait_type);
> +	return dc_dmub_srv_wait_for_idle(ctx->dmub_srv, wait_type, cmd,
> +					 DMUB_CMD_DEFAULT_MAX_WAIT_US);
>  }

[Severity: High]
Can releasing dmub_lock here race with dc_dmub_srv_notify_idle(dc, true)
and issue DMCUB_INBOX1_RPTR reads after DMCUB enters IPS power-gating?

CPU0 (dpia_aux_lock)              CPU1 (dc_lock)
dm_execute_dmub_cmd_list()
  lock(&dmub_lock)
  ..._cmd_list_queue_execute()
  unlock(&dmub_lock)
                                  dc_dmub_srv_notify_idle(dc, true)
                                    set ips_driver->signals
                                    lock(&dmub_lock)
                                    enqueue allow_idle (advances wrpt)
                                    unlock(&dmub_lock)
                                    (DMCUB enters IPS power-gating)
  dm_dmub_poll_idle()
    lock(&dmub_lock)
    REG_READ(DMCUB_INBOX1_RPTR)  <-- reads power-gated 0xFFFFFFFF
    (returns DMUB_STATUS_HW_FAILURE)
    unlock(&dmub_lock)
  lock(&dmub_lock)
  dc_dmub_srv_wait_for_idle()    <-- spins forever (disable_timeout=3Dtrue)

Callers outside dc_lock, such as dc_process_dmub_aux_transfer_async(), can
run concurrently with dc_dmub_srv_notify_idle(dc, true) under dc_lock.
Because dmub->power_state stays DMUB_POWER_STATE_D0 during IPS, advancing
inbox1.rb.wrpt forces CPU0 to keep reading DMCUB_INBOX1_RPTR after DMCUB
power-gates, returning DMUB_STATUS_HW_FAILURE.

On DCN 3.5+, debug_defaults_drv sets disable_timeout =3D true by default, so
dc_dmub_srv_wait_for_idle() then spins indefinitely with dmub_lock held and
interrupts disabled, causing a hard CPU lockup.  Even with disable_timeout
cleared, this dumps diagnostics against a power-gated block and spuriously
fails CPU0's command.

[Severity: Medium]
Can a concurrent submitter re-dirty the inbox during the unlocked window
and trap this caller in an irqsoff wait or fail it for another command?

CPU0                              CPU1
dm_execute_dmub_cmd_list(cmd A)
  ...
  dm_dmub_poll_idle()
    sees inbox empty (cmd A done)
    unlock(&dmub_lock)
                                  dm_execute_dmub_cmd_list(cmd B)
                                    lock(&dmub_lock)
                                    queue cmd B
                                    unlock(&dmub_lock)
  lock(&dmub_lock)
  dc_dmub_srv_wait_for_idle()    <-- waits irqsoff on cmd B

If CPU1 (for example under dpia_aux_lock or adev->irq.lock) enqueues cmd B
before CPU0 reacquires dmub_lock, CPU0 waits irqsoff for cmd B and, if cmd B
fails or times out, dc_dmub_srv_wait_for_idle() logs cmd A as timeout_cmd
and returns false to CPU0.

Because dmub_srv_wait_for_idle() checks global ring emptiness rather than
this caller's command completion, steady concurrent submissions can also
starve the waiter across the whole poll window.  On DMUB_CMD_INTERFACE_REG,
dropping dmub_lock while reg_inbox0.is_pending is true lets a concurrent
submitter enter dc_dmub_srv_reg_cmd_list_queue_execute() and busy-wait
irqsoff under dmub_lock for CPU0's command.

[Severity: Medium]
Doesn't discarding the poll status and elapsed time double the timeout
busy-wait to 1,000 ms, with the second 500 ms spent continuously with
interrupts disabled?

dm_dmub_poll_idle() polls for up to DMUB_CMD_DEFAULT_MAX_WAIT_US (500 ms)
and returns void, and dm_execute_dmub_cmd_list() then calls
dc_dmub_srv_wait_for_idle() under dmub_lock with another full 500 ms
timeout (also doubling dm_test_execute_dmub_cmd_wait_timeout).

On DCN 3.5+ where debug_defaults_drv.disable_timeout defaults to true, if
dm_dmub_poll_idle() exits on timeout or error, the final
dc_dmub_srv_wait_for_idle() loops indefinitely with dmub_lock held and
interrupts disabled.  In addition, dc_dmub_srv_cmd_list_queue_execute()
still runs under dmub_lock and busy-waits up to 500 ms irqsoff (or forever
with disable_timeout) when the FB inbox1 ring is full or on
DMUB_CMD_INTERFACE_REG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222135549.3284=
432-1-martin@mascha.me?part=3D2
