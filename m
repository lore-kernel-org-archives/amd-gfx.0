Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51291606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2dKO3on/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9ADF10F02E;
	Mon, 30 Nov 2026 13:32:16 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010017.outbound.protection.outlook.com [52.101.61.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9B7A10F012
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Avm22tR8cDvSHzJednB9cmu+ca+rFDCkhqOsa1ercl/bZlu+vtIZPynR5gIcuMJF9pCryKuHL5jnodlNgDJ5f5YodDLly9MCWeNdLke4IClEFKzN9qHShDlncJNCIh2r18K/oShltT4YE3nJ3TXv1/gDAfct/GvpWTczSeKDNUZkGvWg22hcpio3OrTz8kLrodW83KJaLrQBCFg7vzaDPFgi/6CdZTHJG61xpaTh6DzUdNLf7a6ftmBTJuvmIu7XUIt0wS39Ecy+eYc0q11NBu/s5CFPpgh/poAENzl/GU8l8BhjBNTtQyoULGpjs2KQ5YsyqeVgPQg2cb2TXAUoVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2UrVFHaitpCas9rxmHtVWpsTS6NYf2sKAhdVF+wNIhY=;
 b=qVns96v6FTxtgDgRf86zv+FFqe2WkMGLvOlmfcw0kBFvi9XiCSrXMjh/NTLmBbuuZ4tyECzCs1wSVd0iccaVovX6QNgyzjGBdbngtwVy62Ai6miUWK7LI1aQBYV0gAqkLp0Xv7MsflqbI2YTzN02Dy955oEzvBoWc25QwgbHcBh6xBLJfHZuybSNwTvbWWFumwf2B5+MBLvPUBZQDGEv9VEAD1gSKJIAfE25xa1DYTnmjhStmh8JQRHlseZDP0WDeLUGBlIBVkZjGK/MKKR7nEV5LGo4hxFoe8d71kz7Jq9XCRuht6OjXdcIiHCH18qsSPSs+dWv7SiOvpJvfy5Pfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2UrVFHaitpCas9rxmHtVWpsTS6NYf2sKAhdVF+wNIhY=;
 b=2dKO3on/hjACWd7M3307WKjl4XsjvZjsF/z/RmZcScgnRKhqa+n3cRQrNZmdYMNkrSfoBHPoQj2QWfVk1/xbcBhtw2zcfF8sgVD1fIPh1eI7Vmlh/DWMcTTSb/9Rj0XxoEiKOMD/CgYa1ABTw06bGoi2OTGb2pUpf6ikUqNr1WY=
Received: from PH8P221CA0057.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::12)
 by BN7PPF2E18BD747.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6ca) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:44 +0000
Received: from SJ5PEPF0000020A.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::5f) by PH8P221CA0057.outlook.office365.com
 (2603:10b6:510:349::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF0000020A.mail.protection.outlook.com (10.167.244.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:43 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:43 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 24/28] drm/amdgpu: add host trap PC sampling
Date: Mon, 30 Nov 2026 08:31:13 -0500
Message-ID: <20261130133117.3281156-25-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF0000020A:EE_|BN7PPF2E18BD747:EE_
X-MS-Office365-Filtering-Correlation-Id: 310427c3-4610-4629-f371-08df4ee6462e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: /TRsKe9onTrifUZB/4EaqQTMYk8t/ZkjiLtKY/0T95n/s9DXJ3SxU7PTjbZWJpxebJAHdX1zZcqzKMFEMRXApxcoi5BXvHf0TTlWu67Qkaik0OZXSspZ6YnOxVAwrJkBtEQ5ZXtVCCsTxk3Un0CkTWMciSqfMoG+Jojr3LBel+UTEgyXA5NiZHdHhdI6PF2ZR1zMdIGzkf6XCrww48CKv3rER8GszvAYLvzFbKatlZ2KAIIQaeT60sLe9+wkuFm6Kokr7q4rU9nR9+6c6p++Mq5u6YnYLP9DdB8dZlFI0HY+0T6Y3/ULR8dFan7Sh2dp+0YmiqzKPMFoIXWLz0buOQ2araU9tZDNuBs0jT7xfF4ljnV7pkcgJINGElSA1/WkF0at1K3U0IwT7lGAQyuI2jXWmYs+OVOTHN7tx+fB7LA5myM5ppf9doErg6A3glaJKLHwpSPfHoXm9GsIp9N/oVNzFFxrwbwaSqtUJoGM2SsKRTsUaKZdHv+a2C6jrLwh4aCOhbUmBiBxYyqfXVNt4ywLKxMBCwx4HGu8Xc8aXbUl0iYZDR0ckBk3Oji0dtNbrdjWcDSVYc6rcwKNIQgympa+feECymfQdDwwBlVDYxzusj/OGCFr1ricPVeYSLgMT5TLcBPd/IVTk3NpoypxAAZaEfAngs7iWZKYrV+Pf+yOUiydc9YwTOfHZ/Qx2qQ1bKihjg53CPs9yv8GqvYB3A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HPnp4+urlFBttX/LftJQXi/9IURn2sZ6hKuLrdzE5p/flvcExpqfY42KthGCJrDlhBoMnvmhjbBbGc07TRUIAdxMfofAf3dsCXfevRqSDAGcHv+nBOALswswSYCvF3TxG1DR4ZEtmlV6OqL7fRON73tNj6OT9y0IytIgTaHwb4AwlHypG7+0uQraGdQ4DGH7jz02GQQjpFXrIUTaVVFCGY69eQTzf7nwVXFaYkPyeGbBIMlaNGLSGiCYAnI+HzaDdh4S4jdrV4jF7xHLCWJpV4hjQiTl8b9eUmyI3UDGozxbBz9Q/yvMOsg/Z4JNf4xxCDWx6irR6JAsXGQWQgQUvZ/49NS8Xtzjs2xoRh4xvVBgT7/jaX8+g6K3Wphn9UIzu30S5789FAisRTM9wxfisVFWH/ztLB1PIC/Q+dVxot9V3USL1fAP4LhUQJa+zg6H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:43.5839 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 310427c3-4610-4629-f371-08df4ee6462e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF0000020A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF2E18BD747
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

Add the host trap method to the sessions that can be started.

While a session is started on an XCP, a kernel thread sends one host
trap per sampling interval to each GFX instance of the XCP, for one
wave slot, and moves on to the next slot. The trap is broadcast to the
waves of all processes; only the trap handler of a file that has the
host trap flag set records the PC, so one trap serves all the started
sessions. One runtime PM reference is held while the thread runs. The
GFX instances are those found when the first session is started.

Add the hw_fini callback, which stops the thread. The sessions stay
created and can be started again. hw_fini cannot clear the flag of a
file; the file's next STOP does, returning -EALREADY.

Stopping the thread needs no access to the hardware, so file_release
stops the sessions of a file whatever hw_accessible says.

The PC sampling revision becomes 1.1.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c   | 235 +++++++++++++++++-
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h   |  15 ++
 2 files changed, 239 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
index ecd081ed22ab..aec566ff16bc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
@@ -23,9 +23,13 @@
  */
 
 #include <linux/errno.h>
+#include <linux/hrtimer.h>
+#include <linux/kthread.h>
+#include <linux/ktime.h>
 #include <linux/limits.h>
 #include <linux/mutex.h>
 #include <linux/pm_runtime.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/xarray.h>
@@ -39,9 +43,10 @@
  * PC Sampling revision change log
  *
  * 1.0 - Initial revision
+ * 1.1 - Support gfx12_0_0, gfx12_0_1 and gfx12_1_0 Host Trap PC sampling
  */
 #define AMDGPU_IOCTL_PCS_MAJOR_VERSION	1
-#define AMDGPU_IOCTL_PCS_MINOR_VERSION	0
+#define AMDGPU_IOCTL_PCS_MINOR_VERSION	1
 
 /* A sampling session, created by AMDGPU_PCS_OP_CREATE */
 struct amdgpu_pcs_session {
@@ -385,7 +390,7 @@ static int amdgpu_pcs_destroy(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
  *
  * The flag is per file. START sets it; STOP, or a START that fails, clears
  * it when the file is left without a started session of the method, both
- * under amdgpu_pcs_mgr.op_lock.
+ * under amdgpu_pcs_mgr.op_lock. hw_fini leaves it to the next STOP.
  */
 static int amdgpu_pcs_set_trap_flag(struct amdgpu_device *adev,
 				    struct drm_file *filp, u32 method,
@@ -468,8 +473,142 @@ static void amdgpu_pcs_remap_queues(struct amdgpu_device *adev,
 }
 
 /*
- * Stop a session that is started. No method can be started yet. Called with
- * the lock held.
+ * One round of host trap sampling: trap one wave slot on each GFX instance
+ * that is sampled; the callback moves on to the next slot. The trap is
+ * broadcast to all processes, and only the trap handler of a file that has
+ * its host trap flag set records the PC. A failed trap does not stop the
+ * sampling.
+ */
+static void amdgpu_pcs_send_host_traps(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				       u32 *wave_slot)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	const struct amdgpu_gfx_pcs_funcs *funcs = adev->gfx.pcs_funcs;
+	int idx, inst;
+
+	for_each_inst(inst, pcs_mgr->hosttrap.base.inst_mask) {
+		/* Per instance: a GPU reset waits for one trap at most */
+		if (kthread_should_stop() ||
+		    !amdgpu_profiler_hw_enter(adev, &idx))
+			return;
+
+		/* Process context address 0: the waves of all processes */
+		funcs->trigger_host_trap(adev, 0, &wave_slot[inst], inst);
+
+		amdgpu_profiler_hw_exit(adev, idx);
+	}
+}
+
+/*
+ * The host trap thread of an XCP. Never exits by itself; stopped with
+ * kthread_stop() under the lock, which it therefore must not take.
+ */
+static int amdgpu_pcs_hosttrap_thread(void *data)
+{
+	struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr = data;
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	u64 interval_ns = min_t(u64, pcs_mgr->hosttrap.interval_us,
+				KTIME_MAX / NSEC_PER_USEC) * NSEC_PER_USEC;
+	u32 wave_slot[AMDGPU_MAX_GC_INSTANCES] = {};
+	ktime_t next;
+
+	while (!kthread_should_stop()) {
+		/*
+		 * Taken before the traps are sent, so that the time sending
+		 * them takes does not add to the sampling period
+		 */
+		next = ktime_add_safe(ktime_get(), ns_to_ktime(interval_ns));
+		amdgpu_pcs_send_host_traps(prof_xcp_mgr, wave_slot);
+
+		/* Sending can take longer than the interval: no sleep then */
+		cond_resched();
+
+		/* kthread_stop() wakes the thread up, so this ends promptly */
+		while (ktime_before(ktime_get(), next)) {
+			set_current_state(TASK_IDLE);
+			if (kthread_should_stop()) {
+				__set_current_state(TASK_RUNNING);
+				break;
+			}
+			schedule_hrtimeout(&next, HRTIMER_MODE_ABS);
+		}
+	}
+
+	return 0;
+}
+
+/*
+ * Stop host trap sampling on the XCP, if it is started, and drop its runtime
+ * PM reference. Needs no access to the hardware. Called with the lock held.
+ */
+static void amdgpu_pcs_hosttrap_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
+{
+	struct amdgpu_pcs_hosttrap *hosttrap = &prof_xcp_mgr->pcs_mgr.hosttrap;
+	struct device *dev = adev_to_drm(prof_xcp_mgr->adev)->dev;
+
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	if (!hosttrap->thread)
+		return;
+
+	/* Wait for the thread, so that a later start never finds it around */
+	kthread_stop(hosttrap->thread);
+	hosttrap->thread = NULL;
+
+	/* Asynchronous: this is also called on the suspend path */
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+}
+
+/*
+ * Start a host trap session; the first one starts the thread, taking
+ * *@thread from the caller and setting *@keep_pm_ref. Called with the lock
+ * held, after amdgpu_profiler_hw_trylock().
+ */
+static void amdgpu_pcs_hosttrap_start_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+					      struct amdgpu_pcs_session *session,
+					      u32 inst_mask,
+					      struct task_struct **thread,
+					      bool *keep_pm_ref)
+{
+	struct amdgpu_pcs_hosttrap *hosttrap = &prof_xcp_mgr->pcs_mgr.hosttrap;
+
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	session->started = true;
+	hosttrap->base.active_count++;
+
+	if (!hosttrap->thread) {
+		hosttrap->base.inst_mask = inst_mask;
+		hosttrap->interval_us = hosttrap->base.info.interval;
+		hosttrap->thread = *thread;
+		wake_up_process(*thread);
+		*thread = NULL;
+		*keep_pm_ref = true;
+	}
+}
+
+/*
+ * Stop a host trap session that is started; the last one stops the thread,
+ * which needs no access to the hardware. Called with the lock held.
+ */
+static void amdgpu_pcs_hosttrap_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+					     struct amdgpu_pcs_session *session)
+{
+	struct amdgpu_pcs_hosttrap *hosttrap = &prof_xcp_mgr->pcs_mgr.hosttrap;
+
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	session->started = false;
+
+	if (!--hosttrap->base.active_count)
+		amdgpu_pcs_hosttrap_stop(prof_xcp_mgr);
+}
+
+/*
+ * Stop a session that is started; the last one of its method stops the
+ * sampling. Called with the lock held.
  */
 static void amdgpu_pcs_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 				    struct amdgpu_pcs_session *session)
@@ -477,6 +616,9 @@ static void amdgpu_pcs_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr
 	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
 
 	switch (session->method) {
+	case AMDGPU_PCS_METHOD_HOSTTRAP:
+		amdgpu_pcs_hosttrap_stop_session(prof_xcp_mgr, session);
+		break;
 	default:
 		WARN_ON_ONCE(1);
 		break;
@@ -491,8 +633,11 @@ static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 	struct amdgpu_device *adev = prof_xcp_mgr->adev;
 	struct device *dev = adev_to_drm(adev)->dev;
 	struct amdgpu_pcs_session *session;
+	struct task_struct *thread = NULL;
+	bool keep_pm_ref = false;
 	bool keep_flag;
 	u32 method = 0;
+	u32 inst_mask;
 	int ret;
 
 	if (args->flags)
@@ -513,9 +658,10 @@ static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 		goto out_op;
 	}
 
-	/* No sampling method can be started yet */
-	ret = -EOPNOTSUPP;
-	goto out_op;
+	/* Before the flag is set: a failure then has nothing to undo */
+	ret = amdgpu_profiler_xcp_gfx_inst_mask(prof_xcp_mgr, &inst_mask);
+	if (ret)
+		goto out_op;
 
 	/* Flag first, without the lock: nothing is recorded until it is set */
 	ret = amdgpu_pcs_set_trap_flag(adev, filp, method, true, NULL);
@@ -523,9 +669,27 @@ static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 		goto out_op;
 
 	/* Prepared before the lock is taken again; dropped if not needed */
+	switch (method) {
+	case AMDGPU_PCS_METHOD_HOSTTRAP:
+		thread = kthread_create(amdgpu_pcs_hosttrap_thread, prof_xcp_mgr,
+					"amdgpu_pcs_%d_%u",
+					adev_to_drm(adev)->primary->index,
+					prof_xcp_mgr->xcp_id);
+		if (IS_ERR(thread)) {
+			ret = PTR_ERR(thread);
+			goto out_flag;
+		}
+		break;
+	default:
+		break;
+	}
+
 	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0)
+	if (ret < 0) {
+		if (thread)
+			kthread_stop(thread);
 		goto out_flag;
+	}
 
 	mutex_lock(&pcs_mgr->lock);
 
@@ -551,6 +715,11 @@ static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 	}
 
 	switch (method) {
+	case AMDGPU_PCS_METHOD_HOSTTRAP:
+		amdgpu_pcs_hosttrap_start_session(prof_xcp_mgr, session,
+						  inst_mask, &thread,
+						  &keep_pm_ref);
+		break;
 	default:
 		ret = -EINVAL;
 		break;
@@ -560,8 +729,12 @@ static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 out_unlock:
 	mutex_unlock(&pcs_mgr->lock);
 
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+	if (thread)
+		kthread_stop(thread);
+	if (!keep_pm_ref) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
 
 out_flag:
 	/*
@@ -615,7 +788,10 @@ static int amdgpu_pcs_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 		else
 			ret = -EALREADY;
 
-		/* Another started session of the file needs the flag */
+		/*
+		 * Unless another started session of the file needs the flag.
+		 * Also clears the one hw_fini left for a session it stopped.
+		 */
 		clear_flag = !amdgpu_pcs_file_started(pcs_mgr, filp, method);
 	}
 	mutex_unlock(&pcs_mgr->lock);
@@ -708,12 +884,48 @@ static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 	return 0;
 }
 
+/*
+ * Stop the sampling for all the sessions on the XCP; they stay created and
+ * the files keep their PC sampling flag, see amdgpu_pcs_set_trap_flag().
+ * Returns true if a session was started.
+ */
+static bool amdgpu_pcs_hw_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			       bool hw_accessible)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_pcs_hosttrap *hosttrap = &pcs_mgr->hosttrap;
+	struct amdgpu_pcs_session *session;
+	unsigned long trace_id;
+	bool stopped = false;
+
+	mutex_lock(&pcs_mgr->lock);
+	if (hosttrap->thread) {
+		stopped = true;
+
+		xa_for_each(&pcs_mgr->sessions, trace_id, session)
+			if (session->method == AMDGPU_PCS_METHOD_HOSTTRAP)
+				session->started = false;
+
+		hosttrap->base.active_count = 0;
+		amdgpu_pcs_hosttrap_stop(prof_xcp_mgr);
+	}
+	mutex_unlock(&pcs_mgr->lock);
+
+	return stopped;
+}
+
 static void amdgpu_pcs_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 {
 	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
 	struct amdgpu_pcs_session *session;
 	unsigned long trace_id;
 
+	/* hw_fini never ran, as after a failed probe: trigger no suspend */
+	if (pcs_mgr->hosttrap.thread) {
+		kthread_stop(pcs_mgr->hosttrap.thread);
+		pm_runtime_put_noidle(adev_to_drm(prof_xcp_mgr->adev)->dev);
+	}
+
 	/* file_release has destroyed the sessions: only guards against a leak */
 	xa_for_each(&pcs_mgr->sessions, trace_id, session)
 		kfree(session);
@@ -750,6 +962,7 @@ static void amdgpu_pcs_file_release(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr
 const struct amdgpu_profiler_funcs amdgpu_pcs_profiler_funcs = {
 	.name = "PC sampling",
 	.init = amdgpu_pcs_init,
+	.hw_fini = amdgpu_pcs_hw_fini,
 	.fini = amdgpu_pcs_fini,
 	.file_release = amdgpu_pcs_file_release,
 };
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
index d501db308300..8ac54f213349 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
@@ -31,19 +31,34 @@
 #include <drm/amdgpu_drm.h>
 
 struct drm_file;
+struct task_struct;
 struct amdgpu_profiler_funcs;
 
 /* What the sessions of one method share on an XCP; under amdgpu_pcs_mgr.lock */
 struct amdgpu_pcs_method_state {
 	/* the number of sessions */
 	u32 use_count;
+	/* the number of sessions that are started */
+	u32 active_count;
 	/* the format of the sessions; all zero while there is no session */
 	struct drm_amdgpu_pcs_sample_info info;
+	/*
+	 * The logical GFX instances that are sampled. Set before the method is
+	 * started; the host trap thread reads it without the lock.
+	 */
+	u32 inst_mask;
 };
 
 /* Host trap sampling on an XCP: a kernel thread sends the host traps */
 struct amdgpu_pcs_hosttrap {
 	struct amdgpu_pcs_method_state base;
+	/*
+	 * Sends the host traps. Not NULL while sampling is started, and a
+	 * runtime PM reference is held then.
+	 */
+	struct task_struct *thread;
+	/* the sampling interval of @thread; set before it is woken up */
+	u64 interval_us;
 };
 
 /* The PC sampling state of one XCP */
-- 
2.56.1

