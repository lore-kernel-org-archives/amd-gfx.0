Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E4D606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UeztypAG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1013710E391;
	Mon, 30 Nov 2026 08:30:49 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010012.outbound.protection.outlook.com
 [40.93.198.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A31310E8EE
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XGCa0+7qhTMo2wWJKBhOSnfm9hsNjtgtw2yO+qEp6OpfdVC1/8/fGfFLFozsO+aSGhr6iVVP0ErxdxHZmzHn2LJ4Dp2coLfa4/VR5LXeoVXPsZ1emCJISfMx3XAWJcwGUpJpXuvBNxPIDJ6MxpFsBWrBqxF7L1zNoFXzeQedVpf7mJ5QPlTzgWV8kgnYDM7L8R6cEDal/Ul5onRcBMTf6BKEGJRaWdwcqgm0PrjskCrvDeBOxpZsxwWt1HyN4vuayYQEHiyte6GW+hx+GcjT80pBCPdTxMCCeYBBDhWhEJcK6ZcvoySw2P5F7ejzbdPhPMpTUlHD0czdgy1lc4jLEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cnXlysBNr9nxNeD8oFOyY2QxeXdxNUi1mvz9L9aN20Y=;
 b=g6UnWJXq1dyW+770C/JX928Dm9hFG+E9hQKxK1lbavrMaM13jnwzvgRmcg8AnmFW3EbKk+gr4u+H0EfLo2nSE7HAL4PqHIE8p1UmTgD6EIG954zhTZMfSA6+QcP2THzdUJtiWSD5iEK15AZHCNsSvehDuPFH5XzcVU9/IK+tJJ1OYi6KleA6lv81OgxQnBFdgK4kx7G3dPjOCNBCpaGpAJqdqlJrTwuprb+Y+r0/eY0jS9VjXVKM4+Nwygeg8OwFvedNm9vmuQjX83nCxiGlaATLysuTQlVyc5IyCFz1PX1bkS3T6rQDv6CpGr3Ea4XVY8WdwM2wjb/ItAdqy7fnPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cnXlysBNr9nxNeD8oFOyY2QxeXdxNUi1mvz9L9aN20Y=;
 b=UeztypAG8EVlTktKNFDclhyLjva+4AFhRbR1xwCBOuJ5NNchNmCdvDwLb3+swY2oJwWcUS839E7+vVOd+Daby9/u2SRC3Cg2vQtlRJIJpDG/aK+PYlD8mriF/LF76xCiFLhFGMiB2Rx1C+u8tUPL24It1un4BeeA4dhWOhJSQ1U=
Received: from BY3PR05CA0036.namprd05.prod.outlook.com (2603:10b6:a03:39b::11)
 by IA0PR12MB7773.namprd12.prod.outlook.com (2603:10b6:208:431::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 08:30:38 +0000
Received: from SJ1PEPF000037AD.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::11) by BY3PR05CA0036.outlook.office365.com
 (2603:10b6:a03:39b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 08:30:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037AD.mail.protection.outlook.com (10.167.244.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:38 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:36 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 05/11] drm/amdgpu: Record GPU_RESET WAIT_EVENT notifications
Date: Mon, 30 Nov 2026 14:00:05 +0530
Message-ID: <20261130083011.1744608-6-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AD:EE_|IA0PR12MB7773:EE_
X-MS-Office365-Filtering-Correlation-Id: 31bfd75d-4d98-4f15-cff9-08df4ebc3665
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|18002099003|22082099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: E7PsQ/yA77R+LCneUnr8xid4CCWbAOlXOJx8gStQ9rK1eDLugHdTBZmw3XY5kxx+x/4HARh4/jGmW358Z2GeFxdnznOtLEnNLhIUKtypJToyQcxTLjt028v4MVfhXpnQtxbXlcxLGdVVILDnS7zHu8Xy4iHRoZfkV5tGvHVNEk/CIx32f1RQU0qN2MRG2e0ve1RdNMH7UUGrBW3fGJh8iArajGVKUnFouumhAz6ZJhHecrYb1ddET84gf3z+fNxR8TMNs2mPcgPp5GXCJEdjp3tNgHipMEEKPUUMRf0fkZTeO+qsjldzaF+7HUKHQqKj9vtjxx1wZP1PGe7iA8PZbYZMO1Esdf5+4h+kVODMheD68xzvtmBL12/eJaGFvOVyKpn6zOtUzBAgD0qykdgVnt2/5q7x9VFWlL+WNH5NjAoaLFWI7zjAMbtmQ7nNepE8FjoZFHwo8X42fCJo3B29tR3uZBJSeC//v3QceX5IFiiMoWmqkMS7PVavix7djLuJRP2CfMlLo2Ut2lPoAked5gfHsv2ZgC/lhIfweX/qktshHINzjayqz2kGg1c3SaKuSJvNnnUEz2Q2Mco5GwAZhi2ML9vgS6p2FtezsPgm1uSJkm+dbNNRjvbGIlwaHC1btOxw0XJrTE9pGRHa0EcPAJRHUBIr8HSBYfHJYLb5JG2EHImZ1L24KpWlh/9lRtkL+HFAIQirkdI86CTQfH+69g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QgwAsRhuBChWFzarbjG9t9HaCO/CJwsHJlRCBB3aHHVKgCmPOxaVylJ9cb0ISsqmCMKDI4lg4Q6o9SueXtioJG1GPhPlv6bz9nOjuP0xQXL74rjxmLmreQLF9HyZO65cGd6N48aF1IwKEU4mn1L4XgteqcwpdhqfJiOsZj4qD14WDgPf6X9pueisM3VmrWrNKU4dKLSey5ykQpdgop5PFNP37a/fnyLoCGw7Fo5Jm2fjNSEOx94quCoiaFfB8Fh1sJExEorvIzJEzqq4P1Llp84D4ySEfTQSiy3AiF8cXcApFLjxT48Kr1cdJZDQOeZoOrMG39QdCavXygBVLC1GN3NF8comCuIDWYjNBpKeVui8jSgMYfE3fL1+hszOEbu8lVafd8cLGiIqpesPprz9mRjZAJ9Q/6Fo/sqVpuQoST/phQ0lW+3yleg/MhaKi0AD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:38.2094 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31bfd75d-4d98-4f15-cff9-08df4ebc3665
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7773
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
2.34.1

