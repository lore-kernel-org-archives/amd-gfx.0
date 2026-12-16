Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E30D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vFAQh/oJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCA75112A20;
	Wed, 16 Dec 2026 15:29:24 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011027.outbound.protection.outlook.com [40.107.208.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30DCF112A13
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:29:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bxtyOAG0l/mylODIuV9cWyTsKCKcLIGvOGsIJZo0pDe5Vu6XIUKFxTK9+V4c1mPSkgblqdj4W9k5Vkh44lL51FtvpbJkcp5RXK+QQKhJ2+DDDKr66au+YQeKkIY5+pn4IC5oU9Tuq50k7nn6ecKyVhkxkW0jL1ORk7hF6QV4ZEIQjIryD+N5VKJGc+TYqsWV2Vx64GmELwla2WMciaCTrJXwvGPeHQ/M8NK4a/cKE/4OPA5y5BNDWSIo2x7dttwtl2Wo1FE6XB3Et05bH8/Oy/YD33PysH59Zlh4dBPXjUnizLNZW0WtVvza9sI/uKmf8ODyn9oQxF6kvFWhMWPCAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zLdzKmCyWRk9AuNKh/5DU5+eekD+uMQX9eqOoX3adT8=;
 b=buSuUPjw9AWoF0JGGTXW/0xqgfUkBGF+RyqA47tKfqTbJzXZ8/DEyVYeqBIr9/BEwD7XKQqWmvw0TYNp/Yqv3gXd4tQ0r71Jc/Egd4Jxj+NAwSDlnQ4C9ER2uCr/rpGZiulSJ6Bo1C9xAJr3FQxJbp5ev7Lq0/r+G7eg+Gg85S7qzWp1OKBLsnBlENx8Um/yE/BPbcn96SX1e5FqOee7oUdGrUOicoGToNeoYOVVOhBc/08dW8MNXO+jidpCLfiDIOyn/iRIm4FiKNiHY/W9aeWoBSJxp+ygJO1/PEqx5tiVIr+zmgMBMlY+guo+LxFece0cvNOdVy+xpL6AG50NsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zLdzKmCyWRk9AuNKh/5DU5+eekD+uMQX9eqOoX3adT8=;
 b=vFAQh/oJs1jeC/yGNIctwqJmf1km2qCeFGT36UOs5jx6NVeSVpLBaAeS0Jn+mBQ7YaBsA2EHDRBfA7M2liDSTo/+VWdZPnnvlg9n9m4h2v37XHovgQPlOUktKyjTvB5zd2oY+EhsrQ/j844Fm5PznZImEYiJ2y7FSHoUO5qLAW4=
Received: from DSSP221CA0001.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:3d5::13) by
 IA1PR12MB7520.namprd12.prod.outlook.com (2603:10b6:208:42f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.16; Wed, 16 Dec 2026 15:29:14 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:8:3d5:cafe::83) by DSSP221CA0001.outlook.office365.com
 (2603:10b6:8:3d5::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:29:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001C5.mail.protection.outlook.com (10.167.23.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 15:29:13 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 09:29:09 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 07:29:09 -0800
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 09:29:08 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v6 2/3] drm/amdkfd: allocate the CWSR buffer in contiguous CPU
 visible VRAM
Date: Wed, 16 Dec 2026 10:29:05 -0500
Message-ID: <20261216152906.417388-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216152906.417388-1-James.Zhu@amd.com>
References: <20261216152906.417388-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|IA1PR12MB7520:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b715f0c-234d-4483-b979-08df5b89572f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|56012099006|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nu86TH9v4Q0+5S6Njtb6bWeRYQ49JQUuaquYh4vOFTiEzya2rszaeyl/v47YhcJCs1SqLCmz9QZSUD1KjumlbTXgAh/XwRIbvQ9CKjQ18/1M+t7reFA6eUxmP++gvcoMmlLUkA9H0QEp3mPBNPuD8nk/f/Iu0+tt4Q3Tx6vS+TDBmsUEXvrlg97QuN18m5NOhxjvcNhMPMJ8bg2gRBbRnFMGB3SD2lr0vooZt4fiVt5e/e0rJBC7dUXWNoza8pVrdgAVioevD6HRPTt/orrt6WH47kuBP4luh6x45UOG795EqCnfAOifMsJitHBCVicOPTQ0RFPzahfb6n65tLpYa18krhY4z5b169iG2hmbbSC+c1Zndaj6SI94V5figqMtDK3vIQhnpvw+vUalXgm34HLgMPJ71meUpzclPzYfSTFb0YFwxXlnnHWgZ0xDm/kr5qeIAVE9wmIFHdMX3z8/ysaoQ6xh0NSliXQWZnCLxwiWXPxRFi3dCXiGtldO9HCOZcLUsXBY04zmiG3ay1rs0pVsDnedAJzyF3l9zK2te1fSpZ9GDSGHbUT6JVysxvdtc1elMjYxO88jnVlrRgbaIts3lfmY7hRUr7rjc7jrbmYUBz3/bCrRBcytx5WVzvp0UDS9K09bTYwiu3aGDwGl4ev4WgvzW44UocCIQMqsNsWeJiPrY1/jbJ03L+e6bbek2UUZ97S9iEgY/KCst9H8PA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RS3UF5UUwpeon4IqL8tc8EB+n+K9iMcmhCTY/usIZA30zEZHPcSOXrA8Sl4aOOIzMLjj5S8SJ7SggDD1sn73pHNGqUI7wLtvIPy7jADfW3Tx6Y5JmXwVjXxz2Cmlus52RVY4OkGPI1F8v/HgKGu060Ns8nXOSvs+F2Z6YVuU28CounX0yxSXV8Qy/+a8we8Kj99kxLAVe/Z8FzWOgw83YPm66JfxeYzHfTJ/8H/2jPROIAxeE+tHDKVXXQKxEurm5s2OYuYiWbHV5r5FpZdhGm6AWQGcfwgPXmLXzsk+QwBCahFdgI9109/kcaAaZIZDxGEf4xLUhgb4foF2v29b8dSvQgJxv0s+1/UfI/3aADoSQtcLG6ysFca6Z7/E3cXbkSb2+iQMRAZWGAFrPhn5IWTPlcf8lK0OxPT7ah7we3XI/6fwH7dpYguzMUBJaH74
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:29:13.8773 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b715f0c-234d-4483-b979-08df5b89572f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7520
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel also maps the buffer linearly from its first block through
the BAR. When VRAM is too fragmented for one 8 KB block the VRAM manager
splits the buffer into two separate pages, and the mapping then covers an
unrelated page: the trap handler can be written over other VRAM, and one
page of the buffer is never initialized.

The kernel always writes this buffer, so ask for CPU visible and
contiguous VRAM from the start. For a device BO the VRAM manager still
falls back to separate pages when no contiguous range is free, but
amdgpu_bo_pin(), which runs before the kernel mapping is made, then moves
the buffer to a contiguous range, evicting other buffers if needed, or
fails.

v2: new patch (sashiko-bot)
v6: also ask for a contiguous buffer, without a fallback to system
    memory, squashed from v5 3/4 (Philip Yang)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 0e41b9f566d6..ed0d840d2a7f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1677,6 +1677,16 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
 
+	/*
+	 * The kernel writes this buffer through a mapping that is linear from
+	 * its first block. Ask for CPU visible VRAM, or pinning it for the
+	 * kernel mapping moves it after the GPU mapping was set up, and for a
+	 * contiguous buffer, the pin makes it contiguous if VRAM is fragmented.
+	 */
+	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
+			 KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
+
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
-- 
2.56.1

