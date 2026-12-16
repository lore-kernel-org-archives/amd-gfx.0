Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9E0606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S1nryCI0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BF7A10E9C0;
	Wed, 16 Dec 2026 15:29:30 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010039.outbound.protection.outlook.com [52.101.56.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4D9E112A0E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:29:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VCRzCt3SyrRMN7dw4WBcHQTdRgCKKUrSTzlstbSIgpZI79fBNfbutGcdVr4FduTq67usqDp2SeFdzvN+q0It5crIXEbFIi8l54n8pftJX/UU6hBkEm9N8H+eysxl5xx+4UqSV1kNvppoyb8re98kAPNbk2kR+d/Bte5Dp+xFQIvVzek3wIS4s6YSVlf/NmFLKruLwx4PP3JjUqVYAy0bWWii9d61D+jWgAqW46kFt4ZdqB+c4prhcRzEshOVYFsYURgFmLSL5wxd5k4NnqsZ1Bev+cG8bai9eoKCGB1ehiUxE3+7RpJedUGVCZeaNmDKCVIzJUQgvErGiqai7Ez+Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9uJs3WYWoH6scACyI7v+HE2VP09Wj8OMpGajNTs92y8=;
 b=ZpZA2za2fEDLwgjXy8KJVRj7ecjbikhuIQk01zVpjRBVPEqMDwFqLv67XRkRQfMAldu/CQ1De/Z55aluUVeG2z2GB3//B75KA6mWNZlj0fypPUQbaecfowB146QHS0gljskUklQKPNNA1cmpy2KMmQCXr84tH7mbI5vCoJzM15X+E0/dHl9qPp41dZeIglw9ye0o4lkIwgUtR7Tx2PvoqzoG5WZcgXZLoVKpDFyvjyTkKWLKV/O6YS9Kd314V6f1m73rBVaP/akfAqCMEmrpFRoQwG3rNwtNHJfo7OFB7N/MCG024eXBj+Ep9crfj/zrB5Kfdil1tcck9yViHgwyXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9uJs3WYWoH6scACyI7v+HE2VP09Wj8OMpGajNTs92y8=;
 b=S1nryCI0K6TPUuB0u+ipA/T+9u7mgm43tVwZ8dIbwrrV/uFUkzDWAH0oAYzQfLT5YTy+PScDjltKcBgv4xm/ytpCy0OhF5m/YLXrUAN0QXamd3j3lNNYiRIQCGJikaKYOfoBGAFALeLZJC+bSFtcWCY4PQCTwa8brJh5xB1r52s=
Received: from CH2PR11CA0019.namprd11.prod.outlook.com (2603:10b6:610:54::29)
 by DS7PR12MB9550.namprd12.prod.outlook.com (2603:10b6:8:24e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 15:29:13 +0000
Received: from BN7PEPF000000AB.namprd05.prod.outlook.com (2603:10b6:610:54::4)
 by CH2PR11CA0019.outlook.office365.com (2603:10b6:610:54::29) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10
 via Frontend Transport; Wed, 16 Dec 2026 15:29:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000AB.mail.protection.outlook.com (10.167.245.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 15:29:10 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 09:29:08 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 09:29:07 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v6 1/3] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume
Date: Wed, 16 Dec 2026 10:29:04 -0500
Message-ID: <20261216152906.417388-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216152906.417388-1-James.Zhu@amd.com>
References: <20261216152906.417388-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AB:EE_|DS7PR12MB9550:EE_
X-MS-Office365-Filtering-Correlation-Id: b6d97aab-716c-41e5-cf28-08df5b89553e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|56012099006|5023799004|11063799006|18002099003|22082099003|261026121527099003|261026135527099003|261026140227099003|261022113327099003|261021133027099003|261021121427099003|261022105027099003|261026130827099003|261028144727099003|261021123027099003|261022115727099003|261021135927099003|261102123227099003|261009223027099003|261021130227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: YhboIfqtBy+M7znNxYSNlRZlv6HTwjCYPdbnaMJzlDhN1iaRh/zKiY6B343oDSfJV89euVSn0ttByor1UzPxs0B+/1z68x9K90o+Be8kkI8CyW4qEPUIA74/HEFJOC8ZDodZ90F4Rge1mfecBHfscpwqSYkPGGHfK5owAY8SguJDaPaLQCTxNDJIH3qvvlgAkWyx+dBvIygA+6yRICwfgKE/0OPMiikI/Y6j6VP72D8kKQ92XsnOjYAmZlEREpajMrTE1ymzGTMbRX4fUSP08VJ1E2D2O6x4iSXImHyczJScYBnVwRzRFOQPQCAF0bcQi7/YsRMyt8fDQ+70jjMU8/e9ngd7AAcyg9SX32tMXefq2B179jSfR+l9S9GtYDOdhj4nLQAWaA/ZBsOuxJjTaOySM7Wfz/sxRWfv82YK4XpzkIYOcgOSHmINwnS0nXHG40YFU37Q4UmE8PSbHSYnyOdSTXu2l76iJOnAyROcdVsxsPRHP+bE1sdsMChK9HFgOEYyY/XDL1XG8MOl7JbBkoNK7oeh5QBA86qMcNa9u/mECiAGJm++7RwS5EGxNjsRgS7kbyIskqh7PdSY/jHl/GNjm+apVtLrPnALGFZDx3suasX6L9KTYDjzYbikxx2Wln3ROGdMV44CzWsuhZeEYH5RlWyZhrKrI20znE8pBPSbo9mBENQSbcRMNLriXZSWapWU6n/8ab9ZHszEtZNBWA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(56012099006)(5023799004)(11063799006)(18002099003)(22082099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022113327099003)(261021133027099003)(261021121427099003)(261022105027099003)(261026130827099003)(261028144727099003)(261021123027099003)(261022115727099003)(261021135927099003)(261102123227099003)(261009223027099003)(261021130227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: n1WjgEIZ7skfkSbGC3JkX5Pxiivt9BlUfhkWPfClyOJr6bKhfuBYcQABJBfo93l8Vh71+XRkKeIATjilG5wAvRdrdF1/KHkRcAheubGaVavWQOBCOPhaPBYv3LRBDyCfn2ZFUhwd+x8QVqoOAdesHH/rCNQ/bBfzmhoOyAyBZmcUETg2nCPmDN72vkqV+KyIA6+LG7Bk3Urktc+v1OJolrZg2IwV5PtMISz0aiBkwvFrPhE8TcLxXUQthhIbqakCFEg1ZU516NvvduhZJs59ODOtDM+bdzaWqSoFu/C36hvvtXHkAH8oIWU28JObZ1snwIzKaHA/mc/7jP36ebUmfQtCokfawVNaoIZ2aXzFnaNl70Cx0ZOSkw/WZjMA9Br/8VzXuaoNSisBdf5Yct2RthMGjQFUUZ0C7R1y1qQnn1zvhJJxEqDIjfbXP2O//nk2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:29:10.8276 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b6d97aab-716c-41e5-cf28-08df5b89553e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000AB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9550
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
on resume, before the queue manager is started, and flush HDP so that
the GPU sees it.

This is done once per kfd_dev, for the pdds of all its nodes. No lock is
taken against the ioctls that write the buffer.

Runtime suspend loses the contents the same way, so rebuild on runtime
resume as well. Do not hold a runtime PM reference for it, the process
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

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Co-developed-by: Heng Zhou <Heng.Zhou@amd.com>
Signed-off-by: Heng Zhou <Heng.Zhou@amd.com>
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  9 +++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  8 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 86 ++++++++++++++++++++++--
 3 files changed, 97 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 22bc4643c8fe..18a9a560af38 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1134,6 +1134,15 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd->init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This runs on system and runtime
+	 * resume, and in the unwind of a failed suspend, where it is merely
+	 * redundant.
+	 */
+	if (kfd->adev->in_suspend)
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
index 7fc09674a3bd..0e41b9f566d6 100644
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
+ * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
+ * down. Nothing serializes this with the ioctls that write the buffers, user
+ * space is not frozen on runtime resume.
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
@@ -1623,14 +1691,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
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
@@ -1661,10 +1728,14 @@ void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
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
@@ -1731,9 +1802,12 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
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

