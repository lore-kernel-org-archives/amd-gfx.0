Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D47606A333
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 23:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kyhx2te3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F1DC113B72;
	Fri, 18 Dec 2026 23:23:59 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012059.outbound.protection.outlook.com
 [40.93.195.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01868113B6C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:23:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QV5NYafR4hz5pW24tMGlu0pBvysFw4DyMTES6gWtjNeq2wNU8nK9qou2bwPSmJ/aF+Kz1RvtXe1+cH1Bol/kjDglyqBdyik10R+qFT1x9nX3D8z8cZ8CUubL9MmTMJJFqZ5w94K7BSVOFxM5tzaPcTHJkWqopM6PEELYlqANwbwTTlZ2FcP2sa70QYXmNUDk4xxeriH3vVZRqcQTkJZWetjCYrx8d0dPdR0lpxm4x42E2lsb5+7bQDxJMxyNywiZQ8h59lgYgPjWVGId4D40L894O/x8G/GwVPH+Y08lgnhumy72yJj11q4wGuxenRj5O9rlPEejsnmHorBSLD7XPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wRaPYPX0rA+OFd4yXnC1RdfuUf6O0N2BU77WZJuE0JM=;
 b=MOrl6j4ritGpEtzOyhe0AYxTaUU6EyZ5TsPf6wUA4OuuuRihjG265i2GN+b2xLDcPVj5RM3f+yq9DeQVCHoKFsF2POcz9b1MmWVCPdPpN3gB+Vv5VKcGC0rxUW4/Z7PSVJojbYpgXfP8CWdTRcvX7ktfuc7NYqDDJrxD1on4cSRTumSPfHdZnd6u6B+0+ttsM14ErchyJi/bVYLBujJN1BiL6Y7Ryq2gQY/a1eKDGQ038DauCZBY3iC8gOJPvFmqszsB9CbxSTx+i1ahLxLfZubxYvMamhYQXoJKXrsEHxwRP/jOX7UmuXfkRzFV3pVOva574lkY8CNMMhmfPbPlIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wRaPYPX0rA+OFd4yXnC1RdfuUf6O0N2BU77WZJuE0JM=;
 b=kyhx2te3xA+c6O45+7aP5xsm+X+8C3dM5iHQLwj3lEqCtF2M2jVvqBv/5AOkjI2EwpHGqhlJeW5uGdTopSk4v/JTLE5BavEIncatZeeWZ40vhHJs6K54U8+uxbmU3PwOQhsZ+KsGrtSfMT9IhnogvZeLnCCFh3FbFV4G3wAC30k=
Received: from CY8PR19CA0006.namprd19.prod.outlook.com (2603:10b6:930:44::27)
 by IA0PR12MB8326.namprd12.prod.outlook.com (2603:10b6:208:40d::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 23:23:41 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:44:cafe::35) by CY8PR19CA0006.outlook.office365.com
 (2603:10b6:930:44::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 23:23:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E85.mail.protection.outlook.com (10.167.247.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 23:23:41 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 17:23:39 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>
Subject: [PATCH v16 07/11] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Fri, 18 Dec 2026 18:23:17 -0500
Message-ID: <20261218232321.120056-8-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218232321.120056-1-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|IA0PR12MB8326:EE_
X-MS-Office365-Filtering-Correlation-Id: d54492be-376f-471a-9660-08df5d5df3b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|5023799004|56012099006|6133799003|22082099003|18002099003|261022075727099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 58Cu3ZUfSh4+14sMSYeP4RFVe2/QgOb0C87B+c+AEOtKld7zJ4N9nyFb1qwceIrpktXWha7AjXO6FFAyVACvjKCX1eO6D/AkCUJ4iaGTFgUymxUZgzBUS2UZLZ1Q0ICts50nmY1GhZQ9jVE3JOj41/weUjMfnLJ+TUtJ9SlodTzJi6iDcXbIDYXPkFjApjs0q+RCoJtyh7VB2VmoYYSazRJFrXdFT+QiAMER45xIGn7Dw7ZISogdONgVo0MTEIIxMB37XhTpqoE32TbvcEy+hXGtLWKEg81OxqBIUec+wLuYnoASqTqHwrVrRh03nK23zBmeLjc4YG2pQF5zdherwNP5w1t6MiYhHfBlCiZecqVDqDdHCk9rPiu427icvGZaPsB8n9eUVPY0sFPlHL+m95bS2PeMmj/pkbjbv+5W8Or6Y/CsGtwUIUKUrKyxGhfWQdcv4J4JeyWGtTyIb2xZn/JvL7y3nyjc052IIvwljx1qGdAEkQxfF8aaQfJCEn0YVnPoC8I1+bYVw2QlSEa213/CVGU96E03H0NitpJeQJHNmfvktS576pMqnI6ij5WlX4aUZ3eh5ycIZRZCdDFydE0t5CPgEVUWRygTld8vmXO4nLnV/apuL3ydhXqxPj1p7zqHQwZZ7lIQuXzzwJMf/pI3qpdlGF3IxKeZPtz4GMYzoaYkpKEw8JdZctMi9PzvaAYPX9+3Rp6NlInbq+PV8w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(5023799004)(56012099006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: h+BKZola7HwxYFEajffWwCrA5a78HdatYfDXqMfIjBtd12pAdjrZ+asiuWUhJN8tQyN+VGJJEpreW7Pl8LqtpHqxLSbTRA4Tg7Ts8yZrxW3TTYBKlX4e5Kve+4C4li7X5i/IF/iA4DFZ+gN/lqM56kL2R++mijAXIvfImAcnzF2gcLYvHjXmjQTfr6vh/Zxv8Wf5SeS0uRbdGSNfQyUoTu820wQdSd6v3idVdOUSRfalP9zhHBwylJ4MJ8ucAGzU0pmVIPUKcBZN82P/0v5OoKpDhFLWFXp6IEV95qxYAO2bJi22vLVEmbCHcE+5HptnSobpmiGMloNQeN3456XiTgvqIAjJ4eAlL6ImyrzTatipNPMYYilArBw8L74ZE5LfJReb920TsaBeN/0UkQHIm/waX/ULJTcGNUIua0AacjWed56pka8bpYrwVrtXh4Qi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:23:41.0787 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d54492be-376f-471a-9660-08df5d5df3b0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8326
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index e5ecf0c0d538..802381907630 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -862,14 +862,20 @@ int amdgpu_ring_init_mqd(struct amdgpu_ring *ring)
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
index d535aed06579..b242793f3bbe 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -869,7 +869,7 @@ void amdgpu_vm_flush(struct amdgpu_ring *ring, struct amdgpu_job *job,
 	if (!emit_fence)
 		return;
 
-	amdgpu_ring_ib_begin(ring);
+	amdgpu_ring_ib_begin(ring, job->vmid);
 
 	/* There is no matching insert_end for this on purpose for the vm flush.
 	 * The IB portion of the submission has both.  Having multiple
-- 
2.55.0.193.g27ea71069a

