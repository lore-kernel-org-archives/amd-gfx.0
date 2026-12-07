Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA07606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4PlWACAS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CACD110F458;
	Mon,  7 Dec 2026 16:09:25 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012062.outbound.protection.outlook.com
 [40.93.195.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0171A10EA5E
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:09:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZn0kEsKX5Qwuu0H1MUragPyY8Fmu5c1oTJRHcBZ44w+4SVVQ5DyO+KHLRXnbvWapanA8Y0cNQYPlkeMyDpjslgnWIcyvpNHanmtXCTRKL6TWpbrjUDyFMOVDorhDGEUVnZJIvxKwKS17+qJrOQrOcI9kxLKf4aR0jZ64pq8NYkvkNlAxaGLwxpO8SuPSq4JsqPbJ46ZqfycUjaeKCACiBi/H311VOHgw3KVJQP8ymBDK864p2tm8lvTaC70EMuXl/7a3V7+rNwRnzXxnftR7IUw3s02YHk58ts7lxONbQ3kUWDUzEGm10THG2zsfv6Lo32fLLgkqcEYbJvffhvXvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i6XdhTNQdnJAxkPp+P/sGk4LgT/2s2h7ne6KaF7vgIM=;
 b=UpupnzIILx4VX8JcKLctTpINkTIzOsLPf0/bYr6131FHf45e0pySCDZK7NhwYx/1d1vCJuOTPyMceTCXxsGhTVYBL3uBYg/JPuqSkVUB3AfK8k1EbkCGF6Y2IgNu4t2Srz++4Q5Xkshzknw8tr5OjXlP7YWbGoXVba0T5CsFIufQUtptfvWiRvdNjaGFCaKJnR2FattbhO9OVvqRVUGMyvdVp2n+4thvOCELh9pn1XZKK9cv3RmWwFZuej3BZe1sH9Ufx6jclzlxOF1uyfxDfEzgWtaVlXxkt3o7/Huwmoxaf/SOm1lYeuoJtMVntmZHKqUb9mBR3nenWIeeLEw+sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i6XdhTNQdnJAxkPp+P/sGk4LgT/2s2h7ne6KaF7vgIM=;
 b=4PlWACAS09VvF13+zURa1vwcmcKynIW/FFtNyAI2X8Mn9Nx8bLFHuxc3tuBMY3oBssA0MsZrbYzes3PxT09GlCvNS9pm5VpGV6fic8Kyp3h4DjzkU2CnTv6wijj2Th6BGwdq5O7xC0b8Yc/HJVuCKv65CretI/fRdR2XeXImt4I=
Received: from CYZPR12CA0006.namprd12.prod.outlook.com (2603:10b6:930:8b::22)
 by CY1PR12MB9628.namprd12.prod.outlook.com (2603:10b6:930:105::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:09:05 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:930:8b:cafe::9e) by CYZPR12CA0006.outlook.office365.com
 (2603:10b6:930:8b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:09:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 16:09:02 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:58 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:58 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 10:08:58 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH v2 2/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system
 resume
Date: Mon, 7 Dec 2026 11:08:50 -0500
Message-ID: <20261207160852.4074298-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207160852.4074298-1-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
 <20261207160852.4074298-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|CY1PR12MB9628:EE_
X-MS-Office365-Filtering-Correlation-Id: a94bc0ee-a76d-468d-2db0-08df547c6945
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026130827099003|261026140227099003|261026121527099003|261021121427099003|261021133027099003|261021135927099003|261021130227099003|261021123027099003|261022075727099003|261022105027099003|261022113327099003|261026135527099003|261028144727099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: lFVPWV1cxmltGb+uMmriTuOCJyfyELW8i7mN/WarNRUMEP1Foa3533+2knNNStji8lEuJUgGoKZ5JIQyyKguVvqGvdckLONFrcCzzkWXL0UVykXjN6+MYGlDdlgfIxk4mNLLfBI2aY6p508mSP33d/bGgJ7xwC1UViW9MR5GOQoXvBgmoCgRKNgt9M3TMW8J3tyte2RdCrh4n7mRGTKkX61x/LgWBVXZK/iCuRTdXxv4EXpKKjIlTZK6LNe1Yf6Fn5RCfTVqf2rY799ncgeqdAC/4x7YGU9j3g4T6PcZg1BWJHPsDTctAXEPvEj973K+9BSkb4HJCfWvfNAQH4LGPzi4x3+3g4uvRdj3BbjAGXeHJe6FV/JG2d6fFcdbROLe07iCLwM2FJ7UHzSth78Zpv34pAAXpjeZLkssPmk4+cV2G1JoknmiOYPsx85/G8VbL3ZXIWi+hL7Lkdo4VuryDrmzWWSqddFudWMUznn7pgsJQrcxasY0bCtQvcov/kQ8uAXt1PcN5v8nBvjqUi99oiQ7o/D4uvzs0KiBCmqzzDQYbRbqJY4j9npHwnUaiaIvlxdEq/kjJbzzHQ0480uJbdosdcWoAsRGJ3qDfVCVtEA6iahWkyuT4kD8HWTrvJsSQ1fICLiSnMiR1sQ3E+JQKfkVharh7x62I1XOPYsI4WETFz468R9vzJ58+LgehEkSNl6zAUGpksae3Aq9ojMJKA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026130827099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021133027099003)(261021135927099003)(261021130227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026135527099003)(261028144727099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uL0OpddNYh3dvz78uywcb0A/XqGheX5axostnRc6fH2aaugaZDVrtjzQgCHIrvm1iYiOlaA5OCp9tXhaGq70UbMa5EGRXQXgRN+T3Nb/tzpZzBPOwC3TpC8tJSUYS+1WPz/SSpGIR6DCJqqF4R+h2ecLSt+1tSRnbM8VoDMXI73nDPpTNB7eTiI8PfTtfW2FqOaCoiUiDa6i3EbeOKZSVUGc0J4lcXw6FCCvGU7gA+JF+hHuiTW2Xt7XmiKAue9HcGmLXTD/CSaT8BNd2JEszQEZRip/S8HVgJuN10G1Z9IogHqCo7r21+glqYHuocHQu2mvGO20Ngh8v8IqcbAfXsPolHkHYttXbtIGf5UzWX0JE9a5JavJinvSCFs6B4XYy1eVFFg01NsdPp6IOckiV13ZE9K0LITLrCEJz5n3QTmjM8qd1icxWrNjpDg1Lkgu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:09:02.8149 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a94bc0ee-a76d-468d-2db0-08df547c6945
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9628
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

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  11 +++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  16 ++++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 116 +++++++++++++++++++++--
 3 files changed, 136 insertions(+), 7 deletions(-)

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
index 5dc657f32d38..e52a98248029 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1294,6 +1294,7 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
 		mutex_destroy(&pdd->doorbell_mutex);
 
 		kfree(pdd->vm_fault_exc_data);
+		mutex_destroy(&pdd->qpd.cwsr_lock);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}
@@ -1582,6 +1583,66 @@ void kfd_cleanup_processes(void)
 	mmu_notifier_synchronize();
 }
 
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
+	int i, idx;
+
+	mutex_lock(&kfd_processes_mutex);
+	idx = srcu_read_lock(&kfd_processes_srcu);
+	hash_for_each_rcu(kfd_processes_table, temp, p, kfd_processes) {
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
+	srcu_read_unlock(&kfd_processes_srcu, idx);
+	mutex_unlock(&kfd_processes_mutex);
+
+	/* The GPU must see the CPU writes to VRAM before queues are mapped */
+	if (rebuilt)
+		amdgpu_device_flush_hdp(kfd->adev, NULL);
+}
+
 static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 {
 	struct kfd_node *dev = pdd->dev;
@@ -1605,6 +1666,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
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
@@ -1613,20 +1685,23 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 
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
+		amdgpu_device_flush_hdp(dev->adev, NULL);
 
-	kfd_process_set_trap_debug_flag(&pdd->qpd,
-					pdd->process->debug_trap_enabled);
+	qpd->tba_addr = qpd->cwsr_base;
 
 	qpd->tma_addr = qpd->tba_addr + KFD_CWSR_TMA_OFFSET;
 	pr_debug("set tba :0x%llx, tma:0x%llx, cwsr_map:%s at %p for pqm.\n",
@@ -1642,30 +1717,47 @@ static void kfd_process_device_destroy_cwsr_dgpu(struct kfd_process_device *pdd)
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
+		amdgpu_device_flush_hdp(qpd->dqm->dev->adev, NULL);
 }
 
 bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
@@ -1726,11 +1818,20 @@ bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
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
+		amdgpu_device_flush_hdp(qpd->dqm->dev->adev, NULL);
 }
 
 /*
@@ -1915,6 +2016,7 @@ struct kfd_process_device *kfd_create_process_device_data(struct kfd_node *dev,
 	pdd->bound = PDD_UNBOUND;
 	pdd->already_dequeued = false;
 	pdd->runtime_inuse = false;
+	mutex_init(&pdd->qpd.cwsr_lock);
 	atomic64_set(&pdd->vram_usage, 0);
 	pdd->sdma_past_activity_counter = 0;
 	pdd->user_gpu_id = dev->id;
-- 
2.56.1

