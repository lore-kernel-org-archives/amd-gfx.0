Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16181606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wdNRaFqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 845DF10E047;
	Mon, 30 Nov 2026 13:31:53 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011015.outbound.protection.outlook.com
 [40.93.194.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60A9E10EFDD
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AJWecTb+aqrqAXdfyWo4IM1Ok6elErC0ePapDzVy2trnYoSplz/1Qu9SDdnQEEcQpwz8ZZ9NcpaRxKkGVUYCNYgBwH6KepD1lRXBD+Ze1vove7cXz1psdXT6DuenhXp9KrLf5qZZuoWaLzQDz5yvDLAvuA4PmStPQNgH6O0YIDl9QEyWAd4ll/ySarI0585MASepYwus3UNkVNBuDjAtT9RxSkIlGYx1njCbARaot2pgTiCUmp0SO/amf36ylFXMcmvWdheuDIOm9w2+/ii5rZaO/I9rVbUTxDiMqMzFE5HGhfcto5ZiusHysFSbRDOBmHMwxHCP+cGm/awImovgAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LsM+TPwtZGFgz81oCATT9UhyFlKii1MlIUOZE5IJ21s=;
 b=fj0nkj3VsxTqV8Tsf+CLbYV3+RnugMqgmG4Z6V5Ook+QMp6OXP6aT/2KzdnDS0LvDbWb6Ka9XKEnMgmPZddEdpyd7U26Tu1kwOBL2HfKqRLE4MaQXhSO6zb4RV764e4yANy87DYEnTGQsPxDKIGt8vCnBR1wNh6lxx1j04ErzdR3ASBXEmnMsqidB2nDmuphD7QjlIF7w8puc4CVfoDGJATsGnyAQWavbF+TV6FrSjw26KUNNEEiis/WynGPqI6AJF7D4/63ND8o9c5YmaY1fgnG4fFkWp70xmUc//u7cvFIvMT7enNU5oDGmWaUCgbpeQRgaH4jaNT4WUJSTu2n8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LsM+TPwtZGFgz81oCATT9UhyFlKii1MlIUOZE5IJ21s=;
 b=wdNRaFqB8Ng7dk+ikGkjQlh1dKPfNpSOhdU4wT+6fOGiNPHyRuxsynP9y158899+sOYJrgPhWM7byD/8rCnLRynbgYbleBCsemoPhN8jUngKMC5X4MeNhJezyzRX8h9Clp9qns1CxkOztMq+yY20kqRK78PtS2dLC4P4nQv8prI=
Received: from SJ0PR05CA0133.namprd05.prod.outlook.com (2603:10b6:a03:33d::18)
 by DS4PR12MB9586.namprd12.prod.outlook.com (2603:10b6:8:27e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 13:31:39 +0000
Received: from SJ5PEPF00000207.namprd05.prod.outlook.com
 (2603:10b6:a03:33d:cafe::d) by SJ0PR05CA0133.outlook.office365.com
 (2603:10b6:a03:33d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5 via Frontend Transport; Mon, 30
 Nov 2026 13:31:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000207.mail.protection.outlook.com (10.167.244.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:38 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:38 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 12/28] drm/amdgpu: stop profiler features after a GPU reset
Date: Mon, 30 Nov 2026 08:31:01 -0500
Message-ID: <20261130133117.3281156-13-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000207:EE_|DS4PR12MB9586:EE_
X-MS-Office365-Filtering-Correlation-Id: cf188539-97a2-475a-ead2-08df4ee64349
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|22082099003|18002099003|11063799006|5023799004|10067099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: RtDJJ8gWqG6hqakDF+mFTBLd+uavUl7gDcwfgr3wLeB6lyDJhuH4pvE5q8/sw/qeN0h2kJPOr6IESA+9CSrXF+s3ug0ULo/ef2yKoz0V8g+ck+xsL6RspKDtDBHyXym/vVYArAJcJchnWcOeArpmdgJcpdHAtqfjja+N0nwA44usC/XAsymRcgUg9837pz9lc403sfv0ys1z9HS5XrAbZ74LCioS/JyjYVeCOCrltZ6xss2ghdw3xMhrTu74Hap+tc6VaKyLIEIFY3sIfehdlMp1p/R3zs+KDeGv/tlHn/kX3qCNKb5Z1fiwsk4by20eyk1ARUhJTmHa2dmu2Y9hA+V3ZD9HtUCZ6y0OWk5wBh/DAEhKvn2TkhSAxm9ZLJivnz7Mh22JanClqjz/a2MzrwN1S6EMwnqnDunHeM36S5KB7Jhg6vDjUNz5i82/SmufIxZmOzbv+v4bYfdTV88X50LWqN4N+ryUFUXO9cuk4BQWxqp+TKYshpgxJTq4PeWxC6NNls+zWJjnWV9TrQOjXXuQMPaYnvGUCVPpShsaOlZhbPDiWueP84ucqY2oiSgMZyWO6wqen8mu5sSy7DXkoSlLrfH9SC8X0mfj/m3gKWyEV8SSJ+5qTQlGC+oxOydBR87l94uQk64aHnErtleIdAfQrMtlBdNwCe3590tLWJdMB5YaH6T9u8hJdnFZ+SlxlsFolsYUJZxuiXYy2drLDQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(22082099003)(18002099003)(11063799006)(5023799004)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2Y4aW1qcL/+q7xr+V66V6GzvNfa1sV4kvkUrYdcvn5Z918Ocv6g1oW/I73rydBU/SuiWfKD0m/8LOCprtoyhPvlxiRCleILARJOtLu1o9wkBSNCYr63NGeIVjdKU5CzwqY+l5eWxA//G20mx0zEyxBvBYlawXb/b5t/aXaogNLpIm6+XUqCgXjcsduIpdXolt6DOmfP6n6hX5czXIu4oYXETajvxgfEvZ8+VGdrIVU2WuiHenX90Y1Scb5//abvylL6qMLDGlABwF+0evfRDvVoIxlmspqKKrUj4zrWo7NebJvqgURJF3SFSkPnT9lQXrCO5P7/QN+TvIG5lALR78VHGd64ziXlQTioDVcLa2KTZqKpRMXVsNkoK24KyYnCi9L7slCkQcAvQoBzRhi+3ZFAJwaHYhps/vtCZctv/yppzw07f0AMQSTFk249c1Ff7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:38.7556 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf188539-97a2-475a-ead2-08df4ee64349
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000207.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9586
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

A GPU reset clears what a profiler feature programmed into the
hardware. The feature has to know, or it keeps believing that it is
running.

Call hw_fini from amdgpu_device_asic_reset() after a reset, also one
that failed, with the reset domain still held for write and with
hw_accessible false: the feature only brings its state in line. It is
not restarted. A recovery that bails out before the reset, or ends
without resetting the ASIC, calls no hw_fini.

A feature's ioctls can run during a reset. Add helpers for that and
document the rules:
- amdgpu_profiler_hw_trylock(), for an op that starts or uses the
  hardware: under the feature's lock, it takes the reset domain for
  read with a trylock and checks that the device is not suspended;
- amdgpu_profiler_hw_enter(), for a kernel thread: the same, inside
  drm_dev_enter();
- amdgpu_profiler_hw_unlock() and amdgpu_profiler_hw_exit() end them.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c   |  7 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 82 ++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h | 33 ++++++--
 3 files changed, 114 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 5d086ac46113..787675062937 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5785,6 +5785,13 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 		 * in before drm_sched_start.
 		 */
 		amdgpu_device_stop_pending_resets(tmp_adev);
+
+		/*
+		 * Also after a failed reset: the device is not usable then.
+		 * A recovery that bails out before the reset, or ends without
+		 * re-initializing the ASIC, does not get here.
+		 */
+		amdgpu_profiler_post_reset(tmp_adev);
 	}
 
 	return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index 28b74fc54199..638f1927dd19 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -338,6 +338,88 @@ void amdgpu_profiler_suspend(struct amdgpu_device *adev)
 	amdgpu_profiler_stop_features(adev, true, "suspend");
 }
 
+/*
+ * Called after a GPU reset, also one that failed, with the reset domain held
+ * for write. The hardware was reset or is not usable, so the features only
+ * bring their own state in line.
+ */
+void amdgpu_profiler_post_reset(struct amdgpu_device *adev)
+{
+	amdgpu_profiler_stop_features(adev, false, "reset");
+}
+
+/**
+ * amdgpu_profiler_hw_trylock - get access to the hardware for an op
+ * @adev: the device
+ *
+ * Called by an op of a feature with the feature's lock held. It cannot wait
+ * for the reset domain there: a GPU reset holds it while hw_fini takes the
+ * feature's lock.
+ *
+ * Return: true if the hardware may be accessed until
+ * amdgpu_profiler_hw_unlock(); false, with nothing held, during a GPU reset
+ * and while the device is suspended.
+ */
+bool amdgpu_profiler_hw_trylock(struct amdgpu_device *adev)
+{
+	if (!down_read_trylock(&adev->reset_domain->sem))
+		return false;
+
+	/* Set before hw_fini is called on suspend */
+	if (READ_ONCE(adev->in_suspend)) {
+		up_read(&adev->reset_domain->sem);
+		return false;
+	}
+
+	return true;
+}
+
+/**
+ * amdgpu_profiler_hw_unlock - give up the hardware access of an op
+ * @adev: the device
+ *
+ * Ends what amdgpu_profiler_hw_trylock() began.
+ */
+void amdgpu_profiler_hw_unlock(struct amdgpu_device *adev)
+{
+	up_read(&adev->reset_domain->sem);
+}
+
+/**
+ * amdgpu_profiler_hw_enter - get access to the hardware for a thread
+ * @adev: the device
+ * @idx: where to keep the index for amdgpu_profiler_hw_exit()
+ *
+ * For a kernel thread of a feature: amdgpu_profiler_hw_trylock() inside
+ * drm_dev_enter(). To be held around hardware accesses only, not waits.
+ *
+ * Return: true if the hardware may be accessed until
+ * amdgpu_profiler_hw_exit(); false, with nothing held, otherwise.
+ */
+bool amdgpu_profiler_hw_enter(struct amdgpu_device *adev, int *idx)
+{
+	if (!drm_dev_enter(adev_to_drm(adev), idx))
+		return false;
+
+	if (!amdgpu_profiler_hw_trylock(adev)) {
+		drm_dev_exit(*idx);
+		return false;
+	}
+
+	return true;
+}
+
+/**
+ * amdgpu_profiler_hw_exit - end what amdgpu_profiler_hw_enter() began
+ * @adev: the device
+ * @idx: the index amdgpu_profiler_hw_enter() stored
+ */
+void amdgpu_profiler_hw_exit(struct amdgpu_device *adev, int idx)
+{
+	amdgpu_profiler_hw_unlock(adev);
+	drm_dev_exit(idx);
+}
+
 /*
  * Called first thing in amdgpu_device_fini_sw(), after all files are closed
  * and before the IP blocks and the memory manager are torn down.
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 9c9e1ef59fe9..6c07ad42d160 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -55,9 +55,13 @@ enum amdgpu_profiler_feature {
  *        does not support the feature.
  * @hw_fini: stop the feature on the XCP for all files. Nothing is restarted
  *           later. Called on device removal and suspend (@hw_accessible true
- *           unless the device was surprise removed). Can be called repeatedly,
- *           and concurrently with itself and with the feature's ops. Returns
- *           true if something was running; the framework logs that.
+ *           unless the device was surprise removed) and after a GPU reset
+ *           (@hw_accessible false: the hardware was reset or is not usable).
+ *           Can be called repeatedly, and concurrently with itself and with the
+ *           feature's ops. Returns true if something was running; the framework
+ *           logs that. After a reset the reset domain is held for write: it
+ *           must not call the amdgpu_profiler_hw_*lock() or
+ *           amdgpu_profiler_hw_enter() helpers.
  * @fini: free the per-XCP software state at device teardown. Must not touch the
  *        hardware. If @hw_fini never ran, as after a failed probe, it also
  *        stops the feature's thread and drops its runtime PM references.
@@ -72,15 +76,23 @@ enum amdgpu_profiler_feature {
  *   using the feature, under the feature's lock.
  * - Hold one runtime PM reference per thing that is started. Take it before
  *   the feature's lock and drop it with an asynchronous put.
+ * - What @hw_fini cannot reset under these rules is reset by the stop op.
  *
  * Hardware access
- * - An op that starts or uses the hardware checks adev->in_suspend under the
- *   feature's lock, and fails if it is set.
+ * - An op that starts or uses the hardware calls amdgpu_profiler_hw_trylock()
+ *   under the feature's lock, and fails if that returns false: a GPU reset or
+ *   a suspend is in progress.
+ * - A kernel thread accesses the hardware only inside
+ *   amdgpu_profiler_hw_enter(), and never sets up or restores hardware state
+ *   itself.
  *
  * Locking
- * - Order: drm_dev_enter(), the setup lock, the feature's lock. The framework
- *   only takes the setup lock, around @init; a feature protects its state
- *   with its own lock.
+ * - Order: drm_dev_enter(), the setup lock, the reset domain, the feature's
+ *   lock. The framework only takes the setup lock, around @init; a feature
+ *   protects its state with its own lock.
+ * - With the feature's lock or the reset domain held: no memory allocation,
+ *   no BO reservation, no access to user memory, no unbounded wait for the
+ *   GPU, no wait for the reset domain.
  * - The kernel thread never takes the feature's lock and never exits by
  *   itself. It is created before the lock is taken and stopped with
  *   kthread_stop() under it.
@@ -125,6 +137,11 @@ int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *f
 void amdgpu_profiler_device_init(struct amdgpu_device *adev);
 void amdgpu_profiler_device_fini_hw(struct amdgpu_device *adev);
 void amdgpu_profiler_suspend(struct amdgpu_device *adev);
+void amdgpu_profiler_post_reset(struct amdgpu_device *adev);
+bool amdgpu_profiler_hw_trylock(struct amdgpu_device *adev);
+void amdgpu_profiler_hw_unlock(struct amdgpu_device *adev);
+bool amdgpu_profiler_hw_enter(struct amdgpu_device *adev, int *idx);
+void amdgpu_profiler_hw_exit(struct amdgpu_device *adev, int idx);
 void amdgpu_profiler_device_fini(struct amdgpu_device *adev);
 void amdgpu_profiler_mgr_init(struct drm_file *filp);
 int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
-- 
2.56.1

