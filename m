Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506BE606A685
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 12:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdVNX1tT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4E6B10F2B9;
	Tue, 29 Dec 2026 12:55:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B71CC10F4E7;
 Tue, 29 Dec 2026 12:55:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6D2B941A87;
 Tue, 29 Dec 2026 12:55:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798548901;
 b=ORV25HCbJ1rRN6F77TfaEQ5hyAUs5apvfikwxT5X/tWQBZuY4zq9Clx65qHXITp122Jl
 qE7Qj8kTNmPIQjjVLpRNfrJby3H1w2us0vq2PN+bmY3RyWQO2Ahqox9/gvD1+ZG+biOF9
 Dk55w0DM9mky5sxWmA2QqsLQ3ex6+dddzOnZf+znhMGl47zH8MIzudcYwds6jI//Osk17
 XazmF7Jgw8xm1AOdP3MFSodzrNyQOBIzteiBDYPMCpAnAliLvAWiCs6iTsicUg2tKVvIi
 rNHi0OuiybKyXzQechllhYZmwokwPo2r8xh3j95PRHUuiiDNrupG9t7XVeU4RCpr0lQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798548901;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4y3mc/eXTmO6yfBA5VrZO2UgZ3APB4PJphmADf8cAR4=;
 b=rmtywXlO053hoJHIzT5yFkKN9eC+I5O+Xr7sJkUULl3e03cKPE0a012A+Y9/cBXJMq4O
 g7jiHbTndvbPlZzWnPY+nqH+r5A9ek+Qk34u09urIqmNOSjSZYdztbKuLGcztWXlRAy5m
 BIwHzqTObiX2YQlX7UkUGm8wsAt/WC6lQCwyuWtHre68B1pxlEgJs7PpkyUYU1MaeNA4M
 rfvcOH+bc65rXuNvQT5XvTWAbkvzyIdFyF67UlpGeageaEY0+WEL0UX5HW8mqKDM7VzDA
 fN2CHAlEb/ndkB/dC9WQ6VmJhlG6K2WBLh2A1s8emyU1pytLsVvWOe3G1OaCARfB6Sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D1B981F000DD;
 Tue, 29 Dec 2026 12:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798548901;
 bh=4y3mc/eXTmO6yfBA5VrZO2UgZ3APB4PJphmADf8cAR4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=hdVNX1tTRzhPyQduDT2CRweHcxvCBFhfkTFoRuOKtDo+obGyyUEhlL0qdG4pRXthG
 kuKtzcTM+WWgg4uPc5DnVyolHLPB3NmM7qbOndUzUpxi6TgBpLnIhPsTmKVnC27Okm
 eHaOmqUs/eskXCUQttX33RsRJ5GC5YiXweY/oJkkU1TY5ZNEwSp5qxEF0z3Y5mj9u/
 llhKvHRnXgcIWwcsJud6ZHl9roGhB+eU2kIVPIu8JUVU2vhA8Jquep3xRm6G0Ub6+6
 Zj8rqRtTsYyclKL4RW3/46jNpJB123VFGKADZRSftw+lqyPquE9c9oGfhjd0AmNeLN
 iB360T6hV6vOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5C8CE5868C;
 Tue, 29 Dec 2026 12:55:00 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:55:00 +0200
Subject: [PATCH] drm/radeon: fix UVD decode target min size calculation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-11-v1-1-4ef91dc872b5@akamai.com>
X-B4-Tracking: v=1; b=H4sIAKOtM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQ0NdsxSTJAMLo+S0RENTJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAKdPcSdoAAAA
X-Change-ID: 20261228-p-11-6d4b082cfa15
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jerome Glisse <jglisse@redhat.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <deathsimple@vodafone.de>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548899; l=2662;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=Q5GQZgKWConCCLC+bgIoBjNt98n++nnaMXfi1N8vdZg=;
 b=z6CaMNGt0vBVWgKrFa685aAZjyuYAGURz2AmQQCZPYIm4IT77ahjgi+n6yfST/iRTTYJxZDx2
 zSTbgs2TdrVDZrpPeQ0zkj9vePfLgM5tkxSoc6OpW0KMynhNbmhYsGi
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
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
Reply-To: smorag@akamai.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

radeon_uvd_cs_msg_decode() checks the decode target buffer against
width * height * 3 / 2, but the decoder writes the target with the
pitch from the message, which only has to be at least the width. A
pitch larger than the width therefore passes the check with a buffer
that is too small for what the decoder writes. Width and height are
also not bounded, so the size calculations can overflow 32 bits.

Commit b41c8cb12e20 ("drm/amdgpu: Fix UVD decode image min size
calculation") and commit 05e1387d151f ("drm/amdgpu: Reject UVD message
with dimensions above 4096") fixed this in amdgpu_uvd_cs_msg_decode(),
but not in the radeon copy of the function.

Port both fixes: reject a width or height above 4096 and a pitch above
4096, and compute the minimum decode target size from the pitch.

Found with an AI-assisted code review (Claude Code).
Compile-tested only; not tested on UVD hardware.

Fixes: f2ba57b5eab8 ("drm/radeon: UVD bringup v8")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/gpu/drm/radeon/radeon_uvd.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_uvd.c b/drivers/gpu/drm/radeon/radeon_uvd.c
index ded5747a58d1..b353782cbb0d 100644
--- a/drivers/gpu/drm/radeon/radeon_uvd.c
+++ b/drivers/gpu/drm/radeon/radeon_uvd.c
@@ -365,6 +365,13 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, unsigned buf_sizes[])
 
 	unsigned image_size, tmp, min_dpb_size;
 
+	/* Reject dimensions that could overflow the size calculations */
+	if (width > 4096 || height > 4096) {
+		DRM_ERROR("Invalid UVD decoding dimensions (%ux%u)!\n",
+			  width, height);
+		return -EINVAL;
+	}
+
 	image_size = width * height;
 	image_size += image_size / 2;
 	image_size = ALIGN(image_size, 1024);
@@ -424,7 +431,7 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, unsigned buf_sizes[])
 		return -EINVAL;
 	}
 
-	if (width > pitch) {
+	if (width > pitch || pitch > 4096) {
 		DRM_ERROR("Invalid UVD decoding target pitch!\n");
 		return -EINVAL;
 	}
@@ -436,7 +443,8 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, unsigned buf_sizes[])
 	}
 
 	buf_sizes[0x1] = dpb_size;
-	buf_sizes[0x2] = image_size;
+	/* the decoder writes the target with the pitch, not the width */
+	buf_sizes[0x2] = (pitch * height) * 3 / 2;
 	return 0;
 }
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-11-6d4b082cfa15

Best regards,
--  
Shahak Morag <smorag@akamai.com>


