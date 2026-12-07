Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076DC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qtItOpmI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A0A710F19C;
	Mon,  7 Dec 2026 10:24:20 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010042.outbound.protection.outlook.com [52.101.85.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFD1310F19C
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:24:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=guYP7eof2ZCCJ/pzzxsj035UVSRewg+o55M7rg2/OpA+ycQ9d1TWDH9ey0ed2mvgcTDKpmogWdT3HXqmCWmkhu2zUTNKydoaI2FeLgKJ5UKR2Zd1NQz40aipWkQHIFwswdn+Er/cR/tgQlh1lO/eY12qMNYCJmS/raOrGjxHuUUgSvsDkspVJtF57wtQ30v5RBccxBliSS6A55z6mBpwwefv3x0pTUowWKycvCyGvpF9RJAy8xjtPlaTZ6TufKjrz02wdYAcr1R71oP5VMJ/f26cJbYcdf75sD9mHTwjdTFMtmgntSSUhF0kuEAS60QUplDVT30uT+tydhGEuqCRUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dvs1ee0vr4ccv9q3jf103MAhYLVAhpqBpGw0EH+uWPU=;
 b=OutHKGhQwyk7mG9s9o82G2NhTGKubtPWTuP0FrQQ1j4wHKhrSuaYkoK1nb1Ei1SffjVr19XfpMX9OZrpjDnzNDRoRP0KuaP5d2t38oEW5uMiW6O7NjRn8TOXw8omUSfB89a54TuY+k2xI4/SkYVb0wWaNej98MCWfeceDKUfEXnNgX+dF0P5s9cAuj8zbnIwgPBczXI2GhzSewdd/l1Xn+jug6gZoqDQryhFkoyxLz3lmiXzmSMs+cv/yDvTIWiMb20a4rfU9SY+JdNJgu1F9fdbWaQVZCHWKLmHSKPDfDLI//I928N8uenlvHYZIpGI4g61kUz4SkZjZ/cAdGR5CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dvs1ee0vr4ccv9q3jf103MAhYLVAhpqBpGw0EH+uWPU=;
 b=qtItOpmIojMNMBnMPW/bQW640MUDriC+ktSAnZiHl9y4rJJTyyiyIMcRu1qnGD3P54BS5l9HcKhsmh9GKZf2re2JSiw0FzxSxV2/AADtFMa/qHIRquD60syUDL3ZQzCSHyq7pc0HrV4oVGwo7RLdMjZ27V75g46KhHS1E5dFmKY=
Received: from DM6PR01CA0003.prod.exchangelabs.com (2603:10b6:5:296::8) by
 CY8PR12MB7562.namprd12.prod.outlook.com (2603:10b6:930:95::16) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:24:09 +0000
Received: from DS1PEPF00053453.namprd04.prod.outlook.com
 (2603:10b6:5:296:cafe::50) by DM6PR01CA0003.outlook.office365.com
 (2603:10b6:5:296::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:24:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF00053453.mail.protection.outlook.com (10.167.23.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:24:09 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:08 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:24:07 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 51/69] drm/amd/sriov: add GPUIOV WGR
 suspend/resume
Date: Mon, 7 Dec 2026 18:24:07 +0800
Message-ID: <ff1269c92019ab77b33943c5206cf4a5844577af.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053453:EE_|CY8PR12MB7562:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a89836c-947b-4bcb-48dd-08df544c3b3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: 0nH1kmsJT5vMGRAluHY8XdzaqcG6b7fgLk7+odfn8Xlvkw4ijPPciftrXIuNT/+Hk95+0+oJ1doNbiaAOGchoHn9cI8XC7EthyQ7bLF+0EGTuLWZxEWCuWQ273X9ZCD2ccERtF5yuo/fAaSLGKtmuPb9GVeiN409uEdUxO/wj6RJZodETL7hOzvqtzlNYlb2/D26f0Rl7o/dvlMNfrdAuRCccoNanrqbdknlyXfMjUlaMicRBOgJ19Ut4LPNOxLurupiNuHCdipuXQxSd3pYScHvA3ONo7NKuESERJJ27uT9QTRYSHEENNRz8830s3fUX4uo6t/u+0MfHA1yylmdEmiy6ItaVud1yNycRbbEatRd4/41hduzmwC59JSTFevIZFlxYcama9RX5f50EGnq58JwllKt2CBrRSJJzX8qRWPQ+h+Puz8o1RMEGUVwSgDVjexOhcTk4JGUWRpS1zrZW3OvxivqJO1SwE9QIartO+4W6pYt1CbgJjky+3E16kPtIScTfApibWAg4kiHBnpVxvauGZeV4fzFMUwpzilYJXOqNyC6J0629Rnf5hnF6+Xblaf78VKXlCKvjIh8WeFd9M4bvNgoEp3Bx/j0MmN1RZeDMlEQ3kjwHzsSUvXyy6vYYk2R0N3qprVWDRR0ruIBC9CdTzOkyMqnWWes4Y8ZXbUaP3TiFRjcjw9zbKAatOgDFMiB9GFpxmse8aA8VX86YA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ESFsEUmHdzGChny9ndWRfSRuxIdADvWkX2zaQdQyFNowgEAlRdi+AKzpeTSQ1FH3r1JhfRJUrJn+0vwbeTa5awaVWI4MTKA51W4hz/nVcx0Q5Qlo7p6pRSA/2m7Rrk0T+zThnQkza9wjmxUgYWwlLp/N7bkspcQ51ZI3hF/b7VNzvy6kzm+TflLBM/SZUvsRY7SYXwuBr3E+AmnAq+9OrWK70FPDnsg81MCrxa9nbaUTxP4LYLmxO9spTOAYmWIi4upfRDi4ZTupONNS1CQnn+VlUrjL4FXU3b8yMJ075JHoP8lFRGU+zjOxrTJwYe31Z+bTZnDWLBT55fOcqoJe/86vBC3FhUyDJQps8vkV9A5mDAklUSEHy/zNwpm8cLceheQ8u0RK/sorfvtOCM+zeJylyuzlPR5efVxjXEV/qy6SulVmy8dyj3q3iEytS5i9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:24:09.7413 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a89836c-947b-4bcb-48dd-08df544c3b3d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053453.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7562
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

Hold VF enable across reset and leave PCI VFs in place while the PF is
resetting. After RLC autoload, hw_init restores VF enable on reset and
suspend before SR-IOV enable.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c      |   2 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c     | 128 ++++++++++++++++++-
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c |   1 +
 3 files changed, 127 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 1e0f42bcaf31..3e0354a59769 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -34,8 +34,10 @@
 #include <drm/drm_vblank.h>
 
 #include <linux/cc_platform.h>
+#include <linux/delay.h>
 #include <linux/dynamic_debug.h>
 #include <linux/module.h>
+#include <linux/pci.h>
 #include <linux/mmu_notifier.h>
 #include <linux/pm_runtime.h>
 #include <linux/suspend.h>
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index ee2eee661387..ebcc9a80bb84 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -35,6 +35,14 @@
 #include "sriov.h"
 #include "sriov_sched_switch.h"
 
+/* drivers/pci/pci.h keeps this private. ctrl is the cached SR-IOV Control. */
+struct pci_sriov {
+	int pos;
+	int nres;
+	u32 cap;
+	u16 ctrl;
+};
+
 #define SRIOV_GPUIOV_DEFAULT_CMD_TIMEOUT_US	(500 * 1000)
 #define SRIOV_GPUIOV_EMU_CMD_TIMEOUT_US	(4 * 60 * 1000 * 1000)
 #define SRIOV_GPUIOV_CMD_RESP_SIZE		PAGE_SIZE
@@ -292,6 +300,8 @@ static int sriov_gpuiov_sw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_gpuiov_restore_vf_enable(struct amdgpu_device *adev);
+
 static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
@@ -312,15 +322,46 @@ static int sriov_gpuiov_hw_init(struct amdgpu_device *adev)
 		gpuiov->vf_gpu_states[i] =
 			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
 
+	if (amdgpu_in_reset(adev) || adev->in_suspend) {
+		r = sriov_gpuiov_restore_vf_enable(adev);
+		if (r)
+			return r;
+	}
+
 	r = sriov_host_enable_vfs(adev);
 	if (!r)
 		r = sriov_host_enable_vf_10bit_tag(adev);
 	if (r)
-		return r;
+		goto err_teardown_pci;
 
 	gpuiov->hw_init = true;
 
 	return 0;
+
+err_teardown_pci:
+	if (!amdgpu_in_reset(adev) && !adev->in_suspend)
+		sriov_host_disable_vfs(adev);
+	return r;
+}
+
+static void sriov_gpuiov_reset_state(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int state_count;
+	unsigned int i;
+
+	mutex_lock(&gpuiov->lock);
+	sriov_gpuiov_reset_saved_rlcv_state(adev);
+	if (gpuiov->vf_gpu_states && gpuiov->num_ctrl_blocks) {
+		state_count = (gpuiov->num_vfs + 1) * gpuiov->num_ctrl_blocks;
+		for (i = 0; i < state_count; i++)
+			gpuiov->vf_gpu_states[i] =
+				SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+	}
+	mutex_unlock(&gpuiov->lock);
+
+	gpuiov->vsec_pos = 0;
+	gpuiov->hw_init = false;
 }
 
 static int sriov_gpuiov_hw_fini(struct amdgpu_device *adev)
@@ -330,10 +371,8 @@ static int sriov_gpuiov_hw_fini(struct amdgpu_device *adev)
 	if (!gpuiov->hw_init)
 		return 0;
 
+	sriov_gpuiov_reset_state(adev);
 	sriov_host_disable_vfs(adev);
-	sriov_gpuiov_reset_saved_rlcv_state(adev);
-	gpuiov->vsec_pos = 0;
-	gpuiov->hw_init = false;
 
 	return 0;
 }
@@ -768,10 +807,91 @@ void sriov_gpuiov_reset_saved_rlcv_state(struct amdgpu_device *adev)
 		gpuiov->ctrl_blocks[i].saved_rlcv_state = false;
 }
 
+static void sriov_gpuiov_clear_vf_enable(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	u16 ctrl;
+	int pos;
+
+	if (!amdgpu_sriov_pf(adev) || !pdev)
+		return;
+
+	if (pdev->sriov)
+		pdev->sriov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+
+	pos = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_SRIOV);
+	if (!pos)
+		return;
+
+	pci_read_config_word(pdev, pos + PCI_SRIOV_CTRL, &ctrl);
+	if (!(ctrl & (PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE)))
+		return;
+
+	ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	pci_write_config_word(pdev, pos + PCI_SRIOV_CTRL, ctrl);
+}
+
+static int sriov_gpuiov_restore_vf_enable(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	u16 ctrl;
+	int pos;
+
+	if (!amdgpu_sriov_pf(adev) || !pdev)
+		return -EINVAL;
+
+	pos = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_SRIOV);
+	if (!pos)
+		return -ENODEV;
+
+	if (pdev->sriov)
+		pdev->sriov->ctrl |= PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE;
+
+	pci_read_config_word(pdev, pos + PCI_SRIOV_CTRL, &ctrl);
+	ctrl |= PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE;
+	pci_write_config_word(pdev, pos + PCI_SRIOV_CTRL, ctrl);
+	msleep(100);
+	return 0;
+}
+
+static int sriov_gpuiov_suspend(struct amdgpu_device *adev)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+
+	if (!gpuiov->hw_init)
+		return 0;
+
+	sriov_gpuiov_reset_state(adev);
+	sriov_gpuiov_clear_vf_enable(adev);
+
+	return 0;
+}
+
+static int sriov_gpuiov_resume(struct amdgpu_device *adev)
+{
+	const struct amdgpu_rlc_funcs *rlc;
+	int r;
+
+	rlc = adev->gfx.rlc.funcs;
+	if (!rlc || !rlc->wait_for_autoload) {
+		dev_err(adev->dev,
+			"SR-IOV: no RLC autoload wait before VF enable\n");
+		return -ENODEV;
+	}
+
+	r = rlc->wait_for_autoload(adev);
+	if (r)
+		return r;
+
+	return sriov_gpuiov_hw_init(adev);
+}
+
 const struct sriov_init_func sriov_gpuiov_func = {
 	.name = "gpuiov",
 	.sw_init = sriov_gpuiov_sw_init,
 	.sw_fini = sriov_gpuiov_sw_fini,
 	.hw_init = sriov_gpuiov_hw_init,
 	.hw_fini = sriov_gpuiov_hw_fini,
+	.suspend = sriov_gpuiov_suspend,
+	.resume = sriov_gpuiov_resume,
 };
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index f4e236a61daf..cc4a456dec14 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -26,6 +26,7 @@
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_nbif_v7_10.h"
 #include "nbif/nbif_7_10_0_offset.h"
 #include "nbif/nbif_7_10_0_sh_mask.h"
 
-- 
2.34.1

