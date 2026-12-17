Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0F4606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fM8nqp11
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B00481134EA;
	Fri, 18 Dec 2026 09:09:28 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9D0F10E528
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:16:18 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8f0d314463aso26173b3a.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797516978; x=1798121778; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Go06VdsOTvjDLHJ4A2eBhpMFjHG748XYIHk+eUhivuM=;
 b=fM8nqp11AAFugHUIVuF0drca6077iv9yMljplDtkoj4W6qSm5XaSB/uRzSJ9Ra175k
 3HnhPEOTUI2hrrUNK0IlPCqUpQxQAUKAgSDD0PfHjGIKtStZ8SabfPu48P4xiIHjUTWb
 Y6a51rQbLJcqRkKCr/FgLmrTwqgqlOvFQ9BvV00tpgAgpqr9g5LS6tonT+C9kmEKo8gv
 juayhRoBD41xuxHUb3aAIHzdYKQWeUvbwjccuG2I8M9dFWgG+L0JxnCIdTrAcx3iawhM
 scEt14K3Pzkfcjt+x/CpHmd7Ja24a5wl5Q3D6D5p0eNr1buQhTuOkUZgU98bMjUXyMXe
 DD5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516978; x=1798121778;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Go06VdsOTvjDLHJ4A2eBhpMFjHG748XYIHk+eUhivuM=;
 b=AnJsaVaHkFyGgN4fS8wc4mB0Ql3Il7QqdKuKrAek1fmmiPOGX7YH0fNkGPxIhITCUJ
 LRDZg66NPDNYyMmEVugxENnh/TxWj3YAZJb4DAhoCMPpQyHRWWVNaB+C8svrVm39As8C
 xc/hi2m7YcsQom1jw3xWeIhMQBXVBnY67/X31gBifIXBIn7en1bWcB4NQTVVWMCXYWq/
 g2vTvUi3e/iuS1KU2xK/x8fnqPcdQ+zW7CU3IPcy5mi2m3EFIpc/BCU4hK8DAzYmBl6W
 YutfULURGcu+QbPFaceaJaYjyt1rAsdKBteoU9HNKKmUf8oDavxYrlwdKpbgrfSQNX1D
 cxKQ==
X-Gm-Message-State: AB4q+uFZj6BgkHoHdYrjgyjAI/HxZ/3Cn1bEUEScJI11gYTXmJmrpPc/
 88f4rE4j2yDJo3rqGWZcXLJ3Tflco4TWPVWydBFDbzH0wXi4I8QMSuTf
X-Gm-Gg: AZFdTZdKiOqsKZs7v5QxnNUkBuCWVnOKIeRZQ7DW0qMHD8iBPbsGk9o4jNipQCYmeL4
 6b8Pawv9DQ9SqTx+BShUzFasL5XBnwvZvLM3D0Zi3S4KnQwowQx3o9Zwyjq1RAaqLx3abLa2Rb0
 gaN1ss9zVqZUTvmm1axNFYGGX5/yu1wVRDp4Uq5jk9Zjw452eixZex7K3KVzTI7XmxvKW3rAoFT
 KNJ1eEXoH6IFmpJuVygCM9qobVj9hTUVtSKKNftfXZSKr4ByCaXRhIw4nxg4fFSUGQHhXH/IkFs
 36d0y/LhA0fqexOJjB7dZSXcYGk+ghpZjaH5DK2XXoFSmDLtChQ/ZOHuMPYVgk+ln6SUMCj/+kl
 UhnoSNTwU0pw8IgUIbiC5XnqEEqOrmK845uJzFIP3zhCYdoUaNOmqymPoy1Q2VUIEt1+RWTnyoI
 UMf6gJoTxs/DsT/GgFgt+kDAEIok1EpJu1XX/0v+C3AhiNOaY6mDDSrz7fg2AC7VthnBw144+u6
 BY5bplobdAxb9vlz6hW6x5NPs2sP+4GJvdR7BfDWYJeAsGC2hJ3H9sxYUxO9zZkE9XkJ7CZMD32
 03TTboQSniVNNQu/12jBhaX9nCvHP1EptZ7OQllY/AgwEZ8=
X-Received: by 2002:aa7:8d8c:0:b0:8e0:75d3:12b5 with SMTP id
 d2e1a72fcca58-8f20dbe74famr2124666b3a.1.1797516978339; 
 Thu, 17 Dec 2026 06:16:18 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a597247sm8356042b3a.45.2026.12.17.06.16.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:16:18 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: fix RCU update in amdgpu_evf_mgr_rearm()
Date: Thu, 17 Dec 2026 22:15:58 +0800
Message-ID: <20261217141613.806602-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

evf_mgr->ev_fence is an __rcu pointer read concurrently via
dma_fence_get_rcu_safe() in amdgpu_evf_mgr_get_fence().

In amdgpu_evf_mgr_rearm(), dma_fence_put() is called on the old fence
before evf_mgr->ev_fence is updated, and the pointer is assigned directly
without rcu_assign_pointer(). Concurrent readers can therefore observe a
zero-refcount fence still published in evf_mgr->ev_fence or observe the
new fence pointer before its initialization is visible.

Use rcu_replace_pointer() to publish the new eviction fence before
dropping the reference to the old one.

Fixes: 2cd7284ba54b ("drm/amdgpu: completely rework eviction fence handling v2")
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Notes:
- Split out from the earlier userq v2 series as requested by Christian König.
- Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.o (x86_64, W=1) with 0 warnings.

 drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
index f8652fd05..fd298fc22 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
@@ -123,6 +123,7 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
 			 struct drm_exec *exec)
 {
 	struct amdgpu_eviction_fence *ev_fence;
+	struct dma_fence *old;
 	struct drm_gem_object *obj;
 
 	/* Create and initialize a new eviction fence */
@@ -138,8 +139,8 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
 			 atomic_inc_return(&evf_mgr->ev_fence_seq));
 
 	/* Remember it for newly added BOs */
-	dma_fence_put(evf_mgr->ev_fence);
-	evf_mgr->ev_fence = &ev_fence->base;
+	old = rcu_replace_pointer(evf_mgr->ev_fence, &ev_fence->base, true);
+	dma_fence_put(old);
 
 	/* And add it to all existing BOs */
 	drm_exec_for_each_locked_object(exec, obj) {
-- 
2.56.1

