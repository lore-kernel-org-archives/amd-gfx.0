Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A17E606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vvZxG6x7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29BD510E9BB;
	Wed, 16 Dec 2026 16:27:01 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011060.outbound.protection.outlook.com [52.101.57.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB62E10EDE2
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:26:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hSbFvWTwCCXA+QX2A8bY1P5Gs0M1l3124FhSI5/LF9WhX+ck0yAh4jCBqmZsKoYvYtH74ok+NMht/1ArhpaGh+BpaUzxKeGtUJ5flibl3jdKh0zbYCseQV6pE3HULJUFU7VyMFaOBry3iDKHyHR0FEBEVipNyNXacgJWkZupMP+CEiNDULKJ4BTBzSeS1aFdboR9oH8SYE7awjXUSPSbfd5KZo68LQRdng8MhPHzbv79+u2VmCF1m+zKakloCt4ONHOYlKhDQAM4Bv38o9qR4JRRHIOSjmnIJr9jalLppE4n5DO2ahF+L00pKvFcOG0T0rPDPCY+kZbfJfx8t7Ej8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NPGSRvlra+gwhP4qdZ9iQC7bZJUbpIGqgyIumxQcTEs=;
 b=gHzppsYJMj02s7tt5dayuoLuovsV/6bRf6fLbcSIXNKZeQCVyIEg3gE35ojqFJOefwV4lT8sBkd/gVxLLVLOdoYIOQUsVQW8DyrIm9ZL1QXiFPtsoWfcBOyKoCLwc3w40tAH/v9mR4VqvzBBtDFvuXXSiyQrWHgP4VGzEuzzOsriDFWMF2wm1Yin83YbYbJE2LQbDkG7sfKCBNTSjbnVs3o6fvy4T1gDd2gI6hzuUcXqv5AMD+EDxeZ6Kyg2RRE6Spz7wu+x74yfO+KzD6SxZrHP4FNrK3lLKbXUd7cOmsi3Fz8H3FkdbJaVz9AVoYyc2CTcotP+V35Phguk9O628Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NPGSRvlra+gwhP4qdZ9iQC7bZJUbpIGqgyIumxQcTEs=;
 b=vvZxG6x72z7ns0j1PHibeFZk13IWxJdiYMOOrZcG4Xzs4cUj07hIZtckOxEPKdp+BxhBMkk58RbJERnn3ncO55gNXFAWjugbplW/GalALzG7ij5/II4UZdvoJY26pLFKNKmoRlUDcIMj+Uc/128pShMvz59uAaS5boKF0wE/7KU=
Received: from CH5P223CA0010.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::11)
 by DM4PR12MB6110.namprd12.prod.outlook.com (2603:10b6:8:ad::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Wed, 16 Dec 2026 16:26:48 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:610:1f3:cafe::b) by CH5P223CA0010.outlook.office365.com
 (2603:10b6:610:1f3::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 16:26:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:26:48 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 10:26:46 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, Gang Ba
 <Gang.Ba@amd.com>
Subject: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when reset
 fails
Date: Wed, 16 Dec 2026 11:26:41 -0500
Message-ID: <20261216162641.306170-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|DM4PR12MB6110:EE_
X-MS-Office365-Filtering-Correlation-Id: e282efaf-318e-4950-5b35-08df5b916232
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|56012099006|11063799006|18002099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: n7JP1J3ZeziwgBX1UaF+RzlOHet1d8aZtUuDBP9eC4tWj+1EOln3whsESrFtgRAHFx6oGcbUa9ZoOcvxGJjuEaKoD+XmFArxlEWNf+OhlO+qpnHaVIAZuRLlfflKSln8jGciHydC39E/UXSRvMZHoWF62Mcd+a4hZYYOaM0Wss/CWgVnOOt7RjDilGanLDFJupBqqzTJg+vFG/2CYs5dTZnNH1sn9TbHLFAocckbwvxeXFZzObGglt/CA/mzE+odTW2S5VGei4WKzIrM7Gag3l5zx9bcH95lhOMJve96qAaG6jFoVNtPRLp4qnctxV6v+/2rTpwQdLh1bUq9tDJpKGkeN4fvfP18BpR8N5Utrbj5mPgGQA4GshmfV3ckQUMxdOpH8na1JUaYA8L5KXyOljHqonfqLlrYDzr+CXtMT9HAcAEwDy8EKPaBJ1ZlCQF05U5fPW1zjm6wekZSLF6bPtFY/T8hudyI2LQ5giMYEUJ5PBcXRjk2L0cS+D4UFA2uxdTSJXFPcqtnJP7ITJMMrbc6TQbAPz7CRyUnOK1ZPaegxuYgSJXRWNdNY5ScqpON0K/cb9L5BNs0cbywVhtenRaVA8obK/1adhtdMyIIadhHbkLIL6K2UaW0CJfr+y88yF+Wtu7BuFVpyT6090t5D1FChPiqwpxOcXrKQS0k18mVfYUbcNgyieVbuZM07gCnP5JbCrI1CuUtmHlAhb4xCw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: izw7Fdn5gIfsOf9lDVmxGbCG2D6dy3UvVAEKKApk7KaK8ZKxFaZb8IQBg0U2FWa1ljuLSukteinrJxqFFjOUn5Rlu0YMXoKrcG7HK1L0MwjtXzX/fGZDRYKcFFy+WBk9A/KT1J31LksvZqsT8PFmggdwvllpa2z1K6O819yvxTvgDoduBnOsw9b5Su5+SQhj7wGX9BRn/KwA8UNtJro+1IejN6yfk7why/o+0QVDcw1bwlpca4p8PDSPVx7XmKzDXaPNnrMiSP3oI/krlTMNfokZjic9ehVKaKI6pdn1tmVYT1U8asyfBiz4GmVnCkBs4DJDc/B8ZwUDTkDpFZvkcFpirk+zFVBLWr9S5zOYc0qxJV/t2tv2V9t9JUFbLTBU2Gvhqx3nVhg/4N2qSYsdgpr29Kuj26mEuxEOZR1/9bcjQbTN9uXAAsF20JzJY8Py
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:26:48.5310 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e282efaf-318e-4950-5b35-08df5b916232
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6110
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

When a packet error occurs, kfd_dqm_suspend_bad_queue_mes() calls
reset_queues_mes() but ignores its return value. If reset fails
(e.g., gpu_recovery=0 or MES reset not supported), the queue is
marked inactive in driver bookkeeping but never removed from MES
firmware, causing:

1. MQD freed while firmware still has queue scheduled
2. Next process gets queues mapped under VMID 0 (kernel space)
3. Page faults requiring reboot to recover

Fix by checking reset_queues_mes() return value and falling back to
remove_queue_mes_on_reset_option() when reset fails. Only mark the
queue inactive after successful removal from firmware.

Signed-off-by: Gang Ba <Gang.Ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
---
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index b1c1a806deac..6458b19cd2a8 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -3856,12 +3856,17 @@ int kfd_dqm_suspend_bad_queue_mes(struct kfd_node *knode, u32 pasid, u32 doorbel
 					convert_to_amdgpu_ring_type(q->properties.type);
 				queue_input.xcc_id = ffs(dqm->dev->xcc_mask) - 1;
 
-				if (reset_queues_mes(dqm, pdd, &queue_input, NULL))
-					dev_dbg(knode->adev->dev,
-					"Fail to remove bad queue. doorbell_id 0x%x\n", q->doorbell_id);
+				ret = reset_queues_mes(dqm, pdd, &queue_input, NULL);
+				if (ret)
+					ret = remove_queue_mes_on_reset_option(dqm, q,
+							qpd, true, false);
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

