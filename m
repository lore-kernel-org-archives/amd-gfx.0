Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84D1606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 18:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fy4fO1kZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54E7610E91F;
	Sun, 20 Dec 2026 18:38:55 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB0810E14B
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 18:38:49 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c525b413cceso635391966b.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 10:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797791927; x=1798396727; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hLE+jTANHAOgJHnIMRKMKSuAoxVuv5Cxzi/iZJcY7Ek=;
 b=fy4fO1kZQiaXwZPzUryrljorqAVRw+b0sGU1bwd73bYGzUtypT8iGdadUNWtKcEWfC
 NSbXOI3DvdOxCl/lAJMpH54SPb2OuhBIKE7BFdqsCeGFeF2ROIMv/rRi/OXlz07V/RDg
 mIrABlTNpModHYbX/cMOks1v4MkoPZCSaqI6rOCQq7N9J9PVHMqyi4D9GSWI2hYEGTAd
 6cZCT9f6eEG5wq1/WaUwgN16tI+Zlbbgcx4RrIt3cfVmlTwGZZCPJVrOT1UD32SaKvlN
 rRS+XehH9DOI0o8szXmtFF5uvCt1fmDDtssUTu862wiG1Ab4hDzODTMd1v34GdiN/JHm
 HeoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797791927; x=1798396727;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hLE+jTANHAOgJHnIMRKMKSuAoxVuv5Cxzi/iZJcY7Ek=;
 b=AqhJvuaSgXqSZAZnSJhoDMtnnYWPXf4IQjPoBNZ0cmTiv6WwY8Q4EtkqkAzhdGOmGd
 ONlPnIikbiH0wODoDwA4mBpHTnD24oVGh0dW8sCizRy1CnudYJHkIvupdR6ihjxFcsIY
 I38+Zz/jr2rDQruy1oNtXF1sww2w2DCnbqELwwfjXu9Zr4zn4YrCi8BpXR1EkkNFJAEL
 VESDeKoUg1JQNyJhzTiuN5NgOVz2fuT3/VXqhMjRgitxfVMQEXDEI9XnEgtm8W89Imax
 CCsUeRHoDouzoO/YaaEToGsp8GOrsp6OmtbikExyXp2JR4/EETgLXssi9TVbfTumJN2u
 jH1g==
X-Gm-Message-State: AB4q+uHapPIYQ1zLFpK3HlNmknRdoTpY9r48ocztEqhXQ4qofmGlQ4O6
 TV2pBPKgyuxtOdVUqi0VVJtqlC3E7Xr/NtC5GkkBQLTRCmi+1qGm3XA4+zwyNlGgdAo=
X-Gm-Gg: AZFdTZd7NI6ghlRd1L9bOgNpvjTajIUoQgAjt1xBFzVBORPaq5zNR/LdQMj5Frk4nnL
 o1IzxtAFz5kytHcPZiBeMQyNLEuGYU+DTiY/bEchk21ITyHFXGwzHg/wteGLZMPzW4zc/myYSpZ
 Zy7QEXHanha6D/X0F01Gt6ffoDCtG4tNP1gavgC++OpoCGlV/OCHoFeGUkaKNSoy+8nHemCA8qV
 BDIFNcBkYY4H+G/bkMVb8lAO+qsxrb0f0ZOdO/xcnSfi8WcvMuv/Ac0goeyt6JBnbHUMCcYUuSo
 PIDl2JuegUwwS1855VQ5RLxgbeCVmnoF/xSzSfnkzkAfaNc2mIoKxJg1LpWLSjxD8ynYR8noueL
 kPTIsLpj3je7eoG2bJfAyWFC/Sx2r6MISfIvhLsY4Z/PaRlOqam3gjhlwvWP9flCm07CYdYylgG
 8NnbDzolngy8EcpQIYB/mjpc+8wseY0RQ4jjktEV9Xv+unoM03fj509NG94W6/eb1ITE2aEQKDX
 tr1T7EkhDQly50zuFehOq0ZZ5pb5FzFG0Mdm/5S0IkxN7p4yY9aK/b3iSTxBgf7Kux0bAsV6v4t
 XxakqGElLcgZkgWSb2xL/SSaEVZLcwEVOnJICqSsnWLMhbQIwR0yVoYXIL8kuO01jSH+gVPlMM2
 3ElWUBKm7NDIKUGa8f7/q/GdMVi95wQ==
X-Received: by 2002:a17:907:968d:b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c599c200678mr274783366b.4.1797791927177; 
 Sun, 20 Dec 2026 10:38:47 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 10:38:46 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Alex Hung <alex.hung@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v4 2/2] drm/amd/display: Check the FRL link again while a
 Samsung TV wakes up
Date: Sun, 20 Dec 2026 19:38:43 +0100
Message-ID: <20261220183843.344130-3-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
References: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After waking up, a Samsung QE65Q80T (2020) raises HPD seconds before it
answers FRL link training. Link verification then settles for a lower
rate, where 4K 120 Hz needs DSC, until the next hotplug.

Add a frl_wake_timeout_ms panel patch for this TV. On hotplug and at
boot, run dc_link_detect() again every second, for up to 15 s (3 s at
boot), until the link trains at the advertised rate. The wait takes
dc_lock only with mutex_trylock() and holds a runtime PM reference. A
suspend, a GPU reset or a shutdown ends it without a connector update,
so after a reset the TV needs a new hotplug.

Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrzej Piątyszek <andrzej.piatyszek@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 208 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  12 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   4 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 511 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 7 files changed, 768 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a1..b4d63eab8 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -89,6 +89,7 @@
 #include <drm/drm_privacy_screen_consumer.h>
 #include <drm/display/drm_dp_mst_helper.h>
 #include <drm/display/drm_hdmi_helper.h>
+#include <drm/display/drm_scdc_helper.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_uapi.h>
 #include <drm/drm_atomic_helper.h>
@@ -1944,6 +1945,208 @@ void amdgpu_dm_apply_delay_after_dpcd_poweroff(struct amdgpu_device *adev,
 }
 EXPORT_IF_KUNIT(amdgpu_dm_apply_delay_after_dpcd_poweroff);
 
+/* Pause between two link checks while a sink with frl_wake_timeout_ms is silent */
+#define AMDGPU_DM_FRL_WAKE_RECHECK_MS 1000
+
+/*
+ * Limit for the wait at boot. Until the boot detection is done, the GPU has
+ * no DRM device, so the boot splash and the display manager wait as well.
+ * Plymouth, for example, falls back to text mode after 8 s by default.
+ */
+#define AMDGPU_DM_FRL_WAKE_BOOT_MS 3000
+
+/*
+ * Whether another check could bring the link up to the FRL rate that its sink
+ * advertises. The caller holds dc_lock, because dc_link_detect() replaces the
+ * sink and the committed streams under it, and uses the same DDC bus.
+ */
+static bool dm_frl_should_wait(const struct dc_link *link)
+{
+	const struct amdgpu_dm_connector *aconnector = link->priv;
+	const struct dc_state *state = link->dc->current_state;
+	unsigned int i;
+	u8 version;
+
+	if (!aconnector || !link->local_sink ||
+	    !link->local_sink->edid_caps.panel_patch.frl_wake_timeout_ms ||
+	    !link->local_sink->edid_caps.max_frl_rate ||
+	    link->frl_flags.force_frl_rate ||
+	    link->frl_verified_link_cap.frl_link_rate >=
+	    link->frl_reported_link_cap.frl_link_rate)
+		return false;
+
+	/*
+	 * DC drives FRL on one HDMI link at a time. While another link has an
+	 * FRL stream, DC links this sink without FRL training, so waiting can't
+	 * help.
+	 */
+	for (i = 0; state && i < state->stream_count; i++) {
+		if (state->streams[i]->link != link &&
+		    dc_is_hdmi_frl_signal(state->streams[i]->signal))
+			return false;
+	}
+
+	/*
+	 * A sink in standby can keep HPD high and its EDID readable, but leave
+	 * SCDC silent. DC then reads SCDC sink version 0 and links the sink
+	 * without FRL training as well. The sink can stay in standby for hours,
+	 * so don't wait for it.
+	 */
+	return drm_scdc_readb(&aconnector->i2c->base, SCDC_SINK_VERSION,
+			      &version) == 0 && version;
+}
+
+static bool dm_frl_wait_allowed(struct amdgpu_device *adev)
+{
+	/*
+	 * A suspend and a GPU reset both wait for the hotplug work to finish,
+	 * and a shutdown removes the DDC buses that the next check would use.
+	 */
+	return !READ_ONCE(adev->shutdown) && !READ_ONCE(adev->in_suspend) &&
+	       !amdgpu_in_reset(adev);
+}
+
+/*
+ * How long to wait for a sink with the frl_wake_timeout_ms panel patch. At
+ * boot, AMDGPU_DM_FRL_WAKE_BOOT_MS limits the wait.
+ */
+STATIC_IFN_KUNIT unsigned int dm_frl_wake_timeout_ms(const struct dc_sink *sink,
+						     enum dc_detect_reason reason)
+{
+	unsigned int timeout_ms = sink->edid_caps.panel_patch.frl_wake_timeout_ms;
+
+	if (reason == DETECT_REASON_BOOT)
+		return min(timeout_ms, AMDGPU_DM_FRL_WAKE_BOOT_MS);
+
+	return timeout_ms;
+}
+EXPORT_IF_KUNIT(dm_frl_wake_timeout_ms);
+
+/**
+ * amdgpu_dm_frl_wake_wait_ms() - How long to check an FRL link again for a slow sink
+ * @adev: amdgpu device
+ * @link: link that dc_link_detect() has just checked
+ * @reason: reason for that check
+ * @detected: result of that check
+ *
+ * Some HDMI 2.1 sinks raise HPD seconds before they answer FRL link training,
+ * so dc_link_detect() settles for a lower FRL rate, or for TMDS, until the next
+ * hotplug. After a hotplug wait on this connector ran out, this returns 0 until
+ * a check reaches the advertised rate again: a cable that can't carry that rate
+ * costs one wait, not one per hotplug. The caller holds dc_lock and calls this
+ * right after dc_link_detect().
+ *
+ * Return: how long amdgpu_dm_wait_for_frl_sink() should wait, in ms, or 0.
+ */
+unsigned int amdgpu_dm_frl_wake_wait_ms(struct amdgpu_device *adev,
+					struct dc_link *link,
+					enum dc_detect_reason reason, bool detected)
+{
+	struct amdgpu_dm_connector *aconnector = link->priv;
+
+	if (!detected || !aconnector || !link->local_sink ||
+	    !dm_frl_wait_allowed(adev))
+		return 0;
+
+	if (link->frl_verified_link_cap.frl_link_rate >=
+	    link->frl_reported_link_cap.frl_link_rate) {
+		aconnector->frl_wake_gave_up = false;
+		return 0;
+	}
+
+	if (aconnector->frl_wake_gave_up || !dm_frl_should_wait(link))
+		return 0;
+
+	return dm_frl_wake_timeout_ms(link->local_sink, reason);
+}
+EXPORT_IF_KUNIT(amdgpu_dm_frl_wake_wait_ms);
+
+/**
+ * amdgpu_dm_wait_for_frl_sink() - Check an FRL link again until a slow sink answers
+ * @adev: amdgpu device
+ * @link: link that dc_link_detect() has just checked
+ * @reason: reason for that check, passed again to each new check
+ * @detected: result of that check
+ * @wait_ms: what amdgpu_dm_frl_wake_wait_ms() returned for that check
+ *
+ * This runs dc_link_detect() again every second for up to @wait_ms, until the
+ * link trains at the advertised rate. It holds a runtime PM reference:
+ * userspace still sees the connector as disconnected, so the GPU could
+ * otherwise runtime suspend in the middle of the wait. It never blocks on
+ * dc_lock, which a GPU reset holds while it waits for the hotplug work. The
+ * caller must not hold dc_lock, and should tell userspace about the sink only
+ * afterwards, so that userspace sets the mode once.
+ *
+ * Return: the result of the last dc_link_detect() call, or false if a suspend,
+ * a GPU reset or a shutdown ended the wait, so that the caller doesn't update
+ * the connector: that could commit while a GPU reset holds dc_lock.
+ */
+bool amdgpu_dm_wait_for_frl_sink(struct amdgpu_device *adev,
+				 struct dc_link *link,
+				 enum dc_detect_reason reason, bool detected,
+				 unsigned int wait_ms)
+{
+	struct amdgpu_dm_connector *aconnector = link->priv;
+	struct device *dev = adev_to_drm(adev)->dev;
+	unsigned long recheck = msecs_to_jiffies(AMDGPU_DM_FRL_WAKE_RECHECK_MS);
+	unsigned long timeout = jiffies + msecs_to_jiffies(wait_ms);
+	bool wait = wait_ms > 0;
+	bool checked = false;
+	int pm_ref;
+
+	if (!wait)
+		return detected;
+
+	/* 0: the GPU is already runtime suspending, so don't wait */
+	pm_ref = pm_runtime_get_if_active(dev);
+	if (!pm_ref)
+		return detected;
+
+	while (wait) {
+		/* No pause that would end after the timeout */
+		if (!time_before(jiffies + recheck, timeout)) {
+			if (checked && reason != DETECT_REASON_BOOT)
+				aconnector->frl_wake_gave_up = true;
+			break;
+		}
+
+		msleep(AMDGPU_DM_FRL_WAKE_RECHECK_MS);
+		if (!dm_frl_wait_allowed(adev)) {
+			detected = false;
+			break;
+		}
+
+		if (!mutex_trylock(&adev->dm.dc_lock))
+			continue;
+
+		drm_dbg_driver(adev_to_drm(adev),
+			       "Link %d at FRL rate %d below sink rate %d, checking again\n",
+			       link->link_index,
+			       link->frl_verified_link_cap.frl_link_rate,
+			       link->frl_reported_link_cap.frl_link_rate);
+		dc_exit_ips_for_hw_access(adev->dm.dc);
+		detected = dc_link_detect(link, reason);
+		if (!dm_frl_wait_allowed(adev)) {
+			/* A shutdown can remove the DDC bus */
+			detected = false;
+			wait = false;
+		} else if (detected) {
+			wait = dm_frl_should_wait(link);
+		} else {
+			/* A waking sink can fail the EDID read */
+			wait = link->type != dc_connection_none;
+		}
+		mutex_unlock(&adev->dm.dc_lock);
+		checked = true;
+	}
+
+	if (pm_ref > 0)
+		pm_runtime_put_autosuspend(dev);
+
+	return detected;
+}
+EXPORT_IF_KUNIT(amdgpu_dm_wait_for_frl_sink);
+
 /**
  * amdgpu_dm_dump_links_and_sinks - Debug dump of all DC links and their sinks
  * @adev: amdgpu device pointer
@@ -2714,11 +2917,16 @@ static int amdgpu_dm_initialize_drm_device(struct amdgpu_device *adev)
 			amdgpu_dm_update_connector_after_detect(aconnector);
 		} else {
 			bool ret = false;
+			unsigned int frl_wait_ms;
 
 			mutex_lock(&dm->dc_lock);
 			dc_exit_ips_for_hw_access(dm->dc);
 			ret = dc_link_detect(link, DETECT_REASON_BOOT);
+			frl_wait_ms = amdgpu_dm_frl_wake_wait_ms(adev, link,
+								 DETECT_REASON_BOOT, ret);
 			mutex_unlock(&dm->dc_lock);
+			ret = amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_BOOT, ret,
+							  frl_wait_ms);
 
 			if (ret) {
 				amdgpu_dm_update_connector_after_detect(aconnector);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc..162ac2627 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -976,6 +976,9 @@ struct amdgpu_dm_connector {
 	struct delayed_work hdmi_hpd_debounce_work;
 	struct dc_sink *hdmi_prev_sink;
 
+	/* A wait for a slow FRL sink ran out, see amdgpu_dm_frl_wake_wait_ms() */
+	bool frl_wake_gave_up;
+
 	/* HDMI compliance automation */
 	bool hdmi_comp_auto;
 };
@@ -1251,6 +1254,13 @@ bool dm_should_disable_stutter(struct pci_dev *pdev);
 void amdgpu_dm_emulated_link_detect(struct dc_link *link);
 void amdgpu_dm_apply_delay_after_dpcd_poweroff(struct amdgpu_device *adev,
 											   struct dc_sink *sink);
+unsigned int amdgpu_dm_frl_wake_wait_ms(struct amdgpu_device *adev,
+					struct dc_link *link,
+					enum dc_detect_reason reason, bool detected);
+bool amdgpu_dm_wait_for_frl_sink(struct amdgpu_device *adev,
+				 struct dc_link *link,
+				 enum dc_detect_reason reason, bool detected,
+				 unsigned int wait_ms);
 
 struct __drm_planes_state *amdgpu_dm_get_next_zpos(struct drm_atomic_commit *state,
 						   struct __drm_planes_state *prev);
@@ -1439,6 +1449,8 @@ int initialize_plane(struct amdgpu_display_manager *dm, struct amdgpu_mode_info
 int fill_dc_plane_attributes(struct amdgpu_device *adev, struct dc_plane_state *dc_plane_state,
 			     struct drm_plane_state *plane_state,
 			     struct drm_crtc_state *crtc_state);
+unsigned int dm_frl_wake_timeout_ms(const struct dc_sink *sink,
+				    enum dc_detect_reason reason);
 #endif
 
 #endif /* __AMDGPU_DM_H__ */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd..84a1dbccb 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -205,6 +205,17 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 		    (link->link_index ^ 1) < link->dc->link_count)
 			link->dc->links[link->link_index ^ 1]->apple_imac_peer = link;
 		break;
+	/*
+	 * Workaround for the Samsung QE65Q80T (2020), which can raise HPD
+	 * seconds before it answers HDMI FRL link training after waking up.
+	 * It reports 0x7003 with FreeSync on and 0x7004 with FreeSync off.
+	 */
+	case drm_edid_encode_panel_id('S', 'A', 'M', 0x7003):
+	case drm_edid_encode_panel_id('S', 'A', 'M', 0x7004):
+		drm_dbg_driver(dev, "Wait up to 15s for FRL link training on panel id %X\n",
+			       panel_id);
+		edid_caps->panel_patch.frl_wake_timeout_ms = 15000;
+		break;
 	default:
 		return;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a..210ecd295 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -1380,6 +1380,7 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 	struct dc *dc = aconnector->dc_link->ctx->dc;
 	bool ret = false;
 	bool debounce_required = false;
+	unsigned int frl_wait_ms;
 
 	if (adev->dm.disable_hpd_irq)
 		return;
@@ -1452,8 +1453,11 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 			mutex_lock(&adev->dm.dc_lock);
 		dc_exit_ips_for_hw_access(dc);
 		ret = dc_link_detect(aconnector->dc_link, reason);
+		frl_wait_ms = amdgpu_dm_frl_wake_wait_ms(adev, aconnector->dc_link, reason, ret);
 		if (!amdgpu_in_reset(adev))
 			mutex_unlock(&adev->dm.dc_lock);
+		ret = amdgpu_dm_wait_for_frl_sink(adev, aconnector->dc_link, reason, ret,
+						  frl_wait_ms);
 		if (ret) {
 			/* w/a delay for certain panels */
 			amdgpu_dm_apply_delay_after_dpcd_poweroff(adev, aconnector->dc_sink);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index d45397b5b..9e848c826 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -255,6 +255,26 @@ static void dm_test_apply_edid_quirks_unknown_noop(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, edid_caps.panel_patch.remove_sink_ext_caps);
 	KUNIT_EXPECT_FALSE(test, edid_caps.panel_patch.disable_colorimetry);
 	KUNIT_EXPECT_FALSE(test, link->wa_flags.skip_phy_ssc_reduction);
+	KUNIT_EXPECT_EQ(test, edid_caps.panel_patch.frl_wake_timeout_ms, 0U);
+}
+
+/**
+ * dm_test_apply_edid_quirks_frl_wake_timeout - Test Samsung QE65Q80T FRL wake quirk
+ * @test: The KUnit test context
+ */
+static void dm_test_apply_edid_quirks_frl_wake_timeout(struct kunit *test)
+{
+	u32 freesync_on_id = drm_edid_encode_panel_id('S', 'A', 'M', 0x7003);
+	u32 freesync_off_id = drm_edid_encode_panel_id('S', 'A', 'M', 0x7004);
+	struct dc_edid_caps freesync_on = {0};
+	struct dc_edid_caps freesync_off = {0};
+	struct dc_link *link = dm_test_quirk_link(test);
+
+	apply_edid_quirks(link, dm_test_edid_with_panel_id(test, freesync_on_id), &freesync_on);
+	apply_edid_quirks(link, dm_test_edid_with_panel_id(test, freesync_off_id), &freesync_off);
+
+	KUNIT_EXPECT_EQ(test, freesync_on.panel_patch.frl_wake_timeout_ms, 15000U);
+	KUNIT_EXPECT_EQ(test, freesync_off.panel_patch.frl_wake_timeout_ms, 15000U);
 }
 
 /**
@@ -4904,6 +4924,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_apply_edid_quirks_unknown_noop),
 	KUNIT_CASE(dm_test_apply_edid_quirks_disable_second_tile),
 	KUNIT_CASE(dm_test_apply_edid_quirks_force_freesync_min_60),
+	KUNIT_CASE(dm_test_apply_edid_quirks_frl_wake_timeout),
 	/* dm_helpers_parse_edid_caps */
 	KUNIT_CASE(dm_test_parse_edid_caps_null_edid),
 	KUNIT_CASE(dm_test_parse_edid_caps_null_caps),
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
index 28ea2f8fb..beafc8234 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
@@ -6,7 +6,9 @@
  */
 
 #include <kunit/test.h>
+#include <linux/i2c.h>
 #include <linux/pci.h>
+#include <linux/pm_runtime.h>
 #include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_connector.h>
@@ -31,6 +33,7 @@
 #include "amd_shared.h"
 #include "amdgpu.h"
 #include "amdgpu_mode.h"
+#include "amdgpu_reset.h"
 #include "atom.h"
 #include "amdgpu_dm.h"
 #include "amdgpu_dm_audio.h"
@@ -1264,6 +1267,494 @@ static void dm_test_apply_delay_nonzero_wait(struct kunit *test)
 	amdgpu_dm_apply_delay_after_dpcd_poweroff(adev, sink);
 }
 
+/* Tests for amdgpu_dm_frl_wake_wait_ms() and amdgpu_dm_wait_for_frl_sink() */
+
+/* A device that is neither suspending, resetting nor shutting down */
+static struct amdgpu_device *dm_test_frl_wake_adev(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_kunit_alloc_adev(test);
+
+	adev->reset_domain = kunit_kzalloc(test, sizeof(*adev->reset_domain), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, adev->reset_domain);
+	mutex_init(&adev->dm.dc_lock);
+
+	return adev;
+}
+
+/*
+ * A link on @dc with a connector. Its sink has the FRL wake panel patch and
+ * trained below the rate it advertises.
+ */
+static struct dc_link *dm_test_frl_wake_link(struct kunit *test, struct dc *dc)
+{
+	struct dc_link *link = dm_kunit_alloc_link(test);
+	struct amdgpu_dm_connector *aconnector;
+	struct dc_sink *sink;
+
+	aconnector = kunit_kzalloc(test, sizeof(*aconnector), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, aconnector);
+
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 15000;
+	sink->edid_caps.max_frl_rate = 5;
+	sink->sink_signal = SIGNAL_TYPE_HDMI_TYPE_A;
+	link->local_sink = sink;
+	link->frl_reported_link_cap.frl_link_rate = HDMI_FRL_LINK_RATE_10GBPS;
+	link->frl_verified_link_cap.frl_link_rate = HDMI_FRL_LINK_RATE_6GBPS;
+	link->priv = aconnector;
+	link->dc = dc;
+	dc->links[dc->link_count++] = link;
+
+	return link;
+}
+
+/* Call amdgpu_dm_frl_wake_wait_ms() as the callers do, with dc_lock held */
+static unsigned int dm_test_frl_wake_wait_ms(struct amdgpu_device *adev,
+					     struct dc_link *link,
+					     enum dc_detect_reason reason,
+					     bool detected)
+{
+	unsigned int wait_ms;
+
+	mutex_lock(&adev->dm.dc_lock);
+	wait_ms = amdgpu_dm_frl_wake_wait_ms(adev, link, reason, detected);
+	mutex_unlock(&adev->dm.dc_lock);
+
+	return wait_ms;
+}
+
+/* A fake DDC bus that answers SCDC reads and counts them */
+struct dm_test_frl_ddc {
+	struct amdgpu_i2c_adapter i2c;
+	/* SCDC sink version that a read returns, or the error of a NAK */
+	int version;
+	unsigned int reads;
+};
+
+static int dm_test_frl_ddc_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
+				int num)
+{
+	struct dm_test_frl_ddc *ddc = container_of(adap, struct dm_test_frl_ddc, i2c.base);
+
+	ddc->reads++;
+	if (ddc->version < 0)
+		return ddc->version;
+
+	/* drm_scdc_readb() writes the offset, then reads one byte */
+	if (num != 2 || !(msgs[1].flags & I2C_M_RD) || msgs[1].len != 1)
+		return -EINVAL;
+
+	msgs[1].buf[0] = ddc->version;
+	return num;
+}
+
+static const struct i2c_algorithm dm_test_frl_ddc_algo = {
+	.master_xfer = dm_test_frl_ddc_xfer,
+};
+
+static void dm_test_frl_ddc_lock_bus(struct i2c_adapter *adap, unsigned int flags)
+{
+	rt_mutex_lock(&adap->bus_lock);
+}
+
+static int dm_test_frl_ddc_trylock_bus(struct i2c_adapter *adap, unsigned int flags)
+{
+	return rt_mutex_trylock(&adap->bus_lock);
+}
+
+static void dm_test_frl_ddc_unlock_bus(struct i2c_adapter *adap, unsigned int flags)
+{
+	rt_mutex_unlock(&adap->bus_lock);
+}
+
+static const struct i2c_lock_operations dm_test_frl_ddc_lock_ops = {
+	.lock_bus = dm_test_frl_ddc_lock_bus,
+	.trylock_bus = dm_test_frl_ddc_trylock_bus,
+	.unlock_bus = dm_test_frl_ddc_unlock_bus,
+};
+
+/*
+ * Give the connector of @link a DDC bus that answers SCDC reads with
+ * @version, or fails them with @version if it is negative. The bus stays
+ * unregistered, so nothing outside the test can use it.
+ */
+static struct dm_test_frl_ddc *dm_test_frl_wake_ddc(struct kunit *test,
+						    struct dc_link *link,
+						    int version)
+{
+	struct amdgpu_dm_connector *aconnector = link->priv;
+	struct dm_test_frl_ddc *ddc;
+
+	ddc = kunit_kzalloc(test, sizeof(*ddc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ddc);
+
+	ddc->version = version;
+	ddc->i2c.base.algo = &dm_test_frl_ddc_algo;
+	ddc->i2c.base.lock_ops = &dm_test_frl_ddc_lock_ops;
+	rt_mutex_init(&ddc->i2c.base.bus_lock);
+	rt_mutex_init(&ddc->i2c.base.mux_lock);
+	aconnector->i2c = &ddc->i2c;
+
+	return ddc;
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_not_detected - Test a failed check gets no wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_not_detected(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, false), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_no_sink - Test a link without a sink gets no wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_no_sink(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	link->local_sink = NULL;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_no_patch - Test a sink without the panel patch gets no wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_no_patch(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	link->local_sink->edid_caps.panel_patch.frl_wake_timeout_ms = 0;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_no_frl_rate - Test a sink without FRL in its EDID gets no wait
+ * @test: The KUnit test context
+ *
+ * The rate that the link advertises can be left from an earlier sink.
+ */
+static void dm_test_frl_wake_wait_ms_no_frl_rate(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	link->local_sink->edid_caps.max_frl_rate = 0;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_at_sink_rate - Test a link at the sink's rate gets no wait
+ * @test: The KUnit test context
+ *
+ * Reaching the advertised rate also clears an earlier timeout of the connector.
+ */
+static void dm_test_frl_wake_wait_ms_at_sink_rate(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct amdgpu_dm_connector *aconnector = link->priv;
+
+	aconnector->frl_wake_gave_up = true;
+	link->frl_verified_link_cap.frl_link_rate = HDMI_FRL_LINK_RATE_10GBPS;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+	KUNIT_EXPECT_FALSE(test, aconnector->frl_wake_gave_up);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_other_frl_stream - Test an FRL stream on another link prevents a wait
+ * @test: The KUnit test context
+ *
+ * DC then links the sink without FRL training, so the SCDC check doesn't run.
+ */
+static void dm_test_frl_wake_wait_ms_other_frl_stream(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, link, 1);
+	struct dc_stream_state *stream;
+
+	dc->current_state = dm_kunit_alloc_dc_state(test);
+	KUNIT_ASSERT_NOT_NULL(test, dc->current_state);
+
+	stream = kunit_kzalloc(test, sizeof(*stream), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, stream);
+
+	stream->link = dm_kunit_alloc_link(test);
+	stream->signal = SIGNAL_TYPE_HDMI_FRL;
+	dc->current_state->streams[dc->current_state->stream_count++] = stream;
+
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+	KUNIT_EXPECT_EQ(test, ddc->reads, 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_suspend - Test a suspend in progress prevents a wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_suspend(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	adev->in_suspend = true;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_gpu_reset - Test a GPU reset in progress prevents a wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_gpu_reset(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	atomic_set(&adev->reset_domain->in_gpu_reset, 1);
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_shutdown - Test a shutdown in progress prevents a wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_shutdown(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+
+	adev->shutdown = true;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_gave_up - Test a connector whose wait ran out gets no wait
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_wait_ms_gave_up(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, link, 1);
+	struct amdgpu_dm_connector *aconnector = link->priv;
+
+	aconnector->frl_wake_gave_up = true;
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+	KUNIT_EXPECT_EQ(test, ddc->reads, 0U);
+	KUNIT_EXPECT_TRUE(test, aconnector->frl_wake_gave_up);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_scdc_silent - Test a sink with silent SCDC gets no wait
+ * @test: The KUnit test context
+ *
+ * A sink in standby can keep HPD high and its EDID readable, but leave SCDC
+ * reads unanswered.
+ */
+static void dm_test_frl_wake_wait_ms_scdc_silent(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, link, -ENXIO);
+
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+	KUNIT_EXPECT_EQ(test, ddc->reads, 1U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_scdc_version_zero - Test SCDC sink version 0 gets no wait
+ * @test: The KUnit test context
+ *
+ * DC links a sink that reports SCDC sink version 0 without FRL training.
+ */
+static void dm_test_frl_wake_wait_ms_scdc_version_zero(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, link, 0);
+
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true), 0U);
+	KUNIT_EXPECT_EQ(test, ddc->reads, 1U);
+}
+
+/**
+ * dm_test_frl_wake_wait_ms_scdc_answers - Test a sink that answers SCDC gets a wait
+ * @test: The KUnit test context
+ *
+ * A hotplug gets the panel patch's full time, the boot check 3 s.
+ */
+static void dm_test_frl_wake_wait_ms_scdc_answers(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct dm_test_frl_ddc *ddc = dm_test_frl_wake_ddc(test, link, 1);
+
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_HPD, true),
+			15000U);
+	KUNIT_EXPECT_EQ(test, dm_test_frl_wake_wait_ms(adev, link, DETECT_REASON_BOOT, true),
+			3000U);
+	KUNIT_EXPECT_EQ(test, ddc->reads, 2U);
+}
+
+/* Tests for dm_frl_wake_timeout_ms() */
+
+/**
+ * dm_test_frl_wake_timeout_ms_hotplug - Test a hotplug check gets the panel patch's full time
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_timeout_ms_hotplug(struct kunit *test)
+{
+	struct dc_sink *sink;
+
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 15000;
+	KUNIT_EXPECT_EQ(test, dm_frl_wake_timeout_ms(sink, DETECT_REASON_HPD), 15000U);
+}
+
+/**
+ * dm_test_frl_wake_timeout_ms_boot - Test the boot check waits 3 s at most
+ * @test: The KUnit test context
+ */
+static void dm_test_frl_wake_timeout_ms_boot(struct kunit *test)
+{
+	struct dc_sink *sink;
+
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sink);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 15000;
+	KUNIT_EXPECT_EQ(test, dm_frl_wake_timeout_ms(sink, DETECT_REASON_BOOT), 3000U);
+
+	sink->edid_caps.panel_patch.frl_wake_timeout_ms = 1000;
+	KUNIT_EXPECT_EQ(test, dm_frl_wake_timeout_ms(sink, DETECT_REASON_BOOT), 1000U);
+}
+
+/**
+ * dm_test_wait_for_frl_sink_no_wait - Test a wait time of 0 returns at once
+ * @test: The KUnit test context
+ */
+static void dm_test_wait_for_frl_sink_no_wait(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	unsigned long start = jiffies;
+
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD,
+							    true, 0));
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD,
+							     false, 0));
+	KUNIT_EXPECT_LT(test, jiffies_to_msecs(jiffies - start), 1000U);
+}
+
+/**
+ * dm_test_wait_for_frl_sink_suspend - Test a suspend ends the wait after the pause
+ * @test: The KUnit test context
+ *
+ * The wait stops before it checks the fake link again and returns false, so
+ * the caller doesn't update the connector. The connector doesn't count it as
+ * a timeout, and the wait gives back its runtime PM reference.
+ */
+static void dm_test_wait_for_frl_sink_suspend(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct amdgpu_dm_connector *aconnector = link->priv;
+	struct device *dev = adev_to_drm(adev)->dev;
+	unsigned long start = jiffies;
+
+	KUNIT_ASSERT_EQ(test, pm_runtime_set_active(dev), 0);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	adev->in_suspend = true;
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true,
+							     15000));
+	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 1000U);
+	KUNIT_EXPECT_LT(test, jiffies_to_msecs(jiffies - start), 15000U);
+	KUNIT_EXPECT_FALSE(test, aconnector->frl_wake_gave_up);
+#ifdef CONFIG_PM
+	KUNIT_EXPECT_EQ(test, atomic_read(&dev->power.usage_count), 0);
+#endif
+}
+
+/**
+ * dm_test_wait_for_frl_sink_runtime_suspended - Test no wait while the GPU runtime suspends
+ * @test: The KUnit test context
+ *
+ * pm_runtime_get_if_active() fails, so the wait returns the first result at
+ * once and takes no runtime PM reference.
+ */
+static void dm_test_wait_for_frl_sink_runtime_suspended(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct device *dev = adev_to_drm(adev)->dev;
+	unsigned long start = jiffies;
+
+	if (!IS_ENABLED(CONFIG_PM))
+		kunit_skip(test, "runtime PM needs CONFIG_PM");
+
+	KUNIT_ASSERT_EQ(test, pm_runtime_set_suspended(dev), 0);
+	KUNIT_ASSERT_EQ(test, devm_pm_runtime_enable(dev), 0);
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true,
+							    15000));
+	KUNIT_EXPECT_LT(test, jiffies_to_msecs(jiffies - start), 1000U);
+#ifdef CONFIG_PM
+	KUNIT_EXPECT_EQ(test, atomic_read(&dev->power.usage_count), 0);
+#endif
+}
+
+/**
+ * dm_test_wait_for_frl_sink_busy_lock - Test a busy dc_lock skips checks but doesn't block
+ * @test: The KUnit test context
+ *
+ * A GPU reset holds dc_lock while it waits for the hotplug work. The wait
+ * skips the check at 1 s and ends, because another pause would end after its
+ * 1.5 s limit. It doesn't count as a timeout, because no check ran.
+ */
+static void dm_test_wait_for_frl_sink_busy_lock(struct kunit *test)
+{
+	struct amdgpu_device *adev = dm_test_frl_wake_adev(test);
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_link *link = dm_test_frl_wake_link(test, dc);
+	struct amdgpu_dm_connector *aconnector = link->priv;
+	unsigned long start = jiffies;
+
+	mutex_lock(&adev->dm.dc_lock);
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_wait_for_frl_sink(adev, link, DETECT_REASON_HPD, true,
+							    1500));
+	mutex_unlock(&adev->dm.dc_lock);
+
+	KUNIT_EXPECT_GE(test, jiffies_to_msecs(jiffies - start), 1000U);
+	KUNIT_EXPECT_FALSE(test, aconnector->frl_wake_gave_up);
+}
+
 /*
  * Attach a DC stream to CRTC 0 of @adev so the scanout helpers walk the DC
  * resource context instead of bailing out early.
@@ -5528,6 +6019,26 @@ static struct kunit_case amdgpu_dm_tests[] = {
 	KUNIT_CASE(dm_test_apply_delay_null_sink),
 	KUNIT_CASE(dm_test_apply_delay_zero_wait),
 	KUNIT_CASE(dm_test_apply_delay_nonzero_wait),
+	/* amdgpu_dm_frl_wake_wait_ms, dm_frl_wake_timeout_ms, amdgpu_dm_wait_for_frl_sink */
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_not_detected),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_no_sink),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_no_patch),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_no_frl_rate),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_at_sink_rate),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_other_frl_stream),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_suspend),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_gpu_reset),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_shutdown),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_gave_up),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_scdc_silent),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_scdc_version_zero),
+	KUNIT_CASE(dm_test_frl_wake_wait_ms_scdc_answers),
+	KUNIT_CASE(dm_test_frl_wake_timeout_ms_hotplug),
+	KUNIT_CASE(dm_test_frl_wake_timeout_ms_boot),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_no_wait),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_suspend),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_runtime_suspended),
+	KUNIT_CASE(dm_test_wait_for_frl_sink_busy_lock),
 	/* dm_vblank_get_counter / dm_crtc_get_scanoutpos with a stream */
 	KUNIT_CASE(dm_test_vblank_get_counter_unmapped_stream),
 	KUNIT_CASE(dm_test_crtc_get_scanoutpos_unmapped_stream),
diff --git a/drivers/gpu/drm/amd/display/dc/dc_types.h b/drivers/gpu/drm/amd/display/dc/dc_types.h
index 8975f9085..fd330c8e3 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_types.h
@@ -184,6 +184,7 @@ struct dc_panel_patch {
 	unsigned int vsdb_rcc_wa;
 	unsigned int delay_hdmi_link_training;
 	unsigned int skip_frl_pre_training;
+	unsigned int frl_wake_timeout_ms;
 	unsigned int skip_avmute;
 	unsigned int skip_audio_sab_check;
 	unsigned int mst_start_top_delay;
-- 
2.56.1

