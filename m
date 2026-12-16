Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53320606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJwAbows
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1984112A5A;
	Wed, 16 Dec 2026 15:53:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C958112A59;
 Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A2D576296C;
 Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E39F1F00936;
 Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436383;
 bh=1NpHuvgpmT9i7462D7J/WFp/SRDRvU4KVu1toRFAdcQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JJwAbowsTIfp+EOps8nEZij2QPa4zxNUhyQR6OhTKsYsKv+tB9V/V4tSzlOzTyYD9
 /FCAIqHkTO5ZzCf5UqdHUeNrVXPA4LIra8ThYcVSmuedMjaYKqxHSrSr+z6lcgtIRc
 tnpGK/DXyR1royrjxU350rRmIS/dMkJQI+dBwhg6e+8nS8YfWek4IVRxpwUgOV34lk
 pAYWguxfNd0WWbSpesh8gQMj81DuEFKmZSktpd1qi1JtrIeBdmjDEqbc5s2N1enWQf
 MRGNLrMKIj4WXhvTLy8nN366FPV9+OMgSMN98AdviWlK67bPM9jTWcatoYLV9rdfzp
 VegCi7dyomHYA==
Message-ID: <sashiko-outbox-273372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] drm/amd/display: Don't treat a failed IPS exit
 as complete
To: "Ali Burak Sert" <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-dmub-bound-waits-v2-1-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
 <20261216-dmub-bound-waits-v2-1-2dbea3e09f00@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:53:02 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amd/display: recursive dmub_lock deadlock after failed IPS
  exit
- [High] drm/amd/display: repeated IPS exit busy-wait amplification in
  GPINT loops
- [High] drm/amd/display: DMUB wake helpers deadlock and access HW on
  failed IPS exit
- [Medium] drm/amd/display: idle_optimizations_allowed desyncs on failed
  IPS exit
- [Medium] drm/amd/display: missing early return on first hw_pwr_up
  failure
- [Medium] drm/amd/display: allow_idle=3Dtrue no-ops after failed IPS exit
  clears signals
- [Low] drm/amd/display: missing Fixes trailer for unconditional
  idle_allowed clear
--

commit 16959bc89c8deef428138b93c32b15d0d19676ac
Author: Ali Burak Sert <lckt0@protonmail.com>

> drm/amd/display: Don't treat a failed IPS exit as complete
>
> [Why]
> dc_dmub_srv_exit_low_power_state() waits twice for DMCUB to report the
> hardware as powered up, through dc_dmub_srv_is_hw_pwr_up(dc_dmub_srv,
> true). If that fails it only hits ASSERT(0), and
> dc_dmub_srv_apply_idle_power_optimizations() then clears idle_allowed as
> if the exit had succeeded. Later hardware accesses skip the exit
> sequence and touch DCN while it may still be powered down.
>
> On ASICs that set debug.disable_timeout (DCN 3.5, 3.6, 4.2 and 4.2b)
> the wait cannot fail today, because it retries until DMCUB answers. The
> next patch bounds that wait, which makes this failure path reachable.
>
> [How]
> Return whether the hardware was reported as powered up. If it was not,
> leave idle_allowed set so that the next hardware access runs the exit
> sequence again. The existing comment already notes that the sequence is
> safe to run more than once.
>
> Nothing changes when DMCUB powers up normally.
>
> Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>

[Severity: Low]
This fixes a bug already reachable on DCN 3.5.1, where IPS is enabled
without setting debug.disable_timeout.  Should this include:

  Fixes: 8e57c06bf4b0 ("drm/amd/display: Refactor DMCUB enter/exit idle int=
erface")

> diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/d=
rm/amd/display/dc/dc_dmub_srv.c
> index 220e3fc34f3fe..6ce01b1c67017 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
> +++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c

[ ... ]

> @@ -1600,8 +1605,10 @@ static void dc_dmub_srv_exit_low_power_state(const=
 struct dc *dc)
>  					ips_fw->signals.bits.ips1_commit,
>  					ips_fw->signals.bits.ips2_commit);
> =20
> -				if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true))
> +				if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true)) {
>  					ASSERT(0);
> +					powered_up =3D false;
> +				}
> =20
>  				DC_LOG_IPS(
>  					"resync inbox1 (ips1_commit=3D%u ips2_commit=3D%u)",

[Severity: Medium]
Should dc_dmub_srv_exit_low_power_state() return false right away when
this first dc_dmub_srv_is_hw_pwr_up() check fails?

Falling through runs dmub_srv_sync_inboxes() on unpowered hardware (which
can overwrite software inbox1 pointers with 0 or drop
DMUB_STATUS_HW_FAILURE), submits a synchronous dc_dmub_srv_notify_idle()
command under spinlock_irqsave(&adev->dm.dmub_lock) that busy-waits 500 ms
with IRQs off, enters the unbounded ips1_commit poll, and repeats the
500 ms power-up poll at the end of the function.

Conversely, if DMCUB finishes powering up before the final check succeeds,
powered_up stays latched to false and the function reports failure even
though hardware is up.

[ ... ]

> @@ -1737,17 +1748,21 @@ void dc_dmub_srv_apply_idle_power_optimizations(c=
onst struct dc *dc, bool allow_
>  	if (!allow_idle) {
>  		dc_dmub_srv->idle_exit_counter +=3D 1;
> =20
> -		dc_dmub_srv_exit_low_power_state(dc);
>  		/*
>  		 * Idle is considered fully exited only after the sequence above
>  		 * fully completes. If we have a race of two threads exiting
>  		 * at the same time then it's safe to perform the sequence
>  		 * twice as long as we're not re-entering.
>  		 *
> +		 * If DMCUB did not report the hardware as powered up, idle is
> +		 * left allowed so that the next hardware access runs the exit
> +		 * sequence again instead of assuming it succeeded.
> +		 *
>  		 * Infinite command submission is avoided by using the
>  		 * dm_execute_dmub_cmd submission instead of the "wake" helpers.
>  		 */
> -		dc_dmub_srv->idle_allowed =3D false;
> +		if (dc_dmub_srv_exit_low_power_state(dc))
> +			dc_dmub_srv->idle_allowed =3D false;
> =20
>  		dc_dmub_srv->idle_exit_counter -=3D 1;
>  		if (dc_dmub_srv->idle_exit_counter < 0) {

[Severity: High]
Can leaving idle_allowed set after a failed exit cause a self-deadlock on
adev->dm.dmub_lock?

When dc_wake_and_execute_dmub_cmd_list() is called while IPS is active
(for example from dc_process_dmub_aux_transfer_async()), it calls
dc_dmub_srv_apply_idle_power_optimizations(ctx->dc, false) directly
without clearing dc->idle_optimizations_allowed.  If the exit fails,
idle_allowed stays true while idle_exit_counter drops back to 0:

dc_wake_and_execute_dmub_cmd_list()
  dc_dmub_srv_apply_idle_power_optimizations(dc, false)
    dc_dmub_srv_exit_low_power_state() -> false (idle_allowed stays true)
    idle_exit_counter -> 0
  dm_execute_dmub_cmd()
    lock(&adev->dm.dmub_lock)
    ... -> dmub_dcn35_set_inbox1_wptr() -> dm_write_reg_func()
      amdgpu_dm_exit_ips_for_hw_access()
        dc_exit_ips_for_hw_access()
          dc_dmub_srv_apply_idle_power_optimizations(dc, false)
            dc_dmub_srv_exit_low_power_state()
              dc_dmub_srv_notify_idle(dc, false)
                dm_execute_dmub_cmd()
                  lock(&adev->dm.dmub_lock)  <-- self-deadlock

Previously, idle_allowed was cleared before dm_execute_dmub_cmd() ran, so
the re-entrant call returned early.  With idle_allowed left true, the same
CPU tries to re-acquire adev->dm.dmub_lock with IRQs disabled and hangs.

[Severity: High]
Should the DMUB wake helpers bail out instead of touching hardware when
dc_dmub_srv_apply_idle_power_optimizations() leaves idle_allowed set?

Because dc_dmub_srv_apply_idle_power_optimizations() returns void,
dc_wake_and_execute_dmub_cmd_list() proceeds into dm_execute_dmub_cmd()
(hitting the dmub_lock self-deadlock), dc_wake_and_execute_gpint() still
sends GPINT MMIO commands via dc_dmub_execute_gpint(), and
dc_dmub_srv_should_detect() still reads DMCUB_SCRATCH0 via
dmub_srv_should_detect() even though DMCUB did not report hardware up.

Returning whether the exit succeeded or checking dc_dmub_srv->idle_allowed
in those wake helpers would avoid both the deadlock and unguarded MMIO on
powered-down hardware.

[Severity: High]
Can leaving idle_allowed set without a retry cap turn GPINT polling loops
into multi-minute CPU lockups?

Previously, a failed IPS exit cleared idle_allowed, so the 1001 retries in
dmub_psr_get_state() only spent 30 us per dc_wake_and_execute_gpint()
attempt (~30 ms total).  Now every retry re-enters
dc_dmub_srv_exit_low_power_state(), spending up to 500 ms in udelay(1)
under spinlock_irqsave(&adev->dm.dmub_lock) inside
dc_dmub_srv_notify_idle(dc, false) plus another 500 ms in udelay(100)
inside dmub_srv_wait_for_hw_pwr_up().

That stretches dmub_psr_get_state() to ~16.7 minutes of non-yielding
busy-waits, and callers like dmub_psr_enable() wrap it in a 1001-iteration
outer loop while holding dm->dc_lock, triggering softlockups and
hardlockups.

[Severity: Medium]
Does dc->idle_optimizations_allowed still get cleared when IPS exit fails,
bypassing the retry on later DC hardware accesses?

dcn35_apply_idle_power_optimizations() calls
dc_dmub_srv_apply_idle_power_optimizations() and unconditionally returns
true.  dc_allow_idle_optimizations_internal() then sets
dc->idle_optimizations_allowed =3D false, so subsequent
dc_exit_ips_for_hw_access() and dc_allow_idle_optimizations(dc, false)
calls (such as from amdgpu_dm_backlight_set_level()) return early at
if (allow =3D=3D dc->idle_optimizations_allowed) without retrying the exit.

[Severity: Medium]
Does leaving idle_allowed set after clearing ips_driver->signals prevent
future IPS re-entry?

Before checking dc_dmub_srv_is_hw_pwr_up(),
dc_dmub_srv_exit_low_power_state() zeroes ips_driver->signals.all and
sends dc_dmub_srv_notify_idle(dc, false).  When the exit returns false and
idle_allowed stays true, a later
dc_dmub_srv_apply_idle_power_optimizations(dc, true) returns early at
if (dc_dmub_srv->idle_allowed =3D=3D allow_idle), so ips_driver->signals is
never repopulated and firmware cannot re-enter IPS until a later exit
succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dmub-bound=
-waits-v2-0-2dbea3e09f00@protonmail.com?part=3D1
