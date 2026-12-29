Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D98606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 12:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vL3C6i+B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5ABB10F5AE;
	Tue, 29 Dec 2026 12:42:46 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E8B010F5AE
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 12:42:39 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so57831655e9.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 04:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548157; x=1799152957; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
 b=vL3C6i+BaV1DoRCwaG2mTfQe1ZiRAocFxZgQJJtEMGGmVFKICI2ZBjVka9aHBl8h1A
 LhcBqsY/qcT5kF9259BGAUfnwEBav7VRETcnAIk8DKheoakC8rTYZeCUPeMBQqE6q+6A
 UvM2Qmzy0BLOHwf7CsLfQkdmUWIis5YpK1/L6brj43llz9Ka8qjxu4+T+wcZ7hmyYjgR
 lFvSoo2g/6GM82gT1e7bDTqF58mzXU6xGHj1lBznvUOv2yoykq4g6wmPrifJ23TFqBDO
 Lm72Z0lfxSwJch469OiPZLNrWB5nBYLWFJmUYdRs3FUka9kKWK6bKlue1QHCKTzeuItb
 Yygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548157; x=1799152957;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XI7TKpp9UXdgPpJBJixOPdbCYt4L8PHJtBUdux4IcQQ=;
 b=YTIj64bs5PWgg7D1LiepL/51rGFvgLQ65znkcfRpOxxgsfaQULd38K9cwmTE9yMYZG
 VbxMzBHUahcgiLb93TEl6IX/2VT2VzqGssYW5alwNmnmjDY2s0GDKNXwDZCz3fqBK4O/
 W3ZC4nXq2H1Nf8LM26BThOvpsf2J/ARV3wN2caGskWSfukwKlnhPmkvo8bejHUhqq6Qo
 /ndjyGiqIAtTstBCbFDPmF/dkFUHVpM2j4R6CDNUwyp6SpIXyRotK2zd3VlQe1obaHc9
 R/aHKfIwXGCXSZw2EyYMFt2Wg819drGvUgKuC+YfcQHfGJDGlzXohVAY9eL0S0c7e9sU
 2cAA==
X-Gm-Message-State: AB4q+uGnndq41XQiHKCHkB4+YliLQhat5y36MzSYv0SPQmLkakKl6dIS
 1Z0bX5sL/JCoin1kIPddQZnfGDgwmBTNCKpHD3mg63dXbzILrG5EyQpP
X-Gm-Gg: AZFdTZdMXPcvAF/CnkmI1c46BfcN4WyKdr44BeWPo1U/8ZPF3B5LZhZITSovjOdQGJM
 cMPdorVGCwQUjVnVqEjT+f39zAls+VOW80M7jJjhJYTXBotkdfb65Drh0BxzR7OcyxDDmAnKn/F
 8/f/pZ7Dg2Ik81xtaYn8Ve1+osLmv1Dh8l9N/b59gSmr4Bk4wBKm87h/lCh1eByn/gUYWpuyr42
 K+sLW6j8RR/0qvqBhbTThpmD9JxnztFcBQtwEVqL7Ndu3IHwE5O+a/hWRW8ZT73yf8KH4R8oDqq
 QL3QfaHgBymhABCC4em2VK1+fHDOelMlejtMIR79i8ZrDBS1vak4totNd0v095DMVccNjHZ52gL
 AOkygWT8UqW5Sxe22LDtV/QprgNHE+xcp2d4H3CFI0759opKS4vuPDQ2pJkALKtJpbrwdM2XELY
 Mg38iDp1u9H1rtNvUPET7631HgTrt3ABHICLhJbDERH80J9TxRDRsTaC1neYpFd1tQC4pfzh6Qa
 el17SMpuqupeAESxpjCZNCllLcnwIpprt6PG5FAMWQ5DgrySE1xOhW9RqMrMBxBoBTiGOjAHhfz
 7k0WNxRXHomYDJ38w4GlSEb4bhJbgxYLGPyrW/ewQqAKScBgmR92alaSrn64C52mnN7dJRhovvD
 WSIBGUIw8i06dCwJ7BAYzb8EFapqNyg7Tmg==
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id
 5b1f17b1804b1-4bdd23e5ed3mr348574605e9.15.1798548157471; 
 Tue, 29 Dec 2026 04:42:37 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:42:37 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
Date: Tue, 29 Dec 2026 13:40:42 +0100
Message-ID: <20261229124042.63203-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229124042.63203-1-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A doorbell BO mapped into the VM gets a valid system PTE, but the
address in the PTE is the BO's offset in the doorbell BAR and not a bus
address, so the GPU accesses low system memory instead of the doorbell.

Nothing can depend on doorbell BO mappings since the address was never
right. Leave the valid bit off like for GDS/GWS/OA. Don't set the system
bit either, otherwise a 2 MiB doorbell mapping on GFX12.1 gets a PDE
with the no-retry encoding.

Fixes: 5f2f78314c5c ("Revert "drm/amdgpu: don't allow userspace to create a doorbell BO"")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---

Notes:
    v2: also drop AMDGPU_PL_DOORBELL from the system check.
    
    I tested v1 on an RX 6900 XT in a VM. The change in v2 is only build
    tested.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 91b43c3a8815..e1f52609ac04 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,15 +1451,15 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	/* GDS, GWS and OA offsets are not memory addresses */
+	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
 	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
 	    mem->mem_type != AMDGPU_PL_GDS &&
 	    mem->mem_type != AMDGPU_PL_GWS &&
-	    mem->mem_type != AMDGPU_PL_OA)
+	    mem->mem_type != AMDGPU_PL_OA &&
+	    mem->mem_type != AMDGPU_PL_DOORBELL)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-		    mem->mem_type == AMDGPU_PL_DOORBELL ||
 		    mem->mem_type == AMDGPU_PL_PREEMPT ||
 		    mem->mem_type == AMDGPU_PL_MMIO_REMAP)) {
 		flags |= AMDGPU_PTE_SYSTEM;
-- 
2.56.1

