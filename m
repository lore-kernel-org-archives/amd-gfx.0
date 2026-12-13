Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E26606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6u3Q1qR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0EAA10F25B;
	Sun, 13 Dec 2026 20:45:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F3EE10F262;
 Sun, 13 Dec 2026 20:45:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D7215618A2;
 Sun, 13 Dec 2026 20:45:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797194740;
 b=SE1qoo5992CFtrq8NIXBM37E7hezgQttv4Cqe9+hgMD6UewGubm3LA9Kb7L28OmJEAfL
 hw6hb0TIbNCoiE0lpo+Vxj4reN0pQcRqJex0wVn6Vy20i3D0yL0oAC9ZngdXfKmEDQ0fI
 2xB0q2/XbOmqtjjHu4YZW2AsNNsnYy9s7VEchnbMG5aClF6VSQXTFvj77F2CPUpuJuhof
 bFbpTi1GyVW+2CHHgOX3utvEr0xtdh0/z6DMFvEpM42GQLzVuRDdRWJz4Zq7lg/HQYhOD
 PdgCq5neczrWjLbxQBLlcZi8twrMNbbvOKMcYjSwqOKhma3lW8GqEZb1kGtOViR+y9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797194740;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=3Ado9DCN2QpS/Ei1HesiJjiQIHff8YV3Ua9xcvUBI8w=;
 b=y+9Yf1G11pBNHzHZ4p7P2hAHePqRlV06QhCv0hYIHStw2nuBHaSGYO4lXGs+G6m/keRa
 RdSXZzZDXwsbuRSlfXw++mP5mdzkPFws9QCACr3bTGIML4+CPZSCuViW3mHVdhBoZ0W4s
 8Gxjl+qL6kcLFTh+fInS2NznGGvTo1MTNq1JZkzL9rUQZqhYCBg8ha1RgoyBeEFa50Aa0
 bpN5Krgwd1gf4nldxTzYnYxLCyMHDtv1M4qLEEazuajMUZCF2CRd3mSMFFkGLNGipowlF
 Uw6484/VW9sb8hMW0BAbGOQhuDPwB4jbFA3u+TgyaXh5C/S5C2bFV3mLUnSdfpuP5Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8C2CC1F01562;
 Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194740;
 bh=3Ado9DCN2QpS/Ei1HesiJjiQIHff8YV3Ua9xcvUBI8w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=V6u3Q1qRv94p/kCSD2TB7xX8toDjL5Vn/PrtF+SVXnGlq9FFwTVyxyBF02nU2INfa
 +6cawNqDQCY61YcT4LXEPkyxZBO/O0Xsmg5TCdG4l8cnn/1wij6FMeX63n/9mSwhgf
 hlnnA1EDoQ/SVwFeEEiGgMqPynQfHg2f+vVV1CRgJpQgpRFOw74eTb0Fo9C7f2yQI3
 2HvnCb4vaKP74NE7nQI0MWrxpLmJNbkQAIg6MbvNuBp17U6qngxUDcCH+Ju9n67HlF
 EWQYAkUSa/W9f9ivztUToZ1CNgERvbDwkA+pZ7D/Ha5mGdyI/L46mvijxx1F3Ov2xX
 4hQV7V7WU1f6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CEEAF536D5;
 Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:42 +0000
Subject: [PATCH 8/9] drm/i915/display: Use drm_connector_for_each_mode() in
 debugfs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-drm-connector-modes-lockdep-v1-8-3d30b2915dfa@hsal.es>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=944; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=XArPg1o3ChpAgrbmRVvZVDXOGwDy9hHChmREhRPzO20=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ3zNm22R/3sdWvPjhuq8cStNvlLZ/23Fr/0/p5
 XtErU/c3TO5o5SFQYyLQVZMkUX3hicDy8TJM3OKni+BmcPKBDKEgYtTACay7AnD/5x1512WvuX+
 tkUyW0zsU/nnFz8FU3VfH9zd9VVb4GSAmxkjwxXX+2vZTEOMXnG5pnscf2Ca7TLTbvvy9Ba3q4X
 9DSkdDABkEExr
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

i915_display_info() holds mode_config.mutex through
drm_modeset_lock_all() when intel_connector_info() walks
connector->modes. Use drm_connector_for_each_mode() so the loop
asserts it

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/i915/display/intel_display_debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
index 3e302f23f247..a591f983d5ce 100644
--- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
+++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
@@ -292,7 +292,7 @@ static void intel_connector_info(struct seq_file *m,
 	intel_panel_info(m, intel_connector);
 
 	seq_printf(m, "\tmodes:\n");
-	list_for_each_entry(mode, &connector->modes, head)
+	drm_connector_for_each_mode(mode, connector)
 		intel_seq_print_mode(m, 2, mode);
 }
 

-- 
2.56.0


