Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1DC606A685
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FuaK2lXU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05D8410EE49;
	Thu, 17 Dec 2026 16:00:38 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012041.outbound.protection.outlook.com
 [40.93.195.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3673010EE49
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:00:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LHiIWr44Yvoh6Z2WubKknr8nDN6VJHVYdbud5qNZWLPkO60ctzkcRKrbnlqmmuZfPInHfge9lPdTFuZpPfav9OokFO814Oc7MIzt7gjDbASqE5rmm0LNS0Rs0R9kHBC/2BSEG0b4X/ms7ia25FX/21ZEZCvMvxfiiV02QHcOHHEQGY5HwsDH1SeK2HF20851XLxuRqs83agsCzCYH7UpfMkCejtpCt4ugGnY+DEpET88+mgwl271db72y3sDqi/szTeW5/AwQEdmFVB/tM27Z66Uk7t5LI3lWN4YtntsTaOk/hYd7PM3N58VM2IxEkmtb4mZYBgCLZHwdIdDzB4BZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T4AN09cvzoQIDpJHeUXYqQT9hx6WBenXabHnkkT4jg4=;
 b=QMkweaIh14GZ47M87qU9e0C2jqft/EGJVNIDzJyAwbcYctPbCjVge8Q9uspeCeN5eBC36eC/erbH6l68lCABEUZX5cd3kdh7DA/VKtgSiyHB/GmhWbWZOkOUhH+a0//JFD+1QYtFntDu74++NZ2HiN8q/AueASxG0gjDE8shs1vAH2269v8AAleeYeVo2I9UsfJ7uDUBxOH+DqrfMewzHvy97hN+yeaIVMuRcMGVqZp0PLgW8+diZfWrcledg2smgPZVZ9TDmVm4Rqji+eaWCR61Rmh3UVhOV3LdUcujfvi5NgVTHn5FDbuuHFMuklvEWVbJqn+Lauyy/9Ukvi0IVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T4AN09cvzoQIDpJHeUXYqQT9hx6WBenXabHnkkT4jg4=;
 b=FuaK2lXUPeMNClywzQZkSinDYpcd6Fv8Jm4nYixLv6E7eer3r09lbQWCRl6XIODTirwVITTbaurCgnrdNliP/F+Va06cSt2+h1LOpf9wD5a9znJI5yV31VDzUGtUHj2LURv9RXCxE70vhGfztCwkoKYqafQgMiH2oKjtf5GaZEA=
Received: from CH2PR18CA0013.namprd18.prod.outlook.com (2603:10b6:610:4f::23)
 by DM4PR12MB5916.namprd12.prod.outlook.com (2603:10b6:8:69::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 16:00:24 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:610:4f:cafe::7a) by CH2PR18CA0013.outlook.office365.com
 (2603:10b6:610:4f::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 16:00:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 16:00:24 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 10:00:22 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, Gang Ba
 <Gang.Ba@amd.com>
Subject: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when reset
 fails
Date: Thu, 17 Dec 2026 11:00:11 -0500
Message-ID: <20261217160011.15062-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|DM4PR12MB5916:EE_
X-MS-Office365-Filtering-Correlation-Id: 7451dd99-1f7f-441b-3c50-08df5c56dc63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: UTtA0aXUfEpQlYAAQg9ZcADYr5H0dqFm1upnUElm5q4OkG0Ceo+KX8EpvQLNMkoDVz0tw3fUnDR5gPUi2g8MmmGXe3aDJPfgMeUZ5faPKI2v7beC762IaV/V+YA78sNua0SJDMkQfJEpagoK5aHJKJZD6aE1BqO7RmEAiZhJt1tviLQCHJy0mNB4B3zAroBXLnTLKPQvreId988CkQbhmD5mfJmMS46PvQOrGSte9aU25UkOHzGspT1i7iHM1nNdH2wQpWRX5m6J9gmvG2YlF893eTi2LUXqWDLkx4IjCFcf6FQxuz23lQtalDyMM45NDF0K76utsvYuLiAW6Q1imIdvuIZ3UVsIF6x6tsMQdWuKIaN1LojomgtMUPiq272mVwTq56zuVlYKnbDDUYRQjAXmTYgPKpPBwfzCZ/LOr1SeUVrR8gl+WUYEsbS+HlNa7YwoUtuEbbcOO4YybB3RLnL89/H13jiWmTgKhrcNmhwOa2dHgCDd41Ym4pvo3w5VNeN8mK6OPl9HOG2716SG/zqmriFBNXG24hHzXfroE25x3WNSou24UnsFMrUZ028g+jVfJg5IVKQ66V6a5Ln/rNNP3fLW3qVwwqP0nxAJLaGEhoH2P0RsKKqWz/vXzCfUtCvY/WZFHYc9bjT4ZdUnUbrjH0EWD0DjVeULyDPLaVXWQSYSRwXfEk0AOewevzLm3sQlbrzCFD9ahezFjoNK2w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X+YYq3ax9sHIXMY9lO7ZAGtHvHSRyXxWCAjks0isMcqkhGgHpQ3PqqosKXvvO3q3V/5Zj6uql5VGTbB41/jVgN2edmY5XMqL+NI8sqhpr3sxqdsW5VxlRPnCf7mEz3laCx6fvTvVJjy+caBCAssBkcoRPW+u+MA9PFYrsokJif3kG4aclo9Cu/Nrs6MVlDT5JQnFWrLEyoEPiWjs6IKbDjAdhMuBOn3uH+RQ8Jte66nJ44s2pRkHS9REuScrRM3PQAcTB3AlcYYmuIiFMfk0HmUzeB6atx2DXlGYrSSinjNXMU+3zOdWAHKvzxSy4vmncI5JOOe7Eb+8g6JppP5R9J+UeNdZVSA0np0U7nk9KF9l5XYau04C2NpKmMP8G9H+PddIHqMfonQm4CBFLeoylgHIqnoto00ocgMJkXhJT3lL77WbpmimEy9oDJxFDIAi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:00:24.3249 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7451dd99-1f7f-441b-3c50-08df5c56dc63
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5916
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

When a packet error occurs, kfd_dqm_suspend_bad_queue_mes() calls
reset_queues_mes() but ignores its return value. If reset fails
(e.g., gpu_recovery=0 or MES reset not supported), the queue is
marked inactive in driver bookkeeping but never removed from MES
firmware, causing:

1. MQD freed while firmware still has queue scheduled
2. Next process gets queues mapped under VMID 0 (kernel space)
3. Page faults requiring reboot to recover

Fix by checking reset_queues_mes() return value and falling back to
remove_queue_mes() (with suspend_all/resume_all) only when reset is
not supported (-ENOTRECOVERABLE). This avoids redundant MES busy-wait
when reset was attempted but failed for other reasons.

Also guard the is_active clear and decrement_queue_count() call, since
set_queue_as_reset() on the successful reset path already clears
is_active and decrements the count - without this guard, the count
could underflow.

Fixes: a665d09b10af ("drm/amdkfd: Pass known bad queue info to reset")
Signed-off-by: Gang Ba <Gang.Ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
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
2.56.1

