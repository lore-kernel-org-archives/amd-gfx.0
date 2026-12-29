Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7208606A335
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 16:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e389DyiP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B11210F784;
	Tue, 29 Dec 2026 16:17:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 377A710EAD9;
 Tue, 29 Dec 2026 16:17:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 960E560E01;
 Tue, 29 Dec 2026 16:17:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798561048;
 b=XDse2vDbki324ap6nyt/iVem7VdD4uAt4FgaZK7hiziTQhOnxGw18hYxTnsD5sFyHHlO
 UU6yK/NpHhLo/JSpEJ7ajBGVF887s414KtSV0+QZSFemGd1eLs9Ea5fcHkR5wOWxK1E0l
 AC7P/t1pFAc6YyJsIARRQTC1sHlMpm5vRExs/dL81KYfipOjreEW4HuP/4FzWw5shKNvT
 30MMafTKizII8b2CUN7A52YE4pGuIKPHTdrnkRpOLMd9g8mggwUfbU5RVR9tMm0dK+0b1
 RSp1B6axvEQ9iyFTg+79zlmLjF6o10FE39rAyV3mg6kxmGUHR56UGEZ9mPe0uXiVyiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798561048;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4Rv/PL8Nfd6pAiWa70F97uFywAK7vfw5uk1Tk+Y4cDA=;
 b=uenoc/+8hmCRQGFWXP2/XGekeHGcB2ZHYWkysi+p9eOLApr4U3hRjETbY4lsiFSQPwuO
 l//x3GOT1FBHWGV9EgKdOV7uvGt7EcwYa5q3Qkc9yFtqIRsE/vV/EfOjAZuWT2ZhKACqC
 0Ey7UGlr5f6xzVCbDLkB+FxKogkhpKaQ9w/poVpKBTOg/lTh/LM+gIaG3usvaZmQ0PwXS
 3XwI4xwSforoVYOXDXI5MXsL6kVigPKFbCpP2cJCVIOZcf7KCuSkEZ1YqX9fiJbc3+b7D
 mcLEBH8/jCep88UifGrxagNxOPta7qwwfEKsQUj5VHi03az6Ykc4e/1jYEbAZcTmpVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CBEF01F000D9;
 Tue, 29 Dec 2026 16:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798561048;
 bh=4Rv/PL8Nfd6pAiWa70F97uFywAK7vfw5uk1Tk+Y4cDA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=e389DyiPkKfpjBF+79Pz0YpD7Mp7RrkrJPklu+k7Iz9twkXxrmQCtrArKcBeiUj0H
 U7PEZxmybe92mrzuYFYYsgpiTZzCTNoXCm4xutR6SmQx4nArmbCdbmJr0a3VIUmaCt
 01lI0pSyehZNYCyH788aXKZbFk0xjf3R+b49j/HAqVJimWJbSTR50g5cfKXayj2O4g
 Hve+WTB/QTOD8yTsvFMGv90gMQ6jXzObsuXfDqlPdovXOxmVkcpZZZS+hX6olzEQRr
 /g62EinqeViyyU8XIHuESpgpN29nAHgNUsWClH5dwxHkCXiWE1mt1DgaFL5qx8td9e
 6SFj57vjxQrHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4BB785871B;
 Tue, 29 Dec 2026 16:17:27 +0000 (UTC)
From: zengwenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Wed, 30 Dec 2026 00:17:16 +0800
Subject: [PATCH] drm/amdgpu: Accept the BACO reset method at device
 initialization
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-baco-v1-1-9ba232608c89@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAAvdM2sC/yWMywqDMBBFf0VmbSCPVsRfERcz6bROwSgZWwriv
 zdpl+dyzj1AOQsrDM0Bmd+isqYCrm0gzpgebORWGLz1nfPBGsK4GuqvF+wc22B7KOqW+S6f380
 4/Vlf9OS417YahMqGMqY412lBSXCeX1soaDh/AAAA
X-Change-ID: 20261230-baco-b854a61e0308
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561046; l=3491;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=yw/YNcVGYssjw4h7xIbLY2aJF0vFSWgkE+hQLFzjAbs=;
 b=cS0wZcSycHDOS1XlL7bYQlLWLQnpdCeu+S+7N8Lg6erVfnkXKUTF0E+o0paKnWenDIJuvY7Dw
 bChbMkJWza2Ad3c0Gvgudj6tWcdrK5icgqpLm+ByN/COoyaELg0wG/R
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: zengwenzheng <zengwenzheng@ncti-gba.cn>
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
Reply-To: zengwenzheng@ncti-gba.cn
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: zengwenzheng <zengwenzheng@ncti-gba.cn>

Adding AMD_RESET_METHOD_LINK before AMD_RESET_METHOD_BACO moved BACO
from 4 to 5. The module parameter description still advertises 4,
and amdgpu_device_check_arguments() resets 5 to the default before
the ASIC-specific code can select BACO.

ExtraQube reports that this prevents selecting BACO at boot for an
RX 6700 XT passed through to a VM, where the default mode1 reset
fails.

Use the enum constants for the validation bounds and fallback, and
update the parameter documentation to match the BACO value. Keep
the existing handling of 4 without advertising link reset as a user
override. The ASIC reset hooks do not select it from reset_method.

Developed with assistance from OpenAI Codex.

Fixes: 8ba904f54148 ("drm/amdgpu: Multi-GPU DPC recovery support")
Reported-by: ExtraQube <contact@extraqube.com>
Closes: https://lore.kernel.org/r/010601a27a3e8a1d-fe06305b-82fb-4091-8586-067891a3cc2b-000000@ap-northeast-1.amazonses.com/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
Resending to the lists only after a temporary delivery failure.

I built the affected objects on x86_64 and tested the argument check
and Navi selection logic in isolation. I did not test a physical GPU reset.

ExtraQube, could you test this with amdgpu.reset_method=5 at boot
in your passthrough VM and confirm whether BACO recovery works
without the sysfs workaround?
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 5 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    | 6 ++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index f6a1c1ed61f0..c937b8ea6ccc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1620,9 +1620,10 @@ static int amdgpu_device_check_arguments(struct amdgpu_device *adev)
 		amdgpu_sched_hw_submission = roundup_pow_of_two(amdgpu_sched_hw_submission);
 	}
 
-	if (amdgpu_reset_method < -1 || amdgpu_reset_method > 4) {
+	if (amdgpu_reset_method < AMD_RESET_METHOD_NONE ||
+	    amdgpu_reset_method > AMD_RESET_METHOD_BACO) {
 		dev_warn(adev->dev, "invalid option for reset method, reverting to default\n");
-		amdgpu_reset_method = -1;
+		amdgpu_reset_method = AMD_RESET_METHOD_NONE;
 	}
 
 	amdgpu_device_check_smu_prv_buffer_size(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb698..fb373178866d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -959,9 +959,11 @@ module_param_named(freesync_video, amdgpu_freesync_vid_mode, uint, 0444);
 
 /**
  * DOC: reset_method (int)
- * GPU reset method (-1 = auto (default), 0 = legacy, 1 = mode0, 2 = mode1, 3 = mode2, 4 = baco)
+ * GPU reset method (-1 = auto (default), 0 = legacy, 1 = mode0,
+ * 2 = mode1, 3 = mode2, 5 = baco/bamaco).
  */
-MODULE_PARM_DESC(reset_method, "GPU reset method (-1 = auto (default), 0 = legacy, 1 = mode0, 2 = mode1, 3 = mode2, 4 = baco/bamaco)");
+MODULE_PARM_DESC(reset_method,
+		 "GPU reset method (-1 = auto (default), 0 = legacy, 1 = mode0, 2 = mode1, 3 = mode2, 5 = baco/bamaco)");
 module_param_named_unsafe(reset_method, amdgpu_reset_method, int, 0644);
 
 /**

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261230-baco-b854a61e0308

Best regards,
--  
zengwenzheng <zengwenzheng@ncti-gba.cn>


