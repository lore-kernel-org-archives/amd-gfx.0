Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355B4606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1UYsNS4V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE21510E792;
	Fri,  4 Dec 2026 10:53:07 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012060.outbound.protection.outlook.com [40.107.209.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CCC010E77B
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:53:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yizmthr89tBtoXvzZiHMoiEN8Tv+A99KmQGGgJfDkwU1Sxv26dMh76OPhQNI0Fc48/z6I7rwXQXu11tEAC6vj51o2xdx6+C0vnJ+tOTCiI9hIwBZAfivQkrhFTFBZ4+wPCv1mwF4WmkDsbXbFjYnf1mRXZO6rai4vXzrgAAwcIWz8XUxErabC2qBaUxzyy5+WUInHfWZIBSZO1xOr/y5igsy/YlMwTMunARrXfaz/2ie5OcYjPKUhK+XgI+WD5BVd0xq6KNm/Ilzjq7nNhGP4RW3Z9UnRTtDzYu2LqE9x2RMoeava8p/EHbbRuebKLFLrVKj+++vzFeYFN6isrjdqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gq/wFYlQinYy5bOTHoYjp9t8lngppylNDO7NaxXLVRE=;
 b=qprGoNHHlWkRqGuOvSzmB2fQaLb5A+smcv71f4psS+fjURQjPu73FFQ7WIb9iIGauxBt6H1vGUYpzfD2948R+KBLBQvRhkfLaJ7+Uz/TXwpl/cHcput1QeuVBnVHomJwf+A9LFM9LttnUIDjIwiOEru2a8h5pMzTkux/a5C4h0vfnaXi+PVi3pLarYvpJ0QNM5xV8l1aYzlebg4xq8biVWT0vTQj1j/yTeYGIt0v4EHBjs/JwKpGADYj9u/pzKNnDdFszVI90TF9THh8yV+H4gsviK7uiWlDEnYU4tDAl1NXD+7L9lwkhOla3lMuPoprr10/3ejTEWWXaClgv3rEsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gq/wFYlQinYy5bOTHoYjp9t8lngppylNDO7NaxXLVRE=;
 b=1UYsNS4V5T0EXdXtSjPAs7K9LcM54sN1aKWhnU9piOl8BHqx75XpwjsDSxF50ysUfsybWNSM0cUfNYYyLCi/hfR/FfGDqVmDUOuZ1Dta0LhPWcoxGSWsN3IqFVWn0vqfZdSikfErHdg9jiyFQs6ksP62+K//YymutReOoJry20k=
Received: from PH8P221CA0045.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::20)
 by PH7PR12MB8153.namprd12.prod.outlook.com (2603:10b6:510:2b0::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:52:56 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:510:346:cafe::72) by PH8P221CA0045.outlook.office365.com
 (2603:10b6:510:346::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:52:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:52:56 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:54 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:52:53 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 05/34] drm/amd/sriov: block PF host KFD user queues
Date: Fri, 4 Dec 2026 18:52:47 +0800
Message-ID: <49470d7d20df02a78453f9e796072bb16d02f521.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|PH7PR12MB8153:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a7a78c4-9357-45f2-6cb4-08df51f4c10c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|261102123227099003|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: eueY91zCtsAOyvZDyFudMlKLX4q79sH+gOpVAlfaSmLmF4gjI9h6GcftL3nPxuBLLOjIrN4Mdwj0AjXh/1Vwth8gDPaM+Rc1pIJN9pi+U18m6vh+LZxsyVr17ujGh8YvV4PojiflkWfgXCa9HxGm+vgWkEs8LUf9zpCCZYk63j2Yj+Ks1x/I/7OUa3ltFQTn0DXmNcsNk0ADR4wdOjl9sdTNb220q6dTSt0GPtBFc1XvvGTboAyt1By52EsxaJGvO0Og/1wTs58DwwOnpfcDYV0iJVFbWrHsuqUS+ZtPHy1vTt0rzmD1nt0v/pL23EgJ3whqvMmBwxnJpqUgzsfWasV1mV7phOESv4kpKS8nXTmUnWjPMBYhRdwzWpri7c1rIr29EgPxf+0hW7RdwPJqC6GsuPF9cwAptlCMmsQD0S7HcxHB+QZ6jDR+xjDA+1M27WphwBJ+6MfHlMGbAI6Zjk0RNkx+Gqis18j34O5xvgrc6OPMizjbs2MA8paQkcna1az4ZbjDfwf0xOULed2FaXY4SxawYqt9bRhXiFzlAotRDKJ6qGoWeUzOgp2h9pzAuHC7wYVVnL4heYv3XjiY0LtFD0LJQZiuufxSYGkuoCAIeqhpiPbBdgtdXXewV6TagoYBV/sieXjjy02LcS34hs9UHafdyW5wRG/fU5zMLO2OsXHfn9b82B6tyXNFhDRsum2OF5OgqWb1rsfocDkAYA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(261102123227099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RcnxfidEQ1n26vM64OEVPT+cQPYnARV8UYkcsOSyJo+jGi/oa7B9W+a9f+Ud0ln8LFCMtITZxbuKdCDgROuAWA5aPerQNbE+uc9xrzDeIZb01OphY58MF0Kz6YQC7xVfgq0Gw5HtcKytvSRQ/ebA0qF/CAS776yJsQJXPhlrek2UnRXmPCi+ZJVyUNliDbJ2EmIr1hkiSvjXYNuP6IcRwSY4AC5zXrHW1tP39iCjjbjD2DaCbBuf15qIdvJjIJvFDOyrXLfqvdN63LF/1TfcORwzkhlSEppk9u/Pk2ikmj2mrad2MyfnIDy7FORx3nA6bPAgMZyZfX0Slg1Sdjxpa4mWG0LgZxiXawvCejzNhlBDfjYUhN+4ftAz7ErYPJ3Vf3sPIImflu/5pgfJUmoBOuVe+wkuEvfEyPPXekDPoozj78qJBU9iR3Mhotvzh0Zx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:52:56.1252 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a7a78c4-9357-45f2-6cb4-08df51f4c10c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8153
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

Allow only management and read-only KFD access on SR-IOV PF, reject
queue, memory, VM, debug and mmap paths, and omit AIS initialization and
PF queue capabilities from topology.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c  | 38 ++++++++++++++++
 drivers/gpu/drm/amd/amdkfd/kfd_topology.c | 55 +++++++++++++++++++----
 2 files changed, 84 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 24a243f6b6f4..47110adc74f1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3686,6 +3686,35 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
 
 #define AMDKFD_CORE_IOCTL_COUNT	ARRAY_SIZE(amdkfd_ioctls)
 
+static bool kfd_sriov_pf_blocks_user_queues(void)
+{
+	struct kfd_node *dev;
+	u8 id = 0;
+
+	while (kfd_topology_enum_kfd_devices(id++, &dev) == 0) {
+		if (dev && amdgpu_sriov_pf(dev->adev))
+			return true;
+	}
+
+	return false;
+}
+
+static bool kfd_ioctl_allowed_on_sriov_pf(unsigned int cmd)
+{
+	switch (cmd) {
+	case AMDKFD_IOC_GET_VERSION:
+	case AMDKFD_IOC_GET_CLOCK_COUNTERS:
+	case AMDKFD_IOC_GET_PROCESS_APERTURES:
+	case AMDKFD_IOC_GET_PROCESS_APERTURES_NEW:
+	case AMDKFD_IOC_GET_TILE_CONFIG:
+	case AMDKFD_IOC_AVAILABLE_MEMORY:
+	case AMDKFD_IOC_SMI_EVENTS:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 {
 	struct kfd_process *process;
@@ -3749,6 +3778,12 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 		goto err_i1;
 	}
 
+	if (kfd_sriov_pf_blocks_user_queues() &&
+	    !kfd_ioctl_allowed_on_sriov_pf(cmd)) {
+		retcode = -EOPNOTSUPP;
+		goto err_i1;
+	}
+
 	/*
 	 * Versions of docker shipped in Ubuntu 18.xx and 20.xx do not support
 	 * CAP_CHECKPOINT_RESTORE, so we also allow access if CAP_SYS_ADMIN as CAP_SYS_ADMIN is a
@@ -3860,6 +3895,9 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 	if (process->lead_thread != current->group_leader)
 		return -EBADF;
 
+	if (kfd_sriov_pf_blocks_user_queues())
+		return -EOPNOTSUPP;
+
 	mmap_offset = vma->vm_pgoff << PAGE_SHIFT;
 	gpu_id = KFD_MMAP_GET_GPU_ID(mmap_offset);
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_topology.c b/drivers/gpu/drm/amd/amdkfd/kfd_topology.c
index fe514e462311..c6a17b41cd12 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_topology.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_topology.c
@@ -238,6 +238,23 @@ static void kfd_topology_kobj_release(struct kobject *kobj)
 	kfree(kobj);
 }
 
+static bool kfd_topology_is_sriov_pf_node(struct kfd_topology_device *dev)
+{
+	return dev->gpu && amdgpu_sriov_pf(dev->gpu->adev);
+}
+
+static void kfd_topology_clear_queue_caps(u32 *capability,
+					  u32 *capability2)
+{
+	*capability &= ~(HSA_CAP_QUEUE_SIZE_POW2 |
+			 HSA_CAP_QUEUE_SIZE_32BIT |
+			 HSA_CAP_QUEUE_IDLE_EVENT |
+			 HSA_CAP_DOORBELL_TYPE_TOTALBITS_MASK |
+			 HSA_CAP_AQL_QUEUE_DOUBLE_MAP |
+			 HSA_CAP_PER_QUEUE_RESET_SUPPORTED);
+	*capability2 &= ~HSA_CAP2_PER_SDMA_QUEUE_RESET_SUPPORTED;
+}
+
 static const struct sysfs_ops sysprops_ops = {
 	.show = sysprops_show,
 };
@@ -406,6 +423,9 @@ static ssize_t node_show(struct kobject *kobj, struct attribute *attr,
 	int offs = 0;
 	struct kfd_topology_device *dev;
 	uint32_t log_max_watch_addr;
+	u32 capability;
+	u32 capability2;
+	bool amdgpu_sriov_pf;
 
 	/* Making sure that the buffer is an empty string */
 	buffer[0] = 0;
@@ -431,6 +451,7 @@ static ssize_t node_show(struct kobject *kobj, struct attribute *attr,
 			attr_props);
 	if (dev->gpu && kfd_devcgroup_check_permission(dev->gpu))
 		return -EPERM;
+	amdgpu_sriov_pf = kfd_topology_is_sriov_pf_node(dev);
 	sysfs_show_32bit_prop(buffer, offs, "cpu_cores_count",
 			      dev->node_props.cpu_cores_count);
 	sysfs_show_32bit_prop(buffer, offs, "simd_count",
@@ -489,9 +510,9 @@ static ssize_t node_show(struct kobject *kobj, struct attribute *attr,
 	sysfs_show_32bit_prop(buffer, offs, "num_sdma_xgmi_engines",
 			      dev->node_props.num_sdma_xgmi_engines);
 	sysfs_show_32bit_prop(buffer, offs, "num_sdma_queues_per_engine",
-			      dev->node_props.num_sdma_queues_per_engine);
+			      amdgpu_sriov_pf ? 0 : dev->node_props.num_sdma_queues_per_engine);
 	sysfs_show_32bit_prop(buffer, offs, "num_cp_queues",
-			      dev->node_props.num_cp_queues);
+			      amdgpu_sriov_pf ? 0 : dev->node_props.num_cp_queues);
 	sysfs_show_32bit_prop(buffer, offs, "cwsr_size",
 			      dev->node_props.cwsr_size);
 	sysfs_show_32bit_prop(buffer, offs, "ctl_stack_size",
@@ -511,14 +532,17 @@ static ssize_t node_show(struct kobject *kobj, struct attribute *attr,
 				HSA_CAP_WATCH_POINTS_TOTALBITS_MASK);
 		}
 
-		if (dev->gpu->adev->asic_type == CHIP_TONGA)
+		if (!amdgpu_sriov_pf && dev->gpu->adev->asic_type == CHIP_TONGA)
 			dev->node_props.capability |=
 					HSA_CAP_AQL_QUEUE_DOUBLE_MAP;
 
-		if ((KFD_GC_VERSION(dev->gpu) < IP_VERSION(10, 0, 0) ||
-			KFD_GC_VERSION(dev->gpu) == IP_VERSION(12, 1, 0)) &&
-			(dev->gpu->adev->sdma.supported_reset & AMDGPU_RESET_TYPE_PER_QUEUE))
-				dev->node_props.capability2 |= HSA_CAP2_PER_SDMA_QUEUE_RESET_SUPPORTED;
+		if (!amdgpu_sriov_pf &&
+		    (KFD_GC_VERSION(dev->gpu) < IP_VERSION(10, 0, 0) ||
+		     KFD_GC_VERSION(dev->gpu) == IP_VERSION(12, 1, 0)) &&
+		    (dev->gpu->adev->sdma.supported_reset &
+		     AMDGPU_RESET_TYPE_PER_QUEUE))
+			dev->node_props.capability2 |=
+				HSA_CAP2_PER_SDMA_QUEUE_RESET_SUPPORTED;
 
 		sysfs_show_32bit_prop(buffer, offs, "max_engine_clk_fcompute",
 			dev->node_props.max_engine_clk_fcompute);
@@ -527,10 +551,14 @@ static ssize_t node_show(struct kobject *kobj, struct attribute *attr,
 
 		sysfs_show_32bit_prop(buffer, offs, "fw_version",
 				      dev->gpu->kfd->mec_fw_version);
+		capability = dev->node_props.capability;
+		capability2 = dev->node_props.capability2;
+		if (amdgpu_sriov_pf)
+			kfd_topology_clear_queue_caps(&capability, &capability2);
 		sysfs_show_32bit_prop(buffer, offs, "capability",
-				      dev->node_props.capability);
+				      capability);
 		sysfs_show_32bit_prop(buffer, offs, "capability2",
-				      dev->node_props.capability2);
+				      capability2);
 		sysfs_show_64bit_prop(buffer, offs, "debug_prop",
 				      dev->node_props.debug_prop);
 		sysfs_show_32bit_prop(buffer, offs, "sdma_fw_version",
@@ -2139,6 +2167,11 @@ int kfd_topology_add_device(struct kfd_node *gpu)
 		dev->gpu->adev->gds.gws_size : 0;
 	dev->node_props.num_cp_queues = get_cp_queues_num(dev->gpu->dqm);
 
+	if (amdgpu_sriov_pf(gpu->adev)) {
+		dev->node_props.num_sdma_queues_per_engine = 0;
+		dev->node_props.num_cp_queues = 0;
+	}
+
 	kfd_fill_mem_clk_max_info(dev);
 	kfd_fill_iolink_non_crat_info(dev);
 
@@ -2169,6 +2202,10 @@ int kfd_topology_add_device(struct kfd_node *gpu)
 			kfd_topology_set_capabilities(dev);
 	}
 
+	if (amdgpu_sriov_pf(gpu->adev))
+		kfd_topology_clear_queue_caps(&dev->node_props.capability,
+					      &dev->node_props.capability2);
+
 	/*
 	 * Overwrite ATS capability according to needs_iommu_device to fix
 	 * potential missing corresponding bit in CRAT of BIOS.
-- 
2.34.1

