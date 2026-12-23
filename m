Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9079D606A692
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mAqMLTNS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2543D10F148;
	Wed, 23 Dec 2026 08:51:57 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010064.outbound.protection.outlook.com [52.101.201.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D614910E52D
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:51:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nc9zQeZtd0p/JBOvuA/BnJRpXroTlAGnAcIN2xGltuaOSYvlDjhNRVqEW7caLt/hdcB106Hapdb4H4si3WzajA8IPIvrD799AIB4Z0OGqfUOrk/FD/YkM2wygKh1Ea7G1DNxHe6UoFCgLivMQ3SM3iLJaD7qq0IVcj3f93SRKr0tTaEZepQIWAa85EfbbUdjOSiMXSYowJ0NYomI6Oxn49dD0TG7dNvMlFCPdN2xz9GQUpbGcL6gC7jqn6m2y7vune8wTMpsO3wnuIYvs3oYk92yfmd5LfuZfIUFS2x7YiqQ2N2xBV5SYoAvmLBLMOVmjj9xXm327a2PZqZS8n4M7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oYkzi7i78ahN0eQl6fu8vIVa9ZHXnGI4OLaVgnkdGB0=;
 b=dm7Ff3maDXGz4nnAK5DwUB1BxLleKx5BQ60l1grAiW4/AGFtA8uNfYXUQuETTanq94wQxcfCGusMoWPuJHJ3/C6svqfCjmlIco8whvlWC/FrLm68BS+3u8YOA645RI6Z+2aXO0gJSKNZ8xHAeK6Bv1egAJ2GH/rH9PjxzeiH1IM+JFiyPyGXD4vyFiptzxIfsqXdLmiru+qjyOjJ6KUqU6W5TakE2HUsAPQ0cgcHfopQKoSBZFHhfm3xmp4BHph+YQZjCQk6pkpg+nP3YqlmEuV3KjyZV3uBVzqvsXAx3LrNu3r2UT//fgpcMOrqR/JASSjJbaliH3sXTvfxOus8Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oYkzi7i78ahN0eQl6fu8vIVa9ZHXnGI4OLaVgnkdGB0=;
 b=mAqMLTNSComOuTQf2rVHmMiCzhTX9B2MKzsnYbAGVDz9F97/MFPP7TFnfEZxY/nmgock+lHqZnZ2r0ZXm+RdaJg1LD45krkSS5N25K7Lo0nA38hqCD3BpteTsirqsh6E5JJ9a5KZlCxLmbWnNRN2VC0gLlDTZYUYFEiaTgx+Duo=
Received: from DS7P220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:223::11) by
 DS3PR12MB793063.namprd12.prod.outlook.com (2603:10b6:8:43f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:51:46 +0000
Received: from DM3PEPF000265C1.namprd03.prod.outlook.com
 (2603:10b6:8:223:cafe::f) by DS7P220CA0017.outlook.office365.com
 (2603:10b6:8:223::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:51:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DM3PEPF000265C1.mail.protection.outlook.com (10.167.23.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:51:45 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:51:43 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Pierre-eric.Pelloux-prayer@amd.com>
CC: <Sunil.Khatri@amd.com>, <Jesse.Zhang@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH 1/4] drm/amdgpu: Annotate user queue state updates for
 lockless observation
Date: Wed, 23 Dec 2026 16:51:04 +0800
Message-ID: <20261223085107.1784461-2-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223085107.1784461-1-Prike.Liang@amd.com>
References: <20261223085107.1784461-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C1:EE_|DS3PR12MB793063:EE_
X-MS-Office365-Filtering-Correlation-Id: fbb5a0ac-cd2b-4dc8-9558-08df60d1f97c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|22082099003|18002099003|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: sFog1oDLNsDB6rDaoNIZMEf+XQinnaye+BjasNi9Wvvqi3zg9GBa4fBo12obXwxZmW50ONDaEw21OXb5h2ECWvqCP6GQ1UTS3UqtZ3l/K7iqxSfQTMCgMrX7PV5cUSKZGf3PwZCPESPWRmYctuHDXnQWdY02hFyG9cGa607jKkS8dOj1YEAC4X84v69OQQyO7I3NDuQZ+lqsrunJw87dQbhcVpqate7FZ+3eAx0jj/wU34QCPWu6lg6fZ0oqhqbhRcf9Hlb135pgwULf/NwoPxviG/pdp0DhGS0H8T43EfOOufDjefto3cziihtT8dvMZQGzShFJh/x/m2VMu/xemFd/gyrMeJwdokeT7P207S/Djq4REdC/Ff5CtO88aW6z7qO0egu3385YVXMUSAyP6s/iI2FbXKS4a5zRSIXtFas95u/K2FirvXzU7oWUeWVNrmHVIkE7hGw4Ez+zsyUnBk8Q5goWnYCpDBibl+iAW4OY86hqTsg338ya7+aCYK5LWiChC4HRQ5bIioE467AFbFAPHUe/oYnDqLBZidxDvCi3HfMnKwPNMlhEP+1etFUZuHDMk4EN6HkTLZMyffqcvlIcNOtU3rahD4m+R9j8mh0CNJJbCEWOg6hu9HWqrbvGs6+2ixs0k59iThD39LCaBvLFACF9AwjyayEl7+P7WZ+JOOlvfRU52p2Qdv7Lk36wX9/kFvD7LlrCgjQfRRmucg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ag6x7n62K5tWu6SIIcVmwaujE4eNxCxLDO7YCxnLbcg2cFUVY1eCnjx4turscqFoNwkOhgwwuFLJyZHWM++K5EXru0UMbdCOqELozXjJFEo4IIVmLirTJMVnKE2y4p5TrYdq2KfzgHx7NlW0+nWhXPA4WZ/masOBRk7SA5GF4Mwa42CiDzSa7DQRDgtF/KjkHrva7juv1GnFbLStOzTvh13sBKsOzHLd2fWDgUJNKVxky12kr7+tGEzLYnGKVlg7yj3VHWmOvH57tNgyTktupjCf6ZS2VMlkZmHlDM4QgHCq+GcAIuRmd3qs+T2L+9KX2CDRAMYJDTlsOAY1Goj+QgGZW9u0OSI6UxRM0feAlJ71wAbgI9/JAhP914qCpsaoVLB+ZO4S+IBCZIwoKkn280pTQhcazzHR91rK+m7ngwjtKaGePi8upTSGDSiZs3Xs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:51:45.9228 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fbb5a0ac-cd2b-4dc8-9558-08df60d1f97c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C1.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB793063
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

Queue reset and scheduling can update queue state independently of
the client queue ID map lock. An upcoming fdinfo reader will hold
that lock to keep queues alive and sample their state with READ_ONCE().

Use WRITE_ONCE() for the corresponding stores so the compiler preserves
each update. Existing synchronization still governs state transitions.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c  | 22 +++++++++++-----------
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c |  4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..c73a3da7f785 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -341,11 +341,11 @@ static int amdgpu_userq_preempt_helper(struct amdgpu_usermode_queue *queue)
 		r = userq_funcs->preempt(queue);
 		if (r) {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
-			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_HUNG);
 			return r;
 		} else {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_PREEMPTED);
-			queue->state = AMDGPU_USERQ_STATE_PREEMPTED;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_PREEMPTED);
 		}
 	}
 	return 0;
@@ -365,10 +365,10 @@ static int amdgpu_userq_restore_helper(struct amdgpu_usermode_queue *queue)
 		r = userq_funcs->restore(queue);
 		if (r) {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
-			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_HUNG);
 		} else {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_MAPPED);
-			queue->state = AMDGPU_USERQ_STATE_MAPPED;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_MAPPED);
 		}
 	}
 
@@ -392,11 +392,11 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 		r = userq_funcs->unmap(queue);
 		if (r) {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
-			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_HUNG);
 			return r;
 		} else {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_UNMAPPED);
-			queue->state = AMDGPU_USERQ_STATE_UNMAPPED;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_UNMAPPED);
 		}
 	}
 
@@ -419,11 +419,11 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 		r = userq_funcs->map(queue);
 		if (r) {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
-			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_HUNG);
 			return r;
 		} else {
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_MAPPED);
-			queue->state = AMDGPU_USERQ_STATE_MAPPED;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_MAPPED);
 		}
 	}
 
@@ -1023,7 +1023,7 @@ amdgpu_userq_restore_all(struct amdgpu_userq_mgr *uq_mgr)
 			drm_file_err(uq_mgr->file,
 				     "trying restore queue without va mapping\n");
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_INVALID_VA);
-			queue->state = AMDGPU_USERQ_STATE_INVALID_VA;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_INVALID_VA);
 			continue;
 		}
 
@@ -1617,7 +1617,7 @@ void amdgpu_userq_pre_reset(struct amdgpu_device *adev)
 			 * in amdgpu_userq_post_reset() if vram is not lost
 			 */
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
-			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_HUNG);
 		}
 		/* Force-complete any pending fence regardless of queue state so
 		 * that eviction/suspend and queue teardown waiters don't block
@@ -1651,7 +1651,7 @@ int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
 				continue;
 			}
 			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_MAPPED);
-			queue->state = AMDGPU_USERQ_STATE_MAPPED;
+			WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_MAPPED);
 		}
 	}
 
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 371d72e0e2f4..c5589c41b43f 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -256,7 +256,7 @@ int mes_userq_reset_hw(struct amdgpu_usermode_queue *queue,
 
 	/* Prevent the restore worker from resubmitting the guilty job. */
 	trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
-	queue->state = AMDGPU_USERQ_STATE_HUNG;
+	WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_HUNG);
 	return 0;
 }
 
@@ -322,7 +322,7 @@ int mes_userq_reset_queue(struct amdgpu_device *adev,
 			if (uq == guilty_uq)
 				continue;
 			if (uq->doorbell_index == db) {
-				uq->state = AMDGPU_USERQ_STATE_HUNG;
+				WRITE_ONCE(uq->state, AMDGPU_USERQ_STATE_HUNG);
 				if (use_mmio)
 					r = amdgpu_mes_reset_queue_mmio(adev, queue_type, 0, 1, pipe, queue, 0);
 				else
-- 
2.34.1

