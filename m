Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96DB606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yibAaPCK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F2D310E743;
	Fri,  4 Dec 2026 10:52:46 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012065.outbound.protection.outlook.com
 [40.107.200.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EA1F10E756
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:52:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MV6J+en/jCQGp+tGcYHM4OssCRHP5J/nKpPsjv1w0H0PuBQArV3se28gJeb5LVKKfCQ3giaBxhRepGUcAjfqyCHhlQitiYfSlVJU8bB5InaICv09iwBWL65mLPLhwTDzsRD1fEVkSWilwQBOAdjMJI/xAiKlCFlwTt3RNFCIE2d9TOqCka46ixoXA8wj9P9nlGDMiIPehaLyGJuUnLMs0wekW0yNuzgUaC2XlUG1TL/bvYagUVqYHBqrjPOHeFm8TfMy6uoqMTPfcmuFo5BYBkW8iT30kg1e/pNdO4Abnqx82amlOKD+AaqmIhKLtZxF5Ksy7kfHjm0424kReOkK+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8BgXmEoi0YyEuUgWLpTbPr+N2R4gEWiZxGdN+gJM4nE=;
 b=mw1cLAbhKOzae6LXfyBjFQlHSjkIRZWtueLmVv+7E7Yisz7PnYlMFUAemA1waI1w69CVRqbwQXM4Nk0K1MwLI/CfVR5NivCfbr3D3xAnx6guqudhh+pXxzHXxI9DOREllFBL/foiUWFvSEiTQKoSMSIr2a2wi5CeHfvKkJTpt8ApYu38d9OsOh0XYxrc0Ay/unjQNW7CzM3R2/fzOl/ek5BZ1/nV7/pdhcMclsNL5XNW3eRFHjMV4nIWtxpc1TZsyq0ob+ThqwK2OShM5IyBrP0qZRG4p886nZCIStBt0FcqwzVOvSZhsrCqXdrJ4Xtxr2+DDBq/xpT4MRYM5PwA5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8BgXmEoi0YyEuUgWLpTbPr+N2R4gEWiZxGdN+gJM4nE=;
 b=yibAaPCKC0SsFyvkXIuEoWPwIz4qkYHk+7/BBqEH0oSpIis+AOU2PHDCdZTtqJVoBZnmc5c+7nLetACw7gDC1YVMiaUYdCPi1yROtiV7blUvrD2isOGGTnEa1QAeI2wfI35YDQQZZkrsTCvwsS1rTIfDA8ceT0ytqVAEPBMTUgQ=
Received: from PH7PR17CA0052.namprd17.prod.outlook.com (2603:10b6:510:325::19)
 by LV5PR12MB9803.namprd12.prod.outlook.com (2603:10b6:408:306::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:52:36 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:325:cafe::66) by PH7PR17CA0052.outlook.office365.com
 (2603:10b6:510:325::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:52:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:52:35 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:34 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:52:33 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 03/34] drm/amd/sriov: disable PF host PM defaults
Date: Fri, 4 Dec 2026 18:52:33 +0800
Message-ID: <1d16fbf7cb23aafc126893171a32b8454acc80f0.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|LV5PR12MB9803:EE_
X-MS-Office365-Filtering-Correlation-Id: dc90bc9a-f5c9-44fa-06f2-08df51f4b4d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|3023799007|261009223027099003|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|56012099006;
X-Microsoft-Antispam-Message-Info: zbyIIRkjtwELfxuQsezts5cNLDqMWJRVrzYGydk7q/Ed602AwwvNf0eqOwND1K/LHnNL4fwAzuMI0EK5XUw4/ZfpHXg+cRynH9RPIOMOIj8uQtHTciso5Xoa+7l/VyEc+K95sQHKa4/kV7sVOM8//PmxEYIvjUeWS/7uA0GYGsfc2hGwnefemn/2IAtU7KMYFzfecfEXIzePrcXVp7ivTBj85LMRapgd/9viBsDT8Rf6Bn5yWxaDQKpDS8y4aQaStcNIcAeqwqFzQJVzh6bmZ9s0pxByBLsm78U+gK1u7GYZPidOEvBfunVrqwmHFRlN0NpotRFMzi7IIUcoyeRsrXJSxPlGjujeiIC6rH+bp/YvWhR++EzVi9LovwYEVYw1tRTo0QULjP9IDlbt5j6dsFr73lY34OUA/q8WKUrJ3tWAOHvy8e2dQJ3V84BVEyx5cFgbHRK7rEhRzLSOGiGA8vhDqJDBzGJQKjjcbtL095oGJFlaQHwhxZ3AaNErAAGxiFnZ8azA2qI7EbQ2qVIR3Kxu69QK27Iy8PWUuQcLGt3jYlR+T0/V9ITECJkZCtBqgzE54fK3/xQuRsPmapMIxpDowzpiRPyISmPBKZTawG/yr3wRvfQKf028/2nIACHIIrJdONGBV5/6HOqPZgut6uUq/4sifcHVPYuoOyFeRy/u2XaGbprDxdKnPghSZfGUE4Txqn2REsBJfbDyv20BZw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(3023799007)(261009223027099003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fWrtIacHiCfsmq1XuEUiWOopoYvjHjnPvxeE4HTvFma7B6IeHP8rY5a3TE7Iggs34JoLyb0gzA0UlFHZZRFEpexzaRXnNonIS6vqND5MQ/qEQ3SYEmE3tyeRXaonRTSRLGjFDuHqfj8zCLsU2K69eZnFilBjJLsMskX2Lktn9THTsKZasdRBLw8ZrgEOVMSXC4MUhn0s0Ttska/it6Y4677pF2ZN2XopdMA57spiD6Kuh426Wce8pX1TAUwbPEB6b5p8VeOwArKaPEyXrObXELAxKmRyQKDsxkDYGFLN2JcMJbNa4L4QZ9QGxqjwqBipPRwgb4/S5AXc3QvgYsb6nq0s538XA9C+Rmgw9rk6AigI3cgM61Log4VKfAClfmfP4zI2UUe6yv4jmyaRah5RK6gKK30Qul47Nv5ebreg0bI2yrmuB9NHDkz66E7mIgsK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:52:35.6432 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc90bc9a-f5c9-44fa-06f2-08df51f4b4d7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9803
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

Disable runtime PM, ASPM, rebar and DPM defaults on SR-IOV PF hosts and
clear device power-management state after boot parameters are applied.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 12 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  4 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 15 +++++++++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c        |  7 ++++---
 4 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 3169edbf427e..6779b08d902d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -618,6 +618,12 @@ void amdgpu_device_detect_runtime_pm_mode(struct amdgpu_device *adev)
 	int bamaco_support;
 
 	adev->pm.rpm_mode = AMDGPU_RUNPM_NONE;
+
+	if (amdgpu_sriov_pf(adev)) {
+		dev_info(adev->dev, "runtime pm is disabled for SR-IOV PF host\n");
+		return;
+	}
+
 	if (amdgpu_device_is_removable(adev)) {
 		dev_info(adev->dev,
 			 "Runtime PM disabled for externally attached device\n");
@@ -1115,6 +1121,9 @@ int amdgpu_device_resize_fb_bar(struct amdgpu_device *adev)
 	if (amdgpu_sriov_vf(adev))
 		return 0;
 
+	if (amdgpu_sriov_pf(adev))
+		return 0;
+
 	if (!amdgpu_rebar)
 		return 0;
 
@@ -1384,6 +1393,9 @@ bool amdgpu_device_should_use_aspm(struct amdgpu_device *adev)
 	struct pci_dev *aspm_pdev, *parent;
 	bool enabled;
 
+	if (amdgpu_sriov_pf(adev))
+		return false;
+
 	switch (amdgpu_aspm) {
 	case -1:
 		break;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 8a056d236c5a..35de05dd4fdc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -4134,9 +4134,9 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 
 	if ((adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT &&
 	     !amdgpu_sriov_vf(adev) &&
-	     amdgpu_dpm == 1) ||
+	     !amdgpu_sriov_pf(adev) && amdgpu_dpm == 1) ||
 	    (adev->firmware.load_type == AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO &&
-	     amdgpu_dpm == 1)) {
+	     !amdgpu_sriov_pf(adev) && amdgpu_dpm == 1)) {
 		r = amdgpu_discovery_set_smu_ip_blocks(adev);
 		if (r)
 			return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 608ca03b2d7b..46d6193a932b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -34,6 +34,7 @@
 #include "amdgpu_ras.h"
 #include "amdgpu_reset.h"
 #include "amdgpu_dpm.h"
+#include "amdgpu_smu.h"
 #include "amdgpu_video_codecs.h"
 #include "vi.h"
 #include "soc15.h"
@@ -92,6 +93,17 @@ bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev)
 	}
 }
 
+static void amdgpu_sriov_pf_apply_param_defaults(struct amdgpu_device *adev)
+{
+	struct smu_context *smu = adev->powerplay.pp_handle;
+
+	adev->pm.pp_feature = 0;
+	adev->cg_flags = 0;
+	adev->pg_flags = 0;
+	if (smu)
+		smu->pm_enabled = false;
+}
+
 void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
 {
 	const char *pci_address_name = pci_name(adev->pdev);
@@ -155,6 +167,9 @@ void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
 		break;
 	}
 
+	if (amdgpu_sriov_pf(adev))
+		amdgpu_sriov_pf_apply_param_defaults(adev);
+
 	kfree(params);
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index c06fa6b9b299..8cf8d944492a 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -1337,7 +1337,7 @@ static int gfx_v13_0_rlc_backdoor_autoload_enable(struct amdgpu_device *adev)
 
 	WREG32_SOC15(GC, 0, regGFX_IMU_RLC_BOOTLOADER_SIZE, rlc_g_size);
 
-	if (adev->gfx.imu.funcs && (amdgpu_dpm > 0)) {
+	if (adev->gfx.imu.funcs && !amdgpu_sriov_pf(adev) && amdgpu_dpm > 0) {
 		/* RLC autoload sequence 3: load IMU fw */
 		if (adev->gfx.imu.funcs->load_microcode)
 			adev->gfx.imu.funcs->load_microcode(adev);
@@ -3577,7 +3577,7 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_device *adev = ip_block->adev;
 
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO) {
-		if (adev->gfx.imu.funcs && (amdgpu_dpm > 0)) {
+		if (adev->gfx.imu.funcs && !amdgpu_sriov_pf(adev) && amdgpu_dpm > 0) {
 			/* RLC autoload sequence 1: Program rlc ram */
 			if (adev->gfx.imu.funcs->program_rlc_ram)
 				adev->gfx.imu.funcs->program_rlc_ram(adev);
@@ -3588,7 +3588,8 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
 			return r;
 	} else {
 		if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT) {
-			if (adev->gfx.imu.funcs && (amdgpu_dpm > 0)) {
+			if (adev->gfx.imu.funcs && !amdgpu_sriov_pf(adev) &&
+			    amdgpu_dpm > 0) {
 				if (adev->gfx.imu.funcs->load_microcode)
 					adev->gfx.imu.funcs->load_microcode(adev);
 				if (adev->gfx.imu.funcs->setup_imu)
-- 
2.34.1

