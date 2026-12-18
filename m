Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1847606A33A
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 23:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y5Qdl0j1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEED510F2E6;
	Fri, 18 Dec 2026 23:23:46 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FCF010EB8C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:23:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SY4dWBaNAmYZqOesWrCjpa+W0ZZAqe2u9vd0WB6Qp0efIH/rN7pbAYZlMvmTyC4zaIbb1n7mgvnveCvICUBCzfkNVa8kc+evuGhzoSKAgLv16k/x93aA1vMskHxF2Aqe7Vx8Ku7aZXF+FkNbBVWJ2quxUFr5RE3PwTysE6GstQCKyhPOdEDqPMEtDo13bRLxR0PTizXWRGZNFudEX9qkXwn0bMig395O5y75gJ4TaYXSOa9a0+mn/YQMgzFYZ2OoKeekrLZK1Go/ywQ5J3YMfEqyIS+zrcmQWrKI+hAMJCfvJaj6vv1MgfHEvTGZhj99NNnSleN4ezARlX3fPzqUlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sMf5qZinEfv5R5WoCGPH2mPO5XQL/LsyBU2wRO4Vmsg=;
 b=J/DeKArD5TyIPVbxXklYPjjhYoLJe95YGnQgYyrM5IoBBK6eKvdLTxPhARgzMC5THV9/8yvFO0JxPNxVWxsO3fHXyliV2w0RjIf5LaY9BfzCOH8CefktBWI6BZdBP+cO9zs6gbMPBcXheTUYPdrjpJe+RqKgbBkcwxe4AlUZ5MEUrnqIC9s66n+nhUcMsgeHtPfpglhgkiVKflsARVDxWdSwltvsTeJmnON2vtCG/58tb1CL3OpG50J/AowfNaDLqHweFQLWVzPmCN7TRKE6KomghOMInY0GTUyiL1V6eZDBGBmRbbmaXV6BIwNmSuFMZ6D+hlqVM9qwusqR4B4efg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sMf5qZinEfv5R5WoCGPH2mPO5XQL/LsyBU2wRO4Vmsg=;
 b=y5Qdl0j1WnkYclQvYtIZqAKCIolQpk7KED7I6eUMEZfEJDQbyXfgLdoWKkGbnLaCKGvBkggPHsGCQwDDiNGMqwsm//c1VdwwyTTSuSYwnx+HCg74C5lj3DqTLn54MRj7sivNc0qYZHfg3/Dw5SneKPN/iwwag7sd6zKsukjkrdU=
Received: from CY8PR19CA0021.namprd19.prod.outlook.com (2603:10b6:930:44::20)
 by IA0PR12MB8983.namprd12.prod.outlook.com (2603:10b6:208:490::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 23:23:36 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:44:cafe::91) by CY8PR19CA0021.outlook.office365.com
 (2603:10b6:930:44::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 23:23:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E85.mail.protection.outlook.com (10.167.247.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 23:23:36 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 17:23:35 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v16 01/11] drm/amd/pm: add NVE slice power control
Date: Fri, 18 Dec 2026 18:23:11 -0500
Message-ID: <20261218232321.120056-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218232321.120056-1-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|IA0PR12MB8983:EE_
X-MS-Office365-Filtering-Correlation-Id: 21a34308-f61c-4375-a2cf-08df5d5df0db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|1800799024|376014|23010399003|11063799006|56012099006|6133799003|22082099003|18002099003|261022075727099003|261009223027099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261009221227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: BAB2135hovjvcitxuBKO4wcNYi7g2B2j33hbrmqzcaBfnS3TVHy2ZVjOFxgkWEmi0gD7+qECLlcxfmndA+Ez9mOuPx0g2dTTAXCCTvKJGFMMspZ5PT90mYiN98J+yTnhVCFOb6vkV7UgRGoWojI6qTykKsbx6Gyv3vxgvaFn+BTduUnTheRGD6wTXZhccbu2dXQoBmA4cvYqrl4ZPeqho3egCk1v7B5OQtQlEO54aRlieR74tDVrlRCI1Lyk0ZBzuY0taT7O+/5Ad2/23uq96RcYCgvspfC0MfxaIVpj90eeEnBKevQuuO3xTlEDLZMgqEtdxhiavO20ixQmNWqYXalrEAtAFTGqplQ2uL28U5j9m/SIkOd0pPeU6Z5pS3npzKfLC36P+SNUE7jz0+mxXSKryBLXV7hlt+gO+99PUH70JZ92L46xFm+RwJsrWwiP4ViKptj57IHRhyiWh27fUZlHnm5O0xocSfZRlJA8XRmhiH3b8icWqjD3CvHCykIZtXK12bldZNUn0BQSTo/SuTsmzxo8CCatU+jc97EEXgCBdShaUgfk7JVMjzX/fS+G31qv1VRmbEWxYS3DxSJXRe618H0On8Q0u7TstB1+/mcTofr26napMmYuybaM+r+pj2XFeFgjz/EvFSxSaHmybviOhw1pQKFV4NaRxiV7GXKkwRyL/mwYQZC2fOileODq
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(23010399003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261009223027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009221227099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pV2+HsWTLRRocvuuGuKQappTJYdJWxIexbt9JBTq+LXsT3M40p1xWmxqqlDEcGhIQSFaEcdJCoLtskf6f7ytOWY/foHp0NU2kEFR7e1PqdZu9Pd9TMv2HGAvdw3lgAfLEbdEQsb6ch71c1N4xtZ3k0UyxYoEiFd0Sx8OzW7Oagxe6Zj25+E40ewIlPQKbru9tw749Xxw+H6+yrUfQVjlV4MwK/jZQrwvWvCwKJ0LwlLQv536G5W8b1l5SUhCBKpG/gOVR4opCNKYTvBlSpjCvifrP/cOEwPV1sgIznx094rDPNZ6pXkv/ClNZg/A4bU4oq+60nl0DtAV81ieAbH28icSFpnwn5X6gVAhODK46B3xnbSn/j0JeiqTEmXM/Tx45nB1OA0nLhXtx7zp+8qhX+X18dmngiErIcJb+5FOWw++Pyx/uNNQBDMxbAGmPyB3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:23:36.3756 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21a34308-f61c-4375-a2cf-08df5d5df0db
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8983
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

Add amdgpu_dpm_set_nve_slices() to turn the NVE clock slices (base,
ENC, DEC) on and off. The SMU keeps the mask of the slices that are on.
Each SMU maps the logical slices to its own PMFW clocks and provides a
set_slices callback for the turn-on and turn-off.

Turn off the slices that are still on at suspend and hw_fini, and clear
the mask after an SMU power loss on resume.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v16:
- from Lijo's review of v15 patch 1: the SMU specific parts are
  callbacks and there are no new ppt_funcs; set_slices is a callback of
  struct smu_nve_slices, and the SMU code sets the slice mask at init;
  SMU_NVE_NUM_SLICES is SMU_NVE_MAX_SLICES. The SMU 15.0 part and the
  pp_dpm_nveclk files are in the new patches 2 and 3
- no error message when the SMU has no NVE clock (-EOPNOTSUPP)
- drop nve_slices.lock, the NVE slice mutex of v11: pm.mutex covers
  the slice power control and the pp_dpm_nveclk files, which return
  -EBUSY in a GPU reset and in suspend; init, fini, suspend and
  resume run in order
v14:
- no slice mask clear in hw_init, sw_init and resume clear it;
  dpm_enabled is cleared outside the NVE slice mutex again, as before
  v13, and the two checks under the mutex are dropped
v13:
- clear dpm_enabled under the NVE slice mutex in suspend and
  hw_fini, and check it again under the mutex before a clock level
  write or a limit reset, so no NVE clock message reaches the SMU
  after its teardown starts
v11:
- protect the NVE slice state with its own mutex: a GPU reset changes
  it without pm.mutex
- hw_fini and suspend turn off the slices that are still on, with no
  undo; not on S0ix, where the NVE block keeps its slices
v3:
- turn the slices back on when a split turn-off fails halfway

 drivers/gpu/drm/amd/pm/amdgpu_dpm.c           | 15 +++++
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h       | 12 ++++
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     | 62 +++++++++++++++++++
 drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h | 14 +++++
 4 files changed, 103 insertions(+)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
index 081335f62699..2fe4bf57cc72 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -817,6 +817,21 @@ bool amdgpu_dpm_reset_vcn_is_supported(struct amdgpu_device *adev)
 	return ret;
 }
 
+int amdgpu_dpm_set_nve_slices(struct amdgpu_device *adev, uint32_t mask, bool on)
+{
+	struct smu_context *smu = adev->powerplay.pp_handle;
+	int ret;
+
+	if (!is_support_sw_smu(adev))
+		return -EOPNOTSUPP;
+
+	mutex_lock(&adev->pm.mutex);
+	ret = smu_set_nve_slices(smu, mask, on);
+	mutex_unlock(&adev->pm.mutex);
+
+	return ret;
+}
+
 int amdgpu_dpm_get_dpm_freq_range(struct amdgpu_device *adev,
 				  enum pp_clock_type type,
 				  uint32_t *min,
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
index 8ae3fcc016f8..bfac83ff28b6 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
@@ -294,6 +294,17 @@ enum ip_power_state {
 #define SMU_DEBUG_HALT_ON_ERROR		BIT(0)
 #define SMU_DEBUG_POOL_USE_VRAM		BIT(1)
 
+/* Logical NVE slices; each SMU maps them to its PMFW clocks. */
+enum amd_nve_slice {
+	AMD_NVE_SLICE_IDX_BASE,
+	AMD_NVE_SLICE_IDX_ENC,
+	AMD_NVE_SLICE_IDX_DEC,
+};
+#define AMD_NVE_SLICE_BASE		BIT(AMD_NVE_SLICE_IDX_BASE)
+#define AMD_NVE_SLICE_ENC		BIT(AMD_NVE_SLICE_IDX_ENC)
+#define AMD_NVE_SLICE_DEC		BIT(AMD_NVE_SLICE_IDX_DEC)
+#define AMD_NVE_SLICE_ALL		GENMASK(2, 0)
+
 #define MAX_SMU_I2C_BUSES       2
 
 struct amdgpu_smu_i2c_bus {
@@ -615,6 +626,7 @@ int amdgpu_dpm_reset_sdma(struct amdgpu_device *adev, uint32_t inst_mask);
 bool amdgpu_dpm_reset_sdma_is_supported(struct amdgpu_device *adev);
 int amdgpu_dpm_reset_vcn(struct amdgpu_device *adev, uint32_t inst_mask);
 bool amdgpu_dpm_reset_vcn_is_supported(struct amdgpu_device *adev);
+int amdgpu_dpm_set_nve_slices(struct amdgpu_device *adev, uint32_t mask, bool on);
 bool amdgpu_dpm_is_temp_metrics_supported(struct amdgpu_device *adev,
 					  enum smu_temp_metric_type type);
 u64 amdgpu_dpm_get_npm_cap(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
index e679b95a3bf3..84fa03e8e220 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
@@ -84,6 +84,8 @@ static enum smu_clk_type smu_convert_to_smuclk(enum pp_clock_type type);
 static int smu_od_edit_dpm_table(void *handle,
 				 enum PP_OD_DPM_TABLE_COMMAND type,
 				 long *input, uint32_t size);
+static int smu_set_nve_slices_internal(struct smu_context *smu, uint32_t mask,
+				       bool on, bool undo);
 
 static int smu_sys_get_pp_feature_mask(void *handle,
 				       char *buf)
@@ -2229,6 +2231,7 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 	struct smu_context *smu = adev->powerplay.pp_handle;
+	struct smu_nve_slices *nve = &smu->nve_slices;
 	int i, ret;
 
 	if (amdgpu_sriov_multi_vf_mode(adev))
@@ -2245,6 +2248,12 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_block)
 	if (!smu->pm_enabled)
 		return 0;
 
+	if (nve->on) {
+		dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
+			 nve->on);
+		smu_set_nve_slices_internal(smu, nve->on, false, false);
+	}
+
 	adev->pm.dpm_enabled = false;
 
 	ret = smu_smc_hw_cleanup(smu);
@@ -2295,6 +2304,7 @@ static int smu_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 	struct smu_context *smu = adev->powerplay.pp_handle;
+	struct smu_nve_slices *nve = &smu->nve_slices;
 	int ret;
 	uint64_t count;
 
@@ -2304,6 +2314,14 @@ static int smu_suspend(struct amdgpu_ip_block *ip_block)
 	if (!smu->pm_enabled)
 		return 0;
 
+	if (nve->on) {
+		dev_warn(adev->dev, "NVE slices 0x%x on at suspend\n",
+			 nve->on);
+		/* Not on S0ix: the NVE block keeps its slice mask over S0ix. */
+		if (!adev->in_s0ix)
+			smu_set_nve_slices_internal(smu, nve->on, false, false);
+	}
+
 	adev->pm.dpm_enabled = false;
 
 	ret = smu_smc_hw_cleanup(smu);
@@ -2342,6 +2360,9 @@ static int smu_resume(struct amdgpu_ip_block *ip_block)
 
 	dev_info(adev->dev, "SMU is resuming...\n");
 
+	if (!adev->in_s0ix)
+		smu->nve_slices.on = 0;
+
 	ret = smu_start_smc_engine(smu);
 	if (ret) {
 		dev_err(adev->dev, "SMC engine is not correctly up!\n");
@@ -4356,3 +4377,44 @@ int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask)
 
 	return 0;
 }
+
+static int smu_set_nve_slices_internal(struct smu_context *smu, uint32_t mask,
+				       bool on, bool undo)
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	uint32_t send, next;
+	int ret;
+
+	if (!smu->pm_enabled || !smu->adev->pm.dpm_enabled || !nve->set_slices)
+		return -EOPNOTSUPP;
+	if (!mask || (mask & ~nve->mask))
+		return -EINVAL;
+
+	send = on ? mask & ~nve->on : mask & nve->on;
+	if (!send)
+		return 0;
+
+	ret = nve->set_slices(smu, send, on);
+	if (ret) {
+		if (ret != -EOPNOTSUPP)
+			dev_err(smu->adev->dev, "NVE slices %s 0x%x failed\n",
+				on ? "on" : "off", send);
+		/* Undo a partial split turn-off. */
+		if (undo && !on && (send & ~nve->on))
+			smu_set_nve_slices_internal(smu, send & ~nve->on,
+						    true, false);
+		return ret;
+	}
+
+	next = on ? nve->on | send : nve->on & ~send;
+	dev_dbg(smu->adev->dev, "NVE slices %s req 0x%x sent 0x%x: 0x%x -> 0x%x\n",
+		on ? "on" : "off", mask, send, nve->on, next);
+	nve->on = next;
+
+	return 0;
+}
+
+int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on)
+{
+	return smu_set_nve_slices_internal(smu, mask, on, true);
+}
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
index 4e6dc9d41256..7e65e1d7e226 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
@@ -489,6 +489,18 @@ struct smu_power_gate {
 	atomic_t umsch_mm_gated;
 };
 
+#define SMU_NVE_MAX_SLICES	3
+
+struct smu_nve_slices {
+	uint32_t on;
+	uint32_t mask;		/* slices that the SMU has */
+	/*
+	 * NULL: no NVE slice control. A split turn-off must clear @on for
+	 * each part that it turned off.
+	 */
+	int (*set_slices)(struct smu_context *smu, uint32_t mask, bool on);
+};
+
 struct smu_power_context {
 	void *power_context;
 	struct smu_power_gate power_gate;
@@ -728,6 +740,7 @@ struct smu_context {
 	struct smu_table_context	smu_table;
 	struct smu_dpm_context		smu_dpm;
 	struct smu_power_context	smu_power;
+	struct smu_nve_slices		nve_slices;
 	struct smu_temp_context		smu_temp;
 	struct smu_feature		smu_feature;
 	struct amd_pp_display_configuration  *display_config;
@@ -2008,6 +2021,7 @@ int smu_reset_sdma(struct smu_context *smu, uint32_t inst_mask);
 bool smu_reset_sdma_is_supported(struct smu_context *smu);
 int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask);
 bool smu_reset_vcn_is_supported(struct smu_context *smu);
+int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on);
 int smu_set_pm_policy(struct smu_context *smu, enum pp_pm_policy p_type,
 		      int level);
 ssize_t smu_get_pm_policy_info(struct smu_context *smu,
-- 
2.55.0.193.g27ea71069a

