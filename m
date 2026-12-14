Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B1B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UUZbqq78
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9453F10F676;
	Mon, 14 Dec 2026 13:56:47 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012045.outbound.protection.outlook.com [52.101.43.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74A3310F676
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:56:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HA5DjjQCOQk4XEZo5dhl2DuCs+oVrxloWiqfP47V8NwN+zB4v/zmKVVSvUmNDf0BpkSC8AFO0pMGQMihkKr3tOlxtkyaYpY/5X9+AAxg1PvE00I4/fWSVRfz7oiErk3p6Jjl6EzIOFkbKtOiJlEB7QLU78kOVe5SQ6qGJ2nI4ZTCwSdIASCnMaWJYX6c50ovK6Ygc5Ph6DCwVwrMZJjplzQuzfjKDCZ+TVtEqttaVwYq0FpYocBKS4ILtiUTNG5VrfzFrS+kUqPvPhg9kjcBPyqih+FW/3DXZiutDDELDxgZJCViNL8vW31o64gMqP0pyYlVGgGyMMINFV1ekRR0Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0TRiUi4+5UnZyAUYjwR6DIxn6Ks9uZhV2A8s4Fq/tIk=;
 b=lVrWOLB+j6F6IKW8ZgzYYrQCJYIT1Tju4hEZZttOQonQe7O5oSK1AXPRAijhAeibp5dc6AdtkFYj0C2CVcnCSA+MRziIV3EsRmgLKCkB5hLoEppAv5zy0Z58d716o+6mcE16HA2GC9N+SOc2cA/6C8BKd75e+ksPYYgapVF8AIuIUt3jMVR0NpPqQun+pBlQYl+IitkjBhtlqjr0ayN1L8nV0ImZgEooFTYW0cO1nsQ792mBWNpuwbVpIy97i8CzOL+DC3zYnJMFTxZR1x8bFTtgIu3mzxf3akJrEnIt9rC/yG3ysc13tMR/uimILOxhqkIJWHHWoV1rJQxUEHudSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0TRiUi4+5UnZyAUYjwR6DIxn6Ks9uZhV2A8s4Fq/tIk=;
 b=UUZbqq78hDov3ytnguv2ZoOPOx69enGZX/EUX5IitvgKns39pVz0VlkR5dZLbNYxjkMYFZ4avjS3gcFLwJllDhODHbnlFtzCjlYADzDt/4UoJgFP8I5UXyAeBNUscauI55urO7tgY70pa6FCy/ZXdGDZHL6QrQcLVkucv798LkY=
Received: from SJ0PR13CA0024.namprd13.prod.outlook.com (2603:10b6:a03:2c0::29)
 by PH0PR12MB999088.namprd12.prod.outlook.com (2603:10b6:510:38d::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 13:56:35 +0000
Received: from SJ1PEPF000037AF.namprd03.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::25) by SJ0PR13CA0024.outlook.office365.com
 (2603:10b6:a03:2c0::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Mon, 14
 Dec 2026 13:56:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037AF.mail.protection.outlook.com (10.167.244.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 13:56:35 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 07:56:34 -0600
Received: from work-495456.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 07:56:33 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.kuehling@amd.com>,
 <christian.koenig@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <jamesz@amd.com>
Subject: [PATCH v2] drm/amdkfd: take a process reference for the duration of
 an ioctl or mmap
Date: Mon, 14 Dec 2026 08:56:33 -0500
Message-ID: <20261214135633.964946-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AF:EE_|PH0PR12MB999088:EE_
X-MS-Office365-Filtering-Correlation-Id: ccaba031-b16a-4cea-9880-08df59ea1101
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|11063799006|56012099006|18002099003|6133799003|10067099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 4YLibiGJiM1chxTfAxmmbrImfBbYYrUrTk3xKuBkJ2aht4sFV5zUydNzrRgr7XHC/hRpe94UkjdUENr5ROqjoN/orKs4N0U/LSMJKAvULGXXVcveCJFLJXQSCePemK+L3ERknyS68mhhDuaEljNdwA9go58FPPSh9wCDOJVnPGpF9YX8UvN6K7mFwbFMkotx0zwAC6tdDwgtwwLd/JKUuLxDeuOw9FMghAFFcSY75Tz2b3g1qxGMaNhw57FuIfG9+Z421RgUbf6Twi2zk4ZwggZnfbGMO5z3er7vYQiXCsMXXfUEei526YoEYjF1NiBGmo3ljIh0GIMoI276/wm5i8LvmtW985gbCAbOY3U8VPJxItxWAMBD1b5ZPYd/k1gzChycdMdnJJe2TIr95LzUthoVBtb6cZT/xDuMp7t5rdn3x2zc0Wh434FKZRzSsHHMIg/vC2EOL5e73/fLKsutRyg++aIhKjEYDc6lzKJfN90A8xsCh0tesn1FnpPn7Z/fnnTRhdzl4qt0aLppZ3eFc/zagS9OYWIWwXPgS/LAVylatvTBuQG6hQKi3r87tiEsc2wThmKJTak4P7LdAhVS4G6S1Fd3WXtqq7p+1cSH/KLf7pk1y+qoGCoeCMPtwMKAFCowonYyv0DAYEZSQMM9F7ThTU6Hq4E+Wm03AjuXEUcp8tIQKcSHz+NIz5oHHpes1Z3n+mXV6GEYbQi8Xz3kuQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(6133799003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2n36catgJjhPtBE6g3rHQeotiAufHI9R5K2gJHJrT+bTU9xMWnoqrwGtvpXLGH2LVGeQqRycZ1npDKaj3f/huEWg8U+9HzH3FBot603jrpa3ObroKcqCMaMNkEfrSEYDFsUPqzRWotxS/jXI42s4+2UTJkysyp+FGx4Gxwi5H0vUdu9RRvhXL7win4GhdeS+Y8hLTXVX1pN3WCGO4zvs9xOlqGLSMeN0BFqVOgEWeb6BC6JC7xUMREXO02ZwjBYz45Aq6K866O+4ghYOtO/RXF/bnOE5B8y62kozyap/rlAXGv+Awh18HfaNJgEsftdvHe0XTTcXZGk3aZl9SMUeyMTVjeASA1fNWBP5VIng7KbJ1R0pzQO7bnik1/+fom8FS+GcqP41MWcVo4AWI7SnjZn0Z8a93VjC+rraf8+QlD1b4O4glGUMjq5Q9P5BoKYi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:56:35.1707 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccaba031-b16a-4cea-9880-08df59ea1101
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999088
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_ioctl() and kfd_mmap() use the kfd_process stored in
filep->private_data without taking a reference of their own. They rely
on the reference that the file holds.

AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data with a new
kfd_process and drops the reference of the file on the replaced one. A
thread that read the old pointer before the replacement can be left
with a kfd_process that has been freed.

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
v2:
- Trim the commit message.
- Drop the second patch, it is not needed after commit 235add45a049.

 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 72 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |  5 ++
 2 files changed, 66 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index e1c79277e57b..734621d19594 100644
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
@@ -3816,6 +3851,9 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 	if (kdata != stack_kdata)
 		kfree(kdata);
 
+	if (process)
+		kfd_unref_process(process);
+
 	if (retcode)
 		dev_dbg(kfd_device, "ioctl cmd (#0x%x), arg 0x%lx, ret = %d\n",
 				nr, arg, retcode);
@@ -3856,18 +3894,14 @@ static int kfd_mmio_mmap(struct kfd_node *dev, struct kfd_process *process,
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
 	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
 	if (process->lead_thread != current->group_leader ||
 	    process->mm != current->mm)
@@ -3901,3 +3935,19 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 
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
index 7fc09674a3bd..6bf9d93ab512 100644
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

