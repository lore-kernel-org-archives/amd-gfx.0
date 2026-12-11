Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBD1606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XCi3Bpy7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 435F310F13D;
	Sun, 13 Dec 2026 13:11:01 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012017.outbound.protection.outlook.com [40.107.209.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A99110F150
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:10:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u6G+tKLuIwhGhOxLPjZsh/pKHOzN3kUJI4a4GrYxPPML3jKGNblx8cLtG/XWpfnd5ljPhOe2wL4CnRUptamEIxt8x4+dHDkCWM9OXFFzvwzyqu/Mh+nUsLzS1zTsxrZpWgFXGArFd4zcSilHxD1mmDbQ6rfobpPrHyhhh95pUYwDKObkvwQD0+Mew/CkryULPLogj1fywHJZB/AkYLR8JG7Ft2IqKWQAuL1ZZEnVu4kPisTRbFhQUALvaMMH09+xRJb8SCqF/rrOqw+u00530YotTJ0OhuGLTMSDyohHsAe7xlSg8hRhK31LLPZlt/4QujD/myYJYKFNXdVagf0udg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kAzPQsIXeZnW3FDUV1xQFLvXQStpuFZxtthcXpEbxeE=;
 b=JNhFRhCRh+IsGn2U7cseiVkp2eW/Y7nXTETOxPvAF9GKFFwKbNMSVS18AjekQe/xXCxKv81SJfkBtKwxIZ54NyYS3HkC313mUNvlxD4JaNRk0/NwzuzPCRDJ37uxTsnLheZFAgY2DR7p/hQvHZy15L8BOEwJ4TSNm11fOZeOyHFwiAtDuYBaEpBY+cglavIKFdyxRSggV7+F67nmSUBqrubu0N6SZ72xd2qgHCmfUDHH2ijrJRjbQsLa4hvUN/po+MyebqzlxKiT0+yZeCuJvUo2tB0S/jNDhobs++6SE437FJ0l99h72WgEEEx25fBucTQ2zIYpsEkJrDe9Vo7dpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kAzPQsIXeZnW3FDUV1xQFLvXQStpuFZxtthcXpEbxeE=;
 b=XCi3Bpy7A1XjqGGE6+LtDaW4o8RvvATmwONUwPoASI4mCrWrmtMSj86lRhRSoRU/qMWE7S069BFWyidzKggRlpFpeXHTjoAXCLgRY2m4z/EaQNUfdzwPHNUKUF7KDWDb0cLnd25QZbb4cNv4nZjPU5Etwz182LRBfG0HYEMlb0E=
Received: from CH2PR17CA0007.namprd17.prod.outlook.com (2603:10b6:610:53::17)
 by IA1PR12MB7494.namprd12.prod.outlook.com (2603:10b6:208:41a::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:10:46 +0000
Received: from CH3PEPF0002457E.namprd04.prod.outlook.com
 (2603:10b6:610:53:cafe::d) by CH2PR17CA0007.outlook.office365.com
 (2603:10b6:610:53::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 13:10:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH3PEPF0002457E.mail.protection.outlook.com (10.167.252.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:46 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:32:10 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v4 3/9] drm/amdgpu: add NVE v0.5 register headers,
 IH source IDs and PSP firmware types
Date: Fri, 11 Dec 2026 13:31:21 -0500
Message-ID: <20261211183129.3936196-4-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261211183129.3936196-1-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457E:EE_|IA1PR12MB7494:EE_
X-MS-Office365-Filtering-Correlation-Id: 08593cc6-e7a6-46b1-b8a9-08df591a8033
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|261021121427099003|261022113327099003|261022115727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|3023799007|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: nm5ytrKXLrIftcBZuO772duSbPUibJXvR23L4nm//3BGiaU9W7dKVB1fq/TNxxVaYGN1vKVkVbL4gTTZoOZ3AO0QSvxhOl8PAAf6m924jg5a8pvY5C81uaT5olsXicGEnrOL9hvs7kPNyDcNf7U4H6Xwlw1HHou59qa35MXFPYaKwLBElsaKBrXjMTheG4JJkFQ+KgEKF4tjqMfbwpgjudKTPFRCbQe3zVrPWKDD6IK6SK7qKT7Pbko6LNWuLcwLe8uyRIwnHTpruUTAK9ptwlWFmzMbrGLmsk0KNlJ54mf4zsCO1DirPU0gmDBQPZ3Ur7IpS9zBIuBtAmSdtagatLxM90tP9twvYDrmhXE2KMXvHPDTYRQFEdZ9mke/GGEVo02OhfJ+Oy3oeHUuFimf8iAbNZg1+62rfC+sW/xr/8GIEJGD8EyvRm0mdAyvxD3qIOr+Sd7aIyPE7Jo4ikhyYv/O4Zr5eAQo4/CkbeMvDIeQYnScp8F5RBPDVlAiIK9APBrz5rpHKctM0oMMSqr6KYkGIuOZdmqJrOyoyO3lY05VFhO7yZPCcMCcWaGGiXs5OY/Wsh2UWI9LEwQjVmZ8a/9pLFokb1KdnKujU9H5gUVpZ1B+ddBX81rW25apFG83dT7htlvjl0Q22LHrcANXmKmWl2Xn1r9tYPyehGCd5KejGJw4Yd0vtmV2sT0YPhOjT21rO40YmP4KIpbddMj2gA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(261021121427099003)(261022113327099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(3023799007)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N8qz9kbGQ8LH6PUelhSrtFm2M+/8TZYeWeVjMNXDnZ+hlAoG2a5fv9pdoK0WiiN4/ugYfV7HUoNaDIm8RP+wnY5pKGD1/n8BrDqMHCbi1I000z9cX+P8OBBrk0BhWOQpSZmX0edEBr63/Oko6+M8InZ1rqPChkjH2jdXXNrU8CaBcRcg3WeXT/2/iX3J/OdSLGJzOAEGUEQCRb+GP2WzBSzd0nVUtyYiEVNoeGOvp5H9GiAF3SJqNFHLQpo21bKKTo5vJu62Cq/6ZoSVEEUGQYN4RDLtV23F9K17XLoKg8+gHyfTY4SSm1RFIXl45J3r4tj1EqM5rTBFrPjzwpeCqI2mnfD2KdEz10WZHM97Tet6OYsFbXjn3daXbTiuN/ke5GxlRP+gEtdel3MRGrAobuq6xjBDusCVa0m5J3528LQS84ztzuHdYWRhWj7poc3T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:46.4473 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08593cc6-e7a6-46b1-b8a9-08df591a8033
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7494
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

Add the NVE v0.5 register offset and shift/mask headers, the NVE
interrupt source IDs, the NVE hardware ID used by IP discovery and
PSP GFX firmware type entries for NVE ucode/data/post-load.

Reviewed-by: Boyuan Zhang <Boyuan.Zhang@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h       |   3 +
 .../include/asic_reg/nve/nve_0_5_0_offset.h   | 236 +++++++++++++++++
 .../include/asic_reg/nve/nve_0_5_0_sh_mask.h  | 242 ++++++++++++++++++
 .../amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h |  30 +++
 drivers/gpu/drm/amd/include/soc15_hw_ip.h     |   1 +
 5 files changed, 512 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_offset.h
 create mode 100644 drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_sh_mask.h
 create mode 100644 drivers/gpu/drm/amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h

diff --git a/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h b/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
index f42dd8ab5350..86ea34956947 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
+++ b/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
@@ -331,6 +331,9 @@ enum psp_gfx_fw_type {
 	GFX_FW_TYPE_RS64_MEC_P6_STACK               = 135,  /* RS64 MEC stack P6                */
 	GFX_FW_TYPE_RS64_MEC_P7_STACK               = 136,  /* RS64 MEC stack P7                */
 	GFX_FW_TYPE_MP5                             = 158,  /* MP5 ucode    */
+	GFX_FW_TYPE_NVE_UCODE                       = 159,  /* NVE ucode              ATx */
+	GFX_FW_TYPE_NVE_DATA                        = 160,  /* NVE data               ATx */
+	GFX_FW_TYPE_NVE_POST_LOAD                   = 161,  /* NVE post-load cmd      ATx */
 	GFX_FW_TYPE_MAX
 };
 
diff --git a/drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_offset.h b/drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_offset.h
new file mode 100644
index 000000000000..c1e9c7d484cc
--- /dev/null
+++ b/drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_offset.h
@@ -0,0 +1,236 @@
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ * All Rights Reserved.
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
+#ifndef _nve_0_5_0_OFFSET_HEADER
+#define _nve_0_5_0_OFFSET_HEADER
+
+#define regsch0_misc_ver                                0x0000
+#define regsch0_misc_ver_BASE_IDX                       0
+#define regsch0_misc_bcp_regs_errinfo0                  0x0009
+#define regsch0_misc_bcp_regs_errinfo0_BASE_IDX         0
+#define regsch0_misc_bcp_regs_errinfo1                  0x000a
+#define regsch0_misc_bcp_regs_errinfo1_BASE_IDX         0
+
+#define regsch0_misc_mb_regs_0_sw0                      0x02fe
+#define regsch0_misc_mb_regs_0_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw1                      0x02ff
+#define regsch0_misc_mb_regs_0_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw2                      0x0300
+#define regsch0_misc_mb_regs_0_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw3                      0x0301
+#define regsch0_misc_mb_regs_0_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw4                      0x0302
+#define regsch0_misc_mb_regs_0_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw5                      0x0303
+#define regsch0_misc_mb_regs_0_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw6                      0x0304
+#define regsch0_misc_mb_regs_0_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw7                      0x0305
+#define regsch0_misc_mb_regs_0_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw8                      0x0306
+#define regsch0_misc_mb_regs_0_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_0_sw9                      0x0307
+#define regsch0_misc_mb_regs_0_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw0                      0x0308
+#define regsch0_misc_mb_regs_1_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw1                      0x0309
+#define regsch0_misc_mb_regs_1_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw2                      0x030a
+#define regsch0_misc_mb_regs_1_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw3                      0x030b
+#define regsch0_misc_mb_regs_1_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw4                      0x030c
+#define regsch0_misc_mb_regs_1_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw5                      0x030d
+#define regsch0_misc_mb_regs_1_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw6                      0x030e
+#define regsch0_misc_mb_regs_1_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw7                      0x030f
+#define regsch0_misc_mb_regs_1_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw8                      0x0310
+#define regsch0_misc_mb_regs_1_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_1_sw9                      0x0311
+#define regsch0_misc_mb_regs_1_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw0                      0x0312
+#define regsch0_misc_mb_regs_2_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw1                      0x0313
+#define regsch0_misc_mb_regs_2_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw2                      0x0314
+#define regsch0_misc_mb_regs_2_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw3                      0x0315
+#define regsch0_misc_mb_regs_2_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw4                      0x0316
+#define regsch0_misc_mb_regs_2_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw5                      0x0317
+#define regsch0_misc_mb_regs_2_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw6                      0x0318
+#define regsch0_misc_mb_regs_2_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw7                      0x0319
+#define regsch0_misc_mb_regs_2_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw8                      0x031a
+#define regsch0_misc_mb_regs_2_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_2_sw9                      0x031b
+#define regsch0_misc_mb_regs_2_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw0                      0x031c
+#define regsch0_misc_mb_regs_3_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw1                      0x031d
+#define regsch0_misc_mb_regs_3_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw2                      0x031e
+#define regsch0_misc_mb_regs_3_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw3                      0x031f
+#define regsch0_misc_mb_regs_3_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw4                      0x0320
+#define regsch0_misc_mb_regs_3_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw5                      0x0321
+#define regsch0_misc_mb_regs_3_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw6                      0x0322
+#define regsch0_misc_mb_regs_3_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw7                      0x0323
+#define regsch0_misc_mb_regs_3_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw8                      0x0324
+#define regsch0_misc_mb_regs_3_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_3_sw9                      0x0325
+#define regsch0_misc_mb_regs_3_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw0                      0x0326
+#define regsch0_misc_mb_regs_4_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw1                      0x0327
+#define regsch0_misc_mb_regs_4_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw2                      0x0328
+#define regsch0_misc_mb_regs_4_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw3                      0x0329
+#define regsch0_misc_mb_regs_4_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw4                      0x032a
+#define regsch0_misc_mb_regs_4_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw5                      0x032b
+#define regsch0_misc_mb_regs_4_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw6                      0x032c
+#define regsch0_misc_mb_regs_4_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw7                      0x032d
+#define regsch0_misc_mb_regs_4_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw8                      0x032e
+#define regsch0_misc_mb_regs_4_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_4_sw9                      0x032f
+#define regsch0_misc_mb_regs_4_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw0                      0x0330
+#define regsch0_misc_mb_regs_5_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw1                      0x0331
+#define regsch0_misc_mb_regs_5_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw2                      0x0332
+#define regsch0_misc_mb_regs_5_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw3                      0x0333
+#define regsch0_misc_mb_regs_5_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw4                      0x0334
+#define regsch0_misc_mb_regs_5_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw5                      0x0335
+#define regsch0_misc_mb_regs_5_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw6                      0x0336
+#define regsch0_misc_mb_regs_5_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw7                      0x0337
+#define regsch0_misc_mb_regs_5_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw8                      0x0338
+#define regsch0_misc_mb_regs_5_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_5_sw9                      0x0339
+#define regsch0_misc_mb_regs_5_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw0                      0x033a
+#define regsch0_misc_mb_regs_6_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw1                      0x033b
+#define regsch0_misc_mb_regs_6_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw2                      0x033c
+#define regsch0_misc_mb_regs_6_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw3                      0x033d
+#define regsch0_misc_mb_regs_6_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw4                      0x033e
+#define regsch0_misc_mb_regs_6_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw5                      0x033f
+#define regsch0_misc_mb_regs_6_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw6                      0x0340
+#define regsch0_misc_mb_regs_6_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw7                      0x0341
+#define regsch0_misc_mb_regs_6_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw8                      0x0342
+#define regsch0_misc_mb_regs_6_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_6_sw9                      0x0343
+#define regsch0_misc_mb_regs_6_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw0                      0x0344
+#define regsch0_misc_mb_regs_7_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw1                      0x0345
+#define regsch0_misc_mb_regs_7_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw2                      0x0346
+#define regsch0_misc_mb_regs_7_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw3                      0x0347
+#define regsch0_misc_mb_regs_7_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw4                      0x0348
+#define regsch0_misc_mb_regs_7_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw5                      0x0349
+#define regsch0_misc_mb_regs_7_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw6                      0x034a
+#define regsch0_misc_mb_regs_7_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw7                      0x034b
+#define regsch0_misc_mb_regs_7_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw8                      0x034c
+#define regsch0_misc_mb_regs_7_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_7_sw9                      0x034d
+#define regsch0_misc_mb_regs_7_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw0                      0x034e
+#define regsch0_misc_mb_regs_8_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw1                      0x034f
+#define regsch0_misc_mb_regs_8_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw2                      0x0350
+#define regsch0_misc_mb_regs_8_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw3                      0x0351
+#define regsch0_misc_mb_regs_8_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw4                      0x0352
+#define regsch0_misc_mb_regs_8_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw5                      0x0353
+#define regsch0_misc_mb_regs_8_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw6                      0x0354
+#define regsch0_misc_mb_regs_8_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw7                      0x0355
+#define regsch0_misc_mb_regs_8_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw8                      0x0356
+#define regsch0_misc_mb_regs_8_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_8_sw9                      0x0357
+#define regsch0_misc_mb_regs_8_sw9_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw0                      0x0358
+#define regsch0_misc_mb_regs_9_sw0_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw1                      0x0359
+#define regsch0_misc_mb_regs_9_sw1_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw2                      0x035a
+#define regsch0_misc_mb_regs_9_sw2_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw3                      0x035b
+#define regsch0_misc_mb_regs_9_sw3_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw4                      0x035c
+#define regsch0_misc_mb_regs_9_sw4_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw5                      0x035d
+#define regsch0_misc_mb_regs_9_sw5_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw6                      0x035e
+#define regsch0_misc_mb_regs_9_sw6_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw7                      0x035f
+#define regsch0_misc_mb_regs_9_sw7_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw8                      0x0360
+#define regsch0_misc_mb_regs_9_sw8_BASE_IDX             0
+#define regsch0_misc_mb_regs_9_sw9                      0x0361
+#define regsch0_misc_mb_regs_9_sw9_BASE_IDX             0
+
+#endif
diff --git a/drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_sh_mask.h b/drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_sh_mask.h
new file mode 100644
index 000000000000..aa11fea205ef
--- /dev/null
+++ b/drivers/gpu/drm/amd/include/asic_reg/nve/nve_0_5_0_sh_mask.h
@@ -0,0 +1,242 @@
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ * All Rights Reserved.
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
+#ifndef _nve_0_5_0_SH_MASK_HEADER
+#define _nve_0_5_0_SH_MASK_HEADER
+
+#define sch0_misc_ver__minor_version__SHIFT                         0x0
+#define sch0_misc_ver__major_version__SHIFT                         0xc
+#define sch0_misc_ver__module_id__SHIFT                             0x14
+#define sch0_misc_ver__instance_id__SHIFT                           0x1a
+#define sch0_misc_ver__minor_version_MASK                           0x00000FFFL
+#define sch0_misc_ver__major_version_MASK                           0x000FF000L
+#define sch0_misc_ver__module_id_MASK                               0x03F00000L
+#define sch0_misc_ver__instance_id_MASK                             0xFC000000L
+#define sch0_misc_bcp_regs_errinfo0__err_info__SHIFT                0x0
+#define sch0_misc_bcp_regs_errinfo0__err_info_MASK                  0xFFFFFFFFL
+#define sch0_misc_bcp_regs_errinfo1__err_info__SHIFT                0x0
+#define sch0_misc_bcp_regs_errinfo1__err_info_MASK                  0xFFFFFFFFL
+
+#define sch0_misc_mb_regs_0_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_0_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_0_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_1_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_1_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_2_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_2_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_3_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_3_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_4_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_4_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_5_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_5_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_6_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_6_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_7_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_7_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_8_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_8_sw9__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw0__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw0__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw1__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw1__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw2__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw2__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw3__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw3__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw4__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw4__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw5__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw5__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw6__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw6__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw7__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw7__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw8__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw8__val_MASK                           0xFFFFFFFFL
+#define sch0_misc_mb_regs_9_sw9__val__SHIFT                         0x0
+#define sch0_misc_mb_regs_9_sw9__val_MASK                           0xFFFFFFFFL
+
+#endif
diff --git a/drivers/gpu/drm/amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h b/drivers/gpu/drm/amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h
new file mode 100644
index 000000000000..6b3f38b60a35
--- /dev/null
+++ b/drivers/gpu/drm/amd/include/ivsrcid/nve/irqsrcs_nve_0_5.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ * All Rights Reserved.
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
+ */
+
+#ifndef __IRQSRCS_NVE_0_5_H__
+#define __IRQSRCS_NVE_0_5_H__
+
+#define NVE_0_5__SRCID__TRAP				114
+
+#endif /* __IRQSRCS_NVE_0_5_H__ */
diff --git a/drivers/gpu/drm/amd/include/soc15_hw_ip.h b/drivers/gpu/drm/amd/include/soc15_hw_ip.h
index 60f588dd0130..d376aaca8e1b 100644
--- a/drivers/gpu/drm/amd/include/soc15_hw_ip.h
+++ b/drivers/gpu/drm/amd/include/soc15_hw_ip.h
@@ -86,6 +86,7 @@
 #define SDMA3_HWID                                        69
 #define PCIE_HWID                                         70
 #define PCS_HWID                                          80
+#define NVE_HWID                                          85
 #define DDCL_HWID                                         89
 #define SST_HWID                                          90
 #define LSDMA_HWID                                        91
-- 
2.55.0.193.g27ea71069a

