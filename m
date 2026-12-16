Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84965606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXVHloEf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3BA4112A18;
	Wed, 16 Dec 2026 15:15:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D762112A14;
 Wed, 16 Dec 2026 15:15:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1BED66288F;
 Wed, 16 Dec 2026 15:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5AE1F00936;
 Wed, 16 Dec 2026 15:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797434102;
 bh=NkslqbQioFiQp/SUrsTxFfxtH5LcD8wMl8HDqOtbvxc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EXVHloEfWEbw6kGXV1kUzgAsWQX/o54mC8g/IbDcxaO7qwjKYKs0x+QrzblhiPpnX
 B02j1n34kRCMnJCNidgEoe210SOv4veV/MF15JS8gxABCMBLdv7dDlNIrfbYT4F/S9
 3ppgEUHrMkvVZIBkEUPCjMM3Q4ci5rXEhbbgGja3jTUdbl0OxMKGXRPd1u/FnRAabQ
 QXtR7MYIonFv214u9iWoZU4PEgHcu37o7nn7uqnuXYPEyPFJynqJE6nAk8fNpuHNEt
 5VkVMnRF4PeVPbTAhYeAwjyVKpOfih03r1yE9QZKCatZCxFM8XwfSlh2060mp/hwv+
 65cotvyY6421Q==
Message-ID: <sashiko-outbox-273279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amd/display: Bound DMUB waits when
 disable_timeout is set
To: "Ali Burak Sert" <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-dmub-bound-waits-v1-1-535d96192bb2@protonmail.com>
References: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
 <20261216-dmub-bound-waits-v1-1-535d96192bb2@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:15:02 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amd/display: DMUB retry budget overshoots and multiplies
  under dmub_lock
- [Medium] drm/amd/display: IPS exit ignores dc_dmub_srv_is_hw_pwr_up()
  failure
- [Low] drm/amd/display: commit message misstates default DMUB timeout
  as 100 ms
--

commit a6b2fe3a18b04693dcb77963d0b9a862cc4050ba
Author: Ali Burak Sert <lckt0@protonmail.com>

drm/amd/display: Bound DMUB waits when disable_timeout is set

This commit adds a 2-second retry budget to the DMUB wait loops in
dc_dmub_srv.c when disable_timeout is set, so unresponsive DMCUB firmware
exits through the existing error paths instead of spinning indefinitely.

> The budget is measured in time, not in retries, because the call sites
> pass different per-call timeouts (100 ms by default, 500 ms for the
> hardware power-up wait, and caller-provided values through
> dc_dmub_srv_cmd_list_queue_execute_timeout()). 2 seconds is 20 times the
> default timeout, so the slow responses that the original commit was
> written for are still waited out.

[Severity: Low]
Does this commit message state the right default timeout?
DMUB_CMD_DEFAULT_MAX_WAIT_US in dc_dmub_srv.h is 500000 (500 ms), not
100 ms, so 2 seconds is 4 times the default timeout rather than 20 times.

> diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/d=
rm/amd/display/dc/dc_dmub_srv.c
> index 220e3fc34f3fe..254d105c7b9da 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
> +++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
> @@ -41,6 +41,30 @@
>  #define DC_LOGGER CTX->logger
>  #define GPINT_RETRY_NUM 20
> =20
> +/*
> + * When disable_timeout is set, a DMUB wait that times out is retried in=
stead
> + * of failing, because DMCUB can legitimately take longer than the per-c=
all
> + * timeout and proceeding while it is still busy races with IPS. The ret=
ries
> + * are bounded so that a DMCUB that has stopped responding is reported t=
hrough
> + * the existing error paths instead of spinning forever. The bound is far
> + * above any observed legitimate latency and well below the hard lockup
> + * threshold, since some of these waits run with interrupts disabled.
> + */
> +#define DC_DMUB_RETRY_BUDGET_NS 2000000000ULL
> +
> +static bool dc_dmub_srv_should_retry(const struct dc_dmub_srv *dc_dmub_s=
rv,
> +				     enum dmub_status status,
> +				     unsigned long long start_ns)
> +{
> +	struct dc_context *ctx =3D dc_dmub_srv->ctx;
> +
> +	if (!dc_dmub_srv->disable_timeout || status =3D=3D DMUB_STATUS_OK)
> +		return false;
> +
> +	return dm_get_elapse_time_in_ns(ctx, dm_get_timestamp(ctx), start_ns) <
> +	       DC_DMUB_RETRY_BUDGET_NS;
> +}

[Severity: Medium]
Can this still hold adev->dm.dmub_lock with interrupts disabled long enough
to trigger the 10-second NMI hard lockup detector?

dc_dmub_srv_should_retry() only checks elapsed time after each full wait
call returns without clamping the next call's timeout_us to the remaining
budget.  Because dmub_srv_wait_for_idle() runs 500,000 iterations of MMIO
reads plus udelay(1) per default call, each call takes more than 500 ms
wall-clock, so a wait finishing just under 2 s launches another full call
and overshoots to 2.5-3.5+ s.

On top of that, dm_execute_dmub_cmd_list() holds spinlock_irqsave on
dmub_lock across dc_dmub_srv_cmd_run_list(), which chains
dc_dmub_srv_cmd_list_queue_execute() and dc_dmub_srv_wait_for_idle() with
separate start_ns budgets, and both queue-execute helpers reset start_ns on
each command in the list.  A second CPU entering dm_execute_dmub_cmd_list()
from a path without dc_lock disables local IRQs before spinning on
dmub_lock for the first CPU's entire hold time and then runs its own fresh
budget, stacking IRQ-disabled time past the hard lockup threshold.

Sharing a single deadline across the dmub_lock critical section and
clamping each wait's timeout_us to the remaining budget would keep the
IRQ-disabled hold time bounded.

[ ... ]

> @@ -1358,16 +1391,14 @@ bool dc_dmub_srv_is_hw_pwr_up(struct dc_dmub_srv =
*dc_dmub_srv, bool wait)
>  	dc_ctx =3D dc_dmub_srv->ctx;
> =20
>  	if (wait) {
> -		if (dc_dmub_srv->disable_timeout) {
> -			do {
> -				status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 500000);
> -			} while (status !=3D DMUB_STATUS_OK);
> -		} else {
> +		start_ns =3D dm_get_timestamp(dc_ctx);
> +		do {
>  			status =3D dmub_srv_wait_for_hw_pwr_up(dc_dmub_srv->dmub, 500000);
> -			if (status !=3D DMUB_STATUS_OK) {
> -				DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n", sta=
tus);
> -				return false;
> -			}
> +		} while (dc_dmub_srv_should_retry(dc_dmub_srv, status, start_ns));
> +
> +		if (status !=3D DMUB_STATUS_OK) {
> +			DC_ERROR("Error querying DMUB hw power up status: error=3D%d\n", stat=
us);
> +			return false;
>  		}
>  	} else
>  		return dmub_srv_is_hw_pwr_up(dc_dmub_srv->dmub);

[Severity: Medium]
Does returning false here leave callers accessing powered-down hardware?

Previously, disable_timeout was unconditionally true on all four ASICs
implementing is_hw_powered_up (DCN 3.5, 3.6, 4.2 and 4.2b), so
dc_dmub_srv_is_hw_pwr_up(..., true) never returned false.  Its only callers
in dc_dmub_srv_exit_low_power_state() only execute ASSERT(0) on a false
return and fall through to dmub_srv_sync_inboxes(),
dc_dmub_srv_notify_idle(), and a second dc_dmub_srv_is_hw_pwr_up() wait.

Because dc_dmub_srv_exit_low_power_state() returns void,
dc_dmub_srv_apply_idle_power_optimizations() then unconditionally clears
dc_dmub_srv->idle_allowed =3D false, allowing subsequent DCN MMIO and DMUB
accesses to run against powered-down hardware without retrying IPS wake.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dmub-bound=
-waits-v1-0-535d96192bb2@protonmail.com?part=3D1
