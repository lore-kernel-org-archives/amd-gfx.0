Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A911606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lOijM4bh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2294F10F836;
	Mon, 14 Dec 2026 17:05:37 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 918DF10F83A
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oclpkAxB8k/br7mo4Z4nK7KkS2Aai//zRd/ltOIBGAr6Gs7xR2iWAVFa9XkFoP1XPGPQ7KDph6IQtC3+aiXbmgzTTJl2yQhfjvlo5LSOD81ob5Gat6ku2UVTckWj17GU8FLc938S57GZEIV2I7Wnkebc3fzpQEr4YotP2imGgHkYEVazAX6eYinWHsub5pC9mNXny2FjB7GvJTzcA4o7VSGBXlTixBAhpXFeuEJAMyKUSaGPi1ryXtSHlNgUw0jw8556WeTXDMJ7kno8yyJO0+iP+1TmIwHo6G2iQyDy0R2ofJ7OlvpOKTLIWA1xuO81lvdu3XgK2SPypUhS6YF6pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QEW9k+xij+Y7PXUUnaH42nNYkBgjNyaQjy5fQ/xzO7I=;
 b=yBxb72vi7FTTRNNqZUVVtvDmpBnnkkAq26KQ1Z6wFy/e4mq1ewkzHdLS3y7pBk/gSrkq7hPQ+5A0r90IXuYo7GOH3bwKl/s0LdVKvflRCwbRbM8jgeukm40wn3C3+s3sW2wJdY42kcFA2FCdHza4fWLnBBQfzWFy9OKqXO2mmbYHHINHPuMdC18vCjQh7I0wf7598T4T/wPM/x2vRHibZ/QnsqpZNr6EeLkShfM+PRWkHus7J7ljhnyKMiKAdkey8+wFY3ZWNkl6ZcgL1ySLgLeqiqD45ZfLt8vkGL6oRN4msVx2vjnUrqRR/R547fVH6ajkQlgE8Ocym+e+0vdPRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QEW9k+xij+Y7PXUUnaH42nNYkBgjNyaQjy5fQ/xzO7I=;
 b=lOijM4bhoR0KHYeI5UE6kpJYSW/W8eaRzsE3uC6YzcliLMujj8rsL4AUMVlsuCeVuEYHqaK7/5yw1zf1jsOqGQyelu2RNS0XKb7qcBYdF6TjpqZR3s5R3F+jqXzGxrsD/xVbKoxEw+FATuSQeLdluxp3yqOPwiUa29MK7hUvawo=
Received: from MN0PR04CA0025.namprd04.prod.outlook.com (2603:10b6:208:52d::24)
 by SJ0PR12MB8115.namprd12.prod.outlook.com (2603:10b6:a03:4e3::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Mon, 14 Dec
 2026 17:05:22 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:208:52d:cafe::af) by MN0PR04CA0025.outlook.office365.com
 (2603:10b6:208:52d::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 17:05:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:05:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:05:21 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 11:05:21 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v4 1/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system
 resume
Date: Mon, 14 Dec 2026 12:05:12 -0500
Message-ID: <20261214170515.383611-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214170515.383611-1-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261214170515.383611-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|SJ0PR12MB8115:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d4a6b37-8b15-499d-8651-08df5a047070
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|4143699003|11063799006|56012099006|5023799004|22082099003|18002099003|261021121427099003|261102123227099003|261021123027099003|261028144727099003|261022113327099003|261022075727099003|261009223027099003|261026140227099003|261022115727099003|261026135527099003|261021135927099003|261021133027099003|261026130827099003|261026121527099003|261021130227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +DjIqTnOXyxt0YmZ/KXRwAGmAHGh5JKYxO22XyQb+VWRBZW7ah5t2I9C7k0WR1/NcrMRBo1B1XwftTZMpqgNm0clW1XutONsaa1va2HstHCEj+UuvWy4xWmkEVnqdevpn+OlokHGYhnW0HAEJFQdSeBstqoiinSS0+CwvjMEvSTSw791+VafYNLHqshhTaiUUUGIheSVAGDivAf3AlgpBXr+hu+bizyqmLp+neYp5MHvb80v7lN6di8SswzZOdimV2zlwh7+GpJ0Uf+x0K50lpGvonkAcp2fhcNI0gQEan0C1AyOam2mzNv4dCjXtF2JIpdqt3isYw7H/5PBZRzce+mmHffu++KH9s1x85QlE9j/Gkx0ij9LQBwzWpHLIeOA+NWGEb/P3nGs8R8z9gYv07q8lHUfDgXA0XGqtDhfeInx8LZ5xSXqf7pYPY7uKsVEc9TcL4dnIHvvPvCxof6w63A2hGehUAhXQNpOMOYBQzpXwWzRxukfWFw+DYenIBZN3G8syX6fXMqtO3Fz8mKAuTx9+LgcJIIzASiHZdcJlcOp8gH9AmjpltJe4egKHCZ4qIb9PHof2SE/qNjb4OE7KsOVdHlzftoQbLg+OSL2Jq0dHRdTXM6rOw1HWWH8m8U41lED62DopIll+YIgWjlsrgwRpvYD0EvgNtuq6kY9RAB7WmmEYNdPKvYwBky1xC/kaK4CQAC3jIeDw5y3dbpNxA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(56012099006)(5023799004)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(261022113327099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022115727099003)(261026135527099003)(261021135927099003)(261021133027099003)(261026130827099003)(261026121527099003)(261021130227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YOVv+RCR6Ov6gWWWuaBOO2ivV59n3CQRu/OtOOjZAPMkdBRaqJS1nv4BSpwO+QaqFYsAf3S5d2Of+LSB6ZEplfrWwlyUILrRTHZdFSHX287Kq5zaIQwWA7GQWBHswKn643uKY69Gs895hmuTy7Q8s/ZqpAG6oFnO/nr67yBV1ECosvqslsMAWXKCEUFUQNiDQ5o3+I6+LO7G7v28PoTIgEzaUszpC6vxdac/kWvCmiIrmOQz6z8j2o3KjBJPi4UovI34wYJNZVlcRdqVlhJU8GOBVDzHvU4owvhkFfyB5bPGHgbptoBixXTBeP3xL4c6yzjL4GG8nj9JX4Wabk4rPozWNEUJj12ENF50vA0p2vU7ad0utmXTaTh1Pfm+Q4tG8Gyrpu4rmBCvqf9ZtXWmkLHoMKB9oZu4a+LDQ/VsT/0XFROiFt4cULBVA41F8S3J
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:05:22.2236 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d4a6b37-8b15-499d-8651-08df5a047070
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8115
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

Runtime suspend would lose the contents the same way, so hold a runtime
PM reference from the time a CWSR buffer is placed in VRAM until the
pdd is destroyed, instead of rebuilding there.

The writes at allocation and from the set trap handler and debug trap
ioctls did not flush HDP either. Do it for a buffer in VRAM.

v2: flush HDP after the existing writes as well (sashiko-bot)
v3: skip the HDP flush while a GPU reset is running, walk the process
    table with hash_for_each() under kfd_processes_mutex (sashiko-bot)
v4: remove cwsr_lock, rename tba2_addr and tma2_addr to user_tba_addr and
    user_tma_addr (Philip Yang)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Co-developed-by: Heng Zhou <Heng.Zhou@amd.com>
Signed-off-by: Heng Zhou <Heng.Zhou@amd.com>
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  | 10 +++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  8 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 97 ++++++++++++++++++++++--
 3 files changed, 109 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 22bc4643c8fe..b4a704bf0ca3 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1134,6 +1134,16 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd->init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This also runs in the unwind of a
+	 * failed suspend, where it is merely redundant. Runtime resume is
+	 * skipped: a pdd with such a buffer holds a runtime PM reference, so
+	 * the device was never runtime suspended.
+	 */
+	if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
+		kfd_process_restore_cwsr(kfd);
+
 	for (i = 0; i < kfd->num_nodes; i++) {
 		ret = kfd_resume(kfd->nodes[i]);
 		if (ret)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 10bb14b08824..ec20c7bbd410 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -734,6 +734,13 @@ struct qcm_process_device {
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
@@ -1142,6 +1149,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
 void kfd_suspend_all_processes(void);
 void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
 int kfd_resume_all_processes(void);
+void kfd_process_restore_cwsr(struct kfd_dev *kfd);
 
 struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
 							 uint32_t gpu_id);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7fc09674a3bd..2ffe247b0d72 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1586,6 +1586,74 @@ void kfd_cleanup_processes(void)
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
@@ -1609,6 +1677,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
 
+	/*
+	 * The buffer is pinned, so it is not evicted and its contents are lost
+	 * when VRAM loses power. Keep the device out of runtime suspend from
+	 * here until the pdd is destroyed; system resume rebuilds the buffer.
+	 */
+	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
+		ret = kfd_process_device_runtime_get(pdd);
+		if (ret)
+			return ret;
+	}
+
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
@@ -1623,14 +1702,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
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
@@ -1661,10 +1739,14 @@ void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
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
@@ -1731,9 +1813,12 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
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

