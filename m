Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796C5606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rEVlSNjW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14B0610F7B4;
	Mon, 14 Dec 2026 16:10:27 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010026.outbound.protection.outlook.com [52.101.46.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FA0010F797
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:10:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vgb6UPzR4ECmAezjJ/vytjUH9pHzsDiz+yPYWGxvOIGDILTG/uRgQtHRcKQWZvqANNQMuY6WUJ/sQKy+08ELy+SMOOFYKHX+a9zCwT7wPVlTDsn5n/No7rhByCwm7TlvtW2YUlkqWFdMp0d8IdK1mM+BTy7k9JhIdnp4JAJ8oSVldQmTU2jEM3CNX928z+GE2NgAjNadzflKO8VI463MXF3BlWg3sEGCsIHdFum35rTMzUvsXs8xmed8DNd8eo0W3jJysVbGeFNpHW1wkuEGYdZLqrb5+0Mf0F+sVmgO1GQmcyUTaXc7Fqm0BMjCmVWNH1TYbWWJwSUv3hkaBVCJCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HsR2aVVlabeLg3uefod/lBi1brEIZL8OBfhlHHpNaT4=;
 b=aeGEWnKK0R1DHtNZV5y59ZfNEddZDYWlLjoHaB3SKK+F90OpiNL/L+sOK3aawoq34um+AYR7DBg4n26LtO7p8hc/yHW6CltWHGWInsEeraTj1SG/1NO/ozjARcpE7IxQ1yrDCyLL+R+QW180wjuPYMIJCuQg6rRnDDTWcW2EB5QlQvV/meUI+rwEKimAkIgNNnZ0dxUPkf+XJaynAO9mMYpUI/eVw/r0Ne0EbCQv3KdPznlBbkvBwHRyrvsW4ACKjp246Ot2ovOZFOna6+qhRzzlWTrCJHmTQhoPJRKsNy+86pHKKLsZTrS7iABPvVUxTZ0EKyYbGi8WkImQwBayuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HsR2aVVlabeLg3uefod/lBi1brEIZL8OBfhlHHpNaT4=;
 b=rEVlSNjWInbHL3IsiYO3WkOuYvpt0SqxLrF+DHhVTDYhUfvGO+OhuU4yc34qxyTkByUp7pDP1nWEjwGHE89FqdscGeYfV4ug8II/9+qaxahB7813L/hlMFjuTStlUFoMMjCYxIhs9/89qv81022Ds0c8bHzz+PYBIJ0ESxd5Ow8=
Received: from BY5PR03CA0014.namprd03.prod.outlook.com (2603:10b6:a03:1e0::24)
 by DS7PR12MB9474.namprd12.prod.outlook.com (2603:10b6:8:252::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 16:10:06 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::1f) by BY5PR03CA0014.outlook.office365.com
 (2603:10b6:a03:1e0::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:10:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH5PEPF0000002F.mail.protection.outlook.com (10.167.243.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:10:05 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:09:57 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:09:57 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 5/7] drm/amdgpu/sdma7: don't access registers in MQD setup
Date: Mon, 14 Dec 2026 11:09:47 -0500
Message-ID: <20261214160949.11959-5-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|DS7PR12MB9474:EE_
X-MS-Office365-Filtering-Correlation-Id: 494eca5d-d3cb-4e9a-059f-08df59fcb7d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Egkcb/WN5YXLCPfUPnVXioJv7pVWBh+cwggO1XETy77wc2ER2bpSBm8ewBlp1EedFEpfmfvvebXOeKeYtQ8misPBZpkN2OszOM08zsSiwQ2St4BKi0in3hPnpl98KxBtgz0rgAZ+6iN4SyQwJti9Ku1sQ7ZR3Dlhqip8D3POi755uEPvng/iJ3vz3vEKKJLmYZo0uB975gxiLyjIc0pd+gQRGs+xdDpRWr2ABsGZi9QXu/DujG+/WeoH6gdwbjomNnltKg0nCTLxPpbE5R5dFculI7MsNvHO16uRum5ItFTPYlAcbrIwzSR3VspaixIG8HkwHePK2s879jZALHUIdd5CVelxoinN6W3BB9fyRvTEb1JLJ6xekxGYWRno38AG8Ehu0nYx2ypjMqMq5QtErD9DiXBc8AoJMNDKMhgIh2nEn6vlJQd+YnGdGcu3F82LuTpEjbVnUYEO4QDOk7vPIYevI+kFPiQEzccZxqiYRrDHLCSjEXzwv5sMxxh51DXZ232rAMdePBIiCCb290xlCa1eb+prG/kgAwI6zq+5OUqpijHOjJtGH0NogxSMumWmW1RtXZFb89TD22mOEzgoVWCcx9g458uIpUQnXOcDQMr14+5guXUZU75YD7/CLJiXjIzYn6A7xvkxUG7W2Dwfs9K9ZEDKGYu2MdJ8tAhH2pejR8bSgtbT5uV2/aHuZAOH/dSa05Buu3tsYy5DkSkojw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jgmcYBQDJ+hIGI0zvT5wtKkyquSXP4wm5HgUX9wccJh7r6bP43+UurJEwdr/wJDiJR5o5cg0egq6L2tpEKvIP/68Q4kHHJ0Kwi7SXsiYfsLKiI91SFH0iNkJgsU5Zrr9lklJOccF77AzuPhv5tzVrwMZDlTJLMh0DGvQhGSdXE34rke59odY2qDP3UOaCi/AKyk7p8tQHcdL6zFFByQfFmOBhI07JDPQ4imB5++br2hvZx8BMrEBnJyBJSmCCiGnY4PJ1YaJ5UWd8TxA7b6IzBJQI1tx3bB8MKC8mkNoFxySfQZ4MClykaZkPGBOvi6sGSrh7Tovgb8BwokEqW3+F0LH30rruWEQ/uvPVZPss/m6+RLlP4ebzlEAp89rS4IuLfk/x4K000Fo95DYBjSejOub945a3/IlmQX3A94L9dxCnnJ8I/F10heBw/KpDXTq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:10:05.9561 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 494eca5d-d3cb-4e9a-059f-08df59fcb7d5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9474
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
index 62d432b23cbc6..2c61ab015982f 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v7_0.c
@@ -867,6 +867,7 @@ static int sdma_v7_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v12_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_QUEUE0_RB_CNTL__RB_SIZE__SHIFT |
@@ -885,8 +886,9 @@ static int sdma_v7_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32_SOC15_IP(GC, sdma_v7_0_get_reg_offset(adev, 0,
-							regSDMA0_QUEUE0_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_QUEUE0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

