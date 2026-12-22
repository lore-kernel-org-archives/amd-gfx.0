Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759F6606A338
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DIIfSrS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B45AA10FC40;
	Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF1C10FC37
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:32 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b8fc7740fcso11396407b3.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970831; x=1798575631; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
 b=0DIIfSrS0o+MWZfbUTp8BdUkgKH/0s9+YI1kIr98W93Psgh0+T5WwLe9aHSwBKFRc7
 sMdKlObuIDm7ZJO+FLnVMh6RdBB9mYa1JOzRUlXvg8ZTRS+nT5AtLJQDL0lRrEyFZtcQ
 ypa9QNABld1QBfxXCoUY6odWyTz3Ya5cgmDxY+dFNK/v2am4BxJjJacAJy7GzscezSTs
 SO0XteJxpF4aaxSk1/on3fvbdjeJtvFyzQo+Si2xrEIYehAxsX66inByDq+yRZ/VK+bT
 7ZfzSGc5hs58mW3a1HC3/YBkft7UjrFhXjo2TDlldz2DR6Z27Y8pQC16i1ZdDz8k4m4U
 oPAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970831; x=1798575631;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
 b=NeBpI8V5CIq89UciW4+S5eMc6qlktw30O0aUMq/Cwa2RFcAXbjVbMAhKmXL/h9URl3
 UccKxFvjkWFBajAcu2mnloTlosDaZEI1qmOwiWGTQW5PLeo5TDmjS67vHVrXNtTjMY80
 ddFzu7gPw5wWAO2wbru87rxLjKM2EVuHrS32I758B9KPuTGL2QlS0Yq0xgmJ13O2NzN7
 Zqap3kN7QREoODRKHnjzTcK5OvxLZg4QKe8AywGL43aat4NbUzBhyVz9ZuOyiAr/OXdI
 bXxKxMh9RddAlzTH+BkMonRUNYo/RWug5QyKqDZ61M+emIk2QRb5HgYl3JX7WUwI7XRb
 eeoA==
X-Gm-Message-State: AB4q+uFDmSeQZjsfSV4P7QUxMkot7hfMps/yy25oqXTGojnOe0SC5jwn
 /7Ox9JEjjckIeX5n+QtX8r5h2kbuOFTYY92bJevFVjNBTL1KjWL1HsJE
X-Gm-Gg: AZFdTZdJ5IWhOvjUhIB6fRJfo6ZUMdpYX5x0q7nHpV86g29d+6j3KuqGkUN+0h63VRa
 Z7H2nwOIbmtyhzWl/JJnvRRV2tKUQMTAjTYpaVs/dfgA+NuFTnmJfBL8+KEdzivjaxgmmW4Bmrd
 xWYnRwUufKH8Hc9OC9IdSdPUIm8KkwDFB9IUtCSwV5WA5QD07vsBVcsS6MrHDVZdJpAXFSQVzsx
 B2LL/3QDmc9ujW2RRX4yLkA+NYTIeh7bMOd2TQ+Doay2YVhRtDz4JRp8NQx5bqKld3tqWjEYYwt
 p0DZ1cq9k++06ZgiU3QN4ytr84575mcy3vyYn54hgu+vG04+6j4t3pYkiAfcabKBr+c/JvswtfP
 h3hudmkzFqE8+L4Fhx5P+LsIzafCjnVQ8cPxRDX9bJvvkoU6+EGcztRYtze3EyiqE3ZeUgI91Vd
 SpHGDWJbaGMtajjCDA/ByqNasaXhR3IAC9Z8iSj3Cq2/WvWivW2J6t+yTZJ+JoI02mpZDPfuHjs
 kRImQnoqlXZzUsjf4aGPmxhgRd/p4AwcPFlMoQ3vMqATqP1pfw67KL9EwKf36GuhUuA8jkmQHt9
 NtZyaSEjWlWCkJKrTCCgkLr0ygv5WzCK92PdIGXhoM1JC8y+YDHYvFdD2ITe5MM2r/T0zyX0aLt
 2yhBxM16Thb459zfCVhgbQiwU7Egx/NeeUCleWA5rWiMS6yTesEzRSGcGyhhdOOM=
X-Received: by 2002:a05:690c:698a:b0:8b4:fd7b:be17 with SMTP id
 00721157ae682-8b9269422e3mr2287257b3.27.1797970831546; 
 Tue, 22 Dec 2026 12:20:31 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8ffb5841bsm32975587b3.17.2026.12.22.12.20.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:30 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:29 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:27 -0500
Subject: [PATCH RFC 1/5] drm: disable write-combined GTT memory on parisc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-1-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=h7h0FrpvFOXsPlu3LR/bnovLrWSiabgN7k8Wx6t1DGQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfVPWU96XXynqturKnpZROXrhe2txQr6ma2GMw7b
 bt9doJBx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqo+WMPwVO322ziqL/aOKsk2+i7v0SvVfE1ku7dr69VP+on8T/5mnMfzhku98n/e
 14Z6n5PJ3s0udqo+tPZaq8KLYyijvatBR4wo2AA==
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

On an HP C8000 with an RV730 (Radeon HD 4650 AGP), the first draw from
Mesa hangs the GPU: GRBM_STATUS shows VGT, PA, SPI and SH busy, and
SRBM_STATUS shows the memory controller busy forever. A soft reset
then fails with "Wait for MC idle timedout" and the ring test fails.

radeon uses its own PCIE GART on this card (agpmode=-1), not the AGP
GART. Mesa allocates its upload buffers with RADEON_GEM_GTT_WC, so
radeon maps them through unsnooped GART entries. The kernel's own GTT
buffers (ring, IBs, writeback) are cached and snooped, which is why the
ring, IB and copy tests pass. With all of Mesa's buffers in VRAM, or
with R600_DEBUG=nowc, the same piglit test passes, so the GPU's reads
through unsnooped GART entries appear to be what never completes.

PA-RISC has no write-combining anyway: pgprot_writecombine() falls
back to pgprot_noncached(). Return false from drm_arch_can_wc_memory()
so radeon and amdgpu keep GTT memory cached and snooped.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 include/drm/drm_cache.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/drm/drm_cache.h b/include/drm/drm_cache.h
index 08e0e3ffad13..e38d5c735a89 100644
--- a/include/drm/drm_cache.h
+++ b/include/drm/drm_cache.h
@@ -67,6 +67,14 @@ static inline bool drm_arch_can_wc_memory(void)
 	 * optimization entirely for ARM and arm64.
 	 */
 	return false;
+#elif defined(CONFIG_PARISC)
+	/*
+	 * PA-RISC has no write-combining: pgprot_writecombine() is
+	 * pgprot_noncached(). On at least the HP C8000, GPU reads through
+	 * unsnooped GART entries appear never to complete, so keep GTT
+	 * memory cached and snooped.
+	 */
+	return false;
 #elif defined(CONFIG_LOONGARCH)
 	/*
 	 * LoongArch maintains cache coherency in hardware, but its WUC attribute

-- 
2.56.1

