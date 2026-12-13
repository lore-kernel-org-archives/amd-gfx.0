Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB95606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQgoWbUs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5974410F688;
	Mon, 14 Dec 2026 13:55:36 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A857010E7EF
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 19:43:35 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-3874cf7625cso2856847eec.0
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 11:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797191015; x=1797795815; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qhuzGde5PDv61n9uDw5DQHVf/9DXfODTkJ6z9acRuac=;
 b=KQgoWbUsICMyA6f856XnYWN4pDeIgtMchqMN2mvJKrKom0z8njZI0300DN5G0kkSdR
 FW9CI7UHE5AFz4mkAxu930miX/Pf1tQk19yhXOlWqGmbYCOuXQNUU895C0Oag1Ii8J1a
 rgUyomw3902pPPUW35Ef77G6WRggU+Hc8nnjrx7CMFpInHNHmFW/phT68tRNTaN9GIVB
 5J798mvXnbTD8NmC12Uj69tWvYS+BfYyly+QLxt000DB685EMIu1K//0OELILVlhH71/
 avKmOHJbIhR8mgip3J8JBZeBO0ajepnBIGY37RCKJjk/n8LkSXZf3GvL2nLcxoUxOxHx
 mLng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191015; x=1797795815;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qhuzGde5PDv61n9uDw5DQHVf/9DXfODTkJ6z9acRuac=;
 b=Tp8WhJSGLXOqt8e1/05wCydu+HjwtT7m8UTyDI8i1cdWIWJCSQmqlBusMh44tc+mmm
 Hg8rkJIHZMtfGrP0ugAJzu7H4sBBSBzKC/U8tDFOMhZ8Fq9NeWMydPYMqKTF2pNRehgV
 hYcniFrtdw/+2ugJsuoGtyN18T5QYwTvin9pyrYVKLBWu5OzOnZ+MjxNVxqZ8UWTAt/j
 XrBx6VPVdfSfG+TKAZMWJh2anfRmUcZxLpFFAH1hLWzyEIrY+z/NcUrA7fMN271yZ3Ho
 dmG0k3XGPZj1FW2vsWWTcWoDJJKXHi/jGiHU13FbyqYyHssHg2V83J4AnrhjaKZNk6l5
 o5jw==
X-Gm-Message-State: AB4q+uFPsmr8UU7Wa8K93JbIuvm3TP2JtPwnFUpCtBJXBbR85H+z8TkC
 20PQDo6DbDi1Bbpr0Hm8Oa/znFz0b4ZQB+xX3aV1eFAWCJ2LVH0itfqRDQNz+Svn
X-Gm-Gg: AZFdTZdSuv2/PuRxHLY8nCA1kzm5UDSg1zBpzPAPDWWMLcQyKFev22rchDhgwI1KWjZ
 lAVIbDk1nyWluZUg/PZZ6CjrjZcenO5pdwiQh+pRjdelhQJnKMTkUHIC3xVLKZ0XU/0cbRTOYVJ
 aYUWhCsyPS8Xi5TgY1mIv/63762n9IQhgF0p7uNOQdOeNtQcTw1cJRKzT3KB0XiApIXezRbwT/0
 k2rwG9/1ZQ7/cno5EF+Zb5FfqQXsSJRb6jb2DoyactnR4HbAcEH7bxrCOsJD+xD7L6lxM9SXMIs
 qXQ2gm3SQJ0lrxrni9XXQUDPHDZevyoYJnABRBwEAmpNrKrzycQEg2LJ8/MhtXkfgVgPI/yRY/E
 ttDBLpBkvdrOTq5H/AXMePIDsa2OZwcKjA8ZfdYSFQw6beT7kQ1NnUGUAYaGHDe9rNDC018Mbf3
 aVad5cux17ZIAGA+dDQI0+Sbud/6jtrSwvFNHufatWvNm/UIU1yr1mfUPZBRgkoOGMjMtlK36Qb
 aJqUf37chyVpCHVWKexjORQDryeIt55mcROi+dAlV86H8xX9IB3wXHxD2ypF+Oaw9LDPKkzgJQP
 JzQboBiGCgbSfsFukaYUG31h7US2cm6pkIBeGMRVEwijP+6tCqyoFM1/dcrk2dABcsYo3hfiwth
 BM17Agq075nJnXZPEIZPTjIQ6zA0QqY0=
X-Received: by 2002:a05:7301:6787:b0:386:b823:d6c0 with SMTP id
 5a478bee46e88-389fc806b71mr4757438eec.4.1797191014919; 
 Sun, 13 Dec 2026 11:43:34 -0800 (PST)
Received: from amd-user-HP-ZBook-Ultra-G1a-14-inch-Mobile-Workstation-PC..
 ([2405:201:c00e:d187:4b5e:4c10:6980:d241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm35816833eec.14.2026.12.13.11.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 11:43:34 -0800 (PST)
From: Satya Devineni <meghasri.devineni@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>
Subject: [PATCH 2/3] drm/amdkfd: factor out the BO create flags for VRAM
 allocations
Date: Sun, 13 Dec 2026 11:43:01 -0800
Message-ID: <20261213194302.42173-3-meghasri.devineni@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213194302.42173-1-meghasri.devineni@gmail.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:20 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mario Limonciello <mario.limonciello@amd.com>

amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu() picks the placement domain of
a KFD_IOC_ALLOC_MEM_FLAGS_VRAM allocation and the matching
AMDGPU_GEM_CREATE_* flags in one open-coded block: none for GTT, and
VRAM clearing, CPU access and contiguity flags for VRAM.

Move the flag selection into kfd_mem_vram_create_flags(), keyed by the
domain, and apply it after the memory limit is reserved, right before
the BO is created. Use kfd_mem_default_vram_domain() for the domain.
This keeps the domain and its create flags in step if the domain is
changed after the reservation.

No functional change.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Satya Devineni <meghasri.devineni@gmail.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 39 +++++++++++--------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 4600a328ab6a..86a7f7748209 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1764,6 +1764,24 @@ size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
 	return available;
 }
 
+/* AMDGPU_GEM_CREATE_* flags for a KFD VRAM allocation placed in @domain */
+static u64 kfd_mem_vram_create_flags(u32 domain, u32 flags)
+{
+	u64 alloc_flags;
+
+	if (domain == AMDGPU_GEM_DOMAIN_GTT)
+		return 0;
+
+	alloc_flags = AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE |
+		      AMDGPU_GEM_CREATE_VRAM_CLEARED;
+	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC)
+		alloc_flags |= AMDGPU_GEM_CREATE_CPU_ACCESS_REQUIRED;
+	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS)
+		alloc_flags |= AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS;
+
+	return alloc_flags;
+}
+
 int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 		struct amdgpu_device *adev, uint64_t va, uint64_t size,
 		void *drm_priv, struct kgd_mem **mem,
@@ -1786,22 +1804,8 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 	 * Check on which domain to allocate BO
 	 */
 	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
-		domain = alloc_domain = AMDGPU_GEM_DOMAIN_VRAM;
-
-		if (adev->apu_prefer_gtt) {
-			domain = AMDGPU_GEM_DOMAIN_GTT;
-			alloc_domain = AMDGPU_GEM_DOMAIN_GTT;
-			alloc_flags = 0;
-		} else {
-			alloc_flags = AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE |
-				AMDGPU_GEM_CREATE_VRAM_CLEARED;
-			alloc_flags |= (flags & KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC) ?
-			AMDGPU_GEM_CREATE_CPU_ACCESS_REQUIRED : 0;
-
-			/* For contiguous VRAM allocation */
-			if (flags & KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS)
-				alloc_flags |= AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS;
-		}
+		domain = alloc_domain = kfd_mem_default_vram_domain(adev);
+		alloc_flags = 0;
 		xcp_id = fpriv->xcp_id == AMDGPU_XCP_NO_PARTITION ?
 					0 : fpriv->xcp_id;
 	} else if (flags & KFD_IOC_ALLOC_MEM_FLAGS_GTT) {
@@ -1870,6 +1874,9 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 		goto err_reserve_limit;
 	}
 
+	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)
+		alloc_flags |= kfd_mem_vram_create_flags(domain, flags);
+
 	pr_debug("\tcreate BO VA 0x%llx size 0x%llx domain %s xcp_id %d\n",
 		 va, (*mem)->aql_queue ? size << 1 : size,
 		 domain_string(alloc_domain), xcp_id);
-- 
2.43.0

