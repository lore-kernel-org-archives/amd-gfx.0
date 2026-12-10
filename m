Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E0E606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 22:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uc/tVblY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87F29112F54;
	Thu, 10 Dec 2026 22:05:47 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010035.outbound.protection.outlook.com [52.101.56.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1038B112F54
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 22:05:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E+E+p63Pl8zV7tU1wrRHH/oBguD/RgvlhmKr168V79ZssLWBFT/67B1bKLdo34Xe2shAkrXw7xWqOSzL69T+6Wc7BOgNc+auHvMIlydfFdf5UVQY1Q4zNFz+9iod+wwQl44RPUHakl3MwjO43Mi0JX7raSeg4BcCKXjyaBrargXF2ffsz/JrzHU3Gf+xvZhuyttKyx75etRmgFvCDhqZSyuRwN4U9ha20hEHi2QY7wFlFE2R1VQxBZEV0O/PqXf4eQ//Od+bSguweXpvaQPNhvwJJ1J3J/3bLjC7wlNiOACxWCiPSvbxJLccHAbjhYVe7Gpcvc4BXZC57fKbOglBuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rA/bqsAMmjAkrnC1YZ0JABvQFEYF4/53MdMCVxIo/Mo=;
 b=M8frtGTRoHVUFovlfWgRErLBkF4ZoVNv9e6kDLYgTp6xH73Sc8xlETj00LVN1ldScupsrpcetaO/q/UDXWZoGr5O1SWQLsSN6sioh3eurErxN3CgAV+zKaUqV4aAeRpRr8fKVVzfPfJMyxTlPSA9opcxt/AHPILsvp6Qplw2UY3vVS2Y5ynZ9Yo+h+VIsOFzI06xv7XiT1Wz859jCM65NlA/tBD08EshFzZP7dYIEWw5PxGhYTTZzrgrAv6izPzJsftRzn9XMv9DWR1HzLp3erwzHYMxF/3aEH0l9ocAtHfPUjoG7PzBgHR6+EbBA2Fj4MyaPmhQZKmr0QcMnHyEjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rA/bqsAMmjAkrnC1YZ0JABvQFEYF4/53MdMCVxIo/Mo=;
 b=uc/tVblYhKVvRdc9qh7A1oTxWhZdnupowxUhRmq3vVADwUdeznQOPlWxotp9zZsn2vy71bSjRWLqUhzTOoEbGPDdTkJmC8XsBs+umMpE1x6R5AiwGeOmEdizjF4yjWWoI2vGoB9FB763G8f2R4AkIHT3yB/O7njBW+KXRKpOsNk=
Received: from CH0PR04CA0009.namprd04.prod.outlook.com (2603:10b6:610:76::14)
 by IA0PPFFEC453979.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::beb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 22:05:27 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::42) by CH0PR04CA0009.outlook.office365.com
 (2603:10b6:610:76::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 22:05:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 22:05:26 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 16:05:26 -0600
Received: from work-495456.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 16:05:26 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.kuehling@amd.com>,
 <christian.koenig@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <jamesz@amd.com>
Subject: [PATCH 1/2] drm/amdkfd: take a process reference for the duration of
 an ioctl or mmap
Date: Thu, 10 Dec 2026 17:05:24 -0500
Message-ID: <20261210220525.2799542-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|IA0PPFFEC453979:EE_
X-MS-Office365-Filtering-Correlation-Id: fb9df59f-aaa8-4f89-e7a5-08df5709b24b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|36860700016|1800799024|10067099003|261021123027099003|261022105027099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|18002099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: K+o4lqYwnM7Im6xHRLlHUSt1dvNHhw0f42Zs3NKmNdLT5iFgQa8PlajGL+ZmlFxnSngGWnGU3uBd4AFZbN6GoUzTCikFCgPDbpqn86+lNLvedPxQVBcUaXmVuSEAlRay1tYg0jKnaLhFWjn/x5CoAyhSrLppno7JpLiFPRJiYBOiHTnrJll1cXCF3QaVxXUMgRCHKqlJbH5xq/q177R7MtvqU+4p7RuQxG7heT+J9ErnXPssVOf8HWvXoMmtI7F9Bpd/axSD61GRjk5wUHqtcI0NihKhj3k9TFMNWYLkI9VLzREoYd1/NNqN3U33vAV7mXm4g7us0P+w0YktqNXqPjdtjGEfUvz8gC5lg5pJm2DF79SJXd4HvjvFIs5gmYCHChMxrSdnTPF9yZgnvvJv9nDSZPqojmP4UyBq4zPFnsT25mM7tNlevpB0UzcJKszPuylkGokOwbzKD+gGfaqb0bTvSoUYbHxUjZJWWdnx4l1XJ+1UiOQp9E//7dX+aba1XxiUa6u9+w19kCIvcBv1n/VCt40ANPY4/OIp522wzPwvnMqY8LUreSXIEdPeM0xVO+YgWniIfQyNoTDKCEEmP0IwJe+eDbGRfC9rOEsWWSK5bzNpbp7y30tP9NucVNgTxR3kbPpI2ycnfRWAF9y++hTRRefi4xEYaDlhMlK/67gNsC/WheSMsmKrA/8dlPtapwJhFk0L2Gdn1g6vnPbw8A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(10067099003)(261021123027099003)(261022105027099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(18002099003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DmqJNlRPyNacmRKWnGxf6Bn6UPfM9sPFiGUceh/txRu4g1561as6gpplX8AhdsbO7WUNGIDrZbTjEUYhwIyY9ksgfMki/O1B9Dolg2RPuQ6k2rth4qOJVhU+gNUlGhXrWKq0igpeXvdE6dOPjK5Nq9eBOGwGm6gcPeEUCCTZ8841/fVC/1emb0KgWdr/By+Y7mUlxKFw5LSELA7yvfQJevom314Bvc60s6qmYs1NWYaMid2NLBtmBy4Sd7rHD5/D3rZBf7+2uwxky23th1YoVpDmx8awpKbO3K2JHeDfebidN7cPxl5+a0EaO/btsDbz7zQtvg0H5N4I57O+HBT6M7vjM6CuRFocKvu+fSky6gjP54vM7Ypxrh7ReIbMnWZhN8JPm+9UpmzeJsht+HYHXsjcvO9xxe4784HdnnBmzyGgjzoxA/VWPiUO/DYixRm3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:05:26.7121 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb9df59f-aaa8-4f89-e7a5-08df5709b24b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFFEC453979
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

Each open of /dev/kfd takes a reference on the primary kfd_process and
stores the pointer in filep->private_data. kfd_ioctl() and kfd_mmap()
rely on that reference: they use the pointer without taking a reference
of their own.

AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data with the new
secondary kfd_process and drops the reference of the file on the
primary right away, without waiting for other threads that are in an
ioctl on the same file and still use the primary.

As long as the address space of the primary is alive, its mmu notifier
holds a second reference and nothing is freed. That reference is
dropped when the address space is released, for example by an execve()
of the thread group leader. A file that was not closed on exec then
holds the last reference, and two threads of the process can do:

  thread A                          thread B
  ioctl(fd, ...)
    process = filep->private_data
    copy_from_user() sleeps
                                    ioctl(fd, AMDKFD_IOC_CREATE_PROCESS)
                                      filep->private_data = secondary
                                      kfd_unref_process(primary)
                                        kfd_process_wq_release()
                                        (queued on kfd_process_wq)
                                          kfree(primary)
    func(filep, process, kdata)
      use after free

The secondary kfd_process can be created because the process opened
/dev/kfd again after the execve(), which gave its new address space a
primary kfd_process to allocate the context id from.

The address space can also go away under a caller that doesn't live in
it: the ptrace parent of the process is allowed to use the ioctls
flagged KFD_IOC_FLAG_CHECKPOINT_RESTORE on the file. When the traced
process replaces the primary kfd_process and then exits, the primary is
freed while the tracer can still be in an ioctl on it.

Take a reference on the kfd_process in kfd_ioctl() and kfd_mmap() and
hold it until they are done with it. The kfd_process read from
filep->private_data can lose its last reference before the caller got
its own, so read the pointer and test the reference counter under
rcu_read_lock(): kfd_process_wq_release() already waits for an RCU
grace period before it frees the structure. A reference counter that
dropped to zero means that the pointer has been replaced, so read it
again.

kfd_ioctl_create_process() read filep->private_data outside of
kfd_processes_mutex to check it for NULL. It is never NULL for an open
file, and the read would race with the store of another thread now.
Drop it, the check under the mutex is the one that matters.

Fixes: cc6b66d661fd ("amdkfd: introduce new ioctl AMDKFD_IOC_CREATE_PROCESS")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 72 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |  5 ++
 2 files changed, 66 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 345e46b7cf1d..9ae6ff23b88b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -223,6 +223,34 @@ static int kfd_open(struct inode *inode, struct file *filep)
 	return 0;
 }
 
+/*
+ * Get the kfd_process of an open file, with a reference on it that the
+ * caller has to drop with kfd_unref_process().
+ *
+ * The reference of the file is not enough to use the kfd_process:
+ * AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data and drops the
+ * reference of the file on the replaced kfd_process, while other threads
+ * can be in an ioctl or mmap on the same file.
+ *
+ * The replaced kfd_process can lose its last reference right after the
+ * pointer was read here. kfd_process_wq_release() waits for an RCU grace
+ * period before it frees the structure, so the reference counter can be
+ * tested under rcu_read_lock(). When it already dropped to zero,
+ * filep->private_data has been replaced: read it again.
+ */
+static struct kfd_process *kfd_file_get_process(struct file *filep)
+{
+	struct kfd_process *process;
+
+	rcu_read_lock();
+	do {
+		process = READ_ONCE(filep->private_data);
+	} while (process && !kref_get_unless_zero(&process->ref));
+	rcu_read_unlock();
+
+	return process;
+}
+
 static int kfd_release(struct inode *inode, struct file *filep)
 {
 	struct kfd_process *process = filep->private_data;
@@ -3351,7 +3379,7 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
 	struct kfd_process *process;
 	int ret;
 
-	if (!filep->private_data || !p)
+	if (!p)
 		return -EINVAL;
 
 	/* Each FD owns only one kfd_process */
@@ -3370,7 +3398,8 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
 		return PTR_ERR(process);
 	}
 
-	filep->private_data = process;
+	/* Pairs with READ_ONCE() in kfd_file_get_process() */
+	smp_store_release(&filep->private_data, process);
 	ret = kfd_debugfs_add_process(process);
 	if (ret)
 		pr_warn("Failed to create debugfs entry for the kfd_process, ret = %d\n",
@@ -3383,7 +3412,9 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
 		pr_warn("Failed to create sysfs entry for the kfd_process");
 
 	/* Each open() increases kref of the primary kfd_process,
-	 * so we need to reduce it here when we create a new secondary process replacing it
+	 * so we need to reduce it here when we create a new secondary process replacing it.
+	 * Threads that are in an ioctl or mmap on this file hold a reference of their own,
+	 * see kfd_file_get_process().
 	 */
 	kfd_unref_process(p);
 
@@ -3692,7 +3723,7 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
 
 static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 {
-	struct kfd_process *process;
+	struct kfd_process *process = NULL;
 	amdkfd_ioctl_t *func;
 	const struct amdkfd_ioctl_desc *ioctl = NULL;
 	unsigned int nr = _IOC_NR(cmd);
@@ -3729,7 +3760,11 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	 * that opened /dev/kfd can use the file descriptor. Child
 	 * processes need to create their own KFD device context.
 	 */
-	process = filep->private_data;
+	process = kfd_file_get_process(filep);
+	if (!process) {
+		retcode = -ESRCH;
+		goto err_i1;
+	}
 
 	rcu_read_lock();
 	if ((ioctl->flags & KFD_IOC_FLAG_CHECKPOINT_RESTORE) &&
@@ -3809,6 +3844,9 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	if (kdata != stack_kdata)
 		kfree(kdata);
 
+	if (process)
+		kfd_unref_process(process);
+
 	if (retcode)
 		dev_dbg(kfd_device, "ioctl cmd (#0x%x), arg 0x%lx, ret = %d\n",
 				nr, arg, retcode);
@@ -3849,18 +3887,14 @@ static int kfd_mmio_mmap(struct kfd_node *dev, struct kfd_process *process,
 				vma->vm_page_prot);
 }
 
-static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
+static int kfd_process_mmap(struct kfd_process *process,
+			    struct vm_area_struct *vma)
 {
-	struct kfd_process *process;
 	struct kfd_process_device *pdd;
 	struct kfd_node *dev = NULL;
 	unsigned long mmap_offset;
 	unsigned int gpu_id;
 
-	process = filep->private_data;
-	if (!process)
-		return -ESRCH;
-
 	if (process->lead_thread != current->group_leader)
 		return -EBADF;
 
@@ -3892,3 +3926,19 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 
 	return -EFAULT;
 }
+
+static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
+{
+	struct kfd_process *process;
+	int ret;
+
+	process = kfd_file_get_process(filep);
+	if (!process)
+		return -ESRCH;
+
+	ret = kfd_process_mmap(process, vma);
+
+	kfd_unref_process(process);
+
+	return ret;
+}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index a5ec822077b6..3723db7fcf83 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1380,6 +1380,11 @@ static void kfd_process_wq_release(struct work_struct *work)
 	/* Signal the eviction fence after user mode queues are
 	 * destroyed. This allows any BOs to be freed without
 	 * triggering pointless evictions or waiting for fences.
+	 *
+	 * The grace period is also what lets kfd_file_get_process() test the
+	 * reference counter of a kfd_process that was replaced on its file:
+	 * it must start after the last kfd_unref_process(), which queued this
+	 * work, and end before the kfree() below.
 	 */
 	synchronize_rcu();
 	ef = rcu_access_pointer(p->ef);
-- 
2.56.1

