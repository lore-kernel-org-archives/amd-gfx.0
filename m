Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347A5606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ELN/bsNB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7757F10F2C4;
	Thu, 31 Dec 2026 07:15:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010034.outbound.protection.outlook.com [52.101.201.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6D8310F2BD
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O1plkCiTRhU6J/UJhNAfkUXLClF3H1sXKtozHrar94vHMgxXeUAlexGTIcRwJoHKQj+zoHePp7TOpneQYulq1bwrhjkZfJBS70+mPB3BVlDhsN/DvZlHVgJ3ObDTO11jmbtchYocKqi7djOi8CiN95d8oCD/GNtbNGpFprLNwA34a3buSBzns4RQcXRHBlOosUcsXx1rGibSrSdBXFGKNJkpB6NmPJ6JmMfDtwipScA8gorzYUteJDtvsepDA3SHGFa2EbU85a38/+s/Ze5arIq/umSgTPgoyc+yYPBHugs+I7qWDYSUvkMQYN51hdHB0ZXWFfQF815B/AZdlJOBtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EKa7bNY8z7ShUKT6k2nySKBvu/ltBLkKM7+wVr9eabM=;
 b=jQHxosVRsweR+70+djZOXkvslLys9FG+5PId6xtCoxt9u4dPghslLvoTyeyok/Eftj0TUpyFad7T75JMth6WAL3ja2s2nU5N4Zijr4YwyTZciEWNI68jZ3dGlgVHmMNzVSkpy4M+pPyiNw58u6HyTAYn/P6RvWU07RhDpLBseXi2U630TJVbs+omh1jxF5wTkfoTHUfkG9z2MXtaSNKMlyHyPg+O3pmEluA0ktoVlVIbv+vEg4zSZZS9BCv0867IDyrDeyZW+Xt/xYl/bxufc6jJxoXYSD/xLxfBBWR57vMhbedpVw6XkBMzRLQaJX9y05m+YG0bE4jsnATA2QkbZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EKa7bNY8z7ShUKT6k2nySKBvu/ltBLkKM7+wVr9eabM=;
 b=ELN/bsNBTkVNSAVFcvoNcjmZ0QikOC4EB78PqZTGijDDULMtaprGNE2yEAqY1gUDn2yPN+pCdr7qSVxc+qPUpiqZwb/YMggpcepDJNz9z9lY+kmEStcZXVb9dV+d3F9Jo4Bkq7T/Mo3P/1xJZ/tpc6b8PYTLymqvBw3LXHFkV7w=
Received: from PH7P220CA0097.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32d::15)
 by SJ2PR12MB7847.namprd12.prod.outlook.com (2603:10b6:a03:4d2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:15:07 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:510:32d:cafe::3f) by PH7P220CA0097.outlook.office365.com
 (2603:10b6:510:32d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:15:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:15:07 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:15:02 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 45/46] drm/amd/ras: de-initialize the device on a runtime RMA
Date: Thu, 31 Dec 2026 15:11:21 +0800
Message-ID: <20261231071122.3105806-45-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|SJ2PR12MB7847:EE_
X-MS-Office365-Filtering-Correlation-Id: ab6c92f4-6f99-49ab-cd41-08df670dcc80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|261223233116899003|82310400026|23010399003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261026121527099003|261009223327099003|261009221727099003|261009221227099003|261009220027099003|261009223027099003|261102123227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: +/03o0UOhirkILBxkCCbhlCoewqSwYM90VwLo/YAcnBDEMN07KgSsybexQL++dC2KEv+Brf6FRTFzy+vvWjr36zSpqYWXo6syXJAWhYWv/lTB/RNamupO45ekz+FKs38rMRpv5ks9aH9LJ1l3MCbX67C/BbSQel2YGCtoMx+ddLLVlZG6CV3w4Yf7jVlqqrIYcNm0E6neZTX/tye3c/DJDrFYP1C7vixISky6JBhfhpB9kQ75ap8/ZIpBwxdRbu++DbnE+FzrwvRh5goVngjn/rv9TB+R7aecEE0x4Xr3nT0vOvhmxqvV1/qjGhRN44azv8PGuREa8JXm4gC8RjY5kw5HMAHwMWp3Smcxen3RQbKsE2Mbwm2aPx7cN135TMBV0riUs1em891gOAH18bLvpNz8TBgqmdI0+D21pUBLS27DwL+zgyvolvp32tqjjWCQa75YS8lLIP2UcSLgCTRayBqewbZSIRvzYwI3SqdYbA4Jdd2ryd1/n6wKZJPNkwx48gD55SO7/sO2EuiEoFLnVRDYXDiNSjnpk855Hz3KFk9rx6fiiu4mbfrUoaB7i7i69e4LQcul8VPtbE7vxXk+9j120KkIwpkG9Y2auVFferUhtqRoDMG36L+nafrTIDd89jbcdA1nivyH4cH3BXGTtRxcB3RwtstT77BMLjGjpR48xq4psBsrWThOVeFSD46zZbAnQbHSv40mDI/AKAevA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(261223233116899003)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261009223327099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aed/2MnSQzj4jcPucgwWuauXF4m1ObWv9fUFuV3teJGYupMsWL5U8pjeZ3se82MpQgBL84WaEiIsmLyDtf0aFHOlDQ1g0tQtF01X6Q574s0QcVJSAJ0gGGQXCJQhaP6lEsMiDgDTQfZpDGi9dkPi7AQHJawuYVvzVOHuZfcncg6JjYETATw+l2KUo960X/A9wxRTyUttQGZACDvd0x1VH7BOk+ieHl64fiuCbMbLobQU5Iq2btxpMlzgrQGEkE4HQYSo4R5JkK4+5SJjERWMWU3V3/rw9dsTUpQvycbauVQlsjGdg7ianutDlBllOz4bXar7+vK2NoH1fygrJgZTXVPZ9PgHzEUJCZcpQ5b3ckrKDtIdaDkDsYH9fv083Lc3WfZG6D+a+HlJw/4SdgeQygU0zKz11754B7Pvz07AJxRI43+cSlMME8XHfZJOqUyZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:15:07.1861 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab6c92f4-6f99-49ab-cd41-08df670dcc80
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7847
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

Schedule a work on the RMA event that waits for the RMA reset to
quiesce the device and then unbinds it, releasing all interface
nodes through the regular hw/sw fini path. The next driver load is
rejected by the early init RMA check, so no node is created either.

Restrict the teardown to bare metal devices with a PMFW-managed
EEPROM, the legacy EEPROM parts keep the current behavior.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>

Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h  |  2 ++
 .../drm/amd/ras/ras_mgr/amdgpu_ras_process.c  | 29 +++++++++++++++++++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  | 10 +++++++
 3 files changed, 41 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 3afd866e19f9..d2d3700cdc17 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -51,6 +51,8 @@ struct amdgpu_ras_mgr {
 	struct amdgpu_device *adev;
 	struct ras_core_context *ras_core;
 	struct delayed_work retire_page_dwork;
+	/* De-initializes the device once it is RMA */
+	struct work_struct rma_teardown_work;
 	struct ras_event_manager ras_event_mgr;
 	void *virt_ras_cmd;
 	uint64_t last_poison_consumption_seqno;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
index 736a68332042..e20f783b037f 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
@@ -21,6 +21,8 @@
  * THE SOFTWARE.
  */
 
+#include <drm/drm_drv.h>
+
 #include "amdgpu.h"
 #include "amdgpu_reset.h"
 #include "amdgpu_xgmi.h"
@@ -54,6 +56,29 @@ static void ras_process_retire_page_dwork(struct work_struct *work)
 			msecs_to_jiffies(RAS_MGR_RETIRE_PAGE_INTERVAL));
 }
 
+static void ras_process_rma_teardown_work(struct work_struct *work)
+{
+	struct amdgpu_ras_mgr *ras_mgr =
+		container_of(work, struct amdgpu_ras_mgr, rma_teardown_work);
+	struct amdgpu_device *adev = ras_mgr->adev;
+	struct drm_device *ddev = adev_to_drm(adev);
+
+	/* Let the RMA reset quiesce the device first */
+	msleep(RAS_MGR_RETIRE_PAGE_INTERVAL);
+	while (amdgpu_in_reset(adev) || amdgpu_ras_in_recovery(adev))
+		msleep(RAS_MGR_RETIRE_PAGE_INTERVAL);
+
+	/* The device is already going away */
+	if (drm_dev_is_unplugged(ddev))
+		return;
+
+	RAS_DEV_WARN(adev, "Device is RMA, de-initializing the device!\n");
+	/* Everything below, including this work's memory, is torn down by
+	 * the unbind, do not touch ras_mgr afterwards.
+	 */
+	device_release_driver(&adev->pdev->dev);
+}
+
 int amdgpu_ras_process_init(struct amdgpu_device *adev)
 {
 	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
@@ -62,6 +87,7 @@ int amdgpu_ras_process_init(struct amdgpu_device *adev)
 	init_completion(&ras_mgr->ras_event_done);
 
 	INIT_DELAYED_WORK(&ras_mgr->retire_page_dwork, ras_process_retire_page_dwork);
+	INIT_WORK(&ras_mgr->rma_teardown_work, ras_process_rma_teardown_work);
 
 	return 0;
 }
@@ -71,6 +97,9 @@ int amdgpu_ras_process_fini(struct amdgpu_device *adev)
 	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
 
 	ras_mgr->is_paused = false;
+	/* The teardown work finies itself, it must not wait on its own work */
+	if (current_work() != &ras_mgr->rma_teardown_work)
+		cancel_work_sync(&ras_mgr->rma_teardown_work);
 	/* Save all cached bad pages to eeprom */
 	flush_delayed_work(&ras_mgr->retire_page_dwork);
 	cancel_delayed_work_sync(&ras_mgr->retire_page_dwork);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 3935ba771797..535af9f9deb7 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -237,6 +237,16 @@ static int amdgpu_ras_sys_event_notifier(struct ras_core_context *ras_core,
 	case RAS_EVENT_ID__DEVICE_RMA:
 		ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_RMA, NULL, 0, NULL);
 		ret = amdgpu_dpm_send_rma_reason(ras_core->dev);
+		/* De-initialize the RMA device so that all the interface
+		 * nodes go away, after PMFW has been told to log the RMA.
+		 * Restrict it to bare metal devices with a PMFW-managed
+		 * EEPROM for now, the legacy EEPROM parts keep the current
+		 * behavior.
+		 */
+		if (!amdgpu_sriov_vf((struct amdgpu_device *)ras_core->dev) &&
+		    ras_eeprom_mgr_fw_record_enabled(ras_core) &&
+		    ras_core->config->mp1_ip_version == IP_VERSION(15, 0, 8))
+			schedule_work(&ras_mgr->rma_teardown_work);
 		break;
 	case RAS_EVENT_ID__RESET_GPU:
 		ret = amdgpu_ras_mgr_reset_gpu(ras_core->dev, data);
-- 
2.43.0

