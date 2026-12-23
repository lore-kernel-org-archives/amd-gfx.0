Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8EF606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 09:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vqkN06uX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF2AA10E17B;
	Wed, 23 Dec 2026 09:55:31 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E04610E17B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 09:55:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oLGTV+dOhTI/AgNuOana+oUNBnprG8o97XrlKXQxqa6KMyOCdzGOsefh0JGy/H69E2rafz7uHuu+EF/xkFpRXmvX2e2Ow8Q5IeE8ryLxgoM+91ZLENuGeJqvqd0IlvlAcR3QzSkZGwnwIxua2FSuEda4USWJtemINedXSWdyY/Wp4SRE1whs/ORbPb6qJaueaWsxNHMYUQMdsyBRwbS+TAUHCAvmtbayZuBOlxDMn2HqA5xLzdgYWjTygvLqInnS/KJ0FH9WZAvyX0MU0zGB048r38z8O336EuAvbP7a2RTfvESyCXV9qOsXl7Z3SAV/NVVUtd1MCiyiXc25xFXZRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ORMS23q7FjNT/7usRTOYDgriWB3aqBRKlYIJZtb/40Q=;
 b=tm65JuHbjL0yVvNPROws0pgYWfsjWL7hveBsksXgB9RNCKyQsvZSxiwIpEHPkPKEcTDP9NV3g0zQ28swkrEDCE7Z6Dq2lEK9Up7llNc2bL1Iec7GckaY6Gxa9C5t9AzJFjFtRpY0De5/i/Cz2eZDHDWW/kd5kI3REdVuVXuhlq3sXxfMiurBSj0WvD4KlQvp+uMR1gPXHP3YtAZe6yfHIUiUB7ovgYBI2CsOKLLmCLJfaULjE0zaKVk/QmE0N1NPP9wijSXTFNa/tMyclKdWHUviVx6WBOB1CY2r3fZ0dpu2Nu/3JA3EfVf9AIY8Y3xStsYCuc2rdknJ4RgfNHglCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ORMS23q7FjNT/7usRTOYDgriWB3aqBRKlYIJZtb/40Q=;
 b=vqkN06uXIJOy1htLauv8LdeL8v0buFREA4kUqOlI64hrXUnmSIR3Th66sljxdHBogcK+UcdrgR4AiTZfxJS0366fJsooAZBAwrYn6D+wTVivXLl+6TZTI48ONk1ooGQRSc/16XYaXXZaUeuDMEF6gjAcAa6ZefQbt4cj3w6F64k=
Received: from MW4PR03CA0062.namprd03.prod.outlook.com (2603:10b6:303:b6::7)
 by CH3PR12MB9170.namprd12.prod.outlook.com (2603:10b6:610:199::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 09:55:21 +0000
Received: from BY1PEPF00026966.namprd05.prod.outlook.com
 (2603:10b6:303:b6:cafe::31) by MW4PR03CA0062.outlook.office365.com
 (2603:10b6:303:b6::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 09:55:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF00026966.mail.protection.outlook.com (10.167.244.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 09:55:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 03:55:20 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 03:55:19 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH v2] drm/amdgpu/userq: use trylock for queue map and unmap
Date: Wed, 23 Dec 2026 17:55:08 +0800
Message-ID: <20261223095518.1068677-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026966:EE_|CH3PR12MB9170:EE_
X-MS-Office365-Filtering-Correlation-Id: ba3f54d6-5f57-496f-2c2a-08df60dadb9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|10067099003|18002099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|11063799006|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: wLNNtLsToJlUU22II6cyCLg9b1NflsFLVjKn6yyA4Svs0vTAywL82zLph/De3/GBZFnwbmWBLoBX4vUFUDs/qW6wtb5ewQLfp+x2cpka5Hdc1oLVmAfaQ9ewm1nertv54RLrg7OYIT8V5KQH7xjC7jdunldDZDEkqHSu5NPKOlfBwnvpxz8Sh535Klr1cyhArb88ph6KCjEQKLETSxacc/Dpqm9gQogrOiSSGV495+NH9Iz+0O1Bt9oXBeaJ2BVN4nyMBodVVpTcYmwuA1twRmfCw/91ZQB6RQEb26mzNpiAcHT0Jxi1nUD1orwNvlY6cB0zL4Y4WGVdQ8Su/Sett9mEWwFk9Z2eoY+1rZFuRTMt3mzr21Bgvg3+kjtBerviauR1FRkeXnzJOXCeHga3+T8JRq3V52khVmCQXOjKFCG30E389mq8W8yKkVerQQSW8i3FbLw4cs80bnAy7sgSdsRUaQ3nFBhTyTBpL5rkUNf4Q7b3q7pMcfAnHC46Oew5fGpa0CquhrXMdbLtuje3It+YwEHNiFeFX/xcHM8Po3cq2UBRjeLdyF1GvdfYiH2Q61vSGsrdF2LH/Ku+HTDWUzBFdg1tfhn5V7To846b90cNUpIt1gtYKfhoaw0X5f9T5Gpm3+p6UcKdtT/N8DkAQnGlClPp8naPrT/u4ekhxQuTgxjzBqKlLqZgOrP/Y1OmcTxpufgKUQlVfPXlJbStMQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(10067099003)(18002099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YO/g2ypzLNAhGrRY9iw2Eyllkx/efwLbszKIaOX7bKwA+Vdu2AeBmtFj/DJAI3ydHNPUtXX/U0Y7TkgeNcuLDZRvqGSHEs4dF0VsA2HNca1a3/EsrXUWU3XJqcr03nQ9nKNOZhK5nCBJgURAdegKo7rBxdyBGHlC7CagpLx/QIyMrIL9JPZot5NEejyWaXuHxBjGT2hbDAz65ag1qRSj3R/oQhLX7O4X4aN/hwdHbbMqjbEersZ1jveXTzxH3vfBI3ENo0XKsYap4OcToUof659okvtszDSTO/2LC3jLfnMMpzoW4idCZtzn1Vp4QEUS9KdcGF/9CZgJA5AVKI88dke2FWkKCBp29TdUgo1rFYM5bbmQw3TXNQ1mHIKctubabV7Xsi2E8QqjNHSppLIQblq9Kr6iXJu3biKmgUX+zCsZt3jf+7weVjv0t9z+kry8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:55:21.2326 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba3f54d6-5f57-496f-2c2a-08df60dadb9e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026966.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9170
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Queue map/unmap can wait for the reset-domain read lock while holding
userq_mutex. GPU recovery may hold the write lock and wait for that
mutex through ring isolation, creating an ABBA deadlock.

Use down_read_trylock() in both helpers and return an error on
contention. Release the read lock on all paths after acquisition.

Callers must handle contention without waiting for reset while
holding userq_mutex.

Fixes: e6a8b8588f43 ("drm/amdgpu/userq: wait for GPU reset before mapping or unmapping queues")

v2: Drop the caller retry changes and use down_read_trylock() directly
    in the map/unmap helpers, returning an error on lock contention.

Cc:Prike Liang <Prike.Liang@amd.com>
Cc:Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc:Alex Deucher <alexander.deucher@amd.com>
Cc:Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..09c6289e41c7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -384,7 +384,9 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 	int r;
 
 	/* The reset changes the queue state and the MES is unusable meanwhile */
-	guard(rwsem_read)(&adev->reset_domain->sem);
+	if (!down_read_trylock(&adev->reset_domain->sem))
+		return -EPERM;
+
 	if ((queue->state == AMDGPU_USERQ_STATE_MAPPED) ||
 	    (queue->state == AMDGPU_USERQ_STATE_PREEMPTED)) {
 		trace_amdgpu_userq_state_start(queue);
@@ -393,6 +395,7 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 		if (r) {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
 			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			up_read(&adev->reset_domain->sem);
 			return r;
 		} else {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_UNMAPPED);
@@ -400,6 +403,7 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 		}
 	}
 
+	up_read(&adev->reset_domain->sem);
 	return 0;
 }
 
@@ -412,7 +416,8 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 	int r;
 
 	/* The reset changes the queue state and the MES is unusable meanwhile */
-	guard(rwsem_read)(&adev->reset_domain->sem);
+	if (!down_read_trylock(&adev->reset_domain->sem))
+		return -EPERM;
 	if (queue->state == AMDGPU_USERQ_STATE_UNMAPPED) {
 		trace_amdgpu_userq_state_start(queue);
 
@@ -420,6 +425,7 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 		if (r) {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
 			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			up_read(&adev->reset_domain->sem);
 			return r;
 		} else {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_MAPPED);
@@ -427,6 +433,7 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 		}
 	}
 
+	up_read(&adev->reset_domain->sem);
 	return 0;
 }
 
-- 
2.50.1

