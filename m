Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F4C606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I43ZsZxC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD6D510F00B;
	Mon, 30 Nov 2026 13:44:17 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50AC510ED61
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 02:11:44 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-5365f9a04c5so93566271cf.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 29 Nov 2026 18:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796004703; x=1796609503; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gRZSxvWQ4GaihaV05ZTY7Jia2cpw8ne4fMB1/BmvKDs=;
 b=I43ZsZxCZBxguavkIjNQtvj4JmkKYh08blbyfYTQDnUgBrm0CoBGq8KRlVxJdVYaGm
 Nn717qoyfdIeDum72C+Db/XII2Tyh2smzLHji0yZkEXTOWSIkT426EQyHwCXKGECyT/3
 7fa8RRa5qwJTrvSqnz9iOJiku1Ulrhef1qY/XB0OPXs1pqIsKF7uWy53AUQuT7iHPU33
 dAJHkTOw1SyGvI+P6GKBDb8YhC5rfdqxCsVzfJ7gQjRnOiCw+92kfFKcUDPqBqUi6Maa
 4w2UIK8tiyLAMZJk+VDMdICuxZWUdsPMv6Dd5KoCVZSwt/X/XiAJkJmevrMSrTc0nfxe
 vuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796004703; x=1796609503;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gRZSxvWQ4GaihaV05ZTY7Jia2cpw8ne4fMB1/BmvKDs=;
 b=G6smlcH+iIAcfvOBo0f3D5OYwY+2IGVg202DRpPR/1FxcsPryBlNZMPWmB+eroGqAX
 dcvlOsyli7m2ha4l0nIvtwxl7XrnzNKoJjC0bAL/Lmy0nrp8Sgdoc/TMFOs844488N2s
 9Ea0hms/485zVp50vRWsdgcjhRtr2iG9ETj0n1HSyZ/VmrsVIpJwSHaZmtWh+UM0SOjL
 2+F+mwQunDZo7NMn47v8sVoBLTCiV5PAO5hI//WckLYov5QARKjYbB+Z3JeowV9CYD1M
 mJe1amI4czpo9/Z5JhQVOfbQ8sOiL4Ew/L9quaQ0hSt63AK0BPG9kMLPlooyYtNyI9TZ
 plzA==
X-Gm-Message-State: APuU4Z+sK2VjDIn2BF0yZPHtY3TitVxqlLP8v/042Uehf/OLGTRpDpHR
 yqle5xsepGD5xQGZexjA7/6sGiopepxls72OkYP4kd9xEM4FynM0u52R/KRPei0Z
X-Gm-Gg: AZFdTZf1DrBxCJA9TqcRXPhhaw4CQ6USaG0YF3IPf//Iz12as2OTpK5E4ySmGGT5oxN
 sjEPfw+oiPfD3SPsH2XG1x+BGf5/3gJT20NME6tb4yAQPE1GieH4SbJDQ2msN9t6E/pHChEZFR9
 ZN5eKm5TaBlbu05sYg6DPu7tHIfoGfQAm73bm4Zl6ufWJ/UdwtSuSZ3+3rxaHTKsiG6Bu4g87OJ
 eCFJsLb2EkdumSzSvUSgp7PC+w6gfBkFquEhXn25InMq9FlMxF9WtwXTRf3TlQahF1WybJ3HOg4
 4vt2wU21wW0IhEtaRhKSFQnU47SK5O/MCiH76LsV3hVuvh3t0pKPW37axY+c7NgQYsVAvb+Yw8p
 FZ0ng6D1f2IJDci4ZWChkZ7wX+lrQHTdXhIyDrCQWZ22aVMEauBKdx097NZo3U0BlYr0+IP7NLG
 ffHIpWSFwpRq7+KTQTCa0BzWpkXSH5+CZY1l9TaUgdSboIsYq7bx/oW0tkw0nqw3IHPXWnb/XQV
 Y+Wrob/W0N+I0duxXCBCHyea4x92DIXZ/Da71p5cAJIWy540XMP0oZMxTBJQYUzfSOSBkVpz9dR
 7b9g6cSIq6HwSGr4h92osKpd7Cz2/pXHD4l4J8z6nipw4P+aB/I9lMaVf7nuhH0Q0XrAHeQiSsC
 l
X-Received: by 2002:a05:622a:888a:b0:55d:2e32:fea0 with SMTP id
 d75a77b69052e-55d76ad4b05mr633481781cf.67.1796004703300; 
 Sun, 29 Nov 2026 18:11:43 -0800 (PST)
Received: from fishtank.localdomain ([72.225.129.243])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d784517casm268013251cf.3.2026.11.29.18.11.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:11:42 -0800 (PST)
From: Alex Malyshev <lex.malyshev@gmail.com>
To: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Alex Malyshev <lex.malyshev@gmail.com>
Subject: [PATCH 2/3] drm/amdgpu/mes12: don't poll for a free ring slot with
 interrupts disabled
Date: Sun, 29 Nov 2026 21:11:21 -0500
Message-ID: <20261130021122.63050-3-lex.malyshev@gmail.com>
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

mes_v12_0_submit_pkt_and_poll_completion() has the same problem as the
MES v11 version: it takes the per-pipe ring_lock with spin_lock_irqsave()
and then busy-waits in amdgpu_fence_wait_polling() for a free fence
slot. Once MES stops responding and 15 submissions are outstanding on a
pipe, every following submission spins for the full 2.1 second timeout
with the lock held and local interrupts disabled before failing with
"MES ring buffer is full.".

Apply the same fix: wait for a free slot before taking the lock, check
under the lock that no other submitter took it (this function is the
only producer on each MES ring), and retry with the remaining timeout if
one did. The overall timeout is unchanged, the wait still busy-polls so
it stays usable from atomic context, and sync_seq is only advanced once
the packet is actually going to be written.

Fixes: 34e087e8920e ("drm/amdgpu/mes: fix mes ring buffer overflow")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Alex Malyshev <lex.malyshev@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 46 ++++++++++++++++++--------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 988e05823d2d..69e6157457ff 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -161,9 +161,10 @@ static int mes_v12_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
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
@@ -186,19 +187,40 @@ static int mes_v12_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	status_ptr = (u64 *)&adev->wb.wb[status_offset];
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
+				"MES(%d) ring has no free fence slot, MES may be hung\n",
+				pipe);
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
-	if (r < 1) {
-		r = -ETIMEDOUT;
-		goto error_undo;
-	}
+	ring->fence_drv.sync_seq = seq;
 
 	api_status = (struct MES_API_STATUS *)((char *)pkt + api_status_off);
 	api_status->api_completion_fence_addr = status_gpu_addr;
@@ -267,10 +289,6 @@ static int mes_v12_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 	amdgpu_wb_free(adev, status_offset);
 	return 0;
 
-error_undo:
-	dev_err(adev->dev, "MES ring buffer is full.\n");
-	amdgpu_ring_undo(ring);
-
 error_unlock_free:
 	spin_unlock_irqrestore(ring_lock, flags);
 
-- 
2.56.1

