Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BDB606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G2os1obt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5F3511236D;
	Wed,  2 Dec 2026 15:52:18 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013006.outbound.protection.outlook.com
 [40.93.196.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06377112374
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p9bfhBvTGL4qe6epBc2yYT11jmBLO8ALifYcv9IDBzPlf9G2H7gjDm7kfZCQ2MJBj+PHHhiJL86sWR/uZFrYytpvojpRGlJWyuxzOWZRDs755TihN24Iqpd7znSzmqvHt8VhfxjXU7TOf8y9eGvKzdGzb6gEJzSbauIa1D0ltAYM214whokW9Zs9lVDfZlNkKbfmgbAbMD/b3L4syS3tY1euv9HFDwVCgQl1sy8yhTExrqtaOmLo9gTCnD/Wjc7HBhpJE1r0cMv/m4VhHaF404+bUhQZWrQ+FlVwXcBxPMDrb6XYaWQz7k+fdXM9pOt2GRNdk5fLtMuTnpl2S3FGog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s7pCP+vvm5V7Jbo8GxU0CixvZE6JQ41Eglxw/IZBLD8=;
 b=JMTI8SDPmUbphdNdN2Z/x3MiO3WTrCMHljWQUquxjdHjkK5WNZ3dkQjeI9pM6zgcZ682RHx3y0QTGLuuR9EkMgt0x8wzUoz2Toh4xWoeSsz8m7/QTTBaKoHZCmrysf4PDnue1JXyEeKJSXgakfT4YtLkt1mgJLY/6zi6FzO3rbjEKjT7BhMOdcod1b8jLE60mpPnUR8RDsqbXJJxLqoC8p+mHNZ36rqj/+AG+tHTcRiM+akPWne8W7WL7hcF98AISXFOu8qJ+lDUxkWN6QGLuBU1jHzXmI/mS335oUcLIonB2D4xVaVXoreoRhF5IGO2PHiei9L8lonuEzvqkUnMRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s7pCP+vvm5V7Jbo8GxU0CixvZE6JQ41Eglxw/IZBLD8=;
 b=G2os1obtK4F2kuqbsf6fePJgyujnnLap9P6XDMdMFSseKZeQR7DvPwkBrxLbcd4UHjPylUJjfGfByGp7djKIPiPwYgdCE+Oc3IiCuItwy2B2yBEIupTTkyBAEbCqf1r0lbP32hf4XT2w8YGeKxRAKoPcoujEJxgoMu3n7vJrThE=
Received: from MW4PR03CA0323.namprd03.prod.outlook.com (2603:10b6:303:dd::28)
 by MN2PR12MB4111.namprd12.prod.outlook.com (2603:10b6:208:1de::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 15:52:04 +0000
Received: from BY1PEPF0001AE16.namprd04.prod.outlook.com
 (2603:10b6:303:dd:cafe::39) by MW4PR03CA0323.outlook.office365.com
 (2603:10b6:303:dd::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE16.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:03 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:02 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:01 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 02/11] drm/amdgpu/mes11: add API for gang submit
Date: Wed, 2 Dec 2026 10:51:28 -0500
Message-ID: <20261202155137.1102730-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE16:EE_|MN2PR12MB4111:EE_
X-MS-Office365-Filtering-Correlation-Id: c1d22610-93e8-4429-f3cc-08df508c35bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|22082099003|18002099003|11063799006|56012099006|10067099003|261009223027099003|261028144727099003|261026140227099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: XOlOcd23bcTnRlz51miCtCEcJ13zfV/NQ5BsMij/FJFxT9ThKVGv5VoMAEIVdnB/mrVVXe0kWs48BNZ2L+7hpMCb0T8SGYloVDf/v8HO1bCzk18/MSI/o27ALYXUpLLPYr8Oda8u9hURSu1++LKoqTxBWjFUZey/0FyMEGKUtaCjhfPevn7E5HTMAhxVe3vf2SO0DbpVAOkwlXcIO/dcvw51Qo73rZBAu2r24LoBXFSHFxkHMdzmJhtms+NZp06swfQXMhOfDPRvzJkls4mHyXh0a0MZxKlEJAQLCYbnn2K2qswn4jazit/EmcqWcVl3CQLdFCz2Mf9blISD19Mgf/tauT3hpalqo0JLGQQok9+18HOW3TdrdGe4i1ZxPxG4EkMn+YmLNyQmO904FLtoJk45J4/twJ8lqLt7tlVzYAvezlGj5r90SFoI7xyNEvsVE8oSdiPBmbXlgSD6UFCIMpbRDioBUw+FnSy5r2qS8aPvuodPsp1+sSazPyA5V4qNGY60W30iOj0TKt25F2FFra7wjQ4ChbM9hMBi9VDH05FTUH/yAjYstK1YxDwVMtkGMNSt/1mI/JPR4ELtq5XIYbS/Tku91pZwSW+9aawb9y6++rvtOr4yxG4BdEFYLUQhRDu7HIntVpASQTMKAiJePoBAG55Z7jiRhl1K1HB2Z5mOEWngQ3GJPcRadA/r5W3muJEPetrRtgzfqBVEMTForw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(22082099003)(18002099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7lRPFgAGdTzD5WjtfaSG0Ec4/xGHO03zVsgtK6zoC/MTUVjnsDi0DO9oEJkpDkfushyKmvAcqZJSZ3F4+P5dUZ0YrHaEOa97RQGbpM5gh3r27AZVue+YKK6YACeTXsL85d2H+eNMx4k4q7td0pksPwagwLtb39S/boCA32UjdBaOg/OEpA+GGCI6CTkyxUzcM2VGXaGYubYx/QPk39z+i3qhUO5CWqUK2JTjyRA8j4cQ/gBiq896QgFD2KL5HHFJprM+5rzX5ETWleQE60RjKN5PUAWJWZW9fpCqeaiIt3eZAZVEI1rP0kzT2T2RifWo0lq+InCxLLH7dDIaLr017yufDHbMpyYP++/UPSjvyYzMSjKtc5vvdNlLavOnycr8B8R3sj3idgDTHQpqO+t2Z6JvMitpK9xHNi71VBMZKpfwRTdpMmLa+wNJuUZkgMLx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:03.5856 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c1d22610-93e8-4429-f3cc-08df508c35bc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE16.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4111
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add API for setting up a gang.  Gangs schedule together.

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c        |  2 +-
 drivers/gpu/drm/amd/include/mes_v11_api_def.h | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
index 7d8a56859fce5..b9a3652496a5e 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
@@ -147,7 +147,7 @@ static const char *mes_v11_0_opcodes[] = {
 	"UPDATE_ROOT_PAGE_TABLE",
 	"AMD_LOG",
 	"unused",
-	"unused",
+	"SET_GANG_SUBMIT",
 	"SET_HW_RSRC_1",
 };
 
diff --git a/drivers/gpu/drm/amd/include/mes_v11_api_def.h b/drivers/gpu/drm/amd/include/mes_v11_api_def.h
index 6d67d015a74fb..bf2161b2328ad 100644
--- a/drivers/gpu/drm/amd/include/mes_v11_api_def.h
+++ b/drivers/gpu/drm/amd/include/mes_v11_api_def.h
@@ -64,6 +64,7 @@ enum MES_SCH_API_OPCODE {
 	MES_SCH_API_MISC			= 14,
 	MES_SCH_API_UPDATE_ROOT_PAGE_TABLE      = 15,
 	MES_SCH_API_AMD_LOG                     = 16,
+	MES_SCH_API_SET_GANG_SUBMIT             = 18,
 	MES_SCH_API_SET_HW_RSRC_1               = 19,
 	MES_SCH_API_MAX				= 0xFF
 };
@@ -688,6 +689,13 @@ struct SET_SHADER_DEBUGGER {
 	uint32_t process_context_array_index;
 };
 
+struct SET_GANG_SUBMIT {
+	uint64_t gang_context_addr;
+	uint64_t slave_gang_context_addr;
+	uint32_t gang_context_array_index;
+	uint32_t slave_gang_context_array_index;
+};
+
 enum MESAPI_MISC__CHANGE_CONFIG_OPTION {
 	MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS = 0,
 	MESAPI_MISC__CHANGE_CONFIG_OPTION_ENABLE_HWS_LOGGING_BUFFER = 1,
@@ -775,5 +783,15 @@ union MESAPI_AMD_LOG {
 	uint32_t max_dwords_in_api[API_FRAME_SIZE_IN_DWORDS];
 };
 
+union MESAPI__SET_GANG_SUBMIT {
+	struct {
+		union MES_API_HEADER    header;
+		struct MES_API_STATUS   api_status;
+		struct SET_GANG_SUBMIT  set_gang_submit;
+	};
+
+	uint32_t max_dwords_in_api[API_FRAME_SIZE_IN_DWORDS];
+};
+
 #pragma pack(pop)
 #endif
-- 
2.56.1

