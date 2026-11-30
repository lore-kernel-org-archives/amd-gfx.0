Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CF9606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lywaa+1U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8457210F028;
	Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4114A10F015
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YOBJkPpkTv7Zp0U6KF0S7gZKshW6VOr7c+f9YriEbL5qRohfUCu1untCxv9NfR/gvhUq3V2EdXwqycVhxoMx7WYHyQfTY8Q9e5SGlzhIjABrlrOYLal/hhpCvs8ywVocNT7C9yRrlUueLnU8XO4ImH21bj6iaLwD6VX5en3oRAVjwVBG1fQCeWG9j3J23ez/21eNvOFbb8704hMgS53kJsy18TCaiP2bhkTB/PHImvM+BSTHmp2SkkrKddakHHOcyOkcBmewxPQN51rrf7iQvl7riv7EYvTLVtWwsKaBJPtQFhqn8JZSDKf8gbyMn4Cm+FIsMzSi6PhsewbsOQs4gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=luHge2mFy23BbX/rYKEZnhtebEpfYLG7xppqQuLTLSc=;
 b=p4AGDo/3m5k+RdqRMZZ9iJlGrAqzGrkVia+lmlGv0JIge074rMkCyr49LDoCSjkj/nMDWsQwszRUeiaBgAamTvKkCVg+dSMrnQU1BxOmDxGQC4GjHuVrXpZA7wEAh8xKTv1Ah/SQDnWijOz0DceBSkZD/zOuBFXX2PpyOpTEeQJkUvgsxQG4SnEyfgh8ywkecDC/vumPcGGi+wDDbr6Mo3Y77QClL4D0qiQHWR2dUzlH794yQ/8h9N7SC1nnQelE0NX2CP2TGSphK/KGGq3IM52WxTvxEF2LE1e0G7HVTD27wVxEhQ8Y9DO/44A4kD/C0rBKk4bQNqxtNbNrWTJG9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=luHge2mFy23BbX/rYKEZnhtebEpfYLG7xppqQuLTLSc=;
 b=Lywaa+1Uyua3xhKMJcxI+XjJAW90OMcA/r8Fgn7eW/aRtrJoXUdKgY5Vd1griAPt5IoMjXLR5trDmnZZYpQe8j6EvyslvV5jSyN0zCr0atT0yb2trx97BqL+ym6Ds33G9xhV3nmkr0kJWZcnAniAEN8RddRKFAMNJRQh7mP9+Ew=
Received: from PH7P220CA0138.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::31)
 by CH8PR12MB118260.namprd12.prod.outlook.com (2603:10b6:610:702::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:42 +0000
Received: from SJ5PEPF00000208.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::7e) by PH7P220CA0138.outlook.office365.com
 (2603:10b6:510:327::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000208.mail.protection.outlook.com (10.167.244.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:42 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:41 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 21/28] drm/amdgpu: add the PC sampling profiler feature
Date: Mon, 30 Nov 2026 08:31:10 -0500
Message-ID: <20261130133117.3281156-22-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000208:EE_|CH8PR12MB118260:EE_
X-MS-Office365-Filtering-Correlation-Id: 2620f9b8-59aa-457b-9a17-08df4ee64574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261022115727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 3gJG8F30xSx0AY+VrsNx4OMMWVMfNvBqJssHM6L2+o9J1L/fPNirhZjh7U1fbdDwcbT1duoXqdwrzxaZ5ElLwAjkIQ9HWa91s2COaSoAbWGvGKQ5betLJnQnpMRgclSnkx9eElNl0+MqTweUmBveyu8sQhNl+aPZvqgYb9h8z0ArkCNHrSM1TaUMPIsW4AIlOMMnz8BtGtkbK3h8nweA31QpVSudVtBMJwLe2xwED0yw+L6BM3u+I6YW0TUtr2rRC7rA2dmabkXdqx8B7xcMEzd2VviGEqBZeSDExw96OBtWNFOBEkaYEb49R3yrnMglLSoqRq0khRsJ+tsWtEoWVUa+nz7yTZoJ2xobY7ERozko3Z6wtbc3amUL2jZJqyvw2b4ZZREcck4YTnyhOZiV/sAVN7tQnLbOJNjz4mLh+G9U+dOjJY6oynI3FugLaHDHUQZIui0m9uApNO64D/NPH5xW26bWlfBKN6RjEcfGssUozAEqtWc2kFe13TIuLOFNhWWDylq/q3YNVZgRwU2DXH2ckP8eAbFUY87+TkmbBESGL//CCLSONX/27GupQokWXQqZOWbCujCbRP0R9rQwh4Ou9fbg2Nxn9N64LCvzWgvjnNIVB7QaMpk1s23zQmgFd2iyc69RPmTlz5q1IlEqPo3UH1+ohfYIo+rnbgl5X1+/l1ojzES8w6Yc0BW7VLh0r4KsNARUNEnc4pJ5Iw8TTA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022115727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w2JPFvbTYoM6xqlIIzMogtoCHCP7l52NbgLweNdNnR8WC2HZ3apfy7A5ZkEN7XbRHDP+pr5nFdXtIz8Wnmm5+q+Z0xDEAMFHvb3zct1oAVVQ7eBmxYXaA3k6MPYH5WB+HdjySu2exKqkUPRbYmnACWdLy1CMV/yO+P4XoqcJOCrbUct4l0aP6WTUko62BSSS33o6/BtmNe/cD2ujnvEaoLEegQt7esvZ2tAuDZyfqZuGuRRtn85Q2niWhq9dHb6cM01qjV3kuV32cW/NU2D4noFdhcPL/f1ONl6bPhxh3bVI316UMKk5/jFdsiBgi3Y5ZIDgcyMX9jDlHT/z+w8rwMU0hpg0SDDkPsuduOHr5CbvBUvvx5/T5j1JLf4XVZdTBDuEydGu5v5nd2cZIV9xPskLqZe4k/JOO8toq3jCzvqGE6z635KJ6qEfSljEJFyP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:42.3346 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2620f9b8-59aa-457b-9a17-08df4ee64574
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000208.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB118260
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add PC sampling as the first per-XCP profiler feature and route
AMDGPU_PROFILER_OP_PCS to it. Its state per XCP is
struct amdgpu_pcs_mgr; init fails with -EOPNOTSUPP if the device
supports no sampling method and with -ENODEV if the XCP has no GFX
instance.

A method is supported if the table of formats has an entry for the GC
IP version, the GFX IP provides its callback and the trap handler,
which records the PC, is enabled. Host trap sampling also needs unified
MES, which sends the trap. For now the table has host trap sampling on
GC 12.0.0, 12.0.1 and 12.1.0, with an interval of at least 512
microseconds.

PC sampling is not supported on the A0 revision of GC 12.1.0: every op
fails with -EOPNOTSUPP there.

Implement AMDGPU_PCS_OP_QUERY_CAPABILITIES. The other ops return
-EOPNOTSUPP until they are implemented.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/Makefile           |   2 +-
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c   | 217 ++++++++++++++++++
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h   |  45 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c  |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h  |   6 +-
 5 files changed, 272 insertions(+), 4 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h

diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
index d543ee1b622f..032a3e931a5a 100644
--- a/drivers/gpu/drm/amd/amdgpu/Makefile
+++ b/drivers/gpu/drm/amd/amdgpu/Makefile
@@ -73,7 +73,7 @@ amdgpu-y += amdgpu_device.o amdgpu_reg_access.o amdgpu_doorbell_mgr.o amdgpu_kms
 	amdgpu_ring_mux.o amdgpu_xcp.o amdgpu_seq64.o amdgpu_dev_coredump.o \
 	amdgpu_cper.o amdgpu_userq_fence.o amdgpu_eviction_fence.o amdgpu_ip.o \
 	amdgpu_wb.o amdgpu_trap.o amdgpu_events.o amdgpu_profiler.o \
-	amdgpu_eventfd.o amdgpu_wait_event.o
+	amdgpu_eventfd.o amdgpu_wait_event.o amdgpu_pc_sampling.o
 
 amdgpu-$(CONFIG_PROC_FS) += amdgpu_fdinfo.o
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
new file mode 100644
index 000000000000..45bfa7ad7d60
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
@@ -0,0 +1,217 @@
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
+#include <linux/errno.h>
+#include <linux/limits.h>
+#include <linux/mutex.h>
+#include <linux/uaccess.h>
+#include <drm/amdgpu_drm.h>
+#include "amdgpu.h"
+#include "amdgpu_pc_sampling.h"
+#include "amdgpu_profiler.h"
+#include "amdgpu_trap.h"
+
+/*
+ * PC Sampling revision change log
+ *
+ * 1.0 - Initial revision
+ */
+#define AMDGPU_IOCTL_PCS_MAJOR_VERSION	1
+#define AMDGPU_IOCTL_PCS_MINOR_VERSION	0
+
+/* A sampling method a GFX IP version supports, with its interval limits */
+struct amdgpu_pcs_format {
+	u32 ip_version;
+	const struct drm_amdgpu_pcs_sample_info *info;
+};
+
+static const struct drm_amdgpu_pcs_sample_info amdgpu_pcs_hosttrap_12_0_0 = {
+	.interval_min = 512,
+	.interval_max = U64_MAX,
+	.method = AMDGPU_PCS_METHOD_HOSTTRAP,
+	.type = AMDGPU_PCS_TYPE_TIME_US,
+};
+
+static const struct amdgpu_pcs_format amdgpu_pcs_formats[] = {
+	{ IP_VERSION(12, 0, 0), &amdgpu_pcs_hosttrap_12_0_0 },
+	{ IP_VERSION(12, 0, 1), &amdgpu_pcs_hosttrap_12_0_0 },
+	{ IP_VERSION(12, 1, 0), &amdgpu_pcs_hosttrap_12_0_0 },
+};
+
+/* PC sampling is not supported on the A0 revision of GC 12.1.0 */
+static bool amdgpu_pcs_cap_quirk_check(struct amdgpu_device *adev)
+{
+	return amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(12, 1, 0) &&
+	       (adev->rev_id & 0xf) == 0x0;
+}
+
+/* Whether the device can do what @format describes */
+static bool amdgpu_pcs_format_supported(struct amdgpu_device *adev,
+					const struct amdgpu_pcs_format *format)
+{
+	const struct amdgpu_gfx_pcs_funcs *funcs = adev->gfx.pcs_funcs;
+
+	if (amdgpu_ip_version(adev, GC_HWIP, 0) != format->ip_version)
+		return false;
+
+	/* It is the trap handler that records the PC */
+	if (!amdgpu_trap_is_enabled(adev))
+		return false;
+
+	switch (format->info->method) {
+	case AMDGPU_PCS_METHOD_HOSTTRAP:
+		/* MES sends the host trap, which it only does when unified */
+		return funcs && funcs->trigger_host_trap &&
+		       adev->enable_uni_mes &&
+		       adev->mes.funcs && adev->mes.funcs->send_host_trap;
+	default:
+		return false;
+	}
+}
+
+static u32 amdgpu_pcs_num_formats(struct amdgpu_device *adev)
+{
+	unsigned int i;
+	u32 num = 0;
+
+	for (i = 0; i < ARRAY_SIZE(amdgpu_pcs_formats); i++)
+		if (amdgpu_pcs_format_supported(adev, &amdgpu_pcs_formats[i]))
+			num++;
+
+	return num;
+}
+
+static int amdgpu_pcs_query_cap(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				struct drm_amdgpu_pcs_args *args)
+{
+	struct drm_amdgpu_pcs_sample_info __user *user_info =
+		u64_to_user_ptr(args->sample_info_ptr);
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	u32 user_num = args->num_sample_info;
+	unsigned int i;
+
+	if (args->flags & ~AMDGPU_PCS_QUERY_TYPE_FULL)
+		return -EINVAL;
+
+	args->version = AMDGPU_IOCTL_PCS_MAJOR_VERSION << 16 |
+			AMDGPU_IOCTL_PCS_MINOR_VERSION;
+	args->num_sample_info = amdgpu_pcs_num_formats(adev);
+
+	/* The caller only asks how many entries it has to make room for */
+	if (!user_info || !user_num)
+		return 0;
+
+	if (user_num < args->num_sample_info)
+		return -ENOSPC;
+
+	for (i = 0; i < ARRAY_SIZE(amdgpu_pcs_formats); i++) {
+		const struct amdgpu_pcs_format *format = &amdgpu_pcs_formats[i];
+
+		if (!amdgpu_pcs_format_supported(adev, format))
+			continue;
+
+		if (copy_to_user(user_info, format->info, sizeof(*format->info)))
+			return -EFAULT;
+		user_info++;
+	}
+
+	return 0;
+}
+
+/**
+ * amdgpu_pcs_ioctl - handle AMDGPU_PROFILER_OP_PCS
+ * @filp: the file the ioctl is called on
+ * @args: the PC sampling arguments
+ *
+ * Called from the profiler ioctl, inside its drm_dev_enter() section.
+ *
+ * Return: 0 on success or a negative error code, see the description of the
+ * PC sampling interface in amdgpu_drm.h.
+ */
+int amdgpu_pcs_ioctl(struct drm_file *filp, struct drm_amdgpu_pcs_args *args)
+{
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+	struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr = fpriv->prof_xcp_mgr;
+	int ret;
+
+	if (args->pad)
+		return -EINVAL;
+
+	if (amdgpu_pcs_cap_quirk_check(drm_to_adev(filp->minor->dev)))
+		return -EOPNOTSUPP;
+
+	ret = amdgpu_profiler_feature_setup(prof_xcp_mgr,
+					    AMDGPU_PROFILER_FEATURE_PCS);
+	if (ret)
+		return ret;
+
+	switch (args->op) {
+	case AMDGPU_PCS_OP_QUERY_CAPABILITIES:
+		return amdgpu_pcs_query_cap(prof_xcp_mgr, args);
+
+	case AMDGPU_PCS_OP_CREATE:
+	case AMDGPU_PCS_OP_DESTROY:
+	case AMDGPU_PCS_OP_START:
+	case AMDGPU_PCS_OP_STOP:
+		return -EOPNOTSUPP;
+
+	default:
+		dev_dbg(prof_xcp_mgr->adev->dev, "Invalid PC sampling op: %u\n",
+			args->op);
+		return -EINVAL;
+	}
+}
+
+static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	u32 inst_mask;
+	int ret;
+
+	if (!amdgpu_pcs_num_formats(adev))
+		return -EOPNOTSUPP;
+
+	/* Fail early on an XCP without GFX instances */
+	ret = amdgpu_profiler_xcp_gfx_inst_mask(prof_xcp_mgr, &inst_mask);
+	if (ret)
+		return ret;
+
+	mutex_init(&pcs_mgr->lock);
+
+	return 0;
+}
+
+static void amdgpu_pcs_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+
+	mutex_destroy(&pcs_mgr->lock);
+}
+
+const struct amdgpu_profiler_funcs amdgpu_pcs_profiler_funcs = {
+	.name = "PC sampling",
+	.init = amdgpu_pcs_init,
+	.fini = amdgpu_pcs_fini,
+};
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
new file mode 100644
index 000000000000..77839dfa10e3
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
@@ -0,0 +1,45 @@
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
+#ifndef __AMDGPU_PC_SAMPLING_H__
+#define __AMDGPU_PC_SAMPLING_H__
+
+#include <linux/mutex.h>
+#include <linux/types.h>
+#include <drm/amdgpu_drm.h>
+
+struct drm_file;
+struct amdgpu_profiler_funcs;
+
+/* The PC sampling state of one XCP */
+struct amdgpu_pcs_mgr {
+	/* protects the PC sampling state of the XCP */
+	struct mutex lock;
+};
+
+extern const struct amdgpu_profiler_funcs amdgpu_pcs_profiler_funcs;
+
+int amdgpu_pcs_ioctl(struct drm_file *filp, struct drm_amdgpu_pcs_args *args);
+
+#endif /* __AMDGPU_PC_SAMPLING_H__ */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index 5090792b194f..938bd37399e7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -194,6 +194,10 @@ int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *f
 			ret = amdgpu_profiler_pmc(dev, filp, args->perfcount_enable);
 		break;
 
+	case AMDGPU_PROFILER_OP_PCS:
+		ret = amdgpu_pcs_ioctl(filp, &args->pcs);
+		break;
+
 	default:
 		dev_dbg(adev->dev, "Invalid profiler op: %u\n", args->op);
 		ret = -EINVAL;
@@ -207,7 +211,7 @@ int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *f
 /* The per-XCP features, indexed by enum amdgpu_profiler_feature */
 static const struct amdgpu_profiler_funcs *const
 amdgpu_profiler_features[AMDGPU_PROFILER_FEATURE_COUNT] = {
-	/* no features yet */
+	[AMDGPU_PROFILER_FEATURE_PCS] = &amdgpu_pcs_profiler_funcs,
 };
 
 /*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 4dfa7eca5c29..d2b86a0a2dc3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -30,6 +30,7 @@
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
 
+#include "amdgpu_pc_sampling.h"
 #include "amdgpu_xcp.h"
 
 struct amdgpu_device;
@@ -42,7 +43,7 @@ struct amdgpu_profiler_xcp_mgr;
  * amdgpu_profiler_xcp_mgr.setup.
  */
 enum amdgpu_profiler_feature {
-	/* no features yet */
+	AMDGPU_PROFILER_FEATURE_PCS,
 	AMDGPU_PROFILER_FEATURE_COUNT
 };
 
@@ -137,7 +138,8 @@ struct amdgpu_profiler_xcp_mgr {
 	 */
 	unsigned long                  setup;
 
-	/* the per-XCP state of each feature goes here */
+	/* the per-XCP state of each feature */
+	struct amdgpu_pcs_mgr          pcs_mgr;
 };
 
 struct amdgpu_profiler_mgr {
-- 
2.56.1

