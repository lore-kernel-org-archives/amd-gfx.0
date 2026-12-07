Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E22606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DByCtzY9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A36E310F12D;
	Mon,  7 Dec 2026 10:16:36 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010025.outbound.protection.outlook.com [52.101.61.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37F0010F12D
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:16:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GcnjzY64ANwF3KGq6l2V7U9QXZfotCUsvyLfzaAAOZAy8qjQ4ABz7+Kzybe0Fq0qMJHdbKHyR8uc9UWeJYiQd/LdYHy40UCrJG2F528E9XA07ExAzfyXiRuYlc2S+VtsOW/OotGOC9RdISK9bCs4wTNb5wDKOnwJaXyVGk3Nx8tA4aDcI1rcop0rRA1DzlfL6O0DOO2pMvHluHIn4NNxEMiHlXd0WJzcUJQhsW/zKaagbD7USNPBalO3VvBd6rqQE8+h6y93aguTJELSWd2gIbFehGDku0dYUTGG+ZKjKYTYk2sfBMnkeelbn8t41oQ5n348jVSYWxR7B2LtniMbbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4zrmXYtf+eaPfjnxxpceZiMvsPoMWP0auhHYIz0uPOg=;
 b=Ucji1G3rLDKi1SbaPQgNuaI5xUryWA12L6omQaQ2054E9nQTCRY4EI4ZSQZy5KOjMKjZL9/Esj2xZy+stf3cMtfsY98D5NF4EETFsZl9ITxchD2NOIN6iZlj/neYbm5HdEhZJNKbNhDPbS1bMOweWwiYel7N3uOHICICB4oVG6+Mgu1fuXACmteIn3GFrXhCyC3hXHk/X/5VFi+z11SlOCkBupViFmpd9q+AJLl6VoUTUyTSNkeyCFQ4fbM/j4kfgfPX4+O8Cwgh4pFIz5RNnc2JFwadeVZSTOsoaZmtthp4HiNqdEijltpr46p8LCWOXrjCA/fdE2DK+fHvj4snXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4zrmXYtf+eaPfjnxxpceZiMvsPoMWP0auhHYIz0uPOg=;
 b=DByCtzY9yP6Ja8jIy3BtB+uzrwcy0v0J+Zv8hb3MGxn7j6hMEcW4JL9a7Wu5KdjhGVD4c373AlTrWVdEwOrlIwE/7diLs87yGYXYoMD3T6Swjf7ipq3ot8odA93Mo5SqM+s0ukgpm4a+exIL2cadtepE55YNsDtpv1bS5W8O/yA=
Received: from BN9PR03CA0128.namprd03.prod.outlook.com (2603:10b6:408:fe::13)
 by CH9PR12MB475785.namprd12.prod.outlook.com (2603:10b6:610:353::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 10:16:27 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:408:fe:cafe::b) by BN9PR03CA0128.outlook.office365.com
 (2603:10b6:408:fe::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:16:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FA.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:16:26 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:26 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:16:25 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 05/69] drm/amd/sriov: add GFX 13.0.1
 critical-region caps
Date: Mon, 7 Dec 2026 18:16:24 +0800
Message-ID: <d6a733d7fb20d4e9b3624c712f91b4fd030b7e61.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|CH9PR12MB475785:EE_
X-MS-Office365-Filtering-Correlation-Id: 7997cb7e-779e-4d55-8d82-08df544b2767
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|10067099003|56012099006|261009223027099003|11063799006|261022075727099003|261021121427099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: eT/3UhE2NV1BKTvkPTacoU26WajgVJOGwcHUBxhuPh6s1xjuEo/8RpAcq/esV535NLNNCJJGHM81vsGtLrpTJjhxD4qE1OuNTAsqTnlnBu9+CvFkQs6K4GKU+MDq8R5GFoyOWVPCdOz88PB9T4hQlkbEtzk5lVMBAShgeBGjcMqni2+cKpg7VD1J3w4L6cxGVhLV8j7BJ+C/cxxsrblOUb3NGEW8sh9/qcZ0YhH4PizLxt2yJhwm6IO9rMI8INBzt932I6DboCvMQhNslO30j3G7x0U3f36+h9kg3RzduAfJSQx07XRegIkZI8LyKSQiVJpD9X+uZbKuiPILH9LAMLqawNx2DlzrGYbyFHTiX5X0981ncSOa3QOTiNv0qV9BYvbV/4oiALnnH4XW4S1ZBmt99dSpFK0avmMVdmDQOLgQt8rYmtzktPqA5Huk5tK1Au+REQr+cECA4QuazU/jIn6BmNu+5kAcDqR+4wxf8XLUQUnxTnizvO2xoiIqSN9dShCt9KBFhK25xEU7eb3wxZtLX6ELeKkZHbRqfUKp/y4oQGLQknEm6rQjcDpRGIMYsQ8n7FHsqyTWxtiqxdnxEeKkClt/T+mQsYVgYIVPfNnzeUXk4ZrfAyDbPoxFaYvqw6K2SDQV7vVLM5ZTjpQ8vhAw0+rs+VWRThdps1ltBxGbf8x3fjBAck9A3tWMKvAT/vpT2c10u0aJDthinro03A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(10067099003)(56012099006)(261009223027099003)(11063799006)(261022075727099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: M6Vnb3prh1sKPiN6m1FsHC6EkDgbFW9QQeYa24ijN3UWHgkZAickDlLcerPX8fgcdOJrR++xpVPNwkeV5NM/VwQpcGAABw9r51eu5dwcBGJrTieeyH31p6Skh8Oo/qbwDaMzDaZK+dEtylNqNVXNbb9N0qcq14jevxvB5/dxhDWI+NHU78Cjxdh66psalHCxKDCxm51Gca5957d06+FnS+2POcyH7kTUMxZNlUQsEfDYblZoR0bAHPL67kHr7TLIMVR4Fi/YSPHpta6XmvEnyqD9lIw0MBz++xcK87aWUuvMp0/oxN1St1595g3W5QNvqdkUfLek4n86IqSC01wnnBoTp1nzi/nAsJ4r13Qv7AWZvRMl6M+gXEPxg5Me3Rn37x+zQ7RCSshplzDenxaR1NNrW5KyqAs9xA/23SvsL67egRbUzTXdIcpWpZqZOySn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:16:26.9849 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7997cb7e-779e-4d55-8d82-08df544b2767
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB475785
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

GFX 13.0.1 reports GPU critical region V2 through the GFX provider.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h           | 1 +
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index fbb73be00cd5..05ed3e9d5209 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -71,6 +71,7 @@ struct sriov_gfx_funcs {
 					   u8 *status);
 	u32 (*gpuiov_cp_sched_state)(struct amdgpu_device *adev,
 				     unsigned int vf_idx);
+	u32 (*host_crit_region_caps)(struct amdgpu_device *adev);
 };
 
 struct sriov_gmc_funcs {
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
index ffc6b2c0af26..2c18e2fe5187 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
@@ -30,6 +30,7 @@
 #include "sriov.h"
 #include "sriov_gpuiov.h"
 #include "sriov_sched_switch.h"
+#include "sriov_vfmgr.h"
 #include "sriov_gfx_v13_0.h"
 #include "gc/gc_13_0_1_offset.h"
 #include "gc/gc_13_0_1_sh_mask.h"
@@ -279,6 +280,11 @@ static u32 sriov_gfx_v13_0_gpuiov_cp_sched_state(struct amdgpu_device *adev,
 	return RREG32_SOC15(GC, 0, regRLC_CP_SCHEDULERS);
 }
 
+static u32 sriov_gfx_v13_0_host_crit_region_caps(struct amdgpu_device *adev)
+{
+	return SRIOV_CRIT_CAP_BIT(GPU_CRIT_REGION_V2);
+}
+
 const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs = {
 	.get_gpuiov_ctrl_blocks = sriov_gfx_v13_0_get_gpuiov_ctrl_blocks,
 	.sched_copy_static_spatial_part_table =
@@ -292,4 +298,5 @@ const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs = {
 	.gpuiov_get_active_vf_status =
 		sriov_gfx_v13_0_gpuiov_get_active_vf_status,
 	.gpuiov_cp_sched_state = sriov_gfx_v13_0_gpuiov_cp_sched_state,
+	.host_crit_region_caps = sriov_gfx_v13_0_host_crit_region_caps,
 };
-- 
2.34.1

