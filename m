Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB83606A337
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BAk3bwTX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBC3810FB9A;
	Tue, 22 Dec 2026 17:34:42 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012070.outbound.protection.outlook.com [52.101.53.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8912210FB9A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:34:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htkZNSWQtgSf/t2RWkilK6OkM+Tm2qxWfQ0A8JdppgsbNQguaSrK5LhT92u8fMobGV1HnZk7dsZ8uwNFS5Hm/F0PViBrwFNePD+kEiGo4BhRN1eGujpx72rQSYmdUkdsCMyrsyUziqGe/cuoYYGjUd70Z40p0mQ4AkZktLLd8VufIkp5M+mFa1W8L0O1hyNMN2x3XJcCifRA9YJXJlL+J0kRI/9JYTh9yGs4ySattmdDRTXRjJ5kZwTkaDZO+EvgQanFMtvhEyfmRfy8GcIBf6c9YQasxfIQMzwu3c+4tFGwwvyvKOyuiQdnbRhreV5aKxKV/B1AJqZ5+DLL+50wVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aK+na35pA/jSDCqhwEWPmnUx9k36Bj8yRrryCIOm8J0=;
 b=E7bbSlcUb6afUkJ6fzqnf3yLYEsvS6h9ooZS0ca9lXII8SsYe3mEp67wr0Crc3j07dNoNuq5CAdADTgs194aVzFSj6XSuaqcnSjaIoy3c7hFnhQMs2Jfn/w1O2ks8JgXMu9L0OvV+lXBvtW045d3GhGfKMqZJATLUdKBXqTNO3aRxgAddeIilO811gmtHNXQBuTyVK6KNwdi1GLPPPpOPeHc/1IeQNo7xsZIwZaThZCc4p4kROU/YM/CBwiedpGZMWHXHrB7XRBfdPNaCZpVAosNa2L1ku46jtxuRb2kh2xMkW09UiqcVsyANTEgvIRneMgyd1oZ2MzS8PPorTMdaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aK+na35pA/jSDCqhwEWPmnUx9k36Bj8yRrryCIOm8J0=;
 b=BAk3bwTX9xGB1ZHF9X72p0Jaq3y/EAkIvPfGE5mO3QjOdebWUwhVpyya6kXCGrtwXJfTHz0AZ4+D7DFFqUicvawpeb7oAdNewNCHmEIMlB8eI72LkUkYYEPiJoFSxSOTz0R5E0BYCSAjv1Bt/Qjw9ysEawGuNQTY8uwaqv7Bdg4=
Received: from SJ0PR03CA0351.namprd03.prod.outlook.com (2603:10b6:a03:39c::26)
 by DS2PR12MB9711.namprd12.prod.outlook.com (2603:10b6:8:275::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 17:34:16 +0000
Received: from BY1PEPF000264B1.namprd02.prod.outlook.com
 (2603:10b6:a03:39c:cafe::39) by SJ0PR03CA0351.outlook.office365.com
 (2603:10b6:a03:39c::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:34:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF000264B1.mail.protection.outlook.com (10.167.242.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:34:15 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:34:14 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v17 01/11] drm/amd/pm: add NVE slice power control
Date: Tue, 22 Dec 2026 12:33:26 -0500
Message-ID: <20261222173336.1586822-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261222173336.1586822-1-ruijing.dong@amd.com>
References: <20261222173336.1586822-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B1:EE_|DS2PR12MB9711:EE_
X-MS-Office365-Filtering-Correlation-Id: e9776900-1723-4f32-f9bd-08df6051cd0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|18002099003|22082099003|261028144727099003|261026121527099003|10067099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261022075727099003|261026140227099003|261009221227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ZxZlQ6/0X7M3FT17wElIA5n91PsZJ85IV3hniSOtdRAhAH3sf8qGCNRPK1DCriBds3L+vU9iDBNkq/r1Rxh32N8FuHgak1VZj9Q8g9NcSVHgqPAPPwKwqr8o3q56VzJvT6gMhvmAaPgda2/e2huFaPllL2Ok91pCrwTLOgJyvorJxuS1mSvXX/9SddQYb3nWnijnG8akosMcrG4fIfJNW51xLGj9TncbnURp7UvDYHMnItkaxmnmcEljOqPanxzE8umHbex/6zez7OTRLBGqmtYndnu7gygxtqerfnLA7wpKa6+ntZk4qF20iOoq9hmO2R099PcejTb6v0/u0Qm5+l1jqaZ2IIwwq1nbnzrQRKmRsQX5AWjVN6k1iCU+uCBNajPEoMU/Qlg+he1mb7HlS7sXdLMcVXL04IwaLqqWOeXgxVITaAJmdDAuYZV3OE5H/In2NnEwWSZjoNpusmCiI4xVABZ1ISFyCgn72eWW6bmUAPhCKEhc3e5AeWbbarPBHTQVaXemRF+bU+scHD9AlFpv+w52o2TXpaKLCvYDCB+HtVv91EhEhEV+lFodjzKjQfX0gs0FNyLkvugPI9GxfKLfYDPDeTMvIxG4Rv53fHSZe+s4ISUfhz40GUIrlxqri4cXTMH9PxiaCCChnYpRyTSFQBQ0keqx7I9MQzmc7MndVsKC5i3/+PXshASsMJOL
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(261026140227099003)(261009221227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PA8DCY6cSXDF3t5VT1NjHegeOQfreQsD+IPWnK6Cw5yzWyQIT/KqYtBqE5V/A/TTTVTIzZEHEjt6N9JPFqk992iNUqtDUwpPW9GS3FbeGGfJLch/w4VbK9ZZL1P0+LTvsHeSkgm0Rt3/o7dZkNn+mJF+RjCcDnisGv+3smWp+kZDGSufbgxVaJ/4l+dZSxK394nEs5v7k1n1olxSVfw5+Cm3iGwMkIzr6M/X8ESAjJC0AcdeMcCBJ4lEqv6nD5Wl2TIuvhJLZHysT65PbAHIIU3YpesJ85/ekKGCb69kbte6zTgnGj+xtBOS/5GDaZtwo6d0a8jNyEEhzEAa5Neca6H1gszUkUh+aOoLU/uNqZqK1fx7Nomo3wc2v+NpwV1EY1A2cjm7iJzuSP0Ase0AlIV4REqQa9CZYlfJ77AZn6mbeVarpxOYHes04DtKU3F0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:34:15.7339 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9776900-1723-4f32-f9bd-08df6051cd0b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9711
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v17:
- print the slice mask from before the change in the debug message
- correction of the v16 note about nve_slices.lock: the stable pstate
  ioctl can also reset the NVE clock limits. It takes pm.mutex, but it
  does not check for a GPU reset, so a small overlap is possible. This
  is not fixed on purpose: dpm_enabled stops the ioctl during most of
  the reset, and the overlap can affect only the NVE clock limits, not
  the slice power state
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
index 89dfadee4b98..2c543af19ad6 100644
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
@@ -614,6 +625,7 @@ int amdgpu_dpm_reset_sdma(struct amdgpu_device *adev, uint32_t inst_mask);
 bool amdgpu_dpm_reset_sdma_is_supported(struct amdgpu_device *adev);
 int amdgpu_dpm_reset_vcn(struct amdgpu_device *adev, uint32_t inst_mask);
 bool amdgpu_dpm_reset_vcn_is_supported(struct amdgpu_device *adev);
+int amdgpu_dpm_set_nve_slices(struct amdgpu_device *adev, uint32_t mask, bool on);
 bool amdgpu_dpm_is_temp_metrics_supported(struct amdgpu_device *adev,
 					  enum smu_temp_metric_type type);
 u64 amdgpu_dpm_get_npm_cap(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
index e679b95a3bf3..cb1f460f38ce 100644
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
+	uint32_t prev = nve->on;
+	uint32_t send;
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
+	nve->on = on ? prev | send : prev & ~send;
+	dev_dbg(smu->adev->dev, "NVE slices %s req 0x%x sent 0x%x: 0x%x -> 0x%x\n",
+		on ? "on" : "off", mask, send, prev, nve->on);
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

