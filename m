Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21597606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 13:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aihWPAn8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA6E210E568;
	Wed,  2 Dec 2026 13:22:56 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010046.outbound.protection.outlook.com [52.101.201.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 808A510E41D
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:22:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oUMwp3B7ez5qfxaDOg1ulkfixWZTHJpYV8lHgOaqHXaDhXDUgUPQ3wCthCksYsQRMXS/92bx4SCPo7DXKSJ49XE95h/A/thcNG9WlbZPkaBGKRpboZm7eryQcEv5qlgxBAKeb3wZh/15Ormx9Gmp5CaYUj+nVoWvzDVmO9EUxuULqwliZgn98fRDuEhZpAkoF4N73gVJ2jiYBhCPDu/+TNN68zjogP+DixEZRmTyUMGs1QIBe5szSANaK9LbzAdH0YjvcnRruHvFcl+j60n4Eh9xI53v7xEiL5psPIcI95KVeRNKwDt+0jUSjZFA2OxiVwLWYtWtYci8OxLq+aw8yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r9bFEZH+LVSNrp/3rTYf09OMBkwX3vxN+JxcmXIzH8g=;
 b=OvsjKQ8c2tOWGG/5TR4jsd6Dz/4sF046Alfs+lQPIaXfvDWPL6CyPebPaJSBiY688IsuwAXYiclQb6+abMNExc6lFPs+2HNLrJifek816RxMQgdww/F7mzcoGNBLDl6u7pJ5vwL73y93iEQZ1Nc/kokh7Zvi5lWGVDAfw176uRrF+9U1TpvwpUwLft3YOcculKE49LSHHo65hZOs8LTdO5f2iE95mW2RMaBuXf+ST8FSzHdeLEb/GW6AQiAETejWtqpcI/sOFMrKTL8mGeysdJ6fWsCSpwt+DwaB4tmNSGmrlwNGWl7W4VAeFY+p2ZdVWOFrlSLFTfraLzOQA4nWZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r9bFEZH+LVSNrp/3rTYf09OMBkwX3vxN+JxcmXIzH8g=;
 b=aihWPAn8DPuoy2baddPe+H0LzrUoowrrxNoT2wK823C0fWCozHl0paD0fbAIxJQxbuDvc6tcgQBg8Z+bvpvuBD/BIC/ezs0Ur+ieJy3PmThcrW5CDH+dRuHVkIylFaNxAqGdTeruH4Cs+evbzk1ZpA4vwHOF06evfaxs0Vqv18s=
Received: from MW4PR04CA0166.namprd04.prod.outlook.com (2603:10b6:303:85::21)
 by PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 13:22:43 +0000
Received: from SJ1PEPF000026C6.namprd04.prod.outlook.com
 (2603:10b6:303:85:cafe::11) by MW4PR04CA0166.outlook.office365.com
 (2603:10b6:303:85::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 13:22:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000026C6.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:22:42 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:22:39 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <christian.koenig@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <Ke.Chen@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH v3 1/2] drm/amdgpu: Don't let kernel jobs inherit entity errors
Date: Wed, 2 Dec 2026 18:52:23 +0530
Message-ID: <20261202132224.217180-1-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C6:EE_|PH7PR12MB5685:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f8afcc4-1dd0-478c-8abb-08df5077584f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|56012099006|10067099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: aAPfNNH213iKocj9utPikdCSj1s3EDqUXlWb/tjZwvmhUdUBJuD9lQukUar+Gsr5rJ+0UtY30S5qpjKqBdhwr9g5XRALE0yqSZ/KbY3ycjYTfvy9oZHx5R/kvdLcCkGBcEOGlvE34EyRF/swWDQf1Ob+QFItwczdGUqeGZA2gdI7r9SNw+7e9FB4Jiufllo/I7HSLNFikmPqVhFFdiHYksCO2rxCaWb8ruVaNL9s+D/xik2lS4LK1hxG5wzfI1OLrX6E5WTMrQaHVOkqHk/rYQqbQLmBReHuiLCdngqjlCqTC5dppMU483ahe5I+vqdQJ+nxQT+fgCanWBLO9WhDX9Pm8TsycT6DFROkx/ntDt/BTCTZ747oRlOHSixM/csdblg4lFp7uuZCMMvT12inDXsThN83+mT+dtH+NQtxF3nXra2l5QxRDlSbk5Ya/pWWxnl5d0iBySqKlfyr4v398b3+erYLJUZuutJtapbc2MfeZARyygQG298cwX9IY/sPjTHJWJcyBUEy5iToPo71vO97756yHrJ9ZztZXBor6mPr69Zy09QOL/OwLcUnnvRK35ONDTUj3klspNB+Kluar/UD4K8EAHnimZHxZCJd+nj1tCErSI+5jsR+nty77YjCWG7VebIjpgMDLkprc+BDNg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(56012099006)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zecgbpO1o1U5JiHrmA/g97DafeyZzxOIOjZN1cXU9EHiO3H6raF+PIMhdJr9q7wRFsJRhDR2U5EfQXeonZEWC+VB6cqGZm/fTEF6DMQM7CWDhPax1iWd6U6XnIQB2JXAT9nH9/TpitPQPymu4wkNoiME0AZFPj0Q+4YdLocfx2gC3a7tMyDGO/s1BnDRUHGlf2bHaqGnSYUYKg0zmk5vatIeDjZAEnT4pUh/5EGYkV8yc5SEobo3Dz0G7mQQ0GTxF7OfuVc1lXpcNt4VwarI6usE1yIzx2d1zdaHGXL3hFVvBYhyRk2FdIpOBhLeMf3PU6bBKyTdzS2T7M7799KW0h+WnoTblmue61q5BBm5JefzFAqrxtAp4mUlWsA9ZiGbUs99D+6C/kBKN4YpSQgt87MbHpdsLjaCQk2T+lpYje/MWg49rRTlm66srvzkPdcb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:22:42.1539 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f8afcc4-1dd0-478c-8abb-08df5077584f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C6.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5685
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a GPU reset, a job cancelled by the reset leaves its error on the
TTM entity and every following copy and clear job inherits it and is
skipped, so freed VRAM is no longer cleared. These kernel jobs don't
depend on the result of the previous job, so let them ignore the entity
error.

v2:
- Split into multiple patches (Christian)

v3:
- Rename the flag to kernel_job and also set it for copy jobs (Christian)

Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
Cc: stable@vger.kernel.org
Reported-by: Ke Chen <Ke.Chen@amd.com>
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6141
Tested-by: Ke Chen <Ke.Chen@amd.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 8 +++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h | 1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 4 ++++
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..0185f7c76755 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -391,9 +391,11 @@ amdgpu_job_prepare_job(struct drm_sched_job *sched_job,
 	struct dma_fence *fence;
 	int r;
 
-	r = drm_sched_entity_error(s_entity);
-	if (r)
-		goto error;
+	if (!job->kernel_job) {
+		r = drm_sched_entity_error(s_entity);
+		if (r)
+			goto error;
+	}
 
 	if (job->gang_submit) {
 		fence = amdgpu_device_switch_gang(ring->adev, job->gang_submit);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
index 18e788f0e790..0d75bd7f54e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
@@ -75,6 +75,7 @@ struct amdgpu_job {
 	uint32_t                preemption_status;
 	bool                    vm_needs_flush;
 	bool			gds_switch_needed;
+	bool			kernel_job;
 	uint64_t		vm_pd_addr;
 	unsigned		vmid;
 	unsigned		pasid;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index d5c1d044403e..b7ed98321b4c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2603,6 +2603,8 @@ int amdgpu_copy_buffer(struct amdgpu_device *adev,
 	if (r)
 		goto error_free;
 
+	job->kernel_job = true;
+
 	for (i = 0; i < num_loops; i++) {
 		uint32_t cur_size_in_bytes = min(byte_count, max_bytes);
 
@@ -2647,6 +2649,8 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	job->kernel_job = true;
+
 	for (i = 0; i < num_loops; i++) {
 		uint32_t cur_size = min(byte_count, max_bytes);
 
-- 
2.53.0

