Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CB3606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Q1W8HYuH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1344510F43B;
	Mon, 14 Dec 2026 10:00:50 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010049.outbound.protection.outlook.com [52.101.56.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A07A10F42B;
 Mon, 14 Dec 2026 10:00:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yYmAXRxyPqvFzJPE/zSqPaE61bBM27U869txqxslQa6KtD25C3RiroL4zax/yifROf9KGKbqG03I+EGnbcaxenFwD8skoxxWvkNkMwx6Ts/7TFHxWFZCQtXrdXmZ9AtPfHOspYF0yMsvWezZ6VyC3T/btsB4GA6I1ZEjFRysH1YhR7fmbK63AdWRZd0BRIWm8Aeu488aFsIAk2LGj9pK1sP3dumnMAEx/x3zZfSLNw5vBPLpg68VmuCia+N1kvgiCbX3ekB8UwxUQW8FDhyeUWx0xWG6ethkVlexxukxm4XbIHzmmXbLkBnRwyRLjfwJ+cNKKgYw8HvSnsQi+RrAzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NUBpNmqoGjSNb8drckUEjeAveNnY8WNwTXGmbgFL3b0=;
 b=VpRrD3BHaSLaHsaZTCPrlnuxHDENxZm1SfEVHFttzQjw1dJEYOq12saY105QkldvLA6iL2EIio9Q8Uf2llSbGai5h6OpFLmazPkyJxvM4wAjL9nPq2uCeLeF0dkUwlsNrVEBy/y0dAX9Tat3LGNgIt8p+f3iVkb0tR6twLMSSFyj/Twqs7yzsRdZNHaLkPyrt1RW+UoU/UDEQDLBbVn9mX93VjMp8wWLMceBRjleu0s/MvxbLigSs+DtqlU8ItKYv2RoD242vsfRG5Eu7AOM7CDHy3iqJB4dG9nr0kdyToeRcEVAcLGYtZOHJqVhAhg7CCM5p5U9KiLEu+tjuYj5Mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NUBpNmqoGjSNb8drckUEjeAveNnY8WNwTXGmbgFL3b0=;
 b=Q1W8HYuHNighfvgXPnPfkvPpxMnP/I9u9ELHf7CJqn3GJxN24+9chPQXjZwtozT+0K1lAe7OnA/jYbE/ZqakLnhcFgYSnlhUEND7dlGcTjwhtt6XQPlK0SbiChIYMRxo+Al/su6KDmjXzjswWGc1ihv9wsbhmbnVVYGHD8hQDg4=
Received: from PH7PR13CA0019.namprd13.prod.outlook.com (2603:10b6:510:174::16)
 by PH7PR12MB6980.namprd12.prod.outlook.com (2603:10b6:510:1ba::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 10:00:32 +0000
Received: from CY4PEPF000392D8.namprd03.prod.outlook.com
 (2603:10b6:510:174:cafe::1b) by PH7PR13CA0019.outlook.office365.com
 (2603:10b6:510:174::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 10:00:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY4PEPF000392D8.mail.protection.outlook.com (10.167.247.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:00:31 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 14 Dec 2026 04:00:27 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <matthew.auld@intel.com>, <dri-devel@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>,
 <Pierre-eric.Pelloux-prayer@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>
Subject: [PATCH v2 2/2] drm/amdgpu: clear only the dirty ranges of partially
 clear blocks
Date: Mon, 14 Dec 2026 15:29:33 +0530
Message-ID: <20261214095933.791794-2-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D8:EE_|PH7PR12MB6980:EE_
X-MS-Office365-Filtering-Correlation-Id: 38100d96-34e5-4c6f-0937-08df59c9171a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261026140227099003|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: Ak/twuo4umTlqnmQiHwca4EooezbxH+32ZnwwCuNT7d+Hs5p+bKPcTVX1iNuPWWMy8K24nch3GBf3uoIrZOyEGgLKS/tHOis9tUCjt0utNzr3Oho/AGAskcLv2aOhcJ3sOHo9Kvh3O227/NtiCBrcA94pa62r3ws6MXltfFb2arU9vVnC8eJ01L/Ba8y0QKuhUVhAaEoYSBLETruFViBjFwuVRao6JMR8aH0FsalRRcZt4eK1lydMU+umPHCp3OtGALWbzaOAGXGX+elm0iBkSBee0X6K0XEBw1qBC6CFCxbtCCRXJKrw+3xx/0pbx/k1K8C/2JEPUQ0i1QEGwHdGJTPYd97B6TWbBjFPyFuOhSxplYuRoB0VCPE2/fj5/nPCi48Vidy3wdFXRl7GbuDSkaean6IB3vd0Xz1tk9Ehhx6kPa7aFLVPgfZaiTU5/Qg+J5eejrnTIHMJuujIl2/UUczPu3SDXc6o7gMpLoOuLGOFIcLxnDFuPcItLuOPqzNmhdVIOFqhaiWV3EfoDkxpXF8rULVKqNhNZWYTA/jyAAuq6Q1MjfkYs6UhFlbMZhI8hA+6LWTomNa3jzONhLMjikyC8hXGk/s55i/VktUUmPtFIn+sSc0YnyG7cFwe5isf70xXUfdC1VtZcCwerGFMAKyjaPQ/RU50Oq6nv/7/u8meR0tHHNQuIzfEyVAloWdTU+nlkUE5FACRVPhG8t85w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261026140227099003)(6133799003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7KnN4DW5dU5Tfy1D7OGbbrr3RI7/Drzsz8bUpOeWQ6qztQjP5QZ8s/92/wDmaLV0zEy6efBH+6+YBbF5Oet/jnvYeEtpNczkCDe8Mn3NHq4SEuzme7st1fQbNY0XogMR/6Qq5v6z48qq2byxvWms5fraxR3ESi7KMtNH/qMmCnBc+0h0sZFQkXYBYUvFlyQ4dgDeBx7JO8JYKW58UM/8thZBl6zNOmsTxU8pXKtdsrlNjQ1ww/5mYGBcvZaR0jI8VhMMEw+/fSnwZlgc+a3UqJ6wRG3JieOPpv0vmhZ/0LYf0FAuKNitkL7TLSxemncZV41skCSAIcZfwzCIvVIPinm46SxFqIxRBlmZSyrysjnel9gsYYxn6R7RsaPwq5jO/EZzot9OGQpQgUrfwqImMIeuXbf4zIFFqIpYcw2p6D9QWJ9gje5WvJogKtP4GG0d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:00:31.9896 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38100d96-34e5-4c6f-0937-08df59c9171a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6980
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A partially clear VRAM block is cleared in full, even if only a small
part of it is dirty.

Use gpu_buddy_for_each_dirty_range() to clear only the dirty ranges,
with one job per 256MiB window. If the ranges need more fill packets
than fit in one 256 byte IB pool slot, clear the whole window instead.

v2: Split out of the buddy patch. Use gpu_buddy_for_each_dirty_range()
    and fill the whole window if the packets do not fit in one IB slot.

Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 132 ++++++++++++++++++++++--
 1 file changed, 122 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 30ec5cb9ddf5c4..3f3c81600f9e11 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2652,6 +2652,102 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
 	return 0;
 }
 
+static void amdgpu_ttm_emit_fill(struct amdgpu_device *adev,
+				 struct amdgpu_ib *ib, u64 addr, u64 size,
+				 u32 max_bytes)
+{
+	while (size) {
+		u32 len = min_t(u64, size, max_bytes);
+
+		amdgpu_emit_fill_buffer(adev, ib, 0, addr, len);
+		addr += len;
+		size -= len;
+	}
+}
+
+/*
+ * Fill the dirty ranges of the VRAM @block inside [start, start + size)
+ * with one job. If they need more fill packets than fit in one IB pool
+ * slot, fill the whole range instead. @fence is set to NULL if nothing
+ * in the range is dirty.
+ */
+static int amdgpu_ttm_fill_dirty(struct amdgpu_device *adev,
+				 struct amdgpu_ttm_buffer_entity *entity,
+				 struct gpu_buddy_block *block,
+				 u64 start, u64 size,
+				 struct dma_resv *resv,
+				 struct dma_fence **fence,
+				 u64 k_job_id)
+{
+	const struct amdgpu_buffer_funcs *funcs = adev->mman.buffer_funcs;
+	struct gpu_buddy *mm = &adev->mman.vram_mgr.mm;
+	unsigned int num_packets, max_packets, num_dw;
+	u64 range_start, range_end, base, end;
+	struct gpu_dirty_range range;
+	struct amdgpu_job *job;
+	bool fill_window;
+	u32 max_bytes;
+	int r;
+
+	*fence = NULL;
+
+	base = amdgpu_ttm_domain_start(adev, TTM_PL_VRAM);
+	end = start + size;
+	max_bytes = ALIGN_DOWN(funcs->fill_max_bytes, SZ_256);
+	max_packets = SZ_256 / (funcs->fill_num_dw * 4);
+
+	/* Count the fill packets, stop once they exceed one IB pool slot */
+	num_packets = 0;
+	gpu_buddy_for_each_dirty_range(mm, block, &range) {
+		range_start = max(range.start, start);
+		range_end = min(range.end, end);
+		if (range_start >= range_end)
+			continue;
+
+		num_packets += DIV_ROUND_UP_ULL(range_end - range_start,
+						max_bytes);
+		if (num_packets > max_packets)
+			break;
+	}
+
+	if (!num_packets)
+		return 0;
+
+	/* Too many packets for one IB pool slot, fill the whole window */
+	fill_window = false;
+	if (num_packets > max_packets) {
+		num_packets = DIV_ROUND_UP_ULL(size, max_bytes);
+		fill_window = true;
+	}
+
+	num_dw = ALIGN(num_packets * funcs->fill_num_dw, 8);
+	r = amdgpu_ttm_prepare_job(adev, entity, num_dw, resv,
+				   false, &job, k_job_id);
+	if (r)
+		return r;
+
+	if (fill_window) {
+		/* Fill the whole window */
+		amdgpu_ttm_emit_fill(adev, &job->ibs[0], base + start, size,
+				     max_bytes);
+	} else {
+		/* Fill only the dirty ranges inside the window */
+		gpu_buddy_for_each_dirty_range(mm, block, &range) {
+			range_start = max(range.start, start);
+			range_end = min(range.end, end);
+			if (range_start >= range_end)
+				continue;
+
+			amdgpu_ttm_emit_fill(adev, &job->ibs[0],
+					     base + range_start,
+					     range_end - range_start, max_bytes);
+		}
+	}
+
+	*fence = amdgpu_ttm_job_submit(adev, entity, job, num_dw);
+	return 0;
+}
+
 /**
  * amdgpu_ttm_clear_buffer - fill a buffer with 0
  * @entity: entity to use
@@ -2685,7 +2781,7 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 	mutex_lock(&entity->lock);
 	while (dst.remaining) {
 		struct dma_fence *next;
-		uint64_t cur_size, to;
+		u64 cur_size, to;
 
 		if (consider_clear_status && amdgpu_res_cleared(&dst)) {
 			amdgpu_res_next(&dst, dst.size);
@@ -2695,19 +2791,35 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 		/* Never fill more than 256MiB at once to avoid timeouts */
 		cur_size = min(dst.size, 256ULL << 20);
 
-		r = amdgpu_ttm_map_buffer(entity, &bo->tbo, bo->tbo.resource, &dst,
-					  0, false, &cur_size, &to, &vm_needs_flush, false);
-		if (r)
-			goto error;
+		/* Only clear the dirty parts of a partially clear block */
+		if (consider_clear_status && dst.mem_type == TTM_PL_VRAM) {
+			r = amdgpu_ttm_fill_dirty(adev, entity, dst.node,
+						  dst.start, cur_size, resv,
+						  &next, k_job_id);
+		} else {
+			r = amdgpu_ttm_map_buffer(entity, &bo->tbo,
+						  bo->tbo.resource, &dst, 0,
+						  false, &cur_size, &to,
+						  &vm_needs_flush, false);
+			if (r)
+				goto error;
 
-		r = amdgpu_ttm_fill_mem(adev, entity,
-					0, to, cur_size, resv,
-					&next, vm_needs_flush, k_job_id);
+			r = amdgpu_ttm_fill_mem(adev, entity,
+						0, to, cur_size, resv,
+						&next, vm_needs_flush, k_job_id);
+		}
 		if (r)
 			goto error;
 
-		dma_fence_put(fence);
-		fence = next;
+		if (next) {
+			dma_fence_put(fence);
+			fence = next;
+		}
+
+		/* The dirty ranges of a block are not needed once it is cleared */
+		if (consider_clear_status && dst.mem_type == TTM_PL_VRAM &&
+		    cur_size == dst.size)
+			gpu_buddy_block_free_dirty_ranges(dst.node);
 
 		amdgpu_res_next(&dst, cur_size);
 	}
-- 
2.53.0

