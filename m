Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC08606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d2/HS+aw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3404110F1D4;
	Fri, 18 Dec 2026 18:28:27 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010029.outbound.protection.outlook.com [52.101.46.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7D9410F1D4
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dBwhs93OJRugGIv5UUatkWaYDZr6gbqvTHLYMGexkSlM7etoXIQYOwvpWPv636gM+TssADjy1FjTr3x0Gf2it9MhJ7iwJlNBwmrSMvOwbwaiv8Nk+i5vTi6EhOXxKPS5xL819+9FutvVCiWd2Sz9UW2UCaYOQk3NzvQPOJ+FG6wbUtQNYS0hMzv4CIX2gnc3qnN9Q4yW+0uXtraDAIhLUlJlOPsfnHiFaIaP/HjtWDTsnSDwfz4y1pZqsDx6fZn+ew8AmW5XPbxW89BwMCE99lPRp3sfnITSx6vylTKPnsvd2/RlMUkcXQH3iGAil54dzOkY2niIEoHZ9HCLFQh/sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KAMBKy3k/nnxBi85dkri9KlwWw/ymldvQDUO4Z7+TWM=;
 b=nu7FYzzBnrOfx9l9bE456VipfcEuodtpyo+s1GnBejM6VTd9tb/mP0JRYcu8TWpBpt3LRjRV9tDXXQNkG7VkzyxL5SB56Hf4rWcybWWrmbM0rBKO/erxFymutIzKjU5Tcd4qMB8Vnb0Y4eAjyeBmugEEnqXo2PffJYa9HRu+8HF7pf5InwdXCbW9IjVNWdgnF2GvAtr55ZdjLjFlrQXrPsnHDdHQV8Mw4QCU2kDABBH3urQvbKFE1VJElDlocFAR2ON+kIcbVLDrOgUwg/x61geFOZPb+NZLL0VwjbZFU1g2P0Q8SAzs/S/DcEsaGIOBrHBLmJqBj01jJCiVxAAxsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KAMBKy3k/nnxBi85dkri9KlwWw/ymldvQDUO4Z7+TWM=;
 b=d2/HS+awBoKkFyRyKC+C09KgbZa0Too41iVCgKZOxOZGLFl87aneLujGzbAYXH+pVIn6mQW4FjJ/CnZjqVwemckuq0o8jKuiQ8bW8f3+AHjk7IwOH7sWgHqxLYsdWdVY+PNRzPsPvuadJ/ys8PfiebtS/YMc4PSWgzX6JFFlx2A=
Received: from DM6PR04CA0018.namprd04.prod.outlook.com (2603:10b6:5:334::23)
 by SA3PR12MB7974.namprd12.prod.outlook.com (2603:10b6:806:307::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:28:16 +0000
Received: from DM3PEPF000265BA.namprd04.prod.outlook.com
 (2603:10b6:5:334:cafe::24) by DM6PR04CA0018.outlook.office365.com
 (2603:10b6:5:334::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:28:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BA.mail.protection.outlook.com (10.167.23.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:28:15 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:28:13 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:28:13 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:28:13 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Gang Ba <Gang.Ba@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/3] drm/amdkfd: enable indirect buffer support for SDMA user
 queues
Date: Fri, 18 Dec 2026 13:28:05 -0500
Message-ID: <20261218182805.1352177-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182805.1352177-1-alexander.deucher@amd.com>
References: <20261218182805.1352177-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BA:EE_|SA3PR12MB7974:EE_
X-MS-Office365-Filtering-Correlation-Id: f659e953-bae3-43ef-215e-08df5d34aead
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|23010399003|36860700016|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|261009223027099003|10067099003|261026140227099003|56012099006|11063799006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Ji4rS4A8G3SdgOM18NDlcST0xIZMe0bxRGXjorAt1OUyYTKqBwkdS1xXX9o6YYagOAeb8/kWTR2lYcML0dFf2Ls231VydM/cbCQlCwyeHtYmQ8mrT6ApoSotQh/KLQ7gkttIDejkcUtFgRVxPRb9LfjYpUVplc/FVdIp4mz3OAVbOCv6k9oUN9BaV3LROlNJyFwD0HwoWWGLc3FXrRt+bQIAKUg70rS1NLlLzHx+gnXrLyo8mUbfwhUOOhGqzI0X+gfhi3EejzBw8qNirIQmTpuXqXEs5SIALarP1TyPXGZcoVeSPdQPaTHb6DRML0FwJ2LiLdfni3hV3PCUfULOyOvlUMGFqCB7VdWUDGlrm+6T2Bl2+zo1l2TxB7+SPo5eu2w9QRtdkxDPvkHoYHgsxltDwtjLtteL6iYfPDdEkyEFTlcNvTRqbFGAHnoEmlWDf8auaDhRWFju9dZEFWrVso9wTy7UPh9odUachrHXlNSAU0IASD1axch8uSQkDDUgpUVfDf7iM86Lwli6b3iSzvlLEgDqQULEw6dwDp4ut5vtFKuS71u3GblW21197Tx3paHiSpnWogPb82aTvrDncQg1yaaTGlk78Ziow6ReqNXi7P+utTC6+5/32S+PMhyapB5w8c44o7woTLozFemY463jI8ETY7FAW6EMO3w754FXZ1DHIyaslhs2e0zCsuPrgQm1UQW1H0IR5VRrWyy5jQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(23010399003)(36860700016)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(261009223027099003)(10067099003)(261026140227099003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Z+MV90LrPW69IslFK7APUgV8pJ+BNXn0zpp8FRR3bc0wDohhEUpn8Ex/U0oUJqmMv6D1JN1/RzoFRqi/XgQqizuVaF5raU2QU9+CaEpCsEq0ogt1gexhnbZGKQsoXO0RIlN5qWQhWmhW9qK1/HOtUdGcCNSMGPOeeMw0UXr0KhHKnafYj/4/Mb9OmeaOBLsCzO8J9OBL3g4lTLhKrBtLWA3oCmlktH8JL6AOXa96IhQ5MSEUcQfEPpyO3O3cPOYIzm5gPtUz9Yyu6x905W1i5LuswLxOyeModRx4dKf0IPTbu40Q6jo5EJ97J507lT7HXvg6d2ifIVrrYPqCRUPNmnhaSDGv3kw7tuSlE0ikRbqVylg+BJ9LjPFRYLxHSutD8DtI61H8JoS88N6g22UL2djfxF5RezpsSL8NXPkhOKhI1Ui1+a9EQ52Y/0kh+GFE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:28:15.9331 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f659e953-bae3-43ef-215e-08df5d34aead
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7974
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

From: Gang Ba <Gang.Ba@amd.com>

Enable IB_ENABLE and SWITCH_INSIDE_IB flags in the SDMA queue MQD
configuration. Without these settings, SDMA indirect buffer packets
(op=4) are silently ignored by the firmware, causing user-space
SDMA submissions with indirect buffers to fail.

The SWITCH_INSIDE_IB flag allows context switches during IB
processing to prevent starvation with long-running command buffers.

Assisted-by: Claude:Sonnet-4-5
Signed-off-by: Gang Ba <Gang.Ba@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c
index 2891ee2edb224..f66da19b56993 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c
@@ -29,7 +29,6 @@
 #include "kfd_mqd_manager.h"
 #include "v13_structs.h"
 #include "gc/gc_13_0_1_sh_mask.h"
-
 #include "amdgpu_amdkfd.h"
 
 static inline struct v13_compute_mqd *get_mqd(void *mqd)
@@ -351,6 +350,15 @@ static void update_mqd_sdma(struct mqd_manager *mm, void *mqd,
 
 	m->sdmax_queuen_dummy_reg = SDMA_RLC_DUMMY_DEFAULT;
 
+	/*
+	 * Enable indirect buffer support (IB_ENABLE) and allow context
+	 * switches during IB execution (SWITCH_INSIDE_IB) to prevent
+	 * starvation with long-running command buffers.
+	 */
+	m->sdmax_queuen_ib_cntl |=
+		SDMA0_SDMA_QUEUE0_IB_CNTL__IB_ENABLE_MASK |
+		SDMA0_SDMA_QUEUE0_IB_CNTL__SWITCH_INSIDE_IB_MASK;
+
 	q->is_active = QUEUE_IS_ACTIVE(*q);
 }
 
-- 
2.56.1

