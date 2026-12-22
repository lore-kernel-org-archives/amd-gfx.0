Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFCE606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FeE4/Wy5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 702B010EE12;
	Tue, 22 Dec 2026 17:34:29 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C44EF10E909
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:34:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5dTqT4n0aTbuKPg8RGbZdc+yE/PsAvonVwBLLN9r5Np9iZQbXb0XkJBZVurjD+ctZMPC/MIHBMfz/KPJc6qplwldfnvHmgOOkYvhWBeAxIyv67v1xTjDW5u31toiGffpn6r78qBbkRYnjyUHd58nLvGh/g/sRBxUrMFQibenaiOyEAqNnFvgyIH3HKq+WmG7bq88/C1pvm7Kkj4YSw9HGvd6CjNTpqUWH5dk5PrJ0Yq6W9wVZfNWOXcyec3YT+YdmD7IinipB5aA+uhbhv9rB6aayXGh3ucJ1cIajwOwuoqOzWtm/DIK8F8v3TbiLAXw5Xcj5U7dvhDHyzHAt09VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=crTrLmcO3eZPi3waHxbNAtXOwnVzeEmB048PJ2z+Gxg=;
 b=de4nngs5QUp/Q5b+7nXo16uPkJDwuCobhpCzisDXqQSrM3I5oZDi2G+H+bnq6sl5wmhpi/YUGA6hapzbUqot30YMtFc+vFXewYaN7mrx7f4Ang+ZBvxc0w2c733zPezpk404rTtZKbpwah37MvO0ZTD49iu9FVcUbW7AB7Zz+3FCaB+X1bAiJK9csfQWOJCRyx5h5B/OC/GrVdPewpOrwl+U75lPivzK2/3iZUToue1mr3Nt/KvA9mehexvUWpwDC0UcUuo+CPQg6OlJB2RMG46UaBaAwwvb6ZEht7K9c/EcJujncZ0OuGE4tOMRtQDmdpzvEQpMPRICWM/A9WrNEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=crTrLmcO3eZPi3waHxbNAtXOwnVzeEmB048PJ2z+Gxg=;
 b=FeE4/Wy51bGOM103YrcWKs0MAHMoNZ4LkmvMr1AE/cgDhNeh2vav7BgT85oiqDF8vResvphpw1OEinBhFbCVs5ZSq5iFC9ApwuXGiibHPqvQUdM0XZsaM5lVkEDFWvNiYHzHne0MxisyPMx6NLdHoB1hHUcDZSWEQ9aidbRTCm0=
Received: from SJ0PR03CA0337.namprd03.prod.outlook.com (2603:10b6:a03:39c::12)
 by MN2PR12MB4333.namprd12.prod.outlook.com (2603:10b6:208:1d3::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:34:18 +0000
Received: from BY1PEPF000264B1.namprd02.prod.outlook.com
 (2603:10b6:a03:39c:cafe::7a) by SJ0PR03CA0337.outlook.office365.com
 (2603:10b6:a03:39c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:34:18 +0000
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
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:34:18 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:34:16 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v17 03/11] drm/amd/pm: add pp_dpm_nveclk sysfs files
Date: Tue, 22 Dec 2026 12:33:28 -0500
Message-ID: <20261222173336.1586822-4-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B1:EE_|MN2PR12MB4333:EE_
X-MS-Office365-Filtering-Correlation-Id: 698ae20e-f0d6-43df-4527-08df6051ce6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: WreYR/rRCu2dmkdNA3FKR7C7sc5ipSp7gujOZTyatDlOa6ri6OsZ3BxGqzuU1FnaozA1c5fxC+u/KXQKUVLSbug72Zmgf6UZyLK2N2IzQu7kbvVFyAW94RjfjweiMvmtDC266G/CyLijaEJ+/YZcPSmsmxpg94K8jawwqp1ZGnX1jh1AJaWACXuc9Cfsy26RGk8XR60dsMldhXoHqmkkBJF7KyeHs9pxZEOwuHN4uPVmXqjFbDM7na3gDqO8znLqUIQ5gblrzJB29BEeZm52+/ic6tWZ30/IJYqhMq4OETN47/1hzSEJNcU+Z51oXot8Hl0TJUmIp+I/EtqjE9/68fNIw2+rbi6FtWC2kZ88pfU9VSL8sY+TtCLXagkQ8o5bME6KI1oUEuYtTmGLxQ08yOd6Np83E480LvFinaGhAREbLqqhMlCLIJVOcGBhyjDrDAPAngmpyGBzMZjoqsQM2WGKEnNvfrv9ZNzZ04PqOQXj3zoq5sA0RKeFKyryOYtTHXy7CjWzpbb2V6sRrxj1IyKoOS4Abtt+xkJ43ksbH0WqWMBi0srRKJU80yRKKX7d3MHqFHGsTeC3F5D5bESRQQLaX2m+skgLLhkpqJCpvgF5PgQqQMU06oSbUbVutQSydOiXsTZBpLsMJ8gbF3Hs8m9h93oS/WR6pSZGlj5SB+Hch+W1SpY/KRf/fn9Jt9StS0vYQ+wNRFy6oWE+xjKBUw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JKTL9xOuEGVPsvixHvNxHXg0lKmcZ9cKkzjLbmQj4KRTlJZEDxEtMtLmllqj3VG/fRgx1TrTRCcv2SG482Mh/IbEitRTiAvkVSBf15X7lZax6hPjmaZ2YP39WsIOBpEEE8oqWuU2ECcn2cbL28w2G0s4Iy5eS9HTzgnNol76t0VAvLKocm0cJbD34aijb4UrYdjatc2KbJclPDXsytMC9do0NNddyxA5fBLSOpK09rptYkyyyuOlsNXJZwBYg2xLuX2eSwXwwD1A7iYTTiVFEYXKo9uitmJ8JLWo9l5Va9lUtzJZ4WUaOygOfaiYxqOBtKG888Cbd3XA2aa2ngGWUWCHQ9ju9FarAIVwLfkDftQZaGvCQAMzRDFwMrXfs+qWvpRfWQCtEwhIgKnfx9qmPg4z8fi6e9gnCeTPM2al4sQdFOqey6i68AZ9IE4C8I5V
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:34:18.0509 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 698ae20e-f0d6-43df-4527-08df6051ce6d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4333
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

Add pp_dpm_nveclk1..3 to show and select the clock levels of the NVE
clock slices. The files are available for SMU 15.0.3 and 15.0.5.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v17:
- register the files through the new pm attribute group
v16:
- new patch: the pp_dpm_nveclk files of the v15 patch 1, from Lijo's
  review
v14:
- positive check for the NVE clock files

 .../gpu/drm/amd/include/kgd_pp_interface.h    |  3 +
 drivers/gpu/drm/amd/pm/amdgpu_pm.c            | 61 +++++++++++++++++++
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     | 15 +++++
 3 files changed, 79 insertions(+)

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
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 9f8ff1edf02e..3aebd0d63231 100644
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
@@ -1946,6 +1992,12 @@ AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
 		      .attr_update = pp_dpm_clk_default_attr_update);
 AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
 		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk1,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk2,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_nveclk3,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
+		      .attr_update = pp_dpm_clk_default_attr_update);
 AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
 		      .attr_update = pp_dpm_dcefclk_attr_update);
 AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF,
@@ -1988,6 +2040,9 @@ static const struct attribute *const amdgpu_pm_attrs[] = {
 	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_vclk1),
 	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dclk),
 	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dclk1),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_nveclk1),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_nveclk2),
+	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_nveclk3),
 	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dcefclk),
 	AMDGPU_DEVICE_ATTR_PTR(pp_dpm_pcie),
 	AMDGPU_DEVICE_ATTR_PTR(pp_sclk_od),
@@ -2155,6 +2210,12 @@ static void pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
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
diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
index cb1f460f38ce..a8f6743ab416 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
@@ -2804,6 +2804,12 @@ static int smu_force_ppclk_levels(void *handle,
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
@@ -3208,6 +3214,15 @@ static enum smu_clk_type smu_convert_to_smuclk(enum pp_clock_type type)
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
-- 
2.55.0.193.g27ea71069a

