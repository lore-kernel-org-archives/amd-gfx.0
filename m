Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B52E606A337
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 23:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MDtR2ERu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA53110EB8C;
	Fri, 18 Dec 2026 23:23:46 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011037.outbound.protection.outlook.com [52.101.57.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34E5610F2E6
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:23:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BT5gij1vdTA0VpiVYv4GFzuK0zXY3NznS7tB1PRK1kOyrjvk0BcEAoKd/G3aUYYKQGhoz77w1AFqSSE1+Roy5muyLTOnWXCVee+nkgn+S5yFT/UNKPSPLbUI7rHuDdLmxFsvidGUfXIUXcHjIiP7Jx+Ywxw9M3wFyNXi04ZibnJ5BI2mJ9Ns/W2gK5qZlFdXhYWuMP5mrpxcyRA1rJBukn54YMUsmLPXxxAo5AI7qkZ3tNOZQU24WaUbba+H2X0r9voZ/4HQTQEJj2rbx5BiHS09U6WRYW+YGNhdasPDrzE1zvjhyMTHVv7sFeh+/rQu04/za/Jeqr8q0KOp6/MM5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cPC8EGOs3lnYcjNDo7BDcc8ZEbsjcSvS5a3ZdYptZ7o=;
 b=sPeaQn9DGsuWxGfCKd698JmMq/laDZP0DmTqT2IVSizRtXUl9qLEl6QoRAq/1t+vMM22QJUOW9qpKw/Ndb14TMEx9fsQwKJA1cu4rmRsJZMSt9hKa0OEhHNA1gecICwA0yqkWGMqsglkvpTwwoVbu7ME71C7S2GHOi4lVhBsHeIR60sIleoDkD99tQa9kZoMl7rUcfYMcbHZcZbo3W2cDmJOjCAwfti8tjSjth2pePlEIX5qZzLzbmZje6VvKNxNxlNIzIJkNGy2ahHSs5PlDvJ8gKXK5o+IOCb3l2bnpac7hZYX8s4otQ80ncb2s+wT95EdawOWk1AwEDmfLRsCrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cPC8EGOs3lnYcjNDo7BDcc8ZEbsjcSvS5a3ZdYptZ7o=;
 b=MDtR2ERu+5eOt1V/DuaKg6VpHzvxwRRfGukYXg9G76r+EWQfrqyfq8X5WIzmxt3ES2I1mnrVzR2XlvnhoeSwCEgvrMx924X0C5drx+BT+s1mxR7YIjM6ny+bEfDzrPQuFliGBI/+00/GJFVg5r8SeSIoH5KwzEKA8ecH++rmrBg=
Received: from CY8PR19CA0015.namprd19.prod.outlook.com (2603:10b6:930:44::25)
 by DS0PR12MB329683.namprd12.prod.outlook.com (2603:10b6:8:4e9::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 23:23:38 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:44:cafe::a6) by CY8PR19CA0015.outlook.office365.com
 (2603:10b6:930:44::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 23:23:38 +0000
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
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 23:23:38 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 17:23:36 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v16 03/11] drm/amd/pm: add pp_dpm_nveclk sysfs files
Date: Fri, 18 Dec 2026 18:23:13 -0500
Message-ID: <20261218232321.120056-4-ruijing.dong@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|DS0PR12MB329683:EE_
X-MS-Office365-Filtering-Correlation-Id: 72217f64-5848-4138-105e-08df5d5df209
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|376014|1800799024|11063799006|56012099006|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: f0jIQx1PLFmlZ1VNhN5Vk7Gv/2lyFxlWxv+aO35fYGQVHHaFYomPIuuDFHPQ8wZFDRnoZqBpGouPVVu7EEl0KckodEpufzsGjtBRe+1GhcrRJgrRuTvcDEfxEDYnO6En018//pUyhAa5ah4YD9oHLJhysjXuCx9Kth2xdzA+VlaDkOpzrAwlmO0ZDMBNnTJnKMtCsv/be25XVS1TKrHOt1vLvvcaRjoQOaoHl4V6D57cUtt50ZaQy2joZ5f0Gqf8TsIKaHhgC7ScRlEGOY/BIsj+iBhb48w+XhnMTLXXZbrHtdCXZKlBmeKtkru63CEUlB6jf2iIdbJ0sghpeTfkwct8V2ZCjK2pFymPY1aAkek9LjUehLncextjlrhwV3AMwVQH7UWNCK1qSL7INQojt8NePY1dW8wWL3iYN27bOxARKlrCG7O0usqc1twCBcofTRYm80KLq3S9G2j+d3HKocEuRdgpCiHQE/jYI3EAHwtERKgKFFXgxEhytmx/ZGpvrlGBQ4QAtlaSDkRgmJKdYeCpdf+3p3BU2mE2vsskWyXnx44LNSK9JJdJjlpf0I2dDDap27/O5BwEJhJ5G0km7tY1LqDflrjfl32hvI47omlZ0406hJgt19jDvIPf2fuV+SGapzuj1gx3mu2ylDjV8DQDrZuKhiewV8qeILZgIE+e+d5aXNISo2Ta+PAbK8lxAVqwZTlPWubNUffh2W4elg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TJUOMc7AnEb65BKXWWN8086mgo7j3JCEwN6WEA/IBbC9OLJcaQy6fmyh69xR5yZ9xbaCW5HtRkfGqGh1mYYNs20bJVsBQ28YqDczPhKo8bnm6vjc7BaVnBfFgkEx0uEi9Ezcwn+G/Yg9R/Tl7zDniOarZt/TXGxGd2tndrk94KqZ2XQ07j349ZJKOzLUYGlppoYCf+YVt//cR4FVd05P/1ApdE31TWvNbwR5QMer9z5+KwZ7aFtmIh9g9rv6r+KOiHqPNVUTBzKNicmFkw3xUgEaB3uu35U62b8CgLcp59WrXzHR8WQSv3OquDX2RrK2YJcinkZuzbt8bjQVaYpZgi8OjEwwEpiZQHHOd8Yb/COKZsGYdImrC6pvw8KaGs1GXCpI6bUM/dy3kItCUmo8j6GATuONoL56PFZoo5YxTO7AnztWgu3nipAWKAo+aWVC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:23:38.3023 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72217f64-5848-4138-105e-08df5d5df209
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB329683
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add pp_dpm_nveclk1..3 to show and select the clock levels of the NVE
clock slices. The files are available for SMU 15.0.3 and 15.0.5.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v16:
- new patch: the pp_dpm_nveclk files of the v15 patch 1, from Lijo's
  review
v14:
- positive check for the NVE clock files

 .../gpu/drm/amd/include/kgd_pp_interface.h    |  3 +
 drivers/gpu/drm/amd/pm/amdgpu_pm.c            | 58 +++++++++++++++++++
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h        |  3 +
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c     | 15 +++++
 4 files changed, 79 insertions(+)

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
index 65be0ccc4bf1..4a574cfb846f 100644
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
index 84fa03e8e220..3846cc827260 100644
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

