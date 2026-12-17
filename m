Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05D5606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dpBuJEAC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53EA110EA2D;
	Thu, 17 Dec 2026 09:14:20 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012064.outbound.protection.outlook.com [40.107.209.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEF9C10EA2D
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:14:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zA4yjGJhojZrbZkl4fU+rPyXySxMSSHubCvUyHMgU/AtlZW6jmCKsPjjcESxYiw4jTpc6scRWphT173/4A44pjQXGGNTh3SA5DPPzmyac/quPCaBITfgoHGDiBKq4lB0XGlVXhsC1b0U0FBe1WoOtkMvpadqG+g3luQJ0oHtSn1S6KoObZl959ekieDwZ7VT5IwZbflJtCokUYhcLNQ5zXfj8tYYd7GR1yVtDt9N8XOp0nw8y/JXSfYazWD3U38Bz2vCreXz2nyQl4DT49t9hBpvhPgy8qcwXOT+7VjOy47J8dQ74igZuYJLtdYg10NSnfYpEO9PIrwWplHPYn7KTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gdxIzbKLCoJIh/aVM0bsR5+J7OLrxjwhri8LtVPBQps=;
 b=Y3U6Gzdc3DcVZjvy3IrEiwx0RMD+nI49rIq3bNak7ZxYxszXwFOg3pPN4fb7r9gwMV1VgiKAycrZeDZuJS9jwdtjp9u0qbqN7tkEeg/9sFX3AlEJIsoUBi01OIrTZWl9suq0rhhIHT4glht7pnMA+NFmfNBEwZ7bMkd+fuJDD3U69i34WW/yNFOMeUXYFFpO7zDqfFU6803iW7aCMzpIZp9UW7LEzlVdlj7fHR8IXAtiG7UOIWy6JNpZKyNuLLJBiXeRzSNR2JJyOWjyKyD603z2WgmtYtD/+igmmEqygTiZis3oAq5bDMNvR3qpHukUZ3B8vNGpepjUqeXzf7tjjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gdxIzbKLCoJIh/aVM0bsR5+J7OLrxjwhri8LtVPBQps=;
 b=dpBuJEAC4b83T350QlpRGeCW3eOEGgQEmt7S3FVH2c+G6x9W/m2qwAZ8KHv6Czw8B+IpdPnEI3gjgi7NqYmWtCAoYURXQIwUelX0OMxZi8OU3QyDT8C9GBDaVC0mMee5M8ZZXnhoglxI23sLGWmGJ36dl7nwB6pA7dkHFfIlQgc=
Received: from MN0P220CA0015.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:52e::13)
 by SJ2PR12MB8956.namprd12.prod.outlook.com (2603:10b6:a03:53a::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 09:14:06 +0000
Received: from BN2PEPF0000A88E.namprd04.prod.outlook.com
 (2603:10b6:208:52e:cafe::a3) by MN0P220CA0015.outlook.office365.com
 (2603:10b6:208:52e::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:14:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A88E.mail.protection.outlook.com (10.167.248.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:14:05 +0000
Received: from mlse-blrlinux-ll.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 03:14:03 -0600
From: Lijo Lazar <lijo.lazar@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Alexander.Deucher@amd.com>,
 <Asad.Kamal@amd.com>, <kevinyang.wang@amd.com>
Subject: [PATCH v2 1/2] drm/amd/pm: Use attribute group for pm sysfs
Date: Thu, 17 Dec 2026 14:42:45 +0530
Message-ID: <20261217091320.1860162-1-lijo.lazar@amd.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88E:EE_|SJ2PR12MB8956:EE_
X-MS-Office365-Filtering-Correlation-Id: 504b9afa-777c-4d1b-7e42-08df5c1e19a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|10067099003|3023799007|11063799006|56012099006|261009221227099003|261009223027099003|261022113327099003|261021123027099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|18002099003;
X-Microsoft-Antispam-Message-Info: PzTq/rJGccu09JO0Lup9LgmuM5+YOcgVv3o/eK47EjQtJFEUX5malEpZa0AUmyLF+DsxawdfR1Ms2GpDcbA8pd6KClZNVfaRXyuZjT009/fNzbbrFtS3fHuDVIuj9e48LsPSEvuCMk/x6mKzcaxvUxEnlPulFRTESNXg2kGpbn9GESY43PkIlwNMCeFe2BykRSvh6AiomiqRwpBTOysRTFqGWOvtgWMcZNRQWmA78e4IJS503SeJpxTidJjM8c9P2y3OpSnLbHWpMBMgPOaa9JAylvNcWlqL/VusOkcT1FwVkMLl9N2ye2nan1j8fHUVS0HqFTn78PzomWUzMNMQFcGfjT3kuEXCkML5ZmcJdXq5vmyAj9XDU2MMHnUKJ5EFRrgXqu8dsvzvnKxK6Weka0HMDcS4M8Xizoz1KQUXH3mUgDYcOeyWqrdQv76F3MolLcBw9AJe+fyHSveP/bRGglqnpZl+G4cGJQQx0VFu2dW0AMRbPty9wlZynGA4Zum6M/WHS1g9tBSIIWnzKtC9fSgIMMFOlik70nblC2p0/vylOKFaCbwMGqNf2QDCdStgf1qkOwcqSeddHU0JCy3bf4sQ07RcxXQnwjvDmN/RlfOTZ+q9WpZ+C65nqcaRiqbWQkkSJNFrQGWlEN9XXBM2i30W7V1kiCgMc9ZtZ+PKdKwXXX0D9U6hx2bBnv5s3z2tZfNkgBKQYZ8H2KWR3AsyGw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(10067099003)(3023799007)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(261022113327099003)(261021123027099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: x03HN/7x6xHMfLTgjN03aBMEZjc3F3K81quOz0Bbuw3x6sJhF9scGu5KWCu2K/3BygvW4QcZARO4srqxbziwTsL35sHXp2sYz8CEV5h53k3ckPXjwcjJgvn8EjleCtE4N4AUaQww+MviEgXyqHDOpmZq7Z8dgbclquBMkEHoofCT5mZ/MhXk/4eRRFy153kiJwMkrdknFoFuS9e9CTwjmAxbgCfTJMaTxCfPg9Ug8wFRzOTStblSus9isrdf5/nNqLmQpg7Eq2dk3rMIa3yadeO09IuJJR+P+X+ZISgFmuDOCQOZUKcJvf8WUICCDH0z0sH31A9aPW3vMylcGzB8nRMvRJd8nt/QO0WK8R1gYdJKc3pMdaVYClueVB5LZPSH0z4ETpTIQL1CrdXZfl6ZUylfe5rE4kD2Y0Lfq2wxsF+PeuEUYft943XAn6QMiINn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:14:05.8519 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 504b9afa-777c-4d1b-7e42-08df5c1e19a5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A88E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8956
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The attr_update callbacks clear the write permission and the store
callback directly in the static device attribute table. The table is
shared by all devices, so with a heterogeneous mix of GPUs the
restrictions of one device get applied to the others as well.

Define the attributes as individual const objects and register them
through an attribute group. For per-device visibility and mode are
updated through is_visible callback without modifying the shared
attribute properties. This also removes the attribute id enum, the
per-device attribute list and the unused to_amdgpu_device_attr()
macro.

Fixes: 0525f29713bd ("drm/amd/powerplay: skip unsupported clock limit settings on Arcturus V2")
Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c      | 365 +++++++++++-------------
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h |   1 -
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h  |  64 +----
 3 files changed, 174 insertions(+), 256 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 65be0ccc4bf1..54b3edbccfb2 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -40,7 +40,7 @@
 #define MAX_NUM_OF_FEATURES_PER_SUBSET		8
 #define MAX_NUM_OF_SUBSETS			8
 
-#define DEVICE_ATTR_IS(_name)		(attr_id == device_attr_id__##_name)
+#define DEVICE_ATTR_IS(_name)		(attr == &pm_attr_##_name)
 
 struct od_attribute {
 	struct kobj_attribute	attribute;
@@ -1733,8 +1733,8 @@ static ssize_t amdgpu_set_apu_thermal_cap(struct device *dev,
 }
 
 static int amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
-					 struct amdgpu_device_attr *attr,
-					 uint32_t mask,
+					 const struct amdgpu_device_attr *attr,
+					 uint32_t mask, umode_t *mode,
 					 enum amdgpu_device_attr_states *states)
 {
 	if (amdgpu_dpm_get_pm_metrics(adev, NULL, 0) == -EOPNOTSUPP)
@@ -1910,8 +1910,10 @@ static ssize_t amdgpu_set_smartshift_bias(struct device *dev,
 	return count;
 }
 
-static int ss_power_attr_update(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-				uint32_t mask, enum amdgpu_device_attr_states *states)
+static int ss_power_attr_update(struct amdgpu_device *adev,
+				const struct amdgpu_device_attr *attr,
+				uint32_t mask, umode_t *mode,
+				enum amdgpu_device_attr_states *states)
 {
 	if (!amdgpu_device_supports_smart_shift(adev))
 		*states = ATTR_STATE_UNSUPPORTED;
@@ -1919,8 +1921,10 @@ static int ss_power_attr_update(struct amdgpu_device *adev, struct amdgpu_device
 	return 0;
 }
 
-static int ss_bias_attr_update(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-			       uint32_t mask, enum amdgpu_device_attr_states *states)
+static int ss_bias_attr_update(struct amdgpu_device *adev,
+			       const struct amdgpu_device_attr *attr,
+			       uint32_t mask, umode_t *mode,
+			       enum amdgpu_device_attr_states *states)
 {
 	uint32_t ss_power;
 
@@ -1936,8 +1940,10 @@ static int ss_bias_attr_update(struct amdgpu_device *adev, struct amdgpu_device_
 	return 0;
 }
 
-static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-					 uint32_t mask, enum amdgpu_device_attr_states *states)
+static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
+					 const struct amdgpu_device_attr *attr,
+					 uint32_t mask, umode_t *mode,
+					 enum amdgpu_device_attr_states *states)
 {
 	*states = ATTR_STATE_SUPPORTED;
 
@@ -1959,10 +1965,11 @@ static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev, struct amdg
 	return 0;
 }
 
-static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-				      uint32_t mask, enum amdgpu_device_attr_states *states)
+static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
+				      const struct amdgpu_device_attr *attr,
+				      uint32_t mask, umode_t *mode,
+				      enum amdgpu_device_attr_states *states)
 {
-	struct device_attribute *dev_attr = &attr->dev_attr;
 	uint32_t gc_ver;
 
 	*states = ATTR_STATE_SUPPORTED;
@@ -1983,19 +1990,108 @@ static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev, struct amdgpu_
 	 * setting should not be allowed from VF if not in one VF mode.
 	 */
 	if (gc_ver >= IP_VERSION(10, 0, 0) ||
-	    (amdgpu_sriov_multi_vf_mode(adev))) {
-		dev_attr->attr.mode &= ~S_IWUGO;
-		dev_attr->store = NULL;
-	}
+	    (amdgpu_sriov_multi_vf_mode(adev)))
+		*mode &= ~0222;
 
 	return 0;
 }
 
-static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-					  uint32_t mask, enum amdgpu_device_attr_states *states)
+static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+					  const struct amdgpu_device_attr *attr,
+					  uint32_t mask, umode_t *mode,
+					  enum amdgpu_device_attr_states *states);
+
+AMDGPU_DEVICE_ATTR_RW(power_dpm_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(power_dpm_force_performance_level,	ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(pp_num_states,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(pp_cur_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(pp_force_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(pp_table,					ATTR_FLAG_BASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_sclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_mclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_socclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_fclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_dcefclk_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_sclk_od,				ATTR_FLAG_BASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_mclk_od,				ATTR_FLAG_BASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_power_profile_mode,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(pp_od_clk_voltage,			ATTR_FLAG_BASIC,
+		      .attr_update = pp_od_clk_voltage_attr_update);
+AMDGPU_DEVICE_ATTR_RO(gpu_busy_percent,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(mem_busy_percent,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(vcn_busy_percent,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(pcie_bw,					ATTR_FLAG_BASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_features,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(unique_id,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(thermal_throttling_logging,		ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(apu_thermal_cap,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(gpu_metrics,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(smartshift_apu_power,			ATTR_FLAG_BASIC,
+		      .attr_update = ss_power_attr_update);
+AMDGPU_DEVICE_ATTR_RO(smartshift_dgpu_power,			ATTR_FLAG_BASIC,
+		      .attr_update = ss_power_attr_update);
+AMDGPU_DEVICE_ATTR_RW(smartshift_bias,				ATTR_FLAG_BASIC,
+		      .attr_update = ss_bias_attr_update);
+AMDGPU_DEVICE_ATTR_RO(pm_metrics,				ATTR_FLAG_BASIC,
+		      .attr_update = amdgpu_pm_metrics_attr_update);
+
+static const struct attribute *const amdgpu_pm_attrs[] = {
+	AMDGPU_DEVICE_ATTR_PTR(power_dpm_state),
+	AMDGPU_DEVICE_ATTR_PTR(power_dpm_force_performance_level),
+	AMDGPU_DEVICE_ATTR_PTR(pp_num_states),
+	AMDGPU_DEVICE_ATTR_PTR(pp_cur_state),
+	AMDGPU_DEVICE_ATTR_PTR(pp_force_state),
+	AMDGPU_DEVICE_ATTR_PTR(pp_table),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_sclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_mclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_socclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_fclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_vclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_vclk1),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dclk1),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dcefclk),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_pcie),
+	AMDGPU_DEVICE_ATTR_PTR(pp_sclk_od),
+	AMDGPU_DEVICE_ATTR_PTR(pp_mclk_od),
+	AMDGPU_DEVICE_ATTR_PTR(pp_power_profile_mode),
+	AMDGPU_DEVICE_ATTR_PTR(pp_od_clk_voltage),
+	AMDGPU_DEVICE_ATTR_PTR(gpu_busy_percent),
+	AMDGPU_DEVICE_ATTR_PTR(mem_busy_percent),
+	AMDGPU_DEVICE_ATTR_PTR(vcn_busy_percent),
+	AMDGPU_DEVICE_ATTR_PTR(pcie_bw),
+	AMDGPU_DEVICE_ATTR_PTR(pp_features),
+	AMDGPU_DEVICE_ATTR_PTR(unique_id),
+	AMDGPU_DEVICE_ATTR_PTR(thermal_throttling_logging),
+	AMDGPU_DEVICE_ATTR_PTR(apu_thermal_cap),
+	AMDGPU_DEVICE_ATTR_PTR(gpu_metrics),
+	AMDGPU_DEVICE_ATTR_PTR(smartshift_apu_power),
+	AMDGPU_DEVICE_ATTR_PTR(smartshift_dgpu_power),
+	AMDGPU_DEVICE_ATTR_PTR(smartshift_bias),
+	AMDGPU_DEVICE_ATTR_PTR(pm_metrics),
+	NULL
+};
+
+static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+					  const struct amdgpu_device_attr *attr,
+					  uint32_t mask, umode_t *mode,
+					  enum amdgpu_device_attr_states *states)
 {
-	struct device_attribute *dev_attr = &attr->dev_attr;
-	enum amdgpu_device_attr_id attr_id = attr->attr_id;
 	uint32_t mp1_ver = amdgpu_ip_version(adev, MP1_HWIP, 0);
 	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
 
@@ -2068,18 +2164,15 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev, struct amd
 		/* Arcturus does not support standalone mclk/socclk/fclk level setting */
 		if (DEVICE_ATTR_IS(pp_dpm_mclk) ||
 		    DEVICE_ATTR_IS(pp_dpm_socclk) ||
-		    DEVICE_ATTR_IS(pp_dpm_fclk)) {
-			dev_attr->attr.mode &= ~S_IWUGO;
-			dev_attr->store = NULL;
-		}
+		    DEVICE_ATTR_IS(pp_dpm_fclk))
+			*mode &= ~0222;
 		break;
 	case IP_VERSION(9, 4, 2):
 		if (DEVICE_ATTR_IS(pp_dpm_mclk) ||
 		    DEVICE_ATTR_IS(pp_dpm_socclk)) {
 			/* Aldebaran mclk/socclk DPM only supports voltage control,
 			 * not allow to set dpm level directly */
-			dev_attr->attr.mode &= ~S_IWUGO;
-			dev_attr->store = NULL;
+			*mode &= ~0222;
 		} else if (DEVICE_ATTR_IS(pp_dpm_fclk) ||
 			   DEVICE_ATTR_IS(pp_dpm_pcie)) {
 			/* Aldebaran does not support fclk/pcie dpm */
@@ -2091,10 +2184,8 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev, struct amd
 	}
 
 	/* setting should not be allowed from VF if not in one VF mode */
-	if (amdgpu_sriov_vf(adev) && amdgpu_sriov_is_pp_one_vf(adev)) {
-		dev_attr->attr.mode &= ~S_IWUGO;
-		dev_attr->store = NULL;
-	}
+	if (amdgpu_sriov_vf(adev) && amdgpu_sriov_is_pp_one_vf(adev))
+		*mode &= ~0222;
 
 	return 0;
 }
@@ -2602,62 +2693,11 @@ const struct attribute_group amdgpu_pm_policy_attr_group = {
 	.is_visible = amdgpu_pm_policy_attr_visible,
 };
 
-static struct amdgpu_device_attr amdgpu_device_attrs[] = {
-	AMDGPU_DEVICE_ATTR_RW(power_dpm_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RW(power_dpm_force_performance_level,	ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(pp_num_states,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(pp_cur_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RW(pp_force_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RW(pp_table,					ATTR_FLAG_BASIC),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_sclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_mclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_socclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_fclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_dcefclk_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
-			      .attr_update = pp_dpm_clk_default_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(pp_sclk_od,				ATTR_FLAG_BASIC),
-	AMDGPU_DEVICE_ATTR_RW(pp_mclk_od,				ATTR_FLAG_BASIC),
-	AMDGPU_DEVICE_ATTR_RW(pp_power_profile_mode,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RW(pp_od_clk_voltage,			ATTR_FLAG_BASIC,
-			      .attr_update = pp_od_clk_voltage_attr_update),
-	AMDGPU_DEVICE_ATTR_RO(gpu_busy_percent,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(mem_busy_percent,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(vcn_busy_percent,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(pcie_bw,					ATTR_FLAG_BASIC),
-	AMDGPU_DEVICE_ATTR_RW(pp_features,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(unique_id,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RW(thermal_throttling_logging,		ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RW(apu_thermal_cap,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(gpu_metrics,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF),
-	AMDGPU_DEVICE_ATTR_RO(smartshift_apu_power,			ATTR_FLAG_BASIC,
-			      .attr_update = ss_power_attr_update),
-	AMDGPU_DEVICE_ATTR_RO(smartshift_dgpu_power,			ATTR_FLAG_BASIC,
-			      .attr_update = ss_power_attr_update),
-	AMDGPU_DEVICE_ATTR_RW(smartshift_bias,				ATTR_FLAG_BASIC,
-			      .attr_update = ss_bias_attr_update),
-	AMDGPU_DEVICE_ATTR_RO(pm_metrics,				ATTR_FLAG_BASIC,
-			      .attr_update = amdgpu_pm_metrics_attr_update),
-};
-
-static int default_attr_update(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-			       uint32_t mask, enum amdgpu_device_attr_states *states)
+static int default_attr_update(struct amdgpu_device *adev,
+			       const struct amdgpu_device_attr *attr,
+			       uint32_t mask, umode_t *mode,
+			       enum amdgpu_device_attr_states *states)
 {
-	struct device_attribute *dev_attr = &attr->dev_attr;
-	enum amdgpu_device_attr_id attr_id = attr->attr_id;
 	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
 
 	if (!(attr->flags & mask)) {
@@ -2721,10 +2761,8 @@ static int default_attr_update(struct amdgpu_device *adev, struct amdgpu_device_
 		    gc_ver < IP_VERSION(9, 0, 0))
 			*states = ATTR_STATE_UNSUPPORTED;
 
-		if (adev->scpm_enabled) {
-			dev_attr->attr.mode &= ~S_IWUGO;
-			dev_attr->store = NULL;
-		}
+		if (adev->scpm_enabled)
+			*mode &= ~0222;
 	} else if (DEVICE_ATTR_IS(gpu_metrics)) {
 		if (gc_ver < IP_VERSION(9, 1, 0))
 			*states = ATTR_STATE_UNSUPPORTED;
@@ -2759,10 +2797,8 @@ static int default_attr_update(struct amdgpu_device *adev, struct amdgpu_device_
 	switch (gc_ver) {
 	case IP_VERSION(10, 3, 0):
 		if (DEVICE_ATTR_IS(power_dpm_force_performance_level) &&
-		    amdgpu_sriov_vf(adev)) {
-			dev_attr->attr.mode &= ~0222;
-			dev_attr->store = NULL;
-		}
+		    amdgpu_sriov_vf(adev))
+			*mode &= ~0222;
 		break;
 	default:
 		break;
@@ -2771,103 +2807,50 @@ static int default_attr_update(struct amdgpu_device *adev, struct amdgpu_device_
 	return 0;
 }
 
-
-static int amdgpu_device_attr_create(struct amdgpu_device *adev,
-				     struct amdgpu_device_attr *attr,
-				     uint32_t mask, struct list_head *attr_list)
+static uint32_t amdgpu_pm_attr_mask(struct amdgpu_device *adev)
 {
-	int ret = 0;
-	enum amdgpu_device_attr_states attr_states = ATTR_STATE_SUPPORTED;
-	struct amdgpu_device_attr_entry *attr_entry;
-	struct device_attribute *dev_attr;
-	const char *name;
-
-	int (*attr_update)(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-			   uint32_t mask, enum amdgpu_device_attr_states *states) = default_attr_update;
-
-	if (!attr)
-		return -EINVAL;
-
-	dev_attr = &attr->dev_attr;
-	name = dev_attr->attr.name;
-
-	attr_update = attr->attr_update ? attr->attr_update : default_attr_update;
-
-	ret = attr_update(adev, attr, mask, &attr_states);
-	if (ret) {
-		dev_err(adev->dev, "failed to update device file %s, ret = %d\n",
-			name, ret);
-		return ret;
-	}
-
-	if (attr_states == ATTR_STATE_UNSUPPORTED)
+	switch (amdgpu_virt_get_sriov_vf_mode(adev)) {
+	case SRIOV_VF_MODE_ONE_VF:
+		return ATTR_FLAG_ONEVF;
+	case SRIOV_VF_MODE_MULTI_VF:
 		return 0;
-
-	ret = device_create_file(adev->dev, dev_attr);
-	if (ret) {
-		dev_err(adev->dev, "failed to create device file %s, ret = %d\n",
-			name, ret);
+	case SRIOV_VF_MODE_BARE_METAL:
+	default:
+		return ATTR_FLAG_MASK_ALL;
 	}
-
-	attr_entry = kmalloc_obj(*attr_entry);
-	if (!attr_entry)
-		return -ENOMEM;
-
-	attr_entry->attr = attr;
-	INIT_LIST_HEAD(&attr_entry->entry);
-
-	list_add_tail(&attr_entry->entry, attr_list);
-
-	return ret;
 }
 
-static void amdgpu_device_attr_remove(struct amdgpu_device *adev, struct amdgpu_device_attr *attr)
+static umode_t amdgpu_pm_attr_is_visible(struct kobject *kobj,
+					 const struct attribute *attr, int n)
 {
-	struct device_attribute *dev_attr = &attr->dev_attr;
-
-	device_remove_file(adev->dev, dev_attr);
-}
-
-static void amdgpu_device_attr_remove_groups(struct amdgpu_device *adev,
-					     struct list_head *attr_list);
-
-static int amdgpu_device_attr_create_groups(struct amdgpu_device *adev,
-					    struct amdgpu_device_attr *attrs,
-					    uint32_t counts,
-					    uint32_t mask,
-					    struct list_head *attr_list)
-{
-	int ret = 0;
-	uint32_t i = 0;
+	enum amdgpu_device_attr_states states = ATTR_STATE_SUPPORTED;
+	const struct amdgpu_device_attr *pm_attr;
+	struct device *dev = kobj_to_dev(kobj);
+	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct amdgpu_device *adev = drm_to_adev(ddev);
+	umode_t mode = attr->mode;
+	uint32_t mask;
+	int ret;
 
-	for (i = 0; i < counts; i++) {
-		ret = amdgpu_device_attr_create(adev, &attrs[i], mask, attr_list);
-		if (ret)
-			goto failed;
-	}
+	mask = amdgpu_pm_attr_mask(adev);
+	pm_attr = container_of_const(attr, struct amdgpu_device_attr,
+				     dev_attr.attr);
 
-	return 0;
+	if (pm_attr->attr_update)
+		ret = pm_attr->attr_update(adev, pm_attr, mask, &mode, &states);
+	else
+		ret = default_attr_update(adev, pm_attr, mask, &mode, &states);
 
-failed:
-	amdgpu_device_attr_remove_groups(adev, attr_list);
+	if (ret || states == ATTR_STATE_UNSUPPORTED)
+		return 0;
 
-	return ret;
+	return mode;
 }
 
-static void amdgpu_device_attr_remove_groups(struct amdgpu_device *adev,
-					     struct list_head *attr_list)
-{
-	struct amdgpu_device_attr_entry *entry, *entry_tmp;
-
-	if (list_empty(attr_list))
-		return ;
-
-	list_for_each_entry_safe(entry, entry_tmp, attr_list, entry) {
-		amdgpu_device_attr_remove(adev, entry->attr);
-		list_del(&entry->entry);
-		kfree(entry);
-	}
-}
+static const struct attribute_group amdgpu_pm_attr_group = {
+	.attrs_const = amdgpu_pm_attrs,
+	.is_visible_const = amdgpu_pm_attr_is_visible,
+};
 
 static ssize_t amdgpu_hwmon_show_temp(struct device *dev,
 				      struct device_attribute *attr,
@@ -4791,15 +4774,12 @@ static void amdgpu_pm_npm_sysfs_init(struct amdgpu_device *adev)
 int amdgpu_pm_sysfs_init(struct amdgpu_device *adev)
 {
 	enum amdgpu_sriov_vf_mode mode;
-	uint32_t mask = 0;
 	uint32_t tmp;
 	int ret;
 
 	if (adev->pm.sysfs_initialized)
 		return 0;
 
-	INIT_LIST_HEAD(&adev->pm.pm_attr_list);
-
 	if (adev->pm.dpm_enabled == 0)
 		return 0;
 
@@ -4817,24 +4797,7 @@ int amdgpu_pm_sysfs_init(struct amdgpu_device *adev)
 		}
 	}
 
-	switch (mode) {
-	case SRIOV_VF_MODE_ONE_VF:
-		mask = ATTR_FLAG_ONEVF;
-		break;
-	case SRIOV_VF_MODE_MULTI_VF:
-		mask = 0;
-		break;
-	case SRIOV_VF_MODE_BARE_METAL:
-	default:
-		mask = ATTR_FLAG_MASK_ALL;
-		break;
-	}
-
-	ret = amdgpu_device_attr_create_groups(adev,
-					       amdgpu_device_attrs,
-					       ARRAY_SIZE(amdgpu_device_attrs),
-					       mask,
-					       &adev->pm.pm_attr_list);
+	ret = device_add_group(adev->dev, &amdgpu_pm_attr_group);
 	if (ret)
 		goto err_out0;
 
@@ -4875,7 +4838,7 @@ int amdgpu_pm_sysfs_init(struct amdgpu_device *adev)
 	return 0;
 
 err_out1:
-	amdgpu_device_attr_remove_groups(adev, &adev->pm.pm_attr_list);
+	device_remove_group(adev->dev, &amdgpu_pm_attr_group);
 err_out0:
 	if (adev->pm.int_hwmon_dev)
 		hwmon_device_unregister(adev->pm.int_hwmon_dev);
@@ -4890,7 +4853,7 @@ void amdgpu_pm_sysfs_fini(struct amdgpu_device *adev)
 	if (adev->pm.int_hwmon_dev)
 		hwmon_device_unregister(adev->pm.int_hwmon_dev);
 
-	amdgpu_device_attr_remove_groups(adev, &adev->pm.pm_attr_list);
+	device_remove_group(adev->dev, &amdgpu_pm_attr_group);
 }
 
 /*
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
index 8ae3fcc016f8..89dfadee4b98 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
@@ -367,7 +367,6 @@ struct amdgpu_pm {
 	struct amdgpu_smu_i2c_bus smu_i2c[MAX_SMU_I2C_BUSES];
 	struct i2c_adapter     *ras_eeprom_i2c_bus;
 	struct i2c_adapter     *fru_eeprom_i2c_bus;
-	struct list_head	pm_attr_list;
 
 	atomic_t		pwr_state[AMD_IP_BLOCK_TYPE_NUM];
 
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
index c12ced32f780..f9742abdfa50 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
@@ -43,66 +43,20 @@ enum amdgpu_device_attr_states {
 	ATTR_STATE_SUPPORTED,
 };
 
-enum amdgpu_device_attr_id {
-	device_attr_id__unknown = -1,
-	device_attr_id__power_dpm_state = 0,
-	device_attr_id__power_dpm_force_performance_level,
-	device_attr_id__pp_num_states,
-	device_attr_id__pp_cur_state,
-	device_attr_id__pp_force_state,
-	device_attr_id__pp_table,
-	device_attr_id__pp_dpm_sclk,
-	device_attr_id__pp_dpm_mclk,
-	device_attr_id__pp_dpm_socclk,
-	device_attr_id__pp_dpm_fclk,
-	device_attr_id__pp_dpm_vclk,
-	device_attr_id__pp_dpm_vclk1,
-	device_attr_id__pp_dpm_dclk,
-	device_attr_id__pp_dpm_dclk1,
-	device_attr_id__pp_dpm_dcefclk,
-	device_attr_id__pp_dpm_pcie,
-	device_attr_id__pp_sclk_od,
-	device_attr_id__pp_mclk_od,
-	device_attr_id__pp_power_profile_mode,
-	device_attr_id__pp_od_clk_voltage,
-	device_attr_id__gpu_busy_percent,
-	device_attr_id__mem_busy_percent,
-	device_attr_id__vcn_busy_percent,
-	device_attr_id__pcie_bw,
-	device_attr_id__pp_features,
-	device_attr_id__unique_id,
-	device_attr_id__thermal_throttling_logging,
-	device_attr_id__apu_thermal_cap,
-	device_attr_id__gpu_metrics,
-	device_attr_id__smartshift_apu_power,
-	device_attr_id__smartshift_dgpu_power,
-	device_attr_id__smartshift_bias,
-	device_attr_id__pm_metrics,
-	device_attr_id__count,
-};
-
 struct amdgpu_device_attr {
 	struct device_attribute dev_attr;
-	enum amdgpu_device_attr_id attr_id;
 	enum amdgpu_device_attr_flags flags;
-	int (*attr_update)(struct amdgpu_device *adev, struct amdgpu_device_attr *attr,
-			   uint32_t mask, enum amdgpu_device_attr_states *states);
-
+	int (*attr_update)(struct amdgpu_device *adev,
+			   const struct amdgpu_device_attr *attr,
+			   uint32_t mask, umode_t *mode,
+			   enum amdgpu_device_attr_states *states);
 };
 
-struct amdgpu_device_attr_entry {
-	struct list_head entry;
-	struct amdgpu_device_attr *attr;
-};
-
-#define to_amdgpu_device_attr(_dev_attr) \
-	container_of(_dev_attr, struct amdgpu_device_attr, dev_attr)
-
 #define __AMDGPU_DEVICE_ATTR(_name, _mode, _show, _store, _flags, ...)	\
-	{ .dev_attr = __ATTR(_name, _mode, _show, _store),		\
-	  .attr_id = device_attr_id__##_name,				\
-	  .flags = _flags,						\
-	  ##__VA_ARGS__, }
+	static const struct amdgpu_device_attr pm_attr_##_name = {	\
+		.dev_attr = __ATTR(_name, _mode, _show, _store),	\
+		.flags = _flags,					\
+		##__VA_ARGS__, }
 
 #define AMDGPU_DEVICE_ATTR(_name, _mode, _flags, ...)			\
 	__AMDGPU_DEVICE_ATTR(_name, _mode,				\
@@ -118,6 +72,8 @@ struct amdgpu_device_attr_entry {
 			     amdgpu_get_##_name, NULL,			\
 			     _flags, ##__VA_ARGS__)
 
+#define AMDGPU_DEVICE_ATTR_PTR(_name)	(&pm_attr_##_name.dev_attr.attr)
+
 int amdgpu_pm_sysfs_init(struct amdgpu_device *adev);
 int amdgpu_pm_virt_sysfs_init(struct amdgpu_device *adev);
 void amdgpu_pm_sysfs_fini(struct amdgpu_device *adev);
-- 
2.49.0

