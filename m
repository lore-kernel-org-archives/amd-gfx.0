Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00351606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BWz7dp4X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00E4010F648;
	Mon, 14 Dec 2026 13:55:23 +0000 (UTC)
X-Greylist: delayed 381 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 13:35:44 UTC
Received: from mail-proxy25236.mail.163.com (mail-proxy25236.mail.163.com
 [103.129.252.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F23A10F651;
 Mon, 14 Dec 2026 13:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mC
 KRmZ0v1NpSNZgPckP7ZTyuM/hVpVgPwDIjNn/eH4A=; b=BWz7dp4Xx+dKC/JenY
 MyEX//1nsQ00x2yRQjx8Teny/5kVtfYc70Q2ywYHTgiCyQk4AsUu50UA699/46Xt
 d1CSJiGQAiCEsZ1jDYumwy7QzplKZcyU/ECEVwgplVoXUmWZWBJQw3X7SONPtlDn
 nw1/lzlK34QdSVrs8NxDUN0Q4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wDX_6WZ7h9rRxPiOg--.37400S2; 
 Mon, 14 Dec 2026 21:26:49 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: cancel bad page works before releasing virt RAS
 data
Date: Mon, 14 Dec 2026 21:26:47 +0800
Message-ID: <20261214132647.227888-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDX_6WZ7h9rRxPiOg--.37400S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw48Cw4kXFWftryDKr45ZFb_yoW5Xw1fpr
 Z5Xr98A3y8ZFyqgrnrua18Zr1xJrnrWr4xtw4Uuayagw13XF13tw1ktw1FqF9akrW7uF47
 trZIqFWUZFyvvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jt6p9UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hmE1Gsf7pmJ1wAA36
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SR-IOV VFs, mailbox interrupt handlers schedule
virt->req_bad_pages_work and virt->handle_bad_pages_work onto the global
system workqueue. In particular, handle_bad_pages_work invokes
amdgpu_virt_fini_data_exchange() and amdgpu_virt_init_data_exchange(),
which reads and updates virt->virt_eh_data and schedules
virt->vf2pf_work, while req_bad_pages_work invokes
amdgpu_virt_fini_data_exchange() and amdgpu_virt_request_bad_pages().

During teardown, amdgpu_device_ip_fini() calls
amdgpu_virt_release_ras_err_handler_data() to free virt->virt_eh_data
without canceling either work item first, allowing a concurrently running
handle_bad_pages_work item to dereference freed virt_eh_data or re-arm
vf2pf_work after amdgpu_device_fini_hw() already ran
amdgpu_virt_fini_data_exchange().

Cancel both bad-page work items and drain virt->vf2pf_work synchronously
before clearing ras_init_done and reading virt->virt_eh_data so an
in-flight handle_bad_pages_work cannot allocate a replacement
virt_eh_data while teardown is waiting.

Compile-tested only on x86_64.

Fixes: 5da3d8820dd3 ("drm/amdgpu: Implement Runtime Bad Page query for VFs")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Note for stable backports prior to d2fa0ec6e0ae ("drm/amdgpu: refactor bad_page_work for corner case handling"):
  cancel virt->bad_pages_work instead of req_bad_pages_work and handle_bad_pages_work.
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 21a935d9d32d..100e9303287a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -436,9 +436,19 @@ static void amdgpu_virt_ras_release_bp(struct amdgpu_device *adev)
 void amdgpu_virt_release_ras_err_handler_data(struct amdgpu_device *adev)
 {
 	struct amdgpu_virt *virt = &adev->virt;
-	struct amdgpu_virt_ras_err_handler_data *data = virt->virt_eh_data;
+	struct amdgpu_virt_ras_err_handler_data *data;
+
+	if (virt->req_bad_pages_work.func)
+		cancel_work_sync(&virt->req_bad_pages_work);
+	if (virt->handle_bad_pages_work.func)
+		cancel_work_sync(&virt->handle_bad_pages_work);
+	if (virt->vf2pf_work.work.func) {
+		cancel_delayed_work_sync(&virt->vf2pf_work);
+		virt->vf2pf_update_interval_ms = 0;
+	}
 
 	virt->ras_init_done = false;
+	data = virt->virt_eh_data;
 
 	if (!data)
 		return;
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

