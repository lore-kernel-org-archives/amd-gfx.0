Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCBC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p6dQSptB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8541C10F596;
	Mon,  7 Dec 2026 18:13:45 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012007.outbound.protection.outlook.com [40.107.209.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACF9010F58A
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:13:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XKbp28knBgv7QOWYhiFckzAYE8A1X6PBcIZboz4dIiu9gPCdMwu4Ooo40vukWnP8sC5KY9MFC9FB+n5EzXctz1GFLPODL34ba++MalshMTybO4UJcQjTM/pY8PDw/Gvls4m5kNxdqUUhRzMR1JZ7U00HUEBUYTqFIQZA8dmMqaWk39CJ5l/m6klrkuKALGz/nJdO0AvCdzvTetZwIlafjMM/bMIbtwM963DbsvzyBDKVygePKW1gnHXOni/NyplLlWZhrID0SyIRwYqFkQrUoEPV/i2JBRhECo8hAw3WTvnfBBaf9uVeXIFWPrzTa6twB93lob9tQKztc1hP9+EIUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BCjy/oarJ4P7qazoQsTuLpVatfO1vybMEAjxiyVHEPg=;
 b=aHNl2Kb92pgRkc/guzHxZjBvCWTk0c0GqyY2YHvXsfGIoehJaQjvn/NQDAbOQ/B74Dh2jNkLCctg6jdZq270SFXIy9my7C27N9iQ37FLB5q39/b4RDQrwCshU7E50c/BvkDZlJjC27MgouEZMJnouw7aci9CA/4zCPSxIVQYA7iFcfo/v3slXcby6vKtT1urLgAzckCJ7MXYMbArgtqqWRac1Vo7p9dTXH4KW+Hyg29+a5WofbcbRCyWQqIweT+Aj9R6pnPrlufezvsFlkKKFZwgSY2EHfAllThP5SMqo5UtUFN4SJO4EPBCHO1xZtTfcfE/dnRibq+Ivr/X9J718w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BCjy/oarJ4P7qazoQsTuLpVatfO1vybMEAjxiyVHEPg=;
 b=p6dQSptBu3MLPeU4iJO7/U0ohUtyBceodJphuCx0v49PTeYw1vvIAbqwkwgQM1lKWf3Y9yAtoOjMuEWEjoQiVwYMDU2lBad1jskIqO6ADT7rV6y0A6qpLBhEomvMhDDTOZoMa2q7ARn7hkdhtB9V0f1GDitWMpTUdC1SaOOYyUE=
Received: from CY5PR15CA0201.namprd15.prod.outlook.com (2603:10b6:930:82::10)
 by CY5PR12MB6156.namprd12.prod.outlook.com (2603:10b6:930:24::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:13:31 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:930:82:cafe::9a) by CY5PR15CA0201.outlook.office365.com
 (2603:10b6:930:82::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:13:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:13:31 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:26 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:26 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:13:25 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v3 2/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system
 resume
Date: Mon, 7 Dec 2026 13:13:17 -0500
Message-ID: <20261207181319.4089368-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207181319.4089368-1-James.Zhu@amd.com>
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|CY5PR12MB6156:EE_
X-MS-Office365-Filtering-Correlation-Id: ea18794c-a8a9-4e59-3b8f-08df548dccc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|261026135527099003|261026121527099003|56012099006|261026140227099003|261102123227099003|10067099003|261028144727099003|261026130827099003|261021130227099003|261022113327099003|261021123027099003|261021133027099003|261022075727099003|261022115727099003|261021121427099003|261021135927099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: VDzknlKUjV9Wan6y/tXOnG1JCVHKCaWbuyYlIlZtnuLTQcMGrNCTjNy7BZ+02O8Phi20SEcKasgp1MKvxQiNGfiuLiQ6Mol0s0r+q+XvuxXL/O8j7iX1liYEy4r6pKfRsaKfpw95RwYLYAR6/dpUU/CYtXcSwYWHWrNnDMzBt0F7PUODI+wzZd9DI82uWUrKmzsAX04XYwcs1l/MDSOAA8J/aoYSaibGe8yTbgNLvksrKHteVdHSX61HuFPA04+VpXHJIROdytdhLv8MuiAVenlwrdosMBhZoZlSpMWgmR5Ca5e8gyLN9QXLDSU6gR4LkI+c3d404g+Bw1h79bRhzEPrRvldiTFvn3icnNOA61HEgh4DjI575guLiDz0IfI72nqA+G/Pru/opsoD93Qf+JzoIPyFpaQOqLxf6d1vB6wzGSMLZEtzGXgGyVGu3kqYBrXJ4I4SgD70F1ifrUa2lVwNJlcrCCIEAngvyC0edMSk5VRCupgoTdaovECGqz0CAdn/K/EUlp21Fz+SCq5Ro8nQhYWxE/Dq6t+ZIX7yR9kEuBHuP5mE91vRcKaXf6xwsIxl42DrWDCEwG4U+/6Gppn68+xgewqSL95PSV8xQnbUPyoj82xxdiAabONPeRYJcyOAwVUtWYnHtooOhUE94wtFZ+tuFOi4XzCvXPA+V40t50+weYxK2i2e8NR8FxR6qbZptr2LA2NqR9bySkdO+Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026135527099003)(261026121527099003)(56012099006)(261026140227099003)(261102123227099003)(10067099003)(261028144727099003)(261026130827099003)(261021130227099003)(261022113327099003)(261021123027099003)(261021133027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021135927099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qOI2dEb9RIft41wP3YZTF4JKKGa4viL9Gqi612hVgDhWYV05C9g2fF+6o7Er/WDWD2IRJ/xbB6Doz43UhgVxsnShBhBvoHNuSrp5vjtOO5XXTR0dOBACIYQnaD8J4clgEaQA7etiw4tiTpz9Rns9shpfEjgIrlc+wwwsfwvVkpZhRrXgNWzDKuLT+aL5J0VoljKBTdtnzuRtBd9txpw9eBltHs/vqutEqLCORk6pE8Dx5/so+p8aJ9f1p7+CbC015veDOnYtEVCDa5er6nwSvL7or0PNR01kBnKGDaESe6HAi3JtVz+zVuN2kUlZGVhyLRAwikugkc/OLERDm8XYM+Uut2VitjL0QwcaZqqx7yArIQjYDjz/10IBE++a8t1rC9lK/94DE70ARap21pHZkv8KqZK2OwpMwKaGeTMDTZlpMxA3GXaB0a7CoyjCRnws
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:13:31.1612 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea18794c-a8a9-4e59-3b8f-08df548dccc5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6156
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

This is done once per kfd_dev, for the pdds of all its nodes.

Until now the ioctls that write the buffer ran under p->mutex. The
rebuild cannot take p->mutex: it walks the process table under
kfd_processes_mutex, and p->mutex is already taken outside of
kfd_processes_mutex. User space is frozen on system resume, but not when
vga_switcheroo powers the GPU off and on, and there the rebuild would
race with the set trap handler and debug trap ioctls. Add a per pdd
cwsr_lock for the buffer, its mapping and the saved values. It is a leaf
lock, nothing is taken under it.

Runtime suspend would lose the contents the same way, so hold a runtime
PM reference from the time a CWSR buffer is placed in VRAM until the
pdd is destroyed, instead of rebuilding there.

The writes at allocation and from the set trap handler and debug trap
ioctls did not flush HDP either. Do it for a buffer in VRAM, outside of
cwsr_lock.

v2: flush HDP after the existing writes as well (sashiko-bot)
v3: skip the HDP flush while a GPU reset is running, walk the process
    table with hash_for_each() under kfd_processes_mutex (sashiko-bot)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  11 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  16 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 127 +++++++++++++++++++++--
 3 files changed, 147 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d..8dc48a1eb5aa 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1134,6 +1134,17 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd->init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This also runs when vga_switcheroo
+	 * powers the GPU back on, and in the unwind of a failed suspend, where
+	 * it is merely redundant. Runtime resume is skipped: a pdd with such a
+	 * buffer holds a runtime PM reference, so the device was never runtime
+	 * suspended.
+	 */
+	if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
+		kfd_process_restore_cwsr(kfd);
+
 	for (i = 0; i < kfd->num_nodes; i++) {
 		ret = kfd_resume(kfd->nodes[i]);
 		if (ret)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 8eac086aa108..c5cfd2d848fd 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -733,6 +733,21 @@ struct qcm_process_device {
 	uint64_t cwsr_base;
 	uint64_t tba_addr;
 	uint64_t tma_addr;
+	/*
+	 * cwsr_lock protects cwsr_map and tba2_addr, tma2_addr and
+	 * trap_debug_flag, which mirror what the kernel wrote into the
+	 * first-level TMA so that it can be rebuilt.
+	 * The ioctls that write them hold p->mutex, but that does not cover
+	 * kfd_process_restore_cwsr(): it walks the process table under
+	 * kfd_processes_mutex, where p->mutex cannot be taken (the Arcturus
+	 * debug trap callback suspends and resumes KFD with p->mutex held),
+	 * and it can run with user space not frozen (vga_switcheroo).
+	 * Nothing is taken under this lock.
+	 */
+	struct mutex cwsr_lock;
+	uint64_t tba2_addr;
+	uint64_t tma2_addr;
+	bool trap_debug_flag;
 
 	/* IB memory */
 	struct kgd_mem *ib_mem;
@@ -1141,6 +1156,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
 void kfd_suspend_all_processes(void);
 void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
 int kfd_resume_all_processes(void);
+void kfd_process_restore_cwsr(struct kfd_dev *kfd);
 
 struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
 							 uint32_t gpu_id);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 5dc657f32d38..0f1a132ade3b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1294,6 +1294,7 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
 		mutex_destroy(&pdd->doorbell_mutex);
 
 		kfree(pdd->vm_fault_exc_data);
+		mutex_destroy(&pdd->qpd.cwsr_lock);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}
@@ -1582,6 +1583,77 @@ void kfd_cleanup_processes(void)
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
+ * in VRAM the caller flushes HDP after dropping cwsr_lock.
+ */
+static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
+{
+	struct qcm_process_device *qpd = &pdd->qpd;
+	struct kfd_dev *kfd = pdd->dev->kfd;
+
+	lockdep_assert_held(&qpd->cwsr_lock);
+
+	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
+	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
+			    kfd->cwsr_isa_size);
+	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
+		     uint64_t, qpd->tba2_addr);
+	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
+		     uint64_t, qpd->tma2_addr);
+	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
+		     uint64_t, qpd->trap_debug_flag);
+}
+
+/*
+ * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
+ * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
+ * down. See cwsr_lock for why p->mutex is not used here.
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
+			mutex_lock(&pdd->qpd.cwsr_lock);
+			if (pdd->qpd.cwsr_map.is_iomem) {
+				kfd_process_device_fill_cwsr(pdd);
+				rebuilt = true;
+			}
+			mutex_unlock(&pdd->qpd.cwsr_lock);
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
@@ -1605,6 +1677,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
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
@@ -1613,20 +1696,23 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 
 	qpd->cwsr_mem = mem;
 
+	mutex_lock(&qpd->cwsr_lock);
+
 	/* Set up iosys_map based on whether memory is MMIO or system memory */
 	if (mem->bo->kmap.bo_kmap_type & TTM_BO_MAP_IOMEM_MASK)
 		iosys_map_set_vaddr_iomem(&qpd->cwsr_map, kaddr);
 	else
 		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
 
-	qpd->tba_addr = qpd->cwsr_base;
+	qpd->trap_debug_flag = pdd->process->debug_trap_enabled;
+	kfd_process_device_fill_cwsr(pdd);
+
+	mutex_unlock(&qpd->cwsr_lock);
 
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
@@ -1642,30 +1728,47 @@ static void kfd_process_device_destroy_cwsr_dgpu(struct kfd_process_device *pdd)
 {
 	struct kfd_node *dev = pdd->dev;
 	struct qcm_process_device *qpd = &pdd->qpd;
+	struct iosys_map map;
 
 	if (!dev->kfd->cwsr_enabled || iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
 		return;
 
-	kfd_process_free_gpuvm_map(qpd->cwsr_mem, pdd, &qpd->cwsr_map);
+	/* Hide the mapping from kfd_process_restore_cwsr() before it goes */
+	mutex_lock(&qpd->cwsr_lock);
+	map = qpd->cwsr_map;
+	iosys_map_clear(&qpd->cwsr_map);
+	mutex_unlock(&qpd->cwsr_lock);
+
+	kfd_process_free_gpuvm_map(qpd->cwsr_mem, pdd, &map);
 }
 
 void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
 				  uint64_t tba_addr,
 				  uint64_t tma_addr)
 {
+	bool flush = false;
+
+	mutex_lock(&qpd->cwsr_lock);
 	if (!iosys_map_is_null(&qpd->cwsr_map)) {
 		/* KFD trap handler is bound, record as second-level TBA/TMA
 		 * in first-level TMA. First-level trap will jump to second.
 		 */
+		qpd->tba2_addr = tba_addr;
+		qpd->tma2_addr = tma_addr;
 		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
 			     uint64_t, tba_addr);
 		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
 			     uint64_t, tma_addr);
+		flush = qpd->cwsr_map.is_iomem;
 	} else {
 		/* No trap handler bound, bind as first-level TBA/TMA. */
 		qpd->tba_addr = tba_addr;
 		qpd->tma_addr = tma_addr;
 	}
+	mutex_unlock(&qpd->cwsr_lock);
+
+	if (flush)
+		kfd_process_flush_cwsr(qpd->dqm->dev->adev);
 }
 
 bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
@@ -1726,11 +1829,20 @@ bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
 void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
 				     bool enabled)
 {
+	bool flush = false;
+
+	mutex_lock(&qpd->cwsr_lock);
 	if (!iosys_map_is_null(&qpd->cwsr_map)) {
+		qpd->trap_debug_flag = enabled;
 		iosys_map_wr(&qpd->cwsr_map,
 			     KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
 			     uint64_t, enabled);
+		flush = qpd->cwsr_map.is_iomem;
 	}
+	mutex_unlock(&qpd->cwsr_lock);
+
+	if (flush)
+		kfd_process_flush_cwsr(qpd->dqm->dev->adev);
 }
 
 /*
@@ -1915,6 +2027,7 @@ struct kfd_process_device *kfd_create_process_device_data(struct kfd_node *dev,
 	pdd->bound = PDD_UNBOUND;
 	pdd->already_dequeued = false;
 	pdd->runtime_inuse = false;
+	mutex_init(&pdd->qpd.cwsr_lock);
 	atomic64_set(&pdd->vram_usage, 0);
 	pdd->sdma_past_activity_counter = 0;
 	pdd->user_gpu_id = dev->id;
-- 
2.56.1

