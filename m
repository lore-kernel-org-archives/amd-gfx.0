Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1419A606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNFrv2RR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90F6410EB2B;
	Mon,  7 Dec 2026 04:12:06 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BDFD10E815
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 10:21:30 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38699cf08dfso3500461eec.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 02:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796552489; x=1797157289; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AfTva0BWATQ9LBe7yJyAZHPohKTsqjsMdNJcs8E5x90=;
 b=lNFrv2RR5Ci+BmmqEtjOaQRtEUkU+Tiu0lBHu7lLQ902PH1IOfOPa09m+GCUDXPFUf
 7wAIqd/TSZLooSD1rU6shS0GVpec78Cmlpa+sKW+eA8D3fD0/1r8Wr9QwfHn9IoWw7oO
 8tubcwe1JUz8dOcYCFgLN+FFlQ0eJ4B3EKTOsdOCj6hXsYN2DuXoKOzZir5d8i1JvQ52
 /C78+rwNVP9WSI0VaMq+5gajEm0zLxChkHMonRQm3NogsAfvbr3Ex5oR8SAZ5VJl4hSA
 4oEY0jsNyr6U5YbmQ3V3JRNfl+4ssOHb3hJGx5Gu8X3E71LLhcfvuNg3EzrzVOL21N0c
 uDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796552489; x=1797157289;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AfTva0BWATQ9LBe7yJyAZHPohKTsqjsMdNJcs8E5x90=;
 b=k0EZ4P7cOr8gVuDEY+Vox9Qt/z/xNiGi7bHNe5IuTQUzi8UPcpvDmIgS5L6OayUIjb
 d8eifhFUI1L2lVUZgb6jJ7eIxCsCFPYxlp9zeWl4I0bvkBg5N377oWf0+AKbXTl40ddf
 wB9HO6w1yC/HoHbAsVtFR/NF3h32oUPzjvBNDOWGT1Z47P8VDMjwkiWpZMH8llvwaMNA
 GYUFeoZpA7E8CYUCkAi92GqoTW0bgyNpXaqtYCzorO7c8ZEoUv1bL+opBt71e1vjH44I
 vKHMKvJ66MEtgiwZ7P4wYlvvYi7ESVHF3dEdIXus1mRhzapRSPan+bXANFJTJ79f/CZ4
 Lscg==
X-Gm-Message-State: AB4q+uGiQcIFFq2LAhkIrBOKhvDgAPfnvh+/eAzxlXVf4SjT6ixkTipM
 0LfXaUS99caSw5SGWahvqQu40iPc1ZWtD/+Shpkx1a5xZz/XHkEiGMnnbFZ98w57Ug==
X-Gm-Gg: AZFdTZdH2DXTryqCl5K9OkW/F1eh1FTzUQOh4ajRil/I1dR5YETJEPZn2DgjpVJVVcx
 Uaqe9q5ZlbBzT9dT69sAKGqHI6w83bAFydQjxxKotEDkpLBOSaJtRzor4andeg1paVpXxhao+1s
 6bLDEeZ1A85CYk6zi30TSEDOSMnT6uncMBcG2A8Mro/moVxJ1pykld/05Wu5ISGOwwpsJBewzxW
 QsH0FaDRz5OlzGZl95kaP8zfRBroW7xRX2XoQCTpHl0pZ9+blmKuN43ITVCt0HYHqrFx2NKSEJd
 HpzeEm6daljhOgV/QV2pUUK55d8JxEIFrGwPnzSs34Q7AWcD8zQe7hiejkkAxukpDvLH72pKxDr
 2BeqlJnU3LQ2BStGfXWhB41tdeijfEykwNlcbE9NkHVFWFI0I35xpc8EzQPZrzwrzqo2E2oThTb
 eZhJptK8S5B7OuZ/YwEQMu6rGTxXinuspP4TsdpzIcLcHfo3hYWDdJn5sczYJ0Ft/Adpl0kHh24
 MTihUq17ArmmxOOne7tWzbVykeLo1kEnkJmAKVVYK2uNc2ZSHGBXHcaQuz3seumKfMhG0bTurep
 d9MQYAPyjy9Z4aEkrYe4RhJwdW/WwTINElfIDVdRwhktpywO3w==
X-Received: by 2002:a05:7301:7d0e:b0:386:b0f2:fb1a with SMTP id
 5a478bee46e88-3875211c05fmr6790703eec.18.1796552489264; 
 Sun, 06 Dec 2026 02:21:29 -0800 (PST)
Received: from DESKTOP-6A237H8.localdomain ([106.219.180.164])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bcc82sm32452355eec.14.2026.12.06.02.21.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:21:28 -0800 (PST)
From: Harsh Parmar <kaii02ctf@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: christian.koenig@amd.com, alexander.deucher@amd.com,
 gregkh@linuxfoundation.org, security@kernel.org,
 Harsh Parmar <kaii02ctf@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: use disable_delayed_work_sync() for
 hang_detect_work teardown
Date: Sun,  6 Dec 2026 15:51:21 +0530
Message-ID: <20261206102121.403566-1-kaii02ctf@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_userq_destroy() cancels hang_detect_work before detaching the
queue's doorbell from the IRQ-visible xarray.  A fence completion IRQ
firing in this window can find the queue via xa_load() and call
amdgpu_userq_start_hang_detect_work(), which re-queues the work via
queue_delayed_work().

The race window spans mutex_lock() (contention-dependent) and
amdgpu_userq_wait_for_last_fence() (blocks on DMA fence, potentially
seconds).  After kfree() the re-queued work fires and dereferences freed
memory.

Replace cancel_delayed_work_sync() with disable_delayed_work_sync()
which atomically prevents any future queueing, closing the window
without reordering teardown.

Fixes: 38f4fe785b5d ("drm/amdgpu: cancel hang_detect_work before taking userq_mutex")
Cc: stable@vger.kernel.org
Signed-off-by: Harsh Parmar <kaii02ctf@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -556,9 +556,10 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_qu

 	cancel_delayed_work_sync(&uq_mgr->resume_work);
-	/* Cancel before taking userq_mutex: cancel_delayed_work_sync() waits
-	 * for any running instance, which itself takes userq_mutex.
+	/* Disable before taking userq_mutex: disable_delayed_work_sync() waits
+	 * for any running instance, which itself takes userq_mutex, and
+	 * atomically prevents the IRQ handler from re-queueing the work.
 	 */
-	cancel_delayed_work_sync(&queue->hang_detect_work);
+	disable_delayed_work_sync(&queue->hang_detect_work);

 	mutex_lock(&uq_mgr->userq_mutex);
 	amdgpu_userq_wait_for_last_fence(queue);
--
2.47.0
