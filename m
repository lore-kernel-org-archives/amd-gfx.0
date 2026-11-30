Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BF1606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNo1iQ3H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC13A10F035;
	Mon, 30 Nov 2026 13:44:17 +0000 (UTC)
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com
 [74.125.225.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BC2C10E250
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 01:08:43 +0000 (UTC)
Received: by mail-wm2-f10.google.com with SMTP id
 5b1f17b1804b1-4b80834ce1aso16488465e9.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 17:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796000922; x=1796605722; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:content-language:cc:to
 :subject:from:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TmI4NFeXrG8LdlCjE4Ra528YOMJrCAD/tbGj2Hn+rHs=;
 b=rNo1iQ3Hn3LBLqNuBwcGLltzzMZuTNE7SOtjUHIqCCFYhYmqGor+JFbktDGn7062+k
 ILis+nuMyusV1SEI5K9gyyetoS9QC7He/Qe9uhYB618zEV+ILouZ1Dkyp9/mRN3tkQLY
 sooKk2p+ZuhsgaZTdDP42r6MmPcTTHpyu6fVlL8S2KNJsk/S5PyWia5+OcqTmVyHF0gE
 xqRueiiLy2EWD8t54UfgCpNKI9sP1CBYF0SOVLwgjEoDtnmAyj8LI6a6LSAAI+IpC499
 8N4M7ILviLH5azDvIeamzkjs78lV3DK57tN0LHug/ANq0cMQ7UPmgJxyI/TaosPZPcnU
 5qyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796000922; x=1796605722;
 h=content-transfer-encoding:content-type:content-language:cc:to
 :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TmI4NFeXrG8LdlCjE4Ra528YOMJrCAD/tbGj2Hn+rHs=;
 b=19vHM7s6mBMEPSRxdsPWt3l9254/uUjpNvKQByDPCmF+w+BymmHe3Z+CSlvGcoWq2P
 H/5ftPOHd3+gh6dTnkjHvuO77fbjTCH7nUhmPFvenSBjaAcmnljJvlv40iij5VdGKaMC
 Vq39IvGZFw+nRkPsDw8nRTiNCQpLMZGLJrP5nZ4VwuiDsI8DzBvEe5Wxr+PRZWgoNbrf
 1wui+weiVj7RrfK2TGzc0u+33wi6Y7OI/yupVnDie3hb74FnfuQ7kHYuC7SH/QLTkDg9
 i7q3bZPzI+Au7rvfDw/ZUgO1f+oMmYeCB0CezSfYa2TOjKFMKDl2bPEdeBdFaFJQyfgb
 7NrA==
X-Gm-Message-State: APuU4Z9dJbPrluXYg1Q/l5ddp8AxjvrjXDFG17jKHTfiqs9Zm49e2V9x
 QUSPb57upAhO9/4G+je6PIK+BqGxbd9JbZFVGOuCPcHBekUGMLxp4oRGZ+R74zdSerw=
X-Gm-Gg: AZFdTZeK2Mlu5ePEdroSVqmdHALNzz+3VOR33Ai4EWdm62EYMB/+Djs6OtJoVSpGLcG
 8Oh6teUnWfSR9FXwcZTnu8EgxuYc1cJdZjuMx5S/4U3mdm0owfBuoJwJ6FIXsoFQ7nZ1Cmp3Dxg
 ZC9qDzP04DBfT/e9ViIYBMNhxmDuBqQyXi5jAHCt0ovm09nQwtCE/yUSfYbK6ePkn0wb/DXhe5o
 K+3UDXFqop2i546qQXdrF9usZNt/+cByOfOfb+AOq/gkT1GTeKMNaVquhOCmBz3xi2YsU7GFiXf
 Amuj/nbEHE8THUqwSE17oMSabiB/c/StlKT8/lKCOJAOUVjs0t2ahRcsw8GLGGZyOnsfPxuc05/
 kuk21n0EmgrI/kdNIWoZAdj8hHv0f1bzy+ub851QNcX0/Tgfd4IqhCFbEHnwubZE4jmaHF2a075
 z/x/X1QZGKFhk7n6tMFRkpkwOHYMGg9+gvoJ4HYsfCpcWiUHdAtfOgoiFGCtNCE3lsJ70P0bmXC
 RLFOw/9fdPapzOfM96witKMvJkzUsR2kXWQdL841H8F9s85t2VjofSVVvYzX3ltu1GDzuvXUwc0
 5VfGORi4ARSE8gQtzrQdq1J91a2DleG7hP7f
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id
 5b1f17b1804b1-4bb88816c44mr638698355e9.15.1796000921637; 
 Sun, 29 Nov 2026 17:08:41 -0800 (PST)
Received: from [192.168.1.11] ([31.94.68.154])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9687sm991740915e9.10.2026.11.29.17.08.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 17:08:39 -0800 (PST)
Message-ID: <ae2a2e6d-51f0-459c-8597-32fa8b4c96e2@gmail.com>
Date: Mon, 30 Nov 2026 01:08:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Richard Lane <richardlanedev@gmail.com>
Subject: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Richard Lane <richardlanedev@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:44:16 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi folks,

Apple 21.5" 4K (iMac18,2, iMac19,2) and 27" 5K (iMac15,1, iMac17,1,
iMac18,3, Polaris-based iMac19,1) Retina iMacs drive their internal
4096x2304 or 5120x2880 panel as a 2x1 tiled display using two streams
over an internal eDP root link and a secondary DP link.

At boot, the Apple EFI firmware initializes only a single pipe and
leaves the secondary DP tile unlatched with HPD deasserted. Because the
secondary tile reports HPD low and requires a vendor-specific DPCD
handshake before it responds as a DisplayPort sink, amdgpu currently
fails to detect the second tile, leaving Linux limited to single-tile
resolutions.

This series enables full dual-tile operation on DCE < 12 Apple 4K/5K
Retina iMacs so that the internal panel behaves like a standard
DisplayID tiled monitor:

1. Calculate the pre-OS framebuffer reservation in GMC v7 and v8 using
   mmGRPH_PITCH and the mmGRPH_PRIMARY_SURFACE_ADDRESS offset from
   vram_start so the full relocated Apple EFI scanout surface is
   preserved during boot handover without vendor-specific quirks.
2. Latch the root eDP link via DPCD 0x4F1 prior to EDID read on Apple
   hardware (DCE < 12), point the secondary DP link to the root eDP
   link (apple_imac_peer) via an EDID quirk covering 4K and 5K Retina
   iMacs, latch the secondary tile via DPCD 0x4F1 on the root eDP link,
   write the 3-byte Boot Camp source table (0x310) on the secondary
   link, and unlatch the TCON back to single-pipe mode on
   suspend/shutdown. Once unlocked, DRM's DisplayID parser populates
   has_tile, tile_group, and tile_is_single_monitor on both connectors
   natively. (DCE >= 12 support for Vega-equipped iMac19,1, iMacPro1,1,
   and 2020 iMac20,x is noted as TODO.)
3. Compute context->bw_ctx.bw.dce.all_displays_in_sync in
   dce100_validate_bandwidth() using
   resource_are_streams_timing_synchronizable() and copy it to
   pp_display_cfg->all_displays_in_sync in
   dce_pplib_apply_display_requirements(), matching the existing DCE 11
   bw_calcs() flow so SMU7 can downclock MCLK at idle on DCE <= 10
   without modeset underflows.

Changes in v5:
- Patch 2: Dropped the link_detect_sink_signal_type() guard in
  link_detection.c, as testing confirmed dm_helpers_is_dp_sink_present()
  detects the native secondary DP sink without falling back to DVI.
- Patch 3: Adjusted line-break formatting in dce100_resource.c to
  satisfy checkpatch --strict.

Changes in v4:
- Patch 2: Drop the link_dp_phy.c hunk that skipped DP_SET_POWER D3 on
  the secondary DP link, as testing confirmed both DPMS blanking/wake
  and S3 suspend/resume work properly without it.

Changes in v3:
- Patch 2: Added pre-EDID DPCD 0x4F1 latch on the root eDP link in
  dm_helpers_read_local_edid() so dual-tile detection works even when
  third party bootloaders are not present on the EFI partition. Added
  21.5" 4K Retina iMac panel IDs (AE19/1A for iMac18,2 and iMac19,2)
  and renamed apple_5k_peer / amdgpu_dm_apple5k_unlatch() to
  apple_imac_peer / amdgpu_dm_apple_imac_unlatch().
- Patch 3: Dropped the dm_pp_apply_display_requirements() call in
  amdgpu_dm.c and instead computed all_displays_in_sync in
  dce100_validate_bandwidth() and copied it in
  dce_pplib_apply_display_requirements() (dce_clk_mgr.c) to match the
  existing DCE 11 bw_calcs() path.

Changes in v2:
- Patch 1: Replaced the hardcoded 64 MiB Apple quirk in amdgpu_gmc.c
  with a generic calculation in gmc_v7_0_get_vbios_fb_size() and
  gmc_v8_0_get_vbios_fb_size() using mmGRPH_PITCH and
  mmGRPH_PRIMARY_SURFACE_ADDRESS.
- Patch 2: Dropped the DRM_MODE_CONNECTOR_eDP override in
  amdgpu_dm_connector.c in favor of DRM's native DisplayID tile
  properties (has_tile, tile_group, tile_is_single_monitor).
  Renamed tiled_peer to apple_5k_peer and set it only on the secondary
  DP link, removing dm_helpers_wire_tiled_peer(),
  dc_link_is_apple_5k_secondary(), and inline explanatory comments.
- Patch 3: Made the PowerPlay sync check generic for any combination of
  synchronized displays by checking timing_sync_info.group_size ==
  params.stream_count instead of tiled_peer.

Regards,
Richard

Richard Lane (3):
  drm/amdgpu: use pitch and surface offset for GMC v7/v8 fb size
  drm/amd/display: unlock secondary tile on Apple 4K/5K iMac panels
  drm/amd/display: report synced displays to PowerPlay on DCE <= 10

 drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c         |  8 +++--
 drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c         |  8 +++--
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 19 ++++++++++
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 35 +++++++++++++++++++
 .../display/dc/clk_mgr/dce100/dce_clk_mgr.c   |  3 ++
 drivers/gpu/drm/amd/display/dc/dc.h           |  1 +
 .../drm/amd/display/dc/link/link_detection.c  |  5 +++
 .../dc/link/protocols/link_dp_capability.c    |  4 +++
 .../dc/resource/dce100/dce100_resource.c      |  9 +++++
 9 files changed, 86 insertions(+), 6 deletions(-)

-- 
2.55.0
