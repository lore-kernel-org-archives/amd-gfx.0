Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD26606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApO883rN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0E1610F6F8;
	Mon, 14 Dec 2026 15:07:16 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88C2710F6F8
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:07:10 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so2507141f8f.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 07:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797260827; x=1797865627; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nDDwy2sOigEkqNv81zh3a63rlASv6JXnrlAqZstIu+k=;
 b=ApO883rNjphEmlNPmRKmATnJFuV/V49m+Y5xQvT9vxpKwKfImXgdRzOUqIQSFnAiS6
 tZKcjHJSrhdc0FLrzoO9OlbmjSRrr33Jbhg/uyptRe7ilcgl9xnTqeprMfQ+QZXd+CZX
 0TCTMgPxuHpEX0uhIl68emTDpDv12DZ6bzXvTonBRL3kq7j2H/09zJDp2CcQj5oAOr8M
 +jckGG3eI1CCPM16/pCY2aixzKr4IV40yJXx+vqA8ggJ4Lmb+YdUzl3tIRAt0PBFg3qA
 F/OdetBL67qaY+XYCHeRyfO+ke3fz7gPsrz7rQ+GDsLU2F0qCr4x+L5mnJtjiEN20A9P
 kW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260827; x=1797865627;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nDDwy2sOigEkqNv81zh3a63rlASv6JXnrlAqZstIu+k=;
 b=Ck6E7v3QmkQe/FtgvCVJN268Zfnh3IRbT4M/u9CD4oB3LaA33oPeZNl0YOkUcfvDyv
 AFPWWyQMnzfV8YVQnrEtj81VaicQ6lzdaZS8bvYbrAflieel1bs7LN8GwDza9C4vceYP
 ozV9c9AhPYsbKOvet4gawPjfyPV+b5ET7BLS6EGvhy5q1NyAgRYLacxrAotoiNsM4A5I
 0D4vTCMMItilvlWTBQds3MYvLN05ITSBd4BRdmC7BJSh7VmidwaHTyHDy8dqDwjmpVWq
 ehhOuUHo8lftLtim8DKR3u9Bfq/ll9yDZ1eFEhBJ2zYvi9JiUIpvzGQtp95KEkzirbaI
 Vx1Q==
X-Gm-Message-State: APuU4Z8C6aTa7MDzLot4n09VdMDI77H0oFhsaGJKIqGqBmMDi8QQmW/h
 ojetyWFBVKGqziZhqNwwCI+KNoB0dF+r/Erzs4O9vpTHvGY6RWYh7bFKfyLLJA==
X-Gm-Gg: AZFdTZdAblSvHI/n1zJaQFBCMClCjj+D12IW7tbCjPunEKw7WwU+brcI0GkNTNZYekl
 Gp/01e34qWMC/0xE03We58lKl1YZO15c/mdkNrUnJ46btln1knLpBtdS0CNc6zmoSLRAd5s1Pnd
 bS53LBAKdC5JoXLnGe/0Hhf5iurGucl5JntL0qUED16M1qeL0R2QLwS3FFl3IE2GiaGKd2EGXuc
 CZj/4sPlRDVkXZsip/5ngBHdYGz6s2xx38aWB9s3KXBAs7yPj6psIwgXKkAPScKGE9Sgr8pd+W2
 bI7EO5wXRV8J9l0wVpHJVUGS+ztYu7aoKSXO78j/03F+ooYZ2MjUMjDuA75wNgU8yWXSmxy18tZ
 AGYYBzo0StUPO29Uutln3cWR0jHiDSOwZ/1EeehYTRLAKyUbSConBEqogiOb8kJ1UtoLR05wetk
 gOmBN/q+S7qV5O3w33oNCFYBKNTd8RMrIA1PQeo381uuk4AFy0T1DYE8kiv4KMdhMUUhtlNglb2
 2rDFfZfSMxv85waiiYJntn3X2/ZVoeXBP1ugbisUwsfWgAEnthNQevjYiQllu46QIFwQFCg4y+J
 LZYOyIY57nfUVv2eoz8=
X-Received: by 2002:a05:600c:6748:b0:4bd:8377:c230 with SMTP id
 5b1f17b1804b1-4bd8377c31dmr43999225e9.4.1797260826677; 
 Mon, 14 Dec 2026 07:07:06 -0800 (PST)
Received: from term011.lan (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ce04sm9879304f8f.40.2026.12.14.07.07.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:07:06 -0800 (PST)
From: =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
Subject: [PATCH 1/3] drm/amd/display: Preserve link state across same-sink
 HDMI HPD debounce
Date: Mon, 14 Dec 2026 16:07:01 +0100
Message-ID: <20261214150703.1702299-1-zboszor@gmail.com>
X-Mailer: git-send-email 2.56.1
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

dc_link_detect() clears link_state_valid when a sink reconnects, even if
the same sink comes back with an identical EDID. After the HDMI HPD
debounce worker recognised an unchanged sink it only suppressed the
hotplug event, so the next commit still saw an invalid link and fully
restarted the stream, interrupting TMDS on sinks that briefly pulse HPD.

Cache link_state_valid when the disconnect is deferred and restore it
after re-detection if the sink is unchanged.

Add a KUnit case for the restore helper.

Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
Co-authored-by: Copilot
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  1 +
 .../display/amdgpu_dm/amdgpu_dm_connector.c   |  2 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 31 +++++++++++----
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h |  3 ++
 .../amdgpu_dm/tests/amdgpu_dm_irq_test.c      | 38 +++++++++++++++++++
 5 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index c34185641695..0b82930576e1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -974,6 +974,7 @@ struct amdgpu_dm_connector {
 	unsigned int hdmi_hpd_debounce_delay_ms;
 	struct delayed_work hdmi_hpd_debounce_work;
 	struct dc_sink *hdmi_prev_sink;
+	bool hdmi_prev_link_state_valid;
 
 	/* HDMI compliance automation */
 	bool hdmi_comp_auto;
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 9cbc0d8ce21d..69a05dc8d935 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -2019,6 +2019,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_connector_destroy(struct drm_connector *connecto
 			dc_sink_release(aconnector->hdmi_prev_sink);
 			aconnector->hdmi_prev_sink = NULL;
 		}
+		aconnector->hdmi_prev_link_state_valid = false;
 	}
 
 	if (aconnector->bl_idx != -1) {
@@ -3328,6 +3329,7 @@ void amdgpu_dm_connector_init_helper(struct amdgpu_display_manager *dm,
 							     AMDGPU_DM_MAX_HDMI_HPD_DEBOUNCE_MS);
 		INIT_DELAYED_WORK(&aconnector->hdmi_hpd_debounce_work, amdgpu_dm_hdmi_hpd_debounce_work);
 		aconnector->hdmi_prev_sink = NULL;
+		aconnector->hdmi_prev_link_state_valid = false;
 	} else {
 		aconnector->hdmi_hpd_debounce_delay_ms = 0;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a074..30db276ec78b 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -1292,6 +1292,18 @@ STATIC_IFN_KUNIT bool are_sinks_equal(const struct dc_sink *sink1, const struct
 }
 EXPORT_IF_KUNIT(are_sinks_equal);
 
+STATIC_IFN_KUNIT bool amdgpu_dm_restore_link_state_if_sink_unchanged(
+	struct dc_link *link, const struct dc_sink *prev_sink,
+	bool prev_link_state_valid)
+{
+	if (!are_sinks_equal(link->local_sink, prev_sink))
+		return false;
+
+	link->link_state_valid = prev_link_state_valid;
+	return true;
+}
+EXPORT_IF_KUNIT(amdgpu_dm_restore_link_state_if_sink_unchanged);
+
 
 /**
  * DOC: amdgpu_dm_hdmi_hpd_debounce_work
@@ -1330,19 +1342,17 @@ void amdgpu_dm_hdmi_hpd_debounce_work(struct work_struct *work)
 			reallow_idle = true;
 		}
 		ret = dc_link_detect(aconnector->dc_link, DETECT_REASON_HPD);
+		if (ret)
+			fake_reconnect = amdgpu_dm_restore_link_state_if_sink_unchanged(
+				aconnector->dc_link, aconnector->hdmi_prev_sink,
+				aconnector->hdmi_prev_link_state_valid);
 	}
 
 	if (ret) {
 		/* Apply workaround delay for certain panels */
 		amdgpu_dm_apply_delay_after_dpcd_poweroff(adev, aconnector->dc_sink);
-		/* Compare sinks to determine if this was a spontaneous HPD toggle */
-		if (are_sinks_equal(aconnector->dc_link->local_sink, aconnector->hdmi_prev_sink)) {
-			/*
-			 * Sinks match - this was a spontaneous HDMI HPD toggle.
-			 */
-			drm_dbg_kms(dev, "HDMI HPD: Sink unchanged after debounce, internal re-enable\n");
-			fake_reconnect = true;
-		}
+		if (fake_reconnect)
+			drm_dbg_kms(dev, "HDMI HPD: Sink unchanged after debounce, preserving link state\n");
 
 		/* Update connector state */
 		amdgpu_dm_update_connector_after_detect(aconnector);
@@ -1361,6 +1371,7 @@ void amdgpu_dm_hdmi_hpd_debounce_work(struct work_struct *work)
 		dc_sink_release(aconnector->hdmi_prev_sink);
 		aconnector->hdmi_prev_sink = NULL;
 	}
+	aconnector->hdmi_prev_link_state_valid = false;
 
 	scoped_guard(mutex, &adev->dm.dc_lock) {
 		if (reallow_idle && dc->caps.ips_support)
@@ -1435,6 +1446,10 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
 		aconnector->hdmi_prev_sink = aconnector->dc_link->local_sink;
 		if (aconnector->hdmi_prev_sink)
 			dc_sink_retain(aconnector->hdmi_prev_sink);
+		scoped_guard(mutex, &adev->dm.dc_lock) {
+			aconnector->hdmi_prev_link_state_valid =
+				aconnector->dc_link->link_state_valid;
+		}
 
 		/* Schedule delayed detection. */
 		if (mod_delayed_work(system_percpu_wq,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
index b9d90b0c62df..91224e10fd95 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.h
@@ -166,6 +166,9 @@ enum amdgpu_interrupt_state;
 
 enum dc_irq_source amdgpu_dm_hpd_to_dal_irq_source(unsigned int type);
 bool are_sinks_equal(const struct dc_sink *sink1, const struct dc_sink *sink2);
+bool amdgpu_dm_restore_link_state_if_sink_unchanged(
+	struct dc_link *link, const struct dc_sink *prev_sink,
+	bool prev_link_state_valid);
 const char *dmub_notification_type_str(enum dmub_notification_type e);
 int amdgpu_dm_set_hpd_irq_state(struct amdgpu_device *adev,
 				struct amdgpu_irq_src *source,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
index 3123c6d7b392..f9d91bda72cd 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
@@ -828,6 +828,43 @@ static void dm_test_are_sinks_equal_full_edid_last_byte_differs(struct kunit *te
 	KUNIT_EXPECT_FALSE(test, are_sinks_equal(sink1, sink2));
 }
 
+static void dm_test_restore_link_state_if_sink_unchanged(struct kunit *test)
+{
+	struct dc_sink *sink, *prev_sink;
+	struct dc_link *link;
+
+	link = kunit_kzalloc(test, sizeof(*link), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, link);
+	sink = kunit_kzalloc(test, sizeof(*sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, sink);
+	prev_sink = kunit_kzalloc(test, sizeof(*prev_sink), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, prev_sink);
+
+	link->local_sink = sink;
+	sink->sink_signal = SIGNAL_TYPE_HDMI_TYPE_A;
+	prev_sink->sink_signal = SIGNAL_TYPE_HDMI_TYPE_A;
+	sink->dc_edid.length = 1;
+	prev_sink->dc_edid.length = 1;
+	sink->dc_edid.raw_edid[0] = 0x5a;
+	prev_sink->dc_edid.raw_edid[0] = 0x5a;
+
+	link->link_state_valid = false;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_restore_link_state_if_sink_unchanged(
+				link, prev_sink, true));
+	KUNIT_EXPECT_TRUE(test, link->link_state_valid);
+
+	link->link_state_valid = true;
+	KUNIT_EXPECT_TRUE(test, amdgpu_dm_restore_link_state_if_sink_unchanged(
+				link, prev_sink, false));
+	KUNIT_EXPECT_FALSE(test, link->link_state_valid);
+
+	prev_sink->dc_edid.raw_edid[0] ^= 0xff;
+	link->link_state_valid = false;
+	KUNIT_EXPECT_FALSE(test, amdgpu_dm_restore_link_state_if_sink_unchanged(
+				 link, prev_sink, true));
+	KUNIT_EXPECT_FALSE(test, link->link_state_valid);
+}
+
 /* Tests for dmub_notification_type_str() */
 
 /**
@@ -5144,6 +5181,7 @@ static struct kunit_case amdgpu_dm_irq_tests[] = {
 	KUNIT_CASE(dm_test_are_sinks_equal_zero_length),
 	KUNIT_CASE(dm_test_are_sinks_equal_full_edid_identical),
 	KUNIT_CASE(dm_test_are_sinks_equal_full_edid_last_byte_differs),
+	KUNIT_CASE(dm_test_restore_link_state_if_sink_unchanged),
 	/* dmub_notification_type_str */
 	KUNIT_CASE(dm_test_notification_str_no_data),
 	KUNIT_CASE(dm_test_notification_str_aux_reply),
-- 
2.56.1

