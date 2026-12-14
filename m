Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB16606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=QhBkwi/D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1973110FC2A;
	Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Received: from mail-244104.protonmail.ch (mail-244104.protonmail.ch
 [109.224.244.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACCB110FA29
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797278573; x=1797537773;
 bh=ND3PYK4ooMhAwVJi3lF/WONjk0YMw17rXtK4Ce34SPo=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=QhBkwi/DRV6C4pCceiBk2nekbuHuQr9iUjdDCR8qBrTHSOu4D1THIXxTfNk+ZiBsM
 Sji1vbMIOi9Bl9ZDEeTFu6wm0ms3dPShjgATsXImyJ8KItL8ob0SVDT5FeG9ezEjRg
 uqzlgYBLyn6zAU9JSYCFvbyLiD0GqOeDKRu/dy1Gd7e7b9GNPjVMjwnB9TNc3rp1lY
 NYiWB/+/DNcot4GtqX/bAiLBeEdZ73agXLnOdzE68ygcgsC8AEn4He3FnNfW6bRCZb
 21lNn6mSJvrh21nn0iKaJcWTpJhNnPdfOqbAgKJkQ9QwcUfRWIQZXY2gLuPLJAxjFw
 mMCQS+DHXCh6Q==
Date: Mon, 14 Dec 2026 20:02:47 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/amd/display: scope USB4 8 bpp DSC cap and fit SST
 DP-to-HDMI FRL
Message-ID: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 49e34369e79cc7225e8acd8aa26cb7cf9ba0b0cf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0d7ee3341609 ("drm/amd/display: Cap DSC bpp for USB4 DP tunnels")
caps DSC at 8 bpp across all USB4 DPIA tunnels when USB4 DP bandwidth
allocation is unavailable, degrading single-monitor USB4 setups and
multi-monitor setups connected to separate USB4 ports or host routers
from 14 bpp to 8 bpp.

Patch 1 scopes that 8 bpp cap to active DPIA links that actually share a
USB4 host router (usb4_driver_id) and root port (usb4_topology_id[0]),
forcing a modeset in either direction when enabling or disabling a
second tunnel on the same USB4 port changes whether the cap applies.

Patch 2 handles USB-C and DisplayPort-to-HDMI 2.1 protocol converters
that clear DOWNSTREAMPORT_PRESENT and present as native SST DisplayPort
sinks while forwarding the HDMI display's EDID HF-VSDB, clamping DSC
target bandwidth to the sink's advertised FRL DSC ceiling so passthrough
DSC fits the downstream HDMI link.

Andrei Rusu de Castro (2):
  drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels share a port
  drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  79 ++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 ++
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 142 +++++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_crtc.c    |   1 +
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  21 ++-
 5 files changed, 246 insertions(+), 8 deletions(-)

--=20
2.56.0

