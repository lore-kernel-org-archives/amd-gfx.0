Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D6D606A689
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 09:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8q/nnas
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B83B10E3F1;
	Mon, 28 Dec 2026 09:00:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE8EC10E3F1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 08:59:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CDA8660129;
 Mon, 28 Dec 2026 08:59:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73F471F000DA;
 Mon, 28 Dec 2026 08:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798448395;
 bh=rUNH0zEYirrAGaMC8UCWtJneL23NCZ3zo/5A66vVI7A=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g8q/nnasRNUhl27mhW1CrzOuDiP/yqvmVjBlUrNfps2Ph4V0fGiT/CQnHvOLQDlDf
 LsorqGsODPpmjGVZW7KbyrWKjA1zvhlB4Z0uV/1gtAQFH6i4E98vG4JF1K9UszHGC8
 lZzX4hkms0FzejrJhqVfCu5ItYD4+dh3IFmaz+C+4ReLuHnuJp3mZQHanbQ00oS7ji
 EWNwc20VMMDeuzwHjEC9hryrlfx6yMo2g0BqkzKhY0G4b0hBBbl2V7DHHjgfeJ9mUf
 EiD/+bXPPSrPFRkb7FyIFygdPrcuDf50oAP2XLL/Tob2nLQVsGcTlr/3cnq2nsJYuD
 gOibu8SN6+EKQ==
Message-ID: <sashiko-outbox-290170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/amd/display: Take dmub_lock per poll step in
 the DMUB wait
To: "Martin Schaaf" <martin@mascha.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <085e4c25e363df18964c539d7392e139b665710f.1798447476.git.martin@mascha.me>
References: <cover.1798447476.git.martin@mascha.me>
 <085e4c25e363df18964c539d7392e139b665710f.1798447476.git.martin@mascha.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 08:59:55 +0000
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
- [Critical] drm/amd/display: IPS2 inbox resync hangs
  dm_execute_dmub_cmd_list()
- [High] drm/amd/display: dmub_waiters notify-idle gating races IPS
  state and rptr
- [High] drm/amd/display: unlocked inbox1 access races with
  dm_execute_dmub_cmd_list()
- [Medium] drm/amd/display: dmub_waiters udelay() spin causes
  priority-inversion stall
--

commit 75c1d8206d44a11e556ba96ffb46aed4ba5a00dd
Author: Martin Schaaf <martin@mascha.me>

drm/amd/display: Take dmub_lock per poll step in the DMUB wait

This commit changes dm_execute_dmub_cmd_list() to release dmub_lock between
1 us poll steps when waiting on inbox1 commands with DM_DMUB_WAIT_TYPE_WAIT,
tracking completion with inbox1.num_submitted and inbox1.num_reported.  It
also adds a dmub_waiters counter so notify-idle commands wait for active
pollers to finish before queueing.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/dri=
vers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> index 31dbbedf6c938..f3100f72272d3 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> @@ -1054,17 +1054,77 @@ EXPORT_IF_KUNIT(amdgpu_dm_process_dmub_set_config=
_sync);

[ ... ]

>  bool dm_execute_dmub_cmd_list(const struct dc_context *ctx, unsigned int=
 count, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type)
>  {
>  	struct amdgpu_device *adev =3D ctx->driver_context;
> +	struct dc_dmub_srv *dc_dmub_srv =3D ctx->dmub_srv;
> +	enum dmub_status status;
> +	struct dmub_srv *dmub;
> +	u64 target;
> +	unsigned long flags;
> +	unsigned int us;
> +	bool done, ret;
> +
> +	spin_lock_irqsave(&adev->dm.dmub_lock, flags);
> +
> +	/* A waiter must not read DMCUB registers after DMCUB power-gated. */
> +	for (us =3D 0; adev->dm.dmub_waiters && dm_dmub_cmd_allows_idle(cmd, co=
unt); us++) {
> +		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
> +		if (us =3D=3D DMUB_CMD_DEFAULT_MAX_WAIT_US)
> +			return false;
> +		udelay(1);
> +		spin_lock_irqsave(&adev->dm.dmub_lock, flags);
> +	}

[Severity: High]
Can dropping dmub_lock to spin on dmub_waiters here race with a concurrent
idle exit and queue a stale notify-idle command?

Before dm_execute_dmub_cmd_list() is reached,
dc_dmub_srv_apply_idle_power_optimizations() sets idle_allowed =3D true and
dc_dmub_srv_notify_idle() publishes allow_idle/allow_ips signals in
ips_driver->signals.  A non-dc_lock caller such as
amdgpu_dm_process_dmub_aux_transfer_sync() (holding only dpia_aux_lock) can
observe idle_allowed =3D=3D true while this loop is waiting:

CPU0 (amdgpu_dm_idle_worker)      CPU1 (dmub_aux_transfer_sync)
dc_dmub_srv_apply_idle_...()
  idle_allowed =3D true
  ips_driver->signals =3D new
  dm_execute_dmub_cmd_list()
    unlock(dmub_lock)  /* spins */
                                  dc_wake_and_execute_dmub_cmd_list()
                                    sees idle_allowed =3D=3D true
                                    dc_dmub_srv_exit_low_power_state()
                                      ips_driver->signals.all =3D 0
                                      queues NOTIFY_IDLE(0)
                                    idle_allowed =3D false
    /* dmub_waiters hits 0 */
    queues stale NOTIFY_IDLE(1)   <-- DMCUB may power-gate while awake
    needs_idle_wake =3D true
  dc->idle_optimizations_allowed =3D true

Because CPU0 does not recheck idle state after the loop, DMCUB can
power-gate while idle_allowed is false and active callers skip waking
hardware.

Two related gaps remain in this gating: a concurrent non-dc_lock caller
that read idle_allowed =3D=3D false right before it was set can still acqui=
re
dmub_lock immediately after NOTIFY_IDLE(1) unlocks and poll registers as
DMCUB power-gates.  Also, when this loop times out and returns false,
dc_dmub_srv_notify_idle() ignores the return value and still sets
needs_idle_wake =3D true, while dcn35_apply_idle_power_optimizations()
unconditionally returns true and sets dc->idle_optimizations_allowed =3D tr=
ue,
leaving driver and firmware idle state out of sync.

[Severity: Medium]
Can this open-coded udelay(1) loop cause a 500 ms priority-inversion stall
under dm->dc_lock?

A preemptible non-dc_lock waiter such as
amdgpu_dm_process_dmub_aux_transfer_sync() increments dmub_waiters and then
drops dmub_lock before udelay(1).  If a higher-priority notify-idle caller
holding dm->dc_lock (for example amdgpu_dm_idle_worker()) preempts it on
the same CPU under PREEMPT_RT or CONFIG_PREEMPT_VOLUNTARY:

amdgpu_dm_process_dmub_aux_transfer_sync()
  dm_execute_dmub_cmd_list()
    dmub_waiters++
    spin_unlock_irqrestore(&dmub_lock)
    <preempted by amdgpu_dm_idle_worker() holding dc_lock>
      dm_execute_dmub_cmd_list()
        for (us =3D 0; dmub_waiters && ...; us++)
          udelay(1)  <-- spins for 500 ms; waiter cannot run

Because dmub_waiters is a plain counter with no priority inheritance and
the loop never yields, the notify-idle caller burns 100% CPU for the full
DMUB_CMD_DEFAULT_MAX_WAIT_US timeout while holding dc_lock, stalling
display commits before dropping the command.

Even across multiple CPUs, nothing blocks newly arriving
DM_DMUB_WAIT_TYPE_WAIT callers from incrementing dmub_waiters during the
udelay(1) window, so overlapping waiters can starve notify-idle for the
full timeout.

[ ... ]

> +	/* Counts commands, so it holds when others queue or the ring wraps mea=
nwhile. */
> +	target =3D dmub->inbox1.num_submitted;
> +	adev->dm.dmub_waiters++;
> +
> +	/* Only the status read needs the lock, interrupts run between two read=
s. */
> +	for (us =3D 0;; us++) {
> +		status =3D dmub_srv_update_inbox_status(dmub);
> +		done =3D status =3D=3D DMUB_STATUS_OK && dmub->inbox1.num_reported >=
=3D target;
> +		if (done || (!dc_dmub_srv->disable_timeout &&
> +			     (status !=3D DMUB_STATUS_OK || us >=3D DMUB_CMD_DEFAULT_MAX_WAIT=
_US)))
> +			break;
> +		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
> +		udelay(1);
> +		spin_lock_irqsave(&adev->dm.dmub_lock, flags);
> +	}
> +	adev->dm.dmub_waiters--;

[Severity: Critical]
Does relying solely on inbox1.num_reported >=3D target hang permanently on
the first IPS2 exit on DCN 3.5 and DCN 3.6?

On IPS entry, dc_dmub_srv_notify_idle(dc, true) queues the notify-idle
command with DM_DMUB_WAIT_TYPE_NO_WAIT, advancing inbox1.num_submitted
(say from N to N + 1) while inbox1.num_reported remains at N.  On IPS2
exit for IPSv1.0 ASICs, dc_dmub_srv_exit_low_power_state() calls
dmub_srv_sync_inboxes() -> dmub_srv_sync_inbox1(), which overwrites
inbox1.rb.rptr and rb.wrpt from the restored empty hardware ring without
reconciling num_reported.

Immediately afterward, dc_dmub_srv_notify_idle(dc, false) submits a
DM_DMUB_WAIT_TYPE_WAIT command (target =3D N + 2).  Once DMCUB consumes it,
dmub_srv_update_inbox_status() increments num_reported by 1 to N + 1, so
num_reported >=3D target stays false forever even though the ring is empty.

Because DCN 3.5 and DCN 3.6 set disable_timeout =3D true by default in
debug_defaults_drv, this loop never exits.  When entered via
dm_irq_state() under amdgpu_irq_update() with adev->irq.lock held and
interrupts disabled, it causes an immediate hardlockup; when
disable_timeout is false (such as DCN 3.5.1), every subsequent
DM_DMUB_WAIT_TYPE_WAIT command stalls for the full 500 ms timeout.

dmub_srv_hw_reset() also resets num_reported and num_submitted to 0, which
similarly strands any waiter holding a pre-reset target.  Reconciling
num_reported in dmub_srv_sync_inbox1() (or also checking ring emptiness)
would avoid this divergence.

[Severity: High]
Can unlocked inbox1 updates in DC race with dmub_srv_update_inbox_status()
here and corrupt inbox1.num_reported?

This patch makes inbox1.num_reported the sole completion condition while
releasing dmub_lock between polls, but dc_dmub_srv_notify_idle(dc, true)
(under dc_lock) calls dc_dmub_srv_wait_for_idle() ->
dmub_srv_update_inbox_status() without holding dmub_lock.  A concurrent
non-dc_lock caller such as amdgpu_dm_process_dmub_aux_transfer_sync()
(holding only dpia_aux_lock) can race with it:

CPU0 (dc_dmub_srv_notify_idle)    CPU1 (dm_execute_dmub_cmd_list)
/* no dmub_lock */                spin_lock_irqsave(&dmub_lock)
rptr =3D get_inbox1_rptr() /* 128 */
                                  rptr =3D get_inbox1_rptr() /* 192 */
                                  num_reported +=3D delta
                                  rb.rptr =3D 192
                                  spin_unlock_irqrestore(&dmub_lock)
sees rb.rptr > rptr (192 > 128)
num_reported +=3D (wraparound)      <-- inflates num_reported by ~ring size
rb.rptr =3D 128

With num_reported inflated past num_submitted, subsequent
DM_DMUB_WAIT_TYPE_WAIT calls see num_reported >=3D target immediately and
return before DMCUB executes their commands.  Conversely, a lost update
to num_reported leaves it permanently behind num_submitted, causing
500 ms timeouts or an infinite loop when disable_timeout is true.

dc_dmub_srv_exit_low_power_state() similarly calls dmub_srv_sync_inboxes()
without dmub_lock, overwriting inbox1.rb.rptr and rb.wrpt concurrently
with polling waiters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798447476.gi=
t.martin@mascha.me?part=3D1
