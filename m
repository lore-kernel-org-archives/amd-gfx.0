Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C08606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 18:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Oc0+R1ht
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E0610FC09;
	Tue,  1 Dec 2026 18:52:07 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012071.outbound.protection.outlook.com [40.107.209.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A963D10EA0A
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 18:52:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l52hmo1XnfvFyiT7MW3VwjGhOF6pu1TOdPMyO8psD8TFjViYc63pWWVaDgIpQ5g0XVJbCXMYkTZ1GjKbigY/21U03iuA0eb+XoVxLiWwzwcLutPvac2FMMlw9KYHfYDPu+YpNQ3Sdp294+UmE+iqbxH5UT8K9TPHGEy12NWS0TX0QhFwpTsLCZ8jlF75GjJmVBKMHpZLZ3irl1LGrW630wRTLPKx4etd8Hi498msMJnJDNM/RfX2mxEL661mib+8CsAI1sfX1aCG7ESmUW5+Mlkna4DN8kJrdTF8qcCSzDKBlimAuvk7u0EsnKRVwZFkwVHldV6tTgCFQL866mK+dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gsy67BMlyjLiVXTNaE+GZodww4dsJpwmH9l7DZEqVRU=;
 b=Bu0z2zdloVX3DhGt/PbuSkuCEvVU9yu/X2NoGNdSVrvqU3eG1Tmv6VrLnBY4QnCUaOVdbLfJN647WBHIPX7kfwh47GMGZYiFf+2owQeod2UVWXPdtxreSYDq1fdeZxorO0qWdPx+xGPuNgC8i+oBSjiMXAU34g/QQGlN083+d8JIeXrypLcln5QfKTfEPLhCFchIrKtSzVul4ArsPIzraVkZ/3USpmNnY/kKgDbPRVPqVAyXQJ/PAC4LLXG0oAlpI4QiS9J1mTN+ga6q+5SbfPno3Qi+1cr/qxWk6+pr3pMNTo198fR41/IjKgGvg714AyDYX9xQXbCyUQm6SEcrzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gsy67BMlyjLiVXTNaE+GZodww4dsJpwmH9l7DZEqVRU=;
 b=Oc0+R1httHgZjx860eRKQpMQA0zNy1g7+PPSzYAoTQT0c6PHpcKNKwM1tpzyGnSfSJUhe7cn7avXqBEsEA7DR3gZ703CMcA5UZotyUQAFIknvJqhOl/8RHa0Enh3ns3juVOYlkyJTFLT8BMCirprbN/H/HfyfjOG5x3jSNsaNyc=
Received: from SJ0PR03CA0014.namprd03.prod.outlook.com (2603:10b6:a03:33a::19)
 by PH6PR12MB893224.namprd12.prod.outlook.com (2603:10b6:510:3da::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 18:51:52 +0000
Received: from MWH0EPF000C6193.namprd02.prod.outlook.com
 (2603:10b6:a03:33a:cafe::60) by SJ0PR03CA0014.outlook.office365.com
 (2603:10b6:a03:33a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Tue, 1
 Dec 2026 18:51:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6193.mail.protection.outlook.com (10.167.249.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:51:52 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 12:51:51 -0600
Received: from work-495456.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 12:51:51 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH libdrm 2/2] amdgpu: add the profiler version and PC sampling
 API
Date: Tue, 1 Dec 2026 13:51:45 -0500
Message-ID: <20261201185145.3239569-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201185145.3239569-1-James.Zhu@amd.com>
References: <20261201185145.3239569-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6193:EE_|PH6PR12MB893224:EE_
X-MS-Office365-Filtering-Correlation-Id: fb84dc1b-43a1-41cb-2863-08df4fdc29d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261022115727099003|261022105027099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: iOfItE7x33lGMD2ZZtcCfTLJ5oExgnE/daCFhw29vWO6fa7Lz7vpH8nJTfywBNa14wMbUIR76thTRzL8ZaGKshxkw/pjGGe+Dy0lTnothLThmUQ5ReN+9xtrVJT6p64zeRnZE+tbVTarb10trP1eBhb4OVatKVRy03U4QmqzvdiaQAAdBdHOb0VBDhYokGT7Au9M4bhXSDZCHXlPuD0Y/7Cvxtm9xfLR+VbeH/VK+vSZAMwmPbH05vIXmY3596spUMj5TNorn5Y/hR3529oHd/kVTYDeiPPiqvqNL3krenlR/eEZQtO//ivCrd9pE5FrYZVrNPOOGDIFgjI6njr6y4uCoPzItSDBL0fWvUZNDg1QAr21NG8LntXQkx98VLLJE79KQW8Q35+8SUiGzCaU4I4CQ5ZeHIX8n5j64WFUXBjJlX6n4aKTcWvM+JmFfiCxV+2kqAoIvfWnQ4BICu3b1UGOXdwJ5ZkfGWnnZ7orjUIraskWHt58kyKYee5BPJTx5kghB06s8NBZBsoecaAiZmLU81gT82W6ufDAT3K42GCjdaH0HP7mceAGx9SPzPJ4EFqm0Q1ejvQ/tRCFzOXEyobJCvOCknL1fvDI7P9DmBGuo1fq1/pj621yxPoiAXnMfXzErHVOgnYSxbhO5ZKUXSbhzzqA4o1FKwbBcEKv3CN6aFdcFK4/nMc+PKV3oGOU+JMv7m6x1PVQPBGc1E3JJw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9VyR0AkjhjpAgKeZhm+1dYSGP/w7gtx9QBND1j3obQxA0GLzR0lcRc09Rluwv2odcF8xXoEPjObMQwKDq4XOFy2FU/+p3bFfM10zg+JxxqjXfutgw0jGNK8+HwfKzZ8nLliqgslVcQBEDL/woBxub2VdRJANZmZvRGqAbv57xC7dWLEdLqb8xn+53ekP4Z00bK0u2OBNiq2x9jo5Ax3pNKly/+FHgrsyBill98zeVeRX7Y8hqSf0duFaTG8+QVv1I/4qAMG6EFnWiAChLRb1I8HvixsmVSiTggpN9vOIBaO//bBHOWaLrQM0ILQFR8UuBph+04kiMhHnQWe7Ijs8K3QVK4sHKfzc7x8X1KjSYVbGGlLzeZ3HcUxe1gYBDKj3CRc1/vfdt5GOJ6+LvGqUVwNsF+cnHp3TcrpjZcg37krWCffDb66mO7WX+UshQFuW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:51:52.1467 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb84dc1b-43a1-41cb-2863-08df4fdc29d0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C6193.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR12MB893224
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

Wrap AMDGPU_PROFILER_OP_VERSION and AMDGPU_PROFILER_OP_PCS of the
profiler ioctl:

  amdgpu_profiler_version()
  amdgpu_pc_sampling_query_capabilities()
  amdgpu_pc_sampling_create()
  amdgpu_pc_sampling_destroy()
  amdgpu_pc_sampling_start()
  amdgpu_pc_sampling_stop()

amdgpu_pc_sampling_query_capabilities() returns the number of formats
and the interface version also when the kernel fails with -ENOSPC, so
that a caller can size its array with a first call.

amdgpu_pc_sampling_create() leaves the format in use in sample_info
when the kernel fails with -EEXIST, as all the sessions of a method on
a partition share one format.

amdgpu_pc_sampling_destroy() stops the session first: the kernel
refuses to destroy a started session, and expects a session it stopped
by itself on suspend or GPU reset to be stopped by its owner too.

Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 amdgpu/Android.sources.bp |   1 +
 amdgpu/amdgpu-symbols.txt |   6 ++
 amdgpu/amdgpu.h           | 102 +++++++++++++++++++++++++
 amdgpu/amdgpu_profiler.c  | 155 ++++++++++++++++++++++++++++++++++++++
 amdgpu/meson.build        |   2 +-
 5 files changed, 265 insertions(+), 1 deletion(-)
 create mode 100644 amdgpu/amdgpu_profiler.c

diff --git a/amdgpu/Android.sources.bp b/amdgpu/Android.sources.bp
index e2a2888b..73d89ef8 100644
--- a/amdgpu/Android.sources.bp
+++ b/amdgpu/Android.sources.bp
@@ -8,6 +8,7 @@ cc_defaults {
         "amdgpu_cs.c",
         "amdgpu_device.c",
         "amdgpu_gpu_info.c",
+        "amdgpu_profiler.c",
         "amdgpu_vamgr.c",
         "amdgpu_vm.c",
         "handle_table.c",
diff --git a/amdgpu/amdgpu-symbols.txt b/amdgpu/amdgpu-symbols.txt
index 9057c238..e60dc6f4 100644
--- a/amdgpu/amdgpu-symbols.txt
+++ b/amdgpu/amdgpu-symbols.txt
@@ -90,3 +90,9 @@ amdgpu_create_userqueue
 amdgpu_free_userqueue
 amdgpu_userq_signal
 amdgpu_userq_wait
+amdgpu_pc_sampling_create
+amdgpu_pc_sampling_destroy
+amdgpu_pc_sampling_query_capabilities
+amdgpu_pc_sampling_start
+amdgpu_pc_sampling_stop
+amdgpu_profiler_version
diff --git a/amdgpu/amdgpu.h b/amdgpu/amdgpu.h
index bb4f242e..2407d406 100644
--- a/amdgpu/amdgpu.h
+++ b/amdgpu/amdgpu.h
@@ -48,6 +48,7 @@ struct drm_amdgpu_bo_list_entry;
 struct drm_amdgpu_userq_signal;
 struct drm_amdgpu_userq_wait;
 struct drm_amdgpu_info_cwsr;
+struct drm_amdgpu_pcs_sample_info;
 
 /*--------------------------------------------------------------------------*/
 /* --------------------------- Defines ------------------------------------ */
@@ -2149,6 +2150,107 @@ int amdgpu_userq_wait(amdgpu_device_handle dev,
 int amdgpu_cwsr_set_l2_trap_handler(amdgpu_device_handle dev,
 				    uint64_t tba_addr, uint64_t tba_size,
 				    uint64_t tma_addr, uint64_t tma_size);
+
+/**
+ * Query the version of the kernel profiler interface
+ *
+ * \param   dev      - \c [in]  device handle
+ * \param   version  - \c [out] AMDGPU_PROFILER_VERSION_NUM of the kernel;
+ *                               PC sampling needs version 2 or later
+ *
+ * \return  0 on success otherwise POSIX Error code
+ */
+int amdgpu_profiler_version(amdgpu_device_handle dev, uint32_t *version);
+
+/**
+ * Query the PC sampling formats of the partition the device is opened on
+ *
+ * Call it with \p sample_info NULL or \p num_sample_info 0 to only get the
+ * number of formats in \p num_sample_info_out, then again with an array of
+ * that size. If the array is too small the call fails with -ENOSPC, returns
+ * no format and still sets \p num_sample_info_out.
+ *
+ * \param   dev                 - \c [in]  device handle
+ * \param   sample_info         - \c [out] array the formats are returned in,
+ *                                          may be NULL
+ * \param   num_sample_info     - \c [in]  number of entries of sample_info
+ * \param   flags               - \c [in]  0 to get the formats the sampling
+ *                                          sessions on the partition use, or
+ *                                          all the supported formats if there
+ *                                          is no session;
+ *                                          AMDGPU_PCS_QUERY_TYPE_FULL to
+ *                                          always get all the supported formats
+ * \param   num_sample_info_out - \c [out] number of formats there are to
+ *                                          return, may be NULL
+ * \param   version             - \c [out] version of the PC sampling
+ *                                          interface, major in the upper 16
+ *                                          bits and minor in the lower 16
+ *                                          bits, may be NULL
+ *
+ * \return  0 on success otherwise POSIX Error code
+ */
+int amdgpu_pc_sampling_query_capabilities(
+			amdgpu_device_handle dev,
+			struct drm_amdgpu_pcs_sample_info *sample_info,
+			uint32_t num_sample_info,
+			uint32_t flags,
+			uint32_t *num_sample_info_out,
+			uint32_t *version);
+
+/**
+ * Create a PC sampling session
+ *
+ * All the sessions of a method on a partition share one format. If
+ * \p sample_info asks for another unit or interval than the one in use, the
+ * call fails with -EEXIST and the format in use is returned in
+ * \p sample_info.
+ *
+ * \param   dev          - \c [in]     device handle
+ * \param   sample_info  - \c [in/out] method, type and interval to sample
+ *                                     with; the other members are ignored
+ * \param   trace_id     - \c [out]    the session, never 0
+ *
+ * \return  0 on success otherwise POSIX Error code
+ */
+int amdgpu_pc_sampling_create(amdgpu_device_handle dev,
+			      struct drm_amdgpu_pcs_sample_info *sample_info,
+			      uint32_t *trace_id);
+
+/**
+ * Destroy a PC sampling session, stopping it first if needed
+ *
+ * \param   dev       - \c [in] device handle
+ * \param   trace_id  - \c [in] session from amdgpu_pc_sampling_create()
+ *
+ * \return  0 on success otherwise POSIX Error code
+ */
+int amdgpu_pc_sampling_destroy(amdgpu_device_handle dev, uint32_t trace_id);
+
+/**
+ * Start taking samples for a PC sampling session
+ *
+ * \param   dev       - \c [in] device handle
+ * \param   trace_id  - \c [in] session from amdgpu_pc_sampling_create()
+ *
+ * \return  0 on success otherwise POSIX Error code: -EALREADY if the session
+ *          is started, -EBUSY during a GPU reset or while suspended
+ */
+int amdgpu_pc_sampling_start(amdgpu_device_handle dev, uint32_t trace_id);
+
+/**
+ * Stop taking samples for a PC sampling session
+ *
+ * The kernel stops the sessions by itself on suspend and on a GPU reset.
+ * They stay created and can be started again.
+ *
+ * \param   dev       - \c [in] device handle
+ * \param   trace_id  - \c [in] session from amdgpu_pc_sampling_create()
+ *
+ * \return  0 on success otherwise POSIX Error code: -EALREADY if the session
+ *          is not started
+ */
+int amdgpu_pc_sampling_stop(amdgpu_device_handle dev, uint32_t trace_id);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/amdgpu/amdgpu_profiler.c b/amdgpu/amdgpu_profiler.c
new file mode 100644
index 00000000..642030aa
--- /dev/null
+++ b/amdgpu/amdgpu_profiler.c
@@ -0,0 +1,155 @@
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
+
+#include <errno.h>
+#include <stdint.h>
+#include <string.h>
+
+#include "amdgpu.h"
+#include "amdgpu_drm.h"
+#include "xf86drm.h"
+#include "amdgpu_internal.h"
+
+static int amdgpu_pcs_ioctl(amdgpu_device_handle dev,
+			    struct drm_amdgpu_profiler_args *args,
+			    uint32_t op, uint32_t trace_id)
+{
+	if (!dev)
+		return -EINVAL;
+
+	args->op = AMDGPU_PROFILER_OP_PCS;
+	args->pcs.op = op;
+	args->pcs.trace_id = trace_id;
+
+	return drmCommandWriteRead(dev->fd, DRM_AMDGPU_PROFILER,
+				   args, sizeof(*args));
+}
+
+drm_public int amdgpu_profiler_version(amdgpu_device_handle dev,
+				       uint32_t *version)
+{
+	struct drm_amdgpu_profiler_args args;
+	int r;
+
+	if (!dev || !version)
+		return -EINVAL;
+
+	memset(&args, 0, sizeof(args));
+	args.op = AMDGPU_PROFILER_OP_VERSION;
+
+	r = drmCommandWriteRead(dev->fd, DRM_AMDGPU_PROFILER,
+				&args, sizeof(args));
+	if (!r)
+		*version = args.version;
+
+	return r;
+}
+
+drm_public int amdgpu_pc_sampling_query_capabilities(
+			amdgpu_device_handle dev,
+			struct drm_amdgpu_pcs_sample_info *sample_info,
+			uint32_t num_sample_info,
+			uint32_t flags,
+			uint32_t *num_sample_info_out,
+			uint32_t *version)
+{
+	struct drm_amdgpu_profiler_args args;
+	int r;
+
+	memset(&args, 0, sizeof(args));
+	args.pcs.sample_info_ptr = (uintptr_t)sample_info;
+	args.pcs.num_sample_info = sample_info ? num_sample_info : 0;
+	args.pcs.flags = flags;
+
+	r = amdgpu_pcs_ioctl(dev, &args, AMDGPU_PCS_OP_QUERY_CAPABILITIES, 0);
+
+	/* With -ENOSPC the kernel still returns how many entries are needed */
+	if (!r || r == -ENOSPC) {
+		if (num_sample_info_out)
+			*num_sample_info_out = args.pcs.num_sample_info;
+		if (version)
+			*version = args.pcs.version;
+	}
+
+	return r;
+}
+
+drm_public int amdgpu_pc_sampling_create(
+			amdgpu_device_handle dev,
+			struct drm_amdgpu_pcs_sample_info *sample_info,
+			uint32_t *trace_id)
+{
+	struct drm_amdgpu_profiler_args args;
+	int r;
+
+	if (!sample_info || !trace_id)
+		return -EINVAL;
+
+	memset(&args, 0, sizeof(args));
+	args.pcs.sample_info_ptr = (uintptr_t)sample_info;
+	args.pcs.num_sample_info = 1;
+
+	r = amdgpu_pcs_ioctl(dev, &args, AMDGPU_PCS_OP_CREATE, 0);
+	if (!r)
+		*trace_id = args.pcs.trace_id;
+
+	return r;
+}
+
+drm_public int amdgpu_pc_sampling_destroy(amdgpu_device_handle dev,
+					  uint32_t trace_id)
+{
+	struct drm_amdgpu_profiler_args args;
+
+	/*
+	 * The kernel refuses to destroy a started session and wants a session
+	 * it stopped by itself (suspend, GPU reset) to be stopped by its owner
+	 * too. The result does not matter: -EALREADY is the normal case.
+	 */
+	amdgpu_pc_sampling_stop(dev, trace_id);
+
+	memset(&args, 0, sizeof(args));
+
+	return amdgpu_pcs_ioctl(dev, &args, AMDGPU_PCS_OP_DESTROY, trace_id);
+}
+
+drm_public int amdgpu_pc_sampling_start(amdgpu_device_handle dev,
+					uint32_t trace_id)
+{
+	struct drm_amdgpu_profiler_args args;
+
+	memset(&args, 0, sizeof(args));
+
+	return amdgpu_pcs_ioctl(dev, &args, AMDGPU_PCS_OP_START, trace_id);
+}
+
+drm_public int amdgpu_pc_sampling_stop(amdgpu_device_handle dev,
+				       uint32_t trace_id)
+{
+	struct drm_amdgpu_profiler_args args;
+
+	memset(&args, 0, sizeof(args));
+
+	return amdgpu_pcs_ioctl(dev, &args, AMDGPU_PCS_OP_STOP, trace_id);
+}
diff --git a/amdgpu/meson.build b/amdgpu/meson.build
index 3962d32c..d781f2e9 100644
--- a/amdgpu/meson.build
+++ b/amdgpu/meson.build
@@ -27,7 +27,7 @@ libdrm_amdgpu = library(
     files(
       'amdgpu_asic_id.c', 'amdgpu_bo.c', 'amdgpu_cs.c', 'amdgpu_device.c',
       'amdgpu_gpu_info.c', 'amdgpu_vamgr.c', 'amdgpu_vm.c', 'handle_table.c',
-      'amdgpu_userq.c',
+      'amdgpu_userq.c', 'amdgpu_profiler.c',
     ),
     config_file,
   ],
-- 
2.56.1

