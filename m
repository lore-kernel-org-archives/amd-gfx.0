Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449D8606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sYKSpJAu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C260A10ECE6;
	Mon, 28 Dec 2026 02:54:56 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010006.outbound.protection.outlook.com
 [40.93.198.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A17410EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AzMLStoU1oqxV53Jd2fEjlnpwY5ARNgarg5DGVHY8e9e1KUrwVW3uEO8eNtutyUcjJc/Nw5HtdOAuB1MvISyIPs83zJ1Sv2BkwDIECvZxlyDzFXEzeTW6UhdF8cO+IT+PMkY92zY4pw0c4NDR5IzlEcjcxKpXdA9Bu3iULmiRir8O+2uHOWz4Hnd1e42k+Yo7b4qn4psumBoGkoscXP5zJsLHqTvZcWRT8wW9dsgjIDAGPRHcBFv21VgssU6TYERuyBfMBxNO7FMLzJ1KvPE3mJdpYtQ7nLTwYbZ6M41l71dIrAPFtjO7dcgi+Pw4ReNidN8N4Nu1vplZY8SwBmTcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o9zroZPC9o242YwVoj8+QvCu9tmGxH1GHe+Vtp7ZKSI=;
 b=lZ/bhY5VdLU7BjZvKyhC5oAqmjLeFGrj0PS682fZxqtj7EazNzLw5KDu/jzf9yDLx19KaQA4YW92rgUpzuN0oA6cMOW2Nmj2z9BhyGhxwLCuljgSNWsBEPXaHPSpC10wqh3dqb6wCLYv3HMjRwj29rb8o0zXjsE0E6ik4uh7c+Ltlb09PO3EKwOECdpogdl0wt+BQM92Jnq5gOrcuIesA/dF/HY7T0PhvHcGc+Sz44SRCxOeHsYrLU/3A0Jnl6cr1neepEfoPDTWuf5VnYaJ4oKiYhX2qhgXh3+L02CxceDl+950U1VJlUIeOUrWfc7HF+oejS7PoCmvUX/Hyqg4JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o9zroZPC9o242YwVoj8+QvCu9tmGxH1GHe+Vtp7ZKSI=;
 b=sYKSpJAuCECDqusOUzDjR9/I4xea8Bw+QZQDLJusxWRhe8lA4Ki5tFnkDYsE1nczJJEGWmIRy7WRPc2WOe5MU33ucRfWS2l8XyE53qAH6YqquR+qB0/d9RG1u+0+Bgz65d3XXLULd+Eg3B0rRNOP0PvJo0hoZnckbE4WrDvmFZY=
Received: from PH0PR07CA0088.namprd07.prod.outlook.com (2603:10b6:510:f::33)
 by SJ2PR12MB8184.namprd12.prod.outlook.com (2603:10b6:a03:4f2::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:34 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:f:cafe::aa) by PH0PR07CA0088.outlook.office365.com
 (2603:10b6:510:f::33) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:33 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:31 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 35/38] drm/amd/ras: handle the PMFW bad page interrupt
Date: Mon, 28 Dec 2026 10:51:33 +0800
Message-ID: <20261228025136.2488454-35-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|SJ2PR12MB8184:EE_
X-MS-Office365-Filtering-Correlation-Id: bd64568d-c76c-4433-c52e-08df648de6e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|261009221227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: bCGmGQk75BC3CCoBCvzHghd531cgkWIne/dpLvBSAKK4aGad52bDHoQXCYNqWDfc/Jr9jVrg8z+EehvQsL3i7G2GcFzbMwOcu7HB8wp8J+UF3bNzSdvL8IhBGvkI58E3boBLHGdKvOwJm7SWmAzM346ubR3ZxW9ZYgj1lAiOf6yPfZhY+utsmHZZ+macF1IP7YOk4QDtHcb02O+lRBhBfgI9VlaSnyL1V+2nxPj4HocmAArwj7dXMC4NQp15hDslHlnSevq2o//BsDJPQre/UxWEy6v6ZTqS7Sjo9IFVaQSLDgctstbQNxL7gkQ08HvdBgUxyBq/d3kfLqV3sQ91siAQi6k/D0KqYwetfHYWemMipj4wLan6OlTNJ45xo8pfQOeeVqh4HPUy5+31zeNnX5rjn6bGOSq4Df0UNgBuoos661QSETjAkP81YY8uim9TpspKFALKc0kE6xy35pz8WN227ISjJyAoAFFTPIjFDufXQ+miN1esKfdFYdI4eub6vsQoPdIaoi6fPgVsDhEQeUcBRW4vnZvTW4U24d6mwDJoZ2JWlfuibfIji6Rp+/SqFls24wAM/5yEGctqwXTv1kD5QjEOac+gbfoIS3SGzb4D24bTGTrrd/9Zw4i45SvdQXxEXfF+q2FbkRHSgW86nw+uGiW+ce0Nz8tdRU95oSTW03iNeaFS8t2a5Qd+arWpDxWTvqtDZi9QMKTwfLUhqQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1N51r6+hmY/rw4/qKaT+J+m0l7FEUjRo4WkDcxulROqiEJbaWjxFgS/1J6LNoBsFxzqCcIvll+c6GJwqXwdr9pXfPfvFUuwpkp9C3qH5h4K+XoiYNxAW6Jd3xcWzWhSFckDxJCbE2HHJHa77ditv6Bt5ZbXn9dViyoME8reqYGR7cLvS2eIi5ZxYns5k4vTsEjvToClNgG4WONMg2iTSNZ14F5W6mNo8XlBWIL4SbP/7Tvd+hvYAuGQY92oDV/isZL+rMYDfLkGjXqpjTsYZXjOHKWj72/2TgiKXm1C6di2Zssde3l6aKUVOxb8f94bIZnhcQaD5zV0RPAbcCNTuJd1qCJGKwJmICicA0r0dH8o+oflXlF8EzkGNmo139sWSeopkOmfoajMtiorX616oRLyWb9lITdMAV0vepxyvB8eQscyFGmiToqLM8CnBl8+h
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:33.4897 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd64568d-c76c-4433-c52e-08df648de6e2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8184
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

PMFW raises an MP1 software interrupt once a new bad page record is
appended and the RMA status has been updated. Wake the RAS process
thread on it so the new records and the RMA status are picked up right
away.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 .../amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_8.h |  1 +
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c   |  4 ++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c       | 10 ++++++++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h       |  1 +
 4 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_8.h b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_8.h
index 6993d866183d..61a9896df1b1 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_8.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_8.h
@@ -276,6 +276,7 @@ typedef struct {
 #define IH_INTERRUPT_ID_TO_DRIVER                   0xFE
 #define IH_INTERRUPT_CONTEXT_ID_THERMAL_THROTTLING  0x7
 #define IH_INTERRUPT_VFFLR_INT                      0xA
+#define IH_INTERRUPT_HBM_BP_INT                     0xB
 
 /* thermal over-temp mask defines for IH interrup to host */
 #define THROTTLER_PROCHOT_BIT           0
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index c2876155b571..a4764567315e 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -37,6 +37,7 @@
 #include "mp/mp_15_0_8_sh_mask.h"
 #include "smu_v15_0.h"
 #include "amdgpu_fru_eeprom.h"
+#include "amdgpu_ras_mgr.h"
 
 #undef MP1_Public
 
@@ -1315,6 +1316,9 @@ static int smu_v15_0_8_irq_process(struct amdgpu_device *adev,
 					schedule_work(&smu->throttling_logging_work);
 				}
 				break;
+			case IH_INTERRUPT_HBM_BP_INT:
+				amdgpu_ras_mgr_handle_pmfw_ras_interrupt(adev);
+				break;
 			default:
 				dev_dbg(adev->dev, "Unhandled context id %d from client:%d!\n",
 									ctxid, client_id);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 044fe17cb783..5c940144fe23 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -638,6 +638,16 @@ int amdgpu_ras_mgr_handle_fatal_interrupt(struct amdgpu_device *adev, void *data
 	return ras_core_handle_nbio_irq(ras_mgr->ras_core, data);
 }
 
+int amdgpu_ras_mgr_handle_pmfw_ras_interrupt(struct amdgpu_device *adev)
+{
+	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
+
+	if (!amdgpu_ras_mgr_is_ready(adev))
+		return -EPERM;
+
+	return ras_process_add_interrupt_req(ras_mgr->ras_core, NULL, false);
+}
+
 uint64_t amdgpu_ras_mgr_gen_ras_event_seqno(struct amdgpu_device *adev,
 			enum ras_seqno_type seqno_type)
 {
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 9e97444b1658..9f127d815b43 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -74,6 +74,7 @@ struct amdgpu_ras_mgr *amdgpu_ras_mgr_get_context(
 int amdgpu_enable_uniras(struct amdgpu_device *adev, bool enable);
 bool amdgpu_uniras_enabled(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_handle_fatal_interrupt(struct amdgpu_device *adev, void *data);
+int amdgpu_ras_mgr_handle_pmfw_ras_interrupt(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_dispatch_interrupt(struct amdgpu_device *adev, struct ras_ih_info *ih_info);
 int amdgpu_ras_mgr_update_ras_ecc(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, struct ras_reset_info *reset);
-- 
2.43.0

