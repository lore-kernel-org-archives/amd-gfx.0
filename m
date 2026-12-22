Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21439606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 18:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QQPMQUjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9A9E10E07B;
	Tue, 22 Dec 2026 18:43:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E26F10E07B
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 18:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=2s64aW6H0GEeeAnAjYdmTMnphPePb+jlHzTZRldsE/M=;
 t=1797965015; x=2113325015; b=QQPMQUjXTBdNbO0RgDqds32oqFsiN7SYWEJkEoL0EKYuKaQ
 SkHFP1dhaKfxh+8spBTKna4anNX3ioNEv68oag0q8VXxKTstBthidEcp4Wu7SNuuCNgyXWQdoUmdK
 YMrlJqpU8GAndnFmn/jiGJ4jfYzOjkemTGk8nKnppxcWgakWj5S1m8mm+hagd7H7v+gG5oXSTrm0/
 /2H/wttJDMhW8EPE7VkFJEmiQAC+zuRuB8pxBLlXWu+kuuC6kIPBPlrBEt/k0Go6lX1JCvsvRtkKe
 Hv6YXt0po0dhw+6gvPdM3gnOgLvMzaPG5DMxGHK3gyjyOEb2G2re9XE+E3GMFKCg==;
Received: from 112.red-79-147-150.dynamicip.rima-tde.net ([79.147.150.112]
 helo=killbill) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mwen@igalia.com>) id 1xg4pY-00000009DWf-3exj;
 Tue, 22 Dec 2026 19:43:24 +0100
From: Melissa Wen <mwen@igalia.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Hung <alex.hung@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Daniel Wheeler <daniel.wheeler@amd.com>,
 Mario Limonciello <superm1@kernel.org>,
 Michel Danzer <michel.daenzer@mailbox.org>,
 Simon Ser <contact@emersion.fr>, Robert Mader <robert.mader@collabora.com>,
 Xaver Hugl <xaver.hugl@kde.org>, kernel-dev@igalia.com,
 amd-gfx@lists.freedesktop.org
Subject: [RFC PATCH] drm/amd/display: hide AMD source info from VSDB v1/v2 HDR
 eDP panels
Date: Tue, 22 Dec 2026 18:54:57 +0100
Message-ID: <20261222184323.2003157-1-mwen@igalia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an eDP panel detects an AMD source, the HDR settings within the
FreeSync infopacket take priority over the static HDR metadata. Commit
81f923b06580 ("drm/amd/display: Signal PQ EOTF in FreeSync infopacket
for DP HDR") fixed gray-washed HDR on panels with AMD VSDB v3 and Replay
by setting the PQ bit in that packet. However, the v1 packet cannot
signal PQ, and known panels with AMD VSDB v2 don't advertise support
for the PQ bit. As a result, HDR looks gray-washed.

Clear the source OUI and device ID on these VSDB v1/v2 panels so that
they honor the static HDR metadata. Don't include OLED panels, as their
brightness may depend on AMD-specific DPCD registers.

This is a long-standing issue and has been reported on several devices.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/3200
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5496
Signed-off-by: Melissa Wen <mwen@igalia.com>
---

Hi everyone,

I know many are already on holidays, but maybe someone is there and is
interested in discussing a solution to this problem that has been around
for almost 3 years. Basically, on eDP panels with VSDB v1 and v2, when
Linux users enable HDR, the result is gray-washed colors, and unlike v3,
looks like there is no way to signal PQ on these panels.

The only way I found to fix it is not telling the panel this is an AMD
soruce, so it relies on the HDR static metadata instead of the FreeSync
infopacket and the panel reads the signal correctly.

Reporters mentioned that HDR Windows with the same devices works, so I
wonder what is done on Windows: if this is something on the kernel side,
on compositor or both. I suspect that, on Windows, the AMD display
driver HDR-tone maps the content and signal Gamma 2.2 via FreeSync
infopacket. DC has code for this tone mapping build_freesync_hdr() but
it's never used by DM. Also I see TRANSFER_FUNC_GAMMA_22 listed in the
FreeSync HDR bits (same place I found the PQ bit).

I also considered to hack a translation that undos color transformation
done by the compositor and runs build_freesync_hdr(), but it would break
KMS contract, the driver will do many implict things and, honestly,
super ugly :) So zeroing AMD souce is also ugly, but it sounds less
worse to me.

I look forward to any feedback or ideas.

Melissa

PS: I have a version that does the same, but direclty on DC without much
criteria. It was tested and confirmed by reporters in the issues I
linked. This patch here is an attempt to limit those changes on DM, but
I didn't receive a confirmation that this solves the issue as my
previous DC change did and I don't have a device to test. But the idea
is the same.


 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c  | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd0bc..7f00bbb59b3c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -747,10 +747,28 @@ bool dm_helpers_dp_write_dpcd(
 		uint32_t size)
 {
 	struct amdgpu_dm_connector *aconnector = link->priv;
+	static const u8 source_id[sizeof(struct dpcd_amd_signature) + sizeof(struct dpcd_amd_device_id)];
+	const struct drm_display_info *display_info;
+	bool hide_source_id;
 
 	if (!aconnector)
 		return false;
 
+	display_info = &aconnector->base.display_info;
+	hide_source_id = link->connector_signal == SIGNAL_TYPE_EDP &&
+			 !link->dpcd_sink_ext_caps.bits.oled &&
+			 (display_info->amd_vsdb.version == 1 ||
+			  display_info->amd_vsdb.version == 2) &&
+			 (display_info->hdr_sink_metadata.hdmi_type1.eotf &
+			  BIT(HDMI_EOTF_SMPTE_ST2084));
+
+	if (hide_source_id &&
+	    in_range(address, DP_SOURCE_OUI, sizeof(source_id))) {
+		address = DP_SOURCE_OUI;
+		data = source_id;
+		size = sizeof(source_id);
+	}
+
 	return drm_dp_dpcd_write(&aconnector->dm_dp_aux.aux,
 			address, (uint8_t *)data, size) > 0;
 }
-- 
2.53.0

