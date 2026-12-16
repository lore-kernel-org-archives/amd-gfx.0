Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6819606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 19:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5auRHDpE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EF5E10E219;
	Wed, 16 Dec 2026 19:52:31 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012033.outbound.protection.outlook.com [40.107.209.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D75B10E219
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 19:52:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XzUY3dQ8Qv568OvDTWmkPVlGCqh2Ufg4iR3Ii0cRb930dY4fnC1prC38ZmurkLmWswpupi8NIevMnIhpIXpDP6dk/Psb7QxdUTW6thAgdxny7pAMjdO74fbFjzK4GC1dTz8EQq8xh1iKg/4EM7EvDSEYMqlUtAHm5TZ89aZcbR8XvklApczqujZm5+wG0neJVfmLR+qUQzoe8mZJ5t78MQgrQtYfMGFsct/+OaKgtHfoBFtwwc/XFM6PJy30YWkHMS1Isc9mCHskYe3kQ3IWSyD6irJwlxBhuMvAuhlTXqXnxjvCnTeRZfxNq/CQ7IV2pA3EMpxl1W9bZMLDGFPSlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rqMDYF08gdcLy/t6flx2RILwbXYu+VUz1oCnqUCQ3ds=;
 b=ljfK7hfkKfTTx7RqXHZUXQmNx8BTQIRAmIEbaRvUImw9itEwmUhJ0VDvtONhi4bKK1GAP4idHJbndJSCpMnzRUAvA/fIaWbBhXoRpioJYMpSS6nFoGOPHF9/PLRTyd1OPtluY19Dl4gLJrRZgQUH/rxTKCVtEJkiP8vDR+hOi0q+uKaHRq61SyRgeAknyN22hFWQ9vwOjMWa/huhlYPHFtSJr5J1qIV+7ZLaHPefumsHuN//w/Rals2OTv2mlBswst+wrRHtpt9dDAIzdtyy20ZhBZzLuFqxFuq1rU48h4siW3/txMUWHfadEMFyoPYNbL0sAVgV7bVazVciYLZ5PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rqMDYF08gdcLy/t6flx2RILwbXYu+VUz1oCnqUCQ3ds=;
 b=5auRHDpEBqZLipiWHpfKdnDBpTwiEQS9lSUM4gIWFRLn1ZI4t5UKXqUARsrg9FWknkRaIMqg/R14TFdu/w7vp/UkkEl9UFZNPjPOIlg+SBY+or1gqmKyO+XWzlE8iwkggxxT0ZaI2Mim2U9sMk08xaneo0PUQ08MH84CxsbMkrc=
Received: from MW4PR04CA0123.namprd04.prod.outlook.com (2603:10b6:303:84::8)
 by SJ2PR12MB7964.namprd12.prod.outlook.com (2603:10b6:a03:4cf::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 19:52:19 +0000
Received: from SJ1PEPF000037A4.namprd04.prod.outlook.com
 (2603:10b6:303:84:cafe::74) by MW4PR04CA0123.outlook.office365.com
 (2603:10b6:303:84::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:52:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037A4.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:52:15 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:52:14 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>
Subject: [PATCH] drm/amdkfd: fix SRCU stall in debugger process release
Date: Wed, 16 Dec 2026 14:51:08 -0500
Message-ID: <20261216195144.313736-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A4:EE_|SJ2PR12MB7964:EE_
X-MS-Office365-Filtering-Correlation-Id: 05dd61ef-92d7-4ec1-1358-08df5bae15db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: N3/mHs1VZ9zoFofKfu8f5NyKiIGEqA17WoXTbkh18HoLPAP/YQLR+1aq+grTYYgeXSkNo+D16vP6cueh6buHEN2vb9qcK+fjKroeGTqNoXeez/lX7HfD+cEsdq3pd90m3IALXFKClXhJehbP1/sSCJHYLz7ejxzPf6gyxYbrIGW/HktQXP3tmssN7SIg+r5SG9x27B2ebQBP481IqADnLvQkBIWodnTuo7ESxqzoLu3RR7KAlCSYeSrX8a6F61YEIEqH4YHl4LtuT1itz+WpvqEBSO4OD7p4ICD4xV6tEnvoK+TCdLqoSHrRh2lefgIIvLrO7S5tf+8Hk1gQiH2WQgxvNZ+BL7h8qnnykuGB1RRrh83cHdQtTwZhxqs2kszzYTtbcEhD6mU995HpsjjWPjT2bAJjS/4Q8+crg5Vf/Hv9aZ0qHZ04ugThgyyQlrDNgRxtKDqOI6mZWx/lgxaEeQI4oh0fyf16iFpQx/oda0Sxe0s6oQq2NCfv1hNVPpziJ3POQrMcv7t8ztFAmitG26ehMsnqboxbY+E4onBwp7Ukioc2f8fxLLO7RTvLjELjP/T/dcRV4AOYZozWkFR/A/SHRDwm35gLTFshu8C0U8KEHtvuuvci0fuZDEHqIGu7rJO2RPQyZpsBPPaoH2Gd0XAEbCcMNF94Y0y8DWRIp2LRmbyvxJXwShDCF5IQfQCgAK8Sk0jzOmZnzrYrYRJHsA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: erOiR64wExzO5n073lKFmqZXt26vAGL+cBejbBN+CYfY5eCEIqkxTH67RQdBAuQZ3NQ1M426/2MKEADDuPdQFTwApVIkzkIMGP1lmz27OA3EHo28xF3ZNd70zzmL0aIAcR12vLQXshD2uJ+E2enmYUS/rFO5iPteT0TjLLLHoinfLtNEWtshl37LKCwP4R0wsMnngoaAvdvb6ePvAPvOMfqt/X9989bGFKfLMKRrKGO43Y41PDPwa9xxs2V1p7C+IshnR4/vs32t2BhZPX2AoZB42o9ko8daYssmuJCwMN2+ANhrr3ueYS7qY5xFGo19TrtAFUyNMnKy7lfqfD9PDRxjVRI1b8NGUlfdE9cAVICRblRun9ASj7lsvvUMX0Xu6axmGgQ1/LUciqWEPh795giZmz/q2jRLtdWNcl6vOTdjzZLxffZL212GjEYsSYxX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:52:15.7719 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05dd61ef-92d7-4ec1-1358-08df5bae15db
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7964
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

When a debugger process exits, kfd_process_notifier_release_internal()
iterates over the process table to disable debug on each of its targets.
Currently it takes each target's mutex while holding kfd_processes_srcu.
If a target holds its own mutex (e.g., during a slow ioctl like
AMDKFD_IOC_ALLOC_MEMORY_OF_GPU), the debugger blocks on that mutex while
still inside the SRCU read section. This stalls every other KFD process
release waiting in synchronize_srcu().

Fix by taking a kref on the target inside the SRCU section, dropping SRCU,
then taking the mutex. This ensures we never block on a mutex while
holding SRCU.

Signed-off-by: Gang Ba <gang.ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 27 ++++++++++++++++--------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7fc09674a3bd..90394287fb44 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1483,22 +1483,31 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 	 */
 	kfd_dbg_trap_disable(p, false);
 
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

