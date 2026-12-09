Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9E5606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kWFK7Avk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8B6810ECB7;
	Wed,  9 Dec 2026 21:30:03 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012067.outbound.protection.outlook.com [52.101.53.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2982410ECA2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:29:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hiXd4dU0/mOrlsrpGXH5Wv1+pRhNuVOsmhxXRC21gachIjJyoQ0k30yudBJOgx/z8S147F8OKtEWBpvuwAzey6E0NuriMOZbs9uBnTZmd/wOJ7ugmT6Nc2BNsPuHl2K64+WUK40OHpgUz1m7HXi1KxTdm/rHfSj5UwmT9Ck0evqnuN4iVR+obRYXh41F03mdBZsANGuK7SutsqmghoE6Mvufbe6rHG0BAbNC4sG8SqvIyqm/YjDGJfqlk8TmmuYySv9rxsSIyz2A+qLvOKlyjM0oe5PTSu4oevFTj2lXYvj7zPl9uZrFJD9ctQzNmbeQSE0U/0DGJApaJnw2IrhwSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HTRbCsXrT7v+DUwdMexnsiejJ6/ixIm7IXv+9vCLp/4=;
 b=uA/I2uhtcs6AUJdFxUTLgOB3b7PHpoE7rEqJVDCbxHnoLdTYVZChZIvVLy7WiTCBN+BYMGmGIVJozNbQca76rG1rfAMnaUKawbZxnuHxdp3d3JaxEJiiMEND+gzFilUhSEyymwT1vMuqaw8TbqoT58DqxcdFcyFZHLRzcmpdCKIgHaOzBf5iDppt0Hv2GXJfkSnde9ch17EXBjg+XVuyety0brJolMffWVaUL9eycNpPWJva+H/nxxb1pC79aFTB42Nnkli/yjE/3l7t8MrpmZB5cLYNj7sJBdBLn4oiG3MNUTTteSbGEsymkrqhAzqKCkzMeE+vw/J0IgvH/I2fBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HTRbCsXrT7v+DUwdMexnsiejJ6/ixIm7IXv+9vCLp/4=;
 b=kWFK7AvkcpRltAG247/SEofuIysahlrvq4TtmOFgOchZEoWWszL3dFPUbaUHxxuwawcYZlE11yDUdB1/FM92fyQKpU1JB+rsvy04i4UvgPcR2XWBnJE3F3rQ/Sn0eV9Wp0eMcnarootnPDkh/ncmg++OB/avFSkbmuHF8w//Snc=
Received: from DM2PR03CA0030.namprd03.prod.outlook.com (2603:10b6:5:385::37)
 by SJ0PR12MB6757.namprd12.prod.outlook.com (2603:10b6:a03:449::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:29:50 +0000
Received: from CY7PEPF000000EE.namprd04.prod.outlook.com
 (2603:10b6:5:385:cafe::16) by DM2PR03CA0030.outlook.office365.com
 (2603:10b6:5:385::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 21:29:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000EE.mail.protection.outlook.com (10.167.247.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:29:48 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:29:48 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH 1/2] drm/amdkfd: fix CREATE_QUEUE on a released process
Date: Wed, 9 Dec 2026 16:29:35 -0500
Message-ID: <20261209212936.1896434-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EE:EE_|SJ0PR12MB6757:EE_
X-MS-Office365-Filtering-Correlation-Id: 319494f9-876f-4adb-3796-08df563b8da3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|5023799004|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 1S2NhDOKOaL/RtNXkc62Tgf/RJZeFdkOYsN0BjPzPjQZxsD0niVNPVP1tSy/CRPJ2sA3y8Ai1zwQdB7SqDsHqM6ALyecF2Z4WiAjTgO2aBdfjxSLo9zykNtkC73cEbv8bfn8kszb8gXbux+8hA5yleCXgBj2L1M8o57RnPnxJXZLxfL4AsDrwkZJMm012NkmDqvEkEEqD0+9GvW2AnVZIH8AHeBFykabVGNF7MGMexHwOQOgLeGdXDt5fX+GpWGw6pB9POtzlyng+zVLTldPz/t3l4TmA/fsZz5BSC1Sqmv1EXUtzpC7+QPjzI5gEVLSChwqtZy69zANwOGWPxLAYB4Dgo0CsJOci7Tr/mAlAyOaP5YG4tpZ2x0Ja47OP0JOqvnq0uaf5LScG3FuT754TFfAe/kXZB7gNqNtZKPChJ8BxHm/0Pan76WkV+exB2gt8lZQPbELioFRFJrDn7n4vh6Vrh/TD17pIeA0g1WxC4nbllnbgajkI1uQAZMGngGPfa5km9qQeQqnwWarvMAzFegpKiuRSWuP7509y31jKWUBhzp413nHaeTgAVDO3OeUWlqC0C+1ExhfEHFE+47ffLjaj2mhdNXI1o9AGwQ2FdnALWbKSWti/mmrlwm09VFBgmVN2BwOPagWHVCri8uC6qiAKIsMJ2XCkU3bIOMe0p0ygk6JRadLItZTfJXqxcymm1opJTqCg/6GVI5Kerb21g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(5023799004)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gpG0HKYD9r6ZX9giiBF/vEBbl6PeKmVznAwfeDC3lex2u5SXSjNuXKaNuVa2/ykO9siEPAVekzYYCJ3/EH2Fn/oIIAfQu4b6BOxqTHDIrzXuIN+dAMVQ9pEhZKuiurXmVyb+ciFel6D4cid7LcBjN/P4V1J+4FAMTh4YP6zjd6s0wv/v9dHK+Ub+SoG5HM32nDxN+3O03n/at7dkq47aC2qYaXxZmsFM6YA1LJSDfcQ/D0CGyd0gIDZxUyMvWZgtlSqHs1+XHAxCWJ96+h8Rs+nBtBQsFzHLpOTziCNu15FljmP9zNDZWkKIozzp6xtzO2dVK60NVFn1FG2ltSa+IkQd1XkqqpLZCW39kSDLmoMYNM0/TiWjsatui0h9kTNjzmJHZ4gxf4gZFr8eZTqcTfTXtfiKLWU6YRnshMpyKP9an315Ft4SyHAhnU3IiSB6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:29:48.8354 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 319494f9-876f-4adb-3796-08df563b8da3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6757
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

After execve() by the group leader, an open /dev/kfd fd stays valid,
but the MMU notifier release has already destroyed the process queue
manager and set p->mm to NULL. kfd_ioctl() only checks the group
leader, so AMDKFD_IOC_CREATE_QUEUE reaches find_available_queue_slot()
with a NULL queue_slot_bitmap and oopses with p->mutex held. The
mutex is never released, and the release worker can block on it.

Refuse ioctls and mmap on a process whose mm has been released. Take
p->mutex in the release path around the queue teardown and the
p->mm = NULL store. CREATE_QUEUE re-checks p->mm under the mutex, so
a queue cannot be added after the teardown. pqm_create_queue() also
returns -ENODEV when the slot bitmap is gone, which covers both the
normal slot allocation and the CRIU restore path.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      | 26 +++++++++++++++++++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c      | 13 +++++++++-
 .../amd/amdkfd/kfd_process_queue_manager.c    |  7 +++++
 3 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 345e46b7cf1d7..a455c897906a6 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -401,6 +401,17 @@ static int kfd_ioctl_create_queue(struct file *filep, struct kfd_process *p,
 
 	mutex_lock(&p->mutex);
 
+	/*
+	 * The MMU notifier release destroys the queue manager and clears p->mm
+	 * under p->mutex. The p->mm check in kfd_ioctl() is done without the
+	 * lock, so the release may have run since then. Check again with the
+	 * lock held and refuse to create a queue on a released process.
+	 */
+	if (!p->mm) {
+		err = -ENODEV;
+		goto err_pdd;
+	}
+
 	pdd = kfd_process_device_data_by_id(p, args->gpu_id);
 	if (!pdd) {
 		pr_debug("Could not find gpu id 0x%x\n", args->gpu_id);
@@ -3744,6 +3755,17 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 		goto err_i1;
 	}
 
+	/*
+	 * The address space of this process has been torn down (MMU notifier
+	 * release) and its queue manager has been destroyed. The fd can stay
+	 * open across execve() of the group leader, so refuse the ioctl.
+	 */
+	if (!READ_ONCE(process->mm)) {
+		dev_dbg(kfd_device, "KFD process address space already released\n");
+		retcode = -ENODEV;
+		goto err_i1;
+	}
+
 	/* Do not trust userspace, use our own definition */
 	func = ioctl->func;
 
@@ -3864,6 +3886,10 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 	if (process->lead_thread != current->group_leader)
 		return -EBADF;
 
+	/* Same as kfd_ioctl(): the context is dead once its mm is released */
+	if (!READ_ONCE(process->mm))
+		return -ENODEV;
+
 	mmap_offset = vma->vm_pgoff << PAGE_SHIFT;
 	gpu_id = KFD_MMAP_GET_GPU_ID(mmap_offset);
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index a5ec822077b61..5cd496859f900 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1500,6 +1500,15 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 		srcu_read_unlock(&kfd_processes_srcu, idx);
 	}
 
+	/*
+	 * Hold p->mutex so that an ioctl on a file that survived execve() of
+	 * the group leader (e.g. CREATE_QUEUE) either completes before the
+	 * queues are torn down or sees p->mm == NULL afterwards. Otherwise it
+	 * could use the queue manager that pqm_uninit() destroys, or add a
+	 * queue that nothing will ever remove.
+	 */
+	mutex_lock(&p->mutex);
+
 	/*
 	 * Dequeue and destroy user queues, it is not safe for GPU to access
 	 * system memory after mmu release notifier callback returns because
@@ -1517,7 +1526,9 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 	}
 
 	/* Indicate to other users that MM is no longer valid */
-	p->mm = NULL;
+	WRITE_ONCE(p->mm, NULL);
+
+	mutex_unlock(&p->mutex);
 
 	if (p->context_id == KFD_CONTEXT_ID_PRIMARY)
 		mmu_notifier_put(&p->mmu_notifier);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index 6a9d7d31c8d43..1585c84f2774d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -378,6 +378,13 @@ int pqm_create_queue(struct process_queue_manager *pqm,
 	if (pdd->qpd.queue_count >= max_queues)
 		return -ENOSPC;
 
+	/*
+	 * pqm_uninit() frees the queue slot bitmap when the process address
+	 * space is released. Do not touch the bitmap after that.
+	 */
+	if (!pqm->queue_slot_bitmap)
+		return -ENODEV;
+
 	if (q_data) {
 		retval = assign_queue_slot_by_qid(pqm, q_data->q_id);
 		*qid = q_data->q_id;
-- 
2.43.0

