Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E638606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Zy64TjUj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B69E41123F6;
	Wed, 16 Dec 2026 00:22:37 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013003.outbound.protection.outlook.com
 [40.93.201.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DF9C10E31B
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:22:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N4GbTGHc6HvP35uNNbQ3vmdewuQl0vxGPEj60R4DMv/n7t4par1H6iWfjLS/aGN0lQJssNbIsE2aqQnQNNf5O/7omNDSxFnGSPm6PRfgY0Quw0035IpBC2PWTS/3TSLU4AGkcc+lMEwH4rpH08QqQeN6l87D3CflwidIYT8xyyEAkpWhvrn6hzvqzS/27f2oAXQyLMLXZH0WoAQF7hqPfoZTVkNcZzRaVVZYk4S/oJCz4dS13tsAPOkHLItsu5vNvkf+djZGxFoT0+ORLOnXpVJEMXx7UqUJthKI4QXaNw2zd1DEF0ALf4+lEP+d21deZTCM8LFgnBQdftq4ILk8dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=Dqquo5qhufEEjyQcHJhN6qpenQ4rKJsyNbZl0XT+cFSlfcYuEiN12zmtCt4R4s7CBWDbf2vc2IGehRP+o1A5pBtar2UPTLX7aLP0I3E5Qm6Ju8GsvsaJC1JzxRhEG321ryo+TF0C42TLNHbZQcdqPEtsILqiD5GXMQQPV97tV0IwQ508HIcqtzGMpXpoI9ownpZvyaq9HX/4RoTIq2vHXimNF0eXc5wrlzhMs5rII+sR/13JZa8GWlUqg7FeufK+QfjJII+LVSzZZKrUeKma79PjQFCCU7PzzKC61ogViIx3Cqqr67rRZhCWgIuqCXaObBdjpx8xJONASiWkj4qg6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=Zy64TjUjQzuVZ2x6jOgc/k9qu+ZYyN0O8W2A4ske3sj8373dujeGLIza7VxpiB6qhnps0S9YmbnLwoY611Aj0us8IegygxUMViyC2x1OZJ+LGa5txNf+b03Keupn35BtB3If4v3ejRUUG7Y+3gcfVj5ffCMoAFo8Q6ogcp3/7Rg=
Received: from CYXP220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ee::15)
 by LV1PR12MB094641.namprd12.prod.outlook.com (2603:10b6:408:505::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 00:22:26 +0000
Received: from PH3PEPF00059617.namprd05.prod.outlook.com
 (2603:10b6:930:ee:cafe::4d) by CYXP220CA0008.outlook.office365.com
 (2603:10b6:930:ee::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 00:22:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH3PEPF00059617.mail.protection.outlook.com (10.167.243.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 00:22:25 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 18:22:22 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Subject: [PATCH v10 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Tue, 15 Dec 2026 19:21:34 -0500
Message-ID: <20261216002138.3243686-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261216002138.3243686-1-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059617:EE_|LV1PR12MB094641:EE_
X-MS-Office365-Filtering-Correlation-Id: c40f9f6d-aef5-4382-2d41-08df5b0aa972
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003|261022075727099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: Eb7Vscjg4cVjY6ac8zDmxUa+xotWLRtEsGAH1D73A30s/vMLPAh0zOfHlPDRi40Fr0teLTHNwE0Xy/v35tFndPF6bmdrN6GhxH9qISwLI5MFGb3L4VKA+XGheEUZwIEVYFw2w06Zd531PvOKmryeMrZWB1AVr6qWovFRIPWRKqPBjA8q1qmtuxCMxlb2v2gY59IXHAEo0OaaJypUMrBVOpCCzmJ753q7MQPu9qsL0FUyRhRGrinEEW6DHWD4RaE3uMHxRn8Kbrd0uCH7EPKR1hMDbAu/YbPa0+v2Fkfhr0CG/S2D1c66dzD/kYiOXYNHxff90u0DMKEzJQwjina8pJN6JFq5gzsAr+jf228ITykYCXXSzXJTU92K6ViUmchqzBHk1LjpPmB6d2hikK8TrLYlciFyIoeIYUPopc42LRRbgys6498aE8MSCZ3zWyLseX+3WUkcSfvijRauYDGh8PjbYdKJGYJG3b8LKdkMGTp1Q1PnktC3hO6JDmRFynMLy3rI/dnhL12vZBaB+KZH/Da4wkYiO+IjfMUEqKxpxXBYMc/NKDXqBoQQ8AKixs7oTdVeiH8C2mZvJEI63Fs75nCl/qtETLukeBopRYVdjI1C/Kli5SAQ8oGz5Xz2jxP0N0dbXAgwXOO4AGs2bqAufLeO9rFXc+M7i+5muLZXpmkxR4PKsVXC9w7eGhwiOOGLYGx4n8hkB9RGfLu0ktrA8w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: D/akuUJ/8t6iLkjKMBRdwIaaf4fUqbPtaYV+wKvyFk17qpvVp36K7N7lpDCQr0wJXE5yU8LOKfx04ki5lfSgKiwaRZvY9HXSHSJ4Yc4FPpYeIatdE+HvmHkfCYeCPIOXaHwxb++n409zWFlt2MhBueoBNyT3xtSMXwzXqEt6LysCDq0uvsGKSHkPl6Y4EMX+MntM7TX549NAv9Rv7IwMUDXaf4Wkz/hvZIfKavAb0Am6TOk9io4XEccKmrMpeuZanYsS0R2DfAPQGqKSdOskM1xZv3ISDA1ybP0b9jnB32LN5UUmZUrpOhW03K6Gu0RtyvXIqvM7+JpbfdcO5vNkoQAHjnzRcYXORbCu6iZvDFIro4EyYUao+K5IGx1STqytMzZ6NA6dH6DalM3t9ah25uBavK/f9e7ORZrGZef87GlcgkuflGaCygI6AYX0nZY1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:22:25.9457 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c40f9f6d-aef5-4382-2d41-08df5b0aa972
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH3PEPF00059617.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB094641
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

