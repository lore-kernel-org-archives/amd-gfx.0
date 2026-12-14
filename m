Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273E8606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 15:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkuQTSZh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCC4510E867;
	Mon, 14 Dec 2026 15:07:15 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74B0210E867
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 15:07:09 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so24871185e9.3
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 07:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797260828; x=1797865628; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aT9HWltvurDppQOIEprAKhT+XkW21WdcS26ZYGSJ1sI=;
 b=mkuQTSZhaY2is85Qig43wDrvD8ZCPW8U9Pty3fL1pWlwQAUYKMKhhPAEDxzcuYMQzT
 oidu9hRPbqCYJQhEDHTahdb7EOvIQsLHPZPly9EWQ9r4fbc1EkItDjHou2YBLi+xcFAo
 LNN2XNq0hZM6K0dXGlJoduMKoLCnabpCWbWaVDwh2ofdgGQHpSf8jv9fMyZiPjZ2jBY7
 iXy6bKN/2HeiWWXMVbfrtxXbJ9ocqUra+FCPtmLI1HJkohrtjuq5KN3+1esvZYI3av6O
 No71ZPoFemGMvt5DytirN/JUqsnqJuYBHRHhUZBKZkHlj9r8E1fYH7HJmQJ2UUfgvh/z
 pgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260828; x=1797865628;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aT9HWltvurDppQOIEprAKhT+XkW21WdcS26ZYGSJ1sI=;
 b=X3ZjZlUP1pF6rwEc48wxjxb4zM/zeGfiZLY2BCdkPpyny1tLhHZpk77G2dY+YQ+EA4
 U2CsPLBm/ugTnq0h9Lxb7u0Q7GZZ5S5c9sWv8v1n/RJcrz9NIgsxEqwpu/2+mNTpp/TD
 6vIc5A2B9e/cy7F9yaa5uPFfU8Q3IC2g6wBhmni3d+I5yvdQxJpxqns672DEH8dOb6wH
 sS0J0rivZaoaDID+nRvAYC8LNeWnMvfLBf2CHm9+sLj+kM8l+Za3xzMcvJ6QOfYZCtsa
 5nS9KOldrm7l3e2QY4D5psjUIadJh2IxWan84rw1AfrNSt5S57CWEi1A7E6he6wsd1ev
 Rg8w==
X-Gm-Message-State: APuU4Z91ZAFsUQp1R7Up+1f6gV3w03gsghs/D9Q4jrYEMm+31EDqS7wZ
 BKfIPeRBeFZntLKgwaxzQjmfBNEUorfwWTml6BhnukX0t0noJv4bEncUKgYQRg==
X-Gm-Gg: AZFdTZeaJrXJswwfmTN1w5zFFKrYlnw6cslLwr9J/H+zE65+l1gQYPo5vfdcn1o2R6F
 gvu59J/obwPMRKtRWD4++sd/BCpDdUyQfijkZSn8pxW+2CnvT9vrOhunh4uuHgHaxqJK5Bao6Rk
 9pNC/k0sHbw8OnZbSe4nyIcuANoT5B61Vh034xsPXfbRiUxyfd1paD3l+TIuOFJfig4+Fo6HUn/
 4wSi+PKZNBhAtvrS5e1ZZXHRbhuVdAkphFp3c3MVbGdVbgnY/566HkZc3y6Gdn8P/1WagRpfmqE
 cNMi74fV5GGs2uOb2X8Bf1laRk/iHK3jVpf+Yaw8JtY5rLIGPW4sDzE7vNX9dDaxQdYGEG2LVfk
 CINeFo1Q+6WhFibQorhZhoQnMRc3IxLiSR1wTLx0zBbL7R4gDljHQe1pHTO1wPEiFUStHzhE703
 K6hLEolDJzEXe8nyVQdUZt5SVMpel57VsGKhFeSaFd0pb5m1nA8x6VP9d9V9r5jw5BUQumAsPRr
 LzneXCiBNnFaf36BDajAzA1EIDZKFt3BqmyVcIxHBsjWyr8LZubTPfNSn8D0c/BAb6YogFefhCh
 SKKHD1BSy0O05dOxDKsvQ9yA6Jz6Ov7YF3q0Cs8Q
X-Received: by 2002:a05:600c:4e89:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc368bea5amr114696035e9.23.1797260827771; 
 Mon, 14 Dec 2026 07:07:07 -0800 (PST)
Received: from term011.lan (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ce04sm9879304f8f.40.2026.12.14.07.07.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:07:07 -0800 (PST)
From: =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
Subject: [PATCH 2/3] drm/edid: Add quirk for HDMI sinks that pulse HPD after
 TMDS enable
Date: Mon, 14 Dec 2026 16:07:02 +0100
Message-ID: <20261214150703.1702299-2-zboszor@gmail.com>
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

Some HDMI TVs (a 2026 model Samsung with "Input Signal Plus" on,
and TCL 0x2875) pulse HPD low for about 1.3 seconds shortly after
receiving TMDS.

A driver that tears the link down on that pulse makes the sink
pulse HPD again once the link is restored, so the picture never
stabilises.

Add DRM_EDID_QUIRK_HDMI_HPD_PULSE and the matching EDID entries
so drivers can debounce the disconnect for these sinks.

Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
Co-authored-by: Copilot
---
 drivers/gpu/drm/drm_edid.c | 4 ++++
 include/drm/drm_edid.h     | 7 +++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 51e855d34adc..0168b379f231 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -312,6 +312,10 @@ static const struct edid_quirk {
 
 	/* HP ZR24w DP AUX DPCD access requires probing to prevent corruption. */
 	EDID_QUIRK('H', 'W', 'P', 0x2869, BIT(DRM_EDID_QUIRK_DP_DPCD_PROBE)),
+
+	/* These TVs pulse HPD low shortly after TMDS is enabled. */
+	EDID_QUIRK('S', 'A', 'M', 0x7aa1, BIT(DRM_EDID_QUIRK_HDMI_HPD_PULSE)),
+	EDID_QUIRK('T', 'C', 'L', 0x2875, BIT(DRM_EDID_QUIRK_HDMI_HPD_PULSE)),
 };
 
 /*
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index b075a8eafd17..675b229d3cd7 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -113,6 +113,13 @@ enum drm_edid_quirk {
 	/* Do a dummy read before DPCD accesses, to prevent corruption. */
 	DRM_EDID_QUIRK_DP_DPCD_PROBE,
 
+	/*
+	 * HDMI sink pulses HPD low for ~1.3s shortly after receiving TMDS.
+	 * Tearing the link down in response makes it pulse again, so the
+	 * disconnect should be debounced.
+	 */
+	DRM_EDID_QUIRK_HDMI_HPD_PULSE,
+
 	DRM_EDID_QUIRK_NUM,
 };
 
-- 
2.56.1

