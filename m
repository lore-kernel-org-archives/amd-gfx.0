Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C74606A32D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oBTOPchS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 980C010EAB5;
	Thu, 17 Dec 2026 09:14:20 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012038.outbound.protection.outlook.com
 [40.107.200.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C21E810EAB5
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:14:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eTkdnBnCsIvkVQxqNgdNxrwLt6u2qLzi6G4cmD7H5W7VY0F9YxnMQYAFexmO2fnMUGcu/2EgY4oEYaODW8LI7OlMloZbyOu7mNKZgDoslK+3KBjNPmW3hhcnFtdBU+snG1QxmmQVW2lBMBczkzXFroL2SkJYzQezVLD2bRcG2npjnP0hPc+ex5WmLlXa+6mXjPtfFeswo/BX+pHoNl060C501l/wl2rsxJka07/EyZshzGVQs9cibwQvVEGxFBQWjE6MzWIre1J2RfjEmqP1xbPXt8Df4C2UslhfN32iY6m1c+rx6rU2eBLUoyLvR+33ZAzn2qHhsUeUa/Qg85D+GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jta/UxfLvjJNOTNeCxksrnSgGnKPOU7d9Uy2EHWQUy4=;
 b=uoSGOJ3S+/lh2RNC2OtcLbznbV6q5vX2qdkjwIMkzR6V+/v5LbzBi8KK51AjXZWVdnCaHlphqLiwh05o4ul64DtaqV81AA4WVXLqlnYgmVkRBUWVOaaNhR2fVs5wU5pBLwoeTCXCfT2VNxzAWzpLCDzRELQz9PSgqVKA3SEuAYGHK06Xwb116drEkg/7L8+KHcW6tOKNXxeUAY8hDd9YfBXw99rWXYbyuIAWI1Jlb+9PKeFoY35AVi7uCvKwc/ybcyLRW4hh1ssoQi5f0FR4JdKwSNdoMtDlweEulZIWP7NPM20eBMb3VJNCqiW114aXAUzkz2T83kbflmw+7FHbXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jta/UxfLvjJNOTNeCxksrnSgGnKPOU7d9Uy2EHWQUy4=;
 b=oBTOPchSTNroZTSaZdZLCV+i+I4h01ifvBS6KuUhNs6coWxxUL1pAWn57NVfoBc1aSuSlL3fHYhkUp3lhjdSdmD5/a/aEureRmiNr7CHO8UimwAPi88kYqmAuTInsadWXHzRUKb0SUpi8xLSvqNKcPjaaJrBqzDELp84RjOEwD0=
Received: from BL1P221CA0016.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:2c5::29)
 by SA0PR12MB4447.namprd12.prod.outlook.com (2603:10b6:806:9b::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 09:14:08 +0000
Received: from BN2PEPF0000A891.namprd04.prod.outlook.com
 (2603:10b6:208:2c5:cafe::9) by BL1P221CA0016.outlook.office365.com
 (2603:10b6:208:2c5::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:14:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A891.mail.protection.outlook.com (10.167.248.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 09:14:08 +0000
Received: from mlse-blrlinux-ll.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 03:14:05 -0600
From: Lijo Lazar <lijo.lazar@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Alexander.Deucher@amd.com>,
 <Asad.Kamal@amd.com>, <kevinyang.wang@amd.com>
Subject: [PATCH v2 2/2] drm/amd/pm: Refine pm attribute update helpers
Date: Thu, 17 Dec 2026 14:42:46 +0530
Message-ID: <20261217091320.1860162-2-lijo.lazar@amd.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261217091320.1860162-1-lijo.lazar@amd.com>
References: <20261217091320.1860162-1-lijo.lazar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A891:EE_|SA0PR12MB4447:EE_
X-MS-Office365-Filtering-Correlation-Id: 08249373-1f76-48f2-2d19-08df5c1e1b3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261009221727099003|261009223027099003|261021123027099003|261009223327099003|261009220027099003|261009221227099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: IZEoAVF8w63a2XgOHfkdLEQ3PCp97OXoltXskAGoR+FmW+9dRHlSht+F5H6FQP0z/7B/OtOc+QnTNT+iN2jYd1Cp2hKipwPMky1SyzEhY3XsMOuyA7chiGgYr2U7mu9j1WnQ9g6R7gYu9qhzicM2zXGG3/U97SMHHkkMNHjmF+nJIDtosbQtl5TUu5Vuh0kL4v5tq0Bjr3OOvDfF4CHJkiqLH6rTDKp1QLdrEzzw+qPULk3S1hlTZIF4PFhs55CilHImHW7nigTZOGl4reoQ2aVm4YpE3FMYwy2iWCJACpmDvNCpg9NVxrjGsRMT/AfzNz4g3XjznLkw+n39dX8w/8wfaUNJDn0u6w/Rulz94OHW3bMCrAcqrq3Ub8eZHla8qUd4hwD+yKSC/1CSFIUHgtZeHD4nICCqd6tt9Dqd77sepOfs83ye+EWqPTxA896pKZ6jcJJtzkHRzZXXLLn/Zi153LC+hQXP4NosfkSlvWJfi56tZNU1DYyJzpXATaIk/GPQPzutI4ZcAWIfRZg8fX+IUuO0ioOalj56U1IZDPm6D3XqmjDsb6kaqNJGLSEpXbGQ1zZBlKCQmDbTT/kuDUms19/vwxtmur+6fpFBr15n+Dnhqt2HilB6bLHNI1zrZXMIE3aQ5XfaFLiu3+Oo4pz9h9RqRC/Lqtg8G2QWRTy3gX5+p5Ge6FZQrCdH7Bc6WRoBjZg1Y0+TSYy5WmlG8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261009221727099003)(261009223027099003)(261021123027099003)(261009223327099003)(261009220027099003)(261009221227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: okb3jkWbzPSO0GMPdK1eA/QfmqM5ZrL2fqa/23qt2XrBG0SrR5baLj8CvlNwUqA4iRGeLIH+mjEG0et0B8RWk6jnPkNePnJmSQyJsNObBfhWOxhWQFqtoh89MQic43my/17cTfBFLWPMmRBn26lSZd5G7KgcR1PGIJIe76/IZ8zMCWbvSMJsO9AA1TQBj8HQUH6IjCoD+3X4eXoqRjLrdPavS55v3hY11zLBeGeR2MgPdyg+h4TdnDoMX1fVlP0ZkDrL1txWSEWh93e0B2YVszvvKZwGIvGVMmGp3E4RPOPUW7OZzTfa6UvHXxpy9OtY91W/L8n5QvjboNZX/js6uFkXKFAdaVk/x1R/KsH80bYEycuwyoewLiZzPg9NueCMbAHmjwFfHtkZDkAhoze3Bv4R2qeaUr6LbbfaL6+98v2vykdynD76stzGFIKcuZPM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:14:08.5402 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08249373-1f76-48f2-2d19-08df5c1e1b3f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A891.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4447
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

The attr_update helpers always return 0 and only report the result
through the attribute state and mode. Make them return void and drop
the error handling from the is_visible callback.

Also, move the helpers below the pm attribute definitions so
that all of them are in one place, and add prototypes for the ones
referenced by the attribute definitions.

Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
---

v2: attr_update helpers don't need to return anything, make it void (Asad)

 drivers/gpu/drm/amd/pm/amdgpu_pm.c     | 439 +++++++++++++------------
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h |   8 +-
 2 files changed, 226 insertions(+), 221 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 54b3edbccfb2..9f8ff1edf02e 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -1732,17 +1732,6 @@ static ssize_t amdgpu_set_apu_thermal_cap(struct device *dev,
 	return count;
 }
 
-static int amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
-					 const struct amdgpu_device_attr *attr,
-					 uint32_t mask, umode_t *mode,
-					 enum amdgpu_device_attr_states *states)
-{
-	if (amdgpu_dpm_get_pm_metrics(adev, NULL, 0) == -EOPNOTSUPP)
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
 static ssize_t amdgpu_get_pm_metrics(struct device *dev,
 				     struct device_attribute *attr, char *buf)
 {
@@ -1910,93 +1899,27 @@ static ssize_t amdgpu_set_smartshift_bias(struct device *dev,
 	return count;
 }
 
-static int ss_power_attr_update(struct amdgpu_device *adev,
+static void ss_power_attr_update(struct amdgpu_device *adev,
+				 const struct amdgpu_device_attr *attr,
+				 uint32_t mask, umode_t *mode,
+				 enum amdgpu_device_attr_states *states);
+static void ss_bias_attr_update(struct amdgpu_device *adev,
 				const struct amdgpu_device_attr *attr,
 				uint32_t mask, umode_t *mode,
-				enum amdgpu_device_attr_states *states)
-{
-	if (!amdgpu_device_supports_smart_shift(adev))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
-static int ss_bias_attr_update(struct amdgpu_device *adev,
-			       const struct amdgpu_device_attr *attr,
-			       uint32_t mask, umode_t *mode,
-			       enum amdgpu_device_attr_states *states)
-{
-	uint32_t ss_power;
-
-	if (!amdgpu_device_supports_smart_shift(adev))
-		*states = ATTR_STATE_UNSUPPORTED;
-	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_APU_SHARE,
-					      (void *)&ss_power))
-		*states = ATTR_STATE_UNSUPPORTED;
-	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_DGPU_SHARE,
-					      (void *)&ss_power))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
-static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
-					 const struct amdgpu_device_attr *attr,
-					 uint32_t mask, umode_t *mode,
-					 enum amdgpu_device_attr_states *states)
-{
-	*states = ATTR_STATE_SUPPORTED;
-
-	if (!amdgpu_dpm_is_overdrive_supported(adev)) {
-		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	/* Enable pp_od_clk_voltage node for gc 9.4.3, 9.4.4, 9.5.0, 12.1.0 SRIOV/BM support */
-	if (amdgpu_is_multi_aid(adev)) {
-		if (amdgpu_sriov_multi_vf_mode(adev))
-			*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	if (!(attr->flags & mask))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
-static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
-				      const struct amdgpu_device_attr *attr,
-				      uint32_t mask, umode_t *mode,
-				      enum amdgpu_device_attr_states *states)
-{
-	uint32_t gc_ver;
-
-	*states = ATTR_STATE_SUPPORTED;
-
-	if (!(attr->flags & mask)) {
-		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
-	/* dcefclk node is not available on gfx 11.0.3 sriov */
-	if ((gc_ver == IP_VERSION(11, 0, 3) && amdgpu_sriov_is_pp_one_vf(adev)) ||
-	    gc_ver < IP_VERSION(9, 0, 0) ||
-	    !amdgpu_device_has_display_hardware(adev))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	/* SMU MP1 does not support dcefclk level setting,
-	 * setting should not be allowed from VF if not in one VF mode.
-	 */
-	if (gc_ver >= IP_VERSION(10, 0, 0) ||
-	    (amdgpu_sriov_multi_vf_mode(adev)))
-		*mode &= ~0222;
-
-	return 0;
-}
-
-static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+				enum amdgpu_device_attr_states *states);
+static void pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
+					  const struct amdgpu_device_attr *attr,
+					  uint32_t mask, umode_t *mode,
+					  enum amdgpu_device_attr_states *states);
+static void pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
+				       const struct amdgpu_device_attr *attr,
+				       uint32_t mask, umode_t *mode,
+				       enum amdgpu_device_attr_states *states);
+static void pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+					   const struct amdgpu_device_attr *attr,
+					   uint32_t mask, umode_t *mode,
+					   enum amdgpu_device_attr_states *states);
+static void amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
 					  const struct amdgpu_device_attr *attr,
 					  uint32_t mask, umode_t *mode,
 					  enum amdgpu_device_attr_states *states);
@@ -2087,10 +2010,88 @@ static const struct attribute *const amdgpu_pm_attrs[] = {
 	NULL
 };
 
-static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+static void ss_power_attr_update(struct amdgpu_device *adev,
+				 const struct amdgpu_device_attr *attr,
+				 uint32_t mask, umode_t *mode,
+				 enum amdgpu_device_attr_states *states)
+{
+	if (!amdgpu_device_supports_smart_shift(adev))
+		*states = ATTR_STATE_UNSUPPORTED;
+}
+
+static void ss_bias_attr_update(struct amdgpu_device *adev,
+				const struct amdgpu_device_attr *attr,
+				uint32_t mask, umode_t *mode,
+				enum amdgpu_device_attr_states *states)
+{
+	uint32_t ss_power;
+
+	if (!amdgpu_device_supports_smart_shift(adev))
+		*states = ATTR_STATE_UNSUPPORTED;
+	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_APU_SHARE,
+					      (void *)&ss_power))
+		*states = ATTR_STATE_UNSUPPORTED;
+	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_DGPU_SHARE,
+					      (void *)&ss_power))
+		*states = ATTR_STATE_UNSUPPORTED;
+}
+
+static void pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
 					  const struct amdgpu_device_attr *attr,
 					  uint32_t mask, umode_t *mode,
 					  enum amdgpu_device_attr_states *states)
+{
+	*states = ATTR_STATE_SUPPORTED;
+
+	if (!amdgpu_dpm_is_overdrive_supported(adev)) {
+		*states = ATTR_STATE_UNSUPPORTED;
+		return;
+	}
+
+	/* Enable pp_od_clk_voltage node for gc 9.4.3, 9.4.4, 9.5.0, 12.1.0 SRIOV/BM support */
+	if (amdgpu_is_multi_aid(adev)) {
+		if (amdgpu_sriov_multi_vf_mode(adev))
+			*states = ATTR_STATE_UNSUPPORTED;
+		return;
+	}
+
+	if (!(attr->flags & mask))
+		*states = ATTR_STATE_UNSUPPORTED;
+}
+
+static void pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
+				       const struct amdgpu_device_attr *attr,
+				       uint32_t mask, umode_t *mode,
+				       enum amdgpu_device_attr_states *states)
+{
+	uint32_t gc_ver;
+
+	*states = ATTR_STATE_SUPPORTED;
+
+	if (!(attr->flags & mask)) {
+		*states = ATTR_STATE_UNSUPPORTED;
+		return;
+	}
+
+	gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
+	/* dcefclk node is not available on gfx 11.0.3 sriov */
+	if ((gc_ver == IP_VERSION(11, 0, 3) && amdgpu_sriov_is_pp_one_vf(adev)) ||
+	    gc_ver < IP_VERSION(9, 0, 0) ||
+	    !amdgpu_device_has_display_hardware(adev))
+		*states = ATTR_STATE_UNSUPPORTED;
+
+	/* SMU MP1 does not support dcefclk level setting,
+	 * setting should not be allowed from VF if not in one VF mode.
+	 */
+	if (gc_ver >= IP_VERSION(10, 0, 0) ||
+	    (amdgpu_sriov_multi_vf_mode(adev)))
+		*mode &= ~0222;
+}
+
+static void pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+					   const struct amdgpu_device_attr *attr,
+					   uint32_t mask, umode_t *mode,
+					   enum amdgpu_device_attr_states *states)
 {
 	uint32_t mp1_ver = amdgpu_ip_version(adev, MP1_HWIP, 0);
 	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
@@ -2099,7 +2100,7 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
 
 	if (!(attr->flags & mask)) {
 		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
+		return;
 	}
 
 	if (DEVICE_ATTR_IS(pp_dpm_socclk)) {
@@ -2186,8 +2187,127 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
 	/* setting should not be allowed from VF if not in one VF mode */
 	if (amdgpu_sriov_vf(adev) && amdgpu_sriov_is_pp_one_vf(adev))
 		*mode &= ~0222;
+}
 
-	return 0;
+static void amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
+					  const struct amdgpu_device_attr *attr,
+					  uint32_t mask, umode_t *mode,
+					  enum amdgpu_device_attr_states *states)
+{
+	if (amdgpu_dpm_get_pm_metrics(adev, NULL, 0) == -EOPNOTSUPP)
+		*states = ATTR_STATE_UNSUPPORTED;
+}
+
+static void default_attr_update(struct amdgpu_device *adev,
+				const struct amdgpu_device_attr *attr,
+				uint32_t mask, umode_t *mode,
+				enum amdgpu_device_attr_states *states)
+{
+	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
+
+	if (!(attr->flags & mask)) {
+		*states = ATTR_STATE_UNSUPPORTED;
+		return;
+	}
+
+	if (DEVICE_ATTR_IS(mem_busy_percent)) {
+		if ((adev->flags & AMD_IS_APU &&
+		     gc_ver != IP_VERSION(9, 4, 3)) ||
+		    gc_ver == IP_VERSION(9, 0, 1))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(vcn_busy_percent)) {
+		if (!(gc_ver == IP_VERSION(9, 3, 0) ||
+		      gc_ver == IP_VERSION(10, 3, 1) ||
+		      gc_ver == IP_VERSION(10, 3, 3) ||
+		      gc_ver == IP_VERSION(10, 3, 6) ||
+		      gc_ver == IP_VERSION(10, 3, 7) ||
+		      gc_ver == IP_VERSION(11, 0, 0) ||
+		      gc_ver == IP_VERSION(11, 0, 1) ||
+		      gc_ver == IP_VERSION(11, 0, 2) ||
+		      gc_ver == IP_VERSION(11, 0, 3) ||
+		      gc_ver == IP_VERSION(11, 0, 4) ||
+		      gc_ver == IP_VERSION(11, 5, 0) ||
+		      gc_ver == IP_VERSION(11, 5, 1) ||
+		      gc_ver == IP_VERSION(11, 5, 2) ||
+		      gc_ver == IP_VERSION(11, 5, 3) ||
+		      gc_ver == IP_VERSION(12, 0, 0) ||
+		      gc_ver == IP_VERSION(12, 0, 1)))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pcie_bw)) {
+		/* PCIe Perf counters won't work on APU nodes */
+		if (adev->flags & AMD_IS_APU ||
+		    !adev->asic_funcs->get_pcie_usage)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(unique_id)) {
+		switch (gc_ver) {
+		case IP_VERSION(9, 0, 1):
+		case IP_VERSION(9, 4, 0):
+		case IP_VERSION(9, 4, 1):
+		case IP_VERSION(9, 4, 2):
+		case IP_VERSION(9, 4, 3):
+		case IP_VERSION(9, 4, 4):
+		case IP_VERSION(9, 5, 0):
+		case IP_VERSION(10, 3, 0):
+		case IP_VERSION(11, 0, 0):
+		case IP_VERSION(11, 0, 1):
+		case IP_VERSION(11, 0, 2):
+		case IP_VERSION(11, 0, 3):
+		case IP_VERSION(12, 0, 0):
+		case IP_VERSION(12, 0, 1):
+		case IP_VERSION(12, 1, 0):
+			*states = ATTR_STATE_SUPPORTED;
+			break;
+		default:
+			*states = ATTR_STATE_UNSUPPORTED;
+		}
+	} else if (DEVICE_ATTR_IS(pp_features)) {
+		if ((adev->flags & AMD_IS_APU &&
+		     gc_ver != IP_VERSION(9, 4, 3)) ||
+		    gc_ver < IP_VERSION(9, 0, 0))
+			*states = ATTR_STATE_UNSUPPORTED;
+
+		if (adev->scpm_enabled)
+			*mode &= ~0222;
+	} else if (DEVICE_ATTR_IS(gpu_metrics)) {
+		if (gc_ver < IP_VERSION(9, 1, 0))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_power_profile_mode)) {
+		if (amdgpu_dpm_get_power_profile_mode(adev, NULL) == -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+		else if ((gc_ver == IP_VERSION(10, 3, 0) ||
+			  gc_ver == IP_VERSION(11, 0, 3)) && amdgpu_sriov_vf(adev))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_mclk_od)) {
+		if (amdgpu_dpm_get_mclk_od(adev) == -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_sclk_od)) {
+		if (amdgpu_dpm_get_sclk_od(adev) == -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(apu_thermal_cap)) {
+		u32 limit;
+
+		if (amdgpu_dpm_get_apu_thermal_limit(adev, &limit) ==
+		    -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_table)) {
+		int ret;
+
+		ret = amdgpu_dpm_get_pp_table(adev, NULL, 0);
+		if (ret <= 0)
+			*states = ATTR_STATE_UNSUPPORTED;
+		else
+			*states = ATTR_STATE_SUPPORTED;
+	}
+
+	switch (gc_ver) {
+	case IP_VERSION(10, 3, 0):
+		if (DEVICE_ATTR_IS(power_dpm_force_performance_level) &&
+		    amdgpu_sriov_vf(adev))
+			*mode &= ~0222;
+		break;
+	default:
+		break;
+	}
 }
 
 /**
@@ -2693,120 +2813,6 @@ const struct attribute_group amdgpu_pm_policy_attr_group = {
 	.is_visible = amdgpu_pm_policy_attr_visible,
 };
 
-static int default_attr_update(struct amdgpu_device *adev,
-			       const struct amdgpu_device_attr *attr,
-			       uint32_t mask, umode_t *mode,
-			       enum amdgpu_device_attr_states *states)
-{
-	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
-
-	if (!(attr->flags & mask)) {
-		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	if (DEVICE_ATTR_IS(mem_busy_percent)) {
-		if ((adev->flags & AMD_IS_APU &&
-		     gc_ver != IP_VERSION(9, 4, 3)) ||
-		    gc_ver == IP_VERSION(9, 0, 1))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(vcn_busy_percent)) {
-		if (!(gc_ver == IP_VERSION(9, 3, 0) ||
-		      gc_ver == IP_VERSION(10, 3, 1) ||
-		      gc_ver == IP_VERSION(10, 3, 3) ||
-		      gc_ver == IP_VERSION(10, 3, 6) ||
-		      gc_ver == IP_VERSION(10, 3, 7) ||
-		      gc_ver == IP_VERSION(11, 0, 0) ||
-		      gc_ver == IP_VERSION(11, 0, 1) ||
-		      gc_ver == IP_VERSION(11, 0, 2) ||
-		      gc_ver == IP_VERSION(11, 0, 3) ||
-		      gc_ver == IP_VERSION(11, 0, 4) ||
-		      gc_ver == IP_VERSION(11, 5, 0) ||
-		      gc_ver == IP_VERSION(11, 5, 1) ||
-		      gc_ver == IP_VERSION(11, 5, 2) ||
-		      gc_ver == IP_VERSION(11, 5, 3) ||
-		      gc_ver == IP_VERSION(12, 0, 0) ||
-		      gc_ver == IP_VERSION(12, 0, 1)))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pcie_bw)) {
-		/* PCIe Perf counters won't work on APU nodes */
-		if (adev->flags & AMD_IS_APU ||
-		    !adev->asic_funcs->get_pcie_usage)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(unique_id)) {
-		switch (gc_ver) {
-		case IP_VERSION(9, 0, 1):
-		case IP_VERSION(9, 4, 0):
-		case IP_VERSION(9, 4, 1):
-		case IP_VERSION(9, 4, 2):
-		case IP_VERSION(9, 4, 3):
-		case IP_VERSION(9, 4, 4):
-		case IP_VERSION(9, 5, 0):
-		case IP_VERSION(10, 3, 0):
-		case IP_VERSION(11, 0, 0):
-		case IP_VERSION(11, 0, 1):
-		case IP_VERSION(11, 0, 2):
-		case IP_VERSION(11, 0, 3):
-		case IP_VERSION(12, 0, 0):
-		case IP_VERSION(12, 0, 1):
-		case IP_VERSION(12, 1, 0):
-			*states = ATTR_STATE_SUPPORTED;
-			break;
-		default:
-			*states = ATTR_STATE_UNSUPPORTED;
-		}
-	} else if (DEVICE_ATTR_IS(pp_features)) {
-		if ((adev->flags & AMD_IS_APU &&
-		     gc_ver != IP_VERSION(9, 4, 3)) ||
-		    gc_ver < IP_VERSION(9, 0, 0))
-			*states = ATTR_STATE_UNSUPPORTED;
-
-		if (adev->scpm_enabled)
-			*mode &= ~0222;
-	} else if (DEVICE_ATTR_IS(gpu_metrics)) {
-		if (gc_ver < IP_VERSION(9, 1, 0))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_power_profile_mode)) {
-		if (amdgpu_dpm_get_power_profile_mode(adev, NULL) == -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-		else if ((gc_ver == IP_VERSION(10, 3, 0) ||
-			  gc_ver == IP_VERSION(11, 0, 3)) && amdgpu_sriov_vf(adev))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_mclk_od)) {
-		if (amdgpu_dpm_get_mclk_od(adev) == -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_sclk_od)) {
-		if (amdgpu_dpm_get_sclk_od(adev) == -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(apu_thermal_cap)) {
-		u32 limit;
-
-		if (amdgpu_dpm_get_apu_thermal_limit(adev, &limit) ==
-		    -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_table)) {
-		int ret;
-
-		ret = amdgpu_dpm_get_pp_table(adev, NULL, 0);
-		if (ret <= 0)
-			*states = ATTR_STATE_UNSUPPORTED;
-		else
-			*states = ATTR_STATE_SUPPORTED;
-	}
-
-	switch (gc_ver) {
-	case IP_VERSION(10, 3, 0):
-		if (DEVICE_ATTR_IS(power_dpm_force_performance_level) &&
-		    amdgpu_sriov_vf(adev))
-			*mode &= ~0222;
-		break;
-	default:
-		break;
-	}
-
-	return 0;
-}
-
 static uint32_t amdgpu_pm_attr_mask(struct amdgpu_device *adev)
 {
 	switch (amdgpu_virt_get_sriov_vf_mode(adev)) {
@@ -2830,18 +2836,17 @@ static umode_t amdgpu_pm_attr_is_visible(struct kobject *kobj,
 	struct amdgpu_device *adev = drm_to_adev(ddev);
 	umode_t mode = attr->mode;
 	uint32_t mask;
-	int ret;
 
 	mask = amdgpu_pm_attr_mask(adev);
 	pm_attr = container_of_const(attr, struct amdgpu_device_attr,
 				     dev_attr.attr);
 
 	if (pm_attr->attr_update)
-		ret = pm_attr->attr_update(adev, pm_attr, mask, &mode, &states);
+		pm_attr->attr_update(adev, pm_attr, mask, &mode, &states);
 	else
-		ret = default_attr_update(adev, pm_attr, mask, &mode, &states);
+		default_attr_update(adev, pm_attr, mask, &mode, &states);
 
-	if (ret || states == ATTR_STATE_UNSUPPORTED)
+	if (states == ATTR_STATE_UNSUPPORTED)
 		return 0;
 
 	return mode;
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
index f9742abdfa50..fecdcbd03864 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
@@ -46,10 +46,10 @@ enum amdgpu_device_attr_states {
 struct amdgpu_device_attr {
 	struct device_attribute dev_attr;
 	enum amdgpu_device_attr_flags flags;
-	int (*attr_update)(struct amdgpu_device *adev,
-			   const struct amdgpu_device_attr *attr,
-			   uint32_t mask, umode_t *mode,
-			   enum amdgpu_device_attr_states *states);
+	void (*attr_update)(struct amdgpu_device *adev,
+			    const struct amdgpu_device_attr *attr,
+			    uint32_t mask, umode_t *mode,
+			    enum amdgpu_device_attr_states *states);
 };
 
 #define __AMDGPU_DEVICE_ATTR(_name, _mode, _show, _store, _flags, ...)	\
-- 
2.49.0

