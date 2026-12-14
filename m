Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F467606A33B
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZNEWZ2/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5AE310F707;
	Mon, 14 Dec 2026 15:07:19 +0000 (UTC)
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com
 [209.85.167.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C94AE10F707
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:07:10 +0000 (UTC)
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-5c37939f91fso116859e87.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 07:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797260829; x=1797865629; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tll4sQna//iWjg62INf+qrK+2u3VYqF4N65OOqx6BDc=;
 b=oZNEWZ2/pO8lv7/kwyI+37BO1gsnHQamdhG6G5Q5Au7t4/VzUBepykRL9HdBfiWYCn
 2C9sAD/VhYeGKygQD8Xgf/RdKUHHum3lApvXdwJLLnaGtm5FkrlNeJeJFWZXYNkNab/L
 1nZZnXqD0sKX7My53uv+MKxgi+nlW0T5JICpPXUJSHkRM+rsSRWWoad9ZJ0TGW0yGiGw
 SH2AYFthH9syLjg1FF83os9UD97ZGIFkgirscYyxcH3WFyvDLO/caMV6QuIJ1nTpRQ0W
 V6CtMtjeXbox0VIUDiPxmQM9viDaWXcnpSTsR7YYxQWyepwFw51SsvyxcrKn45LXSzvY
 SoKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260829; x=1797865629;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tll4sQna//iWjg62INf+qrK+2u3VYqF4N65OOqx6BDc=;
 b=xuMmkbOSOIxPZ3Q7L3dl9xK1eS5oKhyv4e2MB5HZNcAGvLOxlxWR+0xEvxsKSIK7V4
 ZTGMkGvOasT53hkJW1g/tPFYR8M+1km2m1gLrJMCsnE0F/1WwXElMVayGDGkwV+to2mi
 Kvt+ExkOLT5ZbS/XXECp7HASXYYH+mmXvxBWRqY6QdUJ8dC2xBSPVCFeBhVHgokXnW/I
 U/uwPkrLyB7oeQzPg37lgA9TvVDZYIW+SVyagd9bweOVAMfpwLsVoVjpZ3js0Xu1oUa8
 8eX95JQbg04Ig4JRPj+5wyS31OthCr+mitil6CaoJ3B+dT7GptiOMlVoq/aMiOm08Y37
 dt5Q==
X-Gm-Message-State: AB4q+uFps0/W0DfGQ9AXqatw6cW36LS/UbCBhWIACkYK/4KmqNkyEQdE
 C4CkvYIEAg8fGs4QqRL9A9CITGwP3yP3ECn5LZBbfWFBHnWRpOntpPckXe3rYw==
X-Gm-Gg: AZFdTZfG8f9kmdfKVIGhwp9OI3/koYbFynHkPDFBlSVVa5qgJySKG2iW8Xnchy7ktjT
 59zZYIJgrdg2QzAHK/1sT5aGgQqRhPm8SdRb6Dr+ui0Ea1pzwHTtF8EeYYrB1JF0KbyQnRWprEE
 sp7J2WkqQ4ods2J7RoP1LbvIAe9EVvuFAn4L9QC/x05CKMPp/OC4qlcqutAjP2LGlFSEoRXD85c
 BEvaOevKvQq3eWsJpR+NQlxMAKHKwQtcItbhOhiF6D7eR42hU7lVHWZ1cXbirMRpH6ljxXudMLs
 DxI/6p9XHes5k31TU7+LtoBWdt0mirQKv6REkH1kwIhafgS9yJXVLgx1n13UwBXpTErxumrI/sY
 i1FD9cPKbMa4+Z9VoC+eq4HOR+/GCxuAtsIofGgzmyJ+Jb3oznP0ECcEYxBY3RvzHWYHCxavKGe
 yfQyA3F2eC4UtHxji8MSp3OdgS72T0EAy8t9hgw/fQHh7iI4GFNt44x0Rdi8IYSSR50zw7r6agr
 DrT7/F3C+ySk489Z0+uYEgd4P2wAc99xPbtPHEcf8m1nhXvuXVKRKE/IcP0nis2NLrM26c5Lse5
 rsy7zCZMt7c/e1Hr0HkuqEFAw+8axnhlAGpexmcB
X-Received: by 2002:a05:6512:10cf:b0:5c3:9c93:6281 with SMTP id
 2adb3069b0e04-5c53ba65314mr83197e87.41.1797260828623; 
 Mon, 14 Dec 2026 07:07:08 -0800 (PST)
Received: from term011.lan (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ce04sm9879304f8f.40.2026.12.14.07.07.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:07:08 -0800 (PST)
From: =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
Subject: [PATCH 3/3] drm/amd/display: Debounce HDMI HPD disconnects for sinks
 with the HPD pulse quirk
Date: Mon, 14 Dec 2026 16:07:03 +0100
Message-ID: <20261214150703.1702299-3-zboszor@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214150703.1702299-1-zboszor@gmail.com>
References: <20261214150703.1702299-1-zboszor@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sinks flagged with DRM_EDID_QUIRK_HDMI_HPD_PULSE pulse HPD low shortly
after TMDS is enabled. Use a 2000 ms HDMI HPD debounce for them when
amdgpu.hdmi_hpd_debounce_delay_ms is not set, so the pulse does not tear
the link down; a non-zero module parameter still takes precedence.

The debounce work can now be needed even when the module parameter is
unset, so initialise it for every connector and cancel it on destroy
whenever it was initialised.

Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
Co-authored-by: Copilot
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h   |  5 +++++
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c |  9 +++++----
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c   | 13 ++++++++++---
 3 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index 0b82930576e1..44269b47a6b5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -64,6 +64,11 @@ enum amd_vsdb_panel_type {
  * Maximum HDMI HPD debounce delay in milliseconds
  */
 #define AMDGPU_DM_MAX_HDMI_HPD_DEBOUNCE_MS 5000
+/*
+ * HPD debounce delay used for sinks with DRM_EDID_QUIRK_HDMI_HPD_PULSE when
+ * the module parameter is not set
+ */
+#define AMDGPU_DM_HDMI_HPD_QUIRK_DEBOUNCE_MS 2000
 /*
  * #include "include/amdgpu_dal_power_if.h"
  * #include "amdgpu_dm_irq.h"
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 69a05dc8d935..9725f942bacf 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -2013,7 +2013,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_connector_destroy(struct drm_connector *connecto
 		drm_dp_mst_topology_mgr_destroy(&aconnector->mst_mgr);
 
 	/* Cancel and flush any pending HDMI HPD debounce work */
-	if (aconnector->hdmi_hpd_debounce_delay_ms) {
+	if (aconnector->hdmi_hpd_debounce_work.work.func) {
 		cancel_delayed_work_sync(&aconnector->hdmi_hpd_debounce_work);
 		if (aconnector->hdmi_prev_sink) {
 			dc_sink_release(aconnector->hdmi_prev_sink);
@@ -3327,12 +3327,13 @@ void amdgpu_dm_connector_init_helper(struct amdgpu_display_manager *dm,
 	if (amdgpu_hdmi_hpd_debounce_delay_ms) {
 		aconnector->hdmi_hpd_debounce_delay_ms = min(amdgpu_hdmi_hpd_debounce_delay_ms,
 							     AMDGPU_DM_MAX_HDMI_HPD_DEBOUNCE_MS);
-		INIT_DELAYED_WORK(&aconnector->hdmi_hpd_debounce_work, amdgpu_dm_hdmi_hpd_debounce_work);
-		aconnector->hdmi_prev_sink = NULL;
-		aconnector->hdmi_prev_link_state_valid = false;
 	} else {
 		aconnector->hdmi_hpd_debounce_delay_ms = 0;
 	}
+	/* Also needed for sinks with DRM_EDID_QUIRK_HDMI_HPD_PULSE */
+	INIT_DELAYED_WORK(&aconnector->hdmi_hpd_debounce_work, amdgpu_dm_hdmi_hpd_debounce_work);
+	aconnector->hdmi_prev_sink = NULL;
+	aconnector->hdmi_prev_link_state_valid = false;
 
 	dm->hdmi_frl_status_polling_delay_ms = 200;
 	INIT_DELAYED_WORK(&dm->hdmi_frl_status_polling_work, hdmi_frl_status_polling_work);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 30db276ec78b..ed0ce5483fb5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -45,6 +45,7 @@
 #include "ivsrcid/dcn/irqsrcs_dcn_1_0.h"
 #include "modules/inc/mod_freesync.h"
 #include <drm/drm_vblank.h>
+#include <drm/drm_edid.h>
 
 /**
  * DOC: overview
@@ -1391,6 +1392,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 	struct dc *dc = aconnector->dc_link->ctx->dc;
 	bool ret = false;
 	bool debounce_required = false;
+	unsigned int debounce_delay_ms;
 
 	if (adev->dm.disable_hpd_irq)
 		return;
@@ -1416,7 +1418,12 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 	/*
 	 * Check for HDMI disconnect with debounce enabled.
 	 */
-	debounce_required = (aconnector->hdmi_hpd_debounce_delay_ms > 0 &&
+	debounce_delay_ms = aconnector->hdmi_hpd_debounce_delay_ms;
+	if (!debounce_delay_ms &&
+	    drm_edid_has_quirk(connector, DRM_EDID_QUIRK_HDMI_HPD_PULSE))
+		debounce_delay_ms = AMDGPU_DM_HDMI_HPD_QUIRK_DEBOUNCE_MS;
+
+	debounce_required = (debounce_delay_ms > 0 &&
 			      dc_is_hdmi_signal(aconnector->dc_link->connector_signal) &&
 			      new_connection_type == dc_connection_none &&
 			      aconnector->dc_link->local_sink != NULL);
@@ -1438,7 +1445,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 		 * HDMI signals from physical unplugs.
 		 */
 		drm_dbg_kms(dev, "HDMI HPD: Disconnect detected, scheduling debounce work (%u ms)\n",
-			    aconnector->hdmi_hpd_debounce_delay_ms);
+			    debounce_delay_ms);
 
 		/* Cache the current sink for later comparison */
 		if (aconnector->hdmi_prev_sink)
@@ -1454,7 +1461,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 		/* Schedule delayed detection. */
 		if (mod_delayed_work(system_percpu_wq,
 				 &aconnector->hdmi_hpd_debounce_work,
-				 msecs_to_jiffies(aconnector->hdmi_hpd_debounce_delay_ms)))
+				 msecs_to_jiffies(debounce_delay_ms)))
 			drm_dbg_kms(dev, "HDMI HPD: Re-scheduled debounce work\n");
 
 	} else {
-- 
2.56.1

