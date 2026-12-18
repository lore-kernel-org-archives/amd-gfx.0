Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506B9606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zmcvY4SX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7C8210E154;
	Fri, 18 Dec 2026 20:27:50 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010021.outbound.protection.outlook.com [52.101.201.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B50410E534
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:27:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6824aoUVz4/Y4lK0+7egD8ViaFRHc32l7wxlco2a1IJH5A8BSCPRiMYM2VodLxNi/0z+dkkRO8WLWF4eGVy2wx35nqNhxg8RKQ6Cu9VzRzGLW6aMzRCX8JgYuYMN3rtbcKZmbMb+FdTY5p447Pwx/t9jj0KBCaroR/z5PRsmhTF0GjlPxTxoO8Vm6PIfyJPI4NDyvF5fE8o2nB00UYxUtxIL0VSBzPtvOkitmhhNIg9TU3hr7cYhwLn3sDoqPCSEjQbDvueloR4e7GR+M3XJ8YH8+3xW9ggUdl4RBevQCGKX28a2BvaPoo2w8AoXttdXvKR685Ast2SUvqvlnKsZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8l6DSfOrvC7G6wFxuG/83wTr1UXWrwUGIGaUZwas6H0=;
 b=atSkFtz5PVBlvmHgh5r10YmzPIr+FIkN0kAZcXenuSvuTbDe/bf7zZ+BJ0ndljXKVQYli6XrKtwuwHtbK2urJ1oOAYcy9liY7TJAJkKPfyRx8wL15tzMAu4jonTOB3gaxfSdiR3mpcsD7nligNER/RzaU66f3q7uLYv3PVNUQ3fP6gnL3J6620PvlK7LryVRqQHCpVD8ZmRnk/DwN7LxBC0F3EVG9jvHDc6sHlow31zJQBKrOoTQCVfxTqA/QitLSwz9B5DdaIK240LkNWXHYDVmImEfmOCmVKr7QEuoZStBlD1M8PSSI7rj0yMdE9EmBWfIoSX3iOroaTZEwBgPXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8l6DSfOrvC7G6wFxuG/83wTr1UXWrwUGIGaUZwas6H0=;
 b=zmcvY4SX8XTR8iK8mb5pHXYwD8COIyoVQhF9qhCPawu+zAls7VByK31nv8s1OJhyYZ3oUb6jjsypIcZsbiuKowyznIqW4HkcIRmAJOxeTFU2hv99qMvWPrYTsiONjU9X+5jcydBqSqGJUN0/qeFV69I4BK2nsFRmyS2dfxiCBEM=
Received: from BN0PR08CA0012.namprd08.prod.outlook.com (2603:10b6:408:142::34)
 by DS7PR12MB6333.namprd12.prod.outlook.com (2603:10b6:8:96::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 20:27:39 +0000
Received: from LV8PEPF0000006A.namprd03.prod.outlook.com
 (2603:10b6:408:142:cafe::1f) by BN0PR08CA0012.outlook.office365.com
 (2603:10b6:408:142::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 20:27:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000006A.mail.protection.outlook.com (10.167.248.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 20:27:38 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 14:27:37 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, Claude
 <noreply@anthropic.com>
Subject: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when reset
 fails
Date: Fri, 18 Dec 2026 15:27:19 -0500
Message-ID: <20261218202719.339104-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006A:EE_|DS7PR12MB6333:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c40434f-c168-4484-48c1-08df5d455ba5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|56012099006|11063799006|6123799006|261009223027099003|18002099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: g1SHa//3KxSInORSRVcVqVM725cGzCxpjXCyDt0zAFl1K0CvBumnGL76QekSKa2NrErIUuMsNQORnRGuoqzy8aHPR9ftNFK/YlEgXC2AmeAMLziCOTUmn39gH5MQY7diIotiMqE7qb5UX5zZpN8s5JvPHkwLhNqcekkpsmxThd38GEJtrHTv5qAOpE7/Y2488NJRxu07IEuLnhKbgfgc/71Sb0suMPs9KHR0g/+iUNDloyCbbEmRyUOslJtFpF+8OInhUR2AZQMLap1mkFB9o+tz9VNnuHIPKf/pbkrNnO6zU0pc94q/FhtY0hNVYjoaB/kOBm19zE0uIjd+/GTVaf5toPKnSlk1FaC43DGgQacxyzhyxpcy6IX3XMjgTTIiToReX24cIxd1H1CbqakyiHMwUQeJpNstY/A4Q+uJ+Gq00/lqQYeuYVEGL2rG3BJJUr20PB9XjABTZl1JTP4GQemY3MfSvWUPdedrcL+MLpOgQ/RioqzfP2z5RE3Bt8FzbEiEnN92iRWtgeRprlbRdPeQL8rcyafjGyP5q4+ix0LJInXZ/OdtvRoRJY9qnmOyWJaR+eryq80uS5ttNUtNdpcKWFqvT8KM1V0ogQ9wgFKSOWMw2O9GGQLHN9ZHm7WjKmsegIGfIp/SZhp2N29Fb7aMvfpeAg/zdI5lMf4D1gKyilFTSdgkMWDYpYCg0iHB0dUx/W5D0qyEVOJEH5YQTw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(6123799006)(261009223027099003)(18002099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yHruq8a+mcOlF+yUf5T/93CUel7G1w8whcK43jsifNKq/M6snAfEyVQpNdrz4vDXVt1m95HvweYPbWQJRZVxRIsSWRMG2+INfXHPbHAR1EO4JivOQhXPw5Pzyg+gfW23cq3PAXOBn3ZMEhP2a4ZM9JsH3D3unej1eozXWOThF7dAiauFju0BCv6LCJWnff1ZxcYFhcRBBpMufRMyvQPYM8Og2V/qiwpM1WC29eVrkGEUr45fS/d825Mq5RK+1ub9KD+Zwfr0bR8KcXOPbprlT1ufBS3q6jSHuoGNscpOQFqikm4knYyG26X0TZOIGX6vt9GeqMiYMfPCwntwjzdX4W4IqjAYCFFpSuAfrWg/sPpklq+gi8SAFwgfCW/ZvDITtCwhLVzaIMjeWRWiksnzdoLckEJZfKl0FK0Nq66p+jZQRU42K9tCV8iJxnwNW5YB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:27:38.1125 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c40434f-c168-4484-48c1-08df5d455ba5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000006A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6333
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

When a packet error occurs, kfd_dqm_suspend_bad_queue_mes() calls
reset_queues_mes() but ignores its return value. If reset fails
(e.g., gpu_recovery=0 or MES reset not supported), the queue is
marked inactive in driver bookkeeping but never removed from MES
firmware, causing:

1. MQD freed while firmware still has queue scheduled
2. Next process gets queues mapped under VMID 0 (kernel space)
3. Page faults requiring reboot to recover

Fix by checking reset_queues_mes() return value and falling back to
remove_queue_mes() only when reset is not supported (-ENOTRECOVERABLE).
This avoids redundant MES busy-wait when reset was attempted but failed
for other reasons.

Also guard the is_active clear and decrement_queue_count() call, since
set_queue_as_reset() on the successful reset path already clears
is_active and decrements the count - without this guard, the count
could underflow.

Fixes: a665d09b10af ("drm/amdkfd: Pass known bad queue info to reset")
Signed-off-by: Gang Ba <gang.ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
Co-authored-by: Claude <noreply@anthropic.com>
---
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index b1c1a806deac..ee320459f2cb 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -3856,12 +3856,16 @@ int kfd_dqm_suspend_bad_queue_mes(struct kfd_node *knode, u32 pasid, u32 doorbel
 					convert_to_amdgpu_ring_type(q->properties.type);
 				queue_input.xcc_id = ffs(dqm->dev->xcc_mask) - 1;
 
-				if (reset_queues_mes(dqm, pdd, &queue_input, NULL))
-					dev_dbg(knode->adev->dev,
-					"Fail to remove bad queue. doorbell_id 0x%x\n", q->doorbell_id);
+				ret = reset_queues_mes(dqm, pdd, &queue_input, NULL);
+				if (ret == -ENOTRECOVERABLE)
+					ret = remove_queue_mes(dqm, q, qpd);
+				if (ret)
+					break;
 				q->properties.is_evicted = true;
-				q->properties.is_active = false;
-				decrement_queue_count(dqm, qpd, q);
+				if (q->properties.is_active) {
+					q->properties.is_active = false;
+					decrement_queue_count(dqm, qpd, q);
+				}
 				break;
 			}
 		}
-- 
2.43.0

