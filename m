Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C779E606A32E
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXoWuDQu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 412CF10F26A;
	Sun, 13 Dec 2026 20:45:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECDE210F261;
 Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 426B16011C;
 Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797194739;
 b=rc/sAj0EFVcKJv9l9K/a5BnMtESSy++yAXhxRxUpSZ49UUhzfHo5ljXD+zWpTbYj9qaY
 jRoTcg/Ofh0rPPtvlil/leKzsrsdxi1UGAQjBfRONLJGmN4H/N5IE5iy6kb4pAoVOr+Y7
 e727pnpqa87gaqyqUNZdMdJHgJhMUDHAOg6Bo9H+BTtW6jWGarFsjc8DstjcFnSfAwUHg
 Odjmx8mL41OEmFrNeJQoKFpJESNQotsRaayP+lbVUbm2oi6Sg9Dqzrx5dR3EM3plbms6f
 7A+gC692LuTazlopCqABe84nWW4ojugtLgwhJU/orBV/Gjzas7A/p+eu5ZfRAs7yKXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797194739;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=7UxpBXQ/3E6tHD+s0EEhgDLBgZ4LjW+VPiBqk+HV4xs=;
 b=JIR4HvcRtKkpnWb8cOL0zyaJHsEjq2YToWkE/KgAKgaL6eC33ltBmY5Gv7BePp10Df6g
 yMLfLAZJHsq1BPiS7kb9JZdKtgPypHQWjoUx9ye3eDQ47ZbABQxBs55DfmI9gadkykn5o
 2r+0WzbAOU3v2fH11fCFlhZF2mKBT7Kjt0x8/ZxVs65vG9un1ypxQtE4m1plKgC85lJ2D
 H64vXM8vVSrZIXRSfz5i55xd/iLBuzPkkVOVA7Sv1To3lcBCl25fNzHzP7hXvlDXT1bBi
 jNGaD/uVUL+QNkwx4bCH6CkPnTxI3OZctMgWhD2KA+787RP4ZNYowGvpHsORT6icexQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C55391F01562;
 Sun, 13 Dec 2026 20:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194738;
 bh=7UxpBXQ/3E6tHD+s0EEhgDLBgZ4LjW+VPiBqk+HV4xs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fXoWuDQumZue2C7e3vl2CxhNpAYp3pXS6Z1EsOKPWQP3nTbr1D7Ki5/dXJuFnC81M
 WSVTnAYhdG9Sl8dGDX7Z2fRoWdANB4uxPYYVdbsGaUQbpQew/Ii3AiF1xyRqYeIqaf
 V6IicYtfPMBuShUyAbcgLJbnPgOlwf7HKU8ZJywDX1/uoWpwzhK69ZKp71rzAOvwFp
 GZ4UtikuGcUuy/Cca5fnML5YEfeYs9ioRX2Gq39G/zM38gsD7kfTlwZmbRHtwEI+CP
 5dGcaAOGMUZI8zm//To8EiOlrnByd8pUZIJbISNoZW48PDDKKcdbbGWHDPXbciYvep
 DHC553FaIA+DQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 529F8536B5;
 Sun, 13 Dec 2026 20:45:37 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:35 +0000
Subject: [PATCH 1/9] drm/connector: Add drm_connector_for_each_mode()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-drm-connector-modes-lockdep-v1-1-3d30b2915dfa@hsal.es>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2298; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=JKHqg5OMNipcN3YDMNUICGXlNgXAZhU0v5utbzB8BIw=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ3ye6rUoVN+ZSst/07ODOqc/E/i58nDyh19Ts0
 jcZuTu+QnM7SlkYxLgYZMUUWXRveDKwTJw8M6fo+RKYOaxMIEMYuDgFYCKHrRkZVsiJh+9POxkY
 tvHT0cAL1bKuDMrTXzF1nxc1T54bUXfiLsN/D/knS03ObrbZff9wNrdiT/jEkElBD1w6wvTn9Z1
 7b5zKDABmKEgp
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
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
Reply-To: hugo@hsal.es
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hugo Sales <hugo@hsal.es>

Add drm_connector_for_each_mode(), which asserts mode_config.mutex
with lockdep like drm_client_for_each_modeset(), and
drm_connector_assert_modes_held() for callers that use
list_empty() or list_first_entry()

Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Link: https://lore.kernel.org/r/auh8pUx_kXUYSdZ8@intel.com
Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 include/drm/drm_connector.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 2f9dd780809f..c5d20bc830c7 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2433,7 +2433,8 @@ struct drm_connector {
 	/**
 	 * @modes:
 	 * Modes available on this connector (from fill_modes() + user).
-	 * Protected by &drm_mode_config.mutex.
+	 * Protected by &drm_mode_config.mutex. Walk it with
+	 * drm_connector_for_each_mode(), which asserts the lock.
 	 */
 	struct list_head modes;
 
@@ -3062,4 +3063,29 @@ int drm_connector_attach_color_format_property(struct drm_connector *connector,
 	drm_for_each_encoder_mask(encoder, (connector)->dev, \
 				  (connector)->possible_encoders)
 
+/**
+ * drm_connector_assert_modes_held - check that the mode list of a connector is locked
+ * @connector: &struct drm_connector pointer
+ *
+ * Asserts with lockdep that the caller holds &drm_mode_config.mutex, which
+ * protects &drm_connector.modes
+ */
+#define drm_connector_assert_modes_held(connector) \
+	lockdep_assert_held(&(connector)->dev->mode_config.mutex)
+
+/**
+ * drm_connector_for_each_mode - iterate over the modes of a connector
+ * @mode: &struct drm_display_mode pointer used as cursor
+ * @connector: &struct drm_connector pointer
+ *
+ * Iterates over &drm_connector.modes. The caller must hold
+ * &drm_mode_config.mutex. The loop body must not remove @mode from the list
+ */
+#define drm_connector_for_each_mode(mode, connector) \
+	for (({ drm_connector_assert_modes_held(connector); }), \
+	     mode = list_first_entry(&(connector)->modes, \
+				     struct drm_display_mode, head); \
+	     !list_entry_is_head(mode, &(connector)->modes, head); \
+	     mode = list_next_entry(mode, head))
+
 #endif

-- 
2.56.0


