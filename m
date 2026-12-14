Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A78606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xP5JRBYd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA49A10F986;
	Mon, 14 Dec 2026 18:50:46 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011014.outbound.protection.outlook.com [52.101.57.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BC8810F927
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:50:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXXHbWmraMRK+VEtRCgJwHzgxDAjdpDw5+A3wcEmhvR+lB+Sxt5xYwQWTDG8k7HKO8LD+3vw86+XsZs5d7xI3sAA0M4hsgbVRCu0pV4eSjrTnEcbkIzptcgxFEL63bXXvcrO1ksNHBPrW4/A1sTId3uuZg3Ryz4ePo7erf2Xc4eqVaholyHNx559JW1zy63P3mWt4uPNJj8J4KQvhPcvJBJuHasXDcdAVyqjaz2i482G/G7ZRmr4o81luJ9aBvLLLfY1T577TB4jGkTJbXOg4PwvFyx5XTtL0zi8NAeXHW8K5Ht/3JxcIGRPtd/DK8TBwpnh6CQub0kpuTGn927W9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QEW9k+xij+Y7PXUUnaH42nNYkBgjNyaQjy5fQ/xzO7I=;
 b=TRIFKNnXHVLq/hbzEvo5Cc+XQh0Im6cSi4sCp2Av5eUeQoGBengemQvW4Rk+Bx+G0B4uoqZ3YOFiQU/zfFx9a0T+17j3eI94wO4xiqeq7JaKBuGFCkBTo+nVVHFxIR0z+CD7FZh2tbnQz9evqpGFhH5PPi46gLrLRWS7O8wrFAFqjAp+67GjsBOyjyyQpDpM4cvoGVZYyiALavhR/PQ7HoHUaDjoji7dekO2ggMmKHMVdhzubf7uzvXSo4rbpx7RU5nuv9IHlSXvkwrIOgr4karC70Q+wIY21JmojVH0M1nLMM4snJgKRCxQvtXRgJzmxfuTy2XuzlsPsnjLK0zn2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QEW9k+xij+Y7PXUUnaH42nNYkBgjNyaQjy5fQ/xzO7I=;
 b=xP5JRBYdwfDzptIBPxxZjz4ZizuRo6uEyEhYg5AY5CekZMyoJTbogmPCzajZM4g1UMogCneBVJX3pJYQ7y/EqRWd5QbROpmkj/MRxeusVTNuEIKARFeGcRlEbqLZbTh4HRwFJjaj4jt9RS7gsKb4rhQnTjQ81skVdFH4eEOiv+k=
Received: from PH8P221CA0048.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::29)
 by DS2PR12MB9663.namprd12.prod.outlook.com (2603:10b6:8:27a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 18:50:30 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::ad) by PH8P221CA0048.outlook.office365.com
 (2603:10b6:510:346::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 18:50:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:50:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:50:28 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 12:50:27 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v5 1/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system
 resume
Date: Mon, 14 Dec 2026 13:50:24 -0500
Message-ID: <20261214185027.390012-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214185027.390012-1-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|DS2PR12MB9663:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e296ea8-fddc-4dfa-4371-08df5a132069
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261026121527099003|261022105027099003|261026130827099003|261021133027099003|261026140227099003|261022113327099003|261021121427099003|261021130227099003|261022115727099003|261026135527099003|261009223027099003|5023799004|11063799006|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: GFgS8y09GIQRctbLRsllXcQahYQNK+pRvkhCcaEFRVP3DMQW8Jj9lT+HN54wOrImHvuURsXg6N4dFiy5eVUD1059ZYJh29S0mUkfBOvuOzdh7mbqgjND9svVGr3rOakiyFAxVao4DFBX9RcVpFMZ4EKBTTCYY6VD7nNxOyZRjvV0Q559tTXWk3YUJvNHJtOVO61Fs74OXj9RGONsoiYIlsUCTKRRD+DK6p+HaFceQM6R2VxAQ95uA5zVgYN7t37nxk2aZZnDnN88gbAcZtwltWukLwCjbd45KJ/juPwSqsLuuFrOfDHN0StsgekaF0T93EPB0HoXiziSCT3dNCPqmTLwGyHoWky4zikJ0Vy6r8NUza9CC9gEw8/X5YswA8GbT92j5KVQScX4m6+hUrP7ndvQyeDg+N3WwyN4SGiq15aW+uncDL47mQe8/tiIYMumJyYUwznmjPu2y9kyvxSK1yfL5BqXQZVJDR7JMnWW9wykzSuaI4XGPJymiqtQoQtKYbFlYL2+axm8WdlQ2zO4tHVAJyCIoxzzELcKdTGhlTGphZ/pSjv2/JzTen2j/JJuq77c4ERVRIZ3v3IIKBBl+wZmNnAEJxZsHhD4k/jhL/o3hEhx36Z8ZaoaraAFBxVFIHgXNIUR8YbCR6oi4LmgHYyCYRtwkTcsjGbWR2KZipTq1T9TIv+TjZbBl8HNZqOyDrXkHQlijxEW1Ljg1LD3Eg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026130827099003)(261021133027099003)(261026140227099003)(261022113327099003)(261021121427099003)(261021130227099003)(261022115727099003)(261026135527099003)(261009223027099003)(5023799004)(11063799006)(261021123027099003)(261021135927099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gIipEgklyg1KZbSzrQ0eXj43RwgTPPfgyr9BGR36/V0y4+QqIF5pATQfIxeuLfR117Mzu/OMCSXcpx8llEPl0Ywh91uR9tJB56DjR5HinhB4kfpWUUPZ5ZWk+oecq5MKt1E1T7akTn3nTpkwq+21uinzeXSQw558P7ESfNucSXowInJd2UCGLFe3OUHkjyH5ZhOif+xRLPvUB2Wqyo6+smCGIS4y6vUIqVX4vAmzIaEefmVZjbT72zPFSwQGADVP9hYcWy1RfE870N+4fSXwmix8jWg0WbV1B5a8HMAwz1zFYuvr2UAStQAVsZ6F7+WD0zURdYEL4LvPrGUNjfaIXRR8kGniXODNtX5GkXw9cGzNETJlQFTdqODdfYGveEYZ5sSXt1nrPXpkM4Z8u41WnIRohiVP63Pcicvbf9GtcbOX4oQnGtav6Gw7Tw9ROy0U
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:50:30.3469 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e296ea8-fddc-4dfa-4371-08df5a132069
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9663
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

