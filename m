Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF6F606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qRtxWxmA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07DF0113189;
	Thu, 17 Dec 2026 22:35:20 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013004.outbound.protection.outlook.com
 [40.107.201.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87AD911319E
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:35:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xgIQJ13CYbHYdTHwiB5U3bpLlNMT8NL+cfGaNJfKUu+7FHwT/1d9peW+57sT51JgXVrn7ksIJMoJjTH3CDefBmh5AUZNeEKFjaxVO9EbXLfgd1ZpTk/gk/3s9/LXqEGZgjkk8/T0XnR4IVlkKFjHUBombY3fNnL6O/cbipbEHospuzeoQmD3De5ncpLBsHYak1LfqN6FX8Nd+F/QYCDnAdiBAs2w9BRUlF/ZyS6yEbPjNSQbItFCyNQ2qF0acmyVHVr56cj1/7k5fYszfSI/Y9YVX6gNQt3CesIKD+9kbrwm8d4rFXMCjRS5oyzGkJ9Btk6OGLpMELHvVP4oosufqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oES2DaoQ1SHKwHkFSlYWUki03NPL5EkB5eKkl++khOM=;
 b=gx4JS9+NnkmFXI43CP6qnL1Bh97p3tgvLOAFx5ATpa8fVhLGqoairsSa0J+NgaUer5Nwkea4fHeEqa8fNKFBvIJimuaMIC74HDq9vkdn4ekpuL0b7qrrfhLpKTIAV1X1xwXIoxGH66bamyEir1vmNSccLhHo+Itl3EVSa7oJ0rpahDCOxEo9pQ1LuBEhdl9f8yhyRq7uU1tWhPABmws6df2nGhknWlvYYIuCevlVZS7lSO8CEaLpfVLQz7Q3SGEzwrIb1yK9kcJram/8ch4LLCWZvKZnExzSf1GswmSm0tqGF3ZvTaZF6qgRLr2tK3FT7URwzKRkTiCctBIDJBkudQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oES2DaoQ1SHKwHkFSlYWUki03NPL5EkB5eKkl++khOM=;
 b=qRtxWxmAewqQitlTTOjC+0DEmrcEAjdV4OJPAZuykgx8ghmiV6FMEp/DOY76CGfPC6pPjzS+JZxnqLLWhT0Z0uJIGWlrtbnrLoMBwjja5eLo0sn1kO8VAP/sQg6duf2auZaDva0M5EGcwYCgVqWASQBzFzpSGnsP52/C2XTkWxg=
Received: from CH2PR07CA0041.namprd07.prod.outlook.com (2603:10b6:610:5b::15)
 by MN2PR12MB4224.namprd12.prod.outlook.com (2603:10b6:208:1dd::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 22:35:09 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:5b:cafe::39) by CH2PR07CA0041.outlook.office365.com
 (2603:10b6:610:5b::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 22:35:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 22:35:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 16:35:07 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 16:35:07 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v7 2/3] drm/amdkfd: allocate the CWSR buffer in contiguous CPU
 visible VRAM
Date: Thu, 17 Dec 2026 17:35:05 -0500
Message-ID: <20261217223506.462594-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217223506.462594-1-James.Zhu@amd.com>
References: <20261217223506.462594-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|MN2PR12MB4224:EE_
X-MS-Office365-Filtering-Correlation-Id: cf632d68-9043-45d9-b2da-08df5c8e01d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|5023799004|56012099006|11063799006|6133799003|18002099003|22082099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: T8PTIPQfDIZBZmoz+fhxsKThT6DVoc4Jk9RLubr8Y/UEkKshrNSBUKLPyYAf9kYZvEgQ6GQpnZDnuO0X9iQxYBwkPGb8jXeT3S2PPDVMFHazrP1asjusWj5mLNlq/QRVna4eejfRsWqfMQj9+EGwBpXBgSCREbUgomDPbj3pyZ9qTbskElfdsBmD7O9KyC4BFktnW7H9xUV8qmav7XazGDHzlC6iDecPoCw7ixlb7dm/GTXmBt8CR04pRR9BLz4GaxlEQpEGrdTR13F4Pp375a2Bpx3N9QIbnLYv2kpQ1Oj66bs/tIZVz0pm19b+mUp7e5xi/f722puUuQfpE52owuCgyKgWyQGY+Qk4iQ3SagbGk9b0GBPZh4vd8aKxUHOMOq94aXDq4a77jEca8rT3ngOxYoVBaHTh3gCfTyF5ewTiliIGHkI2hDOpUPkk32py3YVy3R3GuKRrgco9i3MnrGFwdnhQhyOsXxsLVWFtQ7JDiiP6rKGv0mfJtUfzQxqFJ290FlytERg9+0L0WkkDrsrqCkHPrPX4F5zYP8HZMZ2vcisNgO2xFMsU9ZqtknRDM7HHWnrDC6ArlgGP2TceWNRe/2aWgMXzzs2i7dv+8GvSbt5tPRhlpXGYQN1Ff4nuiEpnEmIfO3wWFGtTp7Qg24eQzyl0kFHPeaJMQScSAGCNR1zsxAWe1gFU0bCb3JKGu5i8K+DOh20nFTyjx5wGvg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EDzeqZxKHflK3KGsOmBH0/510pxWsF8v0imww4zgalf4yr2BC6tuL7Icybpn4hRetSibP+Tg5A0vgDZ80P5mJKfJbAY9WHJPXQPasMTvwV3VZwduGFdAxCLzuAGYLtumAk/oBZQUg1wL7t8IsdtSUvpwhGI63WYDrzg/BWJ5bpZYMGIWjGPSqmxAOUPHve7U27V5VfKNOB9hyuiXNZ6aqoaac9B45VsH/ja6yRZTxew35mdFi48g3T4HbwddXQCXy7jfC/NaeBWkhERH0mTiFsqM6JNIFtwmNHVMl8a00kWMT56aHXPZnlDPKC8EdcCLAzH7ITHnH4cBT3sYurI5q/etuv4k+MIMILhrMgTP8onE6bDi/wOblJVIUHm1eqRHXjyt4OzVbtg592fEeh7wtFpCRyhNSXrGyh2q2BZGkXpSqXdSFfkhtENfMxH1qAPe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:35:09.5042 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf632d68-9043-45d9-b2da-08df5c8e01d2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4224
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel also maps the buffer linearly from its first block through
the BAR. When VRAM is too fragmented for one 8 KB block the VRAM manager
splits the buffer into two separate pages, and the mapping then covers an
unrelated page: the trap handler can be written over other VRAM, and one
page of the buffer is never initialized.

The kernel always writes this buffer, so ask for CPU visible and
contiguous VRAM from the start. For a device BO the VRAM manager still
falls back to separate pages when no contiguous range is free, but
amdgpu_bo_pin(), which runs before the kernel mapping is made, then moves
the buffer to a contiguous range, evicting other buffers if needed, or
fails.

v2: new patch (sashiko-bot)
v6: also ask for a contiguous buffer, without a fallback to system
    memory, squashed from v5 3/4 (Philip Yang)
v7: set the flags together with VRAM (Philip Yang)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7e2d9a0a2845..214d0d94b927 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1380,11 +1380,6 @@ static void kfd_process_wq_release(struct work_struct *work)
 	/* Signal the eviction fence after user mode queues are
 	 * destroyed. This allows any BOs to be freed without
 	 * triggering pointless evictions or waiting for fences.
-	 *
-	 * The grace period is also what lets kfd_file_get_process() test the
-	 * reference counter of a kfd_process that was replaced on its file:
-	 * it must start after the last kfd_unref_process(), which queued this
-	 * work, and end before the kfree() below.
 	 */
 	synchronize_rcu();
 	ef = rcu_access_pointer(p->ef);
@@ -1627,9 +1622,9 @@ static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
 
 /*
  * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
- * VRAM. This runs on system resume, when user space is frozen, so nothing
- * else writes the buffers. kfd_processes_mutex keeps the processes in the
- * table from being torn down.
+ * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
+ * down. Nothing serializes this with the ioctls that write the buffers, user
+ * space is not frozen on runtime resume.
  */
 void kfd_process_restore_cwsr(struct kfd_dev *kfd)
 {
@@ -1672,13 +1667,21 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
 		return 0;
 
+	/*
+	 * The kernel writes this buffer through a mapping that is linear from
+	 * its first block. Ask for CPU visible VRAM, or pinning it for the
+	 * kernel mapping moves it after the GPU mapping was set up, and for a
+	 * contiguous buffer, the pin makes it contiguous if VRAM is fragmented.
+	 */
 	if ((KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 2) ||
 	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
 	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
 	     KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
 	     KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0)) &&
 	    !dev->adev->apu_prefer_gtt)
-		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
+			 KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
+			 KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
 
-- 
2.56.1

