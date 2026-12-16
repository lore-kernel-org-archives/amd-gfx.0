Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19311606A32F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kloVNZ1z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1D86112A71;
	Wed, 16 Dec 2026 16:00:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A955112A72;
 Wed, 16 Dec 2026 16:00:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31DA942D5E;
 Wed, 16 Dec 2026 16:00:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFA41F01562;
 Wed, 16 Dec 2026 16:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436825;
 bh=vR9Sl5ttea3R5c2hgWVyDIWCIfgmDQvEhbdPTAF5Gfo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kloVNZ1zUEM3E1q7jYHnFRW8HA64E1tKe+xseOGMcnTTrWzMfMKZ8o8Mw5VjiuZVX
 yHJxW8sYk1xlNx3pkRlNMzNzjQO0nJVTbEZPpZUzCJ0QrWFQ3pLJn0YKvXUSONhaaL
 LQ6qN0MmP66A8aMeGn/tWT2vQsODhMjfM49+Nvx43mjDGWp2bnlqZVDHP7nfVef7sE
 ZDR2K7dh/ln32r/HgCDKDQeqSp0c6siL9wL+7FMQTjxsTmlHzXESwwXjUnXNcU6wwW
 VwB5qXN//M3vJ+5AVjl/s3Dl3plFFLI6GuE4aHkypVPqBX0BntOHMKGlbnr8cp/PQ0
 i9qVc0LOopgUQ==
Message-ID: <sashiko-outbox-273394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/amd/display: Bound DMUB waits when
 disable_timeout is set
To: "Ali Burak Sert" <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-dmub-bound-waits-v2-2-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
 <20261216-dmub-bound-waits-v2-2-2dbea3e09f00@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:00:24 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/amd/display: recursive dmub_lock deadlock after IPS exit
  failure
- [Medium] drm/amd/display: tight retry spin on non-timeout errors in
  dc_dmub_srv.c
- [Medium] drm/amd/display: dc_dmub_srv_is_hw_pwr_up() clears
  wait_budget_exhausted
- [Medium] drm/amd/display: IPS exit fallthrough and state drift on
  pwr_up failure
- [Medium] drm/amd/display: dc_dmub_srv_notify_idle() ignores
  wait_for_idle failure
- [Medium] drm/amd/display: shared retry deadline yields 1 us wait after
  DMUB submit
- [Medium] drm/amd/display: data race on
  dc_dmub_srv->wait_budget_exhausted
- [Medium] drm/amd/display: dc_dmub_srv_is_hw_pwr_up() resets
  wait_budget_exhausted
- [Medium] drm/amd/display: dcn35_apply_idle_power_optimizations() masks
  IPS exit failure
--

commit d2d7672c28380486c10cee0b4c3c265b0b5f1457
Author: Ali Burak Sert <lckt0@protonmail.com>

drm/amd/display: Bound DMUB waits when disable_timeout is set

This commit bounds DMUB wait retries when disable_timeout is set to a
2-second deadline shared across a submission, clamping each attempt to
the remaining budget.  Once a budget runs out, wait_budget_exhausted
falls back to single-attempt waits until DMCUB responds again.

> diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/d=
rm/amd/display/dc/dc_dmub_srv.c
> index 6ce01b1c67017..8f3326294dc5f 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
> +++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c

[ ... ]

> +static bool dc_dmub_srv_should_retry(struct dc_dmub_srv *dc_dmub_srv,
> +				     enum dmub_status status,
> +				     unsigned long long deadline_ns)
> +{
> +	if (status =3D=3D DMUB_STATUS_OK) {
> +		dc_dmub_srv->wait_budget_exhausted =3D false;
> +		return false;
> +	}
> +
> +	if (!dc_dmub_srv->disable_timeout || dc_dmub_srv->wait_budget_exhausted)
> +		return false;
> +
> +	if (dm_get_timestamp(dc_dmub_srv->ctx) < deadline_ns)
> +		return true;
> +
> +	dc_dmub_srv->wait_budget_exhausted =3D true;
> +	return false;
> +}

[Severity: Medium]
Should dc_dmub_srv_should_retry() only retry and latch
wait_budget_exhausted on DMUB_STATUS_TIMEOUT?

dmub_srv_wait_for_idle() and dmub_srv_wait_for_inbox_free() call
dmub_srv_update_inbox_status() before any udelay(), immediately returning
DMUB_STATUS_POWER_STATE_D3, DMUB_STATUS_INVALID, or DMUB_STATUS_HW_FAILURE.
When one of those is returned, such as the D3 early-exit path in
dc_dmub_srv_reg_cmd_list_queue_execute(), this loop tight-spins with no
delay for the full 2 seconds under dmub_lock with interrupts disabled and
spuriously sets wait_budget_exhausted.

[Severity: Medium]
Does clearing wait_budget_exhausted on any DMUB_STATUS_OK allow
dc_dmub_srv_is_hw_pwr_up() to re-arm the 2-second budget while DMCUB is
hung?

During dc_wake_and_execute_dmub_cmd_list() with idle_allowed set,
dc_dmub_srv_exit_low_power_state() calls dc_dmub_srv_notify_idle(dc, false),
which exhausts the 2-second budget under dmub_lock and sets
wait_budget_exhausted.  Right afterward, dc_dmub_srv_is_hw_pwr_up() polls
dmub_dcn35_is_hw_powered_up() or dmub_dcn42_is_hw_powered_up(), which only
check static DMCUB_ENABLE and DMCUB_SCRATCH0 boot bits and immediately
return DMUB_STATUS_OK, resetting wait_budget_exhausted to false.

Control then returns to dc_wake_and_execute_dmub_cmd_list(), whose main
dm_execute_dmub_cmd() call spends a second full 2-second IRQ-disabled
budget instead of falling back to a single attempt.

[ ... ]

> @@ -318,13 +404,15 @@ static void dc_dmub_srv_log_timeouts(struct dc_dmub=
_srv *dc_dmub_srv,
>  	dc_dmub_srv_log_timeout(dc_dmub_srv, &dmub->debug.latest_timeout_info, =
cmd);
>  }
> =20
> -bool dc_dmub_srv_wait_for_idle(struct dc_dmub_srv *dc_dmub_srv,
> +static bool dc_dmub_srv_wait_for_idle_deadline(struct dc_dmub_srv *dc_dm=
ub_srv,
>  		enum dm_dmub_wait_type wait_type,
>  		union dmub_rb_cmd *cmd_list,
> -		unsigned int timeout_us)
> +		unsigned int timeout_us,
> +		unsigned long long deadline_ns)

[ ... ]

>  	// Wait for DMUB to process command
>  	if (wait_type !=3D DM_DMUB_WAIT_TYPE_NO_WAIT) {
>  		do {
> -			status =3D dmub_srv_wait_for_idle(dmub, timeout_us);
> -		} while (dc_dmub_srv->disable_timeout && status !=3D DMUB_STATUS_OK);
> +			wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, timeout_us, deadline_ns);
> +			status =3D dmub_srv_wait_for_idle(dmub, wait_us);
> +		} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_ns));

[Severity: Medium]
Now that dc_dmub_srv_wait_for_idle() can return false on disable_timeout
ASICs, is it safe for dc_dmub_srv_notify_idle() to ignore its return value?

When allow_idle is true, dc_dmub_srv_notify_idle() calls
dc_dmub_srv_wait_for_idle() and discards the result, then still writes the
IPS allow bits into ips_driver->signals, queues the notify_idle command
with DM_DMUB_WAIT_TYPE_NO_WAIT, and sets needs_idle_wake while
dc_dmub_srv_apply_idle_power_optimizations() leaves idle_allowed set.  If
DMCUB was slow rather than dead, firmware can enter IPS and power-gate DCN
while earlier commands are still pending.

[ ... ]

> @@ -361,10 +462,20 @@ bool dc_dmub_srv_cmd_run(struct dc_dmub_srv *dc_dmu=
b_srv, union dmub_rb_cmd *cmd
> =20
>  bool dc_dmub_srv_cmd_run_list(struct dc_dmub_srv *dc_dmub_srv, unsigned =
int count, union dmub_rb_cmd *cmd_list, enum dm_dmub_wait_type wait_type)
>  {
> -	if (!dc_dmub_srv_cmd_list_queue_execute(dc_dmub_srv, count, cmd_list))
> +	unsigned long long deadline_ns;
> +
> +	if (!dc_dmub_srv || !dc_dmub_srv->dmub)
> +		return false;
> +
> +	/* Queueing and completion share one budget: callers hold dmub_lock acr=
oss both. */
> +	deadline_ns =3D dc_dmub_srv_retry_deadline(dc_dmub_srv);
> +
> +	if (!dc_dmub_srv_cmd_list_queue_execute_deadline(dc_dmub_srv, count, cm=
d_list,
> +							 DMUB_CMD_DEFAULT_MAX_WAIT_US, deadline_ns))
>  		return false;
> =20
> -	return dc_dmub_srv_wait_for_idle(dc_dmub_srv, wait_type, cmd_list, DMUB=
_CMD_DEFAULT_MAX_WAIT_US);
> +	return dc_dmub_srv_wait_for_idle_deadline(dc_dmub_srv, wait_type, cmd_l=
ist,
> +						  DMUB_CMD_DEFAULT_MAX_WAIT_US, deadline_ns);
>  }

[Severity: Medium]
Can sharing deadline_ns between queueing and completion give a newly
submitted command only 1 microsecond to finish?

If the queue wait succeeds right as or just after deadline_ns expires,
dc_dmub_srv_cmd_list_queue_execute_deadline() submits the new command and
returns true.  dc_dmub_srv_wait_for_idle_deadline() then calls
dc_dmub_srv_wait_us(), which sees now_ns >=3D deadline_ns and returns 1,
causing a spurious timeout while DMCUB is actively running the command and
dropping replies for DM_DMUB_WAIT_TYPE_WAIT_WITH_REPLY.

The same cliff happens between commands in
dc_dmub_srv_reg_cmd_list_queue_execute(), leaving a multi-command list
half-submitted.

[ ... ]

> @@ -1358,16 +1471,15 @@ bool dc_dmub_srv_is_hw_pwr_up(struct dc_dmub_srv =
*dc_dmub_srv, bool wait)
>  	dc_ctx =3D dc_dmub_srv->ctx;
> =20
>  	if (wait) {
> -		if (dc_dmub_srv->disable_timeout) {
> -			do {
> -				status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 500000);
> -			} while (status !=3D DMUB_STATUS_OK);
> -		} else {
> -			status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 500000);
> -			if (status !=3D DMUB_STATUS_OK) {
> -				DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n", sta=
tus);
> -				return false;
> -			}
> +		deadline_ns =3D dc_dmub_srv_retry_deadline(dc_dmub_srv);
> +		do {
> +			wait_us =3D dc_dmub_srv_wait_us(dc_dmub_srv, 500000, deadline_ns);
> +			status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, wait_us);
> +		} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, deadline_ns));
> +
> +		if (status !=3D DMUB_STATUS_OK) {
> +			DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n", stat=
us);
> +			return false;
>  		}
>  	} else
>  		return dmub_srv_is_hw_pwr_up(dc_dmub_srv->dmub);

[Severity: High]
Can a timeout here cause an immediate recursive deadlock on
adev->dm.dmub_lock?

When dc_wake_and_execute_dmub_cmd() is called while
dc->idle_optimizations_allowed is still true (for example from
amdgpu_dm_process_dmub_aux_transfer_sync()), a timeout here makes
dc_dmub_srv_apply_idle_power_optimizations() leave idle_allowed set and
decrement idle_exit_counter back to 0 (after commit "drm/amd/display:
Don't treat a failed IPS exit as complete").  The caller still proceeds
into dm_execute_dmub_cmd():

dc_wake_and_execute_dmub_cmd_list()
  dc_dmub_srv_apply_idle_power_optimizations(dc, false)
    dc_dmub_srv_is_hw_pwr_up() -> false (idle_allowed stays true,
                                         idle_exit_counter returns to 0)
  dm_execute_dmub_cmd()
    spin_lock_irqsave(&adev->dm.dmub_lock)
    dc_dmub_srv_cmd_run()
      ... -> dm_write_reg_func()
        amdgpu_dm_exit_ips_for_hw_access()   /* idle_exit_counter =3D=3D 0 =
*/
          dc_allow_idle_optimizations_internal(dc, false)
            dc_dmub_srv_exit_low_power_state()
              dc_dmub_srv_notify_idle(dc, false)
                dm_execute_dmub_cmd()
                  spin_lock_irqsave(&adev->dm.dmub_lock)  <-- deadlock

That locks up the CPU with interrupts disabled on the exact hung-DMCUB
path this change is meant to make survivable.

[Severity: Medium]
Does dc_dmub_srv_exit_low_power_state() handle a false return from the
first dc_dmub_srv_is_hw_pwr_up() call during IPS2 exit?

When that first wait times out, dc_dmub_srv_exit_low_power_state() records
powered_up =3D false but does not return early: it falls through into
dmub_srv_sync_inboxes() (which overwrites software inbox1 pointers if
powered-down MMIO reads return 0 or <=3D capacity), calls
dc_dmub_srv_notify_idle(dc, false) against powered-down hardware, and runs
a second power-up wait.  Callers such as dc_wake_and_execute_dmub_cmd_list(=
),
dc_wake_and_execute_gpint(), and dc_dmub_srv_should_detect() also proceed
into DMUB or register accesses without checking whether IPS exit succeeded.

[Severity: Medium]
Will dc_dmub_srv_is_hw_pwr_up() keep resetting wait_budget_exhausted across
IPS idle/wake cycles when DMCUB is hung on commands?

Because dmub_dcn35_is_hw_powered_up() and dmub_dcn42_is_hw_powered_up()
only check static DMCUB_ENABLE and DMCUB_SCRATCH0 boot bits, they return
true even while DMCUB firmware is hung and not advancing inbox1 rptr.
After a hung command sets wait_budget_exhausted and idle is re-allowed, the
next dc_wake_and_execute_dmub_cmd_list() calls dc_dmub_srv_is_hw_pwr_up(),
clears wait_budget_exhausted back to false, and makes the following command
spend another full 2-second IRQ-disabled retry budget under dmub_lock.

[Severity: Medium]
Does dcn35_apply_idle_power_optimizations() mask this failure from
dc_allow_idle_optimizations_internal()?

dc_dmub_srv_apply_idle_power_optimizations() returns void and
dcn35_apply_idle_power_optimizations() always returns true even when
dc_dmub_srv_exit_low_power_state() failed:

drivers/gpu/drm/amd/display/dc/core/dc.c:dc_allow_idle_optimizations_intern=
al() {
	if (allow =3D=3D dc->idle_optimizations_allowed)
		return;

	if (dc->hwss.apply_idle_power_optimizations && dc->clk_mgr !=3D NULL &&
	    dc->hwss.apply_idle_power_optimizations(dc, allow)) {
		dc->idle_optimizations_allowed =3D allow;

dc->idle_optimizations_allowed is therefore cleared to false while
dc_dmub_srv->idle_allowed remains true.  Every later
dc_exit_ips_for_hw_access() then returns early without retrying IPS exit,
touching DCN registers while hardware may still be powered down, and a
later dc_allow_idle_optimizations(dc, true) skips
dc_dmub_srv_notify_idle(dc, true) because idle_allowed is already true.

> diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h b/drivers/gpu/d=
rm/amd/display/dc/dc_dmub_srv.h
> index 6c1e1b8f6d9bd..2b030e87313ec 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
> @@ -54,6 +54,7 @@ struct dc_dmub_srv {
>  	bool needs_idle_wake;
>  	bool cursor_offload_enabled;
>  	bool disable_timeout;
> +	bool wait_budget_exhausted;
>  	bool enable_dmu_recovery;
>  };

[Severity: Medium]
Is there a data race on wait_budget_exhausted between dmub_lock-protected
command submissions and unlocked IPS waits?

wait_budget_exhausted is accessed with plain loads and stores from callers
that share no common lock:

CPU0 (dpia_aux_lock + dmub_lock)  CPU1 (dc_lock)
amdgpu_dm_execute_fused_io()      dc_dmub_srv_exit_low_power_state()
  dm_execute_dmub_cmd_list()        dc_dmub_srv_is_hw_pwr_up(..., true)
    dc_dmub_srv_should_retry()        dc_dmub_srv_should_retry()
      wait_budget_exhausted =3D true      wait_budget_exhausted =3D false
                                                      <-- data race

dc_dmub_srv_notify_idle() also calls dc_dmub_srv_wait_for_idle() without
dmub_lock.  Besides the KCSAN data race, an unlocked wait overwriting
wait_budget_exhausted with false defeats the single-attempt fallback and
makes CPUs queued on dmub_lock spend another 2-second IRQ-disabled spin.
Using READ_ONCE()/WRITE_ONCE() (or an atomic flag) and restricting which
waits update it would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dmub-bound=
-waits-v2-0-2dbea3e09f00@protonmail.com?part=3D2
