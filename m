Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DE6606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tjAMvjt4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE6B210F0FC;
	Thu, 17 Dec 2026 22:35:19 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012002.outbound.protection.outlook.com [52.101.53.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AAE411345A
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:35:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rtf0rSIOxsxQ/N2jgDQhJX8VODH3mGbyFGV6w3EaFyZ1zlSHmhvjUYjyij2+6/uIJGpdUJOEmEcHg56Jfza+EVTksK/2OCf+b5rR64maGuYnRSQc2jfKXEAyaUlEJubNxiSZbSOdy4CjKOG9gIHjxGKkaobjBlXlfnRkRLAEBg/bespMaviqfvIa4vflmC4SOlaHIhgTcTka1ohDo1HmeVqIB3yT1Al9ok4lnTwqgxfVIOD0MfC7WCU7EyWnl2aslraScWg/oIqDlEJlyWD8628wSVnVeHnKLQenMJek/qBcNufaLvO1Cb9ABZr1UI+KJAPv1Q2FYCFjemIxbABoGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zkL4a2SLA7qXkUYNRuOBe1Q6Spew+GTC1bb+WCKmNg8=;
 b=VBVAPg6p5liawhDVEO8ijf1TU7YS+9AyZL8z5OTe0VCKVvz/P2M796WvfAJIr5sipfBr2gqpVdGbSvwSlQuBY7m4NDT4SggkDPrVRCj2wpoEBK8M4y7WSZCTkA8ZSFvFYtbk4xEGW5sQhxEBw7EMMGbIQIW7sU89Pn7PY6kyvXJkb8eRE1qYnTmfy8kUfF4RGR/4VtTmFEe6pxMu86jkvGJUG6K2IMS56ADvnEh4H7zOr2OE2mDHNyHR6pQr/3DLw9+B1bM0kJFYAAusMsHc/JqmOcLCCuoL2qdKPtuWskXk6Y4j23c7wF/IDy3eJUHRJL9QXAEN2EjbHHLzpSuWHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zkL4a2SLA7qXkUYNRuOBe1Q6Spew+GTC1bb+WCKmNg8=;
 b=tjAMvjt4pFxkj1q+HHKkQmu0NKM4E53UDzRaLpejBwJWmBYJUcBMhWUGvyAblqzINrM9rd/jsqO/nLvjTCufDavuvnB/XXhNCm/8cUvU2v1RSor0/dUyErHZM7a29/1BPcSvwTPveVNlxjl5TVScuRb9yIm+08dm1+T4HLw3f1s=
Received: from CH2PR07CA0059.namprd07.prod.outlook.com (2603:10b6:610:5b::33)
 by CY5PR12MB6034.namprd12.prod.outlook.com (2603:10b6:930:2e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 22:35:08 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:5b:cafe::4a) by CH2PR07CA0059.outlook.office365.com
 (2603:10b6:610:5b::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 22:35:08 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 22:35:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 16:35:07 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 16:35:06 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v7 1/3] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system
 resume
Date: Thu, 17 Dec 2026 17:35:04 -0500
Message-ID: <20261217223506.462594-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217223506.462594-1-James.Zhu@amd.com>
References: <20261217223506.462594-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|CY5PR12MB6034:EE_
X-MS-Office365-Filtering-Correlation-Id: c425e156-e41b-4f89-c9c6-08df5c8e0115
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|11063799006|5023799004|56012099006|261009223027099003|22082099003|18002099003|261021130227099003|261021123027099003|261022115727099003|261022113327099003|261022105027099003|261021121427099003|261021133027099003|261026140227099003|261026121527099003|261102123227099003|261026135527099003|261028144727099003|261026130827099003|261022075727099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: xpGAmB5bS1Yo7OqwUFvJQwZnflfEuAxQI5GOp+PeLTRhCw/mAwdddT6ho3Ii2jycJK9gOmVOdHAlj1C/GUAM2E5ZRe/1qam+rq0I1ELWAgjV5R869JPv2LNu4TPKHMwn381M9OKkzjWMqItJHmq3a7YMtJ0uTl1LwYbUHT4msF6TfuU61KkhV6Cmq52C8QUuhneBnvYKWRrAzBJvx54EWJtXI7NqrQFO/ZDVJpqhs+DB/lyzB2sB5mf/fEEKapSYy9uzicXyv6ENdYu0aCp4K4YIBbYlR6CBYBt13CBPJl77JC8cWAvsZKtma/Yi/lXQSUt/+mwp2aPR31yU8sY1OOxK1dobblaUQIIekTcKoMTHW4Do6upC9RYLr31ik5odQKfNjhLVHZsJ4DQpnZ7iQxJ6HmozIwpdEOISjdunJOSXMkqV9crQyOR679DFu+tcbUU5GFam46VgDL6dI2WlJl8Ys5HGzRlnRX3Zm+E433mOeFYOhoCQ3DU/wzp96T5cXzZn6upffAqyS12O4e8bVijNbEaQdJPsGmQOwudDXVcHPrgaNtd+yeb3z2yvSxbKI+GdgrZ+MDOQb9zx7HKZbp+yfrBjAXUY7+TygJF4RFa5YcxpUR63n0GxJrVI3JuwLHDe3wnSTEn6kbMicK10mX776MagFUQaUy2ASxqj7sJUxtJYEmIDlDx2C1LDsV9HSKOh+JuxZ/cdAcZa2FEbWw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(5023799004)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021130227099003)(261021123027099003)(261022115727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021133027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261026135527099003)(261028144727099003)(261026130827099003)(261022075727099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b/Wi4TcztEPil/eT4Y3W7bxO7HZO44yUoEBodlcYCanFobDb0CCTZBb255GkaYyFl+1eZzDpbAY4fXQkM2vPUu/PiuzXIXaovG0ynqQHNjmShRZRcOWyj880p0dE957N/RDbtq8qXXbuc1YX98TATyYYBFHmlmRovrTv8uHcoWGv5Tu5QU+YhPGTLjGaGTkMLexGFS5YZqQO/v/R1PXDwfjuw7SsKFbuSqsp2j5H62ibUVaSznAnAnPUGsXiwyxlvh/XtoNnA7Z3QrqhroPC8kg5ANu7wxJdNSUy28nNi4yfkzIeo3jiD+DjAWjG3MIwLgfcwrK6HGWEc5XCWGPfWZZNj0cAdliBPnebNPOlWQmj+R9fXQY2vNYIbY1AAwyx+vqHyZA63K2jXHXknN24+E2yXyqERVg83EpgBnP/oi44jJrroTeRX28kU3GU5bLZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:35:08.2570 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c425e156-e41b-4f89-c9c6-08df5c8e0115
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6034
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

The CWSR TBA/TMA buffer is pinned, so it is not evicted on suspend. When
it lives in VRAM its contents are lost once the GPU loses power, and
nothing writes them again on resume. The first context switch after
resume then runs a garbage trap handler and hangs the GPU.

Only the kernel writes this buffer: the CWSR trap handler, the
second-level TBA/TMA addresses and the debug trap flag. Keep a copy of
the three TMA values and rebuild the whole buffer from kgd2kfd_resume()
on system resume, before the queue manager is started, and flush HDP
so that the GPU sees it.

This is done once per kfd_dev, for the pdds of all its nodes. No lock is
taken against the ioctls that write the buffer: user space is frozen on
system resume.

Runtime resume is skipped, VRAM is assumed to keep its contents across
runtime suspend. Do not hold a runtime PM reference for it, the process
takes one when it binds to the device.

The writes at allocation and from the set trap handler and debug trap
ioctls did not flush HDP either. Do it for a buffer in VRAM.

v2: flush HDP after the existing writes as well (sashiko-bot)
v3: skip the HDP flush while a GPU reset is running, walk the process
    table with hash_for_each() under kfd_processes_mutex (sashiko-bot)
v4: remove cwsr_lock, rename tba2_addr and tma2_addr to user_tba_addr and
    user_tma_addr (Philip Yang)
v6: rebuild on runtime resume as well, do not take a runtime PM reference
    (Philip Yang)
v7: rebuild on system resume only again (Philip Yang)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Co-developed-by: Heng Zhou <Heng.Zhou@amd.com>
Signed-off-by: Heng Zhou <Heng.Zhou@amd.com>
Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  9 +++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  8 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 86 ++++++++++++++++++++++--
 3 files changed, 97 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 3d49a4d3b744..ccfbcd1925c9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1132,6 +1132,15 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd->init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This also runs in the unwind of a
+	 * failed suspend, where it is merely redundant. Runtime resume is
+	 * skipped, VRAM is assumed to keep its contents across runtime suspend.
+	 */
+	if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
+		kfd_process_restore_cwsr(kfd);
+
 	for (i = 0; i < kfd->num_nodes; i++) {
 		ret = kfd_resume(kfd->nodes[i]);
 		if (ret)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 07dd981b6498..ff5713510ac1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -731,6 +731,13 @@ struct qcm_process_device {
 	uint64_t cwsr_base;
 	uint64_t tba_addr;
 	uint64_t tma_addr;
+	/*
+	 * What the kernel wrote into the first-level TMA, to rebuild it: the
+	 * second-level trap handler set by user space, and the debug trap flag.
+	 */
+	uint64_t user_tba_addr;
+	uint64_t user_tma_addr;
+	bool trap_debug_flag;
 
 	/* IB memory */
 	struct kgd_mem *ib_mem;
@@ -1139,6 +1146,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
 void kfd_suspend_all_processes(void);
 void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
 int kfd_resume_all_processes(void);
+void kfd_process_restore_cwsr(struct kfd_dev *kfd);
 
 struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
 							 uint32_t gpu_id);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 6bf9d93ab512..7e2d9a0a2845 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1591,6 +1591,74 @@ void kfd_cleanup_processes(void)
 	mmu_notifier_synchronize();
 }
 
+/*
+ * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
+ * HDP anyway, so skip the flush while one is running.
+ */
+static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
+{
+	if (!down_read_trylock(&adev->reset_domain->sem))
+		return;
+
+	amdgpu_device_flush_hdp(adev, NULL);
+	up_read(&adev->reset_domain->sem);
+}
+
+/*
+ * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
+ * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
+ * in VRAM the caller flushes HDP.
+ */
+static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
+{
+	struct qcm_process_device *qpd = &pdd->qpd;
+	struct kfd_dev *kfd = pdd->dev->kfd;
+
+	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
+	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
+			    kfd->cwsr_isa_size);
+	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
+		     uint64_t, qpd->user_tba_addr);
+	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
+		     uint64_t, qpd->user_tma_addr);
+	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
+		     uint64_t, qpd->trap_debug_flag);
+}
+
+/*
+ * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
+ * VRAM. This runs on system resume, when user space is frozen, so nothing
+ * else writes the buffers. kfd_processes_mutex keeps the processes in the
+ * table from being torn down.
+ */
+void kfd_process_restore_cwsr(struct kfd_dev *kfd)
+{
+	struct kfd_process *p;
+	bool rebuilt = false;
+	unsigned int temp;
+	int i;
+
+	mutex_lock(&kfd_processes_mutex);
+	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
+		for (i = 0; i < p->n_pdds; i++) {
+			struct kfd_process_device *pdd = p->pdds[i];
+
+			if (pdd->dev->kfd != kfd)
+				continue;
+
+			if (pdd->qpd.cwsr_map.is_iomem) {
+				kfd_process_device_fill_cwsr(pdd);
+				rebuilt = true;
+			}
+		}
+	}
+	mutex_unlock(&kfd_processes_mutex);
+
+	/* The GPU must see the CPU writes to VRAM before queues are mapped */
+	if (rebuilt)
+		kfd_process_flush_cwsr(kfd->adev);
+}
+
 static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 {
 	struct kfd_node *dev = pdd->dev;
@@ -1628,14 +1696,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
 
-	qpd->tba_addr = qpd->cwsr_base;
+	qpd->trap_debug_flag = pdd->process->debug_trap_enabled;
+	kfd_process_device_fill_cwsr(pdd);
 
-	/* Copy CWSR ISA to buffer using appropriate accessor */
-	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
-			    dev->kfd->cwsr_isa_size);
+	if (qpd->cwsr_map.is_iomem)
+		kfd_process_flush_cwsr(dev->adev);
 
-	kfd_process_set_trap_debug_flag(&pdd->qpd,
-					pdd->process->debug_trap_enabled);
+	qpd->tba_addr = qpd->cwsr_base;
 
 	qpd->tma_addr = qpd->tba_addr + KFD_CWSR_TMA_OFFSET;
 	pr_debug("set tba :0x%llx, tma:0x%llx, cwsr_map:%s at %p for pqm.\n",
@@ -1666,10 +1733,14 @@ void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
 		/* KFD trap handler is bound, record as second-level TBA/TMA
 		 * in first-level TMA. First-level trap will jump to second.
 		 */
+		qpd->user_tba_addr = tba_addr;
+		qpd->user_tma_addr = tma_addr;
 		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
 			     uint64_t, tba_addr);
 		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
 			     uint64_t, tma_addr);
+		if (qpd->cwsr_map.is_iomem)
+			kfd_process_flush_cwsr(qpd->dqm->dev->adev);
 	} else {
 		/* No trap handler bound, bind as first-level TBA/TMA. */
 		qpd->tba_addr = tba_addr;
@@ -1736,9 +1807,12 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
 				     bool enabled)
 {
 	if (!iosys_map_is_null(&qpd->cwsr_map)) {
+		qpd->trap_debug_flag = enabled;
 		iosys_map_wr(&qpd->cwsr_map,
 			     KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
 			     uint64_t, enabled);
+		if (qpd->cwsr_map.is_iomem)
+			kfd_process_flush_cwsr(qpd->dqm->dev->adev);
 	}
 }
 
-- 
2.56.1

