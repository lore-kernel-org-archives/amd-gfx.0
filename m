Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E151F606A329
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UffjysL3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC59910F260;
	Sun, 13 Dec 2026 20:45:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A2DA10F258;
 Sun, 13 Dec 2026 20:45:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D5E02612AE;
 Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797194739;
 b=erxZFmfSRxZtZ45XUp1+HVpxmqFEvrbHt2pGfJdrCxzM1M9xXUP5ERufbZCY6r/eBKwP
 A1haokv2aXYN3TD24GNJb38Yfl9UeVkD0SDFg+O0pZY8xvQ+hzWLd9CkMUP7IwQ81aC1j
 P3VPEAqacjoqVYFdbjpKw0tKCXeprX8f6wmIv8EUqm1zLWx7/GmzbwwK3alRuVVqJ1Q6h
 YqgUZ/0alMaTH6JWWOCsA/Nx3c2o8HjMVA1xmb0Xs9hnU7qF170mD3btyJeNGCP5SNIIg
 FL/zjrYmTD+WXa/DocCiOv43AtMVjdHjEdnym8B6SFU7X1BkMkZOSi384vGP3jpMzOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797194739;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=MV+2ycfpVmTvgnFGtcJK3R3tj17HTijWbJL6Zhxm0j0=;
 b=RTTR+A0dqNvTZotXWQgYO13VYq2aO7oKgLfUSYL0vBdfgpZ3GquoNrbEWRT1DQLT7jXG
 zFJ/AgwpRU1jZF6iQ3iBGEHjsybf69DVdMXJkFGblgjV6P719n3mC/6rabgQrVLRZP4L/
 UiqS7qD6Bf8dcK1W+pMGFw4dTDk/WgQcCuq8Ba9ojID0tRBljc+JcV67ZTC3xsGUhxyeD
 W8gsRrTCy5Wcu3zQbm5Otc2BLg1iIgWsNRmH78yLKi1Pmglm/2XXjVZfnRfd7TdIyLyDc
 haVNN61hEbtvtpZkrVE+auDpFKqaQMUdLK8aOeS6mm5ijGS3P6i/eEOZPEzGoCI9trA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 719F31F01566;
 Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194739;
 bh=MV+2ycfpVmTvgnFGtcJK3R3tj17HTijWbJL6Zhxm0j0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=UffjysL3EOcSt3QKt9t0+lWkfJWDxf4D2k8icL5WsI1CAss1/E5Q5xXXjUV/2XAZP
 /SvmY+QVnzl3uw6EVMn4RdabNmj84lwcQumIEXNHlVWg0fWWJKEoIpeY2InEJY9vG3
 KwrpB5PcrBXgNeGQ4mNaOpICYVb+TpQB3ehiJ22+YrM14HKr38axUXHBwjT1OQu6eA
 i/uttD7TgEu4kagE1J0sK3qydK4eMzyilQn3vh00VodC0wNF8G6/oZotO9yFGuH5by
 QJBioUL4HhJ9tWVl7VyBeor0dUrxx5IPJYkugrWIvHA0QtSPa72kxhlnHJhTAJ01b0
 R0ed+K0Mpeyuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F0949536C6;
 Sun, 13 Dec 2026 20:45:37 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:38 +0000
Subject: [PATCH 4/9] drm/probe-helper: Use drm_connector_for_each_mode()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-drm-connector-modes-lockdep-v1-4-3d30b2915dfa@hsal.es>
References: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
In-Reply-To: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
 Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1743; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=t87GylkbAqZlesZHPdVGzZILaXlsLS6brSOEdkKxOqM=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ30vuqNf92nNQ+/NqpsM2zK0HbIs1kiq//2Btj
 rHMuVrAdqejlIVBjItBVkyRRfeGJwPLxMkzc4qeL4GZw8oEMoSBi1MAJhKsw/A/hvnJ8iO+JW79
 PmIPElnVjKs0pGqMD+jOX+xVG1Vt/H8Cw/9UvcawGxNLAq4meHj9+HEy9ZWcaPBTzxuveyt3Cc+
 uK+QGACz8R84=
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: hugo@hsal.es
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hugo Sales <hugo@hsal.es>

drm_helper_probe_single_connector_modes() and
__drm_helper_update_and_validate() run under mode_config.mutex. Walk
connector->modes with drm_connector_for_each_mode() so lockdep checks
it, not only the WARN_ON() at the start of the probe

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/drm_probe_helper.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40fdaac4..65c8b1db9dcc 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -460,7 +460,7 @@ static int __drm_helper_update_and_validate(struct drm_connector *connector,
 	if (connector->stereo_allowed)
 		mode_flags |= DRM_MODE_FLAG_3D_MASK;
 
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (mode->status != MODE_OK)
 			continue;
 
@@ -582,7 +582,7 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 		WARN_ON(ret < 0);
 
 	/* set all old modes to the stale state */
-	list_for_each_entry(mode, &connector->modes, head)
+	drm_connector_for_each_mode(mode, connector)
 		mode->status = MODE_STALE;
 
 	old_status = connector->status;
@@ -714,7 +714,7 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 	drm_dbg_kms(dev, "[CONNECTOR:%d:%s] probed modes:\n",
 		    connector->base.id, connector->name);
 
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		drm_mode_set_crtcinfo(mode, CRTC_INTERLACE_HALVE_V);
 		drm_dbg_kms(dev, "Probed mode: " DRM_MODE_FMT "\n",
 			    DRM_MODE_ARG(mode));

-- 
2.56.0


