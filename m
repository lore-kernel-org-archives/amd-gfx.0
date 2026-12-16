Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68751606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6J1qD4Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06DD6112A1A;
	Wed, 16 Dec 2026 15:15:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F565112A26;
 Wed, 16 Dec 2026 15:15:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 22E1C628CE;
 Wed, 16 Dec 2026 15:15:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B4F1F01565;
 Wed, 16 Dec 2026 15:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797434124;
 bh=Hy5K4JeqlmlDA/dwQf+fl+RdMg+OhevuB1YJvyZ1NpQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E6J1qD4ZvWRTFKfdf26Eha5EkHveVDvPfM5S2f2+FlKQo9SAQjpHdMSKgwskzGiSK
 93/FubwzIPXyGUrcSSudRP4iqcsKK2ojRisjVSFIyiiLps4FfVVMqvKpu3acjt7LR0
 WySyPXd5q4jIOkqF+3wPX02c2IarMNURGW7dwPeQo0qaCFQxTRc6QIWHa1YY9T6pqN
 xqD39ueWPdWiduOfJ19pcZOfY9JsG8h1AtQlz4ifNneXiMviWbpgAjzF8JOrBYky9k
 71H2i4I4yI2jp7BIMCz/vkUN6461BGWadGrnzi8d2+cQN6Jv9nBZR5Y9lfqbcfSpnn
 mDQs/T7F+1raQ==
Message-ID: <sashiko-outbox-273281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amd/display: Stop disable_timeout from
 cancelling the SMU retry count
To: "Ali Burak Sert" <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-dmub-bound-waits-v1-2-535d96192bb2@protonmail.com>
References: <20261216-dmub-bound-waits-v1-0-535d96192bb2@protonmail.com>
 <20261216-dmub-bound-waits-v1-2-535d96192bb2@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:15:24 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amd/display: 20s-40s SMU udelay spin and wrong retry
  bound claim
- [Medium] drm/amd/display: IS_SMU_TIMEOUT() 0x0 vs 0xFC mismatch in
  dcn42_smu.c
- [Medium] drm/amd/display: SMU post-send timeout returns stale arg and
  leaves busy
- [Low] drm/amd/display: missing Fixes trailer for dcn42_smu.c
--

commit 1928840f5dcef74adb9f79d14697a54a1d844669
Author: Ali Burak Sert <lckt0@protonmail.com>

> drm/amd/display: Stop disable_timeout from cancelling the SMU retry count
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
> answers. If the SMU never answers, the calling thread spins forever
> inside udelay(), and the IS_SMU_TIMEOUT() handling in the send_msg
> functions can never run.
>
> disable_timeout is set by default on DCN 3.5, 3.6, 4.2 and 4.2b, so this
> is the behaviour on production systems, not only on debug builds.
>
> [How]
> Remove the increment. The loop is then bounded by the max_retries value
> that the callers already pass (2000000 polls of 10 us). This is the same
> bound that every other DCN SMU wait (dcn31, dcn314, dcn315, dcn316 and
> others) already uses. A slow SMU is still waited for. An SMU that does
> not respond is reported through the existing paths instead of hanging
> the system.
>
> Fixes: cc6201b773f1 ("drm/amd/display: Add disable timeout option")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>

[Severity: Low]
This patch also fixes dcn42_smu.c, which was introduced separately from
cc6201b773f1 ("drm/amd/display: Add disable timeout option").  Should this
also include:

  Fixes: bd096a56da7c ("drm/amd/display: Add dcn42 DC resources")

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c b/d=
rivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
> index 9d8f81c3d3f05..4c9357e006730 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn35/dcn35_smu.c
> @@ -125,9 +125,6 @@ static uint32_t dcn35_smu_wait_for_response(struct cl=
k_mgr_internal *clk_mgr, un
>  			msleep(delay_us/1000);
>  		else if (delay_us > 0)
>  			udelay(delay_us);
> -
> -		if (clk_mgr->base.ctx->dc->debug.disable_timeout)
> -			max_retries++;
>  	} while (max_retries--);
> =20
>  	return res_val;

[Severity: Medium]
Does removing max_retries++ still leave 20 to 40+ seconds of uninterrupted
udelay(10) busy-waiting on an SMU timeout?

dcn35_smu_send_msg_with_param() and dcn42_smu_send_msg_with_param() pass
2000000 retries of 10 us (~20 s), and dcn35_smu_send_msg_with_param() runs a
second 2000000-retry wait inside IS_SMU_TIMEOUT().  Because delay_us is 10,
the loop never sleeps or yields.

On DCN 3.5 this is reachable with IRQs disabled under event_lock via
amdgpu_dm_commit_planes() -> dc_stream_adjust_vmin_vmax() ->
dc_exit_ips_for_hw_access() -> dc_dmub_srv_exit_low_power_state(), exceeding
the 10-second NMI hardlockup watchdog.

The commit message also states that 2000000 polls of 10 us is the same bound
other DCN SMU waits (dcn31, dcn314, dcn315, dcn316) use, whereas those
drivers pass 200000 (2 seconds) and do not repeat the wait inside
IS_SMU_TIMEOUT().

[Severity: Medium]
When dcn35_smu_send_msg_with_param() or dcn42_smu_send_msg_with_param() tim=
es
out after sending a message, does it fall through and return the stale
argument register as a successful result?

Neither function returns -1 on a post-send timeout and both leave the
response register stuck busy, so callers get their own input param back from
MP1_SMN_C2PMSG_83 or DAL_ARG_REG.  dcn42_smu_set_df_cstate_disable() checks
retv !=3D -1 and falsely treats that stale value as PMFW acknowledgement.

Because the response register stays busy, later SMU calls time out in their
pre-send wait and return -1, which callers mishandle:
dcn35_clk_mgr_construct() treats -1 as a valid smu_ver (setting
smu_present =3D true), and dcn35_smu_get_dprefclk() returns -1000 kHz.

> diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c b/d=
rivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
> index 5e8d979f25f08..8ba849de16e10 100644
> --- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
> +++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn42/dcn42_smu.c
> @@ -117,9 +117,6 @@ static uint32_t dcn42_smu_wait_for_response(struct cl=
k_mgr_internal *clk_mgr,
>  			msleep(delay_us/1000);
>  		else if (delay_us > 0)
>  			udelay(delay_us);
> -
> -		if (clk_mgr->base.ctx->dc->debug.disable_timeout)
> -			max_retries++;
>  	} while (max_retries--);
> =20
>  	return res_val;

[Severity: Medium]
Can IS_SMU_TIMEOUT(result) in dcn42_smu_send_msg_with_param() ever match a
timeout?

dcn42_smu_send_msg_with_param() initializes DAL_RESP_REG to
DALSMC_Result_CmdRejectedBusy (0xFC) and dcn42_smu_wait_for_response() polls
against 0xFC, so a timeout returns 0xFC.  However, IS_SMU_TIMEOUT(result) in
drivers/gpu/drm/amd/display/dc/dm_helpers.h checks result =3D=3D 0x0.

On DCN 4.2 and 4.2b, post-send timeouts therefore skip ASSERT(0) and
DC_LOG_WARNING() and silently return stale DAL_ARG_REG, contrary to the
commit message claim that IS_SMU_TIMEOUT() runs in both send_msg functions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dmub-bound=
-waits-v1-0-535d96192bb2@protonmail.com?part=3D2
