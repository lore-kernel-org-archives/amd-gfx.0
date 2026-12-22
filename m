Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47401606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Uu7cgK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8863D10FC58;
	Tue, 22 Dec 2026 20:21:09 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CC2610FC63
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:54 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b4d26094beso10736647b3.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970853; x=1798575653; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=khPTPoz/eCHiDb2bAK+EdrIcB3wm4wh3utQqVCpMuC4=;
 b=a2Uu7cgKl8iMEMpcIm0ZKBE/38bujZW1A6yo/dkXJN0+TnT5qaCOjilboPf6URk1bZ
 I4hvDbesHdy8Vbbt95o2pwrI0ZRkzSwns7zXI/YZYtMTG7g8PaMHPWhffIHqfdR/ITp+
 wLJFb9MY8kH5APWMF363hjdOUR/QEBLJl9BRTUM1+EQEOKix0n48wYhpl/2VkLWAZyrq
 VA0lSA2pET/HPIxDel5HFK+VikVK4iiCeHhzvWH1mYJLhtczHxqKtp+j9A+M4RsuVXHX
 pbJ9d7hUX3ewK0rXwPGCepLSlpJ8DHWiImW7PXR7nfoWX6339YJOKAytja+3svfe2ejX
 e4Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970853; x=1798575653;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=khPTPoz/eCHiDb2bAK+EdrIcB3wm4wh3utQqVCpMuC4=;
 b=MsF/WKmNWACe5HfTL8+KjPnFmFeyrwdmLXq9VVWyA/4ok0MDwlM4/hWI2Q5pYNxych
 aWGf/nG6dzHWFVGoeMn1+VTCWXs3pa23B2cl2gJB701LAg732Jwdp9ggb9M/yiy6ajf8
 LFFXFmiwGr7nLzbPoGIEahj30c5O6FOb/ILVkUYAsStDrapK8JdqR89Nd3abQ5j65BP+
 03da8qU+h8BQrpR8jRm2A0X48/YlfvbjSSiDXzAlQKTIxotOEdNShxkMl/FEg95sQMJ2
 YZ4Ux/WvR7RxXKntDe3xkTXqbVanlFoM7suEi7Q2D1kynkLWgiaHU5Zw7CPAAvnmVzWA
 8+Kw==
X-Forwarded-Encrypted: i=1;
 AL+hErETzuY0jwfAQFy3gGTepZysYIzgEbVbb5KFXI8aNIr+XUEMjQQKI+I+f+dvqDWiiusvCz3ycTw3@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYMJbyStUarg0cg3n/uNhkWER19Dzzg7W1inFWC9w/T1NaWtNr
 uLgfO54FkTPmpzlzA6XUf3FO20OUvhfbU+EAz4Vmp62k38BMVLjMa2lM+HPtKfjQ
X-Gm-Gg: AZFdTZe8pc2mEBtIkjgdo90SveXI70o8vHVkwyUawHmrzKuhwwwvWwVyCyJbq0rngD0
 d7u2geqzqS6a66ek4D3BOqtJKP5U5N0XG7KGqXRn94nFtLcUf99ydce43XsvUwTJ91yacdNzY61
 C1QFvQuntRoHAv9RYPuiT0Y6lQG3aUKipL+eejyDchsvUG3I3eyeGAjz90DYJ3RpQEpqSTOizFk
 /RFLok/NrmFmAUhgedz1Vxi++fcIrya0YI/08UariHJTiv4qeh5tvztx11qJE5EFM8pIFM5Hx4m
 qxzNVcEE1r9EsceeWwSZrCbFQvj4b4+mrTgeMmvpGP5MyzmmMmv16UnMjaLyIypIHF6PCCI+HqG
 4RpUXtXxNXDtrgguSgD8i/CG0jw8cWoYDgS1I1fIRmEwclu6dl+MKC2rW1GVCT7PRvfWCKK8xCp
 blSc5hR+CI+H5BK0h4FNzDXAm0Yw4nb76PghS6hofj1Tof3GmWQGDrCqzfb/rUV2E984Rd0HLid
 DzbK8JR8TIGjUdpDztzpoCVGDTPpsSR1/T8rTP0+mL/egcWgR8rmY33i3GsEtZbk0+SqjCj5lOC
 YRWVIv0cHHOTmHss/IfQuHUVC9PgfYk0AE3eHZFrSkW4xX+Dl3N5YlOc6PXCYybVl/hE0UO9/6L
 yf6bdadFTSY7saVxhtMoYOxjvpJsiJZ8B3gIUNXtHMccG0RM1eFW4xEwiZDV6NsusYQCLMiOhzu
 I9Jd6fmRK/
X-Received: by 2002:a05:690e:12c5:b0:682:a09:a1a with SMTP id
 956f58d0204a3-6820eb87108mr1158843d50.69.1797970853101; 
 Tue, 22 Dec 2026 12:20:53 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94a5551sm4487406d50.6.2026.12.22.12.20.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:51 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:50 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:45 -0500
Subject: [PATCH 4/6] drm/radeon: always soft reset GFX when resetting an
 r600-r700 GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-4-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1947; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=FiACYFNstvIKo+izvXnGSsGtpGWoffe45xuFARw+AeI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs92ZS1UmLrsBpOoTeCCw+sfLvvZXHb5p3H2u/Cdl
 /ZquW5f3DGRhUGMi8FSTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHSMGLk4BmOoX/xgZ7u35EGYXt0REZyXT8UT1Y/v21stNbn398szl2oC+h2s3BjP8D117efa
 L5wqtB8oS5Za/DErPNtrh+F73ntTKuTu2W8Se5QQA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

r600_asic_reset() soft resets only the blocks that
r600_gpu_check_soft_reset() reports busy or hung. When none are, as
with a reset requested through the radeon_gpu_reset debugfs file or a
lockup that cleared before the reset ran, it resets nothing, and the
whole reset is radeon_suspend() and radeon_resume(), which re-post the
card and reload and restart the CP.

On an RV730 (HD 4650 AGP, in an HP C8000) the GPU passes its ring and
IB tests after such a reset but no longer renders correctly. Textured
draws in new processes sample stale data: piglit's cubemap, texwrap,
texsubimage and fbo-generatemipmap fail every time, and a shader_runner
test that only draws a rectangle fails about half the time. It stays
broken until a reset that includes GFX; a later reset without it does
not help.

With a GFX soft reset forced into the mask, all of those pass after the
reset, and also after a second one. A soft reset of DMA alone does not
help. I have not narrowed down which of the blocks in
GRBM_SOFT_RESET keeps the bad state.

So reset GFX on every reset, whatever the hang check finds. Only
tested on RV730; r600_asic_reset() also resets R600, RV6xx, RS780 and
the other RV7xx parts.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/r600.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 8b62f7faa5b9..57c351887e27 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -1892,6 +1892,12 @@ int r600_asic_reset(struct radeon_device *rdev, bool hard)
 	if (reset_mask)
 		r600_set_bios_scratch_engine_hung(rdev, true);
 
+	/*
+	 * Reset GFX even if it looks idle: restarting the CP without it left
+	 * an RV730 sampling stale texture data.
+	 */
+	reset_mask |= RADEON_RESET_GFX;
+
 	/* try soft reset */
 	r600_gpu_soft_reset(rdev, reset_mask);
 

-- 
2.56.1

