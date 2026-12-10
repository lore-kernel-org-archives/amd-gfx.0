Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4017F606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VCSjNxBo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3DFF10E16C;
	Thu, 10 Dec 2026 17:57:30 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012051.outbound.protection.outlook.com [40.107.209.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0E7210E16C
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 17:57:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yf4CqfHTd9RRPymMaKdYyWO79N96TTZX5Wg1wSCDNksCeDpss0dlr2/4ImjD/2RN2G2C3WBI3bwovZG0W/Cbp2lAt9u8i3+0DzvMcNL5ReXsMfr7DkSZ+/W7FeU4iG7VvNhVEMl4MFUSq255CgataD7HseRa7iHOQIUyA+g74bXSgs+Dz4X6waY12nBfUeZ2SfPIxz4rRHo0Gtbv4Z1ZCwMaBbrP7IBjBt0jDpsW2b1cYAcgf1/p1qrGy2MqskVGVdnNI5k9uZYqsN3rMaWRBzAj8RSQHpwRpMasOxuwaBfHZvOmaNxqn5WfU6QiorTgDlB12jrDQtLERSyOadK9og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x8MmL4Q52K/mMSt1DQywTFYT9UtVp0I3KTI0nrIKLs8=;
 b=Box7JjPVTcmRSe88XlGOl7DV+zscJvRtghem2QVaujIJBwqXoa94qRo9+lB2Q5vQvEcqL6e0CiDzp56gxyi5+nAYSuqgXNWHo9I+H3mmu2S9RfGPPkEGSCNa2c1wXwTqfU7ltMWkusYSdTgSjrlYCtRr5K8LJbf7YAQ002sGYgL3yl28zcZFgTOnaDypW1dh5assYHAclY7xFJwjtCuQs8uUT50Mir3jUvEi4XKYIFC2dJRyx76qhIGdKaC/Cm1hIEcVFBgWNs1ECmenJX2J1eGOuZ7t5FN9/ZK821RfhS4GL+LPVlzwZYPPG8ehG59ZVmAm9b1R8R+QwRswoU6bPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x8MmL4Q52K/mMSt1DQywTFYT9UtVp0I3KTI0nrIKLs8=;
 b=VCSjNxBobX6/aGs7FX6qhrguv1H3oIolwsiideYNhh/vPg7JxyC5oqGN56GoalGhnWOVPD7iOOLRK/wj9vCEMjd6aRDO1i6TPvmx+1l46oN/ZXkQXnPmxqxDMYw28zD0DcixKF3K9CzbU+ARX1zVT9Mbli86ScB/L2zObGjugsk=
Received: from PH8P220CA0057.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::17)
 by CY5PR12MB6525.namprd12.prod.outlook.com (2603:10b6:930:32::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 17:57:18 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:510:2d9:cafe::a5) by PH8P220CA0057.outlook.office365.com
 (2603:10b6:510:2d9::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 17:57:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 17:57:17 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:57:15 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdkfd: reject KFD fd inherited across execve
Date: Thu, 10 Dec 2026 12:56:53 -0500
Message-ID: <20261210175653.2139458-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|CY5PR12MB6525:EE_
X-MS-Office365-Filtering-Correlation-Id: 289cffeb-95c7-41d6-fba6-08df56e707de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|11063799006|261009223027099003|18002099003|261022075727099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Li+nUU27QIYxZ0eX8TcUtqBieRXPGVbdkkHpg3zbR7HFS5mJgdj/mOxp7dOhIeWQlz5a0EE7TO9nLOWtt+RvPSyfrACZ7O9uUIIPrXiJMCBT+e59sy5w55U4jw82P4uwXqOZIlnaT7Nb64m2R6VCvGtIZg5DvZygNxCplaoA92kjeF/g+uyQ+d9ldGZtmrrynRwvcgeJTnhQELG+bdLMgW4t0XXRM1u56GQREKe8nBACRoj3sLxQUFyImhm56F/sgAECNM+TyOsX8VYKraQAIfCLPuO56rZ1BIBd7UCxWTPX5nnEQYVCPJvUUwQyY+/y+ds13JEoAwG/cNX0fF2u0amzecgLhqAW2QG8paY3LfZo+NtMeYYyHZxryFG5whY2deKY1SotPaFoERl+tfka8dGnz+/NnBrfm+ttxkKe4VlAmNvgO1uIZviH2NB3pvCPcappO8k2/mEPbrEqg+OBC+IFqXJ4B7ySutXJIL5m+1IvTZ/EWZwW2m4sVS5/8hes84MyOT53ceFrps9E/r8ZyeuMa+zoF2YTjgVKoEZxHkiY7Ul7XKo2Gz47z0Y1t40Lf88toOihg5GqNT5yNardh0ODbSjajLr9swCQv1afn5EnjPFr16BeqKWWrFTDn0ia5jVL0f7GwyJtfKppY1DewgbKLan6aG+OsgJdwaqtqVtdDnx+ZQKopUczle9QFoZkHoakQD3gmWJeJKoXWDXIXw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(261009223027099003)(18002099003)(261022075727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wfZxIRptlwb3bLGG/EZwaCuluIZkSOAMD12OC6H8Oe3sO8P2YI3XBnkiigAK8r+D9dgP6V/9557HtKl7a4AlSD7C92HAYvCWr2JsGY+txMmtLuqFBebHDA/bT515sRNBimhboCFguJDPYQ72UzABHyLK/MGYZqabX/p5xNXgn0pZq3lcS52L/aSQlB7c3sSLps/TIlMMAba0QoLiibES8rW9fqHnp+FLukjwQ/+VXGqSlfT7hJDjoBEOZAXix8xVNqdi3ETdfWyvVQuUCrWnNlV+h50HQRU/wRcoWcR5EC+s0doYgC9mNK3D/i6CqgC1OscUPFmKncljTPTT9Bv2ZvmJduKwzn3mMGTgdD4N1bCY8ysmBTrn2i1SHfuKqfAvwQ3gN2eOtwGDC3SW6Y1RF6z1TEhnSay3Jnb/ea91LT7T0FuZiBm2dq1g2SM0k6rU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:57:17.8109 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 289cffeb-95c7-41d6-fba6-08df56e707de
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6525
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A /dev/kfd fd opened without O_CLOEXEC survives execve() of the group
leader. The old mm is then released through the MMU notifier, which
destroys the process queue manager and sets p->mm to NULL. kfd_ioctl()
and kfd_mmap() still accepted the fd, because they only checked the
group leader.

A later AMDKFD_IOC_CREATE_QUEUE then reached find_available_queue_slot()
with a NULL queue_slot_bitmap and oopsed in find_first_zero_bit() with
p->mutex held. The mutex stays locked after the oops, which can block
the release worker. Reproduced on a Navi 33 with the unpatched module.

Require process->mm to match current->mm in kfd_ioctl() and
kfd_mmap(), so only the task that owns the address space can use the
fd. This also covers a clone(CLONE_VM) sibling that keeps the old mm
alive after exec.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 345e46b7cf1d7..e1c79277e57b4 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3737,8 +3737,15 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 		ptrace_attached = true;
 	rcu_read_unlock();
 
-	if (process->lead_thread != current->group_leader
-	    && !ptrace_attached) {
+	/*
+	 * The fd must be used by the task that opened it, with the address
+	 * space it was opened in. A fd that survives execve() (no O_CLOEXEC)
+	 * keeps the group leader, but current->mm is then a new mm and the old
+	 * one is torn down by the MMU notifier, which also destroys the
+	 * queue manager.
+	 */
+	if ((process->lead_thread != current->group_leader ||
+	     process->mm != current->mm) && !ptrace_attached) {
 		dev_dbg(kfd_device, "Using KFD FD in wrong process\n");
 		retcode = -EBADF;
 		goto err_i1;
@@ -3861,7 +3868,9 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 	if (!process)
 		return -ESRCH;
 
-	if (process->lead_thread != current->group_leader)
+	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
+	if (process->lead_thread != current->group_leader ||
+	    process->mm != current->mm)
 		return -EBADF;
 
 	mmap_offset = vma->vm_pgoff << PAGE_SHIFT;
-- 
2.43.0

