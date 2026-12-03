Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91D4606A32C
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 17:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iQYi/ppV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57EB910E7B7;
	Thu,  3 Dec 2026 17:52:30 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012056.outbound.protection.outlook.com [52.101.43.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D47C410E7B7
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 17:52:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jncU2RUNH7i42PtRjxdh9XlRZHvthXBo0MJIUMgYaIjtVxw6koslUISCxRNlHRXSTRS6CrVvU8HkPcDUAS5JXxaCOqb7jHNj/AfnmfjjkVdzRdyfn0VoB69FvD2Ims4P9rps1k8/zwkkOnq7z3+OflSeP7HajnfZdye0j+toeE9R3sjQwZAAmJqNHfioM/ZxOpz/lktC625hAs+gW5yxnhgU/znP/gUDCe1/bce1b3rNdMJZQYcQPZF6JlDdf+nndywKQo+R31POMoLN9/2APiaynPJB6M7Gajpen0jV6dC/YVkmuH09P5/O2frOUOTKAQb5ueDcVKkhXcu5waH/NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ku3GGgv1jiBBy8BQh77crlPecxjd17bDrx5ujCSnMZA=;
 b=s7koSd0iAxHySR+RXW3abXkZj/96Q0Y0ky7wMMT5bjWXEkM1k4v0v7ERXBbhDtsu2Ftbu1SB4HSeRoV734QBqHCmr3jpD52IHQvibf9Y1Bfa98Xna0FYmGJ3vDsFefR8iU8KI1b4q5Cpm+q4NzDOsIsO+Ex7bt+bvDXtGoyCSIZM0Fic2k3jxhZoOaoRNuFlp7pZfZmkxJ7/hysVJm7RXGOP/DErn32Satb8O39WlbkKXR68lUyjsI8EAHWoO8zmrEXmu5emkSzE4qZeAVPXF1fJOFc14ZP0TtwFRAkIay5aXQCC3+yQ1XWHgv0jDeo+SCgtQp1tcii/XdxHecaKZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ku3GGgv1jiBBy8BQh77crlPecxjd17bDrx5ujCSnMZA=;
 b=iQYi/ppVIaRf927Ej9Raqbcszf2VSkPT3VCTPBdcydJ5LlVBMFm/gxGa5NIfofNqQDyahw7AYid/Bdn2rQUeToUJgMBre/hP40WlYVhe/b8lqkODChX6zNEzgCBvujCxbKFXOEJ/xf6SsFvxU/GBdTFPF1P6V6XeiUbSdM1XlVA=
Received: from BL8PEPF00000087.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6ce) by SADPR12MB034468.namprd12.prod.outlook.com
 (2603:10b6:802:102::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:52:19 +0000
Received: from BL2PEPF000352D7.namprd02.prod.outlook.com
 (2603:10b6:20f:fc04::1c7) by BL8PEPF00000087.outlook.office365.com
 (2603:10b6:20f:fc04::6ce) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:52:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352D7.mail.protection.outlook.com (10.167.254.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:52:18 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:52:12 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH 1/2] Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"
Date: Thu, 3 Dec 2026 12:51:59 -0500
Message-ID: <20261203175200.1774878-1-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D7:EE_|SADPR12MB034468:EE_
X-MS-Office365-Filtering-Correlation-Id: 37c92b44-112c-433f-7638-08df51662ca9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|56012099006|261022115727099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|10067099003|261009221227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: GFWt1kxtWy9gYTMVd1YPgRH61IH2dWeX75tTIO76M/OapFlzZSehfrrxtjVlHcEU5diQxk4vkN9EeG32gDdOumHiVn0i4Q79jIHPMkZjDkZcBuKwjF3LxPXH/FzZ3+t6FdTNFuQ+GZUxzql8s8EJz6QIiKUu+LJVduF2koNDA3NiKIP2d9M4hQMgr3VrFdVmllwtLLP5jJEtn5/1UF7BgCjgljLfQxwqqwzmt5ohTE32I0wbZbYYzpKq2ifuOD3ehaEwsFlOqaMdDfKcf5oqMLFleUe+wrTbHibV+LHa2mLfHUWpPGFhLJGkrHaAAnfcYxFPIUZcttyLD9UMvMgMzDCY69pqASmhoZD7qOLI/hZ/bNQLZmawuAua0u/WjkoirdenfFvgkGxvrNvwTXYhMl+a5KtnD+4UeG42d6Vo42NVBWPl9AQbNitQ/JVuLUNXvQbPqLmfV3ByLDAYu4/dxkf4RGlrP5T7U2S6suItvtnTbBVYOnWr/+DPONlSKCbzs02MGIh4OdqrZA3cBHK4p1hSOFlZzwZyJDz5Cx4mlJhI9LemCAslTvd/e0g6+QZyfOAltWUYmrMUEVejiSMgDwU8QS9uShreTyIiA1AdqtXhgpZUizStJFcpR8CPX17HQye6XbOqKLn5ofVhrJtDrH9eURfAhdvVCVXzl9hCEv7qLRHhQ1phUq3xtlFXll1SlH6ft6M9ijtlnlobIIaTWQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(56012099006)(261022115727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(10067099003)(261009221227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NX0TRthbJ+6mnWx6GHi9IjYeGxJHPk2SuTrNyUJJDhC1iqzhVnJECsX/sQb0HNuFk8d83ufG6QmHyYJXeETGpBct3BSvfSx5DCAq2jtkmo7XTcy95KpskVtYCqlXfcMoWn6lrCkwmlNhKjQ2+JuqtM0Oc/oqrfGM8B7qwYi+FYNkiKvm8FiB+5+rmWzrv7GWDtd2fwx8AZBWVdhXbUw4sA/0xq91xzSGdNcUHuKQtJwXk10INxMpimLawR+R+TSjYYsUiMtucnQBZOTeyhoPb6eWiD3yETZrbugtukHTsvl5sssXYUw8qxhpFXJIzHpurTqR2pY+H8ysxlCJfqFoRzb9ch0E/0v5GBsHrO/kJHLFMn8A4rGhD9TlrmpWY7Vk4KA8d7n62eBI4ucEwkcoZ8YKqzHOFv0db3cQRiLf5o1fDRYTwZqytbxd4DmBHZWo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:52:18.7280 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37c92b44-112c-433f-7638-08df51662ca9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D7.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR12MB034468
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

Commit 726d9fa92d8b ("drm/amdgpu: get rid of amdgpu_drm_ioctl") is
broken as it forgot to account for non amdgpu IOCTLs that required the
GPU to be active. Without the wrapper, these IOCTLs can no longer resume
the device, so they can run while the GPU is suspended.

Revert commit 726d9fa92d8b ("drm/amdgpu: get rid of amdgpu_drm_ioctl")
to allow the GPU to resume on all IOCTLs.

Fixes: 726d9fa92d8b ("drm/amdgpu: get rid of amdgpu_drm_ioctl")
Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/Makefile       |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   | 23 +++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h   |  6 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c | 45 +++++++++++++++++++++++
 4 files changed, 73 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c

diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
index 6a5ce2b89378..c1ef2e0af033 100644
--- a/drivers/gpu/drm/amd/amdgpu/Makefile
+++ b/drivers/gpu/drm/amd/amdgpu/Makefile
@@ -340,6 +340,7 @@ include $(FULL_AMD_PATH)/acp/Makefile
 amdgpu-y += $(AMD_ACP_FILES)
 endif
 
+amdgpu-$(CONFIG_COMPAT) += amdgpu_ioc32.o
 amdgpu-$(CONFIG_VGA_SWITCHEROO) += amdgpu_atpx_handler.o
 amdgpu-$(CONFIG_ACPI) += amdgpu_acpi.o
 amdgpu-$(CONFIG_HMM_MIRROR) += amdgpu_hmm.o
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 11fcf068b0a7..57bbb057108f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3019,6 +3019,25 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 	return drm_release(inode, filp);
 }
 
+long amdgpu_drm_ioctl(struct file *filp,
+		      unsigned int cmd, unsigned long arg)
+{
+	struct drm_file *file_priv = filp->private_data;
+	struct drm_device *dev;
+	long ret;
+
+	dev = file_priv->minor->dev;
+	ret = pm_runtime_get_sync(dev->dev);
+	if (ret < 0)
+		goto out;
+
+	ret = drm_ioctl(filp, cmd, arg);
+
+out:
+	pm_runtime_put_autosuspend(dev->dev);
+	return ret;
+}
+
 static const struct dev_pm_ops amdgpu_pm_ops = {
 	.prepare = pm_sleep_ptr(amdgpu_pmops_prepare),
 	.complete = pm_sleep_ptr(amdgpu_pmops_complete),
@@ -3051,12 +3070,12 @@ static const struct file_operations amdgpu_driver_kms_fops = {
 	.open = drm_open,
 	.flush = amdgpu_flush,
 	.release = amdgpu_drm_release,
-	.unlocked_ioctl = drm_ioctl,
+	.unlocked_ioctl = amdgpu_drm_ioctl,
 	.mmap = drm_gem_mmap,
 	.poll = drm_poll,
 	.read = drm_read,
 #ifdef CONFIG_COMPAT
-	.compat_ioctl = drm_compat_ioctl,
+	.compat_ioctl = amdgpu_kms_compat_ioctl,
 #endif
 #ifdef CONFIG_PROC_FS
 	.show_fdinfo = drm_show_fdinfo,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
index 6b06c0956e48..2d86cc6f7f4d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
@@ -43,4 +43,10 @@
 
 extern const struct drm_driver amdgpu_partition_driver;
 
+long amdgpu_drm_ioctl(struct file *filp,
+		      unsigned int cmd, unsigned long arg);
+
+long amdgpu_kms_compat_ioctl(struct file *filp,
+			     unsigned int cmd, unsigned long arg);
+
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
new file mode 100644
index 000000000000..a1cbd7c3deb2
--- /dev/null
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
@@ -0,0 +1,45 @@
+/*
+ * \file amdgpu_ioc32.c
+ *
+ * 32-bit ioctl compatibility routines for the AMDGPU DRM.
+ *
+ * \author Paul Mackerras <paulus@samba.org>
+ *
+ * Copyright (C) Paul Mackerras 2005
+ * All Rights Reserved.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice (including the next
+ * paragraph) shall be included in all copies or substantial portions of the
+ * Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE AUTHOR BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
+ * WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+ * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS
+ * IN THE SOFTWARE.
+ */
+#include <linux/compat.h>
+
+#include <drm/amdgpu_drm.h>
+#include <drm/drm_ioctl.h>
+
+#include "amdgpu_drv.h"
+
+long amdgpu_kms_compat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
+{
+	unsigned int nr = DRM_IOCTL_NR(cmd);
+
+	if (nr < DRM_COMMAND_BASE)
+		return drm_compat_ioctl(filp, cmd, arg);
+
+	return amdgpu_drm_ioctl(filp, cmd, arg);
+}
-- 
2.56.0

