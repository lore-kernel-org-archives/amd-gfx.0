Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B00606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eQAXoMIL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BDDD10F1AF;
	Mon,  7 Dec 2026 10:24:49 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010044.outbound.protection.outlook.com
 [40.93.198.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BF2F10F1A1
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:24:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BYRJJayH8ucQduysmyQMk5yMyfw/v67pINwnT69lJ3f9U5ydILBnNGX75HDilYdRwE1ZJdWumFUzvGlT9BKyfvr1XW0N21ahrW29z/JUhOVCTDWiQ4bkMz74BYLl+QllXz4oM1n0FLv5tKozGaeGtb0nCpCvYu9CWazOVjcwltYXdk7aP7M0sUMVzVouyYl2BzcG5wxOEnXRR6ujffccqwKmwcOllLYxAfN+F3kk5O6pCf4o8niuNwftceQ1ZgaZoiFQtAMsJ2n1rQbgtsdEWFWZbtjQMh5DlyepgbQ156Cqz4RnC86TLeumY5MGWMgNuEezdLQCQnMSmrkPC2vijw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DhO5oj0D2kSecS7B4PuTDkxc56OD9T3juV7uufsHu+c=;
 b=lb/GQrohximr1v551mXmo03bvhi0pRvr8w/60ebh9NPdP0A3r3yL2ewBonzj6IomjZu74YPL4BtIYfBhjoLkAbyGelVPPofgy8GratJwPk7Y45DkofUqPYWEUniYYn6cpf3DchM5REu6W5JXGKOqAYUBrdonIV2DxJ5Ov5hAXycEWT7yiguK8mIlWY2EIyGr5hm6Rfa4fkaPG9a+0ep5SwqJYjQCXJLkFrJA/0IH6bjLNb+uIQPTxuigzWgkPH4OqonbQHLx4FOVFeSjboB7/3de99vSZ9euZu3J4ua8dmSWznj2GAdHG1rHbHU2HCvXDhu4y5zhD9RJKL/3bt+RkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DhO5oj0D2kSecS7B4PuTDkxc56OD9T3juV7uufsHu+c=;
 b=eQAXoMIL0QG1NyfSGV+3SlEMKft1tDxoCZvUz4MZJBwfHuEue07gdBVY6MQ/mJ/6jcqea11BpvhReWpFEsiew1uZogwXSgcPr15af2iLgb2SyiTEfr2FZEk71JDVzbh6WT+KECRoGIj+pzkr1Zqs13Uk4kb1txLgJyUb0Fw+6aQ=
Received: from DM6PR17CA0030.namprd17.prod.outlook.com (2603:10b6:5:1b3::33)
 by PH6PR12MB893224.namprd12.prod.outlook.com (2603:10b6:510:3da::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:24:38 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:5:1b3:cafe::3b) by DM6PR17CA0030.outlook.office365.com
 (2603:10b6:5:1b3::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:24:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:24:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:37 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:36 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:24:35 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 54/69] drm/amd/sriov: add scheduler WGR quiesce
 and reset entry
Date: Mon, 7 Dec 2026 18:24:34 +0800
Message-ID: <a8b5f730280c4647a265c5ad4bd8a13740ab6b4f.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|PH6PR12MB893224:EE_
X-MS-Office365-Filtering-Correlation-Id: 24e292e2-c37a-48e7-46d7-08df544c4bfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261022105027099003|56012099006|261026121527099003|261102123227099003|261022115727099003|261021123027099003|261022075727099003|261022113327099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: xi+lPYjgEXfgJvtd7JUUhGoAn0J5fkCJUMLtvs/QIpjdyH/r5RAUnZbqOqpDFJQ/pkRkBgGJmW8D+ekrZ9z+mYM66re4GKWenDBZSundAbrZ9pLOZSd9DN6AN+fM5nyu/VV5zn4tQLV/PMSE55e6RUDkdiBum1tdm/FFE8YoL7Nq3DeuYJVLq7eA9nIZmgywufwXKrzl0+whmFIOW2P1s5ySKhHLtobXLUzfyzGZD+8mx8hhewVFkNqNdQHtjeU8bCgh7sf1mVyqX8j/zT/WtD/RgpLdmj4X4uR6E2nlLID7cIbBWB1CbwvNl4biZvSnU/acQMlYX/MTjpKnHSBfjrjz1GT+nQcmDjnlTZq5/G3PrDpxkodmtmQwHahoIncMTSnYPPzCpO2QrhchtGd5qY5IjdrDMkecckk5wNOJvtkO+WZNJnmn+8/x9OXBd8MgmjHCzi42yTLrRpUlHurnepOni/1NmUWEvyMm1w1s3qvMxzDkjThppctz21XWA6hZ3PcZc/Pd243BMPxZK8If9ZQmsNdEnssRcVu79a9jn8LCWEG3Evnr2F0Aqzp5ECTxcNJUDUqwmMqhWyx9QQuReFoEEp8oq2UwlD+BYugjCTZ2gws8+Up034qz8hehdUa5c7uAJQBtsRGbRTBP1jslcLCLTCZ6N1Al10lzd7wPZfJAirPgVIiY9ejy6V5CjU7cq3d2zojxUmmi3U2JHdmXDA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(56012099006)(261026121527099003)(261102123227099003)(261022115727099003)(261021123027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9WOw3iTEm8P0VThrqLtDXYAKK1RYRJNcmLZMulIGr0+qPuo+v9n3D3lzKySqpgb9oetGRJUXZTt9E/Hkim8fUxqkJjapmPD3oykxNwoSEPjp3HpBArTZLHUS9X/b6Fa2p3rrd3EOou/z+BSxVP7JQ0ILJDvDvinp6CUu+66yoiAMK6qQV3XmdTZKtENmTdW8zhcg2G6MyhKOSGTGic11LW1VwI+lPMXOI9Umw0drvEtQM3IT8KUUPd/JKByH9UgSYReKusRFncSusXSIfselSRHjcSzzRleKZvP8NCYhzwhiuVFoHArmDpawsPZnHgYtw3ByTZNIfAex+iRIsAB2t6H+v3qsUs03UFfF9nuKK/ef0P27xaTTI0WZ0l/jgZyxrqPr1ihbNcDKjgk65bDM9L1vpuLjvGyx7Jz09OJsGEiz42Pc4EYVDbEvpDiG17e7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:24:37.8343 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24e292e2-c37a-48e7-46d7-08df544c4bfb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000016.namprd21.prod.outlook.com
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stop the scheduler before service suspend and start it again from late
init after reset. Route VF reset requests to whole-GPU recover.

Queue the whole-GPU recover on the reset domain workqueue instead of
calling amdgpu_device_gpu_recover() from the scheduler event worker. A
recovery that already owns the reset domain, such as a job timeout or a
user queue hang, flushes that worker in WGR pre-reset, while the worker
waits for the reset domain lock. Neither side can make progress.

Serialize the reset domain queue with the other recovery sources and
keep the first trigger VF while a request is pending. Skip the work when
a reset already completed after it was queued, so the trigger VF is not
left for an unrelated reset. sriov_reset_vf() returns once the WGR is
queued, and WGR pre-reset stops the scheduler events before the reset
runs. Disable the work in hw_fini.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h     |  16 ++
 drivers/gpu/drm/amd/sriov/Makefile            |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c             |  40 +++-
 drivers/gpu/drm/amd/sriov/sriov.h             |   2 +
 drivers/gpu/drm/amd/sriov/sriov_reset.c       | 105 +++++++++
 drivers/gpu/drm/amd/sriov/sriov_reset.h       |  57 +++++
 drivers/gpu/drm/amd/sriov/sriov_sched.c       | 212 ++++++++++++++++--
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 172 ++++++++------
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |   3 +
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    |  31 ++-
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.c |  55 +++--
 11 files changed, 579 insertions(+), 115 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_reset.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_reset.h

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
index c9f23a8e8db8..98db337823d2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
@@ -140,6 +140,8 @@ struct amdgpu_reset_domain {
 	struct rw_semaphore sem;
 	atomic_t in_gpu_reset;
 	atomic_t reset_res;
+	struct work_struct clear;
+	bool drain;
 };
 
 int amdgpu_reset_init(struct amdgpu_device *adev);
@@ -178,6 +180,20 @@ static inline bool amdgpu_reset_domain_schedule(struct amdgpu_reset_domain *doma
 	return queue_work(domain->wq, work);
 }
 
+static inline void amdgpu_reset_domain_clear_pending(struct amdgpu_reset_domain *domain)
+{
+	domain->drain = true;
+	/* Queue one more work to the domain queue. Till this work is finished,
+	 * domain is in drain mode.
+	 */
+	queue_work(domain->wq, &domain->clear);
+}
+
+static inline bool amdgpu_reset_domain_in_drain_mode(struct amdgpu_reset_domain *domain)
+{
+	return domain->drain;
+}
+
 static inline bool amdgpu_reset_pending(struct amdgpu_reset_domain *domain)
 {
 	lockdep_assert_held(&domain->sem);
diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index f9d7a39633d5..2d716ef60e12 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -35,6 +35,7 @@ AMD_SRIOV_FILES += ../sriov/sriov_mailbox.o
 AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
 AMD_SRIOV_FILES += ../sriov/sriov_ffbm.o
 AMD_SRIOV_FILES += ../sriov/sriov_vfmgr.o
+AMD_SRIOV_FILES += ../sriov/sriov_reset.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched.o
 AMD_SRIOV_FILES += ../sriov/sriov_guard.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 848748fc3c60..e8a8c6698c08 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -22,12 +22,17 @@
  *
  */
 
+#include <linux/delay.h>
+#include <linux/moduleparam.h>
+#include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/sizes.h>
 
 #include "amdgpu.h"
 #include "amdgpu_virt.h"
 #include "sriov.h"
+#include "sriov_reset.h"
+#include "sriov_sched_switch.h"
 #include "sriov_gfx_v13_0.h"
 #include "sriov_gmc_v13_0.h"
 #include "sriov_nbif_v7_10.h"
@@ -284,7 +289,13 @@ static int sriov_early_fini(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_device *adev = ip_block->adev;
 	struct amdgpu_sriov *sriov = adev->sriov;
 
-	if (!sriov || sriov->sw_init)
+	if (!sriov)
+		return 0;
+
+	if (sriov->sched.hw_init)
+		sriov_sched_stop_all(adev);
+
+	if (sriov->sw_init)
 		return 0;
 
 	return sriov_fini(adev);
@@ -461,6 +472,9 @@ static int sriov_sw_init(struct amdgpu_ip_block *ip_block)
 	if (!sriov)
 		return 0;
 
+	mutex_init(&sriov->reset.lock);
+	INIT_WORK(&sriov->reset.wgr_work, sriov_reset_wgr_work);
+
 	for (i = 0; i < sriov->num_init_funcs; i++) {
 		func = sriov->init_funcs[i];
 		if (!func->sw_init)
@@ -558,6 +572,8 @@ static int sriov_hw_fini(struct amdgpu_ip_block *ip_block)
 	if (!sriov)
 		return 0;
 
+	disable_work_sync(&sriov->reset.wgr_work);
+
 	for (i = sriov->num_init_funcs; i > 0; i--) {
 		func = sriov->init_funcs[i - 1];
 		if (func->hw_fini) {
@@ -597,6 +613,22 @@ bool sriov_host_pf_running(struct amdgpu_device *adev)
 	return false;
 }
 
+static void sriov_wgr_pre(struct amdgpu_device *adev)
+{
+	if (!adev || !adev->sriov)
+		return;
+
+	sriov_sched_wgr_pre(adev);
+}
+
+static int sriov_wgr_post(struct amdgpu_device *adev)
+{
+	if (!adev || !adev->sriov)
+		return 0;
+
+	return sriov_sched_wgr_post(adev);
+}
+
 static int sriov_suspend(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
@@ -613,6 +645,9 @@ static int sriov_suspend(struct amdgpu_ip_block *ip_block)
 		dev_err(adev->dev, "SR-IOV: host suspend is not supported\n");
 		return -EBUSY;
 	}
+
+	sriov_wgr_pre(adev);
+
 	for (i = sriov->num_init_funcs; i > 0; i--) {
 		func = sriov->init_funcs[i - 1];
 		if (!func->suspend)
@@ -715,6 +750,9 @@ static int sriov_late_init(struct amdgpu_ip_block *ip_block)
 
 	sriov->late_init = true;
 
+	if (amdgpu_in_reset(adev))
+		sriov_wgr_post(adev);
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index bb5be36f7b6f..8296cfc84852 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -33,6 +33,7 @@
 #include "sriov_mailbox.h"
 #include "sriov_ffbm.h"
 #include "sriov_vfmgr.h"
+#include "sriov_reset.h"
 #include "sriov_sched_event.h"
 #include "sriov_ip_discovery.h"
 
@@ -156,6 +157,7 @@ struct amdgpu_sriov {
 	struct sriov_ffbm ffbm;
 	struct sriov_vfmgr vfmgr;
 	struct sriov_vf_state vfs[SRIOV_MAX_VF_SLOT];
+	struct sriov_reset reset;
 	u64 vf_reserve_offset;
 	u64 vf_reserve_size;
 	struct sriov_sched sched;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
new file mode 100644
index 000000000000..06c8e269db66
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -0,0 +1,105 @@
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
+ * THE COPYRIGHT HOLDER(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+ * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
+ * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
+ * DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "amdgpu.h"
+#include "amdgpu_reset.h"
+#include "sriov.h"
+#include "sriov_reset.h"
+
+static int sriov_reset_gpu_recover(struct amdgpu_device *adev,
+				   unsigned int trigger_vf_idx,
+				   enum amd_reset_method method,
+				   bool full_reset)
+{
+	struct amdgpu_reset_context reset_context = { 0 };
+
+	if (!amdgpu_device_should_recover_gpu(adev))
+		return -EINVAL;
+
+	reset_context.method = method;
+	reset_context.reset_req_dev = adev;
+	reset_context.src = AMDGPU_RESET_SRC_USER;
+
+	if (full_reset)
+		set_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
+	set_bit(AMDGPU_SKIP_COREDUMP, &reset_context.flags);
+
+	return amdgpu_device_gpu_recover(adev, NULL, &reset_context);
+}
+
+void sriov_reset_wgr_work(struct work_struct *work)
+{
+	struct sriov_reset *reset = container_of(work, struct sriov_reset,
+						 wgr_work);
+	struct amdgpu_sriov *sriov = container_of(reset, struct amdgpu_sriov,
+						  reset);
+	struct amdgpu_device *adev = sriov->adev;
+	unsigned int vf_idx;
+	int r;
+
+	/* A GPU reset finished after this work was queued. */
+	if (amdgpu_reset_domain_in_drain_mode(adev->reset_domain))
+		return;
+
+	mutex_lock(&reset->lock);
+	vf_idx = reset->wgr_vf_idx;
+	mutex_unlock(&reset->lock);
+
+	r = sriov_reset_gpu_recover(adev, vf_idx, AMD_RESET_METHOD_NONE, true);
+	if (r)
+		dev_err(adev->dev, "SR-IOV reset: VF%u WGR failed r=%d\n",
+			vf_idx, r);
+}
+
+/*
+ * The scheduler event worker must not run amdgpu_device_gpu_recover():
+ * WGR pre-reset flushes that worker while holding the reset domain.
+ */
+static int sriov_reset_schedule_wgr(struct amdgpu_device *adev,
+				    unsigned int vf_idx)
+{
+	struct sriov_reset *reset = &adev->sriov->reset;
+
+	if (!amdgpu_device_should_recover_gpu(adev))
+		return -EINVAL;
+
+	mutex_lock(&reset->lock);
+	if (amdgpu_reset_domain_schedule(adev->reset_domain, &reset->wgr_work))
+		reset->wgr_vf_idx = vf_idx;
+	mutex_unlock(&reset->lock);
+
+	return 0;
+}
+
+int sriov_reset_vf(struct amdgpu_device *adev, unsigned int vf_idx,
+		   enum sriov_gpuiov_sched_block sched_block)
+{
+	if (!adev || !amdgpu_sriov_pf(adev) || !adev->sriov)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+	if (amdgpu_in_reset(adev))
+		return -EBUSY;
+
+	return sriov_reset_schedule_wgr(adev, vf_idx);
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.h b/drivers/gpu/drm/amd/sriov/sriov_reset.h
new file mode 100644
index 000000000000..b3639d019845
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.h
@@ -0,0 +1,57 @@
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
+#ifndef __SRIOV_RESET_H__
+#define __SRIOV_RESET_H__
+
+#include <linux/mutex.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include "sriov_gpuiov.h"
+
+struct amdgpu_device;
+struct sriov_init_func;
+
+#define SRIOV_VF_MSIX_VEC_COUNT		3
+#define SRIOV_VF_MSIX_DWORD_COUNT	(SRIOV_VF_MSIX_VEC_COUNT * 4)
+
+struct sriov_wgr_vf_pci_snap {
+	bool saved;
+	bool msix_saved;
+	u32 msix_tab[SRIOV_VF_MSIX_DWORD_COUNT];
+};
+
+struct sriov_reset {
+	/* Serializes VF FLR and WGR handling, and protects wgr_vf_idx. */
+	struct mutex lock;
+	struct sriov_wgr_vf_pci_snap wgr_vf[SRIOV_MAX_VF_NUM];
+	struct work_struct wgr_work;
+	unsigned int wgr_vf_idx;
+};
+
+int sriov_reset_vf(struct amdgpu_device *adev, unsigned int vf_idx,
+		   enum sriov_gpuiov_sched_block sched_block);
+void sriov_reset_wgr_work(struct work_struct *work);
+
+#endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index 0fb49d2f19f8..c898c3d44d68 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -1,4 +1,3 @@
-// SPDX-License-Identifier: MIT
 /*
  * Copyright 2026 Advanced Micro Devices, Inc.
  *
@@ -15,36 +14,25 @@
  * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
  * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
  * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
+ * THE COPYRIGHT HOLDER(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+ * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
+ * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
+ * DEALINGS IN THE SOFTWARE.
  *
  */
 
 #include "amdgpu.h"
+#include "amdgpu_rlc.h"
 #include "sriov.h"
 #include "sriov_guard.h"
+#include "sriov_mailbox.h"
 #include "sriov_sched_switch.h"
 
-static void sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf);
-
-void sriov_sched_init_vf_state(struct amdgpu_device *adev,
-			       struct sriov_sched_vf *vf)
-{
-	sriov_sched_reset_vf_runtime_state(vf);
-	sriov_guard_vf_reset(vf);
-}
-
 static void
-sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf)
+sriov_sched_reset_vf_runtime_state(struct amdgpu_device *adev,
+				   struct sriov_sched_vf *vf)
 {
-	vf->state = SRIOV_SCHED_VF_UNAVAILABLE;
 	vf->full_access_event = SRIOV_EVENT_INVALID;
-	vf->ws_mask = 0;
-	vf->hw_sched_mask = 0;
-	memset(vf->block_map, 0, sizeof(vf->block_map));
-	memset(vf->time_slice, 0, sizeof(vf->time_slice));
 	vf->full_access_start = 0;
 	vf->used_time_full_access = 0;
 	vf->init_data_ready = false;
@@ -55,6 +43,26 @@ sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf)
 	vf->guest_gpu_init_flags = 0;
 	vf->guest_crit_region_caps = 0;
 	vf->guest_crit_region_version = 0;
+
+	if (amdgpu_in_reset(adev)) {
+		if (vf->state == SRIOV_SCHED_VF_ACTIVE)
+			vf->state = SRIOV_SCHED_VF_AVAILABLE;
+		return;
+	}
+
+	vf->reset_notified = false;
+	vf->state = SRIOV_SCHED_VF_UNAVAILABLE;
+	vf->ws_mask = 0;
+	vf->hw_sched_mask = 0;
+	memset(vf->block_map, 0, sizeof(vf->block_map));
+	memset(vf->time_slice, 0, sizeof(vf->time_slice));
+}
+
+void sriov_sched_init_vf_state(struct amdgpu_device *adev,
+			       struct sriov_sched_vf *vf)
+{
+	sriov_sched_reset_vf_runtime_state(adev, vf);
+	sriov_guard_vf_reset(vf);
 }
 
 static int sriov_sched_sw_init(struct amdgpu_device *adev)
@@ -69,10 +77,12 @@ static int sriov_sched_sw_init(struct amdgpu_device *adev)
 
 	sched->num_vfs = adev->num_vfs;
 	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++)
-		sriov_sched_reset_vf_runtime_state(&sched->vfs[i]);
+		sriov_sched_reset_vf_runtime_state(adev, &sched->vfs[i]);
 
-	for (i = 0; i < sched->num_vfs; i++)
+	for (i = 0; i < sched->num_vfs; i++) {
+		init_completion(&sched->vfs[i].ready_to_reset);
 		sriov_guard_vf_init(&sched->vfs[i]);
+	}
 
 	sched->setup_vf_timeslice = true;
 
@@ -181,15 +191,124 @@ static int sriov_sched_hw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static void sriov_sched_reset_hwsm(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	unsigned int hw_sched_id;
+	unsigned int vf_idx;
+
+	for (hw_sched_id = 0; hw_sched_id < gpuiov->num_ctrl_blocks;
+	     hw_sched_id++) {
+		if (!sriov_gpuiov_hw_sched_active(gpuiov, hw_sched_id))
+			continue;
+
+		sched->hw_state_machine[hw_sched_id].cur_gpu_state =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		sched->hw_state_machine[hw_sched_id].cur_vf_id =
+			SRIOV_GPUIOV_PF_FUNC_ID;
+		gpuiov->ctrl_blocks[hw_sched_id].cur_gpu_state =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		gpuiov->ctrl_blocks[hw_sched_id].cur_vf_id =
+			SRIOV_GPUIOV_PF_FUNC_ID;
+
+		if (!gpuiov->vf_gpu_states)
+			continue;
+
+		for (vf_idx = 0; vf_idx < gpuiov->num_vfs; vf_idx++)
+			*sriov_gpuiov_vf_gpu_state(gpuiov, vf_idx,
+						   hw_sched_id) =
+				SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		*sriov_gpuiov_vf_gpu_state(gpuiov, SRIOV_GPUIOV_PF_FUNC_ID,
+					   hw_sched_id) =
+			SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+	}
+}
+
+static void sriov_sched_reset_ws(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_ws *ws;
+	struct sriov_sched_vf *vf;
+	struct sriov_sched_active_vf_entry *entry;
+	unsigned int i;
+	unsigned int slot;
+	unsigned int vf_idx;
+
+	for (i = 0; i < sched->num_ws; i++) {
+		ws = &sched->ws[i];
+		if (!ws->enabled)
+			continue;
+
+		ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
+		ws->context_abnormal = false;
+
+		for (vf_idx = 0; vf_idx < sched->num_vfs; vf_idx++) {
+			vf = &sched->vfs[vf_idx];
+
+			if (vf->state != SRIOV_SCHED_VF_ACTIVE)
+				continue;
+			ws->vf_inited &= ~BIT(vf_idx);
+		}
+
+		if (!ws->manual.initialized)
+			continue;
+
+		mutex_lock(&ws->manual.lock);
+		if (ws->manual.fairness_mode) {
+			for (slot = 0; slot < sched->num_vfs; slot++) {
+				entry = &ws->manual.array_vf[slot];
+				if (entry->idx_vf == SRIOV_SCHED_INVALID_VF_IDX)
+					continue;
+				entry->dummy_vf = true;
+			}
+		} else {
+			ws->vf_inited = 0;
+			INIT_LIST_HEAD(&ws->manual.active_vf_list);
+			for (slot = 0; slot < SRIOV_MAX_VF_SLOT; slot++) {
+				entry = &ws->manual.array_vf[slot];
+				INIT_LIST_HEAD(&entry->list);
+				entry->idx_vf = SRIOV_SCHED_INVALID_VF_IDX;
+				entry->dummy_vf = false;
+			}
+			entry = &ws->manual.array_vf[SRIOV_GPUIOV_PF_FUNC_ID];
+			INIT_LIST_HEAD(&entry->list);
+			entry->idx_vf = SRIOV_GPUIOV_PF_FUNC_ID;
+			entry->dummy_vf = false;
+		}
+		mutex_unlock(&ws->manual.lock);
+	}
+}
+
+static int sriov_sched_resume(struct amdgpu_device *adev)
+{
+	int r;
+
+	r = sriov_sched_gfx_clock_gating(adev);
+	if (r)
+		return r;
+
+	return sriov_sched_context_init(adev, SRIOV_GPUIOV_PF_FUNC_ID,
+					SRIOV_GPUIOV_BLOCK_ALL);
+}
+
 static int sriov_sched_late_init(struct amdgpu_device *adev)
 {
+	struct sriov_sched *sched = &adev->sriov->sched;
 	int r;
 
 	r = sriov_sched_context_save_all(adev, SRIOV_GPUIOV_BLOCK_ALL);
 	if (r)
 		return r;
 
-	return sriov_sched_event_queue_process_start(adev);
+	r = sriov_sched_event_queue_process_start(adev);
+	if (r)
+		return r;
+
+	if (amdgpu_in_reset(adev) || current_work() == &sched->work)
+		return 0;
+
+	return sriov_sched_start_all(adev);
 }
 
 static void sriov_sched_late_fini(struct amdgpu_device *adev)
@@ -197,12 +316,59 @@ static void sriov_sched_late_fini(struct amdgpu_device *adev)
 	sriov_sched_event_queue_process_stop(adev);
 }
 
+void sriov_sched_wgr_pre(struct amdgpu_device *adev)
+{
+	int r;
+
+	sriov_sched_event_queue_process_stop(adev);
+
+	r = sriov_sched_stop_all(adev);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV reset: stop_all before WGR failed r=%d\n", r);
+}
+
+static int sriov_sched_suspend(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+
+	sriov_sched_reset_hwsm(adev);
+	sriov_sched_reset_ws(adev);
+
+	for (i = 0; i < sched->num_vfs; i++)
+		sriov_sched_reset_vf_runtime_state(adev, &sched->vfs[i]);
+	sriov_sched_reset_vf_runtime_state(
+		adev, &sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID]);
+	sched->vfs[SRIOV_GPUIOV_PF_FUNC_ID].state =
+		SRIOV_SCHED_VF_UNAVAILABLE;
+	sched->logical_sched_fa_mask = 0;
+
+	return 0;
+}
+
+int sriov_sched_wgr_post(struct amdgpu_device *adev)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
+
+	for (i = 0; i < sched->num_vfs; i++)
+		sched->vfs[i].reset_notified = false;
+
+	if (current_work() == &sched->work)
+		return 0;
+
+	return sriov_sched_start_all(adev);
+}
+
 const struct sriov_init_func sriov_sched_func = {
 	.name = "sched",
 	.sw_init = sriov_sched_sw_init,
 	.sw_fini = sriov_sched_sw_fini,
 	.hw_init = sriov_sched_hw_init,
 	.hw_fini = sriov_sched_hw_fini,
+	.suspend = sriov_sched_suspend,
+	.resume = sriov_sched_resume,
 	.late_init = sriov_sched_late_init,
 	.late_fini = sriov_sched_late_fini,
 };
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index edd4bb2cb3cf..3d06fcdd8c59 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -1,4 +1,3 @@
-// SPDX-License-Identifier: MIT
 /*
  * Copyright 2026 Advanced Micro Devices, Inc.
  *
@@ -28,8 +27,10 @@
 
 #include "amdgpu.h"
 #include "amdgpu_psp.h"
+#include "amdgpu_reset.h"
 #include "sriov.h"
 #include "sriov_guard.h"
+#include "sriov_reset.h"
 #include "sriov_sched_switch.h"
 #include "sriov_sched_event_dispatch.h"
 #include "sriov_sched_event_priv.h"
@@ -91,7 +92,8 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 		return -EINVAL;
 
 	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID) {
-		if (id >= SRIOV_EVENT_REQ_GPU_INIT &&
+		if (id != SRIOV_EVENT_REQ_GPU_RESET &&
+		    id >= SRIOV_EVENT_REQ_GPU_INIT &&
 		    id <= SRIOV_EVENT_REQ_GPU_INIT_DATA)
 			return -EINVAL;
 		return 0;
@@ -445,6 +447,35 @@ int sriov_sched_check_vf2pf_data(struct amdgpu_device *adev,
 	return r;
 }
 
+static void sriov_sched_set_vf_cond_avail(struct amdgpu_device *adev,
+					  unsigned int vf_idx)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	int r;
+
+	sriov_sched_close_full_access_gates(
+		adev, vf_idx,
+		SRIOV_VF_ACCESS_FB | SRIOV_VF_ACCESS_DOORBELL |
+		SRIOV_VF_ACCESS_MMIO_REG_WRITE);
+
+	if (vf->state == SRIOV_SCHED_VF_ACTIVE) {
+		r = sriov_sched_remove_vf(adev, vf_idx);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u remove before COND_AVAIL failed r=%d\n",
+				 vf_idx, r);
+		r = sriov_sched_shutdown_vf(adev, vf_idx);
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u shutdown before COND_AVAIL failed r=%d\n",
+				 vf_idx, r);
+	}
+
+	vf->state = SRIOV_SCHED_VF_COND_AVAIL;
+	vf->init_data_ready = false;
+}
+
 int sriov_sched_handle_req_gpu_init_data(struct amdgpu_device *adev,
 					 struct sriov_sched_event *event)
 {
@@ -484,6 +515,12 @@ int sriov_sched_handle_req_gpu_init_data(struct amdgpu_device *adev,
 			 "SR-IOV sched: VF%u enable FB access for init data failed r=%d\n",
 			 vf_idx, r);
 
+	r = sriov_vfmgr_program_guest_mc(adev, vf_idx);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV sched: VF%u program_guest_mc before init data failed r=%d\n",
+			 vf_idx, r);
+
 	r = sriov_vfmgr_init_crit_region(adev, vf_idx);
 	if (r) {
 		dev_warn(adev->dev,
@@ -510,7 +547,9 @@ int sriov_sched_handle_req_gpu_init_data(struct amdgpu_device *adev,
 
 	r = sriov_mailbox_send_init_data(adev, vf_idx);
 	if (r)
-		return r;
+		dev_err(adev->dev,
+			"SR-IOV sched: VF%u send GPU_INIT_DATA_READY failed r=%d\n",
+			vf_idx, r);
 
 	vf->init_data_ready = true;
 	if (vf->state == SRIOV_SCHED_VF_UNAVAILABLE ||
@@ -521,8 +560,7 @@ int sriov_sched_handle_req_gpu_init_data(struct amdgpu_device *adev,
 	return 0;
 
 set_cond_avail:
-	vf->state = SRIOV_SCHED_VF_COND_AVAIL;
-	vf->init_data_ready = false;
+	sriov_sched_set_vf_cond_avail(adev, vf_idx);
 	return -EOPNOTSUPP;
 }
 
@@ -640,8 +678,6 @@ sriov_sched_handle_req_gpu_reset(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
-	vf->state = SRIOV_SCHED_VF_AVAILABLE;
-	vf->init_data_ready = false;
 	sched->req_gpu_reset_cnt++;
 
 	return 0;
@@ -702,7 +738,6 @@ void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 		 vf_idx, vf->full_access_event);
 
 	vf->state = SRIOV_SCHED_VF_AVAILABLE;
-	vf->init_data_ready = false;
 
 	sriov_sched_rlc_exit_safe_mode_vf(adev, vf_idx);
 	sriov_sched_close_full_access_gates(
@@ -712,35 +747,17 @@ void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 
 	sriov_guard_add_active_event(
 		adev, vf_idx, SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT);
-	if (!adev->sriov->nbio_funcs ||
-	    !adev->sriov->nbio_funcs->gpuiov_set_vf_access)
-		sriov_sched_context_save(
-			adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
-
-	r = sriov_sched_reset(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
-	if (r)
-		goto out;
-
-	/*
-	 * Match normal exit_full_access: skip one_time_loop on the single-VF
-	 * path. GFX time_slice is U32_MAX there and would block the timeout
-	 * worker for ~71 minutes.
-	 */
-	if (!sriov_sched_single_vf_path(adev) && !sched->lock_world_switch) {
-		r = sriov_sched_context_one_time_loop(adev, vf_idx);
-		if (r)
-			dev_warn(adev->dev,
-				 "SR-IOV sched: VF%u one-time loop failed after FA timeout r=%d\n",
-				 vf_idx, r);
-	}
 
-out:
 	sriov_sched_psp_set_mb_int(adev, vf_idx, false);
 	sriov_sched_toggle_rlcg_vf_interface(adev, vf_idx, false);
+
+	r = sriov_reset_vf(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
 	sriov_sched_clear_full_access(adev, vf_idx);
-	if (!r)
-		sriov_sched_start(adev, vf_idx);
 	sched->full_access_timeout_cnt++;
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV sched: VF%u FLR after FA timeout failed r=%d\n",
+			 vf_idx, r);
 }
 
 int sriov_sched_handle_orphan_vf(struct amdgpu_device *adev,
@@ -757,8 +774,10 @@ int sriov_sched_handle_orphan_vf(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	vf->skip_run = true;
 	r = sriov_sched_context_load_only(
 		adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	vf->skip_run = false;
 	if (r)
 		dev_warn(adev->dev,
 			 "SR-IOV sched: switch to orphan VF%u failed r=%d\n",
@@ -766,9 +785,8 @@ int sriov_sched_handle_orphan_vf(struct amdgpu_device *adev,
 
 	vf->state = SRIOV_SCHED_VF_AVAILABLE;
 
-	r = sriov_sched_reset(
+	return sriov_reset_vf(
 		adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
-	return r;
 }
 
 int sriov_sched_enter_full_access(struct amdgpu_device *adev,
@@ -778,6 +796,9 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 	struct sriov_sched_vf *vf = &sched->vfs[event->idx_vf];
 	bool rlc_safe_entered = false;
 	bool sched_stopped = false;
+	bool hung_after_handler = false;
+	unsigned int hung;
+	int ws_id;
 	int r;
 
 	if (vf->in_full_access) {
@@ -785,6 +806,10 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 		return -EBUSY;
 	}
 
+	if (sriov_sched_any_share_engine_vf_in_full_access(sched,
+							   event->idx_vf))
+		return SRIOV_SCHED_EVENT_STOP_AND_KEEP;
+
 	r = sriov_sched_stop(adev, event->idx_vf);
 	if (r)
 		return r;
@@ -815,12 +840,13 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 				 event->idx_vf, abnormal_ws->sched_block,
 				 sriov_gpuiov_cmd_name(abnormal_ws->curr_vf_state));
 
-			reset_r = sriov_sched_reset(
+			reset_r = sriov_reset_vf(
 				adev, event->idx_vf,
 				SRIOV_GPUIOV_BLOCK_ALL);
 			ready_r = sriov_mailbox_send_ready_to_access(
 				adev, event->idx_vf);
-
+			if (sched_stopped)
+				sriov_sched_start(adev, event->idx_vf);
 			return ready_r ? ready_r : (reset_r ? reset_r : -EIO);
 		}
 
@@ -831,31 +857,37 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 				reset_vf = abnormal_ws->curr_idx_vf;
 
 			if (reset_vf == SRIOV_GPUIOV_PF_FUNC_ID) {
-				dev_err(adev->dev,
-					"SR-IOV sched: enter FA aborted: abnormal WS on PF for %s\n",
-					sriov_sched_event_get_desc(event->id)->name);
-				r = -EIO;
-				goto err_restart_sched;
+				r = sriov_reset_vf(adev, reset_vf,
+						   SRIOV_GPUIOV_BLOCK_ALL);
+				if (r && !amdgpu_in_reset(adev))
+					goto err_restart_sched;
+				return r;
 			}
 
-			sriov_sched_reset(
-				adev, reset_vf, SRIOV_GPUIOV_BLOCK_ALL);
-
-			if (!sriov_sched_ws_mask_states_ok(adev, vf->ws_mask)) {
-				dev_err(adev->dev,
-					"SR-IOV sched: enter FA aborted: WS still abnormal after reset VF%u\n",
-					reset_vf);
-				r = -EIO;
-				goto err_restart_sched;
-			}
+			sriov_reset_vf(adev, reset_vf, SRIOV_GPUIOV_BLOCK_ALL);
 		}
 	}
 
 	if (event->id == SRIOV_EVENT_REQ_GPU_INIT ||
 	    event->id == SRIOV_EVENT_REQ_GPU_RESET) {
 		r = sriov_sched_handle_orphan_vf(adev, event->idx_vf);
-		if (r)
+		if (r) {
+			ws_id = sriov_sched_get_abnormal_ws(adev);
+
+			if (ws_id >= 0) {
+				hung = sched->ws[ws_id].curr_idx_vf;
+
+				if (hung < sched->num_vfs)
+					sriov_reset_vf(
+						adev, hung,
+						SRIOV_GPUIOV_BLOCK_ALL);
+			}
 			goto err_restart_sched;
+		}
+		if (vf->in_full_access) {
+			r = -EBUSY;
+			goto err_restart_sched;
+		}
 	}
 
 	r = sriov_sched_psp_set_mb_int(adev, event->idx_vf, true);
@@ -902,6 +934,7 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 			"SR-IOV sched: VF%u hung after %s handler, abort FA\n",
 			event->idx_vf,
 			sriov_sched_event_get_desc(event->id)->name);
+		hung_after_handler = true;
 		r = -EIO;
 		goto err_close_gates;
 	}
@@ -935,6 +968,10 @@ int sriov_sched_enter_full_access(struct amdgpu_device *adev,
 err_disable_mb_int:
 	sriov_sched_psp_set_mb_int(adev, event->idx_vf, false);
 err_restart_sched:
+	if (hung_after_handler) {
+		sriov_reset_vf(adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
+		return r;
+	}
 	if (sched_stopped)
 		sriov_sched_reset(adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
 	return r;
@@ -946,7 +983,6 @@ sriov_sched_handle_rel_gpu_init(struct amdgpu_device *adev,
 				enum sriov_gpuiov_sched_block sched_block)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
-	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
 	int r;
 
 	r = 0;
@@ -956,7 +992,6 @@ sriov_sched_handle_rel_gpu_init(struct amdgpu_device *adev,
 			return r;
 	}
 
-	vf->state = SRIOV_SCHED_VF_ACTIVE;
 	sched->rel_gpu_init_cnt++;
 
 	return 0;
@@ -1001,6 +1036,7 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 	struct sriov_sched_vf *vf = &sched->vfs[event->idx_vf];
 	bool vf_init = false;
 	bool one_vf = false;
+	bool need_vf_flr = false;
 	int r = 0;
 	int cleanup_r;
 
@@ -1081,8 +1117,7 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 				 sriov_gpuiov_cmd_name(abws->curr_vf_state));
 		}
 		vf_init = false;
-		sriov_sched_reset(
-			adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
+		need_vf_flr = true;
 	}
 
 	if (adev->sriov->psp_funcs &&
@@ -1119,20 +1154,31 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 			if (!r)
 				r = cleanup_r;
 			vf_init = false;
-			sriov_sched_reset(
-				adev, event->idx_vf,
-				SRIOV_GPUIOV_BLOCK_ALL);
+			need_vf_flr = true;
 		}
 	}
 
-out_clear_full_access:
-	if (!r && !one_vf && !sched->lock_world_switch &&
+	if (!r && !need_vf_flr && !one_vf && !sched->lock_world_switch &&
 	    (event->id == SRIOV_EVENT_REL_GPU_INIT ||
-	     event->id == SRIOV_EVENT_REL_GPU_FINI))
-		r = sriov_sched_context_one_time_loop(adev, event->idx_vf);
+	     event->id == SRIOV_EVENT_REL_GPU_FINI)) {
+		cleanup_r = sriov_sched_context_one_time_loop(
+			adev, event->idx_vf);
+		if (cleanup_r)
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u one-time loop failed r=%d\n",
+				 event->idx_vf, cleanup_r);
+	}
 
+out_clear_full_access:
 	sriov_sched_clear_full_access(adev, event->idx_vf);
 
+	if (need_vf_flr) {
+		cleanup_r = sriov_reset_vf(
+			adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
+		if (cleanup_r && !r)
+			r = cleanup_r;
+	}
+
 	return r ? r : SRIOV_SCHED_EVENT_CONTINUE;
 }
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
index b92d4e8a6485..ff577453a8b5 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
@@ -90,6 +90,7 @@ struct sriov_sched_vf {
 	unsigned long full_access_start;
 	unsigned long used_time_full_access;
 	struct completion ready_to_reset;
+	bool reset_notified;
 	bool init_data_ready;
 	bool in_full_access;
 	bool unshutdown;
@@ -187,5 +188,7 @@ int sriov_sched_event_queue_process_start(struct amdgpu_device *adev);
 bool sriov_sched_event_queue_process_stop(
 	struct amdgpu_device *adev);
 extern const struct sriov_init_func sriov_sched_func;
+void sriov_sched_wgr_pre(struct amdgpu_device *adev);
+int sriov_sched_wgr_post(struct amdgpu_device *adev);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
index a705f79d0f49..18cb0d633e58 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
@@ -436,6 +436,8 @@ int sriov_sched_start(struct amdgpu_device *adev, unsigned int vf_idx)
 
 	if (vf_idx >= sched->num_vfs)
 		return -EINVAL;
+	if (!sched->event_enabled)
+		return 0;
 
 	ws_mask = sched->vfs[vf_idx].ws_mask;
 	if (!ws_mask)
@@ -444,6 +446,8 @@ int sriov_sched_start(struct amdgpu_device *adev, unsigned int vf_idx)
 	for (i = 0; i < sched->num_ws; i++) {
 		if (!(ws_mask & BIT(i)))
 			continue;
+		if (!sched->event_enabled)
+			return 0;
 		if (!sched->ws[i].funcs ||
 		    !sched->ws[i].funcs->start)
 			return -EOPNOTSUPP;
@@ -464,10 +468,15 @@ int sriov_sched_start_all(struct amdgpu_device *adev)
 	int r;
 	int phase;
 
+	if (!sched->event_enabled)
+		return 0;
+
 	for (phase = 0; phase < 2; phase++) {
 		for (i = 0; i < sched->num_ws; i++) {
 			if (!sched->ws[i].enabled)
 				continue;
+			if (!sched->event_enabled)
+				return 0;
 			if (phase == 0 &&
 			    sched->ws[i].sched_block ==
 				    SRIOV_GPUIOV_BLOCK_GFX)
@@ -515,7 +524,9 @@ int sriov_sched_stop(struct amdgpu_device *adev, unsigned int vf_idx)
 		r = sched->ws[i].funcs->stop(
 			adev, &sched->ws[i]);
 		if (r)
-			return r;
+			dev_warn(adev->dev,
+				 "SR-IOV sched: VF%u WS%u stop failed r=%d\n",
+				 vf_idx, i, r);
 	}
 
 	return 0;
@@ -796,6 +807,8 @@ int sriov_sched_ws_save(
 		return 0;
 
 	state = ws->curr_vf_state;
+	if (state == SRIOV_GPUIOV_CMD_SAVE_GPU_STATE)
+		return 0;
 	if (state != SRIOV_GPUIOV_CMD_RUN_GPU &&
 	    state != SRIOV_GPUIOV_CMD_SHUTDOWN_GPU)
 		return -EINVAL;
@@ -918,7 +931,11 @@ int sriov_sched_ws_load(
 		return -EIO;
 	}
 
-	ws->curr_vf_state = SRIOV_GPUIOV_CMD_RUN_GPU;
+	if (vf_idx < adev->sriov->sched.num_vfs &&
+	    adev->sriov->sched.vfs[vf_idx].skip_run)
+		ws->curr_vf_state = SRIOV_GPUIOV_CMD_LOAD_GPU_STATE;
+	else
+		ws->curr_vf_state = SRIOV_GPUIOV_CMD_RUN_GPU;
 	return 0;
 }
 
@@ -1227,18 +1244,10 @@ int sriov_sched_context_one_time_loop(
 
 		r = sriov_sched_world_context_one_time_loop(adev, &sched->ws[i]);
 		if (r)
-			goto failed;
+			return r;
 	}
 
 	return 0;
-
-failed:
-	dev_warn(adev->dev,
-		 "SR-IOV sched: VF%u one-time loop failed r=%d, reset VF\n",
-		 vf_idx, r);
-	if (sriov_sched_reset(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL))
-		return r;
-	return 0;
 }
 
 int sriov_sched_context_save_all(
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
index c5c05ba3313a..f65a637b630b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
@@ -1,4 +1,3 @@
-// SPDX-License-Identifier: MIT
 /*
  * Copyright 2026 Advanced Micro Devices, Inc.
  *
@@ -17,8 +16,8 @@
  * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
  * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
  * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
+ * DEALINGS IN THE SOFTWARE.
  *
  * Manual ws policy: fairness dummy active list + delayed-work timer.
  */
@@ -29,6 +28,7 @@
 #include "sriov.h"
 #include "sriov_sched_ws_manual.h"
 #include "sriov_sched_switch.h"
+#include "sriov_sched_event.h"
 #include "sriov_hwsm.h"
 
 static bool
@@ -81,6 +81,23 @@ sriov_sched_ws_manual_hw_sched_init(
 	}
 }
 
+static bool
+sriov_sched_ws_manual_active_list_empty(struct sriov_sched_ws *ws)
+{
+	struct sriov_sched_active_vf_entry *entry;
+
+	if (list_empty(&ws->manual.active_vf_list) &&
+	    !ws->manual.fairness_mode)
+		return true;
+
+	list_for_each_entry(entry, &ws->manual.active_vf_list, list) {
+		if (!entry->dummy_vf)
+			return false;
+	}
+
+	return true;
+}
+
 static u32
 sriov_sched_ws_manual_time_slice(
 	struct amdgpu_device *adev,
@@ -159,7 +176,9 @@ sriov_sched_ws_manual_queue_locked(
 static void
 sriov_sched_ws_manual_process(
 	struct amdgpu_device *adev,
-	struct sriov_sched_ws *ws)
+	struct sriov_sched_ws *ws,
+	unsigned int *reset_vf,
+	enum sriov_gpuiov_sched_block *reset_block)
 {
 	struct sriov_sched_ws_manual *manual = &ws->manual;
 	struct sriov_sched_active_vf_entry *entry;
@@ -170,7 +189,7 @@ sriov_sched_ws_manual_process(
 	if (!ws->switch_running)
 		return;
 
-	if (list_empty(&manual->active_vf_list)) {
+	if (sriov_sched_ws_manual_active_list_empty(ws)) {
 		if (ws->curr_vf_state != SRIOV_GPUIOV_CMD_RUN_GPU) {
 			time_slice = sriov_sched_ws_manual_time_slice(
 				adev, ws, idx_vf);
@@ -213,8 +232,10 @@ sriov_sched_ws_manual_process(
 
 fail:
 	ws->switch_running = false;
+	ws->context_abnormal = true;
 	ws->curr_vf_state = SRIOV_GPUIOV_CMD_SHUTDOWN_GPU;
-	sriov_sched_reset(adev, ws->curr_idx_vf, ws->sched_block);
+	*reset_vf = ws->curr_idx_vf;
+	*reset_block = ws->sched_block;
 }
 
 static void sriov_sched_ws_manual_work(struct work_struct *work)
@@ -225,10 +246,18 @@ static void sriov_sched_ws_manual_work(struct work_struct *work)
 	struct sriov_sched_ws *ws =
 		container_of(manual, struct sriov_sched_ws, manual);
 	struct amdgpu_device *adev = ws->adev;
+	unsigned int reset_vf = SRIOV_SCHED_INVALID_VF_IDX;
+	enum sriov_gpuiov_sched_block reset_block = ws->sched_block;
 
 	mutex_lock(&manual->lock);
-	sriov_sched_ws_manual_process(adev, ws);
+	sriov_sched_ws_manual_process(adev, ws, &reset_vf, &reset_block);
 	mutex_unlock(&manual->lock);
+
+	if (reset_vf != SRIOV_SCHED_INVALID_VF_IDX &&
+	    !amdgpu_in_reset(adev))
+		sriov_sched_queue_event_ex(
+			adev, reset_vf, SRIOV_EVENT_REQ_GPU_RESET,
+			reset_block, NULL);
 }
 
 static int
@@ -336,16 +365,6 @@ sriov_sched_ws_manual_start(
 		goto out_unlock;
 	}
 
-	if (ws->manual.fairness_mode) {
-		if (list_empty(&ws->manual.active_vf_list)) {
-			ws->switch_running = false;
-			goto out_unlock;
-		}
-	} else if (!ws->vf_inited) {
-		ws->switch_running = false;
-		goto out_unlock;
-	}
-
 	ws->switch_running = true;
 	sriov_sched_ws_manual_queue_locked(adev, ws, 0);
 
@@ -397,6 +416,8 @@ sriov_sched_ws_manual_add_vf(
 	if (!time_slice)
 		return 0;
 
+	sched->vfs[vf_idx].state = SRIOV_SCHED_VF_ACTIVE;
+
 	mutex_lock(&ws->manual.lock);
 	entry = &ws->manual.array_vf[vf_idx];
 	ws->vf_inited |= BIT(vf_idx);
-- 
2.34.1

