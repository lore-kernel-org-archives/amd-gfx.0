Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E86606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 06:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mReTi6Gn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19FA910E15B;
	Mon, 30 Nov 2026 06:26:19 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011002.outbound.protection.outlook.com [52.101.52.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2B2410E15B
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 06:26:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rjJwn+zHJs68DuEOCbIhJYIHTp/dfeCAFVFRl92moviseR2heu45UshP3qqyDPoVVez3Blm+lS7dfNR5zE6+DPudgGujpMfq0pFL+5BUa1qMC9rmPGVbuZwMiTZS9nZKTxgnz4nLlOPySN8D+1wR+0YUZAxUqJNaYBF8LsR/Alo+uSp0EoRbzQwgARfM6zTMm2MNCr9qZubMOx4v3SyogcYUYL1QK1xSjX0EEurw+E/jAlBZB2By39Wmmd8SMrOZT29fTtzRCOCB+j6nI7qjAm9knSdPqxgfCHfHPXuqRAQannLJSJgVF77bAfRsFlq5jz0ASaEsqc+twyV/5A0g5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KMMBZdzSEsEv6uN4PnJSJehjw72MFrXcY+EP6ANYwac=;
 b=pdpb0DSG+MUGvMybHbKguO4p3vgKcxKU0Hyn58BcUwz6QKsM7/INxh7tHmk1/kJsLzKxxzhkttdy+e5ZK/x0b6Hw9dih4uB3bOKxFOGL83iWkuI9DPsj8mMaATQNfoY1K5+suflpXyAN3JRABJ6LN8rBfK6+6sfiGxzMDNEPS3+JGhEc4iSzVnmBtpglq4LUfLWmNplaMeDsgk8rbmjF74RKK8iqkguX3vk0h+nw1+pfLm19rQWsLWgZHKWO2QQsVUnUZL31GV62n/GxlqXIPKKlRyUzwxE2A4ZKsSE2XaD61jegc3w4ucpnZWRKebnf2cfIK98lwOf/MPsYAb733w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KMMBZdzSEsEv6uN4PnJSJehjw72MFrXcY+EP6ANYwac=;
 b=mReTi6GnxPHSSNcaBPjm+b+3HnLzBY2XiJXibNH2AatFpAguTnm1P2NcgUzL3cCOb9Jzu6Ip50QbvpReFBjQHBhSoxOq4sg2rX0xnHlv+OjI+RAy9LpecK7XrWKeAOwwsuIbmSWznwsDxKEJgzJmuQw9wB4kLdiciiYpTekqxOg=
Received: from PH7P223CA0013.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:338::13)
 by LY0PR12MB639115.namprd12.prod.outlook.com (2603:10b6:404:216::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:26:09 +0000
Received: from PH1PEPF00062F31.namprd03.prod.outlook.com
 (2603:10b6:510:338:cafe::3c) by PH7P223CA0013.outlook.office365.com
 (2603:10b6:510:338::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:26:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH1PEPF00062F31.mail.protection.outlook.com (10.167.243.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:26:08 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 00:26:08 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 00:26:06 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Sunil Khatri <sunil.khatri@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH V2 2/2] drm/amdgpu: validate the WPTR BO before handing its
 address to the MES
Date: Mon, 30 Nov 2026 14:25:38 +0800
Message-ID: <20261130062604.1921479-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130062604.1921479-1-Jesse.Zhang@amd.com>
References: <20261130062604.1921479-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F31:EE_|LY0PR12MB639115:EE_
X-MS-Office365-Filtering-Correlation-Id: 936a07f3-1378-4151-c30e-08df4eaad237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: Us5g/xkDCMH8UtAz7ITPl+W9j5yLrFH1Bq1KWshCY9epfLGTTcCg7D6Gpx6NC3ZzpGkvpqbnXsreHptGfskUViYLTASr12xkBEhz+dEt56SWaRg8B3Z88thGli9/pGu/a6plgpKb3gQEaYZH4wEuHo5+mmKWjOHAVNgdbAnhG+98sqO8Fz5Qz+JjuJnZCH//SF4lQwqXIYUvtDTzFOtcAfjsQwBU+duE+XBIF7a1+7Fy8HtbpqVOkuFmf/TH8KO2IDpT3TBRg1T783x21fm6BoyaEtN7UQT69vW5hVM6Ux9ArRhPnEG4Tt+xvL2onOPJM795W2Jh1mNYgwy7Fv8K9xclmLFJi9aaxp8/Ta1vC9Y6PW7u80FJWgNMAdMyG69b7SlQB03ijy0foAy+VWwEfolw7n2wwBkl2nZFOWaOGAURq0yvXn4T3xrTPfvEhcMAXewKpaBsbsMSjsOOj2IeTrQdy+QykdIrIgbnBiCvebeA4769aI8UaKG/gzh9Ae+Jt8bYfBj+t11swnBtrGmEFVLMLc8h8bMDlzVXJdvFWXlbCgHQdxoFlC1aG0M0Y9hsjx9aiOqciPdXYt1ZwldgIzGhSueFTTtgez2iPTisHzOR4gCtKmRKVfV34OlrFQFVYmqllVT75JQZiI7fjIuiKy+B2EnlxAYJiOi55OmTvR04/UeElIdIah1vpsTSXR3Q1VR1GpJArDvYS2raufJLvg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +l6y+uGbLx0pDJULfQObs/mJC9yOy6y0LccPwZxmoDL9k1/LpoFtHqz2ogY8SuVj2ZvX1LyTghjSdkunJZGyvLkXdXaDktcsSX/1Df4T6P+8JIwzsRp6fKqURnbL1MoCwO5Lu5ZzItVLlYjn/9amq/6Et7xdwZHJOD42MWSsYnP2dGGIaMEPpw68v0uMAx/hCrzU0/RZoIYB9rag9wHbZTS7E4nHYAxzl1cHko1iqF6Q99xLHV/KYxV6A/kdzfBLc5z4gHNaPDNFNiSdDSfPPCjGYFqL4hh6ulUfA204Y88MBok3QDD6kZ85HqQv1rqqTvMqFOECffDfGqy2AW7KVTh1OoNcoHRD6kSmRDJO7+6Lt+CKRswtzyK5Yb4yztgAfXoNA0buKqG49YM5TD6VZ3+My9kxXaeJ1VN6SpSJLTDSDOU+YH4xzpO8ALlldDHs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:26:08.7533 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 936a07f3-1378-4151-c30e-08df4eaad237
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F31.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB639115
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The unpinned WPTR BO can be evicted to SYSTEM before queue creation.
amdgpu_evf_mgr_attach_fence() skips validation when the eviction fence
is already signaled, leaving the BO in SYSTEM. Since resource->start
is zero, amdgpu_ttm_alloc_gart() also returns success without allocating
or binding GART space. mes_userq_create_wptr_mapping() then passes an
invalid GPU address to MES.

On Navi31, creating SDMA user queues during GTT eviction triggers:

  WARNING: amdgpu_object.c:1550 at amdgpu_bo_gpu_offset
   mes_userq_create_wptr_mapping
   mes_userq_mqd_create
   amdgpu_userq_ioctl

followed by page faults at address 0 and GPU resets.

Validate the BO explicitly before allocating GART space, then attach
the eviction fence directly if it is unsignaled. This also avoids a
second validation through amdgpu_evf_mgr_attach_fence(). The warning
and address-zero faults are gone in the eviction test with validation.

Fixes: 7264bc10c7c6 ("drm/amdgpu: dont pin wptr bo instead use eviction fence")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 3d4bc3a902a3..48f2e66dcb27 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -37,10 +37,12 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 			      struct amdgpu_usermode_queue *queue,
 			      uint64_t wptr)
 {
+	struct ttm_operation_ctx ctx = { false, false };
 	struct amdgpu_bo_va_mapping *wptr_mapping;
 	struct amdgpu_userq_obj *wptr_obj = &queue->wptr_obj;
 	struct amdgpu_bo *obj;
 	struct amdgpu_vm *vm = queue->vm;
+	struct dma_fence *ev_fence;
 	struct drm_exec exec;
 	int ret;
 
@@ -79,12 +81,19 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 		ret = -EINVAL;
 		goto fail_map;
 	}
-	/* Keep WPTR BO under eviction-fence control instead of pinning. */
-	ret = amdgpu_evf_mgr_attach_fence(&uq_mgr_to_fpriv(uq_mgr)->evf_mgr, wptr_obj->obj);
-	if (ret) {
-		DRM_ERROR("Failed to attach eviction fence to wptr bo. ret %d\n", ret);
+
+	/* The BO may have been evicted, it needs a GPU address for the MES */
+	amdgpu_bo_placement_from_domain(wptr_obj->obj, wptr_obj->obj->allowed_domains);
+	ret = ttm_bo_validate(&wptr_obj->obj->tbo, &wptr_obj->obj->placement, &ctx);
+	if (ret)
 		goto fail_map;
-	}
+
+	/* The BO is already validated; only attach the eviction fence. */
+	ev_fence = amdgpu_evf_mgr_get_fence(&uq_mgr_to_fpriv(uq_mgr)->evf_mgr);
+	if (!dma_fence_is_signaled(ev_fence))
+		dma_resv_add_fence(wptr_obj->obj->tbo.base.resv, ev_fence,
+				   DMA_RESV_USAGE_BOOKKEEP);
+	dma_fence_put(ev_fence);
 
 	ret = amdgpu_ttm_alloc_gart(&wptr_obj->obj->tbo);
 	if (ret) {
-- 
2.50.1

