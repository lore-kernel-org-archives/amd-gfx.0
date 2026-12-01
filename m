Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6222E606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NinF8+jI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1E2810E8B8;
	Tue,  1 Dec 2026 05:32:27 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011013.outbound.protection.outlook.com
 [40.93.194.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06DB810E1FA
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i9ifYaxRkoBMJCwk9r+rTN6xGWOrYfEfLbduURCw4DDGPZvPs+NCuWJvq+ZnEFe3nmeXNzFUgoTpFSlvAe3iQ5n4CpySLgWR+HBAwp6oiuop0Y+IKW/JpcU+gw/b6QOsz1zQVAXO/NLIf7tMCOCox/GNDQvDarzmCWFVZohtaaMVF9/UGmxlPaUjhXsPRa91jJCGZKXQQJVPfg2xG45NnMRx1QsIeAd4XPZTY3sgZv2oJLzz/LsOhON9R5McMNjmucHXDS8XzRNrsQvsWi7++oE9c9iDg2BKj4/cOCFe7nLaLlEcL09ojz3WkFsUcybbATbmUqoTSyPM5omiDF/uHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mfb+Nwd8kwkeD64CUqWi0Xfy+cYu/mJCJL/0s+Gomsk=;
 b=vrp0XcZ03xZS9X3qfMxjB+vfx73KdIi2/uHx/7pY7N1sNDYePA3aZmjVwtEgdaCPC19lMdRI4bOVVrv7zxxNBvcEIPGg0//HEWZ+E+0i6+mS133QBfnIYYb1urgVaLmgQdEBZSRK7BtmpckH0fz9GYwZmmWMxvwaRpvEpS2Yba1ReZS76oQWzTqOe0Ng7Fc3RknF1n2bGFfdqjKjDC7IKnlMK8ivQ65BQlGKTrDJnlLQatyNIh4WV5PCg3MAJaDvWqUhB4+AcWSE/SuTBM0F53jKVfnXOn/xzcuVk9oXPfEPjM0ikwsMPvX5yop4MueoU/wU7c3TkxfzMXab6prQNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mfb+Nwd8kwkeD64CUqWi0Xfy+cYu/mJCJL/0s+Gomsk=;
 b=NinF8+jIbWb3x9h8PetWcxkTDFGg38XPzD+tKcNcwnknzxPNm3H0Ln1xkHpJlZkvPWifVrr92grN5q24XAMsX7bXpW3TMZgx4GhAdIPy3o3RXOaVMarZcuZxMSNBDsUfAKHjFMHILvEo7QFHZdi+gwJG21HU9KU6eSliYgJuMHo=
Received: from PH8P221CA0047.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::26)
 by SJ5PPF0C60B25BF.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::98a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 05:32:15 +0000
Received: from SJ5PEPF000001ED.namprd05.prod.outlook.com
 (2603:10b6:510:346:cafe::3d) by PH8P221CA0047.outlook.office365.com
 (2603:10b6:510:346::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001ED.mail.protection.outlook.com (10.167.242.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:14 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:14 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:12 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 05/11] drm/amdgpu: Record GPU_RESET WAIT_EVENT notifications
Date: Tue, 1 Dec 2026 13:30:48 +0800
Message-ID: <20261201053159.2550315-6-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001ED:EE_|SJ5PPF0C60B25BF:EE_
X-MS-Office365-Filtering-Correlation-Id: c381a27c-711a-44d2-7aae-08df4f6c74da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|18002099003|22082099003|10067099003|56012099006|11063799006|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: FIoXWi/ssS2a12j+3XhgG+jtl3QFqaFtirQNCiSNpesvameYc7enL90Gj52U3XEWY3txuXgMPUy4Dv2KQvwxayxbVlOCRXGm9P7YMrfkmoReKZ96ADs3EFyWhLOeu0a+rnyWl9t/BztiXbzpKf7mMj1MIFxqlhSsTBBZNbnfiZCdpOEL7DmkA0viyNgMvt/MePeLwGUnJhifp3dgA4T7aCepEeGX6yX26Ccz0NJ4iKp/vQAf1st8xES316fRJsN5TXkeQ/ulZzuqgv0nzpaG/8/U3Tbq617FVx0daBUDXtFfRVWURTpW1/8NllCMU0ACW3kTm0FhCzswlrzh1ITQnH+esBYBNAmiZrhzPT9/7zGi/zA8HL4OZgnzcRQHl//iJPss2HUWvKj9bTRl8DpBMpSgoiXz0GOOohzT4Fn4ouPumn5BwBHZ7M6xJ3jptsuykg1Nd2hVqffwte03D/WL2+iy5NM3LJRhDaXYt5JiVehi3RjVjIhOcDn59/jO9oWW2EKIC7qNlYq934t1ORJTsPBSkLD2LlRXc5OBtKT3nkzC0kWQ7Q0rVJoKxYB+6WIyZkmQChmJSn+3i+LIW5vTpkyomKDlISdVYrjSb1Y5pVapLuafWPrw9kH96W5Hzk9rPx1hRafi9qs5B3YDce8MtrRy9pDCBiV314FSj1Cp8kr8cqWkzoEez9/sPwdBAqCZb6acMK5XAZdX4lwXn/m8xQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /L7nIwBAoCJcRIgnUD2gcuiVnWaZNAE3hwF3bsMThRvMP9lw4yhzNG4x1SWznL1p215m7nu+HJVB+jYOouc6/uR3yfPHQUgbRHIXNQJaEYF1mf8G34O/3G8kOwYE8TakbKiSChIin+EPYb8GijIRxdvM8edKBQK0R6LXYzNfmI+f8boAgOYyNi9ngRW3Ka7zvkaQAIfX/DxTkBBPMw3VbXmn3vS5alnPxU54gwQgI5BB5d1gq+NmWBPh1KB5Q+A25MwFY8e4kM2yxj4sd4WWP7l71xpkkhfEjVLUqfGQaS0vOQs8NIue43vGnOUUrFvgK4RVM6YzYP49JC8LiyZCSydw6/tc/1YQ0mbH/qBkIE880LWVSM5AwOtZLBro6h/PEfswulSLbIAi7Oebv4wUbY3GMTuD+Zz74rZoaBOH9h5BMLJv9VTuYihO0yeQJz3N
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:14.4732 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c381a27c-711a-44d2-7aae-08df4f6c74da
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001ED.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0C60B25BF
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

