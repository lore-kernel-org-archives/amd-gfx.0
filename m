Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640B2606A32C
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NscGcCQ6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0398C10F1DE;
	Fri, 18 Dec 2026 05:16:44 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013013.outbound.protection.outlook.com
 [40.93.201.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C53D210F1BB
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:16:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlHiW7vQGgWr4YGF0/K7cCRXrg7n8PBTfLTRNCdLJuYnnzUUb1p2uNgElrzk+zHR6Kk9L19sDt/wM9PSiwadj9tvSkirqv2Jpg8+L1ZsKDTpLpMSQwGkM5jcD2FTCM2/G6DVy8nNyIOhcD+TGRk28pdKTvBZz2wgZyJEKsqt7jUbrNj7pn889Tlpt/702O9FS4rP1ydrlthI1n8I/e9u6yUAMxqO17Y/7sEiFfh4nkO2b4rbRk9vZraAxBYJ6AjBYPP0ULITGgM4LZqDaMZDP6tzPmHk2S2kzX+t1nNvBEIqAh1zZQfUVBvp7lklI29HXLNUJBR05fDZQTK0bbUVjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3gbyKyjcmvvnk9Ik/PvCzjYSdtO51OUg6jYK7JfWxHs=;
 b=Gfed5AkQ/L+VAxoRE/Mlod+ZtB0Uxz7t435HEI95icGoRl5achP7ItzrGcVkBwwYR/ZoABvReV7RA8lIhDlCzG0vPezgAGMBkAGAQJA87vji0cQ8kvxv6OC9QsbhDfWmL5oaZB0Ps+iXrM4t23vQgz5gKF8kMjBjTxUiuR2mtQx0L66iwxDHy6OJvEO0RdHtQxRyIH1JKbNklWcTpBpozCsXI81ldrCjzJGye5TmYFMjwPB5NDRYoGo/fK5t/5dKY30iEh4Ma/QmxMPJYRilTDgN42QFNk+oF+vIfv8+ZVFdIxmSkMKgWfT3wpqKkU2UC7aQSWQHshgcDbPmGhWbrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3gbyKyjcmvvnk9Ik/PvCzjYSdtO51OUg6jYK7JfWxHs=;
 b=NscGcCQ6oB05Lg7f6ouJqr2qaFXh8S2KMnrd3A29TWWGC2tksghB3YNxDub3mSLhG/t/4umwqcKNtVoburGZmWL9NkSE9f0oc9/F7N3NlncqCeGu6FkdYLfafv23l/ZJ+NiyO+iJW1+rxDSH3ArQHHoDLSl9ufyHNydEY4ZAtCk=
Received: from BN9PR03CA0085.namprd03.prod.outlook.com (2603:10b6:408:fc::30)
 by SJ1PR12MB6339.namprd12.prod.outlook.com (2603:10b6:a03:454::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 05:16:25 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:fc:cafe::9f) by BN9PR03CA0085.outlook.office365.com
 (2603:10b6:408:fc::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:16:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 05:16:24 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 23:16:23 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>
Subject: [PATCH v15 4/9] drm/amdgpu: add NVE common layer and firmware loading
Date: Fri, 18 Dec 2026 00:16:04 -0500
Message-ID: <20261218051609.2976483-5-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218051609.2976483-1-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|SJ1PR12MB6339:EE_
X-MS-Office365-Filtering-Correlation-Id: 962a0e0d-248e-4c2f-9209-08df5cc60fe6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|261022115727099003|10067099003|261026121527099003|260925022911599003|260925021311599003|260925021911599003|261021130227099003|261009223327099003|261009223027099003|261102123227099003|261009221227099003|261026135527099003|261022075727099003|261009221727099003|261026140227099003|261021135927099003|261022113327099003|261021133027099003|261028144727099003|261022105027099003|261026130827099003|261021123027099003|261021121427099003|261009220027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: SGfFml3tFSTaTfNJ65vj/U1gOiX2GRdQ3yT2qbkhN80M4PzcEV4kY+mzKtcy50EOoI7VzWhS8wIiRiAe+sH7v8U6xotFi65Yq7jp7psK9VRz7OMzqba9hbTIEOURGq/CaoZukpFnnvAIXHleXWmr3t/SzEUumLHObchZ8WKeAuuvqjINS84vwZ/n6OiLR0UF/BXXwKM+mQLUSdGfG/p8t8xLZ5qLrOL8pJ5y6Ra8FDfBbCZqVYeMz1DqChCivzn62FCPzUgEkoxy7Uxw/jkjcKf3RoFnqd7ZtUGY+zNey1sA8CGdYWu4db4sPl63BtegWHzAmmRrseAuW7UQSqRwexwQcSQPK78D9Ni2IBN5uK6+PmLKzxzBUgtagFUnU6n91QKHoymQ/zgFN82jd0ia20RZAfnT3Z/LPfS8ALKi3zTwFf4eJZwVMciyrPN68DMw6PiepsQSHuCXFwNQJIa0z157SHlv+SwprujV3y1q9yGKIXBCXfHjRajCmUs+tvqjVck8bfbxyJfFLK+ua5PQsegqtNDXx3QvyIgJe56oiV1G7mVV0SbQU0yUTZ5zG49P/Yh3Q4qEbJZ58aum+yE02jMQhJg25d63IqtlF0+p8c7HOwGrQBryshh9VulDtuTus46KAQ9H9iBAF/MrcKwwi1v3nGFU/YAeZx/t6geSbStLx6RJNOEskYDI3setck1bMJvGZzEEtVQjOpvyv4VNnw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(261022115727099003)(10067099003)(261026121527099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021130227099003)(261009223327099003)(261009223027099003)(261102123227099003)(261009221227099003)(261026135527099003)(261022075727099003)(261009221727099003)(261026140227099003)(261021135927099003)(261022113327099003)(261021133027099003)(261028144727099003)(261022105027099003)(261026130827099003)(261021123027099003)(261021121427099003)(261009220027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1/HfCiJw+wJmE9jup5KpMVqnrfkz6uT/EwiQSvhYR9Tv5whyqWs1S1xGK+YK0zRcbNjis9F1timX+DhoF8MhMV1/Ldjc42YVfHOAP7aqkIzTV9FznVhtyh/PwpTkkwla0nOj+fXmPcUU+UlyAh6t7jjaNaUkrUA6pwn1Dutpq503EX62JAYgJtMj5aTQIJ6jOxwtQYyq/wxel2vqR2kZ6GjhvMHmEhVUYmAUNCPYPlWKq72IERKmjf+tnSdv1VZhe8oLsBpBAsu2XGdtCvAY5vqCZUgdAKPPuSeQUbcUartA4oyfDTOGjr70yABbhWSJ2Xu4Jj64Y0xZux6zqh15lxAUqDfkHDKw8ijmEvItcaoBThQcwszjxzqJ1IFxcgnfGjoITpNUD3PzzyVTxJ+ceSOHgvc/eli7jCxJD7W9Gj4Exuy4ebXzBJKsjzQgAEF4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:16:24.9522 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 962a0e0d-248e-4c2f-9209-08df5cc60fe6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6339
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

Add the device-wide NVE state, the NVE common helper layer, and the
single-bundle firmware loading path. This introduces struct amdgpu_nve,
the per-subsystem firmware bundle descriptor and header, the NVE ucode
ids, the NVE_HWIP block, and the nvefw_log module parameter used for
firmware log control.

Also add the NVE hardware IP and ring types, the queue type table, the
interrupt handler, the firmware log debugfs nodes, and the ring reset
entry point, which tries a queue reset before an instance reset.

Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v13:
- ring reset: take reset_domain->sem for read and stop the scheduler
  again, because debugfs IB tests and PCI recovery also restart the
  schedulers; return 0 when the timed-out fence has already signaled
- fwlog: move the read pointer past empty entries when there is
  nothing to copy
v12:
- early_init: check that the firmware file holds the v1 header and
  the payload it points to
- fwlog: move the read pointer only after copy_to_user() succeeds and
  only when the log did not restart, so -EFAULT loses no entries
- fwlog: __le16/__le32 for the log header and the entry sizes shared
  with the firmware
- begin_use: do not wake NVE for a ring that is not ready
- sw_fini: skip a ring that amdgpu_ring_init() did not finish; clear
  the NVE ucode pointer when the firmware is released
- drop a redundant fence write; the command queue init writes it
v10:
- psp_v15_0_3_get_fw_type(): add the NVE firmware types, as in
  psp_get_fw_type(); without them, PSP 15.0.3 fails the probe when
  the NVE 0.5.0 firmware file is present
v9:
- memset_io(): cast the context BO address to __iomem (sparse)
- init doorbell_lock and reset_mutex in sw_init, as VCN and JPEG do;
  destroy them in sw_fini and on the sw_init error path
v7:
- doorbell_lock is a mutex: the doorbell register access can sleep on
  an SR-IOV VF
v6:
- fwlog: drop the HDP invalidate and its barrier before the log reads;
  the invalidate does nothing on the parts with NVE
v5:
- fwlog: take reset_domain->sem for read around the fetch, so the HDP
  invalidate and the log reads do not run during a GPU reset
v4:
- idle work: re-arm before up_read() of the reset semaphore
- idle work: read last_used after the submit count
- fwlog: invalidate HDP before reading the log
v3:
- fwlog: return -EINVAL when the next entry does not fit, also after
  empty entries
- fwlog: use the fixed log size as the debugfs file size
- drop the NVE case in the legacy ucode naming; the generic decode
  gives the same name
- fwlog: guard the read with drm_dev_enter() and copy with memcpy_fromio()
v2:
- fwlog: copy entries to a system-RAM buffer under a lock shared with the
  context rebuild, copy to user space outside it; drop the VRAM copy buffer
- fwlog: use the driver's layout copy, take a runtime PM ref, return
  -EINVAL when the buffer is smaller than the next entry
- idle work: take reset_domain->sem; no sync cancel during a reset;
  sw_fini waits for it
- memory ordering for ->gated and submit_cnt; one jiffies snapshot per queue
- release the firmware on validation failure
- resume: return -ENODEV when the device is gone
- name NVE in devcoredump; drop the instance mask

 drivers/gpu/drm/amd/amdgpu/Makefile           |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c   |    7 +
 .../gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c  |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |    9 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h        |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c       | 1016 +++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h       |  337 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |   20 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c      |    6 +
 include/uapi/drm/amdgpu_drm.h                 |   10 +-
 14 files changed, 1435 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h

diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
index 6a5ce2b89378..cd191342098d 100644
--- a/drivers/gpu/drm/amd/amdgpu/Makefile
+++ b/drivers/gpu/drm/amd/amdgpu/Makefile
@@ -299,6 +299,9 @@ amdgpu-y += amdgpu_userq.o
 # add UALink manager support
 amdgpu-y += amdgpu_ualink.o ualink_v1_0.o
 
+# add NVE block
+amdgpu-y += amdgpu_nve.o
+
 ifneq ($(CONFIG_HSA_AMD),)
 AMDKFD_PATH := ../amdkfd
 include $(FULL_AMD_PATH)/amdkfd/Makefile
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa63a0..0291973164a5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -73,6 +73,7 @@
 #include "amdgpu_acp.h"
 #include "amdgpu_uvd.h"
 #include "amdgpu_vce.h"
+#include "amdgpu_nve.h"
 #include "amdgpu_vcn.h"
 #include "amdgpu_jpeg.h"
 #include "amdgpu_vpe.h"
@@ -258,6 +259,7 @@ extern int amdgpu_sg_display;
 extern int amdgpu_umsch_mm;
 extern int amdgpu_seamless;
 extern int amdgpu_umsch_mm_fwlog;
+extern int amdgpu_nvefw_log;
 
 extern int amdgpu_user_partt_mode;
 extern int amdgpu_agp;
@@ -789,6 +791,9 @@ struct amdgpu_device {
 	/* jpeg */
 	struct amdgpu_jpeg		jpeg;
 
+	/* nve */
+	struct amdgpu_nve		nve;
+
 	/* vpe */
 	struct amdgpu_vpe		vpe;
 
@@ -1297,6 +1302,7 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data,
 		      struct drm_file *filp);
 int amdgpu_proc_options_ioctl(struct drm_device *dev, void *data,
 			      struct drm_file *filp);
+enum nve_queue_type amdgpu_nve_get_queue_type(enum amdgpu_ring_type ring_type);
 
 /*
  * functions used by amdgpu_encoder.c
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
index 2d786639d081..49425bcfa870 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
@@ -2533,6 +2533,13 @@ int amdgpu_debugfs_init(struct amdgpu_device *adev)
 		amdgpu_debugfs_vcn_fwlog_init(adev, i, &adev->vcn.inst[i]);
 	}
 
+	for (i = 0; i < adev->nve.num_inst; i++) {
+		if (!(amdgpu_nvefw_log & 0xf))
+			break;
+
+		amdgpu_debugfs_nve_fwlog_init(adev, i, &adev->nve.inst[i]);
+	}
+
 	if (amdgpu_umsch_mm & amdgpu_umsch_mm_fwlog)
 		amdgpu_debugfs_umsch_fwlog_init(adev, &adev->umsch_mm);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 2d3fb87af00a..9b7088f57bc7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -78,6 +78,7 @@ const char *hw_ip_names[MAX_HWIP] = {
 	[XGMI_HWIP]		= "XGMI",
 	[DCI_HWIP]		= "DCI",
 	[PCIE_HWIP]		= "PCIE",
+	[NVE_HWIP]		= "NVE",
 };
 
 static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d8cf..4611bf986f52 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -239,6 +239,7 @@ int amdgpu_num_kcq = -1;
 int amdgpu_smartshift_bias;
 int amdgpu_use_xgmi_p2p = 1;
 int amdgpu_vcnfw_log;
+int amdgpu_nvefw_log;
 int amdgpu_sg_display = -1; /* auto */
 int amdgpu_user_partt_mode = AMDGPU_AUTO_COMPUTE_PARTITION_MODE;
 int amdgpu_umsch_mm;
@@ -975,6 +976,14 @@ module_param_named(num_kcq, amdgpu_num_kcq, int, 0444);
 MODULE_PARM_DESC(vcnfw_log, "Enable vcnfw log(0 = disable (default value), 1 = enable)");
 module_param_named(vcnfw_log, amdgpu_vcnfw_log, int, 0444);
 
+/**
+ * DOC: nvefw_log (int)
+ * Enable nvefw log output for debugging, the default is disabled.
+ */
+MODULE_PARM_DESC(nvefw_log,
+		 "Enable nvefw log (0 = disable, default). Lower nibble selects subsystems 0-3 as a bitmask, upper nibble selects log level.");
+module_param_named(nvefw_log, amdgpu_nvefw_log, int, 0444);
+
 /**
  * DOC: sg_display (int)
  * Disable S/G (scatter/gather) display (i.e., display from system memory).
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h
index 5dd6273982c4..e77976d0dda7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h
@@ -69,6 +69,7 @@ enum amd_hw_ip_block_type {
 	ATU_HWIP,
 	AIGC_HWIP,
 	UMSCH_HWIP,
+	NVE_HWIP,
 	MAX_HWIP
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
new file mode 100644
index 000000000000..35cf7fc9da60
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
@@ -0,0 +1,1016 @@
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
+#include <linux/firmware.h>
+#include <linux/module.h>
+#include <linux/dmi.h>
+#include <linux/pci.h>
+#include <linux/pm_runtime.h>
+#include <linux/debugfs.h>
+#include <drm/drm_drv.h>
+
+#include "amdgpu.h"
+#include "amdgpu_pm.h"
+#include "amdgpu_nve.h"
+#include "amdgpu_reset.h"
+
+#define FIRMWARE_NVE_0_5_0	"amdgpu/nve_0_5_0.bin"
+#define FIRMWARE_NVE_0_5_1	"amdgpu/nve_0_5_1.bin"
+
+#define NVE_LOAD_SS_INFO(nve, hdr, field, idx)					\
+	((nve)->subsys[(idx)].fw_version = le32_to_cpu((hdr)->field.fw_version))
+
+#define NVE_FW_VER_MAJOR(v)	(((v) >> 18) & 0xff)
+#define NVE_FW_VER_MINOR(v)	(((v) >> 10) & 0xff)
+#define NVE_FW_VER_REVISION(v)	((v) & 0x3ff)
+
+MODULE_FIRMWARE(FIRMWARE_NVE_0_5_0);
+MODULE_FIRMWARE(FIRMWARE_NVE_0_5_1);
+
+const char *amdgpu_nve_get_subsys_name(enum nve_subsystem_type type)
+{
+	switch (type) {
+	case NVE_SUB_SYSTEM__DSS:
+		return "DSS";
+	case NVE_SUB_SYSTEM__ESS:
+		return "ESS";
+	case NVE_SUB_SYSTEM__VPP:
+		return "VPP";
+	case NVE_SUB_SYSTEM__SSS:
+		return "SSS";
+	default:
+		return "UNKNOWN";
+	}
+}
+
+int amdgpu_nve_early_init(struct amdgpu_device *adev, int i)
+{
+	static const enum nve_subsystem_type order[] = {
+		NVE_SUB_SYSTEM__SSS, NVE_SUB_SYSTEM__DSS,
+		NVE_SUB_SYSTEM__ESS, NVE_SUB_SYSTEM__VPP,
+	};
+	const struct common_firmware_header *fw_hdr;
+	const struct nve_firmware_header_v1_0 *nve_hdr;
+	char ucode_prefix[25];
+	char banner[96];
+	uint16_t version_major;
+	uint32_t end;
+	int n = 0;
+	int r;
+
+	adev->nve.inst[i].adev = adev;
+	adev->nve.inst[i].inst = i;
+
+	/* NVE firmware is shared across instances; only inst[0] loads it. */
+	if (i != 0)
+		return 0;
+
+	amdgpu_ucode_ip_version_decode(adev, NVE_HWIP, ucode_prefix, sizeof(ucode_prefix));
+
+	r = amdgpu_ucode_request(adev, &adev->nve.fw,
+				 AMDGPU_UCODE_REQUIRED,
+				 "amdgpu/%s.bin", ucode_prefix);
+	if (r) {
+		dev_err(adev->dev, "Failed to load NVE firmware %s\n",
+			ucode_prefix);
+		amdgpu_ucode_release(&adev->nve.fw);
+		return r;
+	}
+
+	if (adev->nve.fw->size < sizeof(*nve_hdr)) {
+		dev_err(adev->dev, "NVE firmware too small (%zu bytes)\n",
+			adev->nve.fw->size);
+		amdgpu_ucode_release(&adev->nve.fw);
+		return -EINVAL;
+	}
+
+	fw_hdr = (const struct common_firmware_header *) adev->nve.fw->data;
+	version_major = le16_to_cpu(fw_hdr->header_version_major);
+
+	switch (version_major) {
+	case 1:
+		if (check_add_overflow(le32_to_cpu(fw_hdr->ucode_array_offset_bytes),
+				       le32_to_cpu(fw_hdr->ucode_size_bytes), &end) ||
+		    end > adev->nve.fw->size) {
+			dev_err(adev->dev, "NVE firmware payload out of bounds\n");
+			amdgpu_ucode_release(&adev->nve.fw);
+			return -EINVAL;
+		}
+
+		nve_hdr = (const struct nve_firmware_header_v1_0 *) adev->nve.fw->data;
+
+		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, sss, NVE_SUB_SYSTEM__SSS);
+		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, dss, NVE_SUB_SYSTEM__DSS);
+		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, ess, NVE_SUB_SYSTEM__ESS);
+		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, vpp, NVE_SUB_SYSTEM__VPP);
+
+		adev->nve.fw_version = le32_to_cpu(fw_hdr->ucode_version);
+
+		for (int s = 0; s < ARRAY_SIZE(order); s++) {
+			u32 v = adev->nve.subsys[order[s]].fw_version;
+
+			n += scnprintf(banner + n, sizeof(banner) - n,
+				       " %s: %u.%u.%u",
+				       amdgpu_nve_get_subsys_name(order[s]),
+				       NVE_FW_VER_MAJOR(v), NVE_FW_VER_MINOR(v),
+				       NVE_FW_VER_REVISION(v));
+		}
+		dev_info(adev->dev, "Found NVE firmware Version:%s\n", banner);
+
+		break;
+	default:
+		dev_err(adev->dev,
+			"unsupported NVE firmware header version %u\n",
+			version_major);
+		amdgpu_ucode_release(&adev->nve.fw);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+void amdgpu_nve_pg_init(struct amdgpu_device *adev)
+{
+	mutex_init(&adev->nve.pg.lock);
+}
+
+void amdgpu_nve_pg_fini(struct amdgpu_device *adev)
+{
+	mutex_destroy(&adev->nve.pg.lock);
+}
+
+const struct nve_queue_info amdgpu_nve_queue_info[NVE_QUEUE_TYPE__MAX] = {
+	[NVE_QUEUE_TYPE__DEC] = {
+		.name = "dec", .subsys = NVE_SUB_SYSTEM__DSS,
+		.slices = AMD_NVE_SLICE_BASE | AMD_NVE_SLICE_DEC,
+		.ring_type = AMDGPU_RING_TYPE_NVE_DEC, .ih_type = 0,
+		.reset_target = NVE_RESET_TARGET__DSS_DEC,
+	},
+	[NVE_QUEUE_TYPE__JPEG] = {
+		.name = "jpeg", .subsys = NVE_SUB_SYSTEM__DSS,
+		.slices = AMD_NVE_SLICE_BASE | AMD_NVE_SLICE_DEC,
+		.ring_type = AMDGPU_RING_TYPE_NVE_JPEG, .ih_type = 6,
+		.reset_target = NVE_RESET_TARGET__DSS_JPEG,
+	},
+	[NVE_QUEUE_TYPE__ENC] = {
+		.name = "enc", .subsys = NVE_SUB_SYSTEM__ESS,
+		.slices = AMD_NVE_SLICE_BASE | AMD_NVE_SLICE_ENC,
+		.ring_type = AMDGPU_RING_TYPE_NVE_ENC, .ih_type = 1,
+		.reset_target = NVE_RESET_TARGET__ESS_ENC,
+	},
+	[NVE_QUEUE_TYPE__VPP_VIDEO] = {
+		.name = "vpp", .subsys = NVE_SUB_SYSTEM__VPP,
+		.slices = AMD_NVE_SLICE_BASE | AMD_NVE_SLICE_ENC,
+		.ring_type = AMDGPU_RING_TYPE_NVE_VPP, .ih_type = 4,
+		.reset_target = NVE_RESET_TARGET__VPP_VIDEO,
+	},
+	[NVE_QUEUE_TYPE__VPP_ML] = {
+		.name = "vpp_ml", .subsys = NVE_SUB_SYSTEM__VPP,
+		.slices = AMD_NVE_SLICE_BASE | AMD_NVE_SLICE_ENC,
+		.ring_type = AMDGPU_RING_TYPE_NVE_VPP_ML, .ih_type = 5,
+		.reset_target = NVE_RESET_TARGET__VPP_ML,
+	},
+	[NVE_QUEUE_TYPE__AES_0] = {
+		.name = "aes0", .subsys = NVE_SUB_SYSTEM__SSS,
+		.slices = AMD_NVE_SLICE_BASE,
+		.ring_type = AMDGPU_RING_TYPE_NVE_AES_0, .ih_type = 2,
+		.reset_target = NVE_RESET_TARGET__NONE,
+	},
+	[NVE_QUEUE_TYPE__AES_1] = {
+		.name = "aes1", .subsys = NVE_SUB_SYSTEM__SSS,
+		.slices = AMD_NVE_SLICE_BASE,
+		.ring_type = AMDGPU_RING_TYPE_NVE_AES_1, .ih_type = 3,
+		.reset_target = NVE_RESET_TARGET__NONE,
+	},
+};
+
+enum nve_queue_type amdgpu_nve_get_queue_type(enum amdgpu_ring_type ring_type)
+{
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		if (amdgpu_nve_queue_info[q].ring_type == ring_type)
+			return q;
+	}
+
+	return NVE_QUEUE_TYPE__MAX;
+}
+
+enum nve_queue_type amdgpu_nve_ih_to_queue_type(uint32_t ih_type)
+{
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		if (amdgpu_nve_queue_info[q].ih_type == ih_type)
+			return q;
+	}
+
+	return NVE_QUEUE_TYPE__MAX;
+}
+
+static int amdgpu_nve_process_interrupt(struct amdgpu_device *adev,
+					struct amdgpu_irq_src *source,
+					struct amdgpu_iv_entry *entry)
+{
+	enum nve_queue_type qtype;
+	int i;
+
+	if (adev->nve.ih_decode(adev, entry, &i, &qtype))
+		return 0;
+	if (WARN_ON_ONCE(i < 0 || i >= adev->nve.num_inst))
+		return 0;
+
+	amdgpu_fence_process(&adev->nve.inst[i].ring[qtype]);
+
+	return 0;
+}
+
+static const struct amdgpu_irq_src_funcs amdgpu_nve_irq_funcs = {
+	.process = amdgpu_nve_process_interrupt,
+};
+
+/* Register the NVE trap for each IH client the IP version uses. */
+int amdgpu_nve_irq_init(struct amdgpu_device *adev, const unsigned int *clients,
+			int num_clients, unsigned int src_id)
+{
+	int i, r;
+
+	adev->nve.irq.num_types = adev->nve.num_inst;
+	adev->nve.irq.funcs = &amdgpu_nve_irq_funcs;
+
+	for (i = 0; i < num_clients; i++) {
+		r = amdgpu_irq_add_id(adev, clients[i], src_id, &adev->nve.irq);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+int amdgpu_nve_pg_power_switch_on(struct amdgpu_nve_inst *vinst, uint32_t slices)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_nve_pg *pg = &adev->nve.pg;
+	uint32_t add;
+	int r;
+
+	guard(mutex)(&pg->lock);
+
+	add = slices & ~pg->slices;
+	if (!add)
+		return 0;
+
+	r = adev->nve.set_power(adev, add, true);
+	if (r) {
+		adev->nve.set_power(adev, add, false);
+		return r;
+	}
+	dev_dbg(adev->dev, "NVE pg: power-on slices 0x%x\n", add);
+	WRITE_ONCE(pg->slices, pg->slices | add);
+	return 0;
+}
+
+int amdgpu_nve_pg_power_switch_off(struct amdgpu_nve_inst *vinst, uint32_t slices)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_nve_pg *pg = &adev->nve.pg;
+	uint32_t release;
+	int r = 0;
+
+	guard(mutex)(&pg->lock);
+
+	release = slices & pg->slices;
+	if (!release)
+		return 0;
+
+	WRITE_ONCE(pg->slices, pg->slices & ~release);
+	r = adev->nve.set_power(adev, release, false);
+	dev_dbg(adev->dev, "NVE pg: power-off slices 0x%x r=%d\n", release, r);
+	if (r)
+		WRITE_ONCE(pg->slices, pg->slices | release);
+
+	return r;
+}
+
+static bool amdgpu_nve_queue_busy(struct amdgpu_nve_inst *vinst, enum nve_queue_type q)
+{
+	/* Pairs with the barrier in end_use. */
+	return atomic_read_acquire(&vinst->submit_cnt[q]) ||
+	       amdgpu_fence_count_emitted(&vinst->ring[q]);
+}
+
+static bool amdgpu_nve_inst_busy(struct amdgpu_nve_inst *vinst)
+{
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		if (amdgpu_nve_queue_busy(vinst, q))
+			return true;
+	}
+
+	return false;
+}
+
+static int amdgpu_nve_pg_release(struct amdgpu_nve_inst *vinst, uint32_t keep)
+{
+	struct amdgpu_device *adev = vinst->adev;
+	struct amdgpu_nve_pg *pg = &adev->nve.pg;
+	uint32_t drop;
+	int r;
+
+	guard(mutex)(&pg->lock);
+
+	drop = pg->slices & ~keep;
+	if (!drop)
+		return 0;
+
+	WRITE_ONCE(pg->slices, pg->slices & ~drop);
+	/* Pairs with smp_mb__after_atomic() in begin_use. */
+	smp_mb();
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		if ((nve_queue_to_slices(q) & drop) && amdgpu_nve_queue_busy(vinst, q)) {
+			WRITE_ONCE(pg->slices, pg->slices | drop);
+			return 0;
+		}
+	}
+
+	r = adev->nve.set_power(adev, drop, false);
+	dev_dbg(adev->dev, "NVE pg: release slices 0x%x r=%d\n", drop, r);
+	if (r)
+		WRITE_ONCE(pg->slices, pg->slices | drop);	/* still on in the SMU */
+
+	return r;
+}
+
+static unsigned long amdgpu_nve_idle_release(struct amdgpu_nve_inst *vinst)
+{
+	unsigned long delay = 0;
+	uint32_t need = 0;
+	int r;
+
+	lockdep_assert_held(&vinst->reset_mutex);
+
+	if (vinst->gated)
+		return 0;
+
+	/* The core runs the IB tests from delayed_init_work: keep every slice on until it ended. */
+	if (work_busy(&vinst->adev->delayed_init_work.work)) {
+		vinst->ib_seen = true;
+		return AMDGPU_NVE_IB_TEST_POLL;
+	}
+
+	/* The tests ended: every queue type is idle from now, so they gate together. */
+	if (vinst->ib_seen) {
+		vinst->ib_seen = false;
+		for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++)
+			WRITE_ONCE(vinst->last_used[q], jiffies);
+		return AMDGPU_NVE_GATE_DELAY;
+	}
+
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		unsigned long last, now, until, wait;
+
+		/* A fence that ends does not queue this work: look again later. */
+		if (amdgpu_nve_queue_busy(vinst, q)) {
+			wait = AMDGPU_NVE_GATE_DELAY;
+		} else {
+			/* After the acquire in queue_busy(): end_use wrote it first. */
+			last = READ_ONCE(vinst->last_used[q]);
+			now = jiffies;
+			until = last + AMDGPU_NVE_GATE_DELAY;
+			if (!time_in_range_open(now, last, until))
+				continue;
+			wait = until - now;
+		}
+
+		need |= nve_queue_to_slices(q);
+		if (!delay || wait < delay)
+			delay = wait;
+	}
+
+	if (need) {
+		r = amdgpu_nve_pg_release(vinst, need);
+		if (r)
+			dev_err(vinst->adev->dev, "NVE[%d]: slice release failed (%d)\n",
+				vinst->inst, r);
+		return delay;
+	}
+
+	WRITE_ONCE(vinst->gated, true);
+	/* Pairs with smp_mb__after_atomic() in begin_use. */
+	smp_mb();
+	if (amdgpu_nve_inst_busy(vinst)) {
+		WRITE_ONCE(vinst->gated, false);
+		return AMDGPU_NVE_GATE_DELAY;
+	}
+
+	r = vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0);
+	if (r)
+		dev_err(vinst->adev->dev, "NVE[%d]: power off failed (%d)\n",
+			vinst->inst, r);
+
+	return 0;
+}
+
+static void amdgpu_nve_idle_work_handler(struct work_struct *work)
+{
+	struct amdgpu_nve_inst *vinst =
+		container_of(work, struct amdgpu_nve_inst, idle_work.work);
+	unsigned long delay;
+
+	down_read(&vinst->adev->reset_domain->sem);
+	scoped_guard(mutex, &vinst->reset_mutex)
+		delay = amdgpu_nve_idle_release(vinst);
+	/* Re-arm before up_read(): the cancel in a reset must see it. */
+	if (delay)
+		schedule_delayed_work(&vinst->idle_work, delay);
+	up_read(&vinst->adev->reset_domain->sem);
+}
+
+/* Do not call with reset_mutex held. */
+void amdgpu_nve_cancel_idle_work(struct amdgpu_nve_inst *vinst)
+{
+	/* The idle work blocks on the reset: do not wait for it. */
+	if (amdgpu_in_reset(vinst->adev))
+		cancel_delayed_work(&vinst->idle_work);
+	else
+		cancel_delayed_work_sync(&vinst->idle_work);
+}
+
+/* Awake, and queue @q is added. */
+static bool amdgpu_nve_queue_ready(struct amdgpu_nve_inst *vinst, enum nve_queue_type q)
+{
+	/* Pairs with smp_store_release() of ->gated. */
+	return !smp_load_acquire(&vinst->gated) && (READ_ONCE(vinst->queues_up) & BIT(q));
+}
+
+void amdgpu_nve_ring_begin_use(struct amdgpu_ring *ring)
+{
+	struct amdgpu_device *adev = ring->adev;
+	struct amdgpu_nve_inst *vinst = &adev->nve.inst[ring->me];
+	enum nve_queue_type q = ring - vinst->ring;
+	uint32_t need = nve_queue_to_slices(q);
+	int r;
+
+	atomic_inc(&vinst->submit_cnt[q]);
+	/* Pairs with smp_mb() in the idle work. */
+	smp_mb__after_atomic();
+
+	if (!amdgpu_nve_queue_ready(vinst, q)) {
+		guard(mutex)(&vinst->reset_mutex);
+
+		if (!ring->sched.ready)
+			return;
+
+		if (!amdgpu_nve_queue_ready(vinst, q)) {
+			/* On failure the job times out and the ring reset retries. */
+			r = vinst->set_pg_state(vinst, AMD_PG_STATE_UNGATE, BIT(q));
+			if (r) {
+				dev_err(adev->dev, "NVE[%d]: power on failed (%d)\n",
+					vinst->inst, r);
+				return;
+			}
+			/* Pairs with smp_load_acquire() of ->gated. */
+			smp_store_release(&vinst->gated, false);
+		}
+	}
+
+	if (need & ~READ_ONCE(adev->nve.pg.slices)) {
+		/* On failure the job times out and the ring reset retries. */
+		r = amdgpu_nve_pg_power_switch_on(vinst, need);
+		if (r)
+			dev_err(adev->dev, "NVE[%d]: slice on failed (%d)\n",
+				vinst->inst, r);
+	}
+}
+
+int amdgpu_nve_ring_reset(struct amdgpu_ring *ring, unsigned int vmid,
+			  struct amdgpu_fence *timedout_fence)
+{
+	struct amdgpu_nve_inst *vinst = &ring->adev->nve.inst[ring->me];
+	enum nve_queue_type q = amdgpu_nve_get_queue_type(ring->funcs->type);
+	int r;
+
+	if (q >= NVE_QUEUE_TYPE__MAX || !vinst->reset)
+		return -EINVAL;
+
+	/* debugfs IB tests and PCI recovery also restart the schedulers. */
+	guard(rwsem_read)(&ring->adev->reset_domain->sem);
+	drm_sched_wqueue_stop(&ring->sched);
+	if (timedout_fence && dma_fence_is_signaled(&timedout_fence->base))
+		return 0;
+
+	if (vinst->reset_queue &&
+	    amdgpu_nve_queue_info[q].reset_target != NVE_RESET_TARGET__NONE) {
+		r = vinst->reset_queue(vinst, q, timedout_fence);
+		if (!r)
+			return 0;
+
+		if (r != -ENODEV)
+			dev_warn(ring->adev->dev, "%s queue reset failed (%d), resetting NVE[%d]\n",
+				 ring->name, r, vinst->inst);
+	}
+
+	return vinst->reset(vinst, timedout_fence);
+}
+
+void amdgpu_nve_ring_end_use(struct amdgpu_ring *ring)
+{
+	struct amdgpu_device *adev = ring->adev;
+	struct amdgpu_nve_inst *vinst = &adev->nve.inst[ring->me];
+	enum nve_queue_type q = ring - vinst->ring;
+
+	WRITE_ONCE(vinst->last_used[q], jiffies);
+	if (!atomic_dec_and_test(&vinst->submit_cnt[q]))
+		return;
+
+	/* Do not postpone a pending run: it releases the slices of idle queue types. */
+	queue_delayed_work(system_percpu_wq, &vinst->idle_work,
+			   AMDGPU_NVE_GATE_DELAY);
+}
+
+int amdgpu_nve_suspend(struct amdgpu_device *adev, int i)
+{
+	return 0;
+}
+
+int amdgpu_nve_resume(struct amdgpu_device *adev, int i)
+{
+	struct amdgpu_nve_inst *inst = &adev->nve.inst[i];
+	int idx;
+
+	if (!drm_dev_enter(adev_to_drm(adev), &idx)) {
+		dev_warn(adev->dev, "NVE: device not accessible during resume\n");
+		return -ENODEV;
+	}
+
+	if (inst->context.vcpu_bo)
+		memset_io((void __force __iomem *)inst->context.cpu_addr, 0,
+			  amdgpu_bo_size(inst->context.vcpu_bo));
+
+	drm_dev_exit(idx);
+
+	return 0;
+}
+
+void amdgpu_nve_setup_ucode(struct amdgpu_device *adev, int i)
+{
+	struct amdgpu_firmware_info *ucode;
+	const struct common_firmware_header *hdr;
+
+	if (adev->firmware.load_type != AMDGPU_FW_LOAD_PSP)
+		return;
+	/* NVE firmware is shared across instances; register once for inst 0. */
+	if (i != 0)
+		return;
+	if (!adev->nve.fw)
+		return;
+
+	hdr = (const struct common_firmware_header *)adev->nve.fw->data;
+	ucode = &adev->firmware.ucode[AMDGPU_UCODE_ID_NVE];
+	ucode->ucode_id = AMDGPU_UCODE_ID_NVE;
+	ucode->fw = adev->nve.fw;
+	ucode->ucode_size = le32_to_cpu(hdr->ucode_size_bytes);
+	adev->firmware.fw_size += ALIGN(ucode->ucode_size, PAGE_SIZE);
+}
+
+/*
+ * This doesn't count the buffer start alignment, it needs to have 256-byte
+ * alignment for the control structure; both the depth and entry_size have
+ * to be powers of 2.
+ */
+static unsigned long amdgpu_nve_bo_size(const struct amdgpu_nve_sched_cmd_layout *layout,
+					unsigned int log_depth,
+					unsigned int log_entry_size,
+					struct amdgpu_nve_offsets *offsets)
+{
+	unsigned long total_size = 0;
+
+	memset(offsets, 0, sizeof(*offsets));
+
+	if (!is_power_of_2(layout->queue_size)) {
+		pr_err("amdgpu: NVE cmd queue_size must be power of 2, queue_size: %u\n",
+		       layout->queue_size);
+		return 0;
+	}
+
+	total_size = AMDGPU_NVE_ALIGN(total_size);
+	offsets->cmd_ring_buf_off = total_size;
+	total_size += layout->queue_size * layout->cmd_entry_size;
+	total_size = AMDGPU_NVE_ALIGN(total_size);
+	offsets->cmd_fence_buf_off = total_size;
+	/* allocate amdgpu fence buffer */
+	total_size += sizeof(uint64_t);
+	/* queue context needs to be 256 aligned */
+	for (int i = 0; i < NVE_QUEUE_TYPE__MAX; ++i) {
+		total_size = AMDGPU_NVE_ALIGN(total_size);
+		offsets->ring_ctx_buf_off[i] = total_size;
+		total_size += layout->ring_ctx_size;
+	}
+#if defined(CONFIG_DEBUG_FS)
+	if (amdgpu_nvefw_log && log_depth && log_entry_size) {
+		unsigned int log_buf_size;
+
+		if (!is_power_of_2(log_depth) || !is_power_of_2(log_entry_size)) {
+			pr_err("amdgpu: NVE log depth and entry_size must be powers of 2, depth: %u, entry_size: %u\n",
+			       log_depth, log_entry_size);
+			return 0;
+		}
+
+		log_buf_size = sizeof(struct amdgpu_nve_fw_log) +
+			       log_depth * log_entry_size +
+			       log_depth * sizeof(unsigned short);
+
+		for (int i = 0; i < NVE_SUB_SYSTEM__MAX; ++i) {
+			if (!((1 << i) & amdgpu_nvefw_log))
+				continue;
+			total_size = AMDGPU_NVE_ALIGN(total_size);
+			offsets->subsys_log[i].log_buf_off = total_size;
+			total_size += log_buf_size;
+			offsets->subsys_log[i].data_buf_off_from_log_ctrl =
+				sizeof(struct amdgpu_nve_fw_log);
+			offsets->subsys_log[i].count_buf_off_from_log_ctrl =
+				sizeof(struct amdgpu_nve_fw_log) + log_depth * log_entry_size;
+		}
+	}
+#endif
+	return total_size;
+}
+
+static void amdgpu_nve_update_addr(struct amdgpu_nve_inst *nve_inst,
+			    struct amdgpu_nve_cmd_ring *cmd_ring_ctrl,
+			    struct amdgpu_nve_offsets *offsets)
+{
+	u64 base_gpu = nve_inst->context.gpu_addr;
+	void *base_cpu = (void *)nve_inst->context.cpu_addr;
+
+	/* cmd ring buffer */
+	cmd_ring_ctrl->buf_gpu_addr = base_gpu + offsets->cmd_ring_buf_off;
+	cmd_ring_ctrl->buf_cpu_addr = base_cpu + offsets->cmd_ring_buf_off;
+
+	/* cmd fence buffer */
+	cmd_ring_ctrl->fence_gpu_addr = base_gpu + offsets->cmd_fence_buf_off;
+	cmd_ring_ctrl->fence_cpu_addr = base_cpu + offsets->cmd_fence_buf_off;
+	cmd_ring_ctrl->fence_seq = 0;
+
+	/* ring context buffer */
+	for (int i = 0; i < NVE_QUEUE_TYPE__MAX; ++i) {
+		cmd_ring_ctrl->ring_ctx[i].gpu_addr = base_gpu + offsets->ring_ctx_buf_off[i];
+		cmd_ring_ctrl->ring_ctx[i].cpu_addr = base_cpu + offsets->ring_ctx_buf_off[i];
+	}
+}
+
+static void amdgpu_nve_fwlog_fini(struct amdgpu_nve_inst *inst)
+{
+	for (int j = 0; j < NVE_SUB_SYSTEM__MAX; j++) {
+		kvfree(inst->fw_log.subsys[j].bounce);
+		inst->fw_log.subsys[j].bounce = NULL;
+		mutex_destroy(&inst->fw_log.subsys[j].read_lock);
+	}
+}
+
+int amdgpu_nve_sw_init(struct amdgpu_device *adev, int i)
+{
+	struct amdgpu_nve_sched_cmd_layout *layout = &adev->nve.inst[i].cmd_layout;
+	unsigned long bo_size;
+	int idx;
+	int r;
+
+	if (WARN_ON_ONCE(!layout->queue_size || !layout->cmd_entry_size ||
+			 !layout->ring_ctx_size)) {
+		dev_err(adev->dev, "NVE[%d]: cmd_layout not set by IP block\n", i);
+		return -EINVAL;
+	}
+
+	bo_size = amdgpu_nve_bo_size(layout,
+				     AMDGPU_NVE_FW_LOG_DEPTH,
+				     AMDGPU_NVE_FW_LOG_ENTRY_SIZE,
+				     &adev->nve.inst[i].offsets);
+	if (!bo_size) {
+		dev_err(adev->dev, "failed to compute NVE SSS bo size\n");
+		return -EINVAL;
+	}
+
+	mutex_init(&adev->nve.inst[i].doorbell_lock);
+	mutex_init(&adev->nve.inst[i].reset_mutex);
+	mutex_init(&adev->nve.inst[i].fw_log.lock);
+	for (int j = 0; j < NVE_SUB_SYSTEM__MAX; j++)
+		mutex_init(&adev->nve.inst[i].fw_log.subsys[j].read_lock);
+#if defined(CONFIG_DEBUG_FS)
+	for (int j = 0; j < NVE_SUB_SYSTEM__MAX; j++) {
+		if (!((1 << j) & amdgpu_nvefw_log))
+			continue;
+		adev->nve.inst[i].fw_log.subsys[j].bounce =
+			kvmalloc(AMDGPU_NVE_FW_LOG_SIZE, GFP_KERNEL);
+		if (!adev->nve.inst[i].fw_log.subsys[j].bounce) {
+			r = -ENOMEM;
+			goto err_free_log;
+		}
+	}
+#endif
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++)
+		atomic_set(&adev->nve.inst[i].submit_cnt[q], 0);
+	INIT_DELAYED_WORK(&adev->nve.inst[i].idle_work,
+			  amdgpu_nve_idle_work_handler);
+
+	r = amdgpu_bo_create_kernel(adev, bo_size, PAGE_SIZE,
+				    AMDGPU_GEM_DOMAIN_VRAM |
+				    AMDGPU_GEM_DOMAIN_GTT,
+				    &adev->nve.inst[i].context.vcpu_bo,
+				    &adev->nve.inst[i].context.gpu_addr,
+				    &adev->nve.inst[i].context.cpu_addr);
+	if (r) {
+		dev_err(adev->dev, "(%d) failed to allocate NVE SSS bo\n", r);
+		goto err_free_log;
+	}
+
+	if (!drm_dev_enter(adev_to_drm(adev), &idx)) {
+		dev_err(adev->dev, "NVE: device not accessible during sw_init\n");
+		r = -ENODEV;
+		goto err_free_bo;
+	}
+	memset_io((void __force __iomem *)adev->nve.inst[i].context.cpu_addr,
+		  0, bo_size);
+	drm_dev_exit(idx);
+
+	amdgpu_nve_update_addr(&adev->nve.inst[i],
+			       &adev->nve.inst[i].cmd_ring_ctrl,
+			       &adev->nve.inst[i].offsets);
+
+	if (adev->firmware.load_type == AMDGPU_FW_LOAD_PSP && i == 0) {
+		r = amdgpu_bo_create_kernel(adev, PAGE_SIZE, PAGE_SIZE,
+					    AMDGPU_GEM_DOMAIN_GTT,
+					    &adev->nve.inst[i].post_load_mem.vcpu_bo,
+					    &adev->nve.inst[i].post_load_mem.gpu_addr,
+					    &adev->nve.inst[i].post_load_mem.cpu_addr);
+		if (r) {
+			dev_err(adev->dev, "(%d) failed to allocate NVE post-load bo\n", r);
+			goto err_free_bo;
+		}
+	}
+
+	if (adev->nve.inst[i].context.vcpu_bo)
+		dev_dbg(adev->dev,
+			"NVE[%d]: context BO gpu_addr=0x%llx size=0x%lx\n",
+			i, adev->nve.inst[i].context.gpu_addr,
+			amdgpu_bo_size(adev->nve.inst[i].context.vcpu_bo));
+
+	return 0;
+
+err_free_bo:
+	amdgpu_bo_free_kernel(&adev->nve.inst[i].post_load_mem.vcpu_bo,
+			      &adev->nve.inst[i].post_load_mem.gpu_addr,
+			      &adev->nve.inst[i].post_load_mem.cpu_addr);
+	amdgpu_bo_free_kernel(&adev->nve.inst[i].context.vcpu_bo,
+			      &adev->nve.inst[i].context.gpu_addr,
+			      &adev->nve.inst[i].context.cpu_addr);
+err_free_log:
+	amdgpu_nve_fwlog_fini(&adev->nve.inst[i]);
+	mutex_destroy(&adev->nve.inst[i].fw_log.lock);
+	mutex_destroy(&adev->nve.inst[i].reset_mutex);
+	mutex_destroy(&adev->nve.inst[i].doorbell_lock);
+	return r;
+}
+
+int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i)
+{
+	int j;
+
+	/* Never called in a reset. */
+	cancel_delayed_work_sync(&adev->nve.inst[i].idle_work);
+
+	for (j = 0; j < adev->nve.inst[i].num_rings; ++j) {
+		struct amdgpu_ring *ring = &adev->nve.inst[i].ring[j];
+
+		/* Skip a ring that amdgpu_ring_init() did not finish. */
+		if (ring->ring_obj)
+			amdgpu_ring_fini(ring);
+	}
+
+	amdgpu_nve_fwlog_fini(&adev->nve.inst[i]);
+	mutex_destroy(&adev->nve.inst[i].fw_log.lock);
+	mutex_destroy(&adev->nve.inst[i].reset_mutex);
+	mutex_destroy(&adev->nve.inst[i].doorbell_lock);
+
+	if (adev->nve.inst[i].context.vcpu_bo) {
+		amdgpu_bo_free_kernel(
+			&adev->nve.inst[i].context.vcpu_bo,
+			&adev->nve.inst[i].context.gpu_addr,
+			(void **)&adev->nve.inst[i].context.cpu_addr);
+
+		/* Drop everything that pointed into the context BO. */
+		memset(&adev->nve.inst[i].cmd_ring_ctrl, 0,
+		       sizeof(adev->nve.inst[i].cmd_ring_ctrl));
+		for (j = 0; j < NVE_SUB_SYSTEM__MAX; ++j)
+			adev->nve.inst[i].fw_log.subsys[j].hdr = NULL;
+	}
+
+	if (adev->nve.inst[i].post_load_mem.vcpu_bo) {
+		amdgpu_bo_free_kernel(&adev->nve.inst[i].post_load_mem.vcpu_bo,
+				      &adev->nve.inst[i].post_load_mem.gpu_addr,
+				      &adev->nve.inst[i].post_load_mem.cpu_addr);
+	}
+
+	if (i == 0) {
+		amdgpu_ucode_release(&adev->nve.fw);
+		adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw = NULL;
+	}
+
+	return 0;
+}
+
+#if defined(CONFIG_DEBUG_FS)
+/* fw_log.lock is also taken on the job path: no allocation or user access here. */
+static ssize_t amdgpu_nve_fwlog_fetch(struct amdgpu_nve_inst *inst,
+				      enum nve_subsystem_type type,
+				      char *dst, size_t len,
+				      uint32_t *next, uint32_t *gen)
+{
+	struct amdgpu_nve_fw_log_subsys *sub = &inst->fw_log.subsys[type];
+	struct amdgpu_nve_fw_log *ctl;
+	__le16 *counts;
+	void __iomem *msg_buf;
+	unsigned int read_idx, write_idx;
+	uint32_t depth, entry_size, count_off, data_off;
+	size_t total = 0, max_total;
+
+	guard(mutex)(&inst->fw_log.lock);
+
+	ctl = sub->hdr;
+	if (!ctl)
+		return -ENODEV;
+
+	/* Page is shared with FW; snapshot and validate before use. */
+	depth      = le32_to_cpu(READ_ONCE(ctl->depth));
+	entry_size = le32_to_cpu(READ_ONCE(ctl->entry_size));
+	count_off  = inst->offsets.subsys_log[type].count_buf_off_from_log_ctrl;
+	data_off   = inst->offsets.subsys_log[type].data_buf_off_from_log_ctrl;
+
+	if (!is_power_of_2(depth) || !is_power_of_2(entry_size))
+		return -EIO;
+
+	if (depth > AMDGPU_NVE_FW_LOG_DEPTH ||
+	    entry_size > AMDGPU_NVE_FW_LOG_ENTRY_SIZE)
+		return -EIO;
+
+	max_total = min_t(size_t, len, (size_t)depth * entry_size);
+
+	counts  = (__le16 *)((char *)ctl + count_off);
+	msg_buf = (void __force __iomem *)((char *)ctl + data_off);
+
+	write_idx = le32_to_cpu(READ_ONCE(ctl->wptr));
+	/* Pair with FW writes to slot data + counts before it advances wptr. */
+	dma_rmb();
+
+	read_idx = sub->rptr;
+	if (read_idx >= depth || write_idx >= depth)
+		return -EIO;
+	if (read_idx == write_idx)
+		return 0;
+
+	while (read_idx != write_idx) {
+		unsigned int n = le16_to_cpu(READ_ONCE(counts[read_idx]));
+
+		if (n > entry_size)
+			n = entry_size;
+		if (total + n > max_total)
+			break;
+		memcpy_fromio(dst + total, msg_buf + (size_t)entry_size * read_idx, n);
+		total += n;
+		read_idx = (read_idx + 1) & (depth - 1);
+	}
+
+	/* The next entry does not fit: do not report EOF. */
+	if (!total && read_idx != write_idx)
+		return -EINVAL;
+
+	if (!total)
+		sub->rptr = read_idx;
+
+	*next = read_idx;
+	*gen = sub->gen;
+	return total;
+}
+
+static ssize_t amdgpu_debugfs_nve_fwlog_read(struct file *f, char __user *buf,
+					     size_t size, loff_t *pos)
+{
+	struct amdgpu_nve_fwlog_file *fwlog_file;
+	struct amdgpu_nve_fw_log_subsys *sub;
+	struct amdgpu_nve_inst *inst;
+	uint32_t next, gen;
+	ssize_t total;
+	int idx, r;
+
+	fwlog_file = file_inode(f)->i_private;
+	if (!fwlog_file || !fwlog_file->inst ||
+	    fwlog_file->type >= NVE_SUB_SYSTEM__MAX)
+		return -ENODEV;
+
+	if (!size)
+		return 0;
+
+	inst = fwlog_file->inst;
+	sub  = &inst->fw_log.subsys[fwlog_file->type];
+	if (!sub->bounce)
+		return -ENODEV;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(inst->adev->dev, pm);
+	r = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (r)
+		return r;
+
+	guard(mutex)(&sub->read_lock);
+
+	if (!drm_dev_enter(adev_to_drm(inst->adev), &idx))
+		return -ENODEV;
+	/* A GPU reset holds it for write: no fetch runs during one. */
+	r = down_read_killable(&inst->adev->reset_domain->sem);
+	if (r) {
+		drm_dev_exit(idx);
+		return r;
+	}
+	total = amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounce,
+				       min_t(size_t, size, AMDGPU_NVE_FW_LOG_SIZE),
+				       &next, &gen);
+	up_read(&inst->adev->reset_domain->sem);
+	drm_dev_exit(idx);
+	if (total <= 0)
+		return total;
+
+	if (copy_to_user(buf, sub->bounce, total))
+		return -EFAULT;
+
+	/* The log may restart while fw_log.lock is dropped. */
+	scoped_guard(mutex, &inst->fw_log.lock) {
+		if (sub->gen == gen)
+			sub->rptr = next;
+	}
+
+	*pos += total;
+	return total;
+}
+
+static const struct file_operations amdgpu_debugfs_nve_fwlog_fops = {
+	.owner  = THIS_MODULE,
+	.read   = amdgpu_debugfs_nve_fwlog_read,
+	.llseek = default_llseek,
+};
+#endif
+
+void amdgpu_debugfs_nve_fwlog_init(struct amdgpu_device *adev, int i,
+				   struct amdgpu_nve_inst *nve)
+{
+#if defined(CONFIG_DEBUG_FS)
+	struct amdgpu_nve_fwlog_file *fwlog_file;
+	struct drm_minor *minor = adev_to_drm(adev)->primary;
+	struct dentry *root = minor->debugfs_root;
+	char name[32];
+
+	fwlog_file = &nve->fwlog_file[0];
+
+	for (int j = 0; j < NVE_SUB_SYSTEM__MAX; j++) {
+		if (!(amdgpu_nvefw_log & (1 << j)))
+			continue;
+
+		if (!nve->fw_log.subsys[j].hdr)
+			continue;
+
+		(fwlog_file + j)->type = j;
+		(fwlog_file + j)->inst = nve;
+		switch (j) {
+		case NVE_SUB_SYSTEM__DSS:
+			snprintf(name, sizeof(name), "amdgpu_nve_fwlog_dss_%d", i);
+			break;
+		case NVE_SUB_SYSTEM__ESS:
+			snprintf(name, sizeof(name), "amdgpu_nve_fwlog_ess_%d", i);
+			break;
+		case NVE_SUB_SYSTEM__VPP:
+			snprintf(name, sizeof(name), "amdgpu_nve_fwlog_vpp_%d", i);
+			break;
+		case NVE_SUB_SYSTEM__SSS:
+			snprintf(name, sizeof(name), "amdgpu_nve_fwlog_sss_%d", i);
+			break;
+		default:
+			return;
+		}
+		debugfs_create_file_size(name, S_IFREG | 0444, root, fwlog_file + j,
+					 &amdgpu_debugfs_nve_fwlog_fops,
+					 AMDGPU_NVE_FW_LOG_SIZE);
+	}
+#endif
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
new file mode 100644
index 000000000000..5aff403e7769
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.h
@@ -0,0 +1,337 @@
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
+#ifndef __AMDGPU_NVE_H__
+#define __AMDGPU_NVE_H__
+
+#include <linux/atomic.h>
+#include <linux/mutex.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include "amd_shared.h"
+#include "amdgpu_irq.h"
+#include "amdgpu_ring.h"
+
+struct amdgpu_bo;
+struct amdgpu_device;
+struct firmware;
+
+#define AMDGPU_MAX_NVE_INSTANCES	1
+
+#define NVE_SUPPORTS_TS			0
+
+#define AMDGPU_NVE_GATE_DELAY		msecs_to_jiffies(1000)
+#define AMDGPU_NVE_IB_TEST_POLL		msecs_to_jiffies(100)
+
+/* Firmware image layout. */
+#define AMDGPU_NVE_ALIGNMENT_SIZE	256
+#define AMDGPU_NVE_ALIGN(x)		ALIGN((x), AMDGPU_NVE_ALIGNMENT_SIZE)
+
+/* Firmware log buffer layout. */
+#define AMDGPU_NVE_FW_LOG_DEPTH		512
+#define AMDGPU_NVE_FW_LOG_ENTRY_SIZE	128
+#define AMDGPU_NVE_FW_LOG_SIZE		(AMDGPU_NVE_FW_LOG_DEPTH * AMDGPU_NVE_FW_LOG_ENTRY_SIZE)
+
+/* Codec context buffer sizes. */
+#define AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE	(128 * 1024)
+#define AMDGPU_NVE_ENC_CONTEXT_BUF_SIZE	(128 * 1024)
+
+enum nve_sched_cmd_type {
+	NVE_SCHED_CMD__HW_INIT	= 0,
+	NVE_SCHED_CMD__ENABLE_LOG,
+	NVE_SCHED_CMD__DISABLE_LOG,
+	NVE_SCHED_CMD__ADD_QUEUE,
+	NVE_SCHED_CMD__REMOVE_QUEUE,
+	NVE_SCHED_CMD__CHANGE_QUEUE_PRIORITY,
+	NVE_SCHED_CMD__RESET_ENGINE,
+};
+
+enum nve_sched_status {
+	NVE_SCHED_STATUS__READY			= 1,
+	NVE_SCHED_STATUS__ILLEGAL_CMD		= 2,
+	NVE_SCHED_STATUS__VERSION_MISMATCH	= 4,
+	NVE_SCHED_STATUS__EXECUTION_FAILED	= 8,
+};
+
+enum nve_subsystem_type {
+	NVE_SUB_SYSTEM__DSS	= 0,
+	NVE_SUB_SYSTEM__ESS,
+	NVE_SUB_SYSTEM__VPP,
+	NVE_SUB_SYSTEM__SSS,	/* scheduler sub-system */
+	NVE_SUB_SYSTEM__MAX,
+};
+
+enum nve_reset_target {
+	NVE_RESET_TARGET__ESS_ENC	= NVE_SUB_SYSTEM__ESS,
+	NVE_RESET_TARGET__DSS_DEC	= 0x10,
+	NVE_RESET_TARGET__DSS_JPEG	= 0x11,
+	NVE_RESET_TARGET__VPP_VIDEO	= 0x12,
+	NVE_RESET_TARGET__VPP_ML	= 0x13,
+	NVE_RESET_TARGET__NONE		= 0xff,
+};
+
+enum nve_queue_type {
+	NVE_QUEUE_TYPE__DEC		= 0,
+	NVE_QUEUE_TYPE__JPEG		= 1,
+	NVE_QUEUE_TYPE__ENC		= 2,
+	NVE_QUEUE_TYPE__VPP_VIDEO	= 3,
+	NVE_QUEUE_TYPE__VPP_ML		= 4,
+	NVE_QUEUE_TYPE__AES_0		= 5,
+	NVE_QUEUE_TYPE__AES_1		= 6,
+	NVE_QUEUE_TYPE__MAX		= 7,
+};
+
+struct nve_queue_info {
+	const char		*name;
+	enum nve_subsystem_type	subsys;
+	uint32_t		slices;
+	enum amdgpu_ring_type	ring_type;
+	uint32_t		ih_type;
+	enum nve_reset_target	reset_target;
+};
+
+extern const struct nve_queue_info amdgpu_nve_queue_info[NVE_QUEUE_TYPE__MAX];
+
+static inline enum nve_subsystem_type
+nve_queue_to_subsystem(enum nve_queue_type qtype)
+{
+	if (qtype >= NVE_QUEUE_TYPE__MAX)
+		return NVE_SUB_SYSTEM__MAX;
+
+	return amdgpu_nve_queue_info[qtype].subsys;
+}
+
+static inline uint32_t nve_queue_to_slices(enum nve_queue_type qtype)
+{
+	if (qtype >= NVE_QUEUE_TYPE__MAX)
+		return AMD_NVE_SLICE_ALL;
+
+	return amdgpu_nve_queue_info[qtype].slices;
+}
+
+static inline uint32_t nve_subsys_queues(enum nve_subsystem_type subsys, uint32_t queues)
+{
+	uint32_t subset = 0;
+
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		if ((queues & BIT(q)) && nve_queue_to_subsystem(q) == subsys)
+			subset |= BIT(q);
+	}
+
+	return subset;
+}
+
+static inline uint32_t nve_queues_to_slices(uint32_t queues)
+{
+	uint32_t slices = 0;
+
+	for (int q = 0; q < NVE_QUEUE_TYPE__MAX; q++) {
+		if (queues & BIT(q))
+			slices |= nve_queue_to_slices(q);
+	}
+
+	return slices;
+}
+
+enum nve_fw_log_level {
+	NVE_FW_LOG_LEVEL__DEBUG	= 1,
+	NVE_FW_LOG_LEVEL__INFO	= 2,
+	NVE_FW_LOG_LEVEL__WARN	= 3,
+	NVE_FW_LOG_LEVEL__ERROR	= 4,
+};
+
+struct amdgpu_nve_mem {
+	struct amdgpu_bo	*vcpu_bo;
+	void			*cpu_addr;
+	uint64_t		gpu_addr;
+};
+
+struct amdgpu_nve_reg {
+	uint32_t	data0;
+	uint32_t	data1;
+	uint32_t	cmd;
+};
+
+struct amdgpu_nve_subsys_fw {
+	uint32_t	fw_version;	/* sub-system FW version */
+};
+
+struct amdgpu_nve_subsys_log_offsets {
+	uint32_t	log_buf_off;
+	uint32_t	count_buf_off_from_log_ctrl;
+	uint32_t	data_buf_off_from_log_ctrl;
+};
+
+struct amdgpu_nve_offsets {
+	uint32_t				cmd_ring_buf_off;
+	uint32_t				cmd_fence_buf_off;
+	uint32_t				ring_ctx_buf_off[NVE_QUEUE_TYPE__MAX];
+	struct amdgpu_nve_subsys_log_offsets	subsys_log[NVE_SUB_SYSTEM__MAX];
+};
+
+struct amdgpu_nve_fw_log {
+	__le32		wptr;
+	__le32		depth;
+	__le32		entry_size;
+	__le32		count_buf_off_from_log_ctrl;
+	__le32		data_buf_off_from_log_ctrl;
+	__le32		count_buf_addr;
+	__le32		data_buf_addr;
+	__le32		log_level;
+};
+
+struct amdgpu_nve_fw_log_subsys {
+	struct amdgpu_nve_fw_log	*hdr;
+	uint64_t			ctl_gpu_addr;
+	uint32_t			rptr;
+	uint32_t			gen;	/* log restarts */
+	void				*bounce;
+	struct mutex			read_lock;	/* readers, bounce */
+};
+
+struct amdgpu_nve_fw_log_ctl {
+	struct mutex			lock;	/* log area */
+	struct amdgpu_nve_fw_log_subsys	subsys[NVE_SUB_SYSTEM__MAX];
+};
+
+struct amdgpu_nve_fwlog_file {
+	enum nve_subsystem_type	type;
+	struct amdgpu_nve_inst	*inst;
+};
+
+struct amdgpu_nve_sched_cmd_layout {
+	uint32_t	queue_size;
+	uint32_t	cmd_entry_size;
+	uint32_t	ring_ctx_size;
+};
+
+struct amdgpu_nve_ring_ctx_buf {
+	uint64_t	gpu_addr;
+	void		*cpu_addr;
+};
+
+struct amdgpu_nve_cmd_ring {
+	uint32_t	wptr;
+	uint64_t	buf_gpu_addr;
+	void		*buf_cpu_addr;
+	uint64_t	fence_gpu_addr;
+	void		*fence_cpu_addr;
+	uint64_t	fence_seq;
+	struct amdgpu_nve_ring_ctx_buf	ring_ctx[NVE_QUEUE_TYPE__MAX];
+};
+
+struct amdgpu_nve_inst {
+	struct amdgpu_device			*adev;
+	int					inst;
+	enum amd_powergating_state		cur_state;
+	uint32_t				subsys_up;	/* reset_mutex */
+	uint32_t				queues_up;	/* writes: reset_mutex */
+	uint32_t				num_rings;
+	atomic_t				sched_score;
+	atomic_t				submit_cnt[NVE_QUEUE_TYPE__MAX];
+	unsigned long				last_used[NVE_QUEUE_TYPE__MAX];
+	bool					ib_seen;	/* reset_mutex */
+
+	struct mutex				reset_mutex;
+	struct mutex				doorbell_lock;
+	bool					gated;		/* next job powers on */
+	struct delayed_work			idle_work;
+
+	struct amdgpu_ring			ring[NVE_QUEUE_TYPE__MAX];
+
+	struct amdgpu_nve_mem			context;
+	struct amdgpu_nve_mem			post_load_mem;
+	struct amdgpu_nve_offsets		offsets;
+	struct amdgpu_nve_sched_cmd_layout	cmd_layout;
+	struct amdgpu_nve_cmd_ring		cmd_ring_ctrl;
+
+	uint64_t				rb_frame_start_wptr[NVE_QUEUE_TYPE__MAX];
+	struct amdgpu_nve_fw_log_ctl		fw_log;
+	struct amdgpu_nve_fwlog_file		fwlog_file[NVE_SUB_SYSTEM__MAX];
+
+	struct amdgpu_nve_reg			internal;
+
+	int					(*set_pg_state)(struct amdgpu_nve_inst *vinst,
+								enum amd_powergating_state state,
+								uint32_t queues);
+	int					(*reset_queue)(struct amdgpu_nve_inst *vinst,
+							       enum nve_queue_type q,
+							       struct amdgpu_fence *timedout_fence);
+	int					(*reset)(struct amdgpu_nve_inst *vinst,
+							 struct amdgpu_fence *timedout_fence);
+};
+
+struct amdgpu_nve_pg {
+	struct mutex		lock;
+	uint32_t		slices;
+};
+
+struct amdgpu_nve {
+	uint8_t					num_inst;
+	uint32_t				supported_reset;
+
+	struct amdgpu_nve_inst			inst[AMDGPU_MAX_NVE_INSTANCES];
+
+	const struct firmware			*fw;
+	uint32_t				fw_version;
+	struct amdgpu_nve_subsys_fw		subsys[NVE_SUB_SYSTEM__MAX];
+
+	struct amdgpu_nve_pg			pg;
+	int					(*set_power)(struct amdgpu_device *adev,
+							     uint32_t slices, bool on);
+
+	struct amdgpu_irq_src			irq;		/* type = instance */
+	/* 0 if @entry is for an active ring */
+	int					(*ih_decode)(struct amdgpu_device *adev,
+							     struct amdgpu_iv_entry *entry,
+							     int *inst, enum nve_queue_type *qtype);
+};
+
+int amdgpu_nve_early_init(struct amdgpu_device *adev, int i);
+int amdgpu_nve_sw_init(struct amdgpu_device *adev, int i);
+int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i);
+int amdgpu_nve_suspend(struct amdgpu_device *adev, int i);
+int amdgpu_nve_resume(struct amdgpu_device *adev, int i);
+void amdgpu_nve_ring_begin_use(struct amdgpu_ring *ring);
+void amdgpu_nve_ring_end_use(struct amdgpu_ring *ring);
+int amdgpu_nve_ring_reset(struct amdgpu_ring *ring, unsigned int vmid,
+			  struct amdgpu_fence *timedout_fence);
+void amdgpu_nve_cancel_idle_work(struct amdgpu_nve_inst *vinst);
+
+enum nve_queue_type amdgpu_nve_ih_to_queue_type(uint32_t ih_type);
+int amdgpu_nve_irq_init(struct amdgpu_device *adev, const unsigned int *clients,
+			int num_clients, unsigned int src_id);
+
+void amdgpu_nve_pg_init(struct amdgpu_device *adev);
+void amdgpu_nve_pg_fini(struct amdgpu_device *adev);
+int amdgpu_nve_pg_power_switch_on(struct amdgpu_nve_inst *vinst, uint32_t slices);
+int amdgpu_nve_pg_power_switch_off(struct amdgpu_nve_inst *vinst, uint32_t slices);
+
+void amdgpu_nve_setup_ucode(struct amdgpu_device *adev, int i);
+const char *amdgpu_nve_get_subsys_name(enum nve_subsystem_type type);
+
+void amdgpu_debugfs_nve_fwlog_init(struct amdgpu_device *adev, int i,
+				   struct amdgpu_nve_inst *vinst);
+
+#endif /* __AMDGPU_NVE_H__ */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 2e97a69bb00e..91d80f38ec1f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -3869,6 +3869,12 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_MP5:
 		*type = GFX_FW_TYPE_MP5;
 		break;
+	case AMDGPU_UCODE_ID_NVE:
+		*type = GFX_FW_TYPE_NVE_UCODE;
+		break;
+	case AMDGPU_UCODE_ID_NVE_POST_LOAD:
+		*type = GFX_FW_TYPE_NVE_POST_LOAD;
+		break;
 	case AMDGPU_UCODE_ID_MAXIMUM:
 	default:
 		return -EINVAL;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94826..78fddae54f1d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -79,6 +79,13 @@ enum amdgpu_ring_type {
 	AMDGPU_RING_TYPE_VCN_ENC	= AMDGPU_HW_IP_VCN_ENC,
 	AMDGPU_RING_TYPE_VCN_JPEG	= AMDGPU_HW_IP_VCN_JPEG,
 	AMDGPU_RING_TYPE_VPE		= AMDGPU_HW_IP_VPE,
+	AMDGPU_RING_TYPE_NVE_DEC	= AMDGPU_HW_IP_NVE_DEC,
+	AMDGPU_RING_TYPE_NVE_JPEG	= AMDGPU_HW_IP_NVE_JPEG,
+	AMDGPU_RING_TYPE_NVE_ENC	= AMDGPU_HW_IP_NVE_ENC,
+	AMDGPU_RING_TYPE_NVE_VPP	= AMDGPU_HW_IP_NVE_VPP,
+	AMDGPU_RING_TYPE_NVE_AES_0	= AMDGPU_HW_IP_NVE_AES_0,
+	AMDGPU_RING_TYPE_NVE_AES_1	= AMDGPU_HW_IP_NVE_AES_1,
+	AMDGPU_RING_TYPE_NVE_VPP_ML	= AMDGPU_HW_IP_NVE_VPP_ML,
 	AMDGPU_RING_TYPE_KIQ,
 	AMDGPU_RING_TYPE_MES,
 	AMDGPU_RING_TYPE_UMSCH_MM,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
index 1632eda91acd..72ddcc7ebb09 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
@@ -763,6 +763,10 @@ const char *amdgpu_ucode_name(enum AMDGPU_UCODE_ID ucode_id)
 		return "ISP";
 	case AMDGPU_UCODE_ID_MP5:
 		return "MP5";
+	case AMDGPU_UCODE_ID_NVE:
+		return "NVE";
+	case AMDGPU_UCODE_ID_NVE_POST_LOAD:
+		return "NVE_POST_LOAD";
 	default:
 		return "UNKNOWN UCODE";
 	}
@@ -1509,6 +1513,9 @@ void amdgpu_ucode_ip_version_decode(struct amdgpu_device *adev, int block_type,
 	case UVD_HWIP:
 		ip_name = "vcn";
 		break;
+	case NVE_HWIP:
+		ip_name = "nve";
+		break;
 	case VPE_HWIP:
 		ip_name = "vpe";
 		break;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
index 15e789718ded..809df39587b6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
@@ -437,6 +437,23 @@ struct imu_firmware_header_v1_0 {
     uint32_t imu_dram_ucode_offset_bytes;
 };
 
+/* NVE per-subsystem firmware descriptor */
+struct nve_fw_bin_desc {
+	uint32_t fw_version;
+	uint32_t offset_bytes;
+	uint32_t size_bytes;
+};
+
+/* version_major=1, version_minor=0 */
+struct nve_firmware_header_v1_0 {
+	struct common_firmware_header header;
+	uint32_t ucode_feature_version;
+	struct nve_fw_bin_desc sss;
+	struct nve_fw_bin_desc dss;
+	struct nve_fw_bin_desc ess;
+	struct nve_fw_bin_desc vpp;
+};
+
 /* header is fixed size */
 union amdgpu_firmware_header {
 	struct common_firmware_header common;
@@ -467,6 +484,7 @@ union amdgpu_firmware_header {
 	struct dmcu_firmware_header_v1_0 dmcu;
 	struct dmcub_firmware_header_v1_0 dmcub;
 	struct imu_firmware_header_v1_0 imu;
+	struct nve_firmware_header_v1_0 nve;
 	uint8_t raw[0x100];
 };
 
@@ -554,6 +572,8 @@ enum AMDGPU_UCODE_ID {
 	AMDGPU_UCODE_ID_P2S_TABLE,
 	AMDGPU_UCODE_ID_JPEG_RAM,
 	AMDGPU_UCODE_ID_ISP,
+	AMDGPU_UCODE_ID_NVE,
+	AMDGPU_UCODE_ID_NVE_POST_LOAD,
 	AMDGPU_UCODE_ID_MAXIMUM,
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index 4d494eb5ac3f..41603b99e831 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -827,6 +827,12 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_MP5:
 		*type = GFX_FW_TYPE_MP5;
 		break;
+	case AMDGPU_UCODE_ID_NVE:
+		*type = GFX_FW_TYPE_NVE_UCODE;
+		break;
+	case AMDGPU_UCODE_ID_NVE_POST_LOAD:
+		*type = GFX_FW_TYPE_NVE_POST_LOAD;
+		break;
 	case AMDGPU_UCODE_ID_MAXIMUM:
 	default:
 		return -EINVAL;
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 894fca0a79cc..002d85db0258 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {
 #define AMDGPU_HW_IP_VCN_ENC      7
 #define AMDGPU_HW_IP_VCN_JPEG     8
 #define AMDGPU_HW_IP_VPE          9
-#define AMDGPU_HW_IP_NUM          10
+#define AMDGPU_HW_IP_NVE          10
+#define AMDGPU_HW_IP_NVE_DEC      AMDGPU_HW_IP_NVE
+#define AMDGPU_HW_IP_NVE_JPEG     11
+#define AMDGPU_HW_IP_NVE_ENC      12
+#define AMDGPU_HW_IP_NVE_VPP      13
+#define AMDGPU_HW_IP_NVE_AES_0    14
+#define AMDGPU_HW_IP_NVE_AES_1    15
+#define AMDGPU_HW_IP_NVE_VPP_ML   16
+#define AMDGPU_HW_IP_NUM          17
 
 #define AMDGPU_HW_IP_INSTANCE_MAX_COUNT 1
 
-- 
2.55.0.193.g27ea71069a

