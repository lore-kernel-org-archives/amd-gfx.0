Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC0B606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B/Uavcew
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 612CB10E534;
	Fri, 18 Dec 2026 20:28:37 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012035.outbound.protection.outlook.com
 [40.107.200.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8BA810E534
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qX9ialn0CRHy1Zx/Lc/fu14dkyz7vVgJSteMDJRbc37SHaZ1kwX+6TYxXqhgv35olWrwqlwl3oF31r1mMFUMo5w2JAMGROiFDGI9QbXiv8ZLQo+vJ4N76kLbuD4Ddyhb42KQ3C2slIsig+UgnXdocKv+6ILaMs/pIg4UxH0QySpDxjQvNRvLYHDD0FcSE/CKtILrCSyBTnncicXiHNdkgvCMj3nuV4mFBC0LeIg5kB5iXvVRhrrxb+NCn2tL60YB4fO2k6f+MTuf7Uwfp0iY8VY/3KXY6KwAfx6LZ5dbUe3Gq+9dpIqdDbtS4rfxYIdhN+9zkmHW5CqW8j5Ft2Y7Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9afmz+KYfbYGPwy2iN5QylmqMd3w+4+PxyNs5Ume2FM=;
 b=f6Nm+v7E9W+c4HqMLCdH9d70zBQlFJtb9Hk/93P/sngFfu2W2hsLfmAN0xQDJKmghbvfFcLi4+cQBH955HprJWWMDvN3cd31fU6N4FF+FY8uaA3oEL4h7ffQBBYFB2lvu0KZpcHdDuGPpX23Q/tmpo05PTGW9kAKTQRXKXD30jjhSGJNaqgto51lK3qMU2oaSS2SSoBEIXaFlQGJHTvmdjVCBwPz3x5pGFjBIDqEf9ydsMvYfbaOUFpJOz2N0epCeYLZz4uuVdSVPRYJOm6ccf0hvHBlEjzAGWOxauLCxnotuPgfoeoXfcJFVlVuxQ5YUIH5CkKdfH+gmP4M/CzJtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9afmz+KYfbYGPwy2iN5QylmqMd3w+4+PxyNs5Ume2FM=;
 b=B/UavcewNWX5QwYSvnCCGQxrBFqkSq/QaHAnv+DRLoIAXZ9QigUIpBsL0l7XxHfuf285RsXFrwK0aaTkndZmHj3g82lnAWCrxB57+72oVXZSDy4NqdmU82kFIqFcqITTusp4Xqzolrgj7Y34/0g+j4lPG0yJHpqvA2ivmNgFLFc=
Received: from PH8PR02CA0004.namprd02.prod.outlook.com (2603:10b6:510:2d0::26)
 by SN7PR12MB8026.namprd12.prod.outlook.com (2603:10b6:806:34b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 20:28:15 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:510:2d0:cafe::16) by PH8PR02CA0004.outlook.office365.com
 (2603:10b6:510:2d0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 20:28:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Fri, 18 Dec 2026 20:28:14 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 14:28:13 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>
Subject: [PATCH] drm/amdkfd: fix SRCU stall in debugger process release
Date: Fri, 18 Dec 2026 15:28:07 -0500
Message-ID: <20261218202807.339149-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|SN7PR12MB8026:EE_
X-MS-Office365-Filtering-Correlation-Id: 489256c7-03ff-4b90-081c-08df5d45716e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Z2jKhQct+Kp5rhS2eEBMRUPBYEYj7dxH9dLe2hHB4jQ0ZPGs83FkwIIeJR7WO3s6Y6BtAzS29pHnHxCe0eLa+YELxM+q6NOGxapA3QWohWcYVvY2CyqRaYTMfBzeRnslLcM2AInTVW9tmSjPSAmCYdr0WPnZUglM32EiBkqD9gvVWguZmxyCgcYt4YS8cjZArMdHePsbQD9MpigxnAIiIumj0J/yOmifxxZYXlnX32DORa6FFALS83qatxmQEHaw0XTRH/5EeTeKMLU3/E5ftlpT/prSq+WdSXjnZ1VQK6+7jjMhW/xoQRZso9XWz0o/wrIIvwIIHlsZrchLIYURsAFAPjupXFy67n9qBMm2bugKD9lg803I58nVgCvEEjgZ958CgXNgKwvyFdmz+nJb7Pi3llLb3mKngrKJY9qImd5bmXrcJh4h8mNJ4bMEWbO1F3A0vh0hM3lI8tO1yo3enhLDyoISqSVs5aBne/soEVL2T8m6FjCykl5OrGCjYUVxp4bhtuPiqpYsyGH28Snly9R+ZPoBi2hdQ4sfSQ0tpXof1k0CrCxZCHS+01ne78xu4cRwv8enqrnw21IqosKe2OmqR3IqzbpX4W/i8mUCljFC3vSWTNEk2AvO+Rhp4VJ8z4SkcbFFoeUgiLUPZwVdIZKddk2E0kkJ4rXWMxvvzVvBtLr3uCaRTigt1ehnBzppdyblzE+XhzNLUrx9GQ7hvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZWSYD8yiJvkDNE16GnNwIVE3bnys+zOp6ZlfKPNErAVGsMVboucTnBrQrhYTETJonxFBdwP2g6Dv5qMOLN1ojldErP1l6e8SDVKnqQFqfVSzCNC1OtF7/uzH6Y5Hv08h1Obx/6LnKLj5w52BdXp4RFeIUGP32KKbTtgQtxvahzPm7IycU7ZcLwfagKARd1j9GmVHp2sC5b4iPxEZD/BdQbDVCSCjcdFlXUiPwzL7080HD3rbBqeqU+G7gL7svZ2UDrDuVPONN0Yncv8BSVNDcHxK13G8Oe/9jGbP+7aVcTalh0HK4kFaUtZXkyCyNzop4bDmhlUS8H5uFhrpCrBd6Fe6pGzuJUD3FY+JRIkPuA2fGhO2HsQOO9KO93dSB+Cbst5CedaoUrmCEy48fPW2ohhA4NsYIM5DNgaJiGfolf22ywZ/pTiwwrAVXmR9mggf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:28:14.5669 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 489256c7-03ff-4b90-081c-08df5d45716e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8026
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

When a debugger process exits, kfd_process_notifier_release_internal()
iterates over the process table to disable debug on each of its
targets. Currently it takes each target's mutex while holding
kfd_processes_srcu. If a target holds its own mutex (e.g., during a
slow ioctl like AMDKFD_IOC_ALLOC_MEMORY_OF_GPU), the debugger blocks
on that mutex while still inside the SRCU read section. This stalls
every other KFD process release waiting in synchronize_srcu().

Fix by:
1. Taking a kref on the target inside the SRCU section, dropping SRCU,
   then taking the mutex — avoiding blocking on mutex while holding SRCU.
2. Protecting the target's own kfd_dbg_trap_disable(p, false) call with
   p->mutex to serialize against a concurrent debugger teardown. Without
   this, both paths could pass the debug_trap_enabled check and race on
   fput()/kfd_unref_process().

Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and disable")
Signed-off-by: Gang Ba <gang.ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 39 ++++++++++++++----------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 6bf9d93ab512..8a845c0df97d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1478,32 +1478,39 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 	/*
 	 * Disable debug BEFORE dequeuing/flushing the MES process context.
 	 *
-	 * kfd_dbg_trap_disable() -> kfd_dbg_trap_deactivate() issues
-	 * SET_SHADER_DEBUGGER (process_ctx_flush=0) packets that re-add the
-	 * process to the MES scheduler list. kfd_process_dequeue_from_all_devices()
-	 * sends the process_ctx_flush=1 that retires the context. If debug
-	 * teardown ran after the dequeue, those packets would put the process
-	 * back on the MES list and, once proc_ctx_bo is freed, MES would fault
-	 * on the freed process context. Retiring the context last avoids this.
+	 * Hold p->mutex to serialize against a racing debugger teardown that
+	 * also calls kfd_dbg_trap_disable(). Without this, both paths can pass
+	 * the debug_trap_enabled check and race on fput()/kfd_unref_process().
 	 */
+	mutex_lock(&p->mutex);
 	kfd_dbg_trap_disable(p, false);
+	mutex_unlock(&p->mutex);
 
-	if (atomic_read(&p->debugged_process_count) > 0) {
-		struct kfd_process *target;
+	/*
+	 * Disable debug on all processes this debugger was attached to.
+	 * Take a kref inside SRCU, drop SRCU, then lock — never block on
+	 * a mutex while holding SRCU, or we stall all other process releases.
+	 */
+	while (atomic_read(&p->debugged_process_count) > 0) {
+		struct kfd_process *target = NULL;
 		unsigned int temp;
 		int idx = srcu_read_lock(&kfd_processes_srcu);
 
 		hash_for_each_rcu(kfd_processes_table, temp, target, kfd_processes) {
-			if (target->debugger_process && target->debugger_process == p) {
-				mutex_lock_nested(&target->mutex, 1);
-				kfd_dbg_trap_disable(target, true);
-				mutex_unlock(&target->mutex);
-				if (atomic_read(&p->debugged_process_count) == 0)
-					break;
+			if (target->debugger_process == p) {
+				kref_get(&target->ref);
+				break;
 			}
 		}
-
 		srcu_read_unlock(&kfd_processes_srcu, idx);
+
+		if (!target)
+			break;
+
+		mutex_lock(&target->mutex);
+		kfd_dbg_trap_disable(target, true);
+		mutex_unlock(&target->mutex);
+		kfd_unref_process(target);
 	}
 
 	/*
-- 
2.43.0

