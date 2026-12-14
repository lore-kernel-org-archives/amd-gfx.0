Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F75606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=OKUYuFX5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDA6A10FC1A;
	Tue, 15 Dec 2026 08:05:52 +0000 (UTC)
X-Greylist: delayed 11780 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 23:20:26 UTC
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch
 [79.135.106.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2CDB10ECCB
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 23:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797290424; x=1797549624;
 bh=hpt4eda4IKk21XLn9iJvpV5kAWGu7yD4aHDdJBooj54=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=OKUYuFX5i/oqLR4JqP6bbsZp+e/PtecMpryJAnvWQliAmhnQNBcWhvRlC0oimTqQb
 pLb5NDnaZ11l9PkVag14JUDf4ntIUiroTCk7mvNdBqnLCrawsL/teD5yDCKWT9haO7
 8oDxK8+z2ZvEbXFjaY+suYPED2pRACz8CDRBH6BBAGBmuCZMXCern3zUUExjTyXrIJ
 lUq3h7FLsBH4EugklzKd4WmArJVLhzREpHexOhWlx8X18SgZ37bAyJie9YJ0bYBNpV
 hT/WeyR4ui6OuEEU0cCaXVB03iBAfSR3w6uzdpmd3tSx1nQ/HAoe8fg5kzOcSzoQpJ
 SKmoVDzjgs+mw==
Date: Mon, 14 Dec 2026 23:20:16 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/amd/display: scope USB4 8 bpp DSC cap and fit SST
 DP-to-HDMI FRL
Message-ID: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: d5037c9e17df2b3cefd7fa9cd2b8580b9cb65077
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
multi-monitor setups connected to separate USB4 host routers or root
ports from 14 bpp to 8 bpp.

Patch 1 scopes that 8 bpp cap to enabled DPIA links sharing the same
USB4 host router (dc_get_host_router_index()) and root port
(usb4_topology_id[0]), rebuilding surviving DPIA DSC streams in either
direction when enabling or disabling a second tunnel on that port flips
the shared cap.

Patch 2 handles USB-C and DisplayPort-to-HDMI 2.1 protocol converters
that clear DOWNSTREAMPORT_PRESENT and appear as DISPLAY_DONGLE_NONE SST
sinks while exposing DPCD branch/converter identity and forwarding the
HDMI sink's EDID HF-VSDB, bounding DSC to the sink's FRL DSC line budget
and rejecting uncompressed timings that exceed Max_FRL_Rate.

Changes in v2:
- Patch 1: place DPIA helpers outside CONFIG_DRM_AMD_DC_FP; identify
  separate host routers via dc_get_host_router_index() (usb4_driver_id is
  0 when BW allocation is disabled); clear usb4_dp_tun_info on DPCD read
  failure or disconnect, read it under dc_lock, and fail closed to the
  8 bpp cap when DP tunneling topology is absent; skip CRTC locking when
  usb4_dpia_count is 0, lock all CRTCs for DPIA MST pre-validation as
  well as modesets, check crtc_state->enable rather than active, only
  rebuild surviving streams that use DSC, and add affected connectors
  plus re-run drm_atomic_helper_check_modeset() when adding surviving
  CRTCs.
- Patch 2: require DPCD branch/converter identity or DSC passthrough in
  addition to the EDID HF-VSDB; keep uncompressed streams when they fit
  both DP and uncompressed Max_FRL_Rate; compute FRL DSC target
  bandwidth from the line budget after unreduced 24-bit HBlank tri-bytes
  without dividing by h_total twice (and cap RGB/4:4:4 at 12 bpp when
  DSC_All_bpp is clear); reject uncompressed timings exceeding
  Max_FRL_Rate in link_validate_mode_timing().

Andrei Rusu de Castro (2):
  drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels share a port
  drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 108 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 +
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 264 +++++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_crtc.c    |   1 +
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  41 ++-
 .../drm/amd/display/dc/core/dc_link_exports.c |  26 ++
 drivers/gpu/drm/amd/display/dc/dc.h           |   3 +
 .../drm/amd/display/dc/link/link_detection.c  |   2 +
 .../drm/amd/display/dc/link/link_validation.c |  14 +
 .../display/dc/link/protocols/link_dp_dpia.c  |   7 +
 10 files changed, 457 insertions(+), 20 deletions(-)

--=20
2.56.0

