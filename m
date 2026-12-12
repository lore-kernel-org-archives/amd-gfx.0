Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF1E606A329
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 10:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhNXdDzj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C241F10EE44;
	Sat, 12 Dec 2026 10:01:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 702AA10E4AD
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6CE2E612E4;
 Sat, 12 Dec 2026 10:01:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D3C1F00936;
 Sat, 12 Dec 2026 10:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797069668;
 bh=YJ2DGX/OW9K2gUcGvVeNTu4mO5mIy9u2G5iao0Hazhg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BhNXdDzjB62ySuRoVsAnBChFhGdlYXzXJASbnE28unSbfvkNn1jf0PKA6GnxhmVDI
 reoeT8UEDzEz/bOuBGMFXa9gObwYJUyQDlTLxCAMQs65jQQFy8v4g/4K1hcfDXeJVH
 qs369xlKryvPZh5f51ydxs6qBpoZF3rg1FLVQG3HgJsi/foG2vYZ+HQQePDO273swt
 7jYvB6pcrv0EklHEyG/efvtTtxbUIHcXs/8EfkcIWsBr9VMVzEBukkAvtm3U/ejoAp
 Ee2zekTEiBp7YvKPhSt5d2WZt8CJGoNWr4cl++hiCFVbPBoJdWMUU7RC141hihq1DY
 cu+IvmoEozsJw==
Message-ID: <sashiko-outbox-265348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amd/display: keep the lowest UCLK unused when a
 debug bit is set
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211100518.46785-1-tribbin@gmail.com>
References: <20261211100518.46785-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:01:07 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: DCN30 commit message rationale contradicts DML
  code
--

commit 13322c472ed6edc888f32a6d9d7c436463800d93
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: keep the lowest UCLK unused when a debug bit is set

This commit adds the DC_DISABLE_LOWEST_UCLK debug mask bit and raises DCN30
UCLK hard-min requests below clock-table entry 1 to that entry when the bit
is set.

> Moves between the higher levels do not require a full DRAM clock
> change. DCN3 has a single p-state flag for all levels, so a blank that
> fits only the fast path still allows the slow level. The dummy p-state
> table gives that level a 38 us latency. This patch does not touch that
> table or the validation that uses it. It changes only the number sent
> to the SMU.
>
> On one Navi 21 with one 3440x1440 panel, the 165 Hz blank is about
> 168 us. The full DRAM watermark was 412.7 us and does not fit. The dummy
> entry in use was 38 us and does fit, so the stock driver also runs this
> mode at 96 MHz.

[Severity: Low]
Is this description of why the stock driver allows 96 MHz on a 168 us blank
accurate?

Natural p-state validation in dcn30_internal_validate_bw() calls
update_soc_for_wm_a(), which loads the full SOC pstate_latency_us.  A 168 us
blank fails natural p-state validation rather than passing a fast-path chec=
k.

dummy_pstate_table[] is only read by
dcn30_find_dummy_latency_index_for_fw_based_mclk_switch() after natural
p-state validation fails and fw_based_mclk_switching is enabled.  That help=
er
only picks dummy_latency_index for Set C watermarks and never clears the fl=
ag.

dcn20_calculate_dlg_params() then sets p_state_change_support whenever
fw_based_mclk_switching is active, which makes dcn3_update_clocks() send
96 MHz.  When fw_based_mclk_switching is off, p_state_change_support stays
false regardless of dummy_pstate_table[0] and UCLK stays pinned at the top.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100518.4678=
5-1-tribbin@gmail.com?part=3D1
