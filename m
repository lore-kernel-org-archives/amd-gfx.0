Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAB5606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aX+n1mwO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66D9610ECF2;
	Mon, 28 Dec 2026 02:54:45 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010067.outbound.protection.outlook.com [52.101.56.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9060B10ECF0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BUk4oR3NhrVXcJ9VrIUreMkFo9T+sac+fN7RjRUY0dqIDHtIZd8LTZjKtDuyXb2HwbYkBRLUlqlhEoQ0r7MKQOanpNhRrUU0fAvnDItfy1itUEkzXxxGg7vHSruEiiTYUDqKoLv7GLbYNHi27HdXMLvMwaKp9PC9NfJSp4E12OI8trgO7jH5sJge4v/YlEp/IvAgPOSrntEFA0fn6jKgLYzd1hC+gyTFyAeMzBrcu9IELo/szC8HVCQo5PCXcQ+BbcSB66LL+F5mvXsXmiOvX4iDBinkKOTTr1b0TgSvBo93sqBSXG3WDKFxBrScH2VgCISmpB/hVOaTxowpKTPtJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HDuuMsIPvPelGdnh9DIBJVRoGU9z0KPr2VbZo7Ovynk=;
 b=vj0iemVAe4J7TKYB7rcxmM4UKS2sldRi1vvW9s/f21pkopNnzrUK1bPy5ufBu4FPjNcHBa3dXg+Ea8VUVKToiYjegawWuH7clkOTrvHXouM6bUBCq/l58nbwzO5YuEhCj/W20r1QiSzixa/0suKpTX/jSC/CwO79LqZVwg2A0qq7wALRWO9GU8CWgpBEo+h+OvNEdLk294MpZ2vm84iUmOF4Masw5veMRe8NwdXXQvB5inA75rIv2qPJi461J+vKy4RBU7cRrXon34KE8w5AvMjSzN6kridOEAR3E2E6gao97lRiWpPgC3BS+ysmbwIEp33DjhJYEHU5gvQVurd59A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HDuuMsIPvPelGdnh9DIBJVRoGU9z0KPr2VbZo7Ovynk=;
 b=aX+n1mwOaXu7MXVvS/576R4DyP8iNF6VDNPziExJsov87le99MUCp1TyRft335KAQ2DDmGdxL5IvRMa8Xxtu6frMKiJSFnYbWrDU09QMdc/vCn+o8NgxXha9sKRPi7ZmChkVguM2Pir0r2I+NgWZdNWkh6cF/WhJmJD03X0iOFk=
Received: from SJ0PR03CA0291.namprd03.prod.outlook.com (2603:10b6:a03:39e::26)
 by PHXPR12MB999234.namprd12.prod.outlook.com (2603:10b6:510:3ce::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:35 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:a03:39e:cafe::1d) by SJ0PR03CA0291.outlook.office365.com
 (2603:10b6:a03:39e::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:35 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:33 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 36/38] drm/amd/ras: make the RAS process thread event driven
Date: Mon, 28 Dec 2026 10:51:34 +0800
Message-ID: <20261228025136.2488454-36-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|PHXPR12MB999234:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f2b18db-e31a-4549-3b60-08df648de7f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261026140227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: o0oGjUyZoRxvMzpW7F2qI4qO3yRuC5NctsxKxGrP81kVTPBR02Pf6ho58X1S5dvc3wmsmZcmif5C337ICmMPrkTilGnk+V7aSr9YHiG92dmn+/bpOdO9mU9GBNoRWv7R9wW0quGxAjN9eJPuhlEdu6d5AOJaGI5LiWFz2GKwGzyhpf9ERXp1IG4C8kL0DFPckuTvzLkstN10oYbcsRhAjXCsiEaA2cdKcVltUSeQYZEBgoMPjXlnu5Jx+vVU5CjBclXNDIKfls9retFjBKlFCE/Z/xcV8hCv526eTDt+xem5VfTPY0nvTLQIOyZL+AQlstCZpN5XP9g3cCdTAAjE164sVd4UOvlo3fjzx0lHJVCR0bFgJVwibIOtoAmLowydPfkD5MO6pNYTLESB5HDr4eRGmhf+9k5cfjmX7ft/e2PuMsdGkDE3fupOCVSJKvrVYetO5sZebEAlT6ABK63C5FZjPdU6i0lkJDpN2EkyZXgTKjbZQWhMJ0kghaevwDZuSqeHMBTCj/9PCgtK12tlaY1PmWZ6y5J8OaYihpbIp+H/OetNujf+u3ilW0Q1sfeydO8iUuLxnPNL7CCwSJYD4B7CENfMAO1+mK5bkvsOrX0Gvmpkdlu7plaWvYYGf21r2m0cFsnrXN8nmN9XtU8o+21JL0ps4XyKztFA5kSBe5hBKJN6TC9F68xo9bEjJJqVKdx5Dw0vPVwYU2haFyQtqw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yx20Wjlaf5LYPP4oIr3CS7giH41+p1quCgc2PNXc912EDIAGpc2r65zhE7QMbXx0L8XIXNTJLaKlHBnarqRp1PL9TsbkPxuPgGQQZrPn9zCwYfMyJs+BQd05bQixkkfiHLn/DubPecaS+edFwc8A0U7e5CRGB6/KEnYYgliDJOCIEuRSzVoG3h1h9UAO6SxNFlR/63A4LkqvNvxWIR9g1pYUUxWYoCNAHbTZX7fS/VZFEpZiPerkuOmdJ5HnnLUD9bM26O4OPkOB+ZEjNBR8hJ5vbTgdRrCrJCTmN+EqSttO9tEII0UAkIWlRNh5cpB1BAIMQkt1Lyn6sNYokcrrNsCZuQRJbbSqCBc03EKv9hxWkSjmoULasIYJZJWUG+/uEkiwMngQmwjQSXV92T3vB2Uu0s8w/8ec8NKSDWoyq2a07TD9DOnDaeg0tl75bfez
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:35.3748 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f2b18db-e31a-4549-3b60-08df648de7f4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR12MB999234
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

On MP1 15.0.8, the RAS process thread no longer wakes on a timer. It
runs once after init and after a GPU reset, and otherwise only on RAS
interrupts. Other parts keep the periodic wakeup because they still
collect ECC counts by polling ACA banks.

A request that arrives during a GPU reset is kept and retried until the
reset completes.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/core.c           |  2 ++
 drivers/gpu/drm/amd/ras/core/ras_process.c    | 26 +++++++++++++++----
 .../drm/amd/ras/ras_mgr/amdgpu_ras_process.c  |  1 +
 drivers/gpu/drm/amd/ras/ras_mgr/ras_sys.h     |  3 ++-
 4 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index bc2368c829c6..c8cea7a9970d 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -495,6 +495,8 @@ int ras_core_hw_init(struct ras_core_context *ras_core)
 
 	ras_core->is_initialized = true;
 
+	ras_process_add_interrupt_req(ras_core, NULL, false);
+
 	return 0;
 
 init_err6:
diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index 1bfa5d142304..bb98ab80112d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -27,6 +27,7 @@
 #define RAS_EVENT_FIFO_SIZE (128 * sizeof(struct ras_event_req))
 
 #define RAS_POLLING_ECC_TIMEOUT  300
+#define RAS_RESET_RETRY_INTERVAL  100
 
 static int ras_process_put_event(struct ras_core_context *ras_core,
 		struct ras_event_req *req)
@@ -241,28 +242,43 @@ static int thread_wait_condition(void *param)
 		atomic_read(&ras_proc->ras_interrupt_req));
 }
 
+static long ras_process_wait_timeout(struct ras_core_context *ras_core)
+{
+	u32 mp1_ip_version = 0;
+
+	if (!ras_core_get_ip_version(ras_core, RAS_UNIT_ID_MP1, &mp1_ip_version) &&
+	    mp1_ip_version == IP_VERSION(15, 0, 8))
+		return MAX_SCHEDULE_TIMEOUT;
+
+	return msecs_to_jiffies(RAS_POLLING_ECC_TIMEOUT);
+}
+
 static int ras_process_thread(void *context)
 {
 	struct ras_core_context *ras_core = (struct ras_core_context *)context;
 	struct ras_process *ras_proc = &ras_core->ras_proc;
+	long timeout = ras_process_wait_timeout(ras_core);
 	bool rma = false;
 	int ret;
 
 	while (!kthread_should_stop()) {
 		ras_wait_event_interruptible_timeout(&ras_proc->ras_process_wq,
-			thread_wait_condition, ras_proc,
-			msecs_to_jiffies(RAS_POLLING_ECC_TIMEOUT));
+						     thread_wait_condition,
+						     ras_proc, timeout);
 
 		if (kthread_should_stop())
 			break;
 
+		atomic_set(&ras_proc->ras_interrupt_req, 0);
+
 		if (!ras_core->is_initialized || rma)
 			continue;
 
-		atomic_set(&ras_proc->ras_interrupt_req, 0);
-
-		if (ras_core_gpu_in_reset(ras_core))
+		if (ras_core_gpu_in_reset(ras_core)) {
+			atomic_inc(&ras_proc->ras_interrupt_req);
+			msleep(RAS_RESET_RETRY_INTERVAL);
 			continue;
+		}
 
 		if (ras_core->sys_fn && ras_core->sys_fn->async_handle_ras_event)
 			ret = ras_core->sys_fn->async_handle_ras_event(ras_core, NULL);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
index 71dd2b85791d..3fd9108975d6 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
@@ -208,6 +208,7 @@ int amdgpu_ras_process_post_reset(struct amdgpu_device *adev)
 
 	ras_mgr->is_paused = false;
 
+	ras_process_add_interrupt_req(ras_mgr->ras_core, NULL, false);
 	schedule_delayed_work(&ras_mgr->retire_page_dwork, 0);
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/ras_sys.h b/drivers/gpu/drm/amd/ras/ras_mgr/ras_sys.h
index 00ff12ccb01a..c41b642bac45 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/ras_sys.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/ras_sys.h
@@ -118,7 +118,8 @@ static inline void *ras_radix_tree_delete_iter(struct radix_tree_root *root, voi
 }
 
 static inline long ras_wait_event_interruptible_timeout(void *wq_head,
-			int (*condition)(void *param), void *param, unsigned int timeout)
+							int (*condition)(void *param),
+							void *param, long timeout)
 {
 	return wait_event_interruptible_timeout(*(wait_queue_head_t *)wq_head,
 				condition(param), timeout);
-- 
2.43.0

