Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4BA606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 08:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBiASwFt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A16210E0DD;
	Fri, 11 Dec 2026 08:21:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B6D210E0DD
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 08:21:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DCCD04333F;
 Fri, 11 Dec 2026 08:21:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5091F00A06;
 Fri, 11 Dec 2026 08:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796977261;
 bh=X2eyZwIkaRKgT8QfyjOljMUcivTq/SUWvutTHd1xYyI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=IBiASwFt1dJk9ohw9ZDj0WLgVrpOUhUUF8E536ypC/dZqfVvFaWKtGB+wHx6qEbnF
 DwBoQzXlMKW2wG1W03Jvk8quol2NrDlKsWw9m4kszQ8Daqn6CQTJ3o349FznexT9Ch
 qOjWvhF7smWRMny/zSMdQVTrQMrtyJCnVht+DqxE9sYpaoLbToaOtcoUHjVe6oJG/v
 d88dWVGV0sXr7CVg1mmck+r+6BU0lTYpXcw96dhKv3E0l44l/qo5P8r02ZSQuH0N1/
 DypSgm5Xhb81JShoRpD2jPRYswniobjDQhC/I4NJjb7MP0Fo05zsy09UIMavXkQUzk
 w7qOhfK0gQgig==
Message-ID: <sashiko-outbox-262873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: keep the lowest UCLK unused when a
 debug bit is set
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210234223.20138-1-tribbin@gmail.com>
References: <20261210234223.20138-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:21:01 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: DCN30 dummy p-state rationale contradicts DML
  code
--

commit f86296a7361c5923312c1d5010061b486a9e52c1
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: keep the lowest UCLK unused when a debug bit is set

This commit adds the DC_DISABLE_LOWEST_UCLK (0x400000) dcdebugmask flag and
clamps DCN30 UCLK hard-min requests up to clk_table.entries[1].memclk_mhz
when the flag is set.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c=
 b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> index 80bdaf762a236..e7bea584e925b 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn30/dcn30_clk_mgr.c
> @@ -190,6 +190,35 @@ static int dcn30_get_vco_frequency_from_reg(struct c=
lk_mgr_internal *clk_mgr)
>  	return dc_fixpt_floor(pll_req);
>  }
> =20
> +static unsigned int dcn3_uclk_min_mhz(struct clk_mgr *clk_mgr_base,
> +			unsigned int requested_mhz)
> +{
> +	struct dc *dc =3D clk_mgr_base->ctx->dc;
> +	struct clk_bw_params *bw =3D clk_mgr_base->bw_params;
> +	unsigned int floor;
> +
> +	if (!dc || !dc->debug.disable_lowest_uclk)
> +		return requested_mhz;
> +
> +	if (!bw || bw->clk_table.num_entries < 2)
> +		return requested_mhz;
> +
> +	/* entry 0 is the full DRAM clock change; the table is in DPM order */
> +	floor =3D bw->clk_table.entries[1].memclk_mhz;

[Severity: Low]
Are this comment and the commit message's dummy p-state rationale accurate
for DCN30 DML?

Natural p-state validation in dcn30_internal_validate_bw() calls
update_soc_for_wm_a(), which loads the full SOC dram_clock_change_latency_us
(404 us) across all UCLK levels rather than dummy_pstate_table[0] (38 us).

dummy_pstate_table[0] is only tested in
dcn30_find_dummy_latency_index_for_fw_based_mclk_switch() after natural
p-state validation fails and fw_based_mclk_switching is enabled.

Raising entry 0 to 404 us advances dummy_latency_index to entry 1 (9 us)
without clearing fw_based_mclk_switching.  dcn20_calculate_dlg_params() then
still sets p_state_change_support, so dcn3_update_clocks() does not pin UCLK
to the top of the table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234223.2013=
8-1-tribbin@gmail.com?part=3D1
