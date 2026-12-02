Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77596606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEukd8BU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BB3511257E;
	Wed,  2 Dec 2026 22:34:24 +0000 (UTC)
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com
 [74.125.224.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CC5210EAF1
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:34:17 +0000 (UTC)
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-67df3b1ca06so15291713d50.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250856; x=1796855656; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
 b=fEukd8BU2o1nW1m/mVyMmiP2mv8lCV7nXYUeV+WsOBUqDtL9h83amQutM5cFYCvkaq
 fNrfQDm+G4jf2d1U10BRIibbSMhdCDgqSRUS3KXZflg31wiQgpH6/1GZpaCNjFG2SsDM
 K2SU5zKreBkKGKhgJU5ZIbJAq82E6wgVKkfyh2U113yZq2x+LZ5FTH/uLNLJwmHwN8ia
 WXQBw6HZMg4leyn4/JWZDZpDJBCH7/cV9yfYRJ8aSxPWIbgFL/riOnqgpmC4/LeKNxP7
 GvX5Vt6E3zaw3CdsBNceD2Z0ubXd88jnvAJ2YM7/APgJ+MpewV27w68QeQBdns7K3vUT
 xfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250856; x=1796855656;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0fFN6dOE1CCJdAvDxWIqWdM7VPOA5fszbcS5jd8Yu6Q=;
 b=esk46b5K4PpLQytKHdw5jrM7KCaGFCFe9T+I4Pb2c3prfdUEBXRcpyqyrnHnjFAjzM
 Qnm7c2Ur5CcHRMS8X2jL+QEK1ZLylL0qhWYfsqchYpHRBwHUdDisdSAXPYVc2pn8bzvh
 1YYEiuZ/4ebZTEAfhsBTOHv7F6x6V/0IDTulEAbfYrDjwdYHPoSiAva+GB0f/q2LSGlj
 jI7VOEoMBuOmMVrtrQB4/2YR+OoWVXjxKgaEInbjk46NjBejrnAY8JgY75itMSUFo+Qp
 +GN6pY8oQeIJIJrB5I9fGsEzjS/8h7wuj9yuS475cGgyiv667pmmgxpqE7fd+1i9fcep
 F9eA==
X-Gm-Message-State: APuU4Z/ZKnZ2VFhIY7G2DEWSEYm4pIey0M26f5peef6v0KBpv6KYIDwm
 TgLm6QCid45FNRUsDAQbP13glYKqXXgSyuBNW+VbgS56b8uERDxVVXnXwqHnv8ZA
X-Gm-Gg: AZFdTZfnMlVVcKDzoTmlIF3f/60xb0XJoMDn3zU2kZmT1WDMGsBrp/cMRkVQ0Ss1iJV
 FImQe/51L31joyp2/k91jQCLXy5VzFHZgPc15vDXB12Mt/NQ1UG50s8XOJlEyaSWII84f1NROrX
 dFqCHyem1DHZzEufpVykg8vo31gult9xE52q3/wZ+T0CYrZ07XiHuLtMzeuo4FG6AByBVszZSqW
 vSG6GRFElecinEXadNv7R16okV8GWfZ97MbxFn6yZqk+x47y7JIdiTAFHGSLXi1E5cUEcxXmm79
 eJ+/3Zre3gNDOwkbX6BzYA/YVoh3T0XOsVdnWhgS640ds9yx5t3UeLyIlttIxD2ikb9XPeLpXK4
 WbyzWr3BcWzRGJMoR4N9Ulpy5s8ubJXQDXm+QrlN/ugS1xrmC3dis3BmhdCpWvGsyF5g3UEIqpN
 swrm1ACqaED68qI99HCjDLnN2sGw4TaWrSCH17uJPEr59x8nYX0i5VtTOshfbl5HyEoo9m7xn3B
 1vGtSQfHA+6DD8ckfgTv5il/wAhBkC4adelRPv0QIRWoJ7+bE6y6gRJ3spntXqniHxxlawsGpCt
 KhhnAKCgMYvLwf8pvo8XU8gGgQKlgiTlcDc3kc3zLaeOrh+HPMRQoOBMCoRS+xK1zhP3zpgrpKL
 F+fOQb3rNiHJx1JYYLv6mBYdJUOvjGbUdbbCxzssawUPn4OoFTA6+PXoQX4XFmScX8vJapMDZZG
 oo4/5UCb00M1khf2t/8A==
X-Received: by 2002:a05:690e:4090:b0:67d:c61c:f42b with SMTP id
 956f58d0204a3-67df4415fe4mr20895898d50.51.1796250856289; 
 Wed, 02 Dec 2026 14:34:16 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df330d552sm18668333d50.5.2026.12.02.14.34.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:34:14 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:34:11 -0500
Subject: [PATCH 2/3] drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-fixes-v1-2-59f622a29769@gmail.com>
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1492; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cP4G1mk9AHRCEq5LVyhZPkrcilxYp3NgOYsMdoia/ko=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5jxcubBFO/fHC+vsvF7+sKc5+sXxzR9/M8g6B52P3
 aAv/EOr4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK7pbmBkmNAnpT3ptY
 H/6/UptlEaBs8Oe1mJn53BfFpgooZ0x4TKHob/1T0+mpLF92f/k3j6J3FywsmwyXc+hmmZMnya9
 e33wQc3mQE=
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_jpeg_reg_dump_fini() and vcn_v1_0_sw_fini() free the IP dump
buffer but leave adev->jpeg.ip_dump and adev->vcn.ip_dump set. Clear
them, as amdgpu_vcn_reg_dump_fini() already does for the other VCN
versions, so that anything looking at them after teardown sees NULL
rather than a freed buffer.

Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c | 1 +
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
index ec3833c79a01..9f31cb445aa5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
@@ -501,6 +501,7 @@ int amdgpu_jpeg_reg_dump_init(struct amdgpu_device *adev,
 static void amdgpu_jpeg_reg_dump_fini(struct amdgpu_device *adev)
 {
 	kfree(adev->jpeg.ip_dump);
+	adev->jpeg.ip_dump = NULL;
 	adev->jpeg.reg_list = NULL;
 	adev->jpeg.reg_count = 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
index 897310d04f83..ee30cf1503ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c
@@ -233,6 +233,7 @@ static int vcn_v1_0_sw_fini(struct amdgpu_ip_block *ip_block)
 	amdgpu_vcn_sw_fini(adev, 0);
 
 	kfree(adev->vcn.ip_dump);
+	adev->vcn.ip_dump = NULL;
 
 	return 0;
 }

-- 
2.56.1

