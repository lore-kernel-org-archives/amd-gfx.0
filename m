Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6241606A32C
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQHNCvY+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4941A10F177;
	Fri, 18 Dec 2026 01:21:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D05FA10EAA2;
 Fri, 18 Dec 2026 01:21:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7F74360145;
 Fri, 18 Dec 2026 01:21:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2F51F000D9;
 Fri, 18 Dec 2026 01:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797556891;
 bh=SIjlo18lsfSfrTIW/IoWsjK8FGVw8Q9twIP4ApAv4HI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JQHNCvY+ee4qpwOkH6wf7JBU6GEzlCxeBqjAXIuhbYtVwHprl889rb8TNr0Wl0GVQ
 C+A6Kkny84azsR7OOAl3FvU1GOG0GQu3yaX5nI/MSMP9cUYktFJDlHlFrUbdT2cO5F
 9kMvNo4io6Fc43gjTuWiVGATTnfoX3YR9HAm07PeTKOHev01nUyeTwQqLuGVrpaPYJ
 05P7iemiHOwVApwfk8jb7W4SA4UDXhgWfkCfu1mWsGszDi+u1JWs7xwf3d95B64AJy
 eGz73uZBH+z2fWRTKgVlYuvqgZEKHcGPZPQDuD+ueNu9dM4OFIX6dqzzXb+IQ7d6kn
 Vk2qBJDUdrOqQ==
Message-ID: <sashiko-outbox-276509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Embed the DP test timing in the connector
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261218011027.1679037-1-sashal@kernel.org>
References: <20261218011027.1679037-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:21:30 +0000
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/display: unsynchronized access to timing_changed and
  timing_requested
--

commit 4f80988346b4f1a069c033aba4834cfd50ea7613
Author: Sasha Levin <sashal@kernel.org>

drm/amd/display: Embed the DP test timing in the connector

This commit embeds struct dc_crtc_timing timing_requested directly in
struct amdgpu_dm_connector instead of allocating it dynamically on sink
detection, clears timing_changed on disconnect in
amdgpu_dm_update_connector_after_detect(), and updates the KUnit tests.

[Severity: Medium]
Can concurrent access to aconnector->timing_changed and
aconnector->timing_requested still race across disjoint locks?

All four paths touching these fields hold different locks:

- dm_handle_hpd_rx_offload_work() -> dc_link_dp_handle_automated_test() ->
  dm_helpers_dp_handle_test_pattern_request()
  (drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c, lines
  1689-1691) sets timing_changed =3D true before copying
  pipe_ctx->stream->timing into timing_requested, holding only dc_lock.
- create_stream_for_sink()
  (drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c, lines
  1652-1658) reads timing_changed and copies timing_requested without
  dc_lock (under mode_config.mutex from amdgpu_dm_connector_mode_valid(),
  or atomic ww_mutexes from amdgpu_dm_atomic_check()).
- amdgpu_dm_update_connector_after_detect()
  (drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c, line 636)
  now clears timing_changed =3D false under mode_config.mutex without
  dc_lock.
- handle_hpd_irq_helper()
  (drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c, line 1400)
  clears timing_changed =3D false under aconnector->hpd_lock only.

Because timing_changed is set before copying struct dc_crtc_timing and
there is no shared lock, a concurrent reader can copy stale or torn timing
data:

CPU0 (HPD RX offload work)           CPU1 (modeset / atomic check)
lock(&dm->dc_lock)
dm_helpers_dp_handle_test_pattern_request()
  aconnector->timing_changed =3D true
                                     create_stream_for_sink()
                                       if (aconnector->timing_changed)
                                         stream->timing =3D
                                           aconnector->timing_requested
                                           <-- stale or torn copy
  aconnector->timing_requested =3D
    pipe_ctx->stream->timing

Since embedding timing_requested no longer re-zeroes it on disconnect,
that stale read can also carry over a previous sink's timing.

Separately, because the new clear in
amdgpu_dm_update_connector_after_detect() runs without dc_lock, an
in-flight dm_handle_hpd_rx_offload_work() can set timing_changed =3D true
after disconnect clears it, leaving it stuck true across reconnect; or a
disconnect clear can race before dm_handle_hpd_rx_offload_work() checks
timing_changed (amdgpu_dm_irq.c, line 1182) and skip the forced reconnect.

Protecting timing_changed and timing_requested with a dedicated spinlock
in struct amdgpu_dm_connector (and writing timing_requested before setting
timing_changed) would serialize all four paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218011027.1679=
037-1-sashal@kernel.org?part=3D1
