Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DB9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 18:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JsfzDQHK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F1FF10EE5F;
	Wed, 16 Dec 2026 18:48:29 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013055.outbound.protection.outlook.com
 [40.107.201.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C40210EE65
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 18:48:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IaTQ7wAGCmU/rNVXLRrU2eFZAsP2HMd6qt8oNd9eCs2VF5I14TG0N801std7hJrK52zxJelww/loMmFCFvw9gLzhTk3lpRplCA1beq+GOnMPfahqyPK+7RtGVv6oFCSFlzgaOv60pjklbsptNHaVgIkaZdeXSFkbKTRYgyVqOpkHNXiYlhxb9r+z60VocPYowWNYTIJgEyS5wOWOji6ost9audhOPfjL+3uBJNsOV+weSFXKMtB6nKf/60E6jkovTUTPsCbk2ZCtQmMJ7f7A20lFB58Crl99FdbvKDGc+Go3aT+XHsB6d1ZgD3kWQF8tEcaJtG1srnXq5suImoJivQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=cVJYJvcr4NB9HG97MQTJDg/4VtRwmcjBg69mIwts9179u1jVvCfto9owj3HfjT/rzF/mI6o9DPgjRC7DWSZ+KuAhXZ4mRXR7R2YdsyLz/x1yiJi2RAFmUufnXA8Wux38C3WAitEgacnmvdcEA2sHz8/5FbxgvhCI+DRVtejd1CxmW49iKacjv1rJ3C3BMPzrqKoykbM1nt1t0fCOaUWboUBq4gcQ7nucZANPJtRUEpQ2A+Tc9ZlUu5Ox7rtpU8qvV6m36Hj5NIaod+mqEX2kIy+Sci9AHMcwU+Gmh9sYGBHVsHNnIHV98+SI1Oqf7YErkC3KXMx/jhGVsMN7jA3+tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=JsfzDQHKRngQRduEk/8YEG5RC1iTnMXA8SlrIYz2iXFhPScge1v3ATFFk8OkE+eFVPgCayIaILrZ5JyP3RpdEAe1PaKw9ratTpEQYGhnV4ZaT+LdKUkSSGaOd4JHFBNtVBAhtK0RTLcAehirbY2h6kmthhCLPInJOSYMvgJHzj0=
Received: from PH8P221CA0018.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::19)
 by IA1PR12MB7520.namprd12.prod.outlook.com (2603:10b6:208:42f::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 18:48:16 +0000
Received: from CY7PEPF000000EE.namprd04.prod.outlook.com
 (2603:10b6:510:2d8:cafe::6) by PH8P221CA0018.outlook.office365.com
 (2603:10b6:510:2d8::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:48:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000EE.mail.protection.outlook.com (10.167.247.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:48:16 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:48:03 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Subject: [PATCH v11 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Wed, 16 Dec 2026 13:46:39 -0500
Message-ID: <20261216184643.262366-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261216184643.262366-1-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EE:EE_|IA1PR12MB7520:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f0cf1c8-563d-40af-f2d6-08df5ba52538
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|56012099006|5023799004|11063799006|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: //KWSGGfXHQZbuIausiL8MXREy/ZwY8nQi6juAuKKuzhFHx2Lzub1z4PMdTJknlBH5X+trckvCenfGwehm9nZN5m04rAKShWXhSFKt3liOJnoo69+HE7FIVN5I6cGNGXqQxepXthZzfFVKtoq/PPNBg9fnQ+d/Kwn1lS9NC71Uomkf4ppxaWLUE8Ic39TpMxB+OmGQDft3flGIUFr/IWsHMc13rFdOyvrs8wfxWXEYFzfsXP4iEtnGOIwCEae9R2s2lT2Mr40ifEDVd6kcdAP+zFzEqY0vfkuAkEXd1R/LAaK6BcmbTfXnmsVy4HUbB0mTLHVQhrvcDzNKgQw0FjJzBsr5Y8QkcAkvigkNY7XnOekMZTjXtExgbfnzT2h+xhewhyRLW9juqdRWRnQ10Rih69RacI63V83UBqT1++rqmwkneaJFC+Hzq4OPNA2LUzWDovFT7yCWkYBWr4clnmOG/7ZhWmIeXOcrMzHL2FHJb6frs/Tbswm/Ebhz5l+XlCKx2MKj509qeDQIViyOkqOb7sRTbVlOtAw0U99QmKcZtbHfQBF6C4TeNGsnbcxvaVDBlcWad/Jioq3iGz7b9IOv4Z5/XTFMrprXK+TPjjk0U6bptrrkSoIVIzo+Dtj8b062ybW5xSRhaRaJdzIq/iths9wFOJp+QFyirZn6fFlUPAdna4f8C9/4fjebEBGEki3PVDIHrdxLI402V9gESJqA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(56012099006)(5023799004)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eK2fCXGXdq3eyxz+EK48EAmT7ryYQHn3WTk55ntzPozRUqKLi6Dd7p4cRzymM9W6oQTxwGAdmCuL/qr6pHFiKQSYl6PBlwWbISqbd3I2pHtfOgde9DyxVGgUXWVpoEuMRj91bBGDbU7gp3Y88Kr71AXmOsBhKY42ilIsPnXJbg3aPEMNhDMK+6Es+IGTEy5c5sVZSSkdkxDYvrcXS0I0j0xKOHjLv1Ao4LwZaTDaNsg3SS7XAxIkvjaMsmr3Zb3R8Q3GX7Z8UMM1S1oiGu1LjSILWS0RhF8jvrFix8aaJ8lrGmHHbcP66dhd7BkarAAEXZ7v9RuEbIlNe5BQKLkbJE6mNPCBB6PeNJ1cJIASW6Q61o8PWIQ5RaGkozBjJdUV05xpIg2vCJnihSosj5i5M8KnsI7nwBeRsDBf5n3vaIhFPAsORA+DOQAi5GZBKMT7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:48:16.1242 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f0cf1c8-563d-40af-f2d6-08df5ba52538
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7520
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

