Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D396A606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rn41Cqav
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75F7B10E756;
	Fri,  4 Dec 2026 10:52:55 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011018.outbound.protection.outlook.com [52.101.52.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 092FB10E756
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:52:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r2DCSjHsADiaaMGYMGD+L4ymrgx1Hi2J80826EiaO1UI2MAzZidsyTuV1HwYsX8Twd/8iKUT5U4jBMtcuINe6FR+9sjmISsm4OyjPBiEd5RxAq5wo2EZE/Z4Mi0MkwepvpJurb/2MJnqIWAEO5EiBfhXbCuSaWq7XhVYdV/bBhqTvuQqniPS2WDqn2Tm2UOzcwz92rXupWvwBjcBhYsxCXqbvdCQ1b2rUN3UlKJLZrWF2WgY/z56FSBziHy6qJXxmzYg03z/HCL+EAqd36POkVUn0lvXaNNZe9LfLT/EWcOtJ2yQgKYsJ0TiTVTrewI/pfvmjVhEWDT7kxTBGVc69w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z6KfwcYQjLM6TrHg4rbe9tl3On6N3dt9XXfl4J4hOA=;
 b=lr/i0/CENDB/ng9rAWBbyqyubj0rKa0ZdVBG4YgWc693ROv4hs4GeOXS+Zr57iXp0im8M2MJzy1fuXH3uF7RC6PjInFlkB5TDH55K4M/5hmiCzzX8WuD7QvvYp0mLNu5UMYmTEXeqnP8cioB2p/Rp5eVgMtNxMAk1Qi+VGr2JD+YjbZzRDAzsky63+TEcFWGvpUH39grZK8r6Hm4CNKufHRtn/v9pIZ3LiwQ4fu7gRK6Kxo21RzMlpcEuBp+rkye4QUo98QCD1gFvwR38EqM1PtbeCUMoCPyg4vYP8CGz4ZeZyepcwyMmoyoDha039KoMdpZcjXX++HJqp20n9elhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z6KfwcYQjLM6TrHg4rbe9tl3On6N3dt9XXfl4J4hOA=;
 b=rn41CqavRDxOTMo2NOpGRo6KTQlrX1RXvgVd8sq3gvXgL6nhCkJRmTxqIzBmMVNf6fDuiFY75KZDqxJiYKbGwCWa6YOrBawdKkXj7A0qOpAtmRjGpVSeA+hp1CwemTJpYMKXso9FuSVeTJUKG7F135ka3Wkyhn97qomNXAHw10c=
Received: from SJ0PR07CA0015.namprd07.prod.outlook.com (2603:10b6:a03:414::14)
 by PH8PR12MB6844.namprd12.prod.outlook.com (2603:10b6:510:1cb::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:52:44 +0000
Received: from PH4PEPF0000B60C.namprd21.prod.outlook.com
 (2603:10b6:a03:414:cafe::76) by SJ0PR07CA0015.outlook.office365.com
 (2603:10b6:a03:414::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:52:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60C.mail.protection.outlook.com (10.167.243.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:52:43 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:42 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:42 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:52:41 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 04/34] drm/amd/sriov: block PF host user submissions
Date: Fri, 4 Dec 2026 18:52:40 +0800
Message-ID: <3fdc308014aac70954f5d14e2b1afa52719630d7.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60C:EE_|PH8PR12MB6844:EE_
X-MS-Office365-Filtering-Correlation-Id: d1c3a3f8-ec87-4810-d54a-08df51f4b93a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 9dsrwYQ4Il2yR49EN0cv/dEjPYpivQU4xIegW3bvOAhy2NhlA/vO60DRG6Z1Mdy9jOPCo+opxSEq7SYNHGR15uqr6w0jueqN2LCs7s+WOJxwsFyJCyKG6k5yPuT419zNkgq+pAAIcZCTwkw6S4ZvBB6dZxER3Fg2EXiIRjQCMQeDYGK/4pu08dwkqWfJSfYF1hyq+gLmcHpHTxelm0e52cZlMOC6Tn2HMOQk7JjzU9f61yjE9IzGv+GalC+bsQWX8jCvwTpjEJlVRALrNHTTkbh0QqPhUuu4Kqil+WZifvrLpPmxJSfGRxv3fgMIQbydnyy9uBOJ5TIpyC7qIMi8/3Ttdm86aRe3yo0pvAq4M0L0OTZUb02cB8F+8MQQbnHIRxHOXKTBAFmlmPIa/aZoyS8x/TCCS2d95oqN2fg05K++qqMFOV9l7PoO8moXwUFMpWKrKq28eyRme2iSogRyPtzV8MlnuGq7hYl2q8yekv9s/vEOzPX9DdGByTDog5qD9btbEnIe4L1m/Q90ayim+I948E0UrDXz8zeyOU5r+gRsHJUs+bdvdlsUAnUbYPyecVU0xLl1RMXAYTxcCxfD9HYKx2EnVNRh/1q9sbmZ8ZLbgor3oPbD+x7j7h/vZaAAGQVQbkn+Bm5eJnv1omSfRbl/dMIQJVClD+9cXSRtniA/F4+vC9XrHKE5M44uO001GOnAfsf9OPzejif3Eu5+MQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0IvJKjBm7dctiDd3JORA0qc/mLL0Kj8f+MRD6hNCrvpLLcz29ybvXfmndklVBqKPu5xuOUyYUlK+mNNyKrp1/qgeo5KHnmHhPNFsldoEk+3+d/AEYwCUfXLiXkwEjTVBdV1dm4xVWrItZ11IdAyztbKge24+4Y6cnTZrEyCh5/xjbsF+ox1yJpVrkbecD1XkWQ4vis/GAQFBafY+aijKfLPmbIuNdWcL94vrySpbzOiS4iuVhGXYL16tdudGsOJw/YXkghZKVYq7xLbBZmh2NsQmFWTwhKY5fv2E6yINwbAKlWB7UpeI1UwgcW2cRX84jJF/7r+vs2AsGHmUNEjIx3JqzMzkjDRsEmvI0f8mIRL4NRaQWlje+ZtLV0Lfj04N5khD4DiS7u3kwPQSn6z+HEcXkFkcVa66Y9OeWF5DkMivLdwC2W+2ziFtMq3t6/OP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:52:43.0300 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1c3a3f8-ec87-4810-d54a-08df51f4b93a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6844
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reject GEM mmap and non-query DRM ioctls on SR-IOV PF, skip user queue
resume on release, and block user submissions on graphics rings and MES
user queues while allowing device info queries.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   | 45 ++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c   | 22 ++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c |  3 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c    | 10 +++++
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c    |  5 +++
 5 files changed, 82 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 9bc3ea9896d7..44535670b78e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -28,6 +28,7 @@
 #include <drm/drm_fbdev_ttm.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gem_ttm_helper.h>
+#include <drm/drm_ioctl.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
@@ -3024,8 +3025,12 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 	struct drm_file *file_priv = filp->private_data;
 	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
 	struct drm_device *dev = file_priv->minor->dev;
+	struct amdgpu_device *adev = drm_to_adev(dev);
 	int idx;
 
+	if (fpriv && amdgpu_sriov_pf(adev))
+		return drm_release(inode, filp);
+
 	if (fpriv && drm_dev_enter(dev, &idx)) {
 		amdgpu_evf_mgr_shutdown(&fpriv->evf_mgr);
 		amdgpu_userq_mgr_cancel_resume(&fpriv->userq_mgr);
@@ -3038,14 +3043,47 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 	return drm_release(inode, filp);
 }
 
+static int amdgpu_mmap(struct file *filp, struct vm_area_struct *vma)
+{
+	struct drm_file *file_priv = filp->private_data;
+	struct drm_device *dev = file_priv->minor->dev;
+	struct amdgpu_device *adev = drm_to_adev(dev);
+
+	if (amdgpu_sriov_pf(adev))
+		return -EOPNOTSUPP;
+
+	return drm_gem_mmap(filp, vma);
+}
+
+static bool amdgpu_drm_ioctl_allowed_on_sriov_pf(unsigned int nr)
+{
+	if (nr < DRM_COMMAND_BASE)
+		return true;
+
+	switch (nr - DRM_COMMAND_BASE) {
+	case DRM_AMDGPU_INFO:
+		return true;
+	default:
+		return false;
+	}
+}
+
 long amdgpu_drm_ioctl(struct file *filp,
 		      unsigned int cmd, unsigned long arg)
 {
 	struct drm_file *file_priv = filp->private_data;
 	struct drm_device *dev;
+	struct amdgpu_device *adev;
+	unsigned int nr = DRM_IOCTL_NR(cmd);
 	long ret;
 
 	dev = file_priv->minor->dev;
+	adev = drm_to_adev(dev);
+
+	if (amdgpu_sriov_pf(adev) &&
+	    !amdgpu_drm_ioctl_allowed_on_sriov_pf(nr))
+		return -EOPNOTSUPP;
+
 	ret = pm_runtime_get_sync(dev->dev);
 	if (ret < 0)
 		goto out;
@@ -3076,8 +3114,13 @@ static int amdgpu_flush(struct file *f, fl_owner_t id)
 {
 	struct drm_file *file_priv = f->private_data;
 	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
+	struct drm_device *dev = file_priv->minor->dev;
+	struct amdgpu_device *adev = drm_to_adev(dev);
 	long timeout = MAX_WAIT_SCHED_ENTITY_Q_EMPTY;
 
+	if (!fpriv || amdgpu_sriov_pf(adev))
+		return 0;
+
 	timeout = amdgpu_ctx_mgr_entity_flush(&fpriv->ctx_mgr, timeout);
 	timeout = amdgpu_vm_wait_idle(&fpriv->vm, timeout);
 
@@ -3090,7 +3133,7 @@ static const struct file_operations amdgpu_driver_kms_fops = {
 	.flush = amdgpu_flush,
 	.release = amdgpu_drm_release,
 	.unlocked_ioctl = amdgpu_drm_ioctl,
-	.mmap = drm_gem_mmap,
+	.mmap = amdgpu_mmap,
 	.poll = drm_poll,
 	.read = drm_read,
 #ifdef CONFIG_COMPAT
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 75cbe0d90bd1..4474d096f557 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1409,6 +1409,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		struct drm_amdgpu_info_gpuvm_fault gpuvm_fault;
 		unsigned long flags;
 
+		if (amdgpu_sriov_pf(adev))
+			return -EOPNOTSUPP;
+
 		if (!vm)
 			return -EINVAL;
 
@@ -1426,6 +1429,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 	case AMDGPU_INFO_UQ_FW_AREAS: {
 		struct drm_amdgpu_info_uq_metadata meta_info = {};
 
+		if (amdgpu_sriov_pf(adev))
+			return -EOPNOTSUPP;
+
 		switch (info->query_hw_ip.type) {
 		case AMDGPU_HW_IP_GFX:
 			ret = amdgpu_userq_metadata_info_gfx(adev, info, &meta_info.gfx);
@@ -1505,8 +1511,9 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	struct drm_exec exec;
 	int r, pasid = 0;
 
-	/* Ensure IB tests are run on ring */
-	flush_delayed_work(&adev->delayed_init_work);
+	/* Ensure IB tests are run on ring for files that can submit work. */
+	if (!amdgpu_sriov_pf(adev))
+		flush_delayed_work(&adev->delayed_init_work);
 
 
 	if (amdgpu_ras_intr_triggered()) {
@@ -1530,6 +1537,11 @@ int amdgpu_driver_open_kms(struct drm_device *dev, struct drm_file *file_priv)
 	if (r)
 		goto error_pasid;
 
+	if (amdgpu_sriov_pf(adev)) {
+		file_priv->driver_priv = fpriv;
+		goto out_suspend;
+	}
+
 	amdgpu_debugfs_vm_init(file_priv);
 
 	r = amdgpu_vm_init(adev, &fpriv->vm, fpriv->xcp_id);
@@ -1627,6 +1639,12 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 	if (!fpriv)
 		return;
 
+	if (amdgpu_sriov_pf(adev)) {
+		kfree(fpriv);
+		file_priv->driver_priv = NULL;
+		return;
+	}
+
 	pm_runtime_get_sync(dev->dev);
 
 	if (amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_UVD) != NULL)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 902be400d2b7..a8ef904d3362 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -42,6 +42,9 @@ u32 amdgpu_userq_get_supported_ip_mask(struct amdgpu_device *adev)
 	int i;
 	u32 userq_ip_mask = 0;
 
+	if (amdgpu_sriov_pf(adev))
+		return 0;
+
 	for (i = 0; i < AMDGPU_HW_IP_NUM; i++) {
 		if (adev->userq_funcs[i])
 			userq_ip_mask |= (1 << i);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 8cf8d944492a..488cf0ce81be 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -1002,6 +1002,10 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
 			     AMDGPU_RING_PRIO_DEFAULT, NULL);
 	if (r)
 		return r;
+
+	if (amdgpu_sriov_pf(adev))
+		ring->no_user_submission = true;
+
 	return 0;
 }
 
@@ -1039,6 +1043,9 @@ static int gfx_v13_0_compute_ring_init(struct amdgpu_device *adev, int ring_id,
 	if (r)
 		return r;
 
+	if (amdgpu_sriov_pf(adev))
+		ring->no_user_submission = true;
+
 	return 0;
 }
 
@@ -3854,6 +3861,9 @@ static int gfx_v13_0_early_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	if (amdgpu_sriov_pf(adev))
+		adev->gfx.disable_uq = true;
+
 	adev->gfx.funcs = &gfx_v13_0_gfx_funcs;
 
 	if (adev->gfx.disable_kq) {
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index 58b85fbba2ca..8794c36fc858 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -1287,6 +1287,11 @@ static int sdma_v8_0_early_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	if (amdgpu_sriov_pf(adev)) {
+		adev->sdma.no_user_submission = true;
+		adev->sdma.disable_uq = true;
+	}
+
 	r = amdgpu_sdma_init_microcode(adev, 0, true);
 	if (r) {
 		DRM_ERROR("Failed to init sdma firmware!\n");
-- 
2.34.1

