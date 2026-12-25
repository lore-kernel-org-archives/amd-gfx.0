Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C0F606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GG9NXd0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43DDD10ED5A;
	Mon, 28 Dec 2026 08:26:41 +0000 (UTC)
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD2D110E02A
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:44 +0000 (UTC)
Received: by mail-dy2-f5.google.com with SMTP id
 5a478bee46e88-38ac8664ea6so164894eec.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219844; x=1798824644; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XDmBJiuQ7dzoPFr8dFjgSaJvi9BKU6+HpUmdguGQk3g=;
 b=GG9NXd0+bjJnnaEoAmhWFeTXAkf97ZpbmBPoTNUR2VlcCoEyX2fwh18VIxautBXy1g
 B8x83a6v7ptdDK79BDDR2lcCHu6ALy7HxnV+boH6/ynLKIgBKMATHl56Yace3XGrOzi/
 GVZsAeGZo95gHl81562G03b8EXQ1ti5OUYGc/EbA9EA/xAcdHjTDr4gUqd9OQlMcnWoo
 trbHB+3lfUCTHLt0wH59OAuuswLsafASNnyzTEnAv48Z7oY6hkkN+70Wy+xsO7MR+dMK
 +XnnM9wMEbGUazjhnSeeDfWylFkWEEYL+d9oVcf3YEUkEikBhO7l0B45N4tCzODzdCeZ
 gsnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219844; x=1798824644;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XDmBJiuQ7dzoPFr8dFjgSaJvi9BKU6+HpUmdguGQk3g=;
 b=gWhjrB5ya6boIo7PWpHkGSISreu89XaUBpyhZGNiwvk/3+iYfo8Te7vPjLi+xqFAd0
 vIL03IVv6yVE3I5ychj6XbV1TFn6tZQs6IZ470slEdhkaYJY8VW3RGQ+O6nYzVIsf3nV
 3HDWNtMVW0NOV9wePUaA0jBLvOh5G4eLkeSKa7CBQcVac1L9kew9e6JIgxyEpcarLims
 TIayY18MkbwK3R1ZqEVwvviEQW8Hwh4GD91IEoD4X1h0JiIwougiZ59yXBzJtURkV/xs
 YEb8dSeR/hh+S73LW2W2lQT8mnDIKbY9RBHQooJw31VqwrGvLUiufOFFTBMP8ADrzeNm
 Pfcg==
X-Gm-Message-State: AB4q+uF68Itir2XAjzUvPLy2wLPJoRwT2OdTuJZKN1wuSOtgPUhtmgOa
 AVwMVwZU35BAShalylWuAwZVaUxOyEOVoaBIL78XratrELtp4RLcNr3s6uTqPiItdoU=
X-Gm-Gg: AZFdTZeQdblDeiCQJW7ka+Ct1yBH88j+SI7Gbncu311qcBBzRsB/1knIHzknXDzrXuE
 TmmdOJuoUnDgkWXV0m5bXzlyaXBm1M3VZtf2JLpk9C+MMJQrY4wziECgA2S7pstPraBhrDUmNMd
 Oyk3JRMGBUX3oeXEfMpOAQmy98G9hY4sdEHW1P17bfRyFSKxFt/xoZnjIE5wuiOeL1QBZG0mcXO
 j+fe8Qi0fQn/gq2iZc7hH2cfXOwntUUkR151GbtHDxXY+RRbze3QHI3Ti88clI7S24v7xnh6T5C
 QwP46uMh7xxY1VAJemuQEWFS0w5YrtIezjvLw+3sCvImyDLpjdhSzwXgC6UuCQEqk9Gt5TT9vu0
 xNjk/cVu++CW3WwKT1gTlnQuw5nEee6tZ99H6Rbzl1XVnPYY/+Cy/n3svTOJ6MTwHC65FSntZnB
 WwB7IWgIc+TMvJ2TBGkFHPJPKlF7ngc5+QvpFvBvFCRrVNu5qSgdLDzijwNmePKPMHgTUWz4uX2
 iInnbLekLbRAxfqydvkiGcqRZ8jjEWBYBMAi6e5ufYKV1REmfKE3xZgzS1CiuxYJdcS5FYKnH7g
 pj4jdlZ4Bw5XclnzJFJCgZZxS+m2e9INDB+aa9GEQQzfwRaecLYhVQ4cRDi+Wv2i29KLXUBQ0A=
 =
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id
 5a478bee46e88-38b278dc188mr18953999eec.6.1798219843833; 
 Fri, 25 Dec 2026 09:30:43 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:43 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 2/4] drm/amd/display: Don't send plane color state for CRTC
 color changes
Date: Fri, 25 Dec 2026 23:00:11 +0530
Message-ID: <20261225173013.11377-3-x0rzavi@gmail.com>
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

amdgpu_dm_commit_planes() adds the gamma, transfer function and gamut
remap of every plane to the surface update when the color management of
the CRTC changes. DC treats these as a medium update without comparing
the values, so a CTM or regamma change can never be a fast update.

CRTC color changes that affect the DC plane reset the plane, which
programs its complete state anyway. Otherwise the color state of the
plane can only differ if its own color management changed, so only send
it then.

Tested with the whole series on an HP 15s-gr0009au (Raven, DCN 1.0) with
one eDP display, both with and without pipe splitting.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index e5dafc543..b19d9f930 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4140,7 +4140,11 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 					   new_plane_state);
 
 		bundle->surface_updates[planes_count].surface = dc_plane;
-		if (new_pcrtc_state->color_mgmt_changed || new_plane_state->color_mgmt_changed) {
+		/*
+		 * CRTC color changes that affect the plane reset it, so its
+		 * color state can only differ here if the plane's own changed.
+		 */
+		if (new_plane_state->color_mgmt_changed) {
 			bundle->surface_updates[planes_count].gamma = &dc_plane->gamma_correction;
 			bundle->surface_updates[planes_count].in_transfer_func = &dc_plane->in_transfer_func;
 			bundle->surface_updates[planes_count].gamut_remap_matrix = &dc_plane->gamut_remap_matrix;
-- 
2.98.0

