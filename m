Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E04606A688
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xM1xpBIr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAEB210FC78;
	Tue, 22 Dec 2026 20:21:08 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6540A10FC63
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:59 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b92245c36dso5511047b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970858; x=1798575658; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e+eQxPL8VMa7joMR/A6cqUgSVkTze6AajaiTwjqVCaA=;
 b=xM1xpBIrGyRE74KxarbWESRYMJSMbk3fbLfvP/dH7yqkLzuBUEmH9KN0j0lmlruVHc
 x5MGoScvC09gbekLIAC4u9P+0Fb7ns2GyoETg+RLIonnxs4QtTt7x7JUGhhYDxE5/3xH
 VNR0KJqxiVmtIiLkwrk/tysfLuObA137zH3pnTl6snP84qIDHHnjTEKlWxvxtbSzVrec
 toBC1Yp6u5rWEDU8P1dOXeV/0DICyOxi2uJiX6zSozm/0EccVGZ1gWZnN+PkzXZ4zt9n
 uRtEpmEF9lBqmsWLfyOJ1Unx1TdFLlnpGgSVPDwduzCe2MUB2qPXOqpT1coi3sDHeeqj
 QfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970858; x=1798575658;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e+eQxPL8VMa7joMR/A6cqUgSVkTze6AajaiTwjqVCaA=;
 b=kj0GkxBiCGvyqffEFteVuVxlpVRsF6JC899yKF9KLo1byWjMuNwYl045atwy2cHIN2
 rITDsKOyUV4yJX3k5j7FtojHagvW0nAtjT3yxINFp9b8LfryaKP9KtiF3/gqe+7VaNHI
 H7s7PqHXQNXsthNMNlNvFqFtBaJ8epQOZaXw96LtFE+QdLnNCx+jFcSrSGjoi6SreEpK
 61h9jR896ymvSBVQoMjIPcUNgQsV6oiNqSbz0PEbR7ylT13yJmYktZh52dzFFVXOgR9g
 ShRg44nOgZBTwexI4FZTQSHq85NAPSrKtLGM2qlbL6N74++VyMPsvq+knyHIK8Qh1His
 n1jA==
X-Forwarded-Encrypted: i=1;
 AL+hErH+c3NBFlMZspOS53bWuDWaZUHCqNqioePa8dEmvgWW8yEj8h+WgW+iWaPjbsDVTmTdyfUXYYLJ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGK4JxsQ/zjouDekIrAYJRWGqTfWD57R3GoKBaw9uZ+oEbfjO88
 bGWYf26bK8yw/SsOBJ7MZPk5fhOqkuDEhljVLiq772U9reqDFt/UbM5Al934yLLp
X-Gm-Gg: AZFdTZfh2pp6uMH4YKqC1l4s0Z4j7IFlC4BlF+O7Cxf0KkUuGqa5nbN/lAxH7GkfIUM
 t4Ayc97drg4tP08QDnQQnOKd/8vEYEBF6kAp1GnBmColZdpq3ay7vrRJ7XRkvYZR43dTpyzFJu9
 MZss9l+u8gNHoLL8ezG/Ye6x4IzrtZcu6Y7VyZSlrCxAEIm1UPZMMDvnx/LgXi+oBWjnpx/N0LE
 buFKYncYq1nabIwaIEtEuvyLX86qYW3iVxEDrLAKlC756Vfs2R1puhEqn7bT+hPESM2CFa2Fi5R
 uq4RVkgAjiXh59YIFaLZMoLVYNox/WAy0RBoDPXIx14rqkiFfmy8kdwB4KcPj8K4OTShvqICqb2
 WLD0nDNwlv0jxlsX6wVGg9iMvyPetCxYta15rEU3xJSaR/uzHsVppfnOgVzBisBiT+PmJA+9170
 T/bQwKY6vj83YOy8qqLlyAfoE4vZRk0WYU//I7lqoo/+EI5ZYDfFkSfiVSvSOlyffq8JLCTk/0t
 ZKQYxCiIkVvmJmKzWdtX5k+/egE51GSmxB8mAbcWayyOJ2Bu/SZLK8CukJoYM38Wox3YwluLC3N
 tS47hPviotfLtJ0dwxNaoag3VmCuiPyaO3+84ILiQtWALtDn6aBDjN6g0PGtZGkKgcQwvMH+bs0
 AC4niAqEljiqF5Dcfk0P0YtNjzbWfTTmetNzrxJBORSez1zrv00gKcQQpLn+zeMc4
X-Received: by 2002:a05:690c:81:b0:8b4:ecc0:2fd with SMTP id
 00721157ae682-8b91936b90dmr12403937b3.31.1797970858182; 
 Tue, 22 Dec 2026 12:20:58 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ecb6f3sm52930917b3.29.2026.12.22.12.20.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:57 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:55 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:47 -0500
Subject: [PATCH 6/6] drm/radeon: don't soft reset the r7xx RLC when
 stopping it for a GPU reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-6-7ad648958880@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2188; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=3tm3gwAXBJYNpSVBj1KnNi9nfWJsgIwbSHjQ9tUoHgs=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs8W/n7UYGUn30KejYzxzS8D02MyF8zV21hufE8qJ
 OUtT0hex0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqg3cGBkubxGded7ZJmejrpAHa9aJE6vnPU9MKCopuqcYW3aHXS+bkWHxYi8hTS1
 Xpu3Nbt7+pYeshFb33+L3VPT43/FVRfiULTsA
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

After a GPU reset on an RV730 (HD 4650 AGP), the UVD ring test passes
but the UVD IB test times out (-ETIMEDOUT): the VCPU never takes the
GPCOM command and never writes the fence.

Repeating parts of the suspend/resume sequence by hand, each between
uvd_v1_0_fini() and uvd_v1_0_init(), isolated the step that breaks UVD:
r600_rlc_stop(), which on RV770-RV740 pulses SOFT_RESET_RLC in
SRBM_SOFT_RESET and then halts the RLC. The pulse on its own and the
halt/re-enable on its own each leave UVD working; the two together, or
the full r600_irq_suspend()/r600_irq_init() pair, do not. Skipping the
pulse makes a full asic suspend/resume cycle, including atom_asic_init(),
and a real GPU reset pass the UVD IB test.

Skip the RLC soft reset in r600_rlc_stop() while asic_resetting is set.
Driver load and system resume keep it, and so does
r600_gpu_soft_reset() when the RLC itself is reported busy. Why the RLC
soft reset breaks UVD is not known.

Found and tested on an HP C8000 (PA-RISC) with an RV730, with "drm/radeon:
always soft reset GFX when resetting an r600-r700 GPU" applied: two
consecutive CP-hang GPU resets now end with "ib test on ring 5
succeeded".

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/r600.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 57c351887e27..c0b0029485b4 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -3536,9 +3536,13 @@ void r600_ih_ring_fini(struct radeon_device *rdev)
 void r600_rlc_stop(struct radeon_device *rdev)
 {
 
+	/*
+	 * r7xx asics need to soft reset RLC before halting.  Not during a GPU
+	 * reset, though: after an RLC soft reset there, UVD on RV730 no longer
+	 * completes IBs, although its ring test still passes.
+	 */
 	if ((rdev->family >= CHIP_RV770) &&
-	    (rdev->family <= CHIP_RV740)) {
-		/* r7xx asics need to soft reset RLC before halting */
+	    (rdev->family <= CHIP_RV740) && !rdev->asic_resetting) {
 		WREG32(SRBM_SOFT_RESET, SOFT_RESET_RLC);
 		RREG32(SRBM_SOFT_RESET);
 		mdelay(15);

-- 
2.56.1

