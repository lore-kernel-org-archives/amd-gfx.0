Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1F606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TYcy3jVd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF65D10F1B0;
	Mon,  7 Dec 2026 10:26:23 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012013.outbound.protection.outlook.com [52.101.53.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70BA410F1B2
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTNqT6PLyFxa+P/LLllOYz8KhyzjxLiAE1mK9qdHZgyKp/Xn46YsZN9SC1gDmt5VGvMd4gYNrMfBGqdcZZCxoy3It1X8XD6wVDW1aQxFku+BtEoFo1xM7WjgiStiN10AeUIdgo4WrCEtEngdE8J0bRLCeLLrg1FkB8mTsALg+IhGP/udNBr9iuMCzH5YA7920dznxxjN9DtG7pcVi4Vb6o4lcOf+q75MU3Gx/V9hFJvcpxCBTaoGMFYEZW6n+BdRScwjEdrxnGxv/AaNbx8FW0FJ+FKPNkAGkvDMNt4XBAD7RRedTloEbgCbdBYlr36XNoCdVocljmo0Bxsf/7PNZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XNiYjFrbUhwqDlWGM8qSwOHY62pbXY/E1lxyfuzFxj0=;
 b=e4xOvg8m7th1QplfrZThjfmb5N9RxXtuRkKW7UkHjg9wH5T9Hu4p9lSMzk0oU/6MqnAdi822EkxyEphvf2qpqYnPuha04E/NF8TBLq8vMw8TQGtNZgUvb6XqiPem2fFONEQ75nkc94vIkr0vvQ3K9Sot2FUPDQzFa+Hkbgf8eZTsEms8N+IyKF5AXLy7s9HjJBuODP+5z98zU7UCK/X0vUTVIHWS3RPVTdAtIGd51L/i5jccIrPeguFpcaCB+uX01lYcEpNSsV5zChGrA2t+a/K06sqmICIyeymJ979BPALD3n1MTGpLLxQ70x9kocGvSwGlvn5lk3NsxtzlDSXANA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XNiYjFrbUhwqDlWGM8qSwOHY62pbXY/E1lxyfuzFxj0=;
 b=TYcy3jVdJTJ+sBFKXFVfic98/praYQUbMxTdscXEF/zHBVKSxECjx62z6zkID36+LBULQhRFMPMAElnRInzqxEVqu+JLjW4Ql/nMiiAFqFpkC6xUXMS05mhyYdk6mH2tS8fGawYmCQKhB2kCQ14/jX1PEKdBwOTTAiG4gRAgrZ4=
Received: from DM6PR02CA0200.namprd02.prod.outlook.com (2603:10b6:5:177::48)
 by MW4PR12MB5641.namprd12.prod.outlook.com (2603:10b6:303:186::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:26:11 +0000
Received: from CY8PEPF0000005B.namprd21.prod.outlook.com
 (2603:10b6:5:177:cafe::4a) by DM6PR02CA0200.outlook.office365.com
 (2603:10b6:5:177::48) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:26:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005B.mail.protection.outlook.com (10.167.247.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:26:10 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:10 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:09 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 63/69] drm/amd/sriov: add VFMGR VF FLR prepare
 and post
Date: Mon, 7 Dec 2026 18:26:08 +0800
Message-ID: <b234ea54f54fdb4f9f6e259d3e48a96fd824c7ed.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005B:EE_|MW4PR12MB5641:EE_
X-MS-Office365-Filtering-Correlation-Id: 629e24c9-f209-4ab3-2a53-08df544c835b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: SqmTM000KT0TQnp54YdrgefM8R4MBjQWRYL5Kz39xZNxQ/Ww5AsGGsI1rBBE08A0zoScx22p27qKuCYffQE6q8mqUiXwF4SyloES+TzRiWedaFtkMXtId3pc00vuNPzJExp8pq5hnxKdB9KwLyp7mmyGXKezUUIgvYy3rd9Cto9rkluAH9KHTYidPVp1CzbPXlQBu+Pb46nKeyBRZBSU2Q1qpyRzII2V2h3bctqPCAhEr1AR9/wZiWuWP5Xe/L1QWylIHFFvlRiZsz4ZQAS+naR5WX3pDyPT17qaK+daHf/N1syGt4UfTCEx16mMdMxas27ecmhy1zu7PLnAtxjqsjbMURu3O4lOBBixuQjTAOTGQnlEfs4IxeY5Bnya5uDz03anc2NIVQSY7wlVXlECza6mY4eOm2Id1QIQP9frFovHFF73iHIx8EEjbEMtXhCGetFq541y3FlGuGbZ5lZ3jaXN+FFp0Z7fq5rFQB7If0VPDu65G43+IVc3RwuNBV7RR2iQmE7FxmaO30xki4SiGxMUlN7dQDv1RWO0pUjys+UmonJAyl73ERKzgVPV3we9A1NIvaXYOgjbyLGQUrbRZ544I8YnY9wsZRzm2b/kBGKgYTHtmYSGg0eYYcaTDpD5ZmTCerHHxTEvKeNBxOYJ5kOkSHfPUBI6FsHyOYDgPClTF0/7YUCoUhGhlzSbOq90
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KimH00S+n9xxO79CIEIM4cXY5wStGCfI+WYt1BjfoE3cqXXlg18BCSZwYxB0bjK1veOEzl/dY9fkARPjt+3buz/FmUCFB+Bbp7M3MKEcQLrcGjW64k6X+1XpR58fc1Wl0JcDyawuOUoXRRel/z0aqprbN3Rx0YCSNLezreYH1+RtC9EZhiEpDgBvIPMzHf+05z/rR8AVlXdJQwcEPgiTYconsHnCiHiWTU8/zGBUUa0OVul2UCv/+Wf+r1tc1U7lcjVz6RILrPUMl4lUV3VqEv3Fvg5kfEHnvnrJclvIRwIncIMLFu8Oe74YzpgJ1kLXMU1sX93rgFQNPWuxNTLU3K/bxZ7nF5lhq9pxK4iXQO0gV2LAjMsujuuGeTu5piXEFt7h+kUNWjYnVjEiSARUEgzeIDzeI9KkGtLbFpoxha1NuUj8N7xTor5cTEK+R7u0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:10.7060 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 629e24c9-f209-4ab3-2a53-08df544c835b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5641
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

Save the VF PCI and MSI-X state before function level reset, and restore
guest memory configuration when the hardware trigger succeeds.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h       |   4 +
 drivers/gpu/drm/amd/sriov/sriov_reset.c |  10 +-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c | 116 ++++++++++++++++++++++++
 3 files changed, 129 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 896bb7cf9448..c6fb9bf5e274 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -199,6 +199,10 @@ int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev);
 int sriov_host_enable_vfs(struct amdgpu_device *adev);
 void sriov_host_disable_vfs(struct amdgpu_device *adev);
 int sriov_vfmgr_wgr_post(struct amdgpu_device *adev);
+int sriov_vfmgr_vf_flr_pre(struct amdgpu_device *adev,
+			   struct sriov_vf_flr_context *ctx);
+int sriov_vfmgr_vf_flr_post(struct amdgpu_device *adev,
+			    struct sriov_vf_flr_context *ctx);
 void sriov_vf_wreg(struct sriov_vf_resource *res, u32 reg, u32 v);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index 8b80d6eafef0..cb9fb34fc0ab 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -58,7 +58,11 @@ static int sriov_reset_vf_flr_pre(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
-	return sriov_sched_vf_flr_pre(adev, ctx);
+	r = sriov_sched_vf_flr_pre(adev, ctx);
+	if (r)
+		return r;
+
+	return sriov_vfmgr_vf_flr_pre(adev, ctx);
 }
 
 static void sriov_reset_gfx_restore_cp_int_cntl(struct amdgpu_device *adev,
@@ -107,6 +111,10 @@ static int sriov_reset_vf_flr_post(struct amdgpu_device *adev,
 	if (cleanup_r && !r)
 		r = cleanup_r;
 
+	cleanup_r = sriov_vfmgr_vf_flr_post(adev, ctx);
+	if (cleanup_r && !r)
+		r = cleanup_r;
+
 	cleanup_r = sriov_sched_vf_flr_post(adev, ctx);
 	if (cleanup_r && !r)
 		r = cleanup_r;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index a6d7dce92c1b..981817410c93 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -1851,6 +1851,122 @@ static int sriov_vfmgr_resume(struct amdgpu_device *adev)
 	return r;
 }
 
+int sriov_vfmgr_vf_flr_pre(
+	struct amdgpu_device *adev, struct sriov_vf_flr_context *ctx)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	struct sriov_vf_resource *res;
+	unsigned int i;
+	int r;
+
+	if (ctx->vf_idx >= vfmgr->num_vfs || !vfmgr->resources)
+		return -EINVAL;
+
+	res = &vfmgr->resources[ctx->vf_idx];
+	if (!res->pdev)
+		return -ENODEV;
+
+	ctx->pdev = res->pdev;
+	pci_save_state(ctx->pdev);
+	pci_clear_master(ctx->pdev);
+
+	ctx->msix_saved = false;
+	if (res->res_mapped && res->vf_mmio)
+		ctx->msix_saved =
+			sriov_vfmgr_save_msix_table(res, ctx->msix_tab);
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		r = sriov_vfmgr_write_hw_access(adev, i, 0);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+static int sriov_vfmgr_restore_hw_access_all(struct amdgpu_device *adev)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	unsigned int i;
+	int r;
+
+	for (i = 0; i < vfmgr->num_vfs; i++) {
+		r = sriov_vfmgr_write_hw_access(
+			adev, i, adev->sriov->vfs[i].access_mask);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int sriov_vfmgr_vf_flr_post(
+	struct amdgpu_device *adev, struct sriov_vf_flr_context *ctx)
+{
+	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
+	struct sriov_vf_resource *res;
+	int r = 0;
+
+	if (!ctx->hardware_triggered) {
+		if (amdgpu_in_reset(adev) || ctx->guest_notified)
+			return 0;
+		return sriov_vfmgr_restore_hw_access_all(adev);
+	}
+
+	if (!ctx->flr_succeeded)
+		return 0;
+
+	if (!vfmgr->resources || ctx->vf_idx >= vfmgr->num_vfs)
+		return -EINVAL;
+
+	if (ctx->pdev)
+		pci_restore_state(ctx->pdev);
+
+	if (ctx->msix_saved) {
+		res = &vfmgr->resources[ctx->vf_idx];
+		r = sriov_vfmgr_write_hw_access(
+			adev, ctx->vf_idx, SRIOV_VF_ACCESS_MMIO_REG_WRITE);
+		if (!r) {
+			sriov_vfmgr_restore_msix_table(res, ctx->msix_tab);
+		} else {
+			dev_warn(adev->dev,
+				 "SR-IOV vfmgr: VF%u MSI-X MMIO enable failed r=%d\n",
+				 ctx->vf_idx, r);
+		}
+	}
+
+	if (ctx->vf_idx < adev->num_vfs)
+		adev->sriov->vfs[ctx->vf_idx].vram_lost = true;
+
+	if (adev->sriov->psp_funcs &&
+	    adev->sriov->psp_funcs->program_guest_mc_settings) {
+		r = sriov_vfmgr_program_guest_mc(adev, ctx->vf_idx);
+		if (r) {
+			ctx->flr_succeeded = false;
+			return r;
+		}
+	}
+
+	if (adev->sriov->gmc_funcs &&
+	    adev->sriov->gmc_funcs->gpuiov_set_vf_fb &&
+	    adev->sriov->vfs[ctx->vf_idx].valid) {
+		r = sriov_gpuiov_set_vf_fb(
+			adev, ctx->vf_idx,
+			adev->sriov->vfs[ctx->vf_idx].fb_offset,
+			adev->sriov->vfs[ctx->vf_idx].fb_size);
+		if (r) {
+			ctx->flr_succeeded = false;
+			return r;
+		}
+	}
+
+	r = sriov_vfmgr_restore_hw_access_all(adev);
+	if (r)
+		ctx->flr_succeeded = false;
+
+	return r;
+}
+
 const struct sriov_init_func sriov_vfmgr_func = {
 	.name = "vfmgr",
 	.sw_init = sriov_vfmgr_sw_init,
-- 
2.34.1

