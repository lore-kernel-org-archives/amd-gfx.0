Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C282606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 03:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rlkv4efO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDBFA10E524;
	Fri, 18 Dec 2026 03:11:26 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D0810E524
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 03:11:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EoUk/VPsXXnio/rV59W8J7w5pfxyd6F3y1Xc/pf5m66IeUREn2VWI0YW3Y1ZnAW8R3YLpTVi0Vl+0T6k07jmsErztYKkt7OxV1OlLNcxvhQD6gfTFQYH/HavRzI5YhW8xPYqL45/kk0b2MXeARBBCIFiZrf245/mwJ1tTwDP5iPsB8XRWpSUIgYjIscnRBJ3g77oa5VTbD+QNcWA4aTlDaO6qz+c9z6Cw7jLfd4Pam7BBmeI0F0tA9IMRxBLvsbC58IZOhaQUAhEErQ0vZxn/MX75lPEj7KT3OtJ7nWYwKE2tyrIbyfQM4yAP4Ebun9nJHr5CiiqNm/NBqaSVoYwrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FWVUG8PjM7z3jWX7iw/jcwOMLCVoq4Mv35qWoH1gMcU=;
 b=tFfsqR3MymPCKI2dOjh4Fg1QI5GYw0O11zaHw/7ZxGXoV5B00YJ8nLf/AVQGjWZzHMcFIQepbZ2CCF+bXfw3M6tiP8DooeOfKIMeFAyPL6zXj2Z/AV6ihXh+U/r6c5GviluccO1rTrvnHFNloPN4WwgFl3CJTP29z5QTwRTYc4GpehXGi8N8PGCGjo5sWo/xfCVdOv6xgMkbPYzophzDeNgKpppZSMj3t22AVz1emzIQyUS6fd1aI1YalgiMC1C6B4+OTxW5km3OR3TZZtM1tYfG0H9mLS0+V93qiCBACQ/4t05mJTnCM3f+UsdljFkxzmx2iN1vkE/mUzDOMqUkGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FWVUG8PjM7z3jWX7iw/jcwOMLCVoq4Mv35qWoH1gMcU=;
 b=rlkv4efOFCM9zYVc8tx6c90vZaBbVy/UQ5SlU0O3ngAcbLQoRDhO1ZCb3lY0qHc3BmOpfA/9apBB7cDPWfxIBcfhwtZPwfelZWEx00WsQABO2lU5R1YURXm92yda/NJ+4PobX+jugczQceCvhyI0c7zkREGkAqVZDwNnZms5IJI=
Received: from CH0P223CA0016.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::34)
 by MW9PR12MB999208.namprd12.prod.outlook.com (2603:10b6:303:301::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 03:11:18 +0000
Received: from DM3PEPF000265B7.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::a2) by CH0P223CA0016.outlook.office365.com
 (2603:10b6:610:116::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 03:11:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265B7.mail.protection.outlook.com (10.167.23.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 03:11:17 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 17 Dec 2026 21:11:15 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>, Manu Rastogi <manu.rastogi@amd.com>, "Lijo
 Lazar" <lijo.lazar@amd.com>
Subject: [PATCH] drm/amdgpu/gfx9: Enable cleaner shader support for GFX9.5.0
 GPUs
Date: Fri, 18 Dec 2026 08:40:43 +0530
Message-ID: <20261218031043.89498-1-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B7:EE_|MW9PR12MB999208:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d4faa4d-fe3f-4836-69e0-08df5cb4955b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|18002099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: oFFJiJAbw1SNehyPoIliv2NcQv6bOkPAOImZAz37MChgmBvA0r70geGxuwMq2FHIkQer9RtJIxeYyOZYfu9gJJQGJ9ukJTYUPeMtRVqibocEQMtBni7ptNyGFzliBSXBvMVJV2XfQhykx5IMl7BaapGRY4wa7OGdUzvdd1XEeLmONKGqPpaARnYcXWQVbeDzAYJ2v03+aItVpxcB2HVmEzaOIvkE51B7oKPZEqEtdgGZXmzKc3aCSsVrkqKW7FNc7vOCqVT0/MTnyJOrG9Seh+iB+dcT7UiF59217m5hNd9bDEmwZGXYh0LX7VU4oJnlG8PTv3J04YPXxzc3dx2y4IPSC5sb4ipxmZuDPUMEeeNYH1tgg2yznENT3Wy7ViTQ9bATcAsypxkagoJKo2Viewcqci7jmOvMyJ9hQUIq9kqaXO9278Qi3x5jtTk03NcOV783kwiiUHBGd8lznKDz33Wu4q13VRxiMcowOy/AX/MhYnglaOF4pHuXJKiorc1izccwk84CJtM5hB6qhTIYyBKvZRDuVVxHmjtH6z6Wwukr2BeRP37tuwNT5jLJhmTd+Qi4a1g3marfNDH3NkOeHmHT110f64Tv4zQdnJ/GglBeEaRE/w+kJli7lo1PIur1yrzW693ibwb/gXanEBZllAuyQU60xFuMVO+2eGrV5EZAABmTEfdkxtYOE25UEgNCrIms190q6E/f+TIpOc2tTw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(18002099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SMJ1Znp1azMIWjRJEzvuY9spV9KX9gsdSc0rP9RfX5DGSFu0xWMNQLkeViaaS3SI01r+BR/MrMfU6UvvPdsCrLlF4plIEuJvGoapzLvRS46sAmfALIF9Rrw/SfO+5JWMn/w9lv3SbUhoNi9OWWsmgCOLyYJn+J3lOI0rSQ4Vc1CQKSlAftgrTbqe9PaMFSi+CE6tguE7/2iF5NFPhsiCZZqGG+/JmxZzC6VtQYcjZWxYJGuKtbUmtSzXCgFdY7gs359okPWY6TmFEwWJ+XBb5l1wcPdilgmYHAKm2G+/yUhRnhXZXaFW8q43spHy0Rb7u+5Wuifmjn8YPkdky4k0QQpPd/lNxK7h3DH9sf5pl7n/vlsXevR7duKQzCdDVKisuOLsqu6KBKz9IQkYApjqZPGZ4Oa6UfUoVVZ/4r7l+iKa/oyMhrGaqekeMjkliROk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:11:17.8745 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d4faa4d-fe3f-4836-69e0-08df5cb4955b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW9PR12MB999208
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

Cleaner shader initialization skips GC 9.5.0, so amd-smi reset -l
returns AMDSMI_STATUS_NOT_SUPPORTED on GFX 9.5.0 GPUs.

Reuse the GC 9.4.3 cleaner shader on GC 9.5.0 and enable it with MEC
firmware revision 30 or later. Keep the minimum at revision 153 for GC
9.4.3 and 9.4.4.

Cc: Manu Rastogi <manu.rastogi@amd.com>
Cc: Lijo Lazar <lijo.lazar@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c | 27 ++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
index cb740bd7fb18..bfdf8149188e 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
@@ -996,19 +996,28 @@ static int gfx_v9_4_3_sw_init(struct amdgpu_ip_block *ip_block)
 {
 	int i, j, k, r, ring_id, xcc_id, num_xcc;
 	struct amdgpu_device *adev = ip_block->adev;
+	u32 gc_version = amdgpu_ip_version(adev, GC_HWIP, 0);
+	u32 min_mec_fw_version;
 
-	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
+	switch (gc_version) {
 	case IP_VERSION(9, 4, 3):
 	case IP_VERSION(9, 4, 4):
+	case IP_VERSION(9, 5, 0):
+		min_mec_fw_version =
+			gc_version == IP_VERSION(9, 5, 0) ? 30 : 153;
 		adev->gfx.cleaner_shader_ptr = gfx_9_4_3_cleaner_shader_hex;
-		adev->gfx.cleaner_shader_size = sizeof(gfx_9_4_3_cleaner_shader_hex);
-		if (adev->gfx.mec_fw_version >= 153) {
-			adev->gfx.enable_cleaner_shader = true;
-			r = amdgpu_gfx_cleaner_shader_sw_init(adev, adev->gfx.cleaner_shader_size);
-			if (r) {
-				adev->gfx.enable_cleaner_shader = false;
-				dev_err(adev->dev, "Failed to initialize cleaner shader\n");
-			}
+		adev->gfx.cleaner_shader_size =
+			sizeof(gfx_9_4_3_cleaner_shader_hex);
+
+		if (adev->gfx.mec_fw_version < min_mec_fw_version)
+			break;
+
+		adev->gfx.enable_cleaner_shader = true;
+		r = amdgpu_gfx_cleaner_shader_sw_init(adev,
+						      adev->gfx.cleaner_shader_size);
+		if (r) {
+			adev->gfx.enable_cleaner_shader = false;
+			dev_err(adev->dev, "Failed to initialize cleaner shader\n");
 		}
 		break;
 	default:
-- 
2.34.1

