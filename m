Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A5D606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeo1RFzb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38F81112635;
	Wed,  9 Dec 2026 19:45:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 068F0112631
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:45:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7ED8861202;
 Wed,  9 Dec 2026 19:45:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238CE1F0092B;
 Wed,  9 Dec 2026 19:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845551;
 bh=Ki27OHypPrar9ETPQFIjyk3ilxOsBuvIN4UeQiPU1Cc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Zeo1RFzbDAOpjYKv1iWV+pZTwBEQkHgmQAhsRPp14dW1wBQBDs1Ht8fOQ0iedYiXk
 2eYw2pAuQwX2r/lLrzU1mXVXDf7RvVxhJDUix8oaxkvJzEeC1d2r1cGxY+cfSfkgVF
 /4H9dGp0xnKyDhqbQ0TWyPFoBbNYWdJPUq+JxRU+uzNE8NuPWLRqxjqYturFnAWto4
 Dy4j+e7vrmwL1t2GO1LV9NvTR314T16qO2IWIXhQmKdmuhAcDhYvnX10qWvdR+Ire/
 u8tzqTohZGQEOSY3Df04KWxnwKioJ074eK1KMEXKiLJIGfIkoaARVw4ScD5ejAy3lJ
 RFbcBScF4ysLQ==
Message-ID: <sashiko-outbox-259543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 28/52] drm/amd/display: Disallow P-state during probe
 measurement
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-29-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-29-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:45:50 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: unsynchronized DCHUBBUB_ARB_DRAM_STATE_CNTL
  access in probes
- [Medium] drm/amd/display: dcn60_add_probe_pstate_allow() races with
  DMUB FAMS2
--

commit 1ec3b865424986af0afec7143b0acae556e16acb
Author: Wenjing Liu <wenjing.liu@amd.com>

drm/amd/display: Disallow P-state during probe measurement

This commit adds a disallow_pstate probe scope flag that forces P-state
change control off before a one-shot memory bandwidth or latency probe
starts and releases the force after reading the counter.

> diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/dr=
ivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
> index 9bc2282d86895..0bc4e8a8aa400 100644
> --- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
> +++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
> @@ -1019,6 +1019,25 @@ static struct timing_generator *dcn60_get_ref_tg_f=
or_hubbub_probe(
>  	return otg_pipe->stream_res.tg;
>  }
> =20
> +/**
> + * dcn60_add_probe_pstate_allow() - Force P-state off for a probe that d=
isallows it, or release the force.
> + * @dc:        DC structure
> + * @probe:     Probe whose scope selects whether P-state is disallowed
> + * @seq_state: Sequence to append the step to
> + * @allow:     False forces P-state off, true releases the force
> + *
> + * The force is added before the waits for the measurement window, so it=
 has taken effect when the counter starts.
> + */
> +static void dcn60_add_probe_pstate_allow(
> +		struct dc *dc,
> +		const struct dc_probe_state *probe,
> +		struct block_sequence_state *seq_state,
> +		bool allow)
> +{
> +	if (probe->scope.disallow_pstate)
> +		hwss_add_hubbub_force_pstate_change_control(seq_state, dc->res_pool->h=
ubbub, !allow, false);
> +}
> +

[Severity: Medium]
Can dcn60_add_probe_pstate_allow() race with concurrent display updates on
DCHUBBUB_ARB_DRAM_STATE_CNTL?

dc_check_state_update() classifies probe updates under LOCK_DESCRIPTOR_PROBE
only, so dc_update_state_execute() runs dcn60_program_perfmon() without the
global lock.  On DCN60, hubbub3_force_pstate_change_control() performs an
unlocked, non-atomic REG_UPDATE_2 on DCHUBBUB_ARB_DRAM_STATE_CNTL, which is
also updated by hubbub1_allow_self_refresh_control() during watermark updat=
es:

CPU0 (probe)                          CPU1 (display commit)
dcn60_program_perfmon()               hubbub60_program_watermarks()
  hubbub3_force_pstate_change_control   hubbub1_allow_self_refresh_control
    read DCHUBBUB_ARB_DRAM_STATE_CNTL     read DCHUBBUB_ARB_DRAM_STATE_CNTL
    write DCHUBBUB_ARB_DRAM_STATE_CNTL    write DCHUBBUB_ARB_DRAM_STATE_CNTL
                                            <-- lost update

The lost update can drop self-refresh force changes or leave P-state force
enabled permanently.  In addition, unconditionally clearing the force bit on
exit without refcounting can prematurely release the P-state disallow set by
hwss_build_full_sequence() during first-HUBP enable (risking underflow) or
overwrite dcn401_hardware_release(), while a concurrent
hwss_build_post_unlock_full_sequence() can clear the probe's disallow
mid-measurement.

Either disallow_pstate probes need to serialize against global and
front-end/watermark updates, or DCHUBBUB_ARB_DRAM_STATE_CNTL access and
P-state force ownership should be locked and refcounted.

[Severity: Medium]
Can dcn60_add_probe_pstate_allow() also race with DMCUB FAMS2 firmware on
DCHUBBUB_ARB_DRAM_STATE_CNTL?

FAMS2 is enabled by default on DCN60 in debug_defaults_drv, and DMCUB
directly programs hubbub force-P-state control during blanking windows.
Unlike dcn401_prepare_bandwidth() and dcn401_hardware_release(), which
disable FAMS2 via dc_dmub_srv_fams2_update_config() under
dcn401_dmub_hw_control_lock() before calling force_pstate_change_control(),
dc_update_probes_execute() runs dcn60_program_perfmon() while FAMS2 stays
active:

CPU (dcn60_program_perfmon)           DMCUB (FAMS2 active)
hubbub3_force_pstate_change_control()
  force=3D1, allow=3D0
wait for OTG window (1-2 frames)
                                      blanking window:
                                        write DCHUBBUB_ARB_DRAM_STATE_CNTL
                                          <-- overrides disallow / RMW race
read perfmon counters
hubbub3_force_pstate_change_control()
  force=3D0, allow=3D0  <-- clobbers active FAMS2 force state

Without pausing FAMS2, CPU and DMCUB read-modify-writes race on
DCHUBBUB_ARB_DRAM_STATE_CNTL, DMCUB can re-allow P-state or hit stall
recovery during the measurement window, and the exit step clobbers any
active FAMS2 force-P-state state.

Should dcn60_program_perfmon() pause FAMS2 under dmub_hw_control_lock around
disallow_pstate measurements?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D28
