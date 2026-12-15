Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99227606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lItU9YY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F7D310FC14;
	Tue, 15 Dec 2026 08:05:27 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 567D410E783
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:38:51 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so999685e9.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797305930; x=1797910730; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gir2BUWKx5ThVKKKD0gzNTkLGafFYiv5Fz88BEO4eSw=;
 b=lItU9YY/aVNO0JNrblIAOh5Wc2yk8B5WgO080ZdPtypqmy4VyEsgbCkrw+8IojGjoz
 1Mb2BF7NSlrUdHFmxPbYEk8fQwtKgrlqGpKxcayDRW3sepgOtj7zLPxWEYadCAXbaEVo
 2LWa9/ArTehH/s4ohvbwtngP/dQTC5eUUXYF0VSryEWSRLmZ+ka6iM9Ih9g06mShvmcV
 Dai5TAIxnRhiQLqyBb71nezgGCwjEQR6gckIdWzuILcD52JGboIfmYck/Xi6SXrsSVi/
 7fBPEfs4ifm7sj6sQqy3Onapu5eNCo+T+5pLByij8+Nm5ITIB3hRrM0TPg9nXg0jaRpB
 4lMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797305930; x=1797910730;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gir2BUWKx5ThVKKKD0gzNTkLGafFYiv5Fz88BEO4eSw=;
 b=J4OH9lm1OG2sizU7iKRhuINJOCoBeT9+gV7LZBNYDbDMvM1rh/hMyj9XHAWJpwWOcs
 /URbLilNay3nDlhAIM+Umi9Zo0yklL+w0tqEO6aibQbnV2KP1pNIG+UgARnlsAaTtbEL
 DisN1o7zpxnWp85AWp7nFOm5R3XkC0W0OFhSjEoyaWih9vyCTFyoXRvYuyi09Dr0qWW4
 1oZ//GcCBUpNASqOb85zqcV7m0xI9SozTl+lsvraOHet5aDnFG7YFcAEbM8GAO3XpEDN
 w2NCyUSmAgNnGWSdZLW57cBHod7YwOg/OCayiNhJuZI6Mw8lOcIu9JwAa4UVEIuXFsL7
 zvCA==
X-Gm-Message-State: APuU4Z/STcUy8OsQ/7GLHGMcT06+jJw4e5+0PQv7MhhgNYq8SS3/bhSX
 EFCCaPZUKudOqJBy0QsqKeBDX3yG2UpU2g8MOI8sy967S9UWLsII9M7M
X-Gm-Gg: AZFdTZcEqBj2D2w66xEDgPMgma6zubuoY40N9B4lIEVLapCYD2QccDPUF0oeltJ13yH
 pAqhIfS7Z9zNtcoWd63PH08WzR7ajp3l/l9ySzAy4W1piReCHzvDEFEx4nFG8si2p68AiGEoqeV
 kYaxYwV9+tWfr9D2cZOSI5b92K8zbIu91gI8SfCrLre6Q/Z5TZBj3Q3JCw1GCKW7ieZJHcYwDAr
 tkMbB2sjd4C+HfO6JDGmpFNzvzsXIPe1AENCai86FHlTxHtY60/dTB9Ar7T+H5O/gzaCFpR4azL
 81vYrna0YUW4e4arIJM3AWdlQRh1BsNP4z1TZnm+SfTNcEbGIEo5aE3VrBGlWFojdqfFN7CZ8bM
 j6GGvVEH4jh+SE+xL8Y/GkcagqxBsyo1wC1NUk+4dcvFOqqsw4DWUXH2de2WdFlDjSJWTVnMG9s
 Nrv6BtndzVs0y4cnLhGEBizqHjWFfEoKm42qY2BTrqEF0kPxLQYqRNrSjLpgSk0csEWU5jubLFw
 l3hMkCX2rZfNOjyhDQL0ixs3iyy/spTa6DnZNjOfjtWzsQxs9WC8dtr3M+42EuOkZcylfA25/Sk
 1Dp96+Ls1LN+1gJ8h4avHbf+7yI+GV6cmGQWjfGxt7oa
X-Received: by 2002:a05:600c:8584:b0:4bc:3a74:5cda with SMTP id
 5b1f17b1804b1-4bc3a745ef6mr100977795e9.10.1797305929421; 
 Mon, 14 Dec 2026 19:38:49 -0800 (PST)
Received: from fedora.tail081132.ts.net ([196.178.38.8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm38655005e9.14.2026.12.14.19.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:38:49 -0800 (PST)
From: Bedis Nbiba <bedisnbiba@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com,
 christian.koenig@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org,
 Bedis Nbiba <bedisnbiba@gmail.com>
Subject: [PATCH] drm: Ignore device private memory in drm_need_swiotlb()
Date: Tue, 15 Dec 2026 04:38:25 +0100
Message-ID: <20261215033825.27519-1-bedisnbiba@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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

drm_need_swiotlb() returns true when any top level iomem resource ends
above the DMA mask. Device private memory registered with
devm_request_free_mem_region() is placed near the top of the physical
address space. So once amdkfd registers the HMM region of a dGPU (just
below 2^46 here), subsequent callers of drm_need_swiotlb(44) are told
they need swiotlb.

On a desktop with a Navi 33 dGPU and a Phoenix APU, the dGPU probes
first and the APU's TTM pool then gets TTM_ALLOCATION_POOL_USE_DMA_ALLOC,
so all its pages come from dma_alloc_attrs(). All real memory and MMIO
on that machine is below 1 TiB. As a side effect GPUActive reads 0 and
GPUReclaim grows past the size of RAM, because the DMA pool path doesn't
keep NR_GPU_ACTIVE and NR_GPU_RECLAIM balanced. That accounting bug has
its own fix. This patch only stops the APU from taking the DMA path.

Device private ranges only reserve PFNs for ZONE_DEVICE pages and
impose no DMA addressing requirement. Skip them when looking for the
highest iomem address.

Fixes: 814ab9930cfd ("drm/amdkfd: register HMM device private zone")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6208
Signed-off-by: Bedis Nbiba <bedisnbiba@gmail.com>
---

Notes:
    Compile tested only (W=1, x86_64_defconfig plus amdgpu). I haven't
    booted it, because Secure Boot makes swapping the drm module awkward
    here.
    
    Lucas Frendorf's TTM patch fixes the counter imbalance on the DMA pool
    path [1]. This one stops the APU from taking that path at all.
    
    [1] https://lore.kernel.org/all/20261008-ttm-gpu-stats-dma-v1-1-8660b659fe52@proton.me/

 drivers/gpu/drm/drm_cache.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_cache.c b/drivers/gpu/drm/drm_cache.c
index 2eed55b46..98526b02a 100644
--- a/drivers/gpu/drm/drm_cache.c
+++ b/drivers/gpu/drm/drm_cache.c
@@ -201,8 +201,15 @@ bool drm_need_swiotlb(int dma_bits)
 	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
 		return true;
 
-	for (tmp = iomem_resource.child; tmp; tmp = tmp->sibling)
+	for (tmp = iomem_resource.child; tmp; tmp = tmp->sibling) {
+		/*
+		 * Device private ranges reserve synthetic PFNs for ZONE_DEVICE
+		 * pages and impose no DMA addressing requirements.
+		 */
+		if (tmp->desc == IORES_DESC_DEVICE_PRIVATE_MEMORY)
+			continue;
 		max_iomem = max(max_iomem,  tmp->end);
+	}
 
 	return max_iomem > ((u64)1 << dma_bits);
 }
-- 
2.56.1

