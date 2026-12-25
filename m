Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFF3606A691
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYPiZYM7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D67610F3A9;
	Fri, 25 Dec 2026 09:49:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF0AB10F3A9
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:49:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CCC89609E2;
 Fri, 25 Dec 2026 09:49:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7132D1F000D9;
 Fri, 25 Dec 2026 09:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798192146;
 bh=WeE370fohkamEoyf1qRxe1kwg4Jyu1NdKR5Bvk6WcPA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TYPiZYM7j1mQBfYOCoxqgMIXjPeRougPJyjJkXdhMiovkdxxTqrvHZxQ9r3+iD3Ay
 YnXJs/9PZFmCOVLL7Y+n/INY6QT2fC5Ql+6uIeG0ldaT3/QA9kF5YhJdZ50uglY3pw
 AcPfx4tUTBHZ5CHV8+5+E6cbGeB5DBURr8glZ2d56EmtKiTvznoLbL9yjkR0JFrrIK
 ehAzqXWad6NHTrEqTUWxRwsflExJuhN1eHPxMxfMZXRkMuuzQRnvw5rxAL7DtSmCwn
 T5K/j0D6hV0UCC+BJSmH7lQlJvzbGuHazCCj3F5Seu6BUyTs2/7ws+fS0kdizWqZ7j
 lhxB48rGcG0Tw==
Message-ID: <sashiko-outbox-288131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amd/display: Take dmub_lock per poll step in
 the DMUB wait
To: "Martin Schaaf" <martin@mascha.me>, amd-gfx@lists.freedesktop.org
In-Reply-To: <09d8981f4255575a50fea4604f90114c967b0ba9.1798037621.git.martin@mascha.me>
References: <cover.1798037621.git.martin@mascha.me>
 <09d8981f4255575a50fea4604f90114c967b0ba9.1798037621.git.martin@mascha.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:49:06 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amd/display: dm_dmub_cmds_pending() breaks wait on
  non-empty ring and wrap
- [High] drm/amd/display: notify-idle dmub_waiters spin causes IPS race
  and state desync
- [Medium] drm/amd/display: busy-spin on dmub_waiters under dc_lock
  stalls up to 500 ms
--

commit 20f0f598e94e68f61837f640693732bd779ba5b4
Author: Martin Schaaf <martin@mascha.me>

drm/amd/display: Take dmub_lock per poll step in the DMUB wait

This commit changes dm_execute_dmub_cmd_list() to release dmub_lock
between 1 us polling steps for DM_DMUB_WAIT_TYPE_WAIT commands on the
inbox1 ring, and adds a dmub_waiters counter so notify-idle commands wait
for active pollers before allowing DMCUB to power-gate.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/dri=
vers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> index 31dbbedf6c938..ffd658dbe62fa 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
> @@ -1054,17 +1054,85 @@ EXPORT_IF_KUNIT(amdgpu_dm_process_dmub_set_config=
_sync);

[ ... ]

> +/* Whether DMCUB has yet to read the ring entries from start up to end. =
*/
> +static bool dm_dmub_cmds_pending(const struct dmub_rb *rb, u32 start, u3=
2 end)
> +{
> +	return (rb->rptr + rb->capacity - start) % rb->capacity <
> +	       (end + rb->capacity - start) % rb->capacity;
> +}

[Severity: High]
Does dm_dmub_cmds_pending() return false immediately whenever inbox1.rb
already has an unread entry before start?

The modulo comparison only tests whether rb->rptr lies in [start, end).
Because dmub_rb_full() always reserves one 64-byte slot, total unread
bytes never reach capacity, so whenever any earlier command is still
unread (such as from a concurrent DM_DMUB_WAIT_TYPE_WAIT caller or a
preceding DM_DMUB_WAIT_TYPE_NO_WAIT command), (rptr + capacity - start) %
capacity is greater than (end + capacity - start) % capacity.  The poll
then exits on the first iteration and returns true before DMCUB consumes
the command, letting callers like dmub_abm_cacp_get_histogram() read stale
scratch_mem_fb DMA data or dc_dmub_srv_notify_az_d3_exit() access audio
hardware before D3 exit.

If a waiter is delayed while dmub_lock is released and other callers wrap
rptr a full ring (128 commands) back into [start, end),
dm_dmub_cmds_pending() also stays true.  With disable_timeout set (the
default on DCN 3.5+), that causes an infinite busy-wait; otherwise it
stalls for 500 ms and can trigger spurious DMUB failure handling.

Comparing against the existing 64-bit monotonic dmub->inbox1.num_submitted
and num_reported counters avoids both problems.

[ ... ]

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
Can dropping dmub_lock to spin on dmub_waiters let a stale
NOTIFY_IDLE(driver_idle=3D1) command run after an idle exit?

dc_dmub_srv_apply_idle_power_optimizations() sets idle_allowed =3D true and
dc_dmub_srv_notify_idle() writes ips_driver->signals to DMCUB shared
memory before calling dm_execute_dmub_cmd().  A concurrent caller without
dm->dc_lock, such as amdgpu_dm_process_dmub_aux_transfer_sync() under
dpia_aux_lock, can wake the hardware while the notify-idle caller spins:

CPU0 (dc_lock)                      CPU1 (dpia_aux_lock)
dc_dmub_srv_apply_idle_power_optimizations(..., true)
  idle_allowed =3D true
  dc_dmub_srv_notify_idle(..., true)
    ips_driver->signals =3D new_signals
    dm_execute_dmub_cmd_list()
      drops dmub_lock, spins on
      dmub_waiters
                                    dc_wake_and_execute_dmub_cmd()
                                      sees idle_allowed =3D=3D true
                                      dc_dmub_srv_exit_low_power_state()
                                        ips_driver->signals.all =3D 0
                                        NOTIFY_IDLE(driver_idle=3D0)
                                        idle_allowed =3D false
      dmub_waiters reaches 0
      queues stale NOTIFY_IDLE(1)   <-- DMCUB may power-gate while awake

Nothing stops new DM_DMUB_WAIT_TYPE_WAIT callers from incrementing
dmub_waiters while notify-idle spins, so it can also time out and return
false.  Contrary to the commit message, dc_dmub_srv_notify_idle() ignores
that return value and still sets needs_idle_wake =3D true, while
dc_allow_idle_optimizations_internal() records
idle_optimizations_allowed =3D true without rolling back
ips_driver->signals or idle_allowed, leaving driver and firmware IPS state
desynchronized.

[ ... ]

> +	adev->dm.dmub_waiters++;
> +
> +	/* Only the status read needs the lock, interrupts run between two read=
s. */
> +	for (us =3D 0;; us++) {
> +		status =3D dmub_srv_update_inbox_status(dmub);
> +		done =3D status =3D=3D DMUB_STATUS_OK &&
> +		       !dm_dmub_cmds_pending(&dmub->inbox1.rb, start, end);
> +		if (done || (!dc_dmub_srv->disable_timeout &&
> +			     (status !=3D DMUB_STATUS_OK || us >=3D DMUB_CMD_DEFAULT_MAX_WAIT=
_US)))
> +			break;
> +		spin_unlock_irqrestore(&adev->dm.dmub_lock, flags);
> +		udelay(1);
> +		spin_lock_irqsave(&adev->dm.dmub_lock, flags);
> +	}
> +	adev->dm.dmub_waiters--;

[Severity: Medium]
Can busy-spinning on dmub_waiters with udelay(1) starve a preempted waiter
on the same CPU while holding dm->dc_lock?

Because a polling caller releases dmub_lock while dmub_waiters is
incremented, it can be preempted.  If a notify-idle caller holding
dm->dc_lock (for example from amdgpu_dm_idle_worker()) then runs on the
same CPU under CONFIG_PREEMPT_NONE/CONFIG_PREEMPT_VOLUNTARY or at equal or
higher priority on PREEMPT_RT, the open-coded udelay(1) spin loop never
sleeps or yields and has no priority inheritance on dmub_waiters, so it
can spin for the full 500 ms timeout and stall display commits waiting on
dm->dc_lock.

Each 1 us iteration also bounces dmub_lock and re-evaluates the
loop-invariant dm_dmub_cmd_allows_idle(cmd, count) under the lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/09d8981f4255575a50f=
ea4604f90114c967b0ba9.1798037621.git.martin@mascha.me?part=3D1
