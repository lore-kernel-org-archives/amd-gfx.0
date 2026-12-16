Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0F2606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5vMiG6X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 945EA112A74;
	Wed, 16 Dec 2026 16:00:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29181112A79;
 Wed, 16 Dec 2026 16:00:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1237744E9E;
 Wed, 16 Dec 2026 16:00:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845521F00936;
 Wed, 16 Dec 2026 16:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436851;
 bh=6tUhbH4tRx/NSOFZVmzQMEmoce3D40bW6KKhjNcyyNQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q5vMiG6XFMwABjAene0D1Pt3O3m3FdPhZOa4Kl6m3HJRoqwqjtD+SeXhHErRisbJT
 gm+GHAkw9TyfV+jPdaD/RNW8wcQYS9UJyicUjwpwBBm4EV8xm4Crw6xqxCstYSx3q6
 JNmXF+y044xq9C9/FBzk2Sztzr8U2Nrrw68vzKOksFrWFrC7qIEsi5dLTeOBYebJ57
 C3wvxjmAo1vkqmKFWVK4oioExRJugLdiH9e1P9trjcfkH8f/QXa1wvCNpNIRVEH6Ao
 sUzUOGwc2XwtC08WsVexbpXNBTDn/9Tz04EzX/VsoKU0giSQugQAq3wIRgiS9Hke68
 2NA1feJBsGavQ==
Message-ID: <sashiko-outbox-273397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/amd/display: Bound the DCN 3.5 and 4.2 SMU
 response waits
To: "Ali Burak Sert" <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-dmub-bound-waits-v2-3-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
 <20261216-dmub-bound-waits-v2-3-2dbea3e09f00@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:00:51 +0000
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amd/display: IS_SMU_TIMEOUT() 0x0 vs 0xFC mismatch in
  dcn42_smu.c
- [Medium] drm/amd/display: SMU post-send timeout returns stale arg and
  leaves busy
- [Medium] drm/amd/display: GART BO freed after timed-out SMU DRAM table
  transfer
- [Low] drm/amd/display: missing Fixes tag for 8774029f76b9 and
  inaccurate changelog
--

commit 745e966c89042d731636db4b634be8bcc351d250
Author: Ali Burak Sert <lckt0@protonmail.com>

> drm/amd/display: Bound the DCN 3.5 and 4.2 SMU response waits
>
> [Why]
> dcn35_smu_wait_for_response() and dcn42_smu_wait_for_response() poll the
> SMU response register up to max_retries times. When disable_timeout is
> set, each iteration also does:
>
>         if (clk_mgr->base.ctx->dc->debug.disable_timeout)
>                 max_retries++;
>         } while (max_retries--);
>
> The increment cancels the decrement, so the loop only exits when the SMU
> answers. If it never answers, the caller busy-waits in udelay(10)
> forever. disable_timeout is set by default on DCN 3.5, 3.6, 4.2 and 4.2b,
> so this affects production systems, not only debug builds.
>
> Removing the increment alone is not enough. The callers pass 2000000
> retries of 10 us, which is about 20 seconds per wait, and
> dcn35_smu_send_msg_with_param() waits a second time on timeout. This
> value has been in dcn35_smu.c since DCN 3.5 support was added, but it
> never had an effect because the flag cancelled it. It is above the
> 10 second hard lockup threshold, and these messages can be sent with
> interrupts disabled. The other DCN SMU helpers (dcn31, dcn314, dcn315
> and dcn316) pass 200000, about 2 seconds.
>
> [How]
> Remove the increment and use the same 200000-retry bound as the other
> DCN SMU helpers. A slow SMU is still waited for. An SMU that does not
> respond now ends the wait, and the send_msg functions take their
> existing timeout paths.
>
> The worst case for one dcn35_smu_send_msg_with_param() call becomes
> about 6 seconds: the wait before sending, the wait after sending, and
> the second wait on timeout.
>
> Fixes: cc6201b773f1 ("drm/amd/display: Add disable timeout option")
> Fixes: bd096a56da7c ("drm/amd/display: Add dcn42 DC resources")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>

[Severity: Low]
The 2000000-retry waits in dcn35_smu.c were introduced by commit
8774029f76b9 ("drm/amd/display: Add DCN35 CLK_MGR"), so this should also
carry:

  Fixes: 8774029f76b9 ("drm/amd/display: Add DCN35 CLK_MGR")

Also, the changelog states that 2000000 never had an effect because
disable_timeout cancelled it, but commit 7c70e60fbf4b ("drm/amd/display:
Disable DMCUB timeout for DCN35") did not enable disable_timeout on DCN 3.5
until nine months later, and dcn351_resource.c does not set it at all.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c b/d=
rivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
> index 9d8f81c3d3f05..66bb48c127ab4 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c

[ ... ]

> @@ -158,7 +155,7 @@ static int dcn35_smu_send_msg_with_param(struct clk_m=
gr_internal *clk_mgr,
>  	/* Trigger the message transaction by writing the message ID */
>  	REG_WRITE(MP1_SMN_C2PMSG_67, msg_id);
> =20
> -	result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 2000000);
> +	result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 200000);
> =20
>  	if (result =3D=3D VBIOSSMC_Result_Failed) {
>  		if (msg_id =3D=3D VBIOSSMC_MSG_TransferTableDram2Smu &&

[Severity: Medium]
Can bounding this wait cause a DMA use-after-free on the GART buffer passed
to TransferTableSmu2Dram?

dcn35_smu_transfer_dpm_table_smu_2_dram() and
dcn42_smu_transfer_dpm_table_smu_2_dram() return void and discard timeouts.
Their callers (dcn35_clk_mgr_construct(), dcn42_get_smu_clocks(), and
dcn42b_get_smu_clocks()) then unconditionally call dm_helpers_free_gpu_mem(=
).

With disable_timeout previously enabled by default on DCN 3.5, 3.6, 4.2,
and 4.2b, the wait never returned before PMFW finished.  Now that the wait
can expire while the mailbox command is still pending, a slow PMFW can
DMA-write to the unmapped or reused GART address.

> @@ -173,7 +170,7 @@ static int dcn35_smu_send_msg_with_param(struct clk_m=
gr_internal *clk_mgr,
> =20
>  	if (IS_SMU_TIMEOUT(result)) {
>  		ASSERT(0);
> -		result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 2000000);
> +		result =3D dcn35_smu_wait_for_response(clk_mgr, 10, 200000);
>  		//dm_helpers_smu_timeout(CTX, msg_id, param, 10 * 200000);
>  		DC_LOG_WARNING("SMU response after wait: %d, msg id =3D %d\n", result,=
 msg_id);
>  	}

[Severity: Medium]
When the post-send wait still times out here, does falling through to
REG_READ(MP1_SMN_C2PMSG_83) return the caller's own input parameter instead
of an error?

Both dcn35_smu_send_msg_with_param() and dcn42_smu_send_msg_with_param()
fall through without returning -1 or resetting the response register.  In
dcn42_smu_set_df_cstate_disable(), checking retv !=3D -1 treats the echoed 0
or 1 as success, causing dcn42_notify_cstate_disable() to skip retries.

Leaving the response register busy also causes later SMU calls to fail their
pre-send wait and return -1, which dcn35_clk_mgr_construct() treats as a
valid smu_ver and dcn35_smu_get_dprefclk() scales to -1000 kHz.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c b/d=
rivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
> index 5e8d979f25f08..7f994a3f547ad 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c

[ ... ]

> @@ -162,7 +159,7 @@ static int dcn42_smu_send_msg_with_param(struct clk_m=
gr_internal *clk_mgr,
> =20
>  	if (IS_SMU_TIMEOUT(result)) {
>  		ASSERT(0);
> -		result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 2000000);
> +		result =3D dcn42_smu_wait_for_response(clk_mgr, 10, 200000);
>  		//dm_helpers_smu_timeout(CTX, msg_id, param, 10 * 200000);
>  		DC_LOG_WARNING("SMU response after wait: %d, msg id =3D %d\n", result,=
 msg_id);
>  	}

[Severity: Medium]
Will this IS_SMU_TIMEOUT(result) branch ever be entered on DCN 4.2?

dcn42_smu_send_msg_with_param() initializes DAL_RESP_REG to
DALSMC_Result_CmdRejectedBusy (0xFC) and dcn42_smu_wait_for_response() polls
while it equals 0xFC, so a timeout returns 0xFC.  However, IS_SMU_TIMEOUT()
in dm_helpers.h checks result =3D=3D 0x0.

As a result, a DCN 4.2 post-send timeout bypasses ASSERT(0), this second
wait, and DC_LOG_WARNING(), silently falling through to return DAL_ARG_REG
instead of taking the timeout path described in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dmub-bound=
-waits-v2-0-2dbea3e09f00@protonmail.com?part=3D3
