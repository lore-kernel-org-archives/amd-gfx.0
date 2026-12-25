Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D601606A33C
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 06:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y+Ef3BMs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA1B510E206;
	Fri, 25 Dec 2026 06:56:48 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011054.outbound.protection.outlook.com [52.101.57.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A5E310E206
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 06:56:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PCx7WHPezbnKrlyHIit/N9qySTvphZKW7xV2l1HDwPF+cCV7fb0l1zO/LW7aUzyqlSnLd+P6JoTZWqYwhnNAOppSPHpa7w/w9VVx4bT3QoAeR3mQHW79eaL9y8Fxm8gV9qfeobq3JN3qkV33IVp4htTwlz05k98YkeT/amU2JYVL9/SKpiEkJfJJCos+OgiFJnZ2RHCpCueuVBEtJBKJk/M1SDqwMHDz1ZrZmhFLvcjgC184Dbum/YAkdotfDmzaHO3h/VIR38hGHUKfHduA60MU2PJvk03MiAp0ANTske/58zLa7V6duYmskGLglR0TrgirI5E2UjOlVbOEoaA+3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MATxai/NiSgqiaLEEWMbP4nW4kMYP6aONcJcRNnwfmo=;
 b=lK2nWu8/BV9blX+KnxBcyDusZRs0okeBcVnNzMoNcxheDBERVFo53rma4RwT/vVKgw8DDpE0rzNrLxm++Mo1+FOoU9/5HGmieBhg9xmYeqoVLEHD6d2+9m3Nnf46GBp/fAXHI/kpECI9n4CT2NGtE8+3tVrqRQwc3EWtvA1AZRGWGiu6vlvsSNlWBalPSUADSJIQDaUPB+MeXthzuIO1hlV0u7aHbj55P8/8CcTtm5TLYG12k598KVLVL048/CWDQCs2ru3jo49b/KuwEpjGkhlvwPcJp4Cshigg/69I0dsgvFbeOkWENu/xq18KW37g9kfmT2PrkDLRRGFeAjfmHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MATxai/NiSgqiaLEEWMbP4nW4kMYP6aONcJcRNnwfmo=;
 b=y+Ef3BMsrCGgN9K4c2kjlz2KuEhAR4peQUzd+x/ri5jMEpZyLiAoL1cp1YrYGqDo49bfFN1vMCLAhL1bHaRxKPARVbwUNCfkyYqbzpj7V5VP2mjzvyEitK4NnJgt/oPHY+UXwi2YLAmR7JJvUwbVgF7DCKF/5x/5s1pcLHk2b3Q=
Received: from SJ0PR05CA0050.namprd05.prod.outlook.com (2603:10b6:a03:33f::25)
 by SA3PR12MB801393.namprd12.prod.outlook.com (2603:10b6:806:53c::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 06:56:38 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:a03:33f:cafe::11) by SJ0PR05CA0050.outlook.office365.com
 (2603:10b6:a03:33f::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 25
 Dec 2026 06:56:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:56:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:56:36 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:56:29 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, <Huazeng.Li@amd.com>
Subject: [PATCH 2/2] drm/amdgpu: force complete fences of rings that are not
 ready on reset
Date: Fri, 25 Dec 2026 14:56:17 +0800
Message-ID: <20261225065622.1849549-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225065622.1849549-1-Jesse.Zhang@amd.com>
References: <20261225065622.1849549-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|SA3PR12MB801393:EE_
X-MS-Office365-Filtering-Correlation-Id: 535554c6-0698-4c1e-510e-08df625438a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qLLdbYrZPAQ/nmzFLfemQu5sYiCXQDH5j1GGHrj5jLvSVOYkRzNvSPcMWHr8FatGMqebURp1SQUuUvT7nHTtJeondwwVemlEWqazXyL1JdyYFi6DIn+WRSqsVEaAlfqEbAfhUdIxYzS+LMIh3qF9fdxTyBv2GNyQmFi23LKnXcri4yilgPF3NRFg9blDGiW809w1rJ2suharo7QiOoB+ntI2HM5Xm3Klh5OXTS13egJWAmzYMeRyakT6BYVIJS8mmG8BAGhooNqTVvTzL1lAZHEjisgS0xw4SJwzKWicryXR/SaJgj2WYTSkgRE/yl+EmLwyRIPCSDrWfur4jHXBx8HDKlvsryt5rJjb2/Stq1U8b4DQ6ftJOA4yw+n6Gay+39n7qp7/B8lMuehH9/BjH3dZt3re3aUtYQ3KUl5OkdjoDv/1C3BJu6QCKIkc5YQUjBjJwj6wqu7mT4hhrhmcBnTii6G25M8ixCTeIruYF/yMIxWt+JA1NnyWrkw0QszzWXSLWNKbV6Dt0+4abSZMXTIO+QpAu9WfFBbOuK92jdD05uoHyOgXcAyEOVcxqG5vQgcZnKQO6YwpIBEMPG2lqxcMDy012vlvsoK+JKTLcd6QSexOTchSfZrbt4opeitRCynTfgngKBdNJGj2D0pwnSZbPmYd+V3Ke7Ae4+3GKbL9TDI6r3M5fNJrRZYT+Bc6AdzXAOKama8j6aJgfq1jnA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zF0He3gKmTRVUnia1p/GYA7Pr+z4EBDnWsG7USJe3nlV+vK6ygpg5SnOYK3zsOfqCJeAdoLBaJipeB3vcZ/CbJHQ7L+/c0d0449+8nJbm8GKxQ7TGjsYjjGoF9JG7Dg8GSE5TxVRaLv5veF1PiIUQjywFb2q9+tXJkawOJ4zacyL28ZIjpKsTnkM6crs0G7uJvI+a/oZNzGFXyy0bS9OsxS5j9Xz14JnfkcgObm6FH2tE5+Qn1Q1sbPbCNieFMOWfJrQiIk9cAeP107Yj/zKPfWpVXIopwgvus+tGZh4+c8IDVMiyaaUqUtVbEdUARZj4OE/kAPi9YyjBeCvSqaX9grU4YeM9i/Rn6EUVLF5gD54zDFwCfMYmFa3bL1dHwohIcTs4RKWS9zbvfK9VzezRhAYGRvjMYcoEsLc6qr/4Af/kRzvOswD8KaCgaS1pazL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:56:37.5556 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 535554c6-0698-4c1e-510e-08df625438a3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB801393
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed per queue reset or ring test clears sched.ready, so
amdgpu_device_pre_asic_reset() skips force completing that ring and its
stale fences survive the ASIC reset. After resume the SDMA pipeline
sync polls for a sync_seq that is never written, the IB test fails,
and on the retried reset amdgpu_fence_emit() waits forever on the old
fence in the slot, hanging the reset worker:

  amdgpu: Ring sdma0 reset failed
  amdgpu: IB test failed on sdma0 (-110).
  amdgpu: MODE1 reset
  (reset worker stuck in amdgpu_fence_emit -> dma_fence_wait)

Force complete every scheduler ring with an initialized fence driver,
regardless of sched.ready.

Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Huazeng.Li@amd.com
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index cfb3e5f42861..006f85963060 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5222,7 +5222,11 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 		struct amdgpu_ring *ring = adev->rings[i];
 
-		if (!amdgpu_ring_sched_ready(ring))
+		/*
+		 * Include rings whose sched.ready was cleared by a failed
+		 * reset or ring test, or their stale fences survive the reset.
+		 */
+		if (!ring || ring->no_scheduler || !ring->fence_drv.initialized)
 			continue;
 
 		/* after all hw jobs are reset, hw fence is meaningless, so force_completion */
-- 
2.50.1

