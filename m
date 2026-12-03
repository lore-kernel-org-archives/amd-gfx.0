Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96E6606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 17:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jeQvJgs7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49E8010E7FE;
	Thu,  3 Dec 2026 17:52:34 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012019.outbound.protection.outlook.com [40.107.209.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDCC010E7FE
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 17:52:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mJKzV5dH/Va4RjjqeGRC/PtP8R1IL9AtAiMRMQjOg7ddVdb/DVBVxuA+WrG4LWrW66SOAGpO6JUHZoen40uTrY2T4fD1/ckw0wr4pEehzovTOay9pNa5Md5ecmA0xfeKLdjKylDtxMRfcm1bdW6ZXzPYPN6Yj/OBqq7HQfmrV5uuZ/Bf0i8vCcp+C+SgDS9x6/QLyymBMRqARMo1UT7LH2PRNNzSYB5jCMAmQ7WGmg3KPSFlxhNnIg476Qoet8W4dX1vkZIGnOzrDnSwmX9YIgp5Ax3y/Uaxk2noitpX2yBKMeteo1X/w6SNy67XwE86YW2iVlTDotdkaH2fHyNRhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z6kJX804zWF9LP204JcATSoUEvfSl0IAg+CYqxotCiI=;
 b=JOcLzeRErIOdz9xjmQ1/OsjZHH4aq03Cr3ReQBJpuo7dgdtT0Pz0HjhmL8zwdWgHvUyImG7/3L091EiOw/voF5dDVJWQfsYQFJ8mPOIhxC37rmSOmx73dYAJaUGt6HaGAXs5+NZF+Ns+sQ/iv1Wum5xckJmn5CO7iOGux/mhD/6vLaq6aoEqwE2xRtf6tO9BMtpIflWzNGisPeXHynE94K/yimsehGvB+4uPTfcmjUBUaRp0rS4/Uzsm5sBhQ+t3CMKZDxnpBv502XHyjbymyPiYSx8HNvJtZv4UZHsH9gKeYAPW+1jchAXAicEeabTrylxnbgFd3vd0g4VxTJmTSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6kJX804zWF9LP204JcATSoUEvfSl0IAg+CYqxotCiI=;
 b=jeQvJgs7LqwuodRdHi2LhGsTrRmY9ZPkTQGF+R8eegKKwy/egA+RbGQ8MB6AWM47k1QJECdY3k9vCQfP8OlQavqd15im4H7TqzPThQz2vvBigYMH/7uVxzHvNCUfJ0EztTNxZ0E8rQE333w5ooL3Uz+tUgJBUfiy9T5LEL1CY3g=
Received: from BL8PEPF00000099.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6cd) by DM3PR12MB9351.namprd12.prod.outlook.com
 (2603:10b6:8:1ac::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:52:20 +0000
Received: from BL2PEPF000352D7.namprd02.prod.outlook.com
 (2603:10b6:20f:fc04::1c7) by BL8PEPF00000099.outlook.office365.com
 (2603:10b6:20f:fc04::6cd) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:52:20 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:52:20 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:52:12 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH 2/2] drm/amdgpu: implement IOCTL specific skip resume list
Date: Thu, 3 Dec 2026 12:52:00 -0500
Message-ID: <20261203175200.1774878-2-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203175200.1774878-1-shahyan.soltani@amd.com>
References: <20261203175200.1774878-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D7:EE_|DM3PR12MB9351:EE_
X-MS-Office365-Filtering-Correlation-Id: a2bf3a1d-3a9c-4612-8e8b-08df51662da5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|11063799006|22082099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|261009221227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: mv9Kui0wfBZm6ESyxyJ5ff2d+41yEwaNAsA3u67KWp8O+uc025w3yX/xUL8mc41GQK/3vNE2M4qNy15p7zr64M1LfRiCWnA+u8VCgw9lqcRpSszxYQ5ZFd+Ybs2BADsQuoG3znPYm5rDYK7506YmySD3PU5I05PoLb0RMwN1Mvc22PZXooFIhngQCnUmFlKGtNQnYBdGncZ41Z8pyfv+H+mOh31113/VMjxZWEuJqiB37LlASAIflsqFsAeTCobiud1H/tvC1PxzUWAPgGDINz1/dC/PG5gX5hAv2Cdbj+vQxFmndTcWB5JpIqXCc0Fm9mhfznAUVbieRKtLJfqLVKy8o8UDb5z2uUbUURExf6HdR4ShTnfKwtDCsrAZUfE/UE7g9/iRamK9XU7LuyD4o+ESliep4+uKMupdf3GERk2U1DV0ff+AC7LtqznbD268jUgHr0KEr+LKSuCpgz4PoNdjMXVgGFDBeGkhm3XrqW0WawBZknzUwR8hxVUVaeVUSLgSRisMy70XOiuMXL4UhfEfHzAmg07kooCeMxFXmWhH8gTBiJECawtNNNdsQyv9Jv9oOao1gougULrdveMgIMvSq4H6PBPvqAaZCShhxb8tIsa/NZqtWDN0v2OPz/DemUHat7HDbG4z0ZAusGG7BlIfMukBJ1cAYWXJxXQi5HONGd0t3AViRudkVG97QvC8C1k1yw22ysNU+5Qv53SKHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9KwQAEvU4YO8X1GrRtU5fFM56U2wrurCCHlHpp1WZ5X939V/iLxTTXrTbx7snhFKHuABfM4lnip8kSETyEuYS89oj6BDBIRe/X6+MQ4VAuD7zWr23306eHE6g/9XUn8iMHjCtRy7AbasTA77zW8GB+Oh6imAczzsMqIePzOZD1JqpN+vCvaADIG15yKRqf4JP8dFRfgQtd4nn0SDBw4iN09/+TrD691Z79Qlg8iF8u+ZKfb68tbBhrLlkyr3W5hzbIX8HGbDZ+NCvtYcTrDzhqnI+On4Z7/i1IwfjTzOJK612bdy2Qv5X83UVnzjsqopv5OLgYhO68tTbPQXTjtb1PDpoL9OBjxZhFu6J0iGGF0YwdQPSTdsPd23EpvGkidg5DvVu9X2HHx+rRIPUq4W3m+ziaZH33RnKr5JCiBUBThPT+X21WWPC5cW3OnXiunE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:52:20.3811 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2bf3a1d-3a9c-4612-8e8b-08df51662da5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D7.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9351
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

Following the revert of Commit 726d9fa92d8b ("drm/amdgpu: get rid of
amdgpu_drm_ioctl"), every IOCTL resumes the device from BACO/BOCO on
entry, including the IOCTLs which never required hardware access.

Introduce a new amdgpu_ioctls_skip_resume[] list which specifies which
IOCTLs the driver should not take a runtime reference for upon entry.
Any IOCTL not on this list will automatically resume the GPU as the
default behaviour.

Edit the behaviour of the amdgpu_drm_ioctl wrappers to conditionally
resume the GPU in regards to the new list.

Move the 32bit compat wrapper into amdgpu_drv.c, so that it can share
the list.

Suggested-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/Makefile       |  1 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   | 90 +++++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h   |  5 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c | 45 ------------
 4 files changed, 87 insertions(+), 54 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c

diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
index c1ef2e0af033..6a5ce2b89378 100644
--- a/drivers/gpu/drm/amd/amdgpu/Makefile
+++ b/drivers/gpu/drm/amd/amdgpu/Makefile
@@ -340,7 +340,6 @@ include $(FULL_AMD_PATH)/acp/Makefile
 amdgpu-y += $(AMD_ACP_FILES)
 endif
 
-amdgpu-$(CONFIG_COMPAT) += amdgpu_ioc32.o
 amdgpu-$(CONFIG_VGA_SWITCHEROO) += amdgpu_atpx_handler.o
 amdgpu-$(CONFIG_ACPI) += amdgpu_acpi.o
 amdgpu-$(CONFIG_HMM_MIRROR) += amdgpu_hmm.o
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 57bbb057108f..9e6d6292a6b5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3019,25 +3019,105 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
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
 long amdgpu_drm_ioctl(struct file *filp,
 		      unsigned int cmd, unsigned long arg)
 {
 	struct drm_file *file_priv = filp->private_data;
 	struct drm_device *dev;
+	unsigned int nr = DRM_IOCTL_NR(cmd);
+	bool pm_ref = nr >= ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
+		      true : !amdgpu_ioctls_skip_resume[nr];
 	long ret;
 
-	dev = file_priv->minor->dev;
-	ret = pm_runtime_get_sync(dev->dev);
-	if (ret < 0)
-		goto out;
+	if (pm_ref) {
+		dev = file_priv->minor->dev;
+		ret = pm_runtime_resume_and_get(dev->dev);
+		if (ret < 0)
+			goto out;
+	}
 
 	ret = drm_ioctl(filp, cmd, arg);
 
+	if (pm_ref)
+		pm_runtime_put_autosuspend(dev->dev);
 out:
-	pm_runtime_put_autosuspend(dev->dev);
 	return ret;
 }
 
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
+	} else {
+		ret = amdgpu_drm_ioctl(filp, cmd, arg);
+	}
+out:
+	return ret;
+}
+#endif
+
 static const struct dev_pm_ops amdgpu_pm_ops = {
 	.prepare = pm_sleep_ptr(amdgpu_pmops_prepare),
 	.complete = pm_sleep_ptr(amdgpu_pmops_complete),
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
index 2d86cc6f7f4d..434bb3bf1c94 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
@@ -43,10 +43,9 @@
 
 extern const struct drm_driver amdgpu_partition_driver;
 
+#define AMDGPU_IOCTL_SKIP_RESUME(ioctl)	[DRM_IOCTL_NR(ioctl)] = true
+
 long amdgpu_drm_ioctl(struct file *filp,
 		      unsigned int cmd, unsigned long arg);
 
-long amdgpu_kms_compat_ioctl(struct file *filp,
-			     unsigned int cmd, unsigned long arg);
-
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
deleted file mode 100644
index a1cbd7c3deb2..000000000000
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
+++ /dev/null
@@ -1,45 +0,0 @@
-/*
- * \file amdgpu_ioc32.c
- *
- * 32-bit ioctl compatibility routines for the AMDGPU DRM.
- *
- * \author Paul Mackerras <paulus@samba.org>
- *
- * Copyright (C) Paul Mackerras 2005
- * All Rights Reserved.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice (including the next
- * paragraph) shall be included in all copies or substantial portions of the
- * Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE AUTHOR BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
- * WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
- * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS
- * IN THE SOFTWARE.
- */
-#include <linux/compat.h>
-
-#include <drm/amdgpu_drm.h>
-#include <drm/drm_ioctl.h>
-
-#include "amdgpu_drv.h"
-
-long amdgpu_kms_compat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
-{
-	unsigned int nr = DRM_IOCTL_NR(cmd);
-
-	if (nr < DRM_COMMAND_BASE)
-		return drm_compat_ioctl(filp, cmd, arg);
-
-	return amdgpu_drm_ioctl(filp, cmd, arg);
-}
-- 
2.56.0

