Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AC7606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jQxIJblP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C09E310EC30;
	Sat,  2 Jan 2027 10:51:37 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11EAD10E101;
 Sat,  2 Jan 2027 08:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=45
 gOl+zbOvySIChk+uzCWpK4gyyZf99ZQae3hzE5bcc=; b=jQxIJblP89ap///acO
 iEPHUHzchvP6EXEuqnf/icOn2P5QQFAgVpEqV61+/qL3K6NEFTHs89A/3toCzUpe
 r4kDKGicOKYh8Wi9NVnfdbq+6rQ+z641zuK+ZL0mVfkvlOdGY3MX/GDt/6cikcd3
 RC5sM+1Vo1H4+3CM9AjAo9YaQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3d5OTuzhrPRiPUA--.50583S2; 
 Sat, 02 Jan 2027 16:55:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com,
 simona@ffwll.ch, cesun102@amd.com, Hawking.Zhang@amd.com
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: fix err_addr leak in amdgpu_umc_handle_bad_pages()
Date: Sat,  2 Jan 2027 16:55:46 +0800
Message-ID: <20270102085546.3263481-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3d5OTuzhrPRiPUA--.50583S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrWfZrWktrWkGFW7CrWUCFg_yoW8Kw15pr
 WfJ39rtryUZr1xZryDAF1ruasFv39xZFy3Kr4UZ34a93W5Xr95Xw4jkw129F9FkrW8AwsI
 vrWDX398WF4q9w7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUIDcUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RT8TWs4u5SijwAA3Z
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:36 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_umc_handle_bad_pages() allocates err_data->err_addr before
acquiring con->page_retirement_lock. When query_ras_error_address or
ecc_info_query_ras_error_address is non-NULL and
max_ras_err_cnt_per_query is non-zero, the branch inside the lock
overwrites err_data->err_addr with a fresh allocation without freeing
the first buffer, leaking one eeprom_table_record array per query.

Remove the redundant allocation before the lock. All callers
(amdgpu_umc_pasid_poison_handler() and amdgpu_ras_interrupt_umc_handler()
via amdgpu_umc_process_ras_data_cb() and amdgpu_umc_do_page_retirement())
initialize err_data with amdgpu_ras_error_data_init(), so
err_data->err_addr starts as NULL. None of the query_ras_error_count or
ecc_info_query_ras_error_count callbacks touch err_data->err_addr, so
the trailing kfree(err_data->err_addr) remains safe when neither
address-query branch runs.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 33f0bfcf1683 ("drm/amdgpu: retire legacy PMFW bad page loading in page")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
index 31267be2bc7e..1ead8312e473 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
@@ -104,19 +104,6 @@ void amdgpu_umc_handle_bad_pages(struct amdgpu_device *adev,
 
 	amdgpu_ras_get_error_query_mode(adev, &error_query_mode);
 
-	err_data->err_addr =
-		kzalloc_objs(struct eeprom_table_record,
-			     adev->umc.max_ras_err_cnt_per_query);
-
-	/* still call query_ras_error_address to clear error status
-	 * even NOMEM error is encountered
-	 */
-	if (!err_data->err_addr)
-		dev_warn(adev->dev,
-			"Failed to alloc memory for umc error address record!\n");
-	else
-		err_data->err_addr_len = adev->umc.max_ras_err_cnt_per_query;
-
 	mutex_lock(&con->page_retirement_lock);
 	ret = amdgpu_dpm_get_ecc_info(adev, (void *)&(con->umc_ecc));
 	if (ret == -EOPNOTSUPP &&

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

