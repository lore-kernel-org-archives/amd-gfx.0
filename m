Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4550606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G5jC8uiN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85D22112EB6;
	Fri,  4 Dec 2026 10:56:11 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18BAA112EB6
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:56:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lQSTnpWYvyotBGvOTtXcZmt9NupeGiaczeTiksN3w6EM3w89O014Cvnp0X51SrO1BoEwDPcE7glPZ1WuublggDe8Q7fuLHc6kv1n8shfPRKw6/2kf2n/g1yVzyaz7WmsXTC96aWwGZUmRcvvbkRobgwTNo5tXQZrmwce8PzCpg0kbUnqpKab0MEaN6v6BPZsblblFPoYngXpeVaJ/DzRWeqagJ4cfby/NCUsJkPO9WcjQtX60NK4SUvteCjxcRGz3QKWBKa7WNP2DRMXwOJYLw/9VCIGZt0dEHTbO8R38IxhffqlJCYh7R8m+SsRAx+cv/3HDkF3JdRWp1UAkH5xSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zVXJG0sQu67+UtAPlxwg2UPp235t/0VdlEKNQMg/mUI=;
 b=S7frcrVKxAe1uSyiGTgbodf9+5Lanq7czzXeUbFO5drqBMg5e5gNwqTxzQV/rOmS98pa5rwy3eLjsmg7yb0pXx/dU8l8p5lS7/zQWq1qEZ/7oEPONcrEsN18ZbDWBLXMmzOJ2saAY5wlYGVGQL13cumdR93UCBpNUFtlX9aUGUHYk+cRjzjKtztf4+/NQmMjX2AI7f8sXkLFIPP4hBYqROYeai6hBnEUUZx9tTkRETPE53rNU2/5fvpeB0SuPdE7/uW9TyRN6EIOh89lNG8HHEGoOWhjFIXTmWAxr9WkxwC5dpv1s1JwWdGYYncDKkKrH5QyCJ3+Pwferftv/04bSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zVXJG0sQu67+UtAPlxwg2UPp235t/0VdlEKNQMg/mUI=;
 b=G5jC8uiNoZ/gyOZawz1j6d1gCFE4V/iAUnufjaRkV1ek35mB4LmApdmbkKJ4Mt/rzaUZ6sNdYmklMGUB10EKoKm8Pjbin/x0ajDJIvh1jv0+0/FDd+8k5ILFtPhRCqSbi6+yXO9aaK3hfLdzl0fM/bot+hR3GB38eYv1GyNnpxY=
Received: from SJ0PR03CA0128.namprd03.prod.outlook.com (2603:10b6:a03:33c::13)
 by SA3PR12MB7999.namprd12.prod.outlook.com (2603:10b6:806:312::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:55:59 +0000
Received: from SJ5PEPF000001EA.namprd05.prod.outlook.com
 (2603:10b6:a03:33c:cafe::44) by SJ0PR03CA0128.outlook.office365.com
 (2603:10b6:a03:33c::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Fri, 4
 Dec 2026 10:55:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001EA.mail.protection.outlook.com (10.167.242.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:55:58 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:58 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:57 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:55 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 23/34] drm/amd/sriov: add PSP 15.0.3 VF access gate
 provider
Date: Fri, 4 Dec 2026 18:55:49 +0800
Message-ID: <4c5c6d9c392d4d5aa667400d576bf6d734599109.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EA:EE_|SA3PR12MB7999:EE_
X-MS-Office365-Filtering-Correlation-Id: ab02364e-ea3b-462e-740f-08df51f52dc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|261022115727099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261021130227099003|261026130827099003|261021133027099003|261026121527099003|261026135527099003|261022113327099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: piuEBKmbui2GhAmLOzFq1ShrBQrsiqn6t4o74Z735aBkDpQU4N6R04LYUCm+WQsf9Wa5WmGud4G+kOu3D2DEVr3bI+tf3RcXsVBLAOQ0WxJYTv10Un3FcRWaSMZPzbzexBctHghZZuVHf7M3abF6wb0xbuTRxB1pMfpmEQ1e8Uu5JwGI+pXr+IHrvc+/kMrxah3CvSOfn8J74U3VDs6nZyDdkgoudAQ+2tYQKe+j+4v+Cn6Mw0EwS/qPSGaiYMuUHHboBbA5MkpmB/LlEwNOMUwPO/pr+dImPnlpAwmO1Ckur7PmjkfEwXIWfczcSkcIvNthvRLos2uViM+bEQFbN3LtXpBTmqGtKdzbQOve3pvl1NejQZZHeI15zT3etbtnpcwV27jmvw3PZNe9/mjO3Vy2+3+SFpXaUkBpvKl2PswI+EMu79sjMoBtrhqZ0wuNshrupoZZhJb0NeVv7AV3wul1BP8NFI4SsVgqypk9eXltOTDMNymoWytyM81cwHjruUc+A6rsCYMX5qWQyyffqXQuOKkUXITdwckzXdAaWWJ1EV9H64/MMa4/McVt1f5TdJHXi8OrrwKF8oCYRcA8SDauwfbmBqn5IRSPW+Q6LrYKIL/D0JFinbmWs7uHFRgHjiTt66VCgbOQ5myYfumRWY5o7I2x5utCY+/VrmHP8ZnYzt9SKh+luEb5yX9i3W5KwSeteuvI3IcQ/eYNvjY4BQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(261022115727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261021130227099003)(261026130827099003)(261021133027099003)(261026121527099003)(261026135527099003)(261022113327099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7k7qymc9Kp4psvXoV6vawKsO4WF6mNv5jZpP5yfoRYsPI95R5SC5MdKUkEwSIXbcnqpGM0AC3RanSpHsutB8HnCLIplKmc9F+zcqbEpGTn+pJrlgVQ84nd6g1k2W2rpo53DDIPSsYKLMwoSAitp1grx2ScJ4f/9GDfoau1vt+apZSDt5G5fqckWrSbUROc9KeXsK59mJsjSYn3eylzWKXhfrUdlNa0my6qZOrmzY17w3PV49xWm+pMHWLwZT1WCfoEz5sON9qn5hyTUDzgQlLzp5ivYUK5Nm6QV8gs0cet4QS6c9fbGfzms9BwZjiPQMm+7lOHKztagUQzxb0yKUcpkeG8IMFWbX/rCf+KyEjsSEElDQfRLOTnOF5snDuEBaTU198Tqbjl6K8yLOijZoRCTgn/GzVfRxMWx0oZVNr0NpBUU6n7GSn5dJ1lg61+0L
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:55:58.5658 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab02364e-ea3b-462e-740f-08df51f52dc9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7999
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PSP VF access gate backend for mailbox interrupt routing, guest
MC configuration and VF firmware clear commands.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c      |  11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h      |   6 +
 drivers/gpu/drm/amd/sriov/Makefile           |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c            |  16 +
 drivers/gpu/drm/amd/sriov/sriov.h            |  12 +
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c | 298 +++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h |  32 ++
 7 files changed, 370 insertions(+), 6 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 0d05444f565c..9138095a3bd7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -933,10 +933,9 @@ static bool psp_err_warn(struct psp_context *psp)
 	return true;
 }
 
-static int
-psp_cmd_submit_buf(struct psp_context *psp,
-		   struct amdgpu_firmware_info *ucode,
-		   struct psp_gfx_cmd_resp *cmd, uint64_t fence_mc_addr)
+int psp_cmd_submit_buf(struct psp_context *psp,
+		       struct amdgpu_firmware_info *ucode,
+		       struct psp_gfx_cmd_resp *cmd, uint64_t fence_mc_addr)
 {
 	int ret;
 	int index;
@@ -1023,7 +1022,7 @@ psp_cmd_submit_buf(struct psp_context *psp,
 	return ret;
 }
 
-static struct psp_gfx_cmd_resp *acquire_psp_cmd_buf(struct psp_context *psp)
+struct psp_gfx_cmd_resp *acquire_psp_cmd_buf(struct psp_context *psp)
 {
 	struct psp_gfx_cmd_resp *cmd = psp->cmd;
 
@@ -1034,7 +1033,7 @@ static struct psp_gfx_cmd_resp *acquire_psp_cmd_buf(struct psp_context *psp)
 	return cmd;
 }
 
-static void release_psp_cmd_buf(struct psp_context *psp)
+void release_psp_cmd_buf(struct psp_context *psp)
 {
 	mutex_unlock(&psp->mutex);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
index 305810fcedf1..1ed66754c9bf 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
@@ -629,6 +629,12 @@ extern int psp_wait_for_spirom_update(struct psp_context *psp, uint32_t reg_inde
 
 int psp_execute_ip_fw_load(struct psp_context *psp,
 			   struct amdgpu_firmware_info *ucode);
+struct psp_gfx_cmd_resp *acquire_psp_cmd_buf(struct psp_context *psp);
+/* The caller must hold the command buffer acquired above. */
+int psp_cmd_submit_buf(struct psp_context *psp,
+		       struct amdgpu_firmware_info *ucode,
+		       struct psp_gfx_cmd_resp *cmd, uint64_t fence_mc_addr);
+void release_psp_cmd_buf(struct psp_context *psp);
 int psp_iovm_drv_submit_cmd(struct psp_context *psp,
 			    uint32_t iovm_drv_int_ver,
 			    uint32_t command_id,
diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 8ab8505ef554..00b13c6d1c0d 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -34,3 +34,4 @@ AMD_SRIOV_FILES += ../sriov/sriov_mailbox.o
 AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
 AMD_SRIOV_FILES += ../sriov/sriov_ffbm.o
 AMD_SRIOV_FILES += ../sriov/sriov_vfmgr.o
+AMD_SRIOV_FILES += ../sriov/sriov_psp_15_0_3.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 6f5eda022c7c..715ada5ca09f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -32,6 +32,7 @@
 #include "sriov_gfx_v13_0.h"
 #include "sriov_gmc_v13_0.h"
 #include "sriov_nbif_v7_10.h"
+#include "sriov_psp_15_0_3.h"
 
 #define SRIOV_RUNTIME_RESERVE	SZ_512M
 #define SRIOV_DEFAULT_PF_SIZE	SZ_256M
@@ -90,6 +91,17 @@ static int sriov_set_gmc_funcs(struct amdgpu_device *adev)
 	}
 }
 
+static int sriov_set_psp_funcs(struct amdgpu_device *adev)
+{
+	switch (amdgpu_ip_version(adev, MP0_HWIP, 0)) {
+	case IP_VERSION(15, 0, 3):
+		adev->sriov->psp_funcs = &sriov_psp_15_0_3_funcs;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int sriov_set_init_funcs(struct amdgpu_device *adev)
 {
 	sriov_init_func_add(adev, &sriov_gpuiov_func);
@@ -130,6 +142,10 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		goto err_fini;
 
+	r = sriov_set_psp_funcs(adev);
+	if (r)
+		goto err_fini;
+
 	r = sriov_set_init_funcs(adev);
 	if (r)
 		goto err_fini;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index e350ba1a04aa..f5387c25ac27 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -91,6 +91,17 @@ struct sriov_nbio_funcs {
 	int (*mailbox_reset)(struct amdgpu_device *adev);
 };
 
+struct sriov_psp_funcs {
+	int (*set_mb_int)(struct amdgpu_device *adev, unsigned int vf_idx,
+			  bool enable);
+	int (*get_mb_int_status)(struct amdgpu_device *adev,
+				 unsigned int vf_idx, bool *enabled,
+				 u32 *mb_status);
+	int (*program_guest_mc_settings)(struct amdgpu_device *adev,
+					 unsigned int vf_idx, u64 vf_fb_size);
+	int (*clear_vf_fw)(struct amdgpu_device *adev, unsigned int vf_idx);
+};
+
 #define SRIOV_MAX_INIT_FUNCS	16
 
 #define SRIOV_VF_FB_ALIGNMENT	SZ_16M
@@ -102,6 +113,7 @@ struct amdgpu_sriov {
 	const struct sriov_gfx_funcs *gfx_funcs;
 	const struct sriov_nbio_funcs *nbio_funcs;
 	const struct sriov_gmc_funcs *gmc_funcs;
+	const struct sriov_psp_funcs *psp_funcs;
 	u64 flags;
 	struct sriov_gpuiov gpuiov;
 	struct sriov_mailbox mailbox;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
new file mode 100644
index 000000000000..71aa464b9548
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
@@ -0,0 +1,298 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include <linux/slab.h>
+
+#include "amdgpu.h"
+#include "amdgpu_psp.h"
+#include "sriov.h"
+#include "sriov_psp_15_0_3.h"
+#include "gc/gc_13_0_1_offset.h"
+#include "mmhub/mmhub_5_0_1_offset.h"
+#include "nbif/nbif_7_10_0_offset.h"
+
+enum sriov_psp_ih_reg {
+	SRIOV_PSP_GC_MC_SYSTEM_APERTURE_HI = 0x5,
+	SRIOV_PSP_GC_MC_SYSTEM_APERTURE_LO = 0x6,
+	SRIOV_PSP_MM_MC_SYSTEM_APERTURE_HI = 0x7,
+	SRIOV_PSP_MM_MC_SYSTEM_APERTURE_LO = 0x8,
+	SRIOV_PSP_GC_MC_VM_FB_LOCATION_TOP = 0x9,
+	SRIOV_PSP_GC_MC_VM_FB_LOCATION_BASE = 0xA,
+	SRIOV_PSP_MM_MC_VM_FB_LOCATION_TOP = 0xB,
+	SRIOV_PSP_MM_MC_VM_FB_LOCATION_BASE = 0xC,
+	SRIOV_PSP_HDP_NONSURFACE_BASE_HI = 0xD,
+	SRIOV_PSP_HDP_NONSURFACE_BASE = 0xE,
+	SRIOV_PSP_RCC_CONFIG_MEMSIZE = 27,
+};
+
+static int sriov_psp_15_0_3_submit_cmd(struct amdgpu_device *adev,
+				       struct psp_gfx_cmd_resp *src)
+{
+	struct psp_context *psp = &adev->psp;
+	struct psp_gfx_cmd_resp *cmd;
+	int r;
+
+	if (!src)
+		return -EINVAL;
+
+	cmd = acquire_psp_cmd_buf(psp);
+	memcpy(cmd, src, sizeof(*cmd));
+	memset(&cmd->resp, 0, sizeof(cmd->resp));
+
+	r = psp_cmd_submit_buf(psp, NULL, cmd, psp->fence_buf_mc_addr);
+	memcpy(&src->resp, &cmd->resp, sizeof(src->resp));
+
+	release_psp_cmd_buf(psp);
+
+	if (!r && src->resp.status)
+		r = -EIO;
+
+	return r;
+}
+
+static int sriov_psp_15_0_3_set_mb_int(struct amdgpu_device *adev,
+				       unsigned int vf_idx, bool enable)
+{
+	struct psp_gfx_cmd_resp *cmd;
+	bool resp_enable;
+	int r;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	cmd = kzalloc_obj(*cmd);
+	if (!cmd)
+		return -ENOMEM;
+
+	cmd->cmd_id = GFX_CMD_ID_VFGATE;
+	cmd->cmd.cmd_vfgate.target_vfid = vf_idx;
+	cmd->cmd.cmd_vfgate.action = enable ? GFX_SCMD_VFGATE_ENABLE :
+					       GFX_SCMD_VFGATE_DISABLE;
+
+	r = sriov_psp_15_0_3_submit_cmd(adev, cmd);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV PSP: VF%u VFGATE %s failed r=%d status=0x%x mbstatus=0x%08x\n",
+			 vf_idx, enable ? "enable" : "disable", r,
+			 cmd->resp.status, cmd->resp.sriov_mbstatus);
+		goto out_free;
+	}
+
+	resp_enable = !!(cmd->resp.sriov_mbstatus & SRIOV_MBSTATUS_ISENABLED_MASK);
+	if (resp_enable != enable)
+		r = -EIO;
+
+out_free:
+	kfree(cmd);
+	return r;
+}
+
+static int sriov_psp_15_0_3_get_mb_int_status(struct amdgpu_device *adev,
+					      unsigned int vf_idx,
+					      bool *enabled, u32 *mb_status)
+{
+	struct psp_gfx_cmd_resp *cmd;
+	int r;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+	if (vf_idx >= adev->num_vfs || !enabled || !mb_status)
+		return -EINVAL;
+
+	cmd = kzalloc_obj(*cmd);
+	if (!cmd)
+		return -ENOMEM;
+
+	cmd->cmd_id = GFX_CMD_ID_VFGATE;
+	cmd->cmd.cmd_vfgate.target_vfid = vf_idx;
+	cmd->cmd.cmd_vfgate.action = GFX_SCMD_VFGATE_STATUS;
+
+	r = sriov_psp_15_0_3_submit_cmd(adev, cmd);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV PSP: VF%u VFGATE status failed r=%d status=0x%x mbstatus=0x%08x\n",
+			 vf_idx, r, cmd->resp.status, cmd->resp.sriov_mbstatus);
+		goto out_free;
+	}
+
+	*mb_status = cmd->resp.sriov_mbstatus;
+	*enabled = !!(cmd->resp.sriov_mbstatus & SRIOV_MBSTATUS_ISENABLED_MASK);
+
+out_free:
+	kfree(cmd);
+	return r;
+}
+
+static int sriov_psp_15_0_3_program_register(struct amdgpu_device *adev,
+					     unsigned int vf_idx,
+					     u32 reg_value, u32 reg_value_hi,
+					     enum sriov_psp_ih_reg reg_id)
+{
+	struct psp_gfx_cmd_resp *cmd;
+	int r;
+
+	cmd = kzalloc_obj(*cmd);
+	if (!cmd)
+		return -ENOMEM;
+
+	cmd->cmd_id = GFX_CMD_ID_PROG_REG;
+	cmd->cmd.cmd_setup_reg_prog.reg_value = reg_value;
+	cmd->cmd.cmd_setup_reg_prog.reg_value_hi = reg_value_hi;
+	cmd->cmd.cmd_setup_reg_prog.reg_id = reg_id;
+	cmd->cmd.cmd_setup_reg_prog.target_vfid = vf_idx;
+
+	r = sriov_psp_15_0_3_submit_cmd(adev, cmd);
+	kfree(cmd);
+
+	return r;
+}
+
+static int sriov_psp_15_0_3_program_guest_mc_settings(struct amdgpu_device *adev,
+						      unsigned int vf_idx,
+						      u64 vf_fb_size)
+{
+	struct sriov_vf_resource *res;
+	u64 fb_base;
+	u64 fb_top;
+	u64 fb_location_base;
+	u64 fb_location_top;
+	u32 sys_aper_lo;
+	u32 sys_aper_hi;
+	u32 nonsurface_mc_lo;
+	u32 nonsurface_mc_hi;
+	u32 vf_fb_size_mb;
+
+	if (!vf_fb_size)
+		return -EINVAL;
+
+	fb_base = adev->gmc.fb_start;
+	fb_top = fb_base + vf_fb_size - 1;
+
+	fb_location_base = fb_base >> 24;
+	fb_location_top = fb_top >> 24;
+	sys_aper_lo = lower_32_bits(fb_base >> 18);
+	sys_aper_hi = lower_32_bits(fb_top >> 18);
+	nonsurface_mc_lo = lower_32_bits(fb_base >> 8);
+	nonsurface_mc_hi = upper_32_bits(fb_base >> 8);
+	vf_fb_size_mb = lower_32_bits(vf_fb_size >> 20);
+
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
+					      lower_32_bits(fb_location_base),
+					      upper_32_bits(fb_location_base),
+					      SRIOV_PSP_GC_MC_VM_FB_LOCATION_BASE))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
+					      lower_32_bits(fb_location_top),
+					      upper_32_bits(fb_location_top),
+					      SRIOV_PSP_GC_MC_VM_FB_LOCATION_TOP))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx, sys_aper_lo, 0,
+					      SRIOV_PSP_GC_MC_SYSTEM_APERTURE_LO))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx, sys_aper_hi, 0,
+					      SRIOV_PSP_GC_MC_SYSTEM_APERTURE_HI))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
+					      lower_32_bits(fb_location_base),
+					      upper_32_bits(fb_location_base),
+					      SRIOV_PSP_MM_MC_VM_FB_LOCATION_BASE))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
+					      lower_32_bits(fb_location_top),
+					      upper_32_bits(fb_location_top),
+					      SRIOV_PSP_MM_MC_VM_FB_LOCATION_TOP))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx, sys_aper_lo, 0,
+					      SRIOV_PSP_MM_MC_SYSTEM_APERTURE_LO))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx, sys_aper_hi, 0,
+					      SRIOV_PSP_MM_MC_SYSTEM_APERTURE_HI))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
+					      lower_32_bits(nonsurface_mc_lo),
+					      upper_32_bits(nonsurface_mc_lo),
+					      SRIOV_PSP_HDP_NONSURFACE_BASE))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
+					      lower_32_bits(nonsurface_mc_hi),
+					      upper_32_bits(nonsurface_mc_hi),
+					      SRIOV_PSP_HDP_NONSURFACE_BASE_HI))
+		return -EIO;
+	if (sriov_psp_15_0_3_program_register(adev, vf_idx, vf_fb_size_mb, 0,
+					      SRIOV_PSP_RCC_CONFIG_MEMSIZE))
+		return -EIO;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	if (!res->res_mapped || !res->vf_mmio) {
+		dev_err(adev->dev,
+			"SR-IOV PSP: VF%u RCC_HW_DEBUG skipped, VF MMIO not mapped\n",
+			vf_idx);
+		return -EIO;
+	}
+
+	writel(vf_fb_size_mb,
+	       res->vf_mmio + 4 * SOC15_REG_OFFSET(NBIO, 0,
+						   regRCC_DEV0_EPF0_RCC_HW_DEBUG));
+
+	return 0;
+}
+
+static int sriov_psp_15_0_3_clear_vf_fw(struct amdgpu_device *adev,
+					unsigned int vf_idx)
+{
+	struct psp_gfx_cmd_resp *cmd;
+	int ret;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	cmd = kzalloc_obj(*cmd);
+	if (!cmd)
+		return -ENOMEM;
+
+	cmd->cmd_id = GFX_CMD_ID_CLEAR_VF_FW;
+	cmd->cmd.cmd_clear_vf_fw.target_vf = vf_idx;
+
+	ret = sriov_psp_15_0_3_submit_cmd(adev, cmd);
+	if (ret)
+		dev_warn(adev->dev,
+			 "SR-IOV PSP: VF%u clear VF FW failed r=%d status=0x%x\n",
+			 vf_idx, ret, cmd->resp.status);
+
+	kfree(cmd);
+	return ret;
+}
+
+const struct sriov_psp_funcs sriov_psp_15_0_3_funcs = {
+	.set_mb_int = sriov_psp_15_0_3_set_mb_int,
+	.get_mb_int_status = sriov_psp_15_0_3_get_mb_int_status,
+	.program_guest_mc_settings = sriov_psp_15_0_3_program_guest_mc_settings,
+	.clear_vf_fw = sriov_psp_15_0_3_clear_vf_fw,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h
new file mode 100644
index 000000000000..fe865b815a80
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __SRIOV_PSP_15_0_3_H__
+#define __SRIOV_PSP_15_0_3_H__
+
+struct sriov_psp_funcs;
+
+extern const struct sriov_psp_funcs sriov_psp_15_0_3_funcs;
+
+#endif
-- 
2.34.1

