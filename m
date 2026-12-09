Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC27606A327
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjUleEo3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFD6011261C;
	Wed,  9 Dec 2026 19:40:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A58DC11261C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:40:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B72A44489;
 Wed,  9 Dec 2026 19:40:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DC001F0092B;
 Wed,  9 Dec 2026 19:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845246;
 bh=7ILMZn2n132fB+q7WeRle6Nksd6NJTjSZ2ValMBCrW0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jjUleEo3o7uUhx6hbhh3YKaQGe+j1Lx4NOJg475hpFFK++rtP3aZ/r4kNLubk2hl0
 FZnTcDUs8PQuZTzHRe5susurwqOEps391fYko0qYaspuKPTFXA8CqszStmsqRnv0Rc
 7xM1mnX3PREOn2J/qvQLNPR7J2MfG5gHbQMOguJbieloPdAon9V3QDUTZU5hGQ6ZGw
 iDNPna9NUk83Dc0FszMQxv+XOstx+DEBXS+eNOax7kRP6UPg3XELgJsLlmOfHdjQBP
 d7HJt3KwRI+pvnWOonQkJFOIlexzK5bfIhqKqBuqwplp3RLITFDqs/lys3/iXmoWrj
 w3j/YVMk0vMZQ==
Message-ID: <sashiko-outbox-259522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 47/52] drm/amd/display: Make the Adaptive-Sync SDP line
 ASIC specific
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-48-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-48-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:40:46 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: missing Fixes trailer for DCN6 AS SDP line
  regression
--

commit 4dcb392cd8b811b128a6f7ba245533cad9936f5a
Author: Ashwin Santhosh <Ashwin.Santhosh@amd.com>

> drm/amd/display: Make the Adaptive-Sync SDP line ASIC specific
>
> [Why]
> DCN6 generates the GSP OTG SOF event at ~VSYNC instead of ~VSTARTUP. The
> vstartup-derived AS SDP line, correct on earlier ASICs, puts the SDP
> v_front_porch - 2 lines after VSYNC on DCN6 (6 lines at 4K120). DP-HDMI
> PCONs in MSA-ignore mode then hit a DSC RC buffer overflow and the
> display stays black at 4K120 DSC with FreeSync on.
>
> [How]
> Add resource_funcs.get_adaptive_sync_sdp_line_num. DCN1.0-4.x keep the
> existing calculation in dcn10_get_adaptive_sync_sdp_line_num. DCN6 sends
> the SDP at line 0, the VSYNC leading edge.
>
> Cc: Alvin Lee <alvin.lee2@amd.com>
> Signed-off-by: Ashwin Santhosh <Ashwin.Santhosh@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a DCN6 regression introduced when commit d8a87228e19b
("drm/amd/display: Updating missing assignments for DCN6") wired
get_vstartup_for_pipe in dcn60_res_pool_funcs, enabling the
vstartup-derived Adaptive-Sync SDP line calculation.

Should this include:

  Fixes: d8a87228e19b ("drm/amd/display: Updating missing assignments for D=
CN6")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D47
