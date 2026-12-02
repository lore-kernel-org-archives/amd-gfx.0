Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D331606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CE1fhr2t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B857611203F;
	Wed,  2 Dec 2026 09:50:49 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013028.outbound.protection.outlook.com
 [40.93.201.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84CF410E44F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PfhgtlWd3+PXgRxJZL5e6BEoa1qxghx5HkLmPFGhf+Oyl7A5JEOwnl4pdxSpGR5zW9lYwFxFpPq329wgANcaCOGG20rQJS9BDEZclNyILIzWxWvfBQXveoSSMwSKqEnaopWY6Pa1ceRk6WgJaom7fBilSpnp/BmYAw7GAFwumubrT7J7eEcIMgwm59xPK5mWkpZGI93A7BvrtELRqCUPFCI+XGLkIbdx0fMsOa1DILB3FwUBN2sUK5m20/L0IF1hEKZw1ldCyM1cecxr8Xapge1so3deuXua24DNaLBgIILZmhWa5HNPpAWQ96aG4tszOxWfc/jfSwOn8j3PaAxpCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mfb+Nwd8kwkeD64CUqWi0Xfy+cYu/mJCJL/0s+Gomsk=;
 b=puBHe2HiwFBtl+Y3HCtKsD4BMhMB1k86okWnprSRC/FznDxCGSAG7OUjS4WEX3bT6ZbYouqfGhEpYVdMVhwHZldpNBAZ1DHA6UGlmzgqd/1dR8McKLSj4Hpf96jwRYQST2eJlNBUdX5sRqh4B9swaoZ9QqSDvyUpv34Alz98L0PkgaRCRMsNLuZvCgXbzbtwf1PNvTdp2LQhAQitBE+/s/mW+q8gL2CzeR89ceE/52jnv3mVIaERIiF/6eA4BT9Q1hKPryx0HCN5AucCPqKVs8QDRtFF8CX5hJJ8e9MPNAghdbyb/0TdjehXKURMTWuRm4NjJyXG2kOGIKQHjX09Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mfb+Nwd8kwkeD64CUqWi0Xfy+cYu/mJCJL/0s+Gomsk=;
 b=CE1fhr2tPohXk8Ia/srxq796yGiMOkAW5TaiRbUvCGk4XJxxLNFvqxCbxINndwa/fTaG8zvoKIluOvxqO01V+27FSEZX6U8BNrNEHUTHS/z5K/fFY7dj7HJk2R2hTMLpJXLjBhFhTRp1ZHTpSHo/a03V7+R0uy13ZcXKZUH4i0A=
Received: from PH8PR02CA0043.namprd02.prod.outlook.com (2603:10b6:510:2da::12)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6dc) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:50:34 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:2da:cafe::7c) by PH8PR02CA0043.outlook.office365.com
 (2603:10b6:510:2da::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:50:33 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:33 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:32 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 05/14] drm/amdgpu: Record GPU_RESET WAIT_EVENT notifications
Date: Wed, 2 Dec 2026 17:48:53 +0800
Message-ID: <20261202095013.4175988-6-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|BN7PPF9E4583E15:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ccf0b9d-c2ac-4627-c49a-08df5059b58d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|261021123027099003|10067099003|261028144727099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: orDrDkDwRX0RczIkdOnh3F6QSnw4F/+TVm/DdrqhnO0hyiQc2cGN8SXSMpQuAmuGFxEAn/Vc6rsfMIYZOyVyeYtzN+zYKFNjkjeSjz5K8Evn7aX9jacAr1ydLsyuL96dNPNd6FD+yvc5jUmLiM8xC9yZBnlcgJ9imJtH3Qwb4OuGLE2471PSo6ksJv5gYxUJIkM8F5AMP60RNAn2NTw/1BDD3lIE4cx6In8W12EXyGFR2GIL26Cu8FY9/Y/4hFx4r5FV9VE4ROse7HCqgZcsBj2ZwPzIGbEsbUb39OaJlkVG8GlAtXcnWZD+QsR86+343wOm0s1dSR5GOqAiB9J0eaaOm94JvVeb0Y51TH/2M11Jr1mZdwsvBtWv2twesS8eyf1RUgHpsb75DBoIYES5Ag5vFaCkipYTGN4vBa17AraADUnUd5Bk5flsjP1YXjrP9VCeIWqXO93k5TwH02MCHt7xugjMAjnZrB1KRvMyarpOYWQNpGlKnE5m7iiVlJxXTSqO9un/4Faw78yAOFJJnB7kmg5hkUX6ndJ3EaO6TUhJ593pX0s76Pa9fk7KYCF04OA7DivMTXs1wKy67g/eVGj3H3tfCNj1fyRseCfIu4cAtU6k3OuM0q0sycTEoeVLFHdTkU2uFpuVnTrW6PF1aXYEwpRyeN+piIx9HKfstVczDE8dW8NQ3Cr/38iBVHYXX86rPhtotAgVF3bAzY0XCA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eqc8Jts0h7ny8mf3Piox4Mx45qIhJ7WXvIZP1RMq7ZOAzEqJtSkG5Lg0OjnqvaC1eOcNekdMBxbKkh8U6oiPuVIiXOojYhBn4HrglHINhaZsY7ynQBYQYZStowj0L7HddCh02+WCzC/uVwdYMT2Ofw5a47R3H5y1koVISv3+qzYmNacEzKgrU6FDPzjrLTdINwcYwb+rAot8x3EJBUUYu1IwZUFvmiW7A3RKFwqEyzoJqCaYBb49GGgnC0PxFBgBjRozM85NJ7LMoYveZ+Ia4wjGKxOn59HgisWVRVU4kXIykiME+MYPKljuyL3+5uPgJh+ItXjPLhYOMrykucGwVg8FdR55J5cdEiB8D6F+8MPPI40iRCUF7E/dQUwyTds+UFVWbFpD+ZnWFbcMVZ9CO8RsZ9xL6Ip4AhIklrngAD4mf2HF15AMZtjXrZkNCEAV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:33.6843 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ccf0b9d-c2ac-4627-c49a-08df5059b58d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

GPU_RESET currently signals EVENTFD subscribers without adding a
corresponding WAIT_EVENT record.

Record a device-scoped event for each open DRM file before signalling
its EVENTFD subscriptions. Use a NULL queue and retain the existing
reset notification points and file-list locking.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 6a4089b43dfe..8ec3db980812 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -48,6 +48,7 @@
 #include <linux/vga_switcheroo.h>
 #include <linux/efi.h>
 #include "amdgpu.h"
+#include "amdgpu_wait_event.h"
 #include "amdgpu_trace.h"
 #include "amdgpu_i2c.h"
 #include "atom.h"
@@ -5667,11 +5668,10 @@ static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 }
 
 /*
- * Signal GPU_RESET EVENTFD subscriptions for all open DRM files.
+ * Record GPU_RESET for all open DRM files and signal EVENTFD subscribers.
  *
- * GPU reset is a device-wide event rather than being associated with a
- * specific user queue. Notify every process that subscribed to the
- * GPU_RESET event on this device.
+ * GPU reset is device-wide, so the WAIT_EVENT record has no queue
+ * association. Record the event before notifying subscribers.
  */
 static void amdgpu_device_eventfd_signal_gpu_reset(struct amdgpu_device *adev)
 {
@@ -5683,10 +5683,14 @@ static void amdgpu_device_eventfd_signal_gpu_reset(struct amdgpu_device *adev)
 	list_for_each_entry(file, &ddev->filelist, lhead) {
 		struct amdgpu_fpriv *fpriv = file->driver_priv;
 
-		if (fpriv)
+		if (fpriv) {
+			amdgpu_wait_event_add(&fpriv->wait_event_mgr,
+					      DRM_AMDGPU_EVENT_TYPE_GPU_RESET,
+					      NULL);
 			amdgpu_eventfd_signal(&fpriv->eventfd_mgr,
 					      DRM_AMDGPU_EVENT_TYPE_GPU_RESET,
 					      NULL);
+		}
 	}
 
 	mutex_unlock(&ddev->filelist_mutex);
-- 
2.50.1

