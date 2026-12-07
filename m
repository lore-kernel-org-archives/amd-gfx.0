Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C69606A338
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1ICKYYMW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4035710F1B1;
	Mon,  7 Dec 2026 10:26:53 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010053.outbound.protection.outlook.com [52.101.46.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 089E989711
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=US3UX3XT2l9L7O/aTdz0khdDxuETqYGjJnHE9r7OAUDD+UvEM24cp6bZwhdCTTRd4kYvxzHmygxukbCTEgt5WeMQIacANDW4Vjf6GJZuhhcSmFd2cf2sF6DaHxVmN3VboFwmigv9FGtpUkj+ws57zFFcJlz5Sw2a17WBGxRqXtBFLYplKghpB9XE0tVu2lQtw8z/C3T4VbshxZ/gasEKooDkGQAmYKq9CyUEl6PZ9pGQlc5uTj2sFMC4Cttyahb26BhBK37Pq5evKC68FOOZulNe2heNNx+eQ7Yb/faViYOV1sBRAiR3KUvYxNPQiiiC5mQoWtuVeIlxTbhokttqKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oeS3kTXOZ7k0sh/Si3qtbU9nWimVPflEznGMSzqvUjQ=;
 b=G/jA7Kir5ifxz09SzFBNn/ArHZ4TXU1h/aPfDpyT7T7lM7gZsE5DgPwTu+/sXSScFLYKqO2iFsYZu3zx0qvEEmQIDgg5G989Xm0+iQU+0TEztKKaeGClHQ/oJuiRKnGmuEkVioOH++uQFl8UYU1/NwumwYVXn+HXEOEZAfkVs4XbhEt8uHNbQreRJOVV8q58Uxs6ZRIlE8uoRPNskW7+lw5ObGDqs74X1qQOOTUBoW+LooLem+3yTQVwo58/NXztpiWjtnNQl87b2BRZe09cQgIufNhrW2ZgNsn1lmhVemUa2/8oRlEEb6RMRMSLHBhG4HsY6JBUM+xPkfOWmOj32g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oeS3kTXOZ7k0sh/Si3qtbU9nWimVPflEznGMSzqvUjQ=;
 b=1ICKYYMWqPqapu3wkyucYABMUWLbr4Sg9/pelLJNou6xOHry6Z3LVT1zxv034wq7IFlTEncIBDY6AhHbu4drZ6lYJxkhSsbKAt41Ev4DUtInbqcY0meelRVKVljDzEDPsob6pRH9EGfYZtqaOwcX3VaBOtJztVJsk68x/1cjG6Q=
Received: from CY8PR11CA0006.namprd11.prod.outlook.com (2603:10b6:930:48::10)
 by SAVPR12MB999122.namprd12.prod.outlook.com (2603:10b6:806:4e7::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:26:44 +0000
Received: from CY8PEPF00000057.namprd21.prod.outlook.com
 (2603:10b6:930:48:cafe::2c) by CY8PR11CA0006.outlook.office365.com
 (2603:10b6:930:48::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:26:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF00000057.mail.protection.outlook.com (10.167.247.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:26:43 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:42 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:42 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:41 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 66/69] drm/amd/sriov: add an flr debugfs file
Date: Mon, 7 Dec 2026 18:26:35 +0800
Message-ID: <0ae7e9a72702197d2d02634fa443ae3a7bcb0082.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000057:EE_|SAVPR12MB999122:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a4432d3-3d17-4d70-83ea-08df544c96d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|18002099003|22082099003|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 1tlbaXIArnJ0Hp5mfv/cwC+2WTegFy6LkSKUaivCwSh/ZdrVKvBpIOBQmuip8UjF5i1CCxiK4C+LxRyKuCg+xcnQWmHtA5BxuV9H5NixH8hb9TdhzKCRA9xnaTkA2D/zsNmYPKeIRNHDQGT2Mbt1tRnwbh7IQc8NykQWfL8VLCGO1n8wXZ+a2ZGoyBhsLOFfbwDn4TanGuAkoWqS9kqw5H74wVJ1zJDLnOmOb0MyUisIYle6aE1RBN8G47svLGX+ezx1+y/mTCK+G0fdiktUjXtnPTCr0J+6Ns+MBlP2IeWFIF2U5TrhZ1Cr0ngFuqJuOQTYgGStAtUNVNx/mUNEd0pgSbF1SP2SCML9r46usnnLJQF2jt26CKX3wgZ4rjNVbvSfPUBs+33OnPB1iSYg6HnA/mWGN8svZzbjF55jrk1s1e7ofsCabZaMATE7KY2sYn4Syf6tfthxD5Z5NxLl6WehMhBmiD0Ku+Xqruu8IJ99x6Ql2oPjWKq9xqPorW1KRdmCNTRGFIvbfoxpIqvbCekzUKfmcrsUrkP9IY7OBHkgqH2HFp9Nj+rY8P4Qc9rQTkG13VCs/Rvz6gw0ZUyftUQVEqKPUZ9+u1eEXo1WFfaBxJ8fWKl1d8hJvUrdmZrwuUQPM1PSCm7UNJBCQmozGZaTQbAPw/XGm7xnFsyPLpNOVORiuRanRdLfZgDGIx74Ghh+lpYb+HI7shqHlzRU6g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5TwX2dXtvAwfl7F6ng0tjUlf9LX7DhTJ+j5SQTrAAbBlHe96mkNvDvyXugTb7vpJHiXApJQpQJ+VH3tAECFAZpVz8KjPMiqJcZypkc+LeXT8lqRgycmuyNOaWeFx9kfdhoXVLsUcPZ0MSqcTUaWAploo5B+sN0vI/M/8zVJsNzs12fr7d1xEZet28HvKl6clSx/O0nz9qtTpGrfYIJiMTP1+npsdVZmRXY/NktuxhNf5HyAy4Jnq7mQmWbyJ7ZktpBXP4vkB5dcVitcd5DLAby1KYQhSxCKEGqfMwE+66yERuAmsFVK000Tw0mouYw12vjVjtRVmAECbsyte1XyD+h2Ct/ZY2mffmL625n+25jURPhmegrdJyhzn/KFU9uOeDDkmRGkzyHIkOddWi/1Rrdx8/FK9bm0LlM3/VS6eTYLJpCEUKMc0Cgvo1Ac2H2Qs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:43.3524 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a4432d3-3d17-4d70-83ea-08df544c96d0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000057.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999122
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

Writing a VF index runs FLR on that VF from the scheduler and waits
until the reset finishes. An index outside the VF count returns
-EINVAL.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c     | 27 ++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h     |  1 +
 .../amd/sriov/sriov_sched_event_dispatch.c    |  7 ++++
 .../amd/sriov/sriov_sched_event_handlers.c    | 36 +++++++++++++++++++
 .../amd/sriov/sriov_sched_event_handlers.h    |  3 ++
 5 files changed, 74 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 01d4912b67a0..bee1097902a1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -40,6 +40,32 @@ static int sriov_force_reset_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_force_reset_fops, NULL,
 			 sriov_force_reset_set, "%llu\n");
 
+static int sriov_flr_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+	unsigned int vf_idx;
+	int r;
+
+	if (!adev->sriov)
+		return -ENODEV;
+	if (val >= adev->sriov->sched.num_vfs)
+		return -EINVAL;
+
+	vf_idx = val;
+	r = sriov_sched_queue_event_and_wait(adev, vf_idx,
+					     SRIOV_EVENT_SCHED_FLR_VF,
+					     SRIOV_GPUIOV_BLOCK_ALL, NULL);
+	if (r)
+		dev_warn(adev->dev, "SR-IOV: FLR VF%u failed r=%d\n",
+			 vf_idx, r);
+	else
+		dev_info(adev->dev, "SR-IOV: FLR VF%u finished\n", vf_idx);
+
+	return r;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_flr_fops, NULL, sriov_flr_set, "%llu\n");
+
 static int sriov_mes_info_dump_enable_set(void *data, u64 val)
 {
 	struct amdgpu_device *adev = data;
@@ -491,6 +517,7 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	pf = debugfs_create_dir("pf", sriov_dir);
 	debugfs_create_file("force_reset", 0200, pf, adev,
 			    &sriov_force_reset_fops);
+	debugfs_create_file("flr", 0200, pf, adev, &sriov_flr_fops);
 	debugfs_create_file("mes_info_dump_enable", 0200, pf, adev,
 			    &sriov_mes_info_dump_enable_fops);
 	debugfs_create_file("disable_access_protection", 0200, pf, adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
index 3b147f2ed226..81828c9b675d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
@@ -51,6 +51,7 @@ enum sriov_sched_event_id {
 	SRIOV_EVENT_LOG_VF_ERROR,
 	SRIOV_EVENT_REQ_GPU_INIT_DATA,
 	SRIOV_EVENT_READY_TO_RESET,
+	SRIOV_EVENT_SCHED_FLR_VF = 0xff01,
 	SRIOV_EVENT_SCHED_FORCE_SWITCH_VF = 0xff02,
 };
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
index 6e66d312ba2e..8e703666c68e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
@@ -65,6 +65,11 @@ sriov_event_desc_req_gpu_init_data =
 			 SRIOV_SCHED_EVENT_PRIO_4, true,
 			 sriov_sched_event_req_gpu_init_data);
 
+static const struct sriov_sched_event_desc sriov_event_desc_sched_flr_vf =
+	SRIOV_EVENT_DESC("FLR_VF",
+			 SRIOV_SCHED_EVENT_PRIO_3, false,
+			 sriov_sched_event_flr_vf);
+
 static const struct sriov_sched_event_desc sriov_event_desc_sched_force_switch_vf =
 	SRIOV_EVENT_DESC("FORCE_SWITCH_VF",
 			 SRIOV_SCHED_EVENT_PRIO_3, false,
@@ -86,6 +91,8 @@ sriov_sched_event_get_desc(enum sriov_sched_event_id id)
 		return &sriov_event_desc_req_gpu_reset;
 	case SRIOV_EVENT_REQ_GPU_INIT_DATA:
 		return &sriov_event_desc_req_gpu_init_data;
+	case SRIOV_EVENT_SCHED_FLR_VF:
+		return &sriov_event_desc_sched_flr_vf;
 	case SRIOV_EVENT_SCHED_FORCE_SWITCH_VF:
 		return &sriov_event_desc_sched_force_switch_vf;
 	default:
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
index 903a65f5b567..1726d845d43a 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
@@ -29,9 +29,11 @@
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_reset.h"
 #include "sriov_sched_event_handlers.h"
 #include "sriov_sched_event_priv.h"
 #include "sriov_sched_event.h"
+#include "sriov_sched_switch.h"
 
 int sriov_sched_event_req_gpu_init(struct amdgpu_device *adev,
 				   struct sriov_sched_event *event,
@@ -178,6 +180,40 @@ int sriov_sched_event_req_gpu_init_data(struct amdgpu_device *adev,
 	return sriov_sched_handle_req_gpu_init_data(adev, event);
 }
 
+int sriov_sched_event_flr_vf(struct amdgpu_device *adev,
+			     struct sriov_sched_event *event,
+			     bool in_fa)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int vf_idx = event->idx_vf;
+	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	int r;
+
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return -EINVAL;
+
+	if (in_fa || sched->lock_world_switch) {
+		if (is_unavail_vf(vf))
+			return 0;
+		return SRIOV_SCHED_EVENT_STOP_AND_KEEP;
+	}
+
+	if (is_active_vf(vf)) {
+		r = sriov_sched_stop(adev, vf_idx);
+		if (r)
+			return r;
+
+		r = sriov_sched_context_switch_to_vf_saved(
+			adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV sched: FLR VF%u context switch failed r=%d\n",
+				 vf_idx, r);
+	}
+
+	return sriov_reset_vf(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+}
+
 int sriov_sched_event_force_switch_vf(struct amdgpu_device *adev,
 				      struct sriov_sched_event *event,
 				      bool in_fa)
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
index b1f8b6121ba2..6faa59d493ab 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
@@ -51,6 +51,9 @@ int sriov_sched_event_req_gpu_reset(struct amdgpu_device *adev,
 int sriov_sched_event_req_gpu_init_data(struct amdgpu_device *adev,
 					struct sriov_sched_event *event,
 					bool in_fa);
+int sriov_sched_event_flr_vf(struct amdgpu_device *adev,
+			     struct sriov_sched_event *event,
+			     bool in_fa);
 int sriov_sched_event_force_switch_vf(struct amdgpu_device *adev,
 				      struct sriov_sched_event *event,
 				      bool in_fa);
-- 
2.34.1

