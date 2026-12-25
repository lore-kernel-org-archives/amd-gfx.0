Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7763606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LrihEDmE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 191F510E62F;
	Mon, 28 Dec 2026 08:25:45 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B341710E1BB
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:48 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-33e5ae86ff2so826939eec.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219848; x=1798824648; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+b8kU3pur4GeoXdRGJY7eXleY+bGWLAREZyC6RtYVhQ=;
 b=LrihEDmEC31znPcStk1fms/71QuCaxPASjNxNxqdnuZ9nMI9FiNETJk86UVOzM26ST
 iDvofIbI8J7n5QA5pC/3EofOD0KkeFODQW0itQjdE9fIuylKzEs8dFuFP0iTqUP2N0tj
 9aHozqvnkjlxASRKdNa+g5nr90IsTDlGCdYxdG77Cww2XCFejIhJy18oEH3M6VcHAE3p
 Alz39Y3rQy86I0Bwwjwdla3CekJBdiBEOQI1NnHfrq/+ZgQgfsLin1I/hBqWU7RYbAWx
 fq5+nKEW5zbAXNsN47JYCSXwW1dySsKRETKfUF19Ui+2fd3gjgIbXzUrx8QG/L+CyvDa
 QXRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219848; x=1798824648;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+b8kU3pur4GeoXdRGJY7eXleY+bGWLAREZyC6RtYVhQ=;
 b=qQWJDR5Z2FVZVWJQWckXUwnR7Ex4i6o9Iw8AwHYpJN9INZdX3a94XRbB+Yi6t76huK
 cV+PIVuuBW6vK45xBuFijzMELZK5J1/FZSoaYIAnhBUQ4V92dC/nIBQHHbWSMj3buRV1
 iqUWJlf0vrk1gPItDx/SyEJywzD0O9e/5tY8BY4MTPKX0ynWGAd8bURnRkDsmdW1B3pc
 4o390NLgbwiYRXN16JB1l1Y9q8ejt6Wcm2tYj1SdMDccvfXGeLmZh8ruMSwhRsaZfWzO
 2fIK0XnOkHBXMyetRq9FQk+QnA/Ha/5kwDSb1SAhQSrN/23jVmWJ8LnYJk1+mxzjBU2O
 p+gw==
X-Gm-Message-State: AB4q+uGx8+xSgmoT3l8OFm38l1zoNZDb5+VoScfO1yOh0ramf2Z/z8Hd
 ut1pebUFHts8pdrkQbiWi8H+ghIrmqfn8E8WnKDhyO0SCPLZhEnWTZt/2cOGPQMy6a8=
X-Gm-Gg: AZFdTZejzHpEPqOL0G5AJ34R0iIkGfbe1B1GhA1mOhLRDXd1LswW9m07G3fm29h0qSM
 N9LT29R+Hj1JgBqLtr4zUeNGYWSqrqG0Xr+XCxNwa9OQfhTMpps1fBMnUv/2fNRCKlvnJN6IVYx
 JpvlcavEoxDm3AiHQZ3s4kY1bNmvbMROm5Zmb+uT/OhaCF2HqneJExHBTetcCosmXrEhzMbFdmg
 PTrk08YalkyTJ9CYZAIfHPdZiDsbbbq0lnU4En26ctX0u3feP3HNcv1erdHRYp/kTZokw5o/x1U
 P9wq+eUVKIWr2oKG5VLWts/jIL93Pz1G1Zvr7fBrUFqEv+uZtznwJsAtDrSeSGik3LYBpKICHjj
 iaPOjOTGFKd49PSD0grTvWLsmDVTzI6GPNBt7LV+4IchPk6HQsiyFE4H4y358L5aBU6zgFXkL0C
 NbevIQWZBjt40bf2DHbO3vywGsWhL9JfYjObDuGjPJxzfB0O6XF3ZLcIRXYIQaEFU1YmQOWUDaH
 v8/UznlbKXlHpJol+Mhezwe8GZ7GkMaonHhNUvFoGg5vZTgkY0qLn7rYWSXWrnh/cU3NYbMtK4F
 pF55DNy3HjWb5h4H38088SlntfCNpJn3nOg7fCA2xY23z7lFbJp4
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id
 5a478bee46e88-38d09cbf4admr12966379eec.16.1798219847903; 
 Fri, 25 Dec 2026 09:30:47 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:47 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 3/4] drm/amd/display: Program changed color state on DCN1
 without a full update
Date: Fri, 25 Dec 2026 23:00:12 +0530
Message-ID: <20261225173013.11377-4-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225173013.11377-1-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dcn10_program_pipe() only programs the output transfer function, the
input CSC and the gamut remap on a full update. That works because with
enable_legacy_fast_update, DC promotes changes to them to full updates.

To be able to turn that off, check the update flags for them as well, like
dcn20_program_pipe() does.

No functional change intended while enable_legacy_fast_update is set.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 .../gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c  | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index cac132ab5..c4962171e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -3125,7 +3125,9 @@ static void dcn10_update_dchubp_dpp(
 	size.surface_size = pipe_ctx->plane_res.scl_data.viewport;
 
 	if (plane_state->update_bits.full_update ||
-		plane_state->update_bits.bpp_change)
+		plane_state->update_bits.bpp_change ||
+		plane_state->update_bits.input_csc_change ||
+		plane_state->update_bits.coeff_reduction_change)
 		dcn10_update_dpp(dpp, plane_state);
 
 	if (plane_state->update_bits.full_update ||
@@ -3172,7 +3174,8 @@ static void dcn10_update_dchubp_dpp(
 			dc->hwss.set_cursor_sdr_white_level(pipe_ctx);
 	}
 
-	if (plane_state->update_bits.full_update) {
+	if (plane_state->update_bits.full_update ||
+		plane_state->update_bits.gamut_remap_change) {
 		/*gamut remap*/
 		hwss_program_gamut_remap(pipe_ctx);
 
@@ -3313,12 +3316,13 @@ void dcn10_program_pipe(
 		hwss_set_input_transfer_func(dc, pipe_ctx);
 
 	/* dcn10_translate_regamma_to_hw_format takes 750us to finish
-	 * only do gamma programming for full update.
+	 * only do gamma programming for full update or when it changed.
 	 * TODO: This can be further optimized/cleaned up
 	 * Always call this for now since it does memcmp inside before
 	 * doing heavy calculation and programming
 	 */
-	if (pipe_ctx->plane_state->update_bits.full_update)
+	if (pipe_ctx->plane_state->update_bits.full_update ||
+			pipe_ctx->stream->update_flags.bits.out_tf)
 		hwss_set_output_transfer_func(dc, pipe_ctx);
 }
 
-- 
2.98.0

