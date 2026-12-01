Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDB8606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 09:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V38U1DDT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FD6910F6B6;
	Tue,  1 Dec 2026 09:16:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7B9D10F6B2;
 Tue,  1 Dec 2026 09:16:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53658403B9;
 Tue,  1 Dec 2026 09:16:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D62F1F0089B;
 Tue,  1 Dec 2026 09:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796116575;
 bh=v2g0olCrijlkTynG8hdmyTFoGOY+Dv/LDpKTc0Matoo=;
 h=From:To:Cc:Subject:Date;
 b=V38U1DDTg2KirKN033ve8IzuSM9q7w1h3GQaatoDkMBxqLq3tPNNpVIxCVd9rj/Qr
 eLs72gaUvWTXTSyA5kbWiAPRNybPkydRuUkj57TpWWDTCc5gwFeiCMpsK1ZY7WibPD
 ejydpoLZlE9QEYJx0WmyiYhXfLbZbfSWvxvDT8oAjJW8DXznjHR1+zS1yE/4wgPzBi
 FIz15TKPCFt6iFGyC9AJ1DROtIeieTi5yeFIcJC62qTRTayFQ1N/dllsr1ojBcAXr4
 s2OUdwqpfQ3kG6WZHxpEtT8VEz+kQ2PMErxpCitf0RxMIV7hQkxqYEbRwh1WH+tIcr
 C8njezEb53BWA==
From: Arnd Bergmann <arnd@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nathan Chancellor <nathan@kernel.org>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Likun Gao <Likun.Gao@amd.com>,
 Frank Min <Frank.Min@amd.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 llvm@lists.linux.dev
Subject: [PATCH] drm/amdgpu: avoid uninitialized pointer use
Date: Tue,  1 Dec 2026 10:15:31 +0100
Message-ID: <20261201091609.898205-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arnd Bergmann <arnd@arndb.de>

clang warns about passing an uninitialized pointer into another
function, even when that function does not access the pointer:

drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' is uninitialized when used here [-Werror,-Wuninitialized]
  264 |                         program_imu_rlc_ram(adev, data, (const u32)size);
      |                                                   ^~~~

Presumably there are plans to add an actual register array later that would
make this similar to other versions of the imu code.  In the meantime,
remove the unused/uninitialized pointer and just pass a hardcoded NULL/0
argument to program_imu_rlc_ram.

Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
index aea418be444a..660bd587c7d7 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
@@ -252,8 +252,7 @@ static void program_imu_rlc_ram(struct amdgpu_device *adev,
 
 static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
 {
-	u32 reg_data, size = 0;
-	const u32 *data;
+	u32 reg_data;
 	int r = -EINVAL;
 
 	WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
@@ -261,7 +260,7 @@ static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
 	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
 	case IP_VERSION(13, 0, 1):
 		if (!r)
-			program_imu_rlc_ram(adev, data, (const u32)size);
+			program_imu_rlc_ram(adev, NULL, 0);
 		break;
 	default:
 		BUG();
-- 
2.53.0

