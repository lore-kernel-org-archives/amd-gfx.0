Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D35C606A330
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fE4LgZdP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2004B112EBE;
	Fri,  4 Dec 2026 10:56:47 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012018.outbound.protection.outlook.com [40.107.209.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1891112EBE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:56:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qggVhq7xQ4YFSVK/xjN4DagcRfEEDJifqELljVURV3vZaolk26klRb4T3xU4rTL+XtwRS9J8jD0XcqcWtGt13M0zEL1sirpJ+E8IIblzbGKRTWI3XEBbo3rjeyiGygNXlesKWZsDJr8R4LMkyXz7CYKYYjlsxwYj0egTVrTmE4+rIFDt9jI65BEQISTmSd7MMKPMQEtV0fdIGVws8pjO9R680QG5vHvK38RX3u2RlWRS9LnLCowq+tHcgrhCWKRzjTWOmDT6+2Y0IBgU8T0sqdNA+TXrE6zSdUEh6WrMLnWtkFacoUIDWIqGU+tdHJjQirbppC4YO/SmTgBNkfKu6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e5RdYUrzOTbt3guR3Ovy242kZ3bYPNujs7aDGmz0g+A=;
 b=d+2pCFkPWiokhAWV1pxv8+m5YFRIeQTL/Wdc+ABcRpSKM+BuLZnk9cqY5ZomoJHc8bQ4tdhQ14pSpibLI2B/cN/TglfBn+Iu3O3EMOF4rOTL0VhTAcMOfkvMVfN8yS6NERUBWkUBevLF91V66pNsh/OS3h7E1JbLeve6HuLX5e5t1ewkBOSkFZ5qKBEsu50cHrnpVtzhrAAx22dFBzi1Rg1kCyEeFOn9Ltb364Aa3u7e4llxp5O+HrY6cPCz0VkLXsV4Rx8VqpfQ4KoinNHdbKeY0dJnLEUiWL0RaDtiOm2bkwBOYiXRVq2XqxMTrOQ8dW6qAWCey+T+HjtLbqwahQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e5RdYUrzOTbt3guR3Ovy242kZ3bYPNujs7aDGmz0g+A=;
 b=fE4LgZdPcxLqCleFygC+kiI/3zHlrM91U8RhqLb2vrcvBhckjdZRju7ynLOPbraPlxIAymfKgLQcefGp5hy3KIT1YnZMiUbayT6BqDa786pogJiPW3eU1EfDwZ5Fwju9qCDb9v7tQYUJpwFrTis5vDKrLunFJxQc6aHCPwy3O9I=
Received: from PH8P223CA0019.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::24)
 by SA1PR12MB8917.namprd12.prod.outlook.com (2603:10b6:806:386::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:56:36 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:510:2db:cafe::8b) by PH8P223CA0019.outlook.office365.com
 (2603:10b6:510:2db::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:56:36 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:56:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:35 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:35 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:56:33 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 27/34] drm/amd/sriov: add VF IP discovery table builder
Date: Fri, 4 Dec 2026 18:56:27 +0800
Message-ID: <b983f159505c0ee17bc86777b3490f70fafbccd0.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|SA1PR12MB8917:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f34dd11-713f-47ef-398b-08df51f5445d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|3023799007|18002099003|22082099003|261026135527099003|10067099003|56012099006|261021130227099003|261021133027099003|261028144727099003|261102123227099003|261021135927099003|261026140227099003|261021123027099003|261026121527099003|261022113327099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261026130827099003;
X-Microsoft-Antispam-Message-Info: lNwul8fJGY19DAfhAn2O7Jj8O1T5bckC2TwNm+iPQbd7zA6MrmgYnlk2stHRRxiFYSEFORTOswHYNOHTkMk6SG8Tdw2cJx5Ig6a66pz+VyNX+dVCm5iNGnQMcUmvOiCcfkGpSlsUDwXX3OjpJ+W0gRrH/fZs1zcupNzLI2jc+skzX0EmUN057mDyeBDsvNlq1yIePOp9X/Y1tkP1K0/0sDDWNeyuDPcR/k3amvL2fMqsID3DeAJglEp7b0WDyMm+20Y0LkSl5ewpBGGfopyc8Rs4eojtlKbHDd/LVUvRoc/URFREt4xW69GwAUKPh8QvrV8lvTOQdCtmp/kKpcm3wei+JM5psoV56vQOznnNOkoBZEtrivARsqIPHxQ+oKjDUxcd02IxrjxOiRP7QgfvFkVgdjeWgx3pQyXkiMfnAeFWI3zNA30SpTHW0KYJZuKfeQWHdh3FwKzUpMK76rKabUxuSi5tg3eU7Rg89K9M+fEtr/BQbGIlK19hoGuwRnD0rLgrBPSqnWc8QIivMzwxDwDxQJI/zVdOp7S5J8vFee3l59L7RjCVwq6UdBXraPCdBp+OHV1dXZG0ISSGUx048mqkDpR8HT6Vp+CqHbqor7AOwzm1td6lIMeWdHMQvcfDmcXX316TbqRbn71vYHHIfvqmr50N9FlQ5qPit6SsFZmC/nqYJ+QobM6M3NInqc3RcB5Xfo3in5DYFpTs1JwK7g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026135527099003)(10067099003)(56012099006)(261021130227099003)(261021133027099003)(261028144727099003)(261102123227099003)(261021135927099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022113327099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026130827099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r/w+j2WGj8lpx1s1w0VtudcXpc+4NFB+rx25gI+sn7OVEQoClLD42u3TuLpdg0V7e2HJntJhbpIl9CjBnLPlDkyD07FO7djpN5+uR+RMW6pL2i7ofdeKC1xhZtLbitsFWWkhDmYSzk12VVUdu63FTB7biH3fU9LDh0d0C7GX02gfjy6JLZ3wB7gHm+4itHNG+TApqIfISn4oaPsBh4qwK0+WPTUozWhEircJeeY/f1PzFSg+xHlZv+kyTxpSPnzlNdQguLHxm0Y7ly2p3q/tyYTi0+3i69pA0709Ya1NRdHr3jjiJAGhPsuMN5El9mJMSDdgi4hSlpe9I2dy+vDWLpyvL55dFJuAVVKx/5zqwMTw2UE/2C4K7XMRqWuaArPuYbxj90EQgRKGAukD70G6JyVa5jlNhucwtb6V44RTX4QS2FgCzbEtbkxDpV5bLZgR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:36.4428 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f34dd11-713f-47ef-398b-08df51f5445d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8917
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

Add the SR-IOV IP discovery provider that builds per-VF discovery
table images from the PF discovery blob.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile            |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c             |  11 +
 drivers/gpu/drm/amd/sriov/sriov.h             |   2 +
 .../gpu/drm/amd/sriov/sriov_ip_discovery.c    | 627 ++++++++++++++++++
 .../gpu/drm/amd/sriov/sriov_ip_discovery.h    |  47 ++
 5 files changed, 688 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index 00b13c6d1c0d..455e6301b7f1 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -35,3 +35,4 @@ AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
 AMD_SRIOV_FILES += ../sriov/sriov_ffbm.o
 AMD_SRIOV_FILES += ../sriov/sriov_vfmgr.o
 AMD_SRIOV_FILES += ../sriov/sriov_psp_15_0_3.o
+AMD_SRIOV_FILES += ../sriov/sriov_ip_discovery.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 715ada5ca09f..18ce8a88d4bf 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -102,6 +102,13 @@ static int sriov_set_psp_funcs(struct amdgpu_device *adev)
 	}
 }
 
+static int sriov_set_ip_discovery_funcs(struct amdgpu_device *adev)
+{
+	adev->sriov->ip_discovery_funcs = &sriov_ip_discovery_funcs;
+
+	return 0;
+}
+
 static int sriov_set_init_funcs(struct amdgpu_device *adev)
 {
 	sriov_init_func_add(adev, &sriov_gpuiov_func);
@@ -146,6 +153,10 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		goto err_fini;
 
+	r = sriov_set_ip_discovery_funcs(adev);
+	if (r)
+		goto err_fini;
+
 	r = sriov_set_init_funcs(adev);
 	if (r)
 		goto err_fini;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 69c3d7b8789d..0d4d4e61fe85 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -33,6 +33,7 @@
 #include "sriov_mailbox.h"
 #include "sriov_ffbm.h"
 #include "sriov_vfmgr.h"
+#include "sriov_ip_discovery.h"
 
 struct amdgpu_device;
 struct pci_dev;
@@ -132,6 +133,7 @@ struct amdgpu_sriov {
 	const struct sriov_nbio_funcs *nbio_funcs;
 	const struct sriov_gmc_funcs *gmc_funcs;
 	const struct sriov_psp_funcs *psp_funcs;
+	const struct sriov_ip_discovery_funcs *ip_discovery_funcs;
 	u64 flags;
 	struct sriov_gpuiov gpuiov;
 	struct sriov_mailbox mailbox;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
new file mode 100644
index 000000000000..5ea0bb831635
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
@@ -0,0 +1,627 @@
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
+#include <linux/bitops.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/minmax.h>
+#include <linux/overflow.h>
+#include <linux/string.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "sriov_ip_discovery.h"
+#include "discovery.h"
+#include "soc15_hw_ip.h"
+
+#define SRIOV_IPD_HARVEST_TABLE_ENTRIES	32
+
+struct sriov_ip_discovery_copy {
+	u8 *data;
+	size_t size;
+	struct binary_header *bhdr;
+	struct table_info *table_list;
+	u16 table_count;
+	u16 binary_size;
+	struct ip_discovery_header *ihdr;
+	struct harvest_table *htbl;
+};
+
+static u16 sriov_ip_discovery_checksum(u8 *data, u32 size)
+{
+	u16 checksum = 0;
+	u32 i;
+
+	for (i = 0; i < size; i++)
+		checksum += data[i];
+
+	return checksum;
+}
+
+static int
+sriov_ip_discovery_table_bounds(struct sriov_ip_discovery_copy *copy,
+				unsigned int table_id, u16 *offset,
+				u16 *size)
+{
+	struct table_info *table;
+	u16 table_offset;
+	u16 table_size;
+	int i;
+
+	if (le16_to_cpu(copy->bhdr->version_major) == 1) {
+		if (table_id >= copy->table_count)
+			return -ENOENT;
+
+		table = &copy->table_list[table_id];
+	} else {
+		table = NULL;
+		for (i = 0; i < copy->table_count; i++) {
+			if (le16_to_cpu(copy->table_list[i].table_id) == table_id) {
+				table = &copy->table_list[i];
+				break;
+			}
+		}
+		if (!table)
+			return -ENOENT;
+	}
+
+	table_offset = le16_to_cpu(table->offset);
+	table_size = le16_to_cpu(table->size);
+	if (!table_size)
+		return -ENOENT;
+	if (table_offset + table_size > copy->binary_size ||
+	    table_offset + table_size > copy->size)
+		return -ERANGE;
+
+	if (offset)
+		*offset = table_offset;
+	if (size)
+		*size = table_size;
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_map(struct sriov_ip_discovery_copy *copy)
+{
+	struct binary_header_v2 *bhdr_v2;
+	size_t header_size;
+	u16 harvest_offset;
+	u16 ipd_offset;
+	u16 major;
+	int r;
+
+	if (!copy->data || copy->size < sizeof(*copy->bhdr))
+		return -EINVAL;
+
+	copy->bhdr = (struct binary_header *)copy->data;
+	if (le32_to_cpu(copy->bhdr->binary_signature) != BINARY_SIGNATURE)
+		return -EINVAL;
+
+	major = le16_to_cpu(copy->bhdr->version_major);
+	copy->binary_size = le16_to_cpu(copy->bhdr->binary_size);
+	if (!copy->binary_size || copy->binary_size > copy->size)
+		return -ERANGE;
+
+	if (major >= 2) {
+		if (copy->size < sizeof(*bhdr_v2))
+			return -EINVAL;
+
+		bhdr_v2 = (struct binary_header_v2 *)copy->data;
+		copy->table_count = le16_to_cpu(bhdr_v2->num_tables);
+		if (!copy->table_count)
+			return -EINVAL;
+		if (check_mul_overflow((size_t)copy->table_count,
+				       sizeof(*copy->table_list),
+				       &header_size))
+			return -EOVERFLOW;
+		if (check_add_overflow(header_size, sizeof(*bhdr_v2),
+				       &header_size))
+			return -EOVERFLOW;
+		if (header_size > copy->binary_size || header_size > copy->size)
+			return -ERANGE;
+
+		copy->table_list = bhdr_v2->table_list;
+	} else if (major == 1) {
+		copy->table_count = TOTAL_TABLES;
+		copy->table_list = copy->bhdr->table_list;
+	} else {
+		return -EINVAL;
+	}
+
+	r = sriov_ip_discovery_table_bounds(copy, IP_DISCOVERY,
+					    &ipd_offset, NULL);
+	if (r)
+		return r;
+	if (ipd_offset + sizeof(*copy->ihdr) > copy->binary_size)
+		return -ERANGE;
+
+	copy->ihdr = (struct ip_discovery_header *)(copy->data + ipd_offset);
+	if (le32_to_cpu(copy->ihdr->signature) != DISCOVERY_TABLE_SIGNATURE)
+		return -EINVAL;
+
+	r = sriov_ip_discovery_table_bounds(copy, HARVEST_INFO,
+					    &harvest_offset, NULL);
+	if (r)
+		return r;
+	if (harvest_offset + sizeof(copy->htbl->header) > copy->binary_size)
+		return -ERANGE;
+
+	copy->htbl = (struct harvest_table *)(copy->data + harvest_offset);
+	if (le32_to_cpu(copy->htbl->header.signature) != HARVEST_TABLE_SIGNATURE)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_update_table_checksums(struct sriov_ip_discovery_copy *copy)
+{
+	struct table_info *table;
+	u16 table_offset;
+	u16 table_size;
+	int i;
+
+	for (i = 0; i < copy->table_count; i++) {
+		u16 checksum;
+
+		table = &copy->table_list[i];
+		table_offset = le16_to_cpu(table->offset);
+		table_size = le16_to_cpu(table->size);
+		if (table_offset + table_size > copy->binary_size ||
+		    table_offset + table_size > copy->size)
+			return -ERANGE;
+
+		checksum = sriov_ip_discovery_checksum(copy->data +
+							      table_offset,
+						       table_size);
+		table->checksum = cpu_to_le16(checksum);
+	}
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_update_binary_checksum(struct sriov_ip_discovery_copy *copy)
+{
+	u32 checksum_offset = offsetof(struct binary_header, binary_size);
+
+	if (checksum_offset > copy->binary_size)
+		return -ERANGE;
+
+	copy->bhdr->binary_checksum =
+		cpu_to_le16(sriov_ip_discovery_checksum(copy->data +
+							       checksum_offset,
+							copy->binary_size -
+							       checksum_offset));
+
+	return 0;
+}
+
+static u32 sriov_ip_discovery_ip_size(struct ip_v4 *ip, bool addr_64_bit)
+{
+	u32 base_addr_size = addr_64_bit ? sizeof(u64) : sizeof(u32);
+
+	return sizeof(*ip) + ip->num_base_address * base_addr_size;
+}
+
+static u64
+sriov_ip_discovery_harvest_mask(struct harvest_table *htbl, u16 hw_id,
+				unsigned int *num_harvested)
+{
+	u64 harvest_mask = 0;
+	unsigned int i;
+
+	*num_harvested = 0;
+	if (hw_id == MP0_HWID)
+		return 0;
+
+	for (i = 0; i < SRIOV_IPD_HARVEST_TABLE_ENTRIES; i++) {
+		if (!htbl->list[i].hw_id)
+			break;
+		if (le16_to_cpu(htbl->list[i].hw_id) != hw_id)
+			continue;
+
+		(*num_harvested)++;
+		if (htbl->list[i].number_instance < BITS_PER_TYPE(u64))
+			harvest_mask |= BIT_ULL(htbl->list[i].number_instance);
+	}
+
+	return harvest_mask;
+}
+
+static unsigned int
+sriov_ip_discovery_group_copy_count(unsigned int num_vfs, u16 hw_id,
+				    unsigned int num_instances,
+				    unsigned int num_harvested)
+{
+	unsigned int available;
+	unsigned int divisor;
+
+	if (num_instances <= num_harvested)
+		return 1;
+
+	available = num_instances - num_harvested;
+	if (num_vfs == 8 &&
+	    hw_id != GC_HWID && hw_id != SDMA0_HWID && hw_id != UMC_HWID)
+		divisor = 4;
+	else
+		divisor = max(num_vfs, 1U);
+
+	return max(available / divisor, 1U);
+}
+
+static int
+sriov_ip_discovery_trim_die(struct amdgpu_device *adev,
+			    struct sriov_ip_discovery_copy *pf_copy,
+			    struct sriov_ip_discovery_copy *vf_copy,
+			    u16 die_offset)
+{
+	struct die_header *dst_dhdr;
+	struct die_header *src_dhdr;
+	bool addr_64_bit;
+	u32 dst_offset;
+	u32 src_offset;
+	u16 num_ips;
+	u16 total_ips = 0;
+	unsigned int processed = 0;
+
+	if (die_offset + sizeof(*src_dhdr) > pf_copy->binary_size ||
+	    die_offset + sizeof(*dst_dhdr) > vf_copy->binary_size)
+		return -ERANGE;
+
+	src_dhdr = (struct die_header *)(pf_copy->data + die_offset);
+	dst_dhdr = (struct die_header *)(vf_copy->data + die_offset);
+	num_ips = le16_to_cpu(src_dhdr->num_ips);
+	src_offset = die_offset + sizeof(*src_dhdr);
+	dst_offset = die_offset + sizeof(*dst_dhdr);
+	addr_64_bit = pf_copy->ihdr->base_addr_64_bit;
+
+	while (processed < num_ips) {
+		struct ip_v4 *first_ip;
+		unsigned int group_instances;
+		unsigned int num_harvested;
+		unsigned int num_to_copy;
+		unsigned int instances = 0;
+		unsigned int copied = 0;
+		u32 group_offset;
+		u32 walk_offset;
+		u64 harvest_mask;
+		u16 hw_id;
+
+		if (src_offset + sizeof(*first_ip) > pf_copy->binary_size)
+			return -ERANGE;
+
+		first_ip = (struct ip_v4 *)(pf_copy->data + src_offset);
+		hw_id = le16_to_cpu(first_ip->hw_id);
+		group_offset = src_offset;
+		walk_offset = src_offset;
+
+		while (processed + instances < num_ips) {
+			struct ip_v4 *ip;
+			u32 ip_size;
+
+			if (walk_offset + sizeof(*ip) > pf_copy->binary_size)
+				return -ERANGE;
+
+			ip = (struct ip_v4 *)(pf_copy->data + walk_offset);
+			if (le16_to_cpu(ip->hw_id) != hw_id)
+				break;
+
+			ip_size = sriov_ip_discovery_ip_size(ip, addr_64_bit);
+			if (walk_offset + ip_size > pf_copy->binary_size)
+				return -ERANGE;
+
+			walk_offset += ip_size;
+			instances++;
+		}
+		if (!instances)
+			return -EINVAL;
+
+		harvest_mask =
+			sriov_ip_discovery_harvest_mask(pf_copy->htbl,
+							hw_id,
+							&num_harvested);
+		num_to_copy =
+			sriov_ip_discovery_group_copy_count(adev->num_vfs,
+							    hw_id,
+							    instances,
+							    num_harvested);
+
+		group_instances = instances;
+		walk_offset = group_offset;
+		while (instances--) {
+			struct ip_v4 *ip;
+			u32 ip_size;
+
+			if (walk_offset + sizeof(*ip) > pf_copy->binary_size)
+				return -ERANGE;
+
+			ip = (struct ip_v4 *)(pf_copy->data + walk_offset);
+			ip_size = sriov_ip_discovery_ip_size(ip, addr_64_bit);
+			if (walk_offset + ip_size > pf_copy->binary_size)
+				return -ERANGE;
+
+			if (ip->instance_number < 64 &&
+			    (harvest_mask & BIT_ULL(ip->instance_number))) {
+				walk_offset += ip_size;
+				continue;
+			}
+			if (copied >= num_to_copy) {
+				walk_offset += ip_size;
+				continue;
+			}
+			if (dst_offset + ip_size > vf_copy->binary_size)
+				return -ERANGE;
+
+			memcpy(vf_copy->data + dst_offset,
+			       pf_copy->data + walk_offset, ip_size);
+			dst_offset += ip_size;
+			walk_offset += ip_size;
+			copied++;
+			total_ips++;
+		}
+
+		src_offset = walk_offset;
+		processed += group_instances;
+	}
+
+	dst_dhdr->die_id = src_dhdr->die_id;
+	dst_dhdr->num_ips = cpu_to_le16(total_ips);
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_trim_ip_list(struct amdgpu_device *adev,
+				struct sriov_ip_discovery_copy *pf_copy,
+				struct sriov_ip_discovery_copy *vf_copy)
+{
+	u16 num_dies = le16_to_cpu(pf_copy->ihdr->num_dies);
+	u16 num_xcc = hweight32(adev->gfx.xcc_mask);
+	unsigned int i;
+
+	if (!num_xcc)
+		num_xcc = 1;
+	if (adev->num_vfs && num_xcc % adev->num_vfs)
+		return -EINVAL;
+	if (num_dies > ARRAY_SIZE(pf_copy->ihdr->die_info))
+		return -ERANGE;
+
+	for (i = 0; i < num_dies; i++) {
+		u16 die_offset = le16_to_cpu(pf_copy->ihdr->die_info[i].die_offset);
+		int r;
+
+		r = sriov_ip_discovery_trim_die(adev, pf_copy, vf_copy,
+						die_offset);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_patch_nps(struct amdgpu_device *adev,
+			     struct sriov_ip_discovery_copy *copy,
+			     u64 vf_fb_offset, u64 vf_fb_size)
+{
+	struct nps_info_v1_0 *nps_info;
+	u64 pf_lfb_adjusted = 0;
+	u16 nps_offset;
+	u16 nps_size;
+	u32 count;
+	int r;
+	int i;
+
+	r = sriov_ip_discovery_table_bounds(copy, NPS_INFO, &nps_offset,
+					    &nps_size);
+	if (r == -ENOENT)
+		return 0;
+	if (r)
+		return r;
+	if (nps_size < sizeof(*nps_info))
+		return -ERANGE;
+
+	nps_info = (struct nps_info_v1_0 *)(copy->data + nps_offset);
+	if (le16_to_cpu(nps_info->header.version_major) != 1 ||
+	    le16_to_cpu(nps_info->header.version_minor) != 0)
+		return -EINVAL;
+
+	count = le32_to_cpu(nps_info->count);
+	if (!count || count > NPS_INFO_TABLE_MAX_NUM_INSTANCES)
+		return -ERANGE;
+
+	if (adev->gmc.vram_start > adev->gmc.fb_start)
+		pf_lfb_adjusted = adev->gmc.vram_start - adev->gmc.fb_start;
+
+	if (adev->num_vfs == 1) {
+		for (i = 0; i < count; i++) {
+			u64 base = le64_to_cpu(nps_info->instance_info[i].base_address);
+			u64 limit = le64_to_cpu(nps_info->instance_info[i].limit_address);
+			u64 vf_base;
+			u64 vf_limit;
+
+			base = base > pf_lfb_adjusted ? base - pf_lfb_adjusted : 0;
+			limit = limit > pf_lfb_adjusted ? limit - pf_lfb_adjusted : 0;
+			vf_base = base > vf_fb_offset ? base - vf_fb_offset : 0;
+			if (limit > vf_fb_offset + vf_fb_size)
+				vf_limit = vf_fb_size - 1;
+			else
+				vf_limit = limit > vf_fb_offset ?
+					   limit - vf_fb_offset : 0;
+
+			if (adev->gmc.xgmi.num_physical_nodes > 1) {
+				vf_base += vf_fb_size *
+					   adev->gmc.xgmi.physical_node_id;
+				vf_limit += vf_fb_size *
+					    adev->gmc.xgmi.physical_node_id;
+			}
+
+			nps_info->instance_info[i].base_address =
+				cpu_to_le64(vf_base);
+			nps_info->instance_info[i].limit_address =
+				cpu_to_le64(vf_limit);
+		}
+	} else if (adev->num_vfs >= count) {
+		u64 vf_base = 0;
+		u64 vf_limit = vf_fb_size - 1;
+
+		if (adev->gmc.xgmi.num_physical_nodes > 1) {
+			vf_base += vf_fb_size * adev->gmc.xgmi.physical_node_id;
+			vf_limit += vf_fb_size *
+				    adev->gmc.xgmi.physical_node_id;
+		}
+
+		nps_info->count = cpu_to_le32(1);
+		memset(nps_info->instance_info, 0,
+		       sizeof(nps_info->instance_info));
+		nps_info->instance_info[0].base_address = cpu_to_le64(vf_base);
+		nps_info->instance_info[0].limit_address = cpu_to_le64(vf_limit);
+	} else {
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_prepare_host_vf(struct amdgpu_device *adev,
+				   unsigned int vf_idx,
+				   u64 vf_fb_offset, u64 vf_fb_size,
+				   u8 *buf, size_t buf_size,
+				   size_t *image_size)
+{
+	struct sriov_ip_discovery_copy pf_copy = { 0 };
+	struct sriov_ip_discovery_copy vf_copy = { 0 };
+	u16 copy_size;
+	u16 first_die_offset;
+	u16 gc_offset;
+	u16 gc_size;
+	u16 harvest_offset;
+	u16 mall_offset;
+	u16 mall_size;
+	u16 nps_offset;
+	u16 nps_size;
+	u16 vcn_offset;
+	u16 vcn_size;
+	int r;
+
+	if (!adev->discovery.bin || !adev->discovery.size || !buf || !image_size)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs || adev->discovery.size > buf_size)
+		return -ERANGE;
+
+	pf_copy.data = adev->discovery.bin;
+	pf_copy.size = adev->discovery.size;
+	r = sriov_ip_discovery_map(&pf_copy);
+	if (r)
+		return r;
+
+	memset(buf, 0, buf_size);
+	if (!le16_to_cpu(pf_copy.ihdr->num_dies))
+		return -ERANGE;
+	first_die_offset = le16_to_cpu(pf_copy.ihdr->die_info[0].die_offset);
+	if (first_die_offset + sizeof(struct die_header) > pf_copy.binary_size)
+		return -ERANGE;
+	if (first_die_offset + sizeof(struct die_header) > buf_size)
+		return -ERANGE;
+
+	/* Copy binary header through the first die header. */
+	copy_size = first_die_offset + sizeof(struct die_header);
+	memcpy(buf, pf_copy.data, copy_size);
+
+	r = sriov_ip_discovery_table_bounds(&pf_copy, HARVEST_INFO,
+					    &harvest_offset, NULL);
+	if (r)
+		return r;
+	memcpy(buf + harvest_offset, pf_copy.data + harvest_offset,
+	       sizeof(u32));
+
+	vf_copy.data = buf;
+	vf_copy.size = buf_size;
+	r = sriov_ip_discovery_map(&vf_copy);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_table_bounds(&pf_copy, GC, &gc_offset, &gc_size);
+	if (r)
+		return r;
+	memcpy(buf + gc_offset, pf_copy.data + gc_offset, gc_size);
+
+	if (!sriov_ip_discovery_table_bounds(&pf_copy, VCN_INFO,
+					     &vcn_offset, &vcn_size))
+		memcpy(buf + vcn_offset, pf_copy.data + vcn_offset, vcn_size);
+
+	if (!sriov_ip_discovery_table_bounds(&pf_copy, MALL_INFO,
+					     &mall_offset, &mall_size))
+		memcpy(buf + mall_offset, pf_copy.data + mall_offset, mall_size);
+
+	if (!sriov_ip_discovery_table_bounds(&pf_copy, NPS_INFO,
+					     &nps_offset, &nps_size))
+		memcpy(buf + nps_offset, pf_copy.data + nps_offset, nps_size);
+
+	r = sriov_ip_discovery_trim_ip_list(adev, &pf_copy, &vf_copy);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_patch_nps(adev, &vf_copy,
+					 vf_fb_offset, vf_fb_size);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_update_table_checksums(&vf_copy);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_update_binary_checksum(&vf_copy);
+	if (r)
+		return r;
+
+	*image_size = pf_copy.binary_size;
+
+	return 0;
+}
+
+const struct sriov_ip_discovery_funcs
+sriov_ip_discovery_funcs = {
+	.prepare_vf = sriov_ip_discovery_prepare_host_vf,
+};
+
+int sriov_ip_discovery_prepare_vf(struct amdgpu_device *adev,
+				  unsigned int vf_idx,
+				  u64 vf_fb_offset, u64 vf_fb_size,
+				  u8 *buf, size_t buf_size,
+				  size_t *image_size)
+{
+	if (!adev->sriov || !adev->sriov->ip_discovery_funcs ||
+	    !adev->sriov->ip_discovery_funcs->prepare_vf)
+		return -EOPNOTSUPP;
+
+	return adev->sriov->ip_discovery_funcs->prepare_vf(adev, vf_idx,
+							   vf_fb_offset,
+							   vf_fb_size, buf,
+							   buf_size,
+							   image_size);
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h
new file mode 100644
index 000000000000..f31e745ce4a4
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h
@@ -0,0 +1,47 @@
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
+#ifndef __SRIOV_IP_DISCOVERY_H__
+#define __SRIOV_IP_DISCOVERY_H__
+
+#include <linux/types.h>
+
+struct amdgpu_device;
+
+struct sriov_ip_discovery_funcs {
+	int (*prepare_vf)(struct amdgpu_device *adev, unsigned int vf_idx,
+			  u64 vf_fb_offset, u64 vf_fb_size, u8 *buf,
+			  size_t buf_size, size_t *image_size);
+};
+
+extern const struct sriov_ip_discovery_funcs
+	sriov_ip_discovery_funcs;
+
+int sriov_ip_discovery_prepare_vf(struct amdgpu_device *adev,
+				  unsigned int vf_idx,
+				  u64 vf_fb_offset, u64 vf_fb_size,
+				  u8 *buf, size_t buf_size,
+				  size_t *image_size);
+
+#endif
-- 
2.34.1

