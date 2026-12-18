Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B439A606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LhvEOChX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 403BF10F190;
	Fri, 18 Dec 2026 05:16:37 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013056.outbound.protection.outlook.com
 [40.93.201.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABAA010E496
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:16:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kxiVAAhbzgupPSnME+cVN7OPEN1Y4SbTlIa29wtNdrZ03qo6KAsbCwN1T2jvF2HWmX5poomi4Wl4AX+YuJBApJnJDaYa9MXXRzq2ffue1KP+pLuTsPSfKPmq7/p2SCOS8E4ldVcJlKLTTUajC3UZZyTz6PrDLCW7f2WvfliAg+dh3wpZx5YPhc7RwNxTQ5YT04/cLTHCTvbU7tP8sV85GF3NYAf6AhhOIER9F3z7n/FYCwgGqCCHBz9WXbxVYPz8+couk0T9H99lO5CiqGKcrFz3FZnr9j7HXP+0D4qM4F1JZvR6MS6wAkCr9d7Ij38kJ5anGI6JU7/IcvXbZmxB7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oVBSEJLlRTxrgAHyc0KzeXtBcy1OaaIlM42nLL8j8lw=;
 b=Txozz1yLObFUQnhudWXEutvnX4F2pdmXU3+ThZu55H1ibjgObG95ZEfwIwE6urz4NlW9T0ugIXQ2Y5IC2C3fY9dt2BMcGzo/v+OQwHXn4wEpYTw8TYyLEmLabiHYNZJ+T7/UX/y7XVjGG1p/12Wfaezo0mvsowEfie7QNUMQvayNhVgoYGckvN7GbaFQgiJhFFQUNDTcG96T/ZZ66P0rTljLuDtvvHSE7+kEontrKOGBCfK4v2ppOBBnRlOGZh0PiVyu9TP4ngAPMKjmfT8yWtv0JnKPC3HAw8J6nrWFfL+j4Jwd937+H4ACrnw1fyE8vWXfLXjPrZKneK5Q9ZBe/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oVBSEJLlRTxrgAHyc0KzeXtBcy1OaaIlM42nLL8j8lw=;
 b=LhvEOChXuA0yLAeOXe0tXwp2M+WHuadJ/9UdXV3l9s5gO8CQHK65EYfwmkUE92KoW1bWR3tu2vKEEVIjQMdyRMgZn1Sh4X9C0dWDkuFz595miL5v97KD62CH1vU3uA+/Bw1Rn49fZKSyJn6Aw8vJQt29SfAvkVkBPUUK1hR07FQ=
Received: from BN9PR03CA0069.namprd03.prod.outlook.com (2603:10b6:408:fc::14)
 by IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:16:23 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:fc:cafe::88) by BN9PR03CA0069.outlook.office365.com
 (2603:10b6:408:fc::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:16:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 05:16:23 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 23:16:22 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v15 1/9] drm/amd/pm: add NVE slice power control
Date: Fri, 18 Dec 2026 00:16:01 -0500
Message-ID: <20261218051609.2976483-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218051609.2976483-1-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|IA0PR12MB8374:EE_
X-MS-Office365-Filtering-Correlation-Id: 0471ac5b-17f1-49da-de89-08df5cc60f10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: MbBdr/zjIoAN6ddEXNHdBSD/LjlC0UyDEujKoKoY7kOYf1YmrBRFczHBOwmWMoUnxIobPbPylgsefvn/KX7PxhwJIApiDg4MyLoeoh7ZseMRbp4hqMzVvoTtWRpJI1c9s+Sdc2Ixews9XuI5Ksk6/zD+0mMV2jAf87ZztEggc2QDhbVrF/4hV/G5WZfRCMKjsakqmmiETZKzl5+ME8Y0ScGPsc+ZuaZbzMttOfnmmgmXv5Bc0ntb491mCZrPGmJrgFY8Omv6qc/bbHIa9iPZ4EL/hUTTN7J9vwnHs+00/fQbZ6OVYq0GvWQwuMihCF8734U+gQqxRRlpyxeF6emNizprIKW/ZNAXY+gUNQy66eOJ0tuf0ipRTOKCbVQlYdRg1rqdnyV6+U4oWc1vugumHZ8jqD6NfkonsuCcMQgWCEwdlAUJfasXYrvafweK8U9sebXz9meYXkbmbJOv3ndpSMrMUSd7L24m2TQzz94zDgT15C53olQsLbLmi7ihMtUIaGyCt3eh0NZY4leA79D3om1kFwn63R7cCznp5ACVILY9Mx1uVhx87tllPbg/OADgJv2Paka9+K9sgR3J/hLBXL4RtdIOw+hofbeCLkxX9rok8lE0xWFVrVLWpW7j7CA94yVid8ph4zVHs7KtdUblBZkVr7oX5IpbPsgOULJKnASJxBEHwRrOleS1RIA8zmOVLcMEbl1ZKV0soADfV0RLZQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DIABPRaLplmoyhFH1QfSJplRoVKqze2vOXUBWBVlCgUj+0rYna2r9VT+kjfPlIsTpmTa2tVoMTZkH2nmzst8ccIIPeaaBHeOyl78AL+5viuXef8tgi+4Pnkkq+wmpuF4pdV5SFnnt/DYQv6QJ8lJksled2e5wlguOSW9RuMflSySCYKlJI0oxKc9p2U19oQxO769AQcHrTZtlXkLymA5JXLNHoo3oejLrN6E9eyRJ4z6OCDIC4yzk8ZgtsLEeT0ddATizGlYetEkVKfk3fXjjKxDNYNYowAZsi8A8nJaCRu4jGjlpItZLCSH8xcicPDZeNNRPCISBZkYonuwu3yOLDtcLGeiP2pyO+T0vihDugADic/4Xn44kiomDq18ku9MspM2jCzzdZ2I7xg/ZFtjJZTYZWxsYLOo0/AS/peerD37MGrSPsp/bJCR0xeBieWj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:16:23.5512 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0471ac5b-17f1-49da-de89-08df5cc60f10
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8374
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
ENC, DEC) on and off, and pp_dpm_nveclk1..3 to select their clock levels.
Each SMU maps the logical slices to its own PMFW clocks.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v14:
- from Pratik's review: positive check for the NVE clock files; no
  slice mask clear in hw_init, sw_init and resume clear it;
  dpm_enabled is cleared outside the NVE slice mutex again, as
  before v13, and the two checks under the mutex are dropped; no
  mutex for the clock level read; the helpers that need the mutex
  say so, and smu_nve_apply_soft_freq() asserts it
v13:
- clear dpm_enabled under the NVE slice mutex in suspend and
  hw_fini, and check it again under the mutex before a clock level
  write or a limit reset, so no NVE clock message reaches the SMU
  after its teardown starts
v12:
- a slice whose PMFW clock table has a 0 MHz level gets no clock
  levels, and a slice with no levels gets no soft limit, so no
  0 MHz soft limit reaches PMFW
v11:
- protect the NVE slice state with its own mutex: a GPU reset changes
  it without pm.mutex
- hw_fini and suspend turn off the slices that are still on, with no
  undo; not on S0ix, where the NVE block keeps its slices
- a failed clock level write restores the limits from before the write,
  and warns when that also fails
- refuse a 0 MHz level
- drop the user limit, with one warning, when it fails at turn-on
- warn when the unclamp fails at the exit from manual mode
- no NVE clock levels when PMFW has NVE DPM off, so writes fail
v3:
- turn the slices back on when a split turn-off fails halfway

 .../gpu/drm/amd/include/kgd_pp_interface.h    |   3 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c           |  15 ++
 drivers/gpu/drm/amd/pm/amdgpu_pm.c            |  58 +++++
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h       |  12 +
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h        |   3 +
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     | 236 +++++++++++++++++-
 drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h |  54 ++++
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |  12 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h  |  12 +
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |  95 +++++++
 10 files changed, 493 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/include/kgd_pp_interface.h b/drivers/gpu/drm/amd/include/kgd_pp_interface.h
index 75b2b52e21b4..df130c37166d 100644
--- a/drivers/gpu/drm/amd/include/kgd_pp_interface.h
+++ b/drivers/gpu/drm/amd/include/kgd_pp_interface.h
@@ -119,6 +119,9 @@ enum pp_clock_type {
 	PP_DCLK1,
 	PP_ISPICLK,
 	PP_ISPXCLK,
+	PP_NVECLK1,
+	PP_NVECLK2,
+	PP_NVECLK3,
 	OD_SCLK,
 	OD_MCLK,
 	OD_FCLK,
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
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 48c52ac0fc77..ac9416d04eb7 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -981,6 +981,7 @@ static ssize_t amdgpu_get_pp_features(struct device *dev,
  * pp_dpm_socclk and pp_dpm_dcefclk interfaces are only available for
  * Vega10 and later ASICs.
  * pp_dpm_fclk interface is only available for Vega20 and later ASICs.
+ * pp_dpm_nveclk1..3 are only available for ASICs with NVE DPM support.
  *
  * Reading back the files will show you the available power levels within
  * the power state and the clock information for those levels. If deep sleep is
@@ -1224,6 +1225,51 @@ static ssize_t amdgpu_set_pp_dpm_dclk1(struct device *dev,
 	return amdgpu_set_pp_dpm_clock(dev, PP_DCLK1, buf, count);
 }
 
+static ssize_t amdgpu_get_pp_dpm_nveclk1(struct device *dev,
+		struct device_attribute *attr,
+		char *buf)
+{
+	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK1, buf);
+}
+
+static ssize_t amdgpu_set_pp_dpm_nveclk1(struct device *dev,
+		struct device_attribute *attr,
+		const char *buf,
+		size_t count)
+{
+	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK1, buf, count);
+}
+
+static ssize_t amdgpu_get_pp_dpm_nveclk2(struct device *dev,
+		struct device_attribute *attr,
+		char *buf)
+{
+	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK2, buf);
+}
+
+static ssize_t amdgpu_set_pp_dpm_nveclk2(struct device *dev,
+		struct device_attribute *attr,
+		const char *buf,
+		size_t count)
+{
+	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK2, buf, count);
+}
+
+static ssize_t amdgpu_get_pp_dpm_nveclk3(struct device *dev,
+		struct device_attribute *attr,
+		char *buf)
+{
+	return amdgpu_get_pp_dpm_clock(dev, PP_NVECLK3, buf);
+}
+
+static ssize_t amdgpu_set_pp_dpm_nveclk3(struct device *dev,
+		struct device_attribute *attr,
+		const char *buf,
+		size_t count)
+{
+	return amdgpu_set_pp_dpm_clock(dev, PP_NVECLK3, buf, count);
+}
+
 static ssize_t amdgpu_get_pp_dpm_dcefclk(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
@@ -2058,6 +2104,12 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev, struct amd
 		       gc_ver == IP_VERSION(11, 0, 3) ||
 		       gc_ver == IP_VERSION(11, 5, 1)) && adev->vcn.num_vcn_inst >= 2))
 			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_dpm_nveclk1) ||
+		   DEVICE_ATTR_IS(pp_dpm_nveclk2) ||
+		   DEVICE_ATTR_IS(pp_dpm_nveclk3)) {
+		if (!(mp1_ver == IP_VERSION(15, 0, 3) ||
+		      mp1_ver == IP_VERSION(15, 0, 5)))
+			*states = ATTR_STATE_UNSUPPORTED;
 	} else if (DEVICE_ATTR_IS(pp_dpm_pcie)) {
 		if (amdgpu_is_multi_aid(adev))
 			*states = ATTR_STATE_UNSUPPORTED;
@@ -2625,6 +2677,12 @@ static struct amdgpu_device_attr amdgpu_device_attrs[] = {
 			      .attr_update = pp_dpm_clk_default_attr_update),
 	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
 			      .attr_update = pp_dpm_clk_default_attr_update),
+	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk1,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+			      .attr_update = pp_dpm_clk_default_attr_update),
+	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk2,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+			      .attr_update = pp_dpm_clk_default_attr_update),
+	AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk3,			ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+			      .attr_update = pp_dpm_clk_default_attr_update),
 	AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
 			      .attr_update = pp_dpm_dcefclk_attr_update),
 	AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
index 8ae3fcc016f8..145b57bbe909 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
@@ -294,6 +294,17 @@ enum ip_power_state {
 #define SMU_DEBUG_HALT_ON_ERROR		BIT(0)
 #define SMU_DEBUG_POOL_USE_VRAM		BIT(1)
 
+/* Logical NVE slices; each ASIC maps them to PMFW clocks in smu_nve_slices.slot[]. */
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
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
index c12ced32f780..1fdb60ac91b1 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
@@ -59,6 +59,9 @@ enum amdgpu_device_attr_id {
 	device_attr_id__pp_dpm_vclk1,
 	device_attr_id__pp_dpm_dclk,
 	device_attr_id__pp_dpm_dclk1,
+	device_attr_id__pp_dpm_nveclk1,
+	device_attr_id__pp_dpm_nveclk2,
+	device_attr_id__pp_dpm_nveclk3,
 	device_attr_id__pp_dpm_dcefclk,
 	device_attr_id__pp_dpm_pcie,
 	device_attr_id__pp_sclk_od,
diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
index e679b95a3bf3..1c91bfabf161 100644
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
@@ -1503,6 +1505,9 @@ static int smu_sw_init(struct amdgpu_ip_block *ip_block)
 	if (!smu->ppt_funcs->get_fan_control_mode)
 		smu->adev->pm.no_fan = true;
 
+	memset(&smu->nve_slices, 0, sizeof(smu->nve_slices));
+	mutex_init(&smu->nve_slices.lock);
+
 	smu_set_power_dep(smu, true);
 
 	return 0;
@@ -1514,6 +1519,8 @@ static int smu_sw_fini(struct amdgpu_ip_block *ip_block)
 	struct smu_context *smu = adev->powerplay.pp_handle;
 	int ret;
 
+	mutex_destroy(&smu->nve_slices.lock);
+
 	ret = smu_smc_table_sw_fini(smu);
 	if (ret) {
 		dev_err(adev->dev, "Failed to sw fini smc table!\n");
@@ -2229,6 +2236,7 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 	struct smu_context *smu = adev->powerplay.pp_handle;
+	struct smu_nve_slices *nve = &smu->nve_slices;
 	int i, ret;
 
 	if (amdgpu_sriov_multi_vf_mode(adev))
@@ -2245,6 +2253,14 @@ static int smu_hw_fini(struct amdgpu_ip_block *ip_block)
 	if (!smu->pm_enabled)
 		return 0;
 
+	scoped_guard(mutex, &nve->lock) {
+		if (nve->on) {
+			dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
+				 nve->on);
+			smu_set_nve_slices_internal(smu, nve->on, false, false);
+		}
+	}
+
 	adev->pm.dpm_enabled = false;
 
 	ret = smu_smc_hw_cleanup(smu);
@@ -2295,6 +2311,7 @@ static int smu_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 	struct smu_context *smu = adev->powerplay.pp_handle;
+	struct smu_nve_slices *nve = &smu->nve_slices;
 	int ret;
 	uint64_t count;
 
@@ -2304,6 +2321,17 @@ static int smu_suspend(struct amdgpu_ip_block *ip_block)
 	if (!smu->pm_enabled)
 		return 0;
 
+	scoped_guard(mutex, &nve->lock) {
+		if (nve->on) {
+			dev_warn(adev->dev, "NVE slices 0x%x on at suspend\n",
+				 nve->on);
+			/* Not on S0ix: the NVE block keeps its slice mask over S0ix. */
+			if (!adev->in_s0ix)
+				smu_set_nve_slices_internal(smu, nve->on,
+							    false, false);
+		}
+	}
+
 	adev->pm.dpm_enabled = false;
 
 	ret = smu_smc_hw_cleanup(smu);
@@ -2342,6 +2370,11 @@ static int smu_resume(struct amdgpu_ip_block *ip_block)
 
 	dev_info(adev->dev, "SMU is resuming...\n");
 
+	if (!adev->in_s0ix) {
+		scoped_guard(mutex, &smu->nve_slices.lock)
+			smu->nve_slices.on = 0;
+	}
+
 	ret = smu_start_smc_engine(smu);
 	if (ret) {
 		dev_err(adev->dev, "SMC engine is not correctly up!\n");
@@ -2660,6 +2693,110 @@ static enum amd_dpm_forced_level smu_get_performance_level(void *handle)
 	return smu_dpm_ctx->dpm_level;
 }
 
+/* PMFW rejects a max below the current min. Caller holds nve_slices.lock. */
+static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
+				 uint32_t min_mhz, uint32_t max_mhz)
+{
+	const struct pptable_funcs *funcs = smu->ppt_funcs;
+	uint32_t lowest;
+	int ret;
+
+	lockdep_assert_held(&smu->nve_slices.lock);
+
+	lowest = smu->nve_slices.table[slice].dpm_levels[0].value;
+	ret = funcs->set_nve_soft_min(smu, slice, lowest);
+	if (ret)
+		return ret;
+
+	ret = funcs->set_nve_soft_max(smu, slice, max_mhz);
+	if (ret || min_mhz == lowest)
+		return ret;
+
+	return funcs->set_nve_soft_min(smu, slice, min_mhz);
+}
+
+/*
+ * Send the cached limits of @slice, or its full range when it has none.
+ * Caller holds nve_slices.lock.
+ */
+static int smu_nve_apply_soft_freq(struct smu_context *smu, int slice)
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	struct smu_dpm_table *table = &nve->table[slice];
+
+	lockdep_assert_held(&nve->lock);
+
+	if (!table->count)
+		return 0;
+	if (nve->soft_max_mhz[slice])
+		return smu_nve_set_soft_freq(smu, slice, nve->soft_min_mhz[slice],
+					     nve->soft_max_mhz[slice]);
+
+	return smu_nve_set_soft_freq(smu, slice, table->dpm_levels[0].value,
+				     table->dpm_levels[table->count - 1].value);
+}
+
+static int smu_nve_force_clk_levels(struct smu_context *smu,
+				    enum smu_clk_type clk_type, uint32_t mask)
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	struct smu_dpm_table *dpm_table;
+	uint32_t min_level = mask ? (ffs(mask) - 1) : 0;
+	uint32_t max_level = mask ? (fls(mask) - 1) : 0;
+	uint32_t min_mhz, max_mhz;
+	int slice, ret;
+
+	if (!smu->ppt_funcs || !smu->ppt_funcs->set_nve_soft_min ||
+	    !smu->ppt_funcs->set_nve_soft_max)
+		return -EOPNOTSUPP;
+
+	guard(mutex)(&nve->lock);
+	slice = smu_nve_clk_to_slice(nve, clk_type);
+	if (slice < 0)
+		return -EINVAL;
+	dpm_table = &nve->table[slice];
+	if (!dpm_table->count)
+		return -EOPNOTSUPP;
+	if (max_level >= dpm_table->count)
+		return -EINVAL;
+
+	min_mhz = dpm_table->dpm_levels[min_level].value;
+	max_mhz = dpm_table->dpm_levels[max_level].value;
+
+	if (nve->on & BIT(slice)) {
+		ret = smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz);
+		if (ret) {
+			/* Back to the limits from before this write. */
+			if (smu_nve_apply_soft_freq(smu, slice))
+				dev_warn(smu->adev->dev,
+					 "NVE slice %d: clock limits not restored\n", slice);
+			return ret;
+		}
+	}
+
+	nve->soft_min_mhz[slice] = min_mhz;
+	nve->soft_max_mhz[slice] = max_mhz;
+
+	return 0;
+}
+
+static void smu_reset_nve_clk_limits(struct smu_context *smu)
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	int i;
+
+	guard(mutex)(&nve->lock);
+	for (i = 0; i < SMU_NVE_NUM_SLICES; i++) {
+		if (!nve->soft_max_mhz[i])
+			continue;
+		nve->soft_min_mhz[i] = 0;
+		nve->soft_max_mhz[i] = 0;
+		if ((nve->on & BIT(i)) && smu_nve_apply_soft_freq(smu, i))
+			dev_warn(smu->adev->dev,
+				 "NVE slice %d: user clock limit not cleared\n", i);
+	}
+}
+
 static int smu_force_performance_level(void *handle,
 				       enum amd_dpm_forced_level level)
 {
@@ -2684,6 +2821,7 @@ static int smu_force_performance_level(void *handle,
 	if (!ret && smu_dpm_ctx->dpm_level != AMD_DPM_FORCED_LEVEL_MANUAL) {
 		memset(smu->user_dpm_profile.clk_mask, 0, sizeof(smu->user_dpm_profile.clk_mask));
 		smu->user_dpm_profile.clk_dependency = 0;
+		smu_reset_nve_clk_limits(smu);
 	}
 
 	return ret;
@@ -2744,12 +2882,16 @@ static int smu_force_smuclk_levels(struct smu_context *smu,
 		return -EINVAL;
 	}
 
-	if (smu->ppt_funcs && smu->ppt_funcs->force_clk_levels) {
+	if (clk_type >= SMU_NVECLK1 && clk_type <= SMU_NVECLK3)
+		ret = smu_nve_force_clk_levels(smu, clk_type, mask);
+	else if (smu->ppt_funcs && smu->ppt_funcs->force_clk_levels)
 		ret = smu->ppt_funcs->force_clk_levels(smu, clk_type, mask);
-		if (!ret && !(smu->user_dpm_profile.flags & SMU_DPM_USER_PROFILE_RESTORE)) {
-			smu->user_dpm_profile.clk_mask[clk_type] = mask;
-			smu_set_user_clk_dependencies(smu, clk_type);
-		}
+	else
+		return 0;
+
+	if (!ret && !(smu->user_dpm_profile.flags & SMU_DPM_USER_PROFILE_RESTORE)) {
+		smu->user_dpm_profile.clk_mask[clk_type] = mask;
+		smu_set_user_clk_dependencies(smu, clk_type);
 	}
 
 	return ret;
@@ -2783,6 +2925,12 @@ static int smu_force_ppclk_levels(void *handle,
 		clk_type = SMU_DCLK; break;
 	case PP_DCLK1:
 		clk_type = SMU_DCLK1; break;
+	case PP_NVECLK1:
+		clk_type = SMU_NVECLK1; break;
+	case PP_NVECLK2:
+		clk_type = SMU_NVECLK2; break;
+	case PP_NVECLK3:
+		clk_type = SMU_NVECLK3; break;
 	case OD_SCLK:
 		clk_type = SMU_OD_SCLK; break;
 	case OD_MCLK:
@@ -3187,6 +3335,15 @@ static enum smu_clk_type smu_convert_to_smuclk(enum pp_clock_type type)
 	case PP_ISPXCLK:
 		clk_type = SMU_ISPXCLK;
 		break;
+	case PP_NVECLK1:
+		clk_type = SMU_NVECLK1;
+		break;
+	case PP_NVECLK2:
+		clk_type = SMU_NVECLK2;
+		break;
+	case PP_NVECLK3:
+		clk_type = SMU_NVECLK3;
+		break;
 	case OD_SCLK:
 		clk_type = SMU_OD_SCLK; break;
 	case OD_MCLK:
@@ -4356,3 +4513,72 @@ int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask)
 
 	return 0;
 }
+
+/* Caller holds nve_slices.lock. */
+static int smu_set_nve_slices_internal(struct smu_context *smu, uint32_t mask,
+				       bool on, bool undo)
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	uint32_t mhz[SMU_NVE_NUM_SLICES] = {};
+	uint32_t send, next;
+	int i, ret;
+
+	lockdep_assert_held(&nve->lock);
+
+	if (!smu->pm_enabled || !smu->adev->pm.dpm_enabled ||
+	    !smu->ppt_funcs || !smu->ppt_funcs->dpm_set_nve_slices ||
+	    !memchr_inv(nve->start_mhz, 0, sizeof(nve->start_mhz)))
+		return -EOPNOTSUPP;
+	if (!mask || (mask & ~AMD_NVE_SLICE_ALL))
+		return -EINVAL;
+
+	send = on ? mask & ~nve->on : mask & nve->on;
+	if (!send)
+		return 0;
+
+	for (i = 0; on && i < SMU_NVE_NUM_SLICES; i++) {
+		if (!(send & BIT(i)))
+			continue;
+		if (!nve->start_mhz[i])
+			return -EINVAL;
+		mhz[i] = nve->start_mhz[i];
+	}
+
+	ret = smu->ppt_funcs->dpm_set_nve_slices(smu, send, on, mhz);
+	if (ret) {
+		dev_err(smu->adev->dev, "NVE slices %s 0x%x failed\n",
+			on ? "on" : "off", send);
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
+	/* PMFW resets the slice clocks at turn-on. */
+	for (i = 0; on && i < SMU_NVE_NUM_SLICES; i++) {
+		if (!(send & BIT(i)) || !nve->soft_max_mhz[i])
+			continue;
+		if (smu_nve_apply_soft_freq(smu, i)) {
+			dev_warn(smu->adev->dev,
+				 "NVE slice %d: user clock limit dropped\n", i);
+			nve->soft_min_mhz[i] = 0;
+			nve->soft_max_mhz[i] = 0;
+			smu->user_dpm_profile.clk_mask[SMU_NVECLK1 + nve->slot[i]] = 0;
+			smu_nve_apply_soft_freq(smu, i);
+		}
+	}
+
+	return 0;
+}
+
+int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on)
+{
+	guard(mutex)(&smu->nve_slices.lock);
+	return smu_set_nve_slices_internal(smu, mask, on, true);
+}
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
index 4e6dc9d41256..f2cdedcbf925 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/amdgpu_smu.h
@@ -489,6 +489,41 @@ struct smu_power_gate {
 	atomic_t umsch_mm_gated;
 };
 
+#define SMU_NVE_NUM_SLICES	3
+
+struct smu_nve_slices {
+	struct mutex lock;	/* protects the members below */
+	uint32_t on;
+	uint8_t slot[SMU_NVE_NUM_SLICES];	/* logical slice -> PMFW clock index */
+	uint32_t start_mhz[SMU_NVE_NUM_SLICES];
+	struct smu_dpm_table table[SMU_NVE_NUM_SLICES];
+	uint32_t soft_min_mhz[SMU_NVE_NUM_SLICES];	/* 0 = no limit */
+	uint32_t soft_max_mhz[SMU_NVE_NUM_SLICES];	/* 0 = no limit */
+};
+
+static inline int smu_nve_clk_to_slice(const struct smu_nve_slices *nve,
+				       enum smu_clk_type clk_type)
+{
+	int i;
+
+	if (clk_type < SMU_NVECLK1 || clk_type >= SMU_NVECLK1 + SMU_NVE_NUM_SLICES)
+		return -EINVAL;
+
+	for (i = 0; i < SMU_NVE_NUM_SLICES; i++)
+		if (nve->slot[i] == clk_type - SMU_NVECLK1)
+			return i;
+
+	return -EINVAL;
+}
+
+static inline struct smu_dpm_table *smu_nve_clk_table(struct smu_nve_slices *nve,
+						      enum smu_clk_type clk_type)
+{
+	int slice = smu_nve_clk_to_slice(nve, clk_type);
+
+	return slice < 0 ? NULL : &nve->table[slice];
+}
+
 struct smu_power_context {
 	void *power_context;
 	struct smu_power_gate power_gate;
@@ -728,6 +763,7 @@ struct smu_context {
 	struct smu_table_context	smu_table;
 	struct smu_dpm_context		smu_dpm;
 	struct smu_power_context	smu_power;
+	struct smu_nve_slices		nve_slices;
 	struct smu_temp_context		smu_temp;
 	struct smu_feature		smu_feature;
 	struct amd_pp_display_configuration  *display_config;
@@ -1593,6 +1629,23 @@ struct pptable_funcs {
 	 */
 	int (*dpm_set_umsch_mm_enable)(struct smu_context *smu, bool enable);
 
+	/**
+	 * @dpm_set_nve_slices: Turn NVE slices on/off. A split turn-off must
+	 *                      clear nve_slices.on for each part it turned off.
+	 */
+	int (*dpm_set_nve_slices)(struct smu_context *smu, uint32_t mask, bool on,
+				  const uint32_t *mhz);
+
+	/**
+	 * @set_nve_soft_min: Set the soft min clock of an NVE slice.
+	 */
+	int (*set_nve_soft_min)(struct smu_context *smu, int slice, uint32_t mhz);
+
+	/**
+	 * @set_nve_soft_max: Set the soft max clock of an NVE slice.
+	 */
+	int (*set_nve_soft_max)(struct smu_context *smu, int slice, uint32_t mhz);
+
 	/**
 	 * @set_mall_enable: Init MALL power gating control.
 	 */
@@ -2008,6 +2061,7 @@ int smu_reset_sdma(struct smu_context *smu, uint32_t inst_mask);
 bool smu_reset_sdma_is_supported(struct smu_context *smu);
 int smu_reset_vcn(struct smu_context *smu, uint32_t inst_mask);
 bool smu_reset_vcn_is_supported(struct smu_context *smu);
+int smu_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on);
 int smu_set_pm_policy(struct smu_context *smu, enum pp_pm_policy p_type,
 		      int level);
 ssize_t smu_get_pm_policy_info(struct smu_context *smu,
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
index 31b4ef025351..9e3edd8c5862 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
@@ -307,7 +307,11 @@
 	__SMU_DUMMY_MAP(SetSoftMinGl2clk), \
 	__SMU_DUMMY_MAP(GetSystemMetricsVersion), \
 	__SMU_DUMMY_MAP(SetNpmLimit), \
-	__SMU_DUMMY_MAP(PrepareNodeForUnload),
+	__SMU_DUMMY_MAP(PrepareNodeForUnload), \
+	__SMU_DUMMY_MAP(TurnOnNve), \
+	__SMU_DUMMY_MAP(TurnOffNve), \
+	__SMU_DUMMY_MAP(SetSoftMinNve), \
+	__SMU_DUMMY_MAP(SetSoftMaxNve),
 
 #undef __SMU_DUMMY_MAP
 #define __SMU_DUMMY_MAP(type)	SMU_MSG_##type
@@ -336,6 +340,9 @@ enum smu_clk_type {
 	SMU_LCLK,
 	SMU_ISPICLK,
 	SMU_ISPXCLK,
+	SMU_NVECLK1,
+	SMU_NVECLK2,
+	SMU_NVECLK3,
 	SMU_OD_CCLK,
 	SMU_OD_SCLK,
 	SMU_OD_MCLK,
@@ -497,7 +504,8 @@ enum smu_clk_type {
        __SMU_DUMMY_MAP(DS_DXIOCLK),				\
        __SMU_DUMMY_MAP(DS_GL2CLK),				\
        __SMU_DUMMY_MAP(DPM_GL2CLK),				\
-       __SMU_DUMMY_MAP(HROM_EN),
+       __SMU_DUMMY_MAP(HROM_EN),				\
+       __SMU_DUMMY_MAP(DPM_NVE),
 
 #undef __SMU_DUMMY_MAP
 #define __SMU_DUMMY_MAP(feature)	SMU_FEATURE_##feature##_BIT
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
index f443000ba657..6711aec50f76 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
@@ -216,5 +216,17 @@ int smu_v15_0_enable_thermal_alert(struct smu_context *smu);
 
 int smu_v15_0_disable_thermal_alert(struct smu_context *smu);
 
+void smu_v15_0_init_nve_slices(struct smu_context *smu,
+			       const uint32_t * const clk[SMU_NVE_NUM_SLICES],
+			       const uint8_t lvl[SMU_NVE_NUM_SLICES],
+			       uint8_t max_lvl,
+			       const uint8_t slot[SMU_NVE_NUM_SLICES]);
+
+int smu_v15_0_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on,
+			     const uint32_t *mhz);
+
+int smu_v15_0_set_nve_soft_min(struct smu_context *smu, int slice, uint32_t mhz);
+int smu_v15_0_set_nve_soft_max(struct smu_context *smu, int slice, uint32_t mhz);
+
 #endif
 #endif
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
index e7a74b732639..6b1bff539f11 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
@@ -1508,3 +1508,98 @@ int smu_v15_0_disable_thermal_alert(struct smu_context *smu)
 
 	return amdgpu_irq_put(smu->adev, &smu->irq_source, 0);
 }
+
+/* @clk and @lvl are in PMFW clock order. */
+void smu_v15_0_init_nve_slices(struct smu_context *smu,
+			       const uint32_t * const clk[SMU_NVE_NUM_SLICES],
+			       const uint8_t lvl[SMU_NVE_NUM_SLICES],
+			       uint8_t max_lvl,
+			       const uint8_t slot[SMU_NVE_NUM_SLICES])
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	bool nve_dpm = smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT);
+	int i, j;
+
+	guard(mutex)(&nve->lock);
+	for (i = 0; i < SMU_NVE_NUM_SLICES; i++) {
+		struct smu_dpm_table *table = &nve->table[i];
+		uint8_t s = slot[i];
+
+		nve->slot[i] = s;
+		nve->start_mhz[i] = 0;
+		memset(table, 0, sizeof(*table));
+		if (!lvl[s] || lvl[s] > max_lvl || lvl[s] > SMU_MAX_DPM_LEVELS)
+			continue;
+
+		nve->start_mhz[i] = clk[s][lvl[s] - 1];
+		if (!nve_dpm)
+			continue;
+		table->clk_type = SMU_NVECLK1 + s;
+		table->count = lvl[s];
+		for (j = 0; j < lvl[s]; j++) {
+			/* A 0 MHz level would reach PMFW as a soft limit. */
+			if (!clk[s][j]) {
+				memset(table, 0, sizeof(*table));
+				break;
+			}
+			table->dpm_levels[j].value = clk[s][j];
+			table->dpm_levels[j].enabled = true;
+		}
+	}
+}
+
+int smu_v15_0_set_nve_soft_min(struct smu_context *smu, int slice, uint32_t mhz)
+{
+	uint32_t clk = smu->nve_slices.slot[slice];
+	int ret;
+
+	if (!smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT))
+		return -EOPNOTSUPP;
+
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMinNve,
+					      (clk << 16) | (mhz & 0xffff), NULL);
+	dev_dbg(smu->adev->dev, "NVE slice %d soft min %u MHz: %d\n", slice, mhz, ret);
+
+	return ret;
+}
+
+int smu_v15_0_set_nve_soft_max(struct smu_context *smu, int slice, uint32_t mhz)
+{
+	uint32_t clk = smu->nve_slices.slot[slice];
+	int ret;
+
+	if (!smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT))
+		return -EOPNOTSUPP;
+
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMaxNve,
+					      (clk << 16) | (mhz & 0xffff), NULL);
+	dev_dbg(smu->adev->dev, "NVE slice %d soft max %u MHz: %d\n", slice, mhz, ret);
+
+	return ret;
+}
+
+int smu_v15_0_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on,
+			     const uint32_t *mhz)
+{
+	struct smu_nve_slices *nve = &smu->nve_slices;
+	uint32_t pmfw_mask = 0, arg[SMU_NVE_NUM_SLICES] = {};
+	int i;
+
+	for (i = 0; i < SMU_NVE_NUM_SLICES; i++) {
+		if (mask & BIT(i))
+			pmfw_mask |= BIT(nve->slot[i]);
+		arg[nve->slot[i]] = mhz[i];
+	}
+
+	if (!on) {
+		dev_dbg(smu->adev->dev, "TurnOffNve slices 0x%x PMFW mask 0x%x\n",
+			mask, pmfw_mask);
+		return smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_TurnOffNve,
+						       pmfw_mask, NULL);
+	}
+
+	dev_dbg(smu->adev->dev, "TurnOnNve slices 0x%x PMFW clocks %u/%u/%u MHz\n",
+		mask, arg[0], arg[1], arg[2]);
+	return smu_cmn_send_smc_msg_with_params(smu, SMU_MSG_TurnOnNve, arg,
+						SMU_NVE_NUM_SLICES, NULL, 0);
+}
-- 
2.55.0.193.g27ea71069a

