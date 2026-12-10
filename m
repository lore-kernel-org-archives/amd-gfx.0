Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF65F606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PYfqO4rI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D22D11131AF;
	Fri, 11 Dec 2026 08:00:44 +0000 (UTC)
X-Greylist: delayed 308 seconds by postgrey-1.36 at gabe;
 Thu, 10 Dec 2026 15:27:47 UTC
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com
 [45.254.49.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E724E10E02A
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 15:27:47 +0000 (UTC)
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7079c3698;
 Thu, 10 Dec 2026 23:22:33 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: kenneth.feng@amd.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com,
 simona@ffwll.ch, rex.zhu@amd.com, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amd/pm: Fix potential power state leak on init failure
Date: Thu, 10 Dec 2026 23:22:29 +0800
Message-ID: <20261210152230.444717-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2608c8d9a03a2kunmc7c2d43a88fbd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGEhOVktIGk4ZHx9CGBkeH1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
 NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=PYfqO4rIm2kMXo7EXLN+6g+GBNXgKbU9PW9ENmhP+UeoOytpHWTynBNrpzavl6xE6WXnRwvMIjwt+tTeyfIs0tRlq3GkPcRp1V5+AQ5A36I9RE4ewMk9jMIYTkobY7IVoRE9EB7M7rnN7PzDof0XOwn6M7+Enq/hiX+yKoVccA0=;
 c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1; 
 bh=m6/QJ6Ws+lbRYApYAl2EKvUWQAyMDmQfFYgUnZTGrDs=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:44 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Hardware initialization creates the power state table before ASIC setup
and dynamic power management. Later failures unwind the backend and
firmware table but leave the new power state allocations behind.

Destroy the power state table before unwinding the backend.

This issue was found by our static analysis tool under development.

Fixes: df1e63942063 ("drm/amd/powerplay: delete eventmgr layer in poweprlay")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
index 4d553be56396..8b5066df8300 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
@@ -265,19 +265,21 @@ int hwmgr_hw_init(struct pp_hwmgr *hwmgr)
 
 	ret = phm_setup_asic(hwmgr);
 	if (ret)
-		goto err2;
+		goto err_psm;
 
 	ret = phm_enable_dynamic_state_management(hwmgr);
 	if (ret)
-		goto err2;
+		goto err_psm;
 	ret = phm_start_thermal_controller(hwmgr);
 	ret |= psm_set_performance_states(hwmgr);
 	if (ret)
-		goto err2;
+		goto err_psm;
 
 	((struct amdgpu_device *)hwmgr->adev)->pm.dpm_enabled = true;
 
 	return 0;
+err_psm:
+	psm_fini_power_state_table(hwmgr);
 err2:
 	if (hwmgr->hwmgr_func->backend_fini)
 		hwmgr->hwmgr_func->backend_fini(hwmgr);
