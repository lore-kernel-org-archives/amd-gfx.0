Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F179E606A336
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzbp2SUu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AA7B10EC7D;
	Wed,  9 Dec 2026 19:39:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F9BC10EC7D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:39:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 58E2341F40;
 Wed,  9 Dec 2026 19:39:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9681F00936;
 Wed,  9 Dec 2026 19:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845158;
 bh=39QUxUZyNeqrzHs5W5AOEaNwU8DK/zpqZ9aIcYnhvbM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mzbp2SUueKwzQXd4CW7EGHnk8+QtKG/+PlM0j2bCLTpkyr0nvbjriKzhSlE538oA9
 leyKXGrl7iEA05NazRXdTFKUViVhzi8B01wObnqyjkGqiSBu1NEwYllYuu6OGMA7Uo
 tPZ7Zqa5kVxKOomCflnftG464jovmZd2Y/0OdjNxuYI9sOgIvPrC+YtD4wn9TUeLV/
 kh3ivjZLenEB9uq9JgERuP/RnCs/Cce9i6aMS6tD31rhwM3WX8GMYWoJIPu26RVpbZ
 Fmk60WzuVXGvqnkXSFheUxHdPDLLfFPiH5iB3h+hEh+Lk/x885fhvQO4WxOe9BJaxd
 oaeDkVq1I0Abg==
Message-ID: <sashiko-outbox-259518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/52] drm/amd/display: Correct pg_status check
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-25-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-25-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:39:17 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amd/display: stale PG enable cache blocks DCN42
  power-down
- [Medium] drm/amd/display: dcn42 PG status read clears
  idle_optimizations_allowed
- [Low] drm/amd/display: missing Fixes trailers in DCN42 PG bug-fix
  commit
--

commit 6cc29242dfd83eb5d3293ffe1037cdb5014382c4
Author: Charlene Liu <Charlene.Liu@amd.com>

> drm/amd/display: Correct pg_status check
>
> [why]
> The PG control code treated any non-zero DOMAIN_PGFSM_PWR_STATUS as
> powered off and tracked the requested power state rather than the
> state the hardware actually reached. As a result, pipes could be left
> power gated when they need to be ungated, and registers of gated
> blocks could be accessed.
>
> DOMAIN_PGFSM_PWR_STATUS has 4 states:
> power on (0)
> power on in progress (1)
> power off (2)
> power off in progress (3)
>
> [how]
> - Add an enum for the 4 PGFSM power status values and read back the
>   full status for each power domain.
> - Only issue a PG request when the domain is not already in the
>   requested state. While idle optimizations are allowed, defer power
>   down to IPS, but still power up blocks that are about to be
>   programmed (logging a warning).
> - Track the PG state read back from hardware after each request
>   instead of the requested state, and log an error if the domain did
>   not reach the requested state.
> - Raise the HUBP/DPP and DSC REG_WAIT timeouts from 1000 to 10000.
> - In dcn42_init_hw(), power up DCHUBBUB/DCHVM and all HUBP/DPP domains
>   before they are programmed, in case a previous driver instance left
>   them power gated.
> - Add dcn42_get_underflow_debug_data(), dcn42_get_dcc_en_bits() and
>   dcn42_clear_status_bits() hooks that skip power gated HUBP/DPP/DSC
>   blocks instead of accessing their registers.
>
> Cc: Roman Li <roman.li@amd.com>
> Signed-off-by: Charlene Liu <Charlene.Liu@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes DCN42 power-gating status checks, state tracking, and skip logic.
Should it include Fixes trailers for the introducing commits?

  Fixes: bd096a56da7c ("drm/amd/display: Add dcn42 DC resources")
  Fixes: 19e01bbaa1e5 ("drm/amd/display: Refactor Driver PG's skip PG logic=
")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c b/dr=
ivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
> index ef389687af03d..080e71e87ecf5 100644
> --- a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
> +++ b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c
> @@ -62,25 +62,54 @@ static void pg_cntl42_restore_global_fgcg_rep(struct =
pg_cntl *pg_cntl,
>  	REG_UPDATE(AZ_CLOCK_CNTL, AZ_GLOBAL_FGCG_REP_DIS, state->az_rep_fgcg);
>  }
> =20
> -static bool should_skip_pg_control(bool dc_in_idle_opt, bool power_on, b=
ool block_enabled)
> +/*
> + * Return true if a PG request must be issued to move a domain currently=
 in
> + * @status to the requested power state. While idle optimizations are al=
lowed,
> + * IPS owns power gating so power down is deferred to it. Power up is st=
ill
> + * requested because the caller is about to program the block.
> + */
> +static bool pg_cntl42_need_pg_request(struct pg_cntl *pg_cntl, const cha=
r *block,
> +		unsigned int inst, bool power_on, enum dcn42_pgfsm_pwr_status status)
>  {
> -	if (dc_in_idle_opt)
> -		return true;
> +	if (power_on) {
> +		if (status =3D=3D DCN42_PGFSM_PWR_STATUS_ON)
> +			return false;
> =20
> -	if (power_on && block_enabled)
> -		return true;
> +		if (pg_cntl->ctx->dc->idle_optimizations_allowed)
> +			DC_LOG_WARNING("%s %u: power up requested while idle optimizations ar=
e allowed, PGFSM_PWR_STATUS=3D%d\n",
> +					block, inst, status);
> =20
> -	if (!power_on && !block_enabled)
>  		return true;
> +	}
> =20
> -	return false;
> +	if (pg_cntl->ctx->dc->idle_optimizations_allowed)
> +		return false;
> +
> +	return status !=3D DCN42_PGFSM_PWR_STATUS_OFF;
>  }

[Severity: Medium]
Can pg_cntl42_need_pg_request() ever see idle_optimizations_allowed set when
called from pg_cntl42_*_pg_control()?

All seven pg_cntl42_*_pg_control() callers evaluate pg_cntl42_*_pwr_status()
as an argument before entering pg_cntl42_need_pg_request().  That REG_GET()
calls dm_read_reg_func() -> amdgpu_dm_exit_ips_for_hw_access() ->
dc_allow_idle_optimizations_internal(dc, false, ...), which exits IPS and
clears dc->idle_optimizations_allowed on DCN42/DCN42B.

As a result, power-down calls made while idle optimizations are allowed
(for instance via dc_stream_remove_writeback() -> update_bandwidth() ->
dcn42_prepare_bandwidth()) force an IPS exit and run driver PG instead of
deferring to IPS, and the new power-up DC_LOG_WARNING is unreachable when
dmub_srv is active.  Checking or capturing idle_optimizations_allowed before
reading DOMAINx_PG_STATUS would avoid this.

> +/*
> + * Check the PGFSM status read back after a PG request. Returns true if =
the
> + * domain is powered on so callers track the real HW state, not the requ=
est.
> + */
> +static bool pg_cntl42_check_pg_result(struct pg_cntl *pg_cntl, const cha=
r *block,
> +		unsigned int inst, bool power_on, enum dcn42_pgfsm_pwr_status status)
> +{
> +	enum dcn42_pgfsm_pwr_status expected =3D power_on ?
> +			DCN42_PGFSM_PWR_STATUS_ON : DCN42_PGFSM_PWR_STATUS_OFF;
> =20
> -static bool pg_cntl42_dsc_pg_status(struct pg_cntl *pg_cntl, unsigned in=
t dsc_inst)
> +	if (status !=3D expected)
> +		DC_LOG_ERROR("%s %u: failed to power %s, PGFSM_PWR_STATUS=3D%d\n",
> +				block, inst, power_on ? "on" : "off", status);
> +
> +	return status =3D=3D DCN42_PGFSM_PWR_STATUS_ON;
> +}

[Severity: Medium]
Can a REG_WAIT timeout leave pg_res_enable stale and block subsequent
power-downs of DOMAIN22 and DOMAIN23?

If a power-up request times out while hardware is still in
DCN42_PGFSM_PWR_STATUS_ON_IN_PROGRESS (DOMAIN22 and DOMAIN23 still use a
1000-try timeout), pg_cntl42_check_pg_result() returns false and writes fal=
se
into pg_res_enable[].  Once the domain finishes powering on, later power-up
calls observe DCN42_PGFSM_PWR_STATUS_ON and return early from
pg_cntl42_need_pg_request() without resyncing pg_res_enable[] to true.

On any later power-down call, pg_cntl42_mem_pg_control() and
pg_cntl42_io_clk_pg_control() then hit their !pg_cntl->pg_res_enable[...]
guard and return early, leaving DCHUBBUB/DCHVM or DCCG/DCIO/DCOH ungated
until the next pg_cntl42_init_pg_status().  A power-down timeout in
DCN42_PGFSM_PWR_STATUS_OFF_IN_PROGRESS hits the same guard on retry, and the
other pg_cntl42_*_pg_control() functions similarly leave their cached
pg_res_enable/pg_pipe_res_enable flags stale on early return.  Resyncing the
cached enable state from the readback hardware status on the early-return
path (and not blocking power-down retries on a stale false cache) would
prevent this desynchronization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D24
