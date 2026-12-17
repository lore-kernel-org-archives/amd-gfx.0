Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C08606A332
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DW4WrXBR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94A1A1131C1;
	Thu, 17 Dec 2026 15:39:23 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010010.outbound.protection.outlook.com [52.101.201.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F4A71131C6
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:39:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CzF58sHBIdPMccyFpfXddWE5871RpPvkivxTH2E31DNQ0SKMPqdojXfNM2FofEiGjNvhf1E2PK34+M2awDfsUxZtpvh6ep2FSmtYC3xVpu0Ck6xCDF9nF7exQUx1y8zyMG0DMP2jiK7tZM9n5xXD90uV6+Ucm0RkLjbxtBKDPCdZV/PZuEJHjUldpdqOh68/Uibi35qUW8rku/yFLVi2vMFeSPV/UjGCjlbN6jxLtcEQcguUgQbdWXidZs46iCkK7MkQvFf0RV4/hw2qgM3GJXORV36MYCIdtIbeU2woaXy/0CxVslc9/SpTzkApslhX1k7nXurMYPDKnmTRasS7Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L3qvkT0tRxSYzAX6eMknGDKBToBOCunouTxQ0lgpDus=;
 b=PivRSsg+jorCvCh1ooUWK5NUChZeAOrcn1FymaKQRj0CrW3ByzozRo8zx/Sxx6gP/U7Pw8dZdwzllbgm+vZdo4SPqRCJm2UmeegSSNAaXJdktsGQ1vFxaxaRrevIqnBnubG7fCDwDfPq+Rt11QN6des4Ista+Xmyz9Ulm5gfQZBKPrSlYT69r/zoxCvoAo/SMhhqjBk5URcoSUJ3FSa+69qRkAPdCXPTdaEZ6mATlLzK+cHl9fXacVP0XiZD1s/JeupqoQEtXFnAR2/HjJVA4zO8Dk5kKAfwJHG41Krv3/lhNNBf/hj3Ej+7nNG3oCROWk63tR2FoHGWYCfUrJ4c4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L3qvkT0tRxSYzAX6eMknGDKBToBOCunouTxQ0lgpDus=;
 b=DW4WrXBRCP7alTiP+gDpi2wOLoANYExx61gfdmUtSmaOwJRt9R3M9OQmpEgQVkN2H764oSO/lTptXvT4YyFB+9laZXVZe2DxkKyeAAJlGjA0oeKy5rZGyI6ioFpBL+mSw4M0PpOQRNJyYvSuUMpIdQ++k6OMwcLNKgR0c4X4wEY=
Received: from MN2PR10CA0026.namprd10.prod.outlook.com (2603:10b6:208:120::39)
 by IA4PR12MB480337.namprd12.prod.outlook.com (2603:10b6:207:105::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 15:39:13 +0000
Received: from BL4PEPF000003F2.namprd04.prod.outlook.com
 (2603:10b6:208:120:cafe::8a) by MN2PR10CA0026.outlook.office365.com
 (2603:10b6:208:120::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:39:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL4PEPF000003F2.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 15:39:12 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 09:39:11 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, Anthropic Security
 <security@anthropic.com>
Subject: [PATCH v2] drm/amdkfd: fix SRCU stall in debugger process release
Date: Thu, 17 Dec 2026 10:38:42 -0500
Message-ID: <20261217153905.13418-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F2:EE_|IA4PR12MB480337:EE_
X-MS-Office365-Filtering-Correlation-Id: 217f625d-99cf-4e03-ea43-08df5c53e67e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|261026140227099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 5JGZFO9hhQGTruuOY56XSSyjUuX8tiQt5S7/XRZAa9o+YOWtD6U5bqa4GFijDdtMA5mMY5GdnK84jmc7ntoEluVWNEAgjrcqOJlhCLd2g3rXkff9P1Kz2V4SnmMaz9lZwrJLyibsfyGIC6uPNV9F5/BioCca+wGGBaWWLjIWBjZUpdUjdXUGp4i5jrsntZRGGOINaR1utvEtqh66AKQapfOCqG0JJb8OfI5BGid+9iLVYbfwwORLKpkqJ116/QYyCqP31T115exWdRihvNdAEIavBIsSiZ3G8iF0D6VDscP4aojVZnPh8SS66yHb0yPDtynC39M4bLxvKgPWYlf53zYv+W57OYtKf4ZPB0iK7wARResG/Fo8aWBanh+OZ+Wur0e4gmnueUA65Jdj/f2iS+L03oAGzVepfNeglwMpT0PMeeJjvVGVK780fK6UAHgkPvTn8k7MTys+wlWBuzKgyMQE9C+iSE0ZKk3dtb96uSdX0UZhjwk0Bp3ZxcMIPtfyFiFn6v1Ec/vHbtx7/BZrdtQa9BSZ8F6rh+0zTiJ1QEPVJymVvKfN1J5d+SBU6WztknAvanN6mVH1Ua3dztKpHuDrlbdEHDk0VSnrO4lF8HvUkAwU5kKrRoQaQ4jrjUIbMUblxjdiKpjBg7Qm7BP4ytJ86+XtMlvCP6gAevGed+rrZMfsnegDMTqQVc0K6tkY464NUkv05X1zaGHcXQRMrQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(261026140227099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1GyJ1GajuAqKq3QkXFRSJ6fq7DjmCyUimd2W2Y4x+lWy/AxwqoAF0I4c/n31Dhtx0Hu4n+IYAt5BSvx0Il9Zx41xbph6+pmDV0lWiLNPMXPS/vRoQEfz+4kyW9I7vtX4rzfqwc14j1T0b9Dw7CMnd1+mbEBXv/1Qli/NMzJjZJsjAPNjgaa+Du4J1iSeKY7o3hg2lo/Oa3QiidtErnfnzXp/jNggk1dmN9fwj+VmwFCJGs65dvQSN7wVx3KdfC+yXUQb4kFr5KYLeeadj7M9BFCsLny8bB9IQhtYcTDM3qq0Wr30KGCBtj0stZhZnymX8vki9INGsZOGbZpgJfv9O8vaHGTNxHHkBgfGAleZpG8aGlv3XnKdcJHDPtO0Nvfujj1b8ACmSrpmqYthemkfVsA7KxOFi8lyvYAxGPahBSb3p+uNo12mW4CW7S2OINeD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:39:12.8585 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 217f625d-99cf-4e03-ea43-08df5c53e67e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB480337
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fix by:
1. Taking a kref on the target inside the SRCU section, dropping SRCU,
   then taking the mutex — avoiding blocking on a mutex while holding SRCU.
2. Protecting the target's own kfd_dbg_trap_disable(p, false) call with
   p->mutex to serialize against a concurrent debugger teardown. Without
   this, both paths could pass the debug_trap_enabled check and race on
   fput()/kfd_unref_process().

The quadratic rescan of the hash table is preserved for simplicity; a
per-debugger target list could optimize this but is left for future work.

Reported-by: Anthropic Security <security@anthropic.com>
Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and disable")
Signed-off-by: Gang Ba <gang.ba@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 38 +++++++++++++++++-------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index XXXXXXX..XXXXXXX 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1564,26 +1564,42 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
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
-	kfd_dbg_trap_disable(p, false);
+	mutex_lock(&p->mutex);
+	kfd_dbg_trap_disable(p, false);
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
