Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E83606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kY+fvbx0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB73D112EA6;
	Fri,  4 Dec 2026 10:54:36 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012022.outbound.protection.outlook.com
 [40.93.195.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91A80112EA6
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:54:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fTsGauTiTI5P1yQ8h3/3JCkey+0R87OiRvdDW7u4abvllUCySt70wDLH14hKn9uHqabqfpRVlXJae8KtYsTq+jIXAP1gluiZdVFICZKP+xX4dRTrwcjzp/crVAl8kBmOXYpEx+c6KIB9ej28IOJe8bf6Tdv8nt6K/iys33d9F1gikNkN+AzIRQPf822jSIftZCFsinxqwXEXZKoyuCV6yIGIVYf0ZQeQO5b1iHZ4tLqOHqLuBEvcitGQO2+8YrgjYUrvREEHO/OX6XL9TTp/k5VLRFQewS3iQRmGS7VVXIqscgy9hHhXRBVPURQH9YRc2zmN7IqB3zLWtj+u0Wo3jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gQOmjLK3gDD+ywT2zRfqQzm9jBj15MsoPuxGSQranYs=;
 b=AcFUJTQoyNDqCC3XMkDqFTVBryF1KqBn5WJibfogDYeoUIKCjCUkz1SMIPSApF7ODk6AWbpbYegzcjBfWyc2xy0ilRVJd7R/7ih3NDjmbZi9aUZ0G65wuBrORVlBjbybSAzTDYla9xkexvLT2agoJd4aycuyW1ERF+5GqkLn/4G516+mbThreQh+1VZ+P+402/Y/paQE6HykUyxBgL5+KF/ZxGUrNux7UrN+jGK7yHOG3SFJxNaMBRpZboUujFiTx6Kjlvs/9IEO+P1jRF+6YEIUXhULpYuHpGXGSBdPyf2ItZqTZFzqVvsXl4nI0Z3TfhQf9eJBJHACJCO45ODutg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gQOmjLK3gDD+ywT2zRfqQzm9jBj15MsoPuxGSQranYs=;
 b=kY+fvbx0vQ/HYQSwZLPk9VWVKyynGzCGpgTbZW9hX4HqX1fEqEIl6GAidbFOsq6WORD03QpjsTXUQ/QsiTJHUDCPpfPivyXKlryABiUj2tV3wO+5bKbMZl9AfW5imo11KE0rSkdWbnsOWwLU+F62k7k2tMN0C6Pfg7Q0lue7nho=
Received: from MW4PR04CA0093.namprd04.prod.outlook.com (2603:10b6:303:83::8)
 by SN7PR12MB7227.namprd12.prod.outlook.com (2603:10b6:806:2aa::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:54:24 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::63) by MW4PR04CA0093.outlook.office365.com
 (2603:10b6:303:83::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:54:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:54:22 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:22 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:21 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:54:20 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 14/34] drm/amd/sriov: add IOVM PSP command helpers
Date: Fri, 4 Dec 2026 18:54:20 +0800
Message-ID: <b1e9a8bf8a49fdb5a572399c00171d0e0e99b13b.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|SN7PR12MB7227:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bc06f37-acd2-4bca-6e9c-08df51f4f4c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|11063799006|22082099003|18002099003|3023799007|56012099006|261022105027099003|10067099003|261022075727099003|261102123227099003|261022113327099003|261026140227099003|261022115727099003|261026121527099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 3o/2oN04TJ/QFdVjsOvSAPcN0ReD0m2S+RR3wnU4STFJJShmhqEi6T2dsSzLeBDVtnXN5dZBrcqxZl1QHCqJu95Z2lPnDXBjbaBYxjhdFqDk1XWK1OjVcCz24s9kHeLwVe4DQ2xNf8mxaEP/t20LJhJYOh+8gyrSZeIXjO5G5UMzyINz9ZLA9zZ7JgDzwLuNHKyDyx6huw0SEc1Hq5USJvV2HhJzsBc+YUdUUZkp/2bRIP+gu4YjpmU3rx6Mw8n1RyYiJd/8EiunX0ATETAQdNIhR7AazfR9BWiFWePH54P3trKV+Og7upH2sq3RmpQ6HUqDW8gIo0zkBC4sbA55qy9f8/JTGfL8emRQEGUAu95cBIIZwLvZTqnhkTe6zbruUgiXW6lmt3d5LVovREgHSY4FHCoJoJ0gH5mtFl0QVaFqHw+dMpffaK5wfP+00EP61JarOCyChuJpqFKR8G/afFb8VHNJEIXTgr8rnLLA6gxV6D/c09z4OcL8QuSoaSrMMjYKblZb6Vku6T9HRvQ40agJcapRs9m9pwGNniHEBfq/Qu5Q/tfwfFBvZzdjqPDd7Q4C9D73WqXOGmlvlVYgk5miJdkLNNKfalo6z7ZHXo/ifaTsgTkYLyAv+GognAVwaM9Ztz9bdhUmlEXYeSwCJfxz/2U+Jv+sZ863lruKqhygHagM7V5Dr3+jXtiwH9sGk701cRV+jZW00U8FCEoq6g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(11063799006)(22082099003)(18002099003)(3023799007)(56012099006)(261022105027099003)(10067099003)(261022075727099003)(261102123227099003)(261022113327099003)(261026140227099003)(261022115727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Z5Wz4ODz+GkE2sBYMcFOaNp8F5AoU51TegFh/QhFroXpP6otSeb5vN7K6lIinsgvhVOls9tlfA+shMuf17di4kETD+TDyooP4Yxlq0tJItotQjpDgksydokjhBOSgG3EAGeXnqGXZZi4hoefcjxexfFPguE6EcBVfWOVqbTp8KXODgR1YPJShmQJD6qsVxkJjT2XscHtOKuFWkpAumVgJYTqIZtU7X9aV3I5UclZtxjKZANSv030dYI7v565JzRFtdG+Nwfq1EZuYk8yImrV+ixxktRzz9aZKkG/PSWrRuLPJOgbTGF4rUE5E+7RTzaqeoJ5+4c7bra/SRw3Sh/kPTpCVcRwEBBer5X25pi13ZBvN1wt/GslfzK9VnlPCwI/c9X/9tO1MRIrsxULm0KT8q9C/wj9rAMZ+0FJafcKtg44ylhwu+mgyHMxzCpHfHCX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:54:22.8960 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bc06f37-acd2-4bca-6e9c-08df51f4f4c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7227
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add SR-IOV IOVM command helpers for GPUIOV, VF access, framebuffer
assignment and FFBM map/query operations.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile     |   1 +
 drivers/gpu/drm/amd/sriov/sriov_iovm.c | 715 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_iovm.h | 111 ++++
 3 files changed, 827 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_iovm.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_iovm.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 1812323d01b0..4fd54bced392 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -26,3 +26,4 @@
 AMD_SRIOV_FILES :=
 
 AMD_SRIOV_FILES += ../sriov/sriov.o
+AMD_SRIOV_FILES += ../sriov/sriov_iovm.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.c b/drivers/gpu/drm/amd/sriov/sriov_iovm.c
new file mode 100644
index 000000000000..ceb77b9b1ee4
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.c
@@ -0,0 +1,715 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "amdgpu.h"
+#include "amdgpu_psp.h"
+#include "sriov_iovm.h"
+
+struct sriov_iovm_drv_gpuiov_command {
+	u32 version;
+	union {
+		struct {
+			u32 xcd_bitmask;
+			u32 vf_id;
+			u32 next_vf_id;
+			u32 gpuiov_cmd;
+			u32 resp_buf_addr_hi;
+			u32 resp_buf_addr_lo;
+			u32 resp_buf_size;
+			u32 mmsch_bitmask;
+			u32 reserved[8];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_gpuiov_query_status_command {
+	u32 version;
+	union {
+		struct {
+			u32 xcd_bitmask;
+			u32 resp_buf_addr_hi;
+			u32 resp_buf_addr_lo;
+			u32 resp_buf_size;
+			u32 mmsch_bitmask;
+			u32 reserved[11];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_gpuiov_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 num_xcd;
+			u32 num_mmsch;
+			u32 padding[5];
+			u32 gpuiov_resp[1];
+		} v1_0;
+		u32 reserved[8];
+	};
+};
+
+struct sriov_iovm_drv_ffbm_config_command {
+	u32 version;
+	union {
+		struct {
+			u32 tlb_page_size;
+			u32 reserved[15];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_gpuiov_set_vf_fb_command {
+	u32 version;
+	union {
+		struct {
+			u32 vf_id;
+			u32 fb_offset;
+			u32 fb_size;
+			u32 reserved[13];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_ffbm_common_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	u32 reserved[5];
+};
+
+struct sriov_iovm_drv_ffbm_init_command {
+	u32 version;
+	union {
+		struct {
+			u32 total_fb_size_hi;
+			u32 total_fb_size_lo;
+			u32 reserved_pool_size_hi;
+			u32 reserved_pool_size_lo;
+			u32 padding[12];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_ffbm_init_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 available_fb_size_hi;
+			u32 available_fb_size_lo;
+			u32 padding[3];
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_gpuiov_set_vf_fb_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 status;
+			u32 reserved[4];
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_vf_access_command {
+	u32 version;
+	union {
+		struct {
+			u32 vf_id;
+			u32 access_mode;
+			u32 reserved[14];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_vf_access_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 status;
+			u32 reserved[4];
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_ffbm_map_vf_command {
+	u32 version;
+	union {
+		struct {
+			u32 vf_id;
+			u32 size_hi;
+			u32 size_lo;
+			u32 permission;
+			u32 fragment;
+			u32 padding[11];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_ffbm_map_vf_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 gpa_base_hi;
+			u32 gpa_base_lo;
+			u32 spa_base_hi;
+			u32 spa_base_lo;
+			u32 padding[1];
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_ffbm_unmap_vf_command {
+	u32 version;
+	union {
+		struct {
+			u32 vf_id;
+			u32 gpa_hi;
+			u32 gpa_lo;
+			u32 size_hi;
+			u32 size_lo;
+			u32 padding[11];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_ffbm_unmap_vf_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 unmapped_hi;
+			u32 unmapped_lo;
+			u32 padding[3];
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_ffbm_gpa_to_spa_command {
+	u32 version;
+	union {
+		struct {
+			u32 vf_id;
+			u32 gpa_hi;
+			u32 gpa_lo;
+			u32 padding[13];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_ffbm_gpa_to_spa_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 spa_hi;
+			u32 spa_lo;
+			u32 permission;
+			u32 fragment;
+			u32 valid;
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_ffbm_query_vf_mappings_command {
+	u32 version;
+	union {
+		struct {
+			u32 vf_id;
+			u32 buf_addr_hi;
+			u32 buf_addr_lo;
+			u32 buf_size;
+			u32 padding[12];
+		} v1_0;
+		u32 padding[16];
+	};
+	u32 reserved[15];
+};
+
+struct sriov_iovm_drv_ffbm_query_vf_mappings_resp {
+	u32 version;
+	u32 size;
+	u32 result;
+	union {
+		struct {
+			u32 num_entries;
+			u32 padding[4];
+		} v1_0;
+		u32 reserved[5];
+	};
+};
+
+struct sriov_iovm_drv_ffbm_pteb_serial {
+	u32 gpa_hi;
+	u32 gpa_lo;
+	u32 spa_hi;
+	u32 spa_lo;
+	u32 size_hi;
+	u32 size_lo;
+	u32 permission;
+	u32 fragment;
+	u8 type;
+	u8 applied;
+	u8 reserved[3];
+};
+
+#define SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE \
+	(SRIOV_FFBM_MAP_ENTRY_MAX_COUNT * \
+	 sizeof(struct sriov_iovm_drv_ffbm_pteb_serial))
+
+int sriov_iovm_drv_submit(struct amdgpu_device *adev, u32 command_id,
+			  const void *cmd_buf, size_t cmd_size,
+			  struct psp_gfx_resp *resp)
+{
+	int r;
+
+	if (!adev)
+		return -EINVAL;
+	if (!adev->psp.iovm_enabled) {
+		dev_dbg(adev->dev,
+			"SR-IOV IOVM: command=0x%x skipped because iovm_drv is disabled\n",
+			command_id);
+		return -EOPNOTSUPP;
+	}
+
+	r = psp_iovm_drv_submit_cmd(&adev->psp, SRIOV_IOVM_DRV_INTF_VERSION,
+				    command_id, cmd_buf, cmd_size, resp);
+	if (r || !resp)
+		return r;
+
+	if (resp->status == TEE_ERROR_NOT_SUPPORTED ||
+	    resp->status == PSP_ERR_UNKNOWN_COMMAND) {
+		adev->psp.iovm_enabled = false;
+		return -EOPNOTSUPP;
+	}
+	if (resp->status) {
+		dev_err(adev->dev,
+			"SR-IOV IOVM: command=0x%x failed with PSP status=0x%x\n",
+			command_id, resp->status);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+int sriov_iovm_drv_gpuiov_cmd(struct amdgpu_device *adev, u32 xcd_bitmask,
+			      u32 mmsch_bitmask, u32 vf_id, u32 next_vf_id,
+			      u32 gpuiov_cmd, u64 resp_mc_addr,
+			      void *resp_cpu_addr, u32 resp_size,
+			      u32 timeout_us)
+{
+	struct sriov_iovm_drv_gpuiov_command cmd = { 0 };
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	if (!adev || !resp_mc_addr || !resp_cpu_addr || !resp_size)
+		return -EINVAL;
+	if (!adev->psp.iovm_enabled)
+		return -EOPNOTSUPP;
+
+	memset(resp_cpu_addr, 0, resp_size);
+	cmd.version = SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.xcd_bitmask = xcd_bitmask;
+	cmd.v1_0.next_vf_id = next_vf_id;
+	cmd.v1_0.gpuiov_cmd = gpuiov_cmd;
+	cmd.v1_0.resp_buf_addr_hi = upper_32_bits(resp_mc_addr);
+	cmd.v1_0.resp_buf_addr_lo = lower_32_bits(resp_mc_addr);
+	cmd.v1_0.resp_buf_size = resp_size;
+	cmd.v1_0.mmsch_bitmask = mmsch_bitmask;
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_GPUIOV_CMD,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV IOVM GPUIOV: cmd submit failed vf=%u cmd=0x%x r=%d\n",
+			 vf_id, gpuiov_cmd, r);
+		return r;
+	}
+	if (psp_resp.status)
+		return -EIO;
+
+	return 0;
+}
+
+int sriov_iovm_drv_gpuiov_status(struct amdgpu_device *adev, u32 xcd_bitmask,
+				 u32 mmsch_bitmask, u64 resp_mc_addr,
+				 void *resp_cpu_addr, u32 resp_size)
+{
+	struct sriov_iovm_drv_gpuiov_query_status_command cmd = { 0 };
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	if (!adev || !resp_mc_addr || !resp_cpu_addr || !resp_size)
+		return -EINVAL;
+	if (!adev->psp.iovm_enabled)
+		return -EOPNOTSUPP;
+
+	memset(resp_cpu_addr, 0, resp_size);
+	cmd.version = SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION;
+	cmd.v1_0.xcd_bitmask = xcd_bitmask;
+	cmd.v1_0.resp_buf_addr_hi = upper_32_bits(resp_mc_addr);
+	cmd.v1_0.resp_buf_addr_lo = lower_32_bits(resp_mc_addr);
+	cmd.v1_0.resp_buf_size = resp_size;
+	cmd.v1_0.mmsch_bitmask = mmsch_bitmask;
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_GPUIOV_STATUS,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV IOVM GPUIOV: status submit failed r=%d\n", r);
+		return r;
+	}
+	if (psp_resp.status)
+		return -EIO;
+
+	return 0;
+}
+
+int sriov_iovm_drv_ffbm_config(struct amdgpu_device *adev, u32 tlb_page_size)
+{
+	struct sriov_iovm_drv_ffbm_config_command cmd = { 0 };
+	struct sriov_iovm_drv_ffbm_common_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
+	cmd.v1_0.tlb_page_size = tlb_page_size;
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_CONFIG,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		return r;
+
+	resp = (struct sriov_iovm_drv_ffbm_common_resp *)&psp_resp.uresp;
+
+	return resp->result == SRIOV_IOVM_DRV_CMD_SUCCESS ? 0 : -EIO;
+}
+
+int sriov_iovm_drv_ffbm_init(struct amdgpu_device *adev,
+			     u64 total_fb_size, u64 reserved_pool_size,
+			     u64 *available_out)
+{
+	struct sriov_iovm_drv_ffbm_init_command cmd = { 0 };
+	struct sriov_iovm_drv_ffbm_init_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
+	cmd.v1_0.total_fb_size_hi = upper_32_bits(total_fb_size);
+	cmd.v1_0.total_fb_size_lo = lower_32_bits(total_fb_size);
+	cmd.v1_0.reserved_pool_size_hi = upper_32_bits(reserved_pool_size);
+	cmd.v1_0.reserved_pool_size_lo = lower_32_bits(reserved_pool_size);
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_INIT,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		return r;
+
+	resp = (struct sriov_iovm_drv_ffbm_init_resp *)&psp_resp.uresp;
+	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
+		return -EIO;
+
+	if (available_out)
+		*available_out = ((u64)resp->v1_0.available_fb_size_hi << 32) |
+				 resp->v1_0.available_fb_size_lo;
+
+	return 0;
+}
+
+int sriov_iovm_drv_gpuiov_set_vf_fb(struct amdgpu_device *adev, u32 vf_id,
+				    u32 fb_offset, u32 fb_size)
+{
+	struct sriov_iovm_drv_gpuiov_set_vf_fb_command cmd = { 0 };
+	struct sriov_iovm_drv_gpuiov_set_vf_fb_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	if (!adev || vf_id >= adev->num_vfs)
+		return -EINVAL;
+	if (!adev->psp.iovm_enabled)
+		return -EOPNOTSUPP;
+
+	cmd.version = SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.fb_offset = fb_offset;
+	cmd.v1_0.fb_size = fb_size;
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_GPUIOV_SET_VF_FB,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV IOVM GPUIOV: set_vf_fb submit failed vf=%u r=%d\n",
+			 vf_id, r);
+		return r;
+	}
+
+	resp = (struct sriov_iovm_drv_gpuiov_set_vf_fb_resp *)&psp_resp.uresp;
+	if (psp_resp.status || resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS ||
+	    resp->v1_0.status != SRIOV_IOVM_DRV_CMD_SUCCESS)
+		return -EIO;
+
+	return 0;
+}
+
+int sriov_iovm_drv_vf_access(struct amdgpu_device *adev, u32 vf_id,
+			     u32 access_mode)
+{
+	struct sriov_iovm_drv_vf_access_command cmd = { 0 };
+	struct sriov_iovm_drv_vf_access_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	if (!adev || vf_id >= adev->num_vfs || !access_mode)
+		return -EINVAL;
+	if (!adev->psp.iovm_enabled)
+		return -EOPNOTSUPP;
+
+	cmd.version = SRIOV_IOVM_DRV_VF_ACCESS_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.access_mode = access_mode;
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_VF_ACCESS,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		return r;
+
+	resp = (struct sriov_iovm_drv_vf_access_resp *)&psp_resp.uresp;
+	if (psp_resp.status || resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS ||
+	    resp->v1_0.status != SRIOV_IOVM_DRV_CMD_SUCCESS)
+		return -EIO;
+
+	return 0;
+}
+
+int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
+			       u64 size, u32 permission, u32 fragment,
+			       u64 *gpa_base_out, u64 *spa_base_out)
+{
+	struct sriov_iovm_drv_ffbm_map_vf_command cmd = { 0 };
+	struct sriov_iovm_drv_ffbm_map_vf_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.size_hi = upper_32_bits(size);
+	cmd.v1_0.size_lo = lower_32_bits(size);
+	cmd.v1_0.permission = permission;
+	cmd.v1_0.fragment = fragment;
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_MAP_VF,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		return r;
+
+	resp = (struct sriov_iovm_drv_ffbm_map_vf_resp *)&psp_resp.uresp;
+	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
+		return -EIO;
+
+	if (gpa_base_out)
+		*gpa_base_out = ((u64)resp->v1_0.gpa_base_hi << 32) |
+				resp->v1_0.gpa_base_lo;
+	if (spa_base_out)
+		*spa_base_out = ((u64)resp->v1_0.spa_base_hi << 32) |
+				resp->v1_0.spa_base_lo;
+
+	return 0;
+}
+
+int sriov_iovm_drv_ffbm_unmap_vf(struct amdgpu_device *adev, u32 vf_id,
+				 u64 gpa, u64 size, u64 *unmapped_out)
+{
+	struct sriov_iovm_drv_ffbm_unmap_vf_command cmd = { 0 };
+	struct sriov_iovm_drv_ffbm_unmap_vf_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.gpa_hi = upper_32_bits(gpa);
+	cmd.v1_0.gpa_lo = lower_32_bits(gpa);
+	cmd.v1_0.size_hi = upper_32_bits(size);
+	cmd.v1_0.size_lo = lower_32_bits(size);
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_UNMAP_VF,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		return r;
+
+	resp = (struct sriov_iovm_drv_ffbm_unmap_vf_resp *)&psp_resp.uresp;
+	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
+		return -EIO;
+
+	if (unmapped_out)
+		*unmapped_out = ((u64)resp->v1_0.unmapped_hi << 32) |
+				resp->v1_0.unmapped_lo;
+
+	return 0;
+}
+
+int sriov_iovm_drv_ffbm_gpa_to_spa(struct amdgpu_device *adev, u32 vf_id,
+				   u64 gpa, u64 *spa_out,
+				   u32 *permission_out, u32 *fragment_out,
+				   u32 *valid_out)
+{
+	struct sriov_iovm_drv_ffbm_gpa_to_spa_command cmd = { 0 };
+	struct sriov_iovm_drv_ffbm_gpa_to_spa_resp *resp;
+	struct psp_gfx_resp psp_resp = { 0 };
+	int r;
+
+	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.gpa_hi = upper_32_bits(gpa);
+	cmd.v1_0.gpa_lo = lower_32_bits(gpa);
+
+	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_GPA_TO_SPA,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		return r;
+
+	resp = (struct sriov_iovm_drv_ffbm_gpa_to_spa_resp *)&psp_resp.uresp;
+	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
+		return -EIO;
+
+	if (spa_out)
+		*spa_out = ((u64)resp->v1_0.spa_hi << 32) |
+			   resp->v1_0.spa_lo;
+	if (permission_out)
+		*permission_out = resp->v1_0.permission;
+	if (fragment_out)
+		*fragment_out = resp->v1_0.fragment;
+	if (valid_out)
+		*valid_out = resp->v1_0.valid;
+
+	return 0;
+}
+
+int sriov_iovm_drv_ffbm_query_vf_mappings(struct amdgpu_device *adev,
+					  u32 vf_id,
+					  struct sriov_vf_ffbm_map_list *list)
+{
+	struct sriov_iovm_drv_ffbm_query_vf_mappings_command cmd = { 0 };
+	struct sriov_iovm_drv_ffbm_query_vf_mappings_resp *resp;
+	struct sriov_iovm_drv_ffbm_pteb_serial *serial;
+	struct amdgpu_bo *bo = NULL;
+	struct psp_gfx_resp psp_resp = { 0 };
+	void *cpu_addr = NULL;
+	u64 gpu_addr = 0;
+	u32 num_entries;
+	int i;
+	int r;
+
+	if (!list)
+		return -EINVAL;
+
+	memset(list, 0, sizeof(*list));
+
+	r = amdgpu_bo_create_kernel(adev, SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE,
+				    PAGE_SIZE, AMDGPU_GEM_DOMAIN_VRAM |
+				    AMDGPU_GEM_DOMAIN_GTT, &bo, &gpu_addr,
+				    &cpu_addr);
+	if (r)
+		return r;
+
+	memset(cpu_addr, 0, SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE);
+	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
+	cmd.v1_0.vf_id = vf_id;
+	cmd.v1_0.buf_addr_hi = upper_32_bits(gpu_addr);
+	cmd.v1_0.buf_addr_lo = lower_32_bits(gpu_addr);
+	cmd.v1_0.buf_size = SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE;
+
+	r = sriov_iovm_drv_submit(adev,
+				  SRIOV_IOVM_DRV_CMD_FFBM_QUERY_VF_MAPPINGS,
+				  &cmd, sizeof(cmd), &psp_resp);
+	if (r)
+		goto out_free;
+
+	resp = (struct sriov_iovm_drv_ffbm_query_vf_mappings_resp *)
+		&psp_resp.uresp;
+	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS) {
+		r = -EIO;
+		goto out_free;
+	}
+
+	serial = cpu_addr;
+	num_entries = min_t(u32, resp->v1_0.num_entries,
+			    SRIOV_FFBM_MAP_ENTRY_MAX_COUNT);
+	list->ffbm_enabled = true;
+	list->count = num_entries;
+
+	for (i = 0; i < num_entries; i++) {
+		list->entry[i].gpa = ((u64)serial[i].gpa_hi << 32) |
+				     serial[i].gpa_lo;
+		list->entry[i].spa = ((u64)serial[i].spa_hi << 32) |
+				     serial[i].spa_lo;
+		list->entry[i].size = ((u64)serial[i].size_hi << 32) |
+				      serial[i].size_lo;
+		list->entry[i].permission = serial[i].permission;
+		list->entry[i].fragment = serial[i].fragment;
+		list->entry[i].type = serial[i].type;
+		list->entry[i].applied = serial[i].applied;
+	}
+
+out_free:
+	amdgpu_bo_free_kernel(&bo, &gpu_addr, &cpu_addr);
+	return r;
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.h b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
new file mode 100644
index 000000000000..e2437354c8c0
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
@@ -0,0 +1,111 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __SRIOV_IOVM_H__
+#define __SRIOV_IOVM_H__
+
+#include <linux/bits.h>
+#include <linux/types.h>
+
+struct amdgpu_device;
+struct psp_gfx_resp;
+
+#define SRIOV_IOVM_DRV_INTF_VERSION	0x00000001
+#define SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION	0x00000001
+#define SRIOV_IOVM_DRV_VF_ACCESS_CMD_VERSION	0x00000001
+#define SRIOV_IOVM_DRV_FFBM_CMD_VERSION	0x00000001
+
+#define SRIOV_IOVM_DRV_CMD_GPUIOV_SET_VF_FB	0x01000003
+#define SRIOV_IOVM_DRV_CMD_GPUIOV_CMD		0x01000001
+#define SRIOV_IOVM_DRV_CMD_GPUIOV_STATUS	0x01000002
+#define SRIOV_IOVM_DRV_CMD_VF_ACCESS		0x02000001
+#define SRIOV_IOVM_DRV_CMD_FFBM_CONFIG	0x03000001
+#define SRIOV_IOVM_DRV_CMD_FFBM_INIT	0x03000004
+#define SRIOV_IOVM_DRV_CMD_FFBM_MAP_VF		0x03000005
+#define SRIOV_IOVM_DRV_CMD_FFBM_UNMAP_VF	0x03000006
+#define SRIOV_IOVM_DRV_CMD_FFBM_GPA_TO_SPA	0x03000007
+#define SRIOV_IOVM_DRV_CMD_FFBM_QUERY_VF_MAPPINGS	0x0300000b
+#define SRIOV_IOVM_DRV_CMD_SUCCESS	0x00000000
+
+#define SRIOV_IOVM_DRV_VF_MMR_READ_ACCESS_MASK	BIT(0)
+#define SRIOV_IOVM_DRV_VF_MMR_WRITE_ACCESS_MASK	BIT(1)
+#define SRIOV_IOVM_DRV_VF_FB_DISABLE_MASK		BIT(25)
+#define SRIOV_IOVM_DRV_VF_FB_ENABLE_MASK		BIT(26)
+#define SRIOV_IOVM_DRV_VF_DOORBELL_DISABLE_MASK	BIT(27)
+#define SRIOV_IOVM_DRV_VF_DOORBELL_ENABLE_MASK	BIT(28)
+#define SRIOV_IOVM_DRV_VF_MMR_RANGE_ACCESS_MASK	BIT(30)
+#define SRIOV_IOVM_DRV_VF_MMR_FULL_ACCESS_MASK	BIT(31)
+
+#define SRIOV_FFBM_MAP_ENTRY_MAX_COUNT	256
+
+struct sriov_ffbm_map_entry {
+	u64 gpa;
+	u64 spa;
+	u64 size;
+	u32 permission;
+	u32 fragment;
+	u8 type;
+	u8 applied;
+};
+
+struct sriov_vf_ffbm_map_list {
+	u32 count;
+	bool ffbm_enabled;
+	struct sriov_ffbm_map_entry
+		entry[SRIOV_FFBM_MAP_ENTRY_MAX_COUNT];
+};
+
+int sriov_iovm_drv_submit(struct amdgpu_device *adev, u32 command_id,
+			  const void *cmd_buf, size_t cmd_size,
+			  struct psp_gfx_resp *resp);
+int sriov_iovm_drv_ffbm_config(struct amdgpu_device *adev, u32 tlb_page_size);
+int sriov_iovm_drv_ffbm_init(struct amdgpu_device *adev,
+			     u64 total_fb_size, u64 reserved_pool_size,
+			     u64 *available_out);
+int sriov_iovm_drv_gpuiov_set_vf_fb(struct amdgpu_device *adev, u32 vf_id,
+				    u32 fb_offset, u32 fb_size);
+int sriov_iovm_drv_gpuiov_cmd(struct amdgpu_device *adev, u32 xcd_bitmask,
+			      u32 mmsch_bitmask, u32 vf_id, u32 next_vf_id,
+			      u32 gpuiov_cmd, u64 resp_mc_addr,
+			      void *resp_cpu_addr, u32 resp_size,
+			      u32 timeout_us);
+int sriov_iovm_drv_gpuiov_status(struct amdgpu_device *adev, u32 xcd_bitmask,
+				 u32 mmsch_bitmask, u64 resp_mc_addr,
+				 void *resp_cpu_addr, u32 resp_size);
+int sriov_iovm_drv_vf_access(struct amdgpu_device *adev, u32 vf_id,
+			     u32 access_mode);
+int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
+			       u64 size, u32 permission, u32 fragment,
+			       u64 *gpa_base_out, u64 *spa_base_out);
+int sriov_iovm_drv_ffbm_unmap_vf(struct amdgpu_device *adev, u32 vf_id,
+				 u64 gpa, u64 size, u64 *unmapped_out);
+int sriov_iovm_drv_ffbm_gpa_to_spa(struct amdgpu_device *adev, u32 vf_id,
+				   u64 gpa, u64 *spa_out,
+				   u32 *permission_out, u32 *fragment_out,
+				   u32 *valid_out);
+int sriov_iovm_drv_ffbm_query_vf_mappings(struct amdgpu_device *adev,
+					  u32 vf_id,
+					  struct sriov_vf_ffbm_map_list *list);
+
+#endif
-- 
2.34.1

