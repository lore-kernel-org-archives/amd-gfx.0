Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2822606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWMVu+Dd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6822910F04F;
	Mon, 30 Nov 2026 13:44:29 +0000 (UTC)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com
 [209.85.160.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D892510ED62
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 02:11:45 +0000 (UTC)
Received: by mail-qt1-f169.google.com with SMTP id
 d75a77b69052e-55d846e884eso62770561cf.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 18:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796004705; x=1796609505; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ntaOTzxIDiIp39jIi6HrBjSXw2h1laaQWAeVdrdSwjk=;
 b=NWMVu+DdZILcNPzGwais+R/qbDm0Wdk/lc7oYzi0D09bY9PiZ98ordPQZbEMsqy5d2
 VKOB++7HZGIVZiAmmSmZFU8QXkh6WONmLWZT0xZtbvzZ9ZaCNJ1Q2ufZiBBVYzJUTMq6
 XBK+kMT6MLbJLh/44IU3ukb9XuHz9REZDm6EQDE9szTdlybgsVy8ejvVcxAH1SyTzyhq
 lornobolDD1Ay2gLtemg8a0vK9eO450ipDQgF8IYsVuopgdRs/TAZq2W7w1bZp62X6h5
 jnFY48Q19nboWAX+C7s8qwggxqCnjw9yUEqiDULbMJJhYbuDdV9JwlBXAy8sYsVD95qP
 500A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796004705; x=1796609505;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ntaOTzxIDiIp39jIi6HrBjSXw2h1laaQWAeVdrdSwjk=;
 b=cdqUjVovzvFDPQz50uTF9C3NFqqoQwn0N/Ei3jJx4oT3EjqLeCUUCMxy0Oqr+nJomJ
 NtWtFs7H/79YiLu6mvMtgQoO4zakOqDeNaPjlxbfxN2aqDydd1ipt6AjZ/4WnHnPPHTs
 8JwSpNBkPuWNApJHNBJf3qKO1P1mRmoMe2neFCq7SvqNbGJ9H+TU0BVbOXwKLV0DEUdh
 dNQIRVovbHqSYIWHW/y88vSKaG9RmbNei5X3wunSqBNG1UWlBRGMwnjfx0kgye5lafHS
 tZfE1NuWHtHP0addQvpyoYgmu/WMhVlKcnB5F/+XxJoADSahkFqWdfkGAqDis2OlIPiZ
 WOCQ==
X-Gm-Message-State: APuU4Z/+/PUyU9mz9ndNBXZsp4wgxxk2VV4cdOcGBAMuZKmgG2BtZCMk
 MhXHUoJle55Na9xHpUOKVXgUEGXLI54gHhQwfDUE+Mhrh0wAiG+0ggmepUKAQZft
X-Gm-Gg: AZFdTZcxvMSWza9DPw2gy5e5YbFofPJ2J04IJ4Sb+IzbAXcCPQJKqWRFUPMIuWMnvRK
 Ukhl0cPXAqbB/R6GfyGLywvRdXdEiJQMcEMuJ/48NYuovKCyOPRzg/Fk/bV58Yp9ORqF+BUsIUO
 AWNo6TzwfoevguXsP1BI9nSVKiXHxPUzSONK7Lfx9G3JxV2sWdxsaSOAyTtXxJ2aThTuF/YYCf8
 FLJXy3bbPIqQtwpcKiu7lACZj61UBfgye4cQjc5V9fIrkkGmFHCRkmK6c2fhYCCS9IN+ZHcG12+
 TtMKu0eIPstzrZdKZVKg369aczZQQurDUD4sc5GOojeEDooqis6PlpFbD9CEXDNuaNLfUmoUGeB
 zH3qAhbO3KdI0kE7eKdfLsAqT6dxbIi+uuzvaugpdkZm5+8Iflv+AQRusnn06G2Fa3VZ4sPQCi2
 acTuWd4QxhFX9JxcSEhwfVabEBlluVqwfQLbE3LAbgXJtq5xCkA92IiCmMLkmhQjHaXDN/5T6hT
 vo1wIHctDon6WgQ8vF0bshHficOWuIyp6mPze8qRB7gXrGDtNlynRMaMg2SL6C/34CAbSTiak3A
 RRGvrrSl8SgH4fXK/1fHE8ThPXPfS52igOA/1zFA87rEWfnkC4JxB4JpNZQzlpPi4XuD+A0HlrK
 HTg==
X-Received: by 2002:a05:622a:5e08:b0:535:d4d8:eec2 with SMTP id
 d75a77b69052e-55d7693c653mr624120471cf.4.1796004704804; 
 Sun, 29 Nov 2026 18:11:44 -0800 (PST)
Received: from fishtank.localdomain ([72.225.129.243])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d784517casm268013251cf.3.2026.11.29.18.11.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:11:43 -0800 (PST)
From: Alex Malyshev <lex.malyshev@gmail.com>
To: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Alex Malyshev <lex.malyshev@gmail.com>
Subject: [PATCH 3/3] drm/amdgpu/mes_v12_1: don't poll for a free ring slot
 with interrupts disabled
Date: Sun, 29 Nov 2026 21:11:22 -0500
Message-ID: <20261130021122.63050-4-lex.malyshev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130021122.63050-1-lex.malyshev@gmail.com>
References: <20261130021122.63050-1-lex.malyshev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:44:16 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mes_v12_1_submit_pkt_and_poll_completion() takes the ring_lock for the
XCC/pipe with spin_lock_irqsave() and then busy-waits in
amdgpu_fence_wait_polling() for a free fence slot. Once MES stops
responding and 15 submissions are outstanding, every following
submission spins for the full 2.1 second timeout with the lock held and
local interrupts disabled.

On top of that, when this wait times out the function jumps to
error_undo with r still holding the 0 returned by
amdgpu_fence_wait_polling(), so it returns 0 and the caller treats a
packet that was never submitted as successfully completed. Commit
516c164fcb0d ("drm/amdgpu: Report MES ring wait timeouts.") fixed this
for MES v11 and v12.0 but did not touch v12.1.

Apply the same fix as for MES v11 and v12.0: wait for a free slot before
taking the lock, check under the lock that no other submitter took it
(this function is the only producer on each MES ring), and retry with
the remaining timeout if one did. A timeout now returns -ETIMEDOUT. The
overall timeout is unchanged, the wait still busy-polls so it stays
usable from atomic context, and sync_seq is only advanced once the
packet is actually going to be written.

Fixes: e220edf2d6fd ("drm/amdgpu/mes_v12_1: initial support for mes_v12_1")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Alex Malyshev <lex.malyshev@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 44 +++++++++++++++++++-------
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 84a3693db6ad..0f2583290990 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -166,9 +166,10 @@ static int mes_v12_1_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	struct MES_API_STATUS *api_status;
 	union MESAPI__MISC *x_pkt = pkt;
 	const char *op_str, *misc_op_str;
+	signed long slot_timeout;
 	unsigned long flags;
 	u64 status_gpu_addr;
-	u32 seq, status_offset;
+	u32 seq, wait_seq, status_offset;
 	u32 *status_ptr;
 	signed long r;
 	int ret;
@@ -191,17 +192,40 @@ static int mes_v12_1_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	status_ptr = &adev->wb.wb[status_offset];
 	*status_ptr = 0;
 
-	spin_lock_irqsave(ring_lock, flags);
+	/*
+	 * Wait for a free fence slot before taking ring_lock. If MES has
+	 * stopped responding, this wait runs to the full timeout; doing it
+	 * under spin_lock_irqsave() would keep local interrupts disabled
+	 * for that whole time. Only this function emits on the MES ring, so
+	 * if sync_seq is unchanged once the lock is held, the slot we waited
+	 * for is still free; otherwise another submitter got in first and
+	 * we wait again with whatever is left of the timeout.
+	 */
+	slot_timeout = timeout;
+	for (;;) {
+		seq = READ_ONCE(ring->fence_drv.sync_seq) + 1;
+		wait_seq = seq - ring->fence_drv.num_fences_mask;
+		slot_timeout = amdgpu_fence_wait_polling(ring, wait_seq,
+							 slot_timeout);
+		if (slot_timeout < 1) {
+			dev_err(adev->dev,
+				"MES(%d, %d) ring has no free fence slot, MES may be hung\n",
+				xcc_id, pipe);
+			r = -ETIMEDOUT;
+			goto error_wb_free;
+		}
+
+		spin_lock_irqsave(ring_lock, flags);
+		if (ring->fence_drv.sync_seq + 1 == seq)
+			break;
+		spin_unlock_irqrestore(ring_lock, flags);
+	}
+
 	r = amdgpu_ring_alloc(ring, (size + sizeof(mes_status_pkt)) / 4);
 	if (r)
 		goto error_unlock_free;
 
-	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
-	if (r < 1)
-		goto error_undo;
+	ring->fence_drv.sync_seq = seq;
 
 	api_status = (struct MES_API_STATUS *)((char *)pkt + api_status_off);
 	api_status->api_completion_fence_addr = status_gpu_addr;
@@ -261,10 +285,6 @@ static int mes_v12_1_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	amdgpu_wb_free(adev, status_offset);
 	return 0;
 
-error_undo:
-	dev_err(adev->dev, "MES(%d, %d) ring buffer is full.\n", xcc_id, pipe);
-	amdgpu_ring_undo(ring);
-
 error_unlock_free:
 	spin_unlock_irqrestore(ring_lock, flags);
 
-- 
2.56.1

