Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6695C606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iwiq6iFw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED72C1120A5;
	Tue, 15 Dec 2026 16:35:36 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010070.outbound.protection.outlook.com [52.101.61.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECC851120A5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:35:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lLkAKIc4/PVh4qLH1JO3wfzQQT/SL4UpSedbORdnOVkE07wjU25vbvRzhtv5mxstc3B+tf1T2mAFTUIcLYY+voByuq7EmKCUOWCLHFB3SNfHuBbBcWwc6QlRRP2Ylf0M5htMQrJikuQdJOcETj+HgCmzAi4qyI5Y4rZu/njyLwsigedlAf5xkFdV9156eBatP7Q1tX9Oq/DUdY/5r03mH4vWsXS2inZUpX4RNUoGGUG07TzObx+3/wsYnNIso6oozRydfBxCujbU1knXqP/7MgETsCDpKnkOaDWskQXiY5uUb+u0DHrvvYJYHKrlVownnfq+EIigdZPvN9MaUtJDoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=BfHEIuKQKwS79J0CuMYBpwnR8BRJnn8Bi4ob0fcBNcq7rAw+cv2JUeR02EhmahbPVCSDjPcbO2kD3RZcfoKkC61nyjyMW/YQtrxVMe5x3OaaYerzHE5+5QRgS+WP+tjFdh/BRZn1ofdQR+6/wSeSyeMhT7ZqH38ITudWZPsRm1EBaxiLOEG2r7YkFU56ofdSw61y8OTuqIF8K36KsSfXucnaYtzTQTJD2KUI8/0g2WJjKTH4aIkngSiAVguIvl87USHC5p4c2SSPVi5E/wzFuONoxWtFQyGepGm9F0mqTdLMewnmOhYs+7Qzj+4SDhNPV1cVGVkfbiHoNycRrrCmfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=iwiq6iFwPc89U2iB6qRsloeZHEOa0vBWM7aOOi7gJVnMGzdrDSI7SXpWXPSjC3pwEz6D7dZgHvliJFgc1HUQWLjbsHOsp0aRq5YQHai8o70pONrWEQh50ON05VdHOsVXGVHRVy2pOqNldc+AvwHRTZOPEHijki5Na+wKgYpQDaY=
Received: from PH7PR02CA0013.namprd02.prod.outlook.com (2603:10b6:510:33d::21)
 by MW4PR12MB7014.namprd12.prod.outlook.com (2603:10b6:303:218::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:35:20 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:510:33d:cafe::92) by PH7PR02CA0013.outlook.office365.com
 (2603:10b6:510:33d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:35:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:35:20 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 10:35:19 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Subject: [PATCH v7 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Tue, 15 Dec 2026 11:34:53 -0500
Message-ID: <20261215163457.2543856-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261215163457.2543856-1-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|MW4PR12MB7014:EE_
X-MS-Office365-Filtering-Correlation-Id: 847f7c34-8295-4cc0-93c9-08df5ac968cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|10067099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: r2aI71FaopsfHmDHYZeAOuTmmhV4Ltuz1NCpe73vFSD3X1910c2ttAEIBLDTAnhiy7AHjhWuolavmmiBU991/P6T+o2FHgyxW0moiQkzL0NC/KKXYEbS34wdhfBNvQ/E0YiydlAK+1WVcyBFprhOQH+nI73a08SlfFTgvyqeH7HDL+WVQ6Zgu4dW9uNWHJihv1/+1L+wSk8F+dvusa4US/0dUZLyxJeJZdAJ6t8hkoLIWTuy1GL1fBoW+XcTt2fDj9chz6FlnXBDNXnicfhqfl08FIz6WrMFdHIHjIKX2XtSaaOsi+5/3iqQLGb+sSK3wrhc4nu5Sfwrr0R1/onVZkAG2OTYZWkrXQyFPq+g/IwnrIkW6f+OZj17gzuwMbOdIyuQXuCGt6TOyITq357JO+dyTXuUJeUymJg+H8umTNMvuNIyMM39S4EG2/51aBmxFcy3ydACqrDSRw669SJsWKVPY/Sjg3gYuozZVopY4cEuFz1N5z8ACP2yYGIt9LYRfcezU8LetYrO+NxajEy5EEZkbV0mGsdqo23qJlhHxi3XeP2iHaDfcEwIq2QTKdEwba+YcDotXxyVuqd9ABAaSzKdnZJhQvmVOufhpGgncTCn/AlD7xJgs3PH+FanodD0of4/GiFEny5yn/7cORmOpyFGPM4J75EBwBcOFNUGj+NNjy7i4QkHKDG3ksZoOYaf010pm5FlsxRfPg7GS8qcDg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: slbN2yLPmJYeBVKJ4N/1aDhoqMC0qe4wnYy6itfD69vbYkOFbifXkUZZ8Mfni1Ze/UEP3Mf/QRjd/qErLpDRVM1kXa6ieuNgw7SYUTTwxZu7iJkn4vXd2/xQbP+F4QbAHZsh0LOPZQNSWZXa4uh5eEg5tuKeZpzMLGqN3TYeDmlFtydvKOwAVOMvOeGcsAyNVyPDbfEt7DD+52OPtmGAxiYM1QHRdJi36qJpuZ85iDz/2sTFiIRynm88GyM5Fp+ArnY6Qou4yaomczXLe0SSteioOhM1IWXw1zMeR25UOyOpGPhGhaRsy85y/aw2oMD+nqXmElfgB5SeHgtcoT4yuz16rnLXa585RvCEcbeMwwabsDxd2Vh00lG3Cy7RKwNk8LTm+a0eam7Ad156TmM4asGC1HQofgjKxMWZgsSdbXkvk8l5g+EmEBO64KS4PY0W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:35:20.2188 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 847f7c34-8295-4cc0-93c9-08df5ac968cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7014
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add optional ib_begin()/ib_end() ring callbacks, invoked from
amdgpu_ring_ib_begin()/amdgpu_ring_ib_end(), so a ring can emit
engine-specific packets around a submission's IB sequence. ib_begin()
also takes the job's vmid for per-job state.

No ring implements these yet; NVE wires them up in a later change.

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 8 +++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h | 5 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c   | 2 +-
 4 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
index ae028eeacaed..5df89cbe7e21 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
@@ -204,7 +204,7 @@ int amdgpu_ib_schedule(struct amdgpu_ring *ring, struct amdgpu_job *job,
 
 	/* IB sequence */
 	af->ib_wptr = ring->wptr;
-	amdgpu_ring_ib_begin(ring);
+	amdgpu_ring_ib_begin(ring, vmid);
 
 	if (ring->funcs->insert_start)
 		ring->funcs->insert_start(ring);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 411c74802d20..ba09c8760bf8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -861,14 +861,20 @@ int amdgpu_ring_init_mqd(struct amdgpu_ring *ring)
 	return mqd_mgr->init_mqd(adev, ring->mqd_ptr, &prop);
 }
 
-void amdgpu_ring_ib_begin(struct amdgpu_ring *ring)
+void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid)
 {
+	if (ring->funcs->ib_begin)
+		ring->funcs->ib_begin(ring, vmid);
+
 	if (ring->is_sw_ring)
 		amdgpu_sw_ring_ib_begin(ring);
 }
 
 void amdgpu_ring_ib_end(struct amdgpu_ring *ring)
 {
+	if (ring->funcs->ib_end)
+		ring->funcs->ib_end(ring);
+
 	if (ring->is_sw_ring)
 		amdgpu_sw_ring_ib_end(ring);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 78fddae54f1d..60779b9cc12d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -269,6 +269,9 @@ struct amdgpu_ring_funcs {
 	int (*test_ib)(struct amdgpu_ring *ring, long timeout);
 	/* insert NOP packets */
 	void (*insert_nop)(struct amdgpu_ring *ring, uint32_t count);
+	void (*ib_begin)(struct amdgpu_ring *ring,
+			 unsigned int vmid);
+	void (*ib_end)(struct amdgpu_ring *ring);
 	void (*insert_start)(struct amdgpu_ring *ring);
 	void (*insert_end)(struct amdgpu_ring *ring);
 	/* pad the indirect buffer to the necessary number of dw */
@@ -463,7 +466,7 @@ struct amdgpu_ring {
 
 unsigned int amdgpu_ring_max_ibs(enum amdgpu_ring_type type);
 int amdgpu_ring_alloc(struct amdgpu_ring *ring, unsigned ndw);
-void amdgpu_ring_ib_begin(struct amdgpu_ring *ring);
+void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid);
 void amdgpu_ring_ib_end(struct amdgpu_ring *ring);
 void amdgpu_ring_ib_on_emit_cntl(struct amdgpu_ring *ring);
 void amdgpu_ring_ib_on_emit_ce(struct amdgpu_ring *ring);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..04b39cdf8d9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -868,7 +868,7 @@ void amdgpu_vm_flush(struct amdgpu_ring *ring, struct amdgpu_job *job,
 	if (!emit_fence)
 		return;
 
-	amdgpu_ring_ib_begin(ring);
+	amdgpu_ring_ib_begin(ring, job->vmid);
 
 	/* There is no matching insert_end for this on purpose for the vm flush.
 	 * The IB portion of the submission has both.  Having multiple
-- 
2.55.0.193.g27ea71069a

