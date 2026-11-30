Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3D8606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uw6xl6IX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6927D10F468;
	Mon, 30 Nov 2026 20:41:51 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011069.outbound.protection.outlook.com
 [40.93.194.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C6B210F464
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:41:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ohT6BmGZRy9PvYWuxYOkn0J0HLuturkINrtEdGCGrJf8f8zumT87vQ9lgFmYf+Skfy62MPVbcnYMr/CFl/eQt8APSCQ1mKxtXuSusQ0l5oeKf4Ij/x2j0dm+bpzKiEMvrGV51x8f9OR05ewlviFmUJcqZmcWBhUfdCzVh+HtpQsQZhHKLdSxmEVj7z1Wjg6H6KvP3XB2/1+eY0Rbvm3XI3CjnsJ90gkQGpCgknkcq447xSmKwr8SrG1zEb5UraRNpPClQK89pZXTALAaFv2FUagKvHIJRV+fs1RJiJnPcxtkStgMgbOJO7m0B4bSg7eI4LWui+un58mKEsTKcDvJHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZHNQPxemChaOHhvmorjKDsGWp0ajQ6ibaF+cI3H+Z0s=;
 b=ew2+Va1hco5fg1dd8CDLUD5MBbtmWIUGmI1d9o7xSFAMqAYs6kiQ3x0igKb7CtKF8yLx4jfc7uIys74ZnfIMC6aDI6IVO4o45Ru8Fwr5BnVJw4i3I8hWoDAkARwXgHRmzUGOA+D6NMa4MfHthScffDjUs0ublPIsz+x3ftVF3J5IBvEq0GBmnbndkdLIebqH7ifcNDIbX0UaHPWmDoWm5FWyHkDg/SJpSqx38TSDw1E90+ZBI+7l+DzNWltCFiUlgXKs3gzVIOIUjzWQhaTwflivFK4SnhLXwLr+HodWHOlVut0GhddcI1D6dTsWWRF7Wab+1afh0BOFPtE6dpWDsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZHNQPxemChaOHhvmorjKDsGWp0ajQ6ibaF+cI3H+Z0s=;
 b=Uw6xl6IXNCgwrZaHqIphbZA0XGEOj+EZ6M5yX536hcoKDboKmW/ydXhX6L30eTnE/DFbM56WtOsoj+BduJKYBKWLK1iKGZoxDygHV7c+MLOQVh+eEdoe53vvI+CYG/lB0TYq6Y1B/a30MKRXM6uATUqC+sKUj3pb2+F0GEcOqR4=
Received: from BN9PR03CA0841.namprd03.prod.outlook.com (2603:10b6:408:13d::6)
 by MN2PR12MB4376.namprd12.prod.outlook.com (2603:10b6:208:26c::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:41:40 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:13d:cafe::88) by BN9PR03CA0841.outlook.office365.com
 (2603:10b6:408:13d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 20:41:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 20:41:39 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:41:38 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v4 1/3] drm/amdgpu: implement IOCTL specific skip resume list
Date: Mon, 30 Nov 2026 15:41:25 -0500
Message-ID: <20261130204127.95599-2-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130204127.95599-1-shahyan.soltani@amd.com>
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|MN2PR12MB4376:EE_
X-MS-Office365-Filtering-Correlation-Id: c7c5bfd6-d79c-4b15-7f70-08df4f2255ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|261026140227099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 8C3EN09vfx8PfAfHsJQbGgmu84n6J61E7C8Boh8thSIQy674VamHWeveEp4e1rJsxO5Hi6us2sZjFX2hUG8wHpr+WueVHZyIse2puqDiJG6KozD3vwbeo68hLWOpNby6MuuFjBioFDngdQs2ClDHt6Quv+ZAQ2UpgWgtAROi/cxY0O4tdaTDRMs5Pp8ELFT832oVWn9x40WDkw3l81fc/Q+yU9iOjU4LZPpP5tqpCV3bze+g5wyetYPi7qupVM49tl3IYsSRXO+nxt+qaioeSZq556JOY6YmKw7zn1UiRpRZkybqET1Y9F6kdRYlclPyLvJRGH0poZmC5OR2hCdLpOk6+PruQ6m4NVDHSc4JlNWYpTtT7WnP+z66DIp2UCPW3+RfkULM6EEl1h17/AlKx3Q+YKLmHnzKvHCANGySQ2oQsnQyvlVVY9ZlMvFtVwXMAQZA5Ci6cYP+r5FhIgLLA/c7FNqd/iHUKawUJvMefkOVI0qNHY+2ENtqisaujmSWjZe+t48mbKMYuFI4pj9kYJ9+Nj0nNFFLQOubBGGtiX+rWmJTIvOj4uvq03pC8qRCoENYioElrUHYwzWUlUu3uYTFE35ifuh+RnWWR0dbB4/rjXn7pzLe+dH8IykzrxbOlSSIK5Qd2iVHy9wVfgl+Z6Q0z80DNtCVwk2zK7U8aPKl01ehXj+UnmGk05wUmzmb9lhklMgoRRJDql6PtAj0LQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261026140227099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HOfn27YesivAgFVAttqPLKtFnw/h1rZZcvjOJJZ+oBg+1FZVWMJZHEqVT9/qerzjedmHOz5KI0lfEvjUb15z+ikvfTf/F+sgbl6Q8ADmEUEfo3w6Tlb6PWsGPOIwGFIJlEIhhUfzm87EFyHvsRJn5uH4WbANr4X72kPcaMn/bTPTqhilJjJRwhEEeUANe60/h7mMZOBmE+QXPUfRMUdI/V9n5bWOi++mlGM44ZMjnAiVC+SArRSexx+8XPNmpFJPZNzTpt1NR+Fw7bXBC6+S6dQs21umc7gPGvK561UE8xxmzWWMt2T34wNFOMV2y/N8q+ecL0UMxegyz9pVp4GnD0j27Nj7VYtrKPLr7QgjIOKJc996kM7zCLiekO42xyyeP0a+bODSFdDKiYWHEi1vtMMyseXyNZTOD+dC6Nodo+Iqb/uFt89zXv1Jyz5wVSZr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:41:39.8505 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7c5bfd6-d79c-4b15-7f70-08df4f2255ec
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4376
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

Commit a66aee8f3057 ("drm/amdgpu: get rid of amdgpu_drm_ioctl") removed
the amdgpu IOCTL wrapper in favor of DRM upstream's IOCTL handler.
Removing the wrapper allowed an amdgpu device to resume from BACO/BOCO
mode only when required, however, it failed to account for DRM core
IOCTL's which require the device to be active.

Add back the amdgpu_ioctl wrappers for both 64bit and 32bit systems but
conditionally resume the GPU only if the IOCTL is not specified in the
newly introduced amdgpu_ioctls_skip_resume[] list.

Fixes: a66aee8f3057 ("drm/amdgpu: get rid of amdgpu_drm_ioctl")
Suggested-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 102 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h |   4 +
 2 files changed, 104 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d2db20c172c6..5cfc857906fc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3009,6 +3009,104 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 	return drm_release(inode, filp);
 }
 
+/**
+ * amdgpu_ioctls_skip_resume[] - List of IOCTLs that do not require hardware access.
+ *
+ * This list needs to be maintained against the most recent DRM IOCTLs.
+ *
+ * If an IOCTL is specified within this list, a runtime reference will not be
+ * held for the IOCTL, preventing the GPU from being resumed upon entry.
+ *
+ * TODO: Add the remaining DRM IOCTLs which don't require hardware access.
+ */
+static const bool amdgpu_ioctls_skip_resume[] = {
+	/* DRM IOCTLs */
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_VERSION),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_GET_CLIENT),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPROPERTY),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETRESOURCES),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_LIST_LESSEES),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPLANE),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_OBJ_GETPROPERTIES),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPROPBLOB),
+	/* AMDGPU IOCTLs */
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_CREATE),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_CTX),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_VM),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_SCHED),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_BO_LIST),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_FENCE_TO_HANDLE),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_MMAP),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_WAIT_IDLE),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_CS),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_INFO),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_WAIT_CS),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_WAIT_FENCES),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_METADATA),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_VA),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_OP),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_USERPTR),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ_SIGNAL),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ_WAIT),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_PROC_OPTIONS),
+	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_UALINK_HANDLE),
+};
+
+long amdgpu_drm_ioctl(struct file *filp,
+		      unsigned int cmd, unsigned long arg)
+{
+	struct drm_file *file_priv = filp->private_data;
+	struct drm_device *dev;
+	unsigned int nr = DRM_IOCTL_NR(cmd);
+	bool pm_ref = nr >= ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
+		      true : !amdgpu_ioctls_skip_resume[nr];
+	long ret;
+
+	if (pm_ref) {
+		dev = file_priv->minor->dev;
+		ret = pm_runtime_resume_and_get(dev->dev);
+		if (ret < 0)
+			goto out;
+	}
+
+	ret = drm_ioctl(filp, cmd, arg);
+
+	if (pm_ref)
+		pm_runtime_put_autosuspend(dev->dev);
+out:
+	return ret;
+}
+
+#ifdef CONFIG_COMPAT
+static long amdgpu_kms_compat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
+{
+	struct drm_file *file_priv = filp->private_data;
+	struct drm_device *dev;
+	unsigned int nr = DRM_IOCTL_NR(cmd);
+	bool pm_ref = nr >= ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
+		      true : !amdgpu_ioctls_skip_resume[nr];
+	long ret;
+
+	if (nr < DRM_COMMAND_BASE) {
+		if (pm_ref) {
+			dev = file_priv->minor->dev;
+			ret = pm_runtime_resume_and_get(dev->dev);
+			if (ret < 0)
+				goto out;
+		}
+
+		ret = drm_compat_ioctl(filp, cmd, arg);
+		if (pm_ref)
+			pm_runtime_put_autosuspend(dev->dev);
+	} else
+		ret = amdgpu_drm_ioctl(filp, cmd, arg);
+out:
+	return ret;
+}
+#endif
+
 static const struct dev_pm_ops amdgpu_pm_ops = {
 	.prepare = pm_sleep_ptr(amdgpu_pmops_prepare),
 	.complete = pm_sleep_ptr(amdgpu_pmops_complete),
@@ -3041,12 +3139,12 @@ static const struct file_operations amdgpu_driver_kms_fops = {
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
index 6b06c0956e48..d213b3b420ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
@@ -43,4 +43,8 @@
 
 extern const struct drm_driver amdgpu_partition_driver;
 
+#define AMDGPU_IOCTL_SKIP_RESUME(ioctl)	[DRM_IOCTL_NR(ioctl)] = true
+
+long amdgpu_drm_ioctl(struct file *filp,
+		      unsigned int cmd, unsigned long arg);
 #endif
-- 
2.56.0

