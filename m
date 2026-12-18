Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFFD606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hicqJyMh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7DD610F0AE;
	Fri, 18 Dec 2026 05:16:36 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012033.outbound.protection.outlook.com
 [40.93.195.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11EF910F0AE
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:16:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MldeG97bfGN462rtZFcMDOYDTw7iUCgDiPg36DogdnbH6/A6iJiBv0NZ8OSzkTP+5dTjeNpZPkRFPH7gelaEaCW/LvGbb3yMkWU0p0RXhun9wnoQ0B56pFU1+UZVy93v7BPWA0eGn0VHqpOOm235yNuDmWJW6ywPyFvrq5c9UXGVRTNH/B1GrfH/sWwtaqNWKfzXCiepYP85uF1Lxh7ugk4ItwXygcMlqconxxWfAMEJsFf6KXxNMWg9MD6CYwnOqWvAw3JoOW6MK66PTWo8ryljs9Uii+sM4JuFcOX341DsHP75Ypdah891Wkims+CMJEf/3Cqm69JWEKLa2PHPUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=b7X2VOAq0zCr5tJm+QLx1yka+LyP70i4GYTsYbSGhH4GF8l+KJWEcoURBRXW+f4ocIa1TECRzEZMWQXTMNj+ygdacuofCM+gCmOODgfAhp3ie5lja2pB5uiNAcJsm0ltXRifZzMTQFyTMDCt/pwNAXcXoCQ18fj/GTZfu8EDLv+5OX7f9pRILtAd6zyRoJe0N9nwu/GshdB5m4DjlY2NHQfhOKkMWreU7PYE0EivzW5EtSwKxY5b84U/vgfq7zK4JGVjAnX1ZUqtlDIrTBkTRnlQD56a+R8uRaU+hR68OteqU77vde3gA03Me0TJT4bObJhMCbBOY2Q1oCTBenDX4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=hicqJyMhW0Es/Vv/3vcGTE68D7FYMiIs1NENrScukhmye5knTwxeef247nurN78cSRKpiEOHR3davOrLoMnF3PPyjNE6PUeb4ba2zpabGU0v2AavCQgy0T02yVabw269ymsH3ZNpwW6BTye4HKRX7of413HguH4vV6t0ENufvTA=
Received: from BN9PR03CA0072.namprd03.prod.outlook.com (2603:10b6:408:fc::17)
 by DM4PR12MB5795.namprd12.prod.outlook.com (2603:10b6:8:62::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Fri, 18 Dec 2026 05:16:26 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:fc:cafe::67) by BN9PR03CA0072.outlook.office365.com
 (2603:10b6:408:fc::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:16:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 05:16:25 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 23:16:24 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>
Subject: [PATCH v15 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Fri, 18 Dec 2026 00:16:05 -0500
Message-ID: <20261218051609.2976483-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218051609.2976483-1-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|DM4PR12MB5795:EE_
X-MS-Office365-Filtering-Correlation-Id: 63838a40-c4a7-4ddc-60a6-08df5cc61086
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|5023799004|56012099006|11063799006|6133799003|18002099003|22082099003|261022075727099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /RPE+rizbTeYFSdvytAUoeT5RHauWBCUwtDnRdy4J8tWcC2l0L3dDi/H5XiWJXNpufRuGkWGT6kdq+VKNSEpm4wFXtIqhu/m5qzdnt/UhFI/9R8AAJWlHsjB979AyF9Km69KR07w2Wym3qR+OVpHcfXExCL3m0cyMExWsWm28i1eSqJlkZTSOd4FFvpGvzwazN4NWNsOLbU8Ow9TXHuTnKbDELPkILznvo+UlBzt23jLYBXgcj3NRigi5bxzcMG7BvW/ECmPGmLQC7nDPl0Ox3sQRLCL+4Z5ZeKLFRCEXLx2Pd6H8L37ZhqKZUEy3iQrX0btcCLC9cyBn/ZBn2Uujk+9vjmt86Cn+PfvkEUznE0yYeZSvQLjRDyjTmjC9EVZcBn+R1ab5aLZFUUdY1V9wmFMjIgSzTuA8lPB0Y7D45zKTB6G4oy/W7CkzKHIvs8DCQ1I17rNP3/oz9db1x4cHY6MAtG1cEqHp1Y2G1H65ZvpS9kPgAUwexnDLpblw70kztlRpn2ouJ1NVPYlenctt8UGCiqEWbGzUJKi3Ww38fO47+zleDr+GiAsig8eOci/xp+3v2OMNNgcC5JyOQgKTureetEUa0Arrxa4TBMqn4Vwud4S1nHUAmdPBF62iBUd+kL/zWaxqhVwBkdvNa2GTvLSyrsnhZs+yF3qXJ+dUjKkkfSEKWaUWdHnGbbFyG7BEZYhM1aK3bE/OmEzTVuIpg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261022075727099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HihRw7yd767X2KhP/2M8KNM37i0JZ3x+wqx1kOflrRs1J8N/y4LshDmqBduHJLw+Gfnfza2QY7eK3VtYF9CoKE8zmTRoyEWZk6W7ZGMXGljvf+nJKgMcdVHZouMXnkPvA0KHdUA9QOJbVfnW6c1icL8G9Qpwk4uvpa7bo019GqYp6oQOCR28WCMMRZZnzqc76jX4rAsZ5qVj2HPrB9vHCZxG/QhHLxtLAx7RcDejGq0X3l9NHQIhJN2QDWrK3J4NP6qYtpXB4WC9bIPQ5EE0q3MMGE+iRmlcqPT4YmPXKqxVHh9WueyQuRimXt308eidb3tNUsMNq26Ne62oRHLk7TKf2HdDrTxYJ6+ju2MhPsUemteFDVf3YfkEXYnfeaneGM6II6PnfgSGT8cmE+vlWxivFqs9U6cz1H7lzFClPHTgDCjzh+WAgzsYzeSVpkME
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:16:25.9995 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63838a40-c4a7-4ddc-60a6-08df5cc61086
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5795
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

