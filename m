Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B3F606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sXBku8o8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FF0910EC5C;
	Wed,  9 Dec 2026 19:57:48 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013054.outbound.protection.outlook.com
 [40.107.201.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B7E310EC5C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:57:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oM0r5UcxCu0lPR3+QarFYggzxuq5LiPu4we8zSz1yV/rnvg9KSnwnHGiI/GDZh6raWegkLaNt/WbtoVnRUf/64AskfSbz6Xi6YqdvQhiiraMb6JaFJwWG3KpDmA5bqzOqgr7Wmhgpw86fo8Opd7h8/hEBVNMV8vaW+Zr8Lipj8KAEgE1YpiURkM2dLY9yEU0z++iJSZ2VUxODyNciUH7A3FPIwOk+iszVswkIYbwbxN7zTt6kcG6tCWZRTbocnZzY753+f7yGZq1rfYWHVOFUT2jp9UDqCnRRKdNC8USKEMaNglSL5hEeOXXaLCSfG7IF8LeR8Mrab5qD0hUwQl+ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7DWIXmUUkI8zoHDuKBNzTfvZReT2k2BVGgxWiz+1KvY=;
 b=cSr6Q0mesNYp/IpXS2FzkLqZcsUDh6lRkNNFxbBG39kbhTPSl02AtUvWw+EfUxLybCPZ/hJHaXtx/C163pfCWgcu8DVUEtAh2385VjRcBcrmXC7fnyEGsIj5OQD+AhY2E4EGFbVHBMG9X+Jio0w5phRv0JVU4nCpMbK6zrK4ZXqHRMX7m0u0OBOdTDHTCFh2fqzVVa+LjPR6TPWqadZr2Y0yA3ov1/+Px6EOS4xl4jpmNi/yBvjSrAouyILlpknNjSyhZarQstpmPUQnP77w7VycIR3UF3gqiG4BYmXrjzXAo93rLCZTJyv+zyiLF4lmEWEgRsuLXL7tiyLxFKxkyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7DWIXmUUkI8zoHDuKBNzTfvZReT2k2BVGgxWiz+1KvY=;
 b=sXBku8o8fuBeMOq2KOfUY3hUW9IZ+G8LN/nsATwiQJIU45XaJsN/+Y99gQDcZocN82tacUGZiZFeFNMhRST3m5WstKRlLz7P9ADt37E7wMFXNm3+9R0Sem3LhfAdfgfFcMmy3YSHO1xtHolfQkCGoKLaP8cJhBrpYx1I3+VUS10=
Received: from DS7PR03CA0048.namprd03.prod.outlook.com (2603:10b6:5:3b5::23)
 by DS0PR12MB8576.namprd12.prod.outlook.com (2603:10b6:8:165::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:57:31 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:5:3b5:cafe::e) by DS7PR03CA0048.outlook.office365.com
 (2603:10b6:5:3b5::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:57:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:57:31 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:57:22 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:57:21 -0600
Received: from bencheng-dev (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:57:21 -0600
From: Benjamin Cheng <benjamin.cheng@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <amd-gfx@lists.freedesktop.org>
CC: "David (Ming Qiang) Wu" <David.Wu3@amd.com>, Ruijing Dong
 <ruijing.dong@amd.com>, David Rosca <david.rosca@amd.com>, Boyuan Zhang
 <boyuan.zhang@amd.com>, Leo Liu <leo.liu@amd.com>, Benjamin Cheng
 <benjamin.cheng@amd.com>
Subject: [PATCH 2/2] drm/amdgpu: filter reported video codecs
Date: Wed, 9 Dec 2026 14:57:04 -0500
Message-ID: <20261209195704.3637289-2-benjamin.cheng@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209195704.3637289-1-benjamin.cheng@amd.com>
References: <20261209195704.3637289-1-benjamin.cheng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|DS0PR12MB8576:EE_
X-MS-Office365-Filtering-Correlation-Id: 23be6871-0336-42bc-4d1c-08df562ea954
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|10067099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: p1VRJvwketPEWwROTWxQIPBoEw8mvGgCvosBF3YOtTrLUfWpNrjZtJb9TJtA3zpB2sJnIti9ltQ1LyMYFOagpPLFk1SRiw4/1pOm7g9mEetBWcy1RTOqEijQIjffW32qo2HNjkcjJBZCVtPGgKf7k/5gNPxZGOWH59ohXqVLdZ0yeA8CnOjTFpvJtmzCFaKsLBmdavIZgN8RF/ckYDD3hWrFZr740UFMLsupci5XBuY9nEHCldLrzYJr4Cn6zFa/zvt7/In6WLPTq4WMLRv8ekpW5zPTzpMnVTTgdUCHGBezIs8/GVutY2B1rfPBp8pcp5a5HkZfmJsB1RDKfZ5bGIewlqisDVMlJmyD20jZS+vE4lfBMmaIzcWeNdMHh0052jzSN3tmyfbsxe0JqQ3zY9s9uN0SO/pZpMFgUrOu06U6gAJCD0f+H/GLTz3xMjCW27UZ34cqvF6Jp4n7mKjOlAakVYi/+OoECmu95uP2jB7UQaG+KiD3FHByJjvU5s3s6rNDaEJ5jH1E5g6yJEM2dOzkICPtBNTrwUGWJV/+2lXUwt4lzYpjjHLZH4ZpHnEDBIwmWxic19MD+3DA+mYzmAWLyMmhb8jBwdC4sy7Nt3IZwlaKJ3+Wgpf0HEapfOhfSBXa1wLH9hvO2Ybl5oUDKQyDum0kjwVTdlQFC8UNkFgGxHZZFcPF5VPTpqwUxga0f2Q0QYHAFXiMKF52fhDsLw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(10067099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DKHs51GnJMlZKL1Z+yj4P98ZcxLjlf3nmrns3djTC+NVB/FdIfU6ojwzzfVAw1HocExLI6DKrdJK15TfwznPfH9x062sImDoMHbdB5wFPCKuql1dNHJUGVUiiI4B7gfTmzAKn6FuPc2V6FUFfJSHiL+FtN/K/SHZYWUprUwZDiPoeU+b9WMhDz5LsK5U6U3nvRRhK5fWKaz2E5znHpUBIgfnoGdaOtKMSKbMOAYLj/ZPAy6VX0y0MgiDoaY+ORV1m0SkmBnzxr9WjgbblDPD0EdgRgmDX7ErVTs9tAPhUMJj8X+U6QpK/23NIu0Heuc0aePwp2hWoFiKEyxCOojx5E7cSOqcRiBFQmfd5fnvIZBDhwvRvD+3pFlkBleIZh1ElFzjBYCh+9EP/xCZ8YDEghV9A7hsHaWPyhmrEbgxy111kS40PYqhzpiolYjoUOqI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:57:31.8378 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 23be6871-0336-42bc-4d1c-08df562ea954
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8576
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

With VCN some codecs can be fused out of the hardware depending on
license requirements. This needs to be accurately reported to userspace
so that userspace knows what can be decoded or not.

Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 75cbe0d90bd1..4869b3b85faa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -643,6 +643,18 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
 	return 0;
 }
 
+static bool amdgpu_video_codec_disabled(struct amdgpu_device *adev, u32 codec_idx)
+{
+	struct amdgpu_ip_block *ip_block;
+
+	/* UVD/VCE based ASICs don't have a fuse mask */
+	ip_block = amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_VCN);
+	if (ip_block && ip_block->status.valid)
+		return amdgpu_vcn_codec_disabled(adev, codec_idx);
+
+	return false;
+}
+
 /*
  * Userspace get information ioctl
  */
@@ -1366,6 +1378,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		for (i = 0; i < codecs->codec_count; i++) {
 			int idx = codecs->codec_array[i].codec_type;
 
+			if (amdgpu_video_codec_disabled(adev, idx))
+				continue;
+
 			switch (idx) {
 			case AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG2:
 			case AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG4:
-- 
2.56.1

