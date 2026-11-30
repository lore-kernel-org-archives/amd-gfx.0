Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F02606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RaHNf4ta
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4EFF10F033;
	Mon, 30 Nov 2026 13:44:17 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8597410ED60
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 02:11:43 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-5365f9a04c5so93566211cf.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 18:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796004702; x=1796609502; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j8LLFMdO1R0hBVm8eq1iuMaXbdC3okU0H27ICcABGqc=;
 b=RaHNf4taquwVYzBaGRRtRMcMPxf2Qqs57/mSAZumOGEuoZE+ZJikBu2l9EnC0MrzrH
 CwlPmeKS5gLpH/mnczQr2FnW5W3ztXg9brZnyj+58THfc2vkF7dD226LPvsn3rGsiA1V
 qEnV4iA17hdai/ZxEXVVc2waLmqs4DdZ3hTLVI+goAv8zCKuLjCK5ZDt1A6rcR5vlkve
 nYGkDH8UP8sSQUasyY1QhuqgTx4fv190H6NKAHkoE6uImH6u4XItpylslvQ85jN5zyw+
 +gXJbFvglmY32yoD78C7llSOqniwb4CUBa/b1Kknj5kKRIcbVlgYV+uX7+SRAoHhcySR
 IgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796004702; x=1796609502;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j8LLFMdO1R0hBVm8eq1iuMaXbdC3okU0H27ICcABGqc=;
 b=LG5E+sGEzS90YHA7pXi5JmTBUNa+5RKhcyDwUsPToFAfdn9C/UonFjK2+zfFEUDA78
 2ssuYJRPTgNsLObW8uwVANyn8oCh/WAUC/JYNHaxGuIciUUryNaTEu1vwF9l1XA6nuiZ
 lahhDwCylkMrYb7GyOnYK6AejCEbd5pRFaY1muBUEEpb2WppzDMPHT7qtoHuGsiHviIK
 B7owOpkdllbLtP2sWRlMlIVWV8ohfchjjEzqdAGWAlL4q+GV4+OIGLakEzenihWVc9wZ
 JjgKJIniAUdP40vXxAEoh+MYY0WgB1bkI41x2OV3VUfcH+mLixoJND6M5wHYF+7AqI45
 461g==
X-Gm-Message-State: APuU4Z8ipqwynBYjTr5SWRilJpZSjlYZPk/BY4RGqEC1bHDplRO4+REz
 myeLx4cj/jnQ/qWxDxadkFwiV5uUx4XQtpf60sPjPedL/soR8Gz8gsXOmZjLvJLW
X-Gm-Gg: AZFdTZfNMIQ+XCo2tOSxN4pjwM0HEYMFtjtZJiG0TybS2nQIB9rD1KBbhE4hCdP723i
 lOzObW6WU5z6R0VxSiD6Wkmv2w1QgruBKiRK79YU95KjH8r8Cj4cuOLN0I4yXaG5Pnlcc9lFYeE
 VCZxwT3EXSw847aogJCUHZm9QVT2YRwlH9XXj9wsy8i2qoxt4f/hv1fQDo7TQpaRC9Kel+pg/Ij
 v0WzuHBCgo5HjX8S7MCT0IpOc9eYdJzovzKfOhtdGN8bp3wBsFNMKYKO3ePDcNpAtzlWHLlF4Im
 FMOg6WWpzgNsMKmDGklsQZLl9W8LCRn9QaBfXxadG+Ofdtxz2KArfJHP1+gNlGYT7kLvup/2e5K
 r2T+XPAh1Y4mhrXVz3KAjBmbb4o1924RQ2TmUyjnn7Ai4InnzPj/Do2aygJGKebti7EBE18tTpC
 8U1OWADF9sq4tH9ajTMl5inRRngJef2C+RAvZXhmBO3YQfJKZric0sFj7B0ixtjl0/mwPXd03QF
 s4N12LYuoIVkelOXxdPd9I5bvsx5v2S5jZSQRKVFL56Z62d+aznvEE/WuB/F9nKAJ3sNqwhS4PE
 iMKULryNGSz9/x7gRQ1MUkUeGcdJKexgUGsbl3k4We7mZ8CoXqVIwp7RqZ602dv1BIMIJ8vEHlE
 mIlTVfDOOA34C5ClXhmB5cg==
X-Received: by 2002:a05:622a:4d8a:b0:55d:2c55:f8ce with SMTP id
 d75a77b69052e-55d76a1efd1mr577885591cf.23.1796004702409; 
 Sun, 29 Nov 2026 18:11:42 -0800 (PST)
Received: from fishtank.localdomain ([72.225.129.243])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d784517casm268013251cf.3.2026.11.29.18.11.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:11:42 -0800 (PST)
From: Alex Malyshev <lex.malyshev@gmail.com>
To: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Alex Malyshev <lex.malyshev@gmail.com>
Subject: [PATCH 1/3] drm/amdgpu/mes11: don't poll for a free ring slot with
 interrupts disabled
Date: Sun, 29 Nov 2026 21:11:20 -0500
Message-ID: <20261130021122.63050-2-lex.malyshev@gmail.com>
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

mes_v11_0_submit_pkt_and_poll_completion() takes mes->ring_lock with
spin_lock_irqsave() and then busy-waits in amdgpu_fence_wait_polling()
for the submission num_fences_mask entries back to signal. When MES stops
responding its fences never signal, so once 15 submissions are
outstanding (the MES ring uses 8 hw submissions, so num_fences_mask is
15), every following submission spins for the full 2.1 second timeout
with the lock held and local interrupts disabled, then fails with
"MES ring buffer is full.".

This is easy to hit after a GPU hang, because recovery and teardown keep
issuing MES packets (legacy queue unmaps, TLB invalidations through
WAIT_REG_MEM) that each time out. On a Navi 31 system, teardown after a
failed device init logged 15 "MES failed to respond to msg=MISC
(WAIT_REG_MEM)" followed by 47 "MES ring buffer is full." messages about
2.1 s apart: roughly 100 s of CPUs spinning with interrupts off.

Wait for a free slot before taking the lock, then check under the lock
that no other submitter took it (this function is the only producer on
the MES ring) and retry with the remaining timeout if one did. The
overall timeout is unchanged, and the wait still busy-polls, so it stays
usable from atomic context. sync_seq is now only advanced once the
packet is actually going to be written, so a timed-out submission no
longer consumes a sequence number.

Fixes: 34e087e8920e ("drm/amdgpu/mes: fix mes ring buffer overflow")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Alex Malyshev <lex.malyshev@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c | 45 ++++++++++++++++++--------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
index 7d8a56859fce..af17eb13510a 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
@@ -192,9 +192,10 @@ static int mes_v11_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	struct MES_API_STATUS *api_status;
 	union MESAPI__MISC *x_pkt = pkt;
 	const char *op_str, *misc_op_str;
+	signed long slot_timeout;
 	unsigned long flags;
 	u64 status_gpu_addr;
-	u32 seq, status_offset;
+	u32 seq, wait_seq, status_offset;
 	u64 *status_ptr;
 	signed long r;
 	int ret;
@@ -217,19 +218,39 @@ static int mes_v11_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	status_ptr = (u64 *)&adev->wb.wb[status_offset];
 	*status_ptr = 0;
 
-	spin_lock_irqsave(&mes->ring_lock[0], flags);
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
+				"MES ring has no free fence slot, MES may be hung\n");
+			r = -ETIMEDOUT;
+			goto error_wb_free;
+		}
+
+		spin_lock_irqsave(&mes->ring_lock[0], flags);
+		if (ring->fence_drv.sync_seq + 1 == seq)
+			break;
+		spin_unlock_irqrestore(&mes->ring_lock[0], flags);
+	}
+
 	r = amdgpu_ring_alloc(ring, (size + sizeof(mes_status_pkt)) / 4);
 	if (r)
 		goto error_unlock_free;
 
-	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
-	if (r < 1) {
-		r = -ETIMEDOUT;
-		goto error_undo;
-	}
+	ring->fence_drv.sync_seq = seq;
 
 	api_status = (struct MES_API_STATUS *)((char *)pkt + api_status_off);
 	api_status->api_completion_fence_addr = status_gpu_addr;
@@ -289,10 +310,6 @@ static int mes_v11_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	amdgpu_wb_free(adev, status_offset);
 	return 0;
 
-error_undo:
-	dev_err(adev->dev, "MES ring buffer is full.\n");
-	amdgpu_ring_undo(ring);
-
 error_unlock_free:
 	spin_unlock_irqrestore(&mes->ring_lock[0], flags);
 
-- 
2.56.1

