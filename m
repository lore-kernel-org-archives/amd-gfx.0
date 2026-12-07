Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDB8606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TIT1JKk1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE30810EBEF;
	Mon,  7 Dec 2026 10:16:05 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011047.outbound.protection.outlook.com [52.101.57.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5CF510EBEF
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:15:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CVj+RhoM7vHsj7fvJGd+chpha+yNSJ5lf74YUVB5LIMBKSuDtK387pwOIkhUwwrtdhnioWVJoX+TTTFY2CpfKSxftHdH6lW365PpNHz9aTvBekxqpyMvXoSjN6PMk2PlbiJj4KQBOtOxFcIF/CRL9zKGIClR0VYu9OYvgQYAw1bTRRclyCXl908COyNaqtaVyZE8o7Ea1+0hUeenJibckCYZT3ZEFsJQBTxhkbvM7TiK/pDwYO7EUPKav5Pwo1mdZ9tL3CY0TmddCshmOIFHtt64y4oKFezREzXHqQ8xMtJVC497gz3+rY9PUL1eNzRNUrGPx7biOQNhMx6rLFrkxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T+8y/EhENyrAbHgqCJaX/1b9r76WVW/s8coz9Wod0NY=;
 b=FBF0JVke1Pht2PavWNKrL9chCOXh6K7HPXqIsu9+s66NuV8RLVoVoodLyt0lhCunl0xwL8EgALPbS+rcbQiShVIod7LSFQWcK++P8cFy0RiNa2r6hjkc9uA6KowR4qVc7X2iGweScG+t7MAFu9/1uLR5RLFn/x7NsQgNx/xau0R4ObU9xKu0UrglUv4kqh2hh/OOdVsfBE4690L5S9YLLlXkCbUcJW6u82v+3VqLg2J2WnQj4sPo135qiQy3UHgOy7+OGwQY8U2KnbeRzTWs2rgCYkL+X+Ik1Korz5rfDdSrgUwq5rWlZwGj24+JtEEBR5AWLfU9b43fV1nEzNsEvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T+8y/EhENyrAbHgqCJaX/1b9r76WVW/s8coz9Wod0NY=;
 b=TIT1JKk1a5+fnHuU3NZASm3z8Eumoe1X0PXB8oiFiSB5pL81SjY/lbz99kXptSuAuAB4e8RabsM8MTaF9AHZrvNtO5MAMCFhHlTIej83bJg0d1ZqqeVOjpLf+NXbv22SnPu6vbK71L0jP2fqEjCy/MXANtdE6n5F7b9w3kKsYAo=
Received: from SJ0PR05CA0039.namprd05.prod.outlook.com (2603:10b6:a03:33f::14)
 by BL1PR12MB5948.namprd12.prod.outlook.com (2603:10b6:208:39b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:15:54 +0000
Received: from PH5PEPF0000002D.namprd04.prod.outlook.com
 (2603:10b6:a03:33f:cafe::7a) by SJ0PR05CA0039.outlook.office365.com
 (2603:10b6:a03:33f::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:15:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002D.mail.protection.outlook.com (10.167.243.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:15:52 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:15:51 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:15:50 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 01/69] drm/amd/sriov: move software setup from
 hw_init into sw_init
Date: Mon, 7 Dec 2026 18:15:45 +0800
Message-ID: <0e2cd86dd6b88ea158a05e2e2cf085b75173d50d.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002D:EE_|BL1PR12MB5948:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c8990fc-f10e-4038-317a-08df544b1301
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ouXvZIzoyLuRghQdbWyfBPhTdhDAJUa+wOdBLsTf6DpgomttZBpJW4Ux1Lfa7vOFaa2CPMAj3Lbn2G0xIrfcYEwAl2/e7UFn6+FJahy1x5APJA5pu1WIp0Eli4esSQzfRfgUTVKfF7cf87HH8JX2aG+3SO//Wj1sou3O1K50A0w9y4JXHtpgMlpRfXySphlwZPaG6H92FxyuZnAW3ez84QLSB9U0OioUrzVCEK/+TWGrMZs9iqNjCJ0zTByHaeMqKvazNsRwlIIhC0p5wIoQUwlDOtyiqlWapUkNiB3BkMvK468R3Z+oRIGPx0VAW9uxpcYq8NfUCRNQsAViGu9fCS8r8v91wjhEh975VzadYcWs71tifstbbLpI5b+78JG+BMw54LPUuN8Ewt98hD1RQQvVPsHMe3gojL4ICMWxrV/vPHl7II0V7f58Qiziv1Y9ve75Iomglyddk8UaBmskuXgZfiagFp2SYveePHFMC5QMtik2LOXCMSEvOrUCEdmlSLhyxDN8a1rCuvLaZ342sXP1duv7cXfSAvtEBZk4eHHSp0ML11srp+TpMzKTRr5SKoByF5fwbs/Nua1qLtzZjNwi3g9VF+/pOEa1HCgz73QyjQpoF+zS9npTpzR9pXYC6L7h9IC5YqFT3w3ItqHK9lpHcM3NvLMAsXc/1DwLYaTC62sTFAC0U9bXhSaduhfTx6rWR/rbS6GxEgihy+eCzQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XLdn8UfD1hoRJB0c5zvpdVdCl+/L0BLV4bRWtH+BWTmabhYFPqxU1sTEjLTKY78XFRigMxUX8iv4YKcrDHQGbNJeJX2Euw2WmdrvMoIyeRe1QAJMKZzC4f3fdXr/TgOEb7/+64/Iecio4fFapnpKtZt40RBurZKWcuUBN84yhjKvc0O+9+emDTf7O1PLmGAq83qZQ0EFIqTVBcUtkXDfYuUDFfK52oT5zgoYAZ1z98xFmR0IvcqYBmndFhsaMnvOPppOTzkH9sm5cZkg+GeiNH6bQMNdMKWWf+RrRz3dblRiWxb3fao03W8K0HmsK7LErPs2jbR/Jpq8OLLZGu4D/6oppXUhloV7Dt2VXB4ZIE3LjO7ohBTqlMn2T9g0gxfG/02XaWTCxjWhwrSiyOXm3h3YeBaIdzzTs1AfXFa+t8+l8lyoDNvcStr9L82FMS9D
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:15:52.6814 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c8990fc-f10e-4038-317a-08df544b1301
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5948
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

Move software allocations and static tables into sw_init so
suspend and resume can tear down hardware without freeing them.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c      | 130 ++++++++++--------
 drivers/gpu/drm/amd/sriov/sriov_sched.c       |  52 +++----
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    |   4 +-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       |  26 ++--
 4 files changed, 114 insertions(+), 98 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index 3a4ffe442dc2..b0252a43d36a 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -184,43 +184,6 @@ static u32 sriov_gpuiov_find_vsec(struct amdgpu_device *adev)
 	return 0;
 }
 
-static int sriov_gpuiov_sw_init(struct amdgpu_device *adev)
-{
-	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
-
-	mutex_init(&gpuiov->lock);
-	gpuiov->vsec_pos = 0;
-	gpuiov->cmd_timeout_us = SRIOV_GPUIOV_DEFAULT_CMD_TIMEOUT_US;
-	if (amdgpu_emu_mode)
-		gpuiov->cmd_timeout_us = SRIOV_GPUIOV_EMU_CMD_TIMEOUT_US;
-	gpuiov->num_ctrl_blocks = 0;
-	gpuiov->cmd_resp_bo = NULL;
-	gpuiov->cmd_resp_mc_addr = 0;
-	gpuiov->cmd_resp_cpu_addr = NULL;
-	gpuiov->vf_gpu_states = NULL;
-	gpuiov->num_vfs = 0;
-	gpuiov->sw_init = true;
-	gpuiov->hw_init = false;
-
-	return 0;
-}
-
-static int sriov_gpuiov_sw_fini(struct amdgpu_device *adev)
-{
-	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
-
-	if (!gpuiov->sw_init)
-		return 0;
-
-	kfree(gpuiov->vf_gpu_states);
-	gpuiov->vf_gpu_states = NULL;
-	gpuiov->num_ctrl_blocks = 0;
-	mutex_destroy(&gpuiov->lock);
-	gpuiov->sw_init = false;
-
-	return 0;
-}
-
 static int sriov_gpuiov_cmd_resp_init(struct amdgpu_device *adev)
 {
 	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
@@ -247,26 +210,34 @@ static void sriov_gpuiov_cmd_resp_fini(struct amdgpu_device *adev)
 	gpuiov->cmd_resp_cpu_addr = NULL;
 }
 
-static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
+static int sriov_gpuiov_sw_init(struct amdgpu_device *adev)
 {
 	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
 	unsigned int state_count;
 	unsigned int i;
 	int r;
 
-	if (!gpuiov->sw_init)
-		return -EINVAL;
-
-	gpuiov->vsec_pos = sriov_gpuiov_find_vsec(adev);
-	if (!gpuiov->vsec_pos)
-		return -ENODEV;
+	mutex_init(&gpuiov->lock);
+	gpuiov->vsec_pos = 0;
+	gpuiov->cmd_timeout_us = SRIOV_GPUIOV_DEFAULT_CMD_TIMEOUT_US;
+	if (amdgpu_emu_mode)
+		gpuiov->cmd_timeout_us = SRIOV_GPUIOV_EMU_CMD_TIMEOUT_US;
+	gpuiov->num_ctrl_blocks = 0;
+	gpuiov->cmd_resp_bo = NULL;
+	gpuiov->cmd_resp_mc_addr = 0;
+	gpuiov->cmd_resp_cpu_addr = NULL;
+	gpuiov->vf_gpu_states = NULL;
+	gpuiov->num_vfs = 0;
+	gpuiov->hw_init = false;
 
 	r = sriov_gpuiov_ctrl_block_setup(adev);
 	if (r)
-		return r;
+		goto err_mutex;
 
-	if (!gpuiov->num_ctrl_blocks)
-		return -EINVAL;
+	if (!gpuiov->num_ctrl_blocks) {
+		r = -EINVAL;
+		goto err_mutex;
+	}
 
 	state_count = (adev->num_vfs + 1) * gpuiov->num_ctrl_blocks;
 	gpuiov->vf_gpu_states = kcalloc(state_count,
@@ -274,7 +245,8 @@ static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
 					GFP_KERNEL);
 	if (!gpuiov->vf_gpu_states) {
 		gpuiov->num_ctrl_blocks = 0;
-		return -ENOMEM;
+		r = -ENOMEM;
+		goto err_mutex;
 	}
 
 	gpuiov->num_vfs = adev->num_vfs;
@@ -286,36 +258,76 @@ static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
 	if (r)
 		goto err_free_state;
 
-	r = sriov_host_enable_vfs(adev);
-	if (r)
-		goto err_cmd_resp_fini;
-
-	gpuiov->hw_init = true;
+	gpuiov->sw_init = true;
 
 	return 0;
 
-err_cmd_resp_fini:
-	sriov_gpuiov_cmd_resp_fini(adev);
 err_free_state:
 	kfree(gpuiov->vf_gpu_states);
 	gpuiov->vf_gpu_states = NULL;
 	gpuiov->num_vfs = 0;
-
+	gpuiov->num_ctrl_blocks = 0;
+err_mutex:
+	mutex_destroy(&gpuiov->lock);
 	return r;
 }
 
-static int sriov_gpuiov_hw_fini(struct amdgpu_device *adev)
+static int sriov_gpuiov_sw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
 
-	if (!gpuiov->hw_init)
+	if (!gpuiov->sw_init)
 		return 0;
 
-	sriov_host_disable_vfs(adev);
 	sriov_gpuiov_cmd_resp_fini(adev);
 	kfree(gpuiov->vf_gpu_states);
 	gpuiov->vf_gpu_states = NULL;
 	gpuiov->num_vfs = 0;
+	gpuiov->num_ctrl_blocks = 0;
+	mutex_destroy(&gpuiov->lock);
+	gpuiov->sw_init = false;
+
+	return 0;
+}
+
+static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int state_count;
+	unsigned int i;
+	int r;
+
+	if (!gpuiov->sw_init || !gpuiov->num_ctrl_blocks ||
+	    !gpuiov->vf_gpu_states)
+		return -EINVAL;
+
+	gpuiov->vsec_pos = sriov_gpuiov_find_vsec(adev);
+	if (!gpuiov->vsec_pos)
+		return -ENODEV;
+
+	state_count = (gpuiov->num_vfs + 1) * gpuiov->num_ctrl_blocks;
+	for (i = 0; i < state_count; i++)
+		gpuiov->vf_gpu_states[i] =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+
+	r = sriov_host_enable_vfs(adev);
+	if (r)
+		return r;
+
+	gpuiov->hw_init = true;
+
+	return 0;
+}
+
+static int sriov_gpuiov_hw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	if (!gpuiov->hw_init)
+		return 0;
+
+	sriov_host_disable_vfs(adev);
+	sriov_gpuiov_reset_saved_rlcv_state(adev);
 	gpuiov->vsec_pos = 0;
 	gpuiov->hw_init = false;
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index bf8991f4f45d..d22fa8397b69 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -60,6 +60,7 @@ sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf)
 static int sriov_sched_sw_init(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
+	u32 gfx_time_slice_us;
 	unsigned int i;
 	int r;
 
@@ -79,13 +80,36 @@ static int sriov_sched_sw_init(struct amdgpu_device *adev)
 
 	r = sriov_sched_event_queue_process_init(adev);
 	if (r)
-		goto err;
+		goto err_num;
 
 	sched->sw_init = true;
 
+	r = sriov_sched_copy_static_spatial_part_table(adev);
+	if (r)
+		goto err_process;
+
+	gfx_time_slice_us = sriov_sched_get_gfx_time_slice(adev);
+	for (i = 0; i < sched->num_vfs; i++)
+		sched->vfs[i].time_slice[SRIOV_GPUIOV_BLOCK_GFX] =
+			gfx_time_slice_us;
+	sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID].time_slice[
+		SRIOV_GPUIOV_BLOCK_GFX] = gfx_time_slice_us;
+
+	r = sriov_sched_ws_init(adev);
+	if (r)
+		goto err_ws;
+
 	return 0;
 
-err:
+err_ws:
+	sriov_sched_ws_fini(adev);
+err_process:
+	sched->sw_init = false;
+	sriov_sched_event_queue_process_fini(adev);
+	sriov_sched_event_queue_fini(adev);
+	for (i = 0; i < sched->num_vfs; i++)
+		sriov_guard_vf_remove(&sched->vfs[i]);
+err_num:
 	sched->num_vfs = 0;
 	return r;
 }
@@ -95,6 +119,7 @@ static int sriov_sched_sw_fini(struct amdgpu_device *adev)
 	struct sriov_sched *sched = &adev->sriov->sched;
 	unsigned int i;
 
+	sriov_sched_ws_fini(adev);
 	sriov_sched_event_queue_process_fini(adev);
 	sriov_sched_event_queue_fini(adev);
 	for (i = 0; i < sched->num_vfs; i++)
@@ -109,7 +134,6 @@ static int sriov_sched_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
-	u32 gfx_time_slice_us;
 	unsigned int i;
 	int r;
 
@@ -121,34 +145,15 @@ static int sriov_sched_hw_init(struct amdgpu_device *adev)
 			sched->vfs[i].state = SRIOV_SCHED_VF_AVAILABLE;
 	}
 
-	r = sriov_sched_copy_static_spatial_part_table(adev);
-	if (r)
-		return r;
-
-	gfx_time_slice_us = sriov_sched_get_gfx_time_slice(adev);
-	for (i = 0; i < sched->num_vfs; i++)
-		sched->vfs[i].time_slice[SRIOV_GPUIOV_BLOCK_GFX] =
-			gfx_time_slice_us;
-	sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID].time_slice[
-		SRIOV_GPUIOV_BLOCK_GFX] = gfx_time_slice_us;
-
-	r = sriov_sched_ws_init(adev);
-	if (r)
-		goto err_switch_fini;
-
 	r = sriov_sched_context_init(
 		adev, SRIOV_GPUIOV_PF_FUNC_ID,
 		SRIOV_GPUIOV_BLOCK_ALL);
 	if (r)
-		goto err_switch_fini;
+		return r;
 
 	sched->hw_init = true;
 
 	return 0;
-
-err_switch_fini:
-	sriov_sched_ws_fini(adev);
-	return r;
 }
 
 static int sriov_sched_hw_fini(struct amdgpu_device *adev)
@@ -159,7 +164,6 @@ static int sriov_sched_hw_fini(struct amdgpu_device *adev)
 		return 0;
 
 	sriov_sched_stop_all(adev);
-	sriov_sched_ws_fini(adev);
 	sched->hw_init = false;
 
 	return 0;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
index b3068586f055..e4bd4724d401 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
@@ -303,7 +303,9 @@ int sriov_sched_ws_init(struct amdgpu_device *adev)
 	unsigned int i;
 	int r;
 
-	if (!sched->sw_init || !adev->sriov->gpuiov.hw_init)
+	if (!sched->sw_init || !adev->sriov->gpuiov.sw_init ||
+	    !adev->sriov->gpuiov.num_ctrl_blocks ||
+	    !adev->sriov->gpuiov.vf_gpu_states)
 		return -EINVAL;
 	if (!sched->num_spatial_partitions)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 6e0686e84aa5..67cee1f2bfd4 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -1172,6 +1172,7 @@ static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
 	unsigned int i;
+	int r;
 
 	if (!adev->num_vfs)
 		return -EINVAL;
@@ -1195,6 +1196,15 @@ static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 	vfmgr->extra_reserve_size = 0;
 	vfmgr->fb_alignment = SRIOV_VF_FB_ALIGNMENT;
 	vfmgr->hw_init = false;
+
+	r = sriov_vfmgr_build_fb_layout(adev);
+	if (r) {
+		kfree(vfmgr->resources);
+		vfmgr->resources = NULL;
+		vfmgr->num_vfs = 0;
+		return r;
+	}
+
 	vfmgr->sw_init = true;
 
 	return 0;
@@ -1203,10 +1213,6 @@ static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 static int sriov_vfmgr_sw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
-	unsigned int i;
-
-	for (i = 0; i < vfmgr->num_vfs; i++)
-		sriov_vfmgr_unmap_vf_dev_res(adev, i);
 
 	kfree(vfmgr->resources);
 	vfmgr->resources = NULL;
@@ -1233,11 +1239,10 @@ static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
 	unsigned int i;
 	int r;
 
-	if (!vfmgr->sw_init || !vfmgr->resources)
+	if (!vfmgr->sw_init || !vfmgr->resources || !vfmgr->resources_ready)
 		return -EINVAL;
 
-	vfmgr->resources_ready = false;
-	vfmgr->hw_init = false;
+	vfmgr->hw_init = true;
 
 	for (i = 0; i < vfmgr->num_vfs; i++) {
 		r = sriov_vfmgr_map_vf_dev_res(adev, i);
@@ -1252,16 +1257,10 @@ static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
 	sriov_vfmgr_enable_vf_access_mmio_over_512k(adev);
 	sriov_vfmgr_disable_vf_flr(adev);
 
-	r = sriov_vfmgr_build_fb_layout(adev);
-	if (r)
-		goto err_unmap;
-
 	r = sriov_vfmgr_program_fb_layout(adev);
 	if (r)
 		goto err_unmap;
 
-	vfmgr->hw_init = true;
-
 	return 0;
 
 err_unmap:
@@ -1280,7 +1279,6 @@ static int sriov_vfmgr_hw_fini(struct amdgpu_device *adev)
 	for (i = 0; i < vfmgr->num_vfs; i++)
 		sriov_vfmgr_unmap_vf_dev_res(adev, i);
 	sriov_vfmgr_enable_func_doorbell_access(adev, false);
-	vfmgr->resources_ready = false;
 	vfmgr->hw_init = false;
 
 	return 0;
-- 
2.34.1

