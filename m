Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0269606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ybgnjarq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F495112581;
	Wed,  9 Dec 2026 19:08:42 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63632112581
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWIYJww1SYB/3sJt9PoDjB8ZVTq1oZFRXPMRA0qAG48kVP0pivejlipjn3ysT6JQyNt+VxlQXSZqiEC7/UJJB62O7OYfrY9b14oPnsJlA0/rubMGPsB/eu1QRKuamkiGXKOScIrbHrn5QmhjD+UJcemAcrzGjNTvFyG9IfcXQ5Nex919z1oQmNBi5SuDTxrP8idFJrMQ8YaErsb+hmPPwg7Ki4ty0fCo/Z9XEZ6Fyyf/t+BoKpt86duacluZ5UrhDhtNdhcHBRNjEb8c3UcqnXi0caWulmIv2P+KLPsXcxrfRwWs4fvYSqV2WN6WfzoR5BgWJxqpeYp6+L7Pl9c3Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HHmzzoxIJSLMAi2n48NWA/nIlg17AjkQWWrHWvVy2gM=;
 b=byWlFT/XafjBSIaPDrGmPuLXS6yOpheiDnajFq3kdskOPFcImGpFrF2lxgqSMw2qgqVbwqc/UxNwnEOrmGZOej2C/j+iercn69p3wQtT2n4Vv/zFvXxZIz9Kop/lf+SVYJ2YqHmRALrlmSYEmKWtyAA6YRt58I7wnXr8ozCEOQy0Um7pZ0npjdSCMevVSmjlCGFrjvtNOgwGa4LKbTJvJ5iJKU22REhJtjJMGhTnZhXPTiVCjfy9ja9OCAtVvxXodYKJmcMNRd2q3v2ATaF91bGjKv/lB+LoNjpp1s9XoNuxT9qRzs+XRmwaXYjEvTnGOQv24sMJ2SRXPyPGcepb7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HHmzzoxIJSLMAi2n48NWA/nIlg17AjkQWWrHWvVy2gM=;
 b=ybgnjarq49KjMLsz77vf5cmp/Yf4Ippu7xEXWWtBTjRF6UemXCnLrVDHG4G5JgBnyel3JpGNAON98RjdHPa3oSl6BKslMcNXw0YaVw2BWRPeTPe4W2eR/esdPgGrrOutQitREHtZkafRLbuuw0C3A8W35ym4D82Jh1uqUWC8rJw=
Received: from BY3PR03CA0012.namprd03.prod.outlook.com (2603:10b6:a03:39a::17)
 by CY5PR12MB6624.namprd12.prod.outlook.com (2603:10b6:930:40::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:08:26 +0000
Received: from SJ5PEPF000001EB.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::26) by BY3PR03CA0012.outlook.office365.com
 (2603:10b6:a03:39a::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Wed, 9
 Dec 2026 19:08:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EB.mail.protection.outlook.com (10.167.242.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:26 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:20 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:14 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 07/52] drm/amd/display: Terminate the debugfs write buffer
Date: Wed, 9 Dec 2026 14:03:55 -0500
Message-ID: <20261209190716.1867917-8-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EB:EE_|CY5PR12MB6624:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ccffb29-e9ec-4686-c591-08df5627cd79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022075727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: lbsmExQpqQaL5w+HN/72fdHKkJpmQmjoBGlBD4G0/sLBK8akch1W0WPM1cljGmSPuynyPy41OnAa57gHWYzfCJDAwHQJAN1Z4EXgc+nHqeg06ifOHxj3OWzDdUgvr5itpc7GR73Sstj+59lS03rnJMudYp9viZ+ktr3JcX78kJ0dIcn5yNPrI/wYdFk7kOrrLKvOcnr3+g87utU2LK3hqGKswrwRgB9eQvKIiavlFcUyo2hC1k4bfWsQB5odWpzULGrLtoHn4aOmljbjaGFLQ4r0oNteLe2KjWlgt/pTrrVyU+tDoelEYzaHZV8bHHrx9FYbuySXQLgfdxLX7+Y+/AT0tUEDAYKBO4XGhobYCDEftWVONjg9szsfSrn2Vfct8UEZ8jlvyRa//OwSRCs6W2L8KGxwwtHsrD2CfGtRTI/uNVOZvd9u4LVGLS7BTRSxbOFEOtT7xVOIvM9WxxJJSG6a13TpT9pZ2nL4SlMhciI7oBXXS4deMUVghBjH0vMTMK+ZOhHh68TaPYW49vnNlRRWuEgG9KolNKbqyzT71yLrMtgGbyf7oieaamG+lE096aQ1J3UO7r+X9Afux/K/IfsRxKoiZ0HWFgnGzgy6e5yzSEekCyI4NnxSee7OgkEGEub0r6l3B19yobHotDg7kyHG48GK4c+9yn69A++xXVNdXbiWee7TolKfFkS0tKmIIY8PNNn7pPavVr1LE3/3aA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tCZVjLnu3+S2TX3MtySGKkOxH4GAMHTKTlHje1ED2buZRECDpr4C9OGfDkaLz2SGjQ/pCqAcaYi20Kul0gNvZ9+Wkh2hidIqTpYYz4X7M8L11+MOdykYUpMR7ZU+ToBM1nEwyhdpm/AMUxWoFypx3jwpE/LKpEBpnSXvmFz0+mW3t5Bw9kN2z9h5huDgesw97nEXSu2rfZAszfGpucscKjGPmOYHiqZ79co3ctRQD1LdA5zItbjTUk0UPMi/dYaLY3F44OI026XpiRj7cP01c2xBm5F4ElygSAbQGlKBbgCdWJjIKagxDauatJd6qzIHczyW7PzprtqpauSrlFfIevktY2RqCOLRvCEiSreiWXIZVDh08GeU3Scmf6IFoOHPSJ4KhI2jGLxtQjx5aqMgCoPR4zKBOjVz1kbWiPSqESt94U7ZCHx6272wKSSNPCr8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:26.0280 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ccffb29-e9ec-4686-c591-08df5627cd79
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6624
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
copy_from_user() fills the whole buffer passed to
parse_write_buffer_into_params(), so it may hold no NUL. The strsep()
token scan stops only at a NUL, so a full-length write with no space,
newline or NUL walks off the end of the allocation, and a delimiter
found there makes strsep() write a NUL one byte outside the object.

[how]
Allocate one more byte at each of the twelve call sites. kcalloc()
zeroes it and the helper is still told wr_buf_size, so the bounds
logic is unchanged and wr_buf[wr_buf_size] is a terminator.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 7f791288ea76..e4740c3fe41b 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -270,7 +270,7 @@ static ssize_t dp_link_settings_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 	if (!wr_buf)
 		return -ENOSPC;
 
@@ -407,7 +407,7 @@ static ssize_t dp_mst_link_setting(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 	if (!wr_buf)
 		return -ENOSPC;
 
@@ -625,7 +625,7 @@ static ssize_t dp_phy_settings_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 	if (!wr_buf)
 		return -ENOSPC;
 
@@ -778,7 +778,7 @@ static ssize_t dp_phy_test_pattern_debugfs_write(struct file *f, const char __us
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 	if (!wr_buf)
 		return -ENOSPC;
 
@@ -1209,7 +1209,7 @@ static ssize_t dp_dsc_passthrough_set(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -1477,7 +1477,7 @@ static ssize_t trigger_hotplug(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -1674,7 +1674,7 @@ static ssize_t dp_dsc_clock_en_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -1858,7 +1858,7 @@ static ssize_t dp_dsc_slice_width_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -2042,7 +2042,7 @@ static ssize_t dp_dsc_slice_height_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -2219,7 +2219,7 @@ static ssize_t dp_dsc_bits_per_pixel_write(struct file *f, const char __user *bu
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -2647,7 +2647,7 @@ static ssize_t dp_max_bpc_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 
 	if (!wr_buf) {
 		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
@@ -3848,7 +3848,7 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size, sizeof(char), GFP_KERNEL);
+	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
 	if (!wr_buf)
 		return -ENOMEM;
 
-- 
2.43.0

