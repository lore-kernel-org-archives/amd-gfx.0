Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C83606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B/3WzmKE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50F4610F153;
	Mon,  7 Dec 2026 10:18:44 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013041.outbound.protection.outlook.com
 [40.93.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16EA310F153
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:18:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=be94flaXDOs1xx8bALqPVw+OpRJYRthJUw92Gjh30yMzUNAAb2CH9We/NPgUR+jve/jQfaiOSgAAFN0DCwPs6mHF6lgSLnh44cfNTMvQL2b+nN1xVuKfntNjeOrRgRUR4JnaK6FIcW73+0JewsG1gRNJAqguTqRrL9VbisKN/AqDrY72e4yQUO4lo7nf4tLi/aeutl4L8fNjuYs8do1fGcWFG1+vML8qY5XAG0acnpD30xtJIfIeH4pLLR7B8xOW4n6mCADvbjm9NQvBiYHuqa74FLzthcoTrKQ67zfft09bDbQDbShokZARzvm7qIukPSB1e81c5EbJyTlo4QngSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Psn4sr52021vtc8ofFrm2wV5BwTUF1xhVGkXs/I87Yo=;
 b=O4BDn4wNY1fUpA5RxLnVzs6B4FnXlsmS4Y6s5xvturEFURSoSCZkAi5+zHQaTqBXVjZuJP4H5Xa3tEilYtUVZRvctiuXbhGgKsj2GPmRzjhxIo3jey5MQUDuvDumLoglwair93c/sSMWhbvRq+kV7LIBQaLS576fhAt0e6R3wpV6Vndptst30Z1bHjzmw5mM6MqBPW/4OWNJNA1+uJCJD10u2gsgjNesFF2CQ+ihZdnngKQuo41iFyGB1i9kc55HG6B3OJ9Pa9iqJ0zLGfsQfChJ2YxJzd1TqcLxo19rANbGoVYrWPr3LvxQEqgTLVLejbXq1gCXSDpge4hwTicv+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Psn4sr52021vtc8ofFrm2wV5BwTUF1xhVGkXs/I87Yo=;
 b=B/3WzmKEZto5pDB5fGTvXUBDcPRjFHUUKyZTR3PBqC7s3lP1oQhTSvMBOsBqByNh3G5Ejj5mHtyCtsTQzhRtvtJO2rF3MT2N8ZhBLjbknrx57T3NaTmLtDmc/aJNlMkvxyW9G8sNgiMX8TqDIct61aXPRs1bgKO1pUuG20zzZok=
Received: from PH1PEPF0001330F.namprd07.prod.outlook.com (2603:10b6:518:1::a)
 by MN2PR12MB4390.namprd12.prod.outlook.com (2603:10b6:208:26e::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:33 +0000
Received: from PH5PEPF00000030.namprd04.prod.outlook.com
 (2a01:111:f403:c95d::b) by PH1PEPF0001330F.outlook.office365.com
 (2603:1036:903:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:18:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF00000030.mail.protection.outlook.com (10.167.243.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:18:31 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:30 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:18:30 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 15/69] drm/amd/sriov: split scheduler workqueues
Date: Mon, 7 Dec 2026 18:18:24 +0800
Message-ID: <500e7d6d3507bb0d4fed3bfabc268d54675caed2.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF00000030:EE_|MN2PR12MB4390:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bcfaac2-2f4e-4d53-421a-08df544b71d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|261009221727099003|261009223327099003|261009220027099003|11063799006;
X-Microsoft-Antispam-Message-Info: o3Lcup+0K+Iw0J73zJKTPPCreKgO9KJQYoNHFEXYV3mRgD1xRX7CdGZh38MfeCf5cwI+esaawOSQfQhLD6CG2QXg8VVOQ+RaRhhh5tjQPqecaklPtBZfmQyItkqmKxPHuqLX//dp4MLyCqZ+2ccMWVI1nVFv8cFzTZLz5JVs0oMlaYdrCmU6HKo0r8lSiHdEu7i1GYG9FegSWpd3k/n+trwFqRQ6pUrIjh+AUT9H6/KHSiEtD0ekRKi4Uf0S5AyH3rRD0X7A9kjLMpgD+3uWuoYZ/b5DG98mosa2tbh8e8ePQLXMfTu11XZ7fV7pvghOR8Bv1akswvFdTjxbCAK92YtaoZNx/uGDCGeUmrowQdIwDGK8PiqU8Da879jt0nPOP5/MhnYjsiIzy/XHJU4+dh5HdFz7pQWMXZkw/m6OnWox0Bswm62317PXvRzfE1CjfgDhr3oc6aeorf4THtezmLemyolYuT2RN/GfuETghzI94U3Sjy1QiuCEtRkeHdNTXmKEFVBZHWqIjh1YMWAgHfui2AC+wYhi9Xw2ScKAfDLjm9HxQ5lzj+9t11HPgbsHOP6SB+nyz7/LFtk0RYS+feOYdKTLuYya+fGIOQG7fb9wRgOnP77kf8YkMSVc5F8EdzunPCDU2XJEGnR2EVQzlg8hTAvo/J0S2JYxcg1yrvqhFDFG7p1BUuU1+0siLAAzTVSvM1kUOLKsEOcM0HOSfQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009220027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /e+kPOy1nAUgO5RWJhiL9RyNBZZvp40oxsM0ObeLsuTOevwOojp28Z6zQJp0VoGqpS1gQpLb/pLrKew2hfanJ/pbUS8+ceZzrRnZWTj5HAiWu8ZidKXU/RIlUUlHEnItiuiSQSYIPi4aNwojnJxhgVmDxtQU2yzg+ZNH4R9s5msn87k4UFOIRMvRf7rPUude6cZmxLq/TjihrIfKxmBLCKcYNCrowyZm6lNIBBvgQiIOTHKLHLLfIs6U24UEgGe26Z7XUSRfbvdN+tDUSdvwDTz0N3Sk6ZHJ1EoJ1xhBzTRslxD3WZy5hrXxXYlU0EqNBa5F43G5NISyFP24eJaOpPhI5AAQNqqpOI+YXqcyc+7iJDou7SX9o3gS9WADU7CMbF89YPV3IEodPzuVGGwIXI3VRJaPRioaTmZu5ajR/yjiJTBB/h1IVnEs59Ayt5kP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:18:31.7837 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bcfaac2-2f4e-4d53-421a-08df544b71d6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF00000030.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4390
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

Run the event worker, the full-access timeout, and each manual world
switch on separate ordered workqueues so a timer step does not block
the event worker.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 53 +++++++++++++------
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |  3 +-
 .../gpu/drm/amd/sriov/sriov_sched_switch.h    |  1 +
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.c | 37 ++++++++++---
 4 files changed, 70 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 9890befcee82..810ce1121916 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -66,7 +66,7 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 	struct sriov_sched_vf *vf;
 	int r;
 
-	if (!sched->hw_init || !sched->wq)
+	if (!sched->hw_init || !sched->event_wq)
 		return -EINVAL;
 	if (!sriov_sched_vf_idx_valid(sched, vf_idx))
 		return -EINVAL;
@@ -332,6 +332,9 @@ sriov_sched_queue_timeout_check(struct amdgpu_device *adev)
 	unsigned int i;
 	bool pending = false;
 
+	if (!sched->timeout_wq)
+		return;
+
 	timeout = msecs_to_jiffies(sriov_sched_full_access_timeout_ms(adev));
 	now = jiffies;
 	spin_lock_irqsave(&sched->lock, flags);
@@ -354,7 +357,7 @@ sriov_sched_queue_timeout_check(struct amdgpu_device *adev)
 	}
 
 	if (pending)
-		mod_delayed_work(sched->wq, &sched->timeout_work, delay);
+		mod_delayed_work(sched->timeout_wq, &sched->timeout_work, delay);
 	else
 		cancel_delayed_work(&sched->timeout_work);
 
@@ -1192,7 +1195,7 @@ static void sriov_sched_process_event(struct amdgpu_device *adev)
 				spin_lock_irqsave(&sched->lock, flags);
 				if (sched->event_enabled &&
 				    sriov_sched_has_pending_events(sched))
-					queue_work(sched->wq, &sched->work);
+					queue_work(sched->event_wq, &sched->work);
 				spin_unlock_irqrestore(&sched->lock, flags);
 				break;
 			} else if (stop == SRIOV_SCHED_EVENT_STOP_AND_KEEP) {
@@ -1290,7 +1293,7 @@ static void sriov_sched_timeout_work(struct work_struct *work)
 		spin_lock_irqsave(&sched->lock, flags);
 		if (sched->event_enabled &&
 		    sriov_sched_has_pending_events(sched))
-			queue_work(sched->wq, &sched->work);
+			queue_work(sched->event_wq, &sched->work);
 		spin_unlock_irqrestore(&sched->lock, flags);
 	}
 }
@@ -1331,7 +1334,7 @@ int sriov_sched_queue_event_ex(struct amdgpu_device *adev,
 	list_add_tail(&event->node, &sched->event_queue);
 	sched->queued_event_depth++;
 	if (sched->event_enabled)
-		queue_work(sched->wq, &sched->work);
+		queue_work(sched->event_wq, &sched->work);
 	spin_unlock_irqrestore(&sched->lock, flags);
 
 	sched->queued_event_cnt++;
@@ -1369,10 +1372,17 @@ int sriov_sched_event_queue_process_init(struct amdgpu_device *adev)
 
 	sched->event_enabled = false;
 	sriov_sched_clear_event_list(sched);
-	sched->wq = alloc_ordered_workqueue("sriov_sched", 0);
-	if (!sched->wq)
+	sched->event_wq = alloc_ordered_workqueue("sriov_sched_event", 0);
+	if (!sched->event_wq)
 		return -ENOMEM;
 
+	sched->timeout_wq = alloc_ordered_workqueue("sriov_sched_timeout", 0);
+	if (!sched->timeout_wq) {
+		destroy_workqueue(sched->event_wq);
+		sched->event_wq = NULL;
+		return -ENOMEM;
+	}
+
 	sched->queued_event_cnt = 0;
 	sched->queued_event_depth = 0;
 	sched->processed_event_cnt = 0;
@@ -1410,9 +1420,13 @@ void sriov_sched_event_queue_process_fini(struct amdgpu_device *adev)
 	for (i = 0; i < sched->num_vfs; i++)
 		sriov_sched_init_vf_state(adev, &sched->vfs[i]);
 
-	if (sched->wq) {
-		destroy_workqueue(sched->wq);
-		sched->wq = NULL;
+	if (sched->timeout_wq) {
+		destroy_workqueue(sched->timeout_wq);
+		sched->timeout_wq = NULL;
+	}
+	if (sched->event_wq) {
+		destroy_workqueue(sched->event_wq);
+		sched->event_wq = NULL;
 	}
 
 	sriov_sched_clear_event_list(sched);
@@ -1423,13 +1437,13 @@ int sriov_sched_event_queue_process_start(struct amdgpu_device *adev)
 	struct sriov_sched *sched = &adev->sriov->sched;
 	unsigned long flags;
 
-	if (!sched->hw_init || !sched->wq)
+	if (!sched->hw_init || !sched->event_wq || !sched->timeout_wq)
 		return -EINVAL;
 
 	spin_lock_irqsave(&sched->lock, flags);
 	sched->event_enabled = true;
 	if (sriov_sched_has_pending_events(sched))
-		queue_work(sched->wq, &sched->work);
+		queue_work(sched->event_wq, &sched->work);
 	spin_unlock_irqrestore(&sched->lock, flags);
 
 	sriov_sched_queue_timeout_check(adev);
@@ -1443,6 +1457,8 @@ bool sriov_sched_event_queue_process_stop(
 	struct sriov_sched *sched = &adev->sriov->sched;
 	unsigned long flags;
 	bool was_enabled;
+	bool on_timeout_worker;
+	bool on_event_worker;
 
 	if (!sched->sw_init)
 		return false;
@@ -1452,9 +1468,16 @@ bool sriov_sched_event_queue_process_stop(
 	sched->event_enabled = false;
 	spin_unlock_irqrestore(&sched->lock, flags);
 
-	if (sched->wq)
-		flush_workqueue(sched->wq);
-	cancel_delayed_work_sync(&sched->timeout_work);
+	on_event_worker = current_work() == &sched->work;
+	if (!on_event_worker && sched->event_wq)
+		flush_workqueue(sched->event_wq);
+
+	on_timeout_worker =
+		current_work() == &sched->timeout_work.work;
+	if (on_timeout_worker)
+		cancel_delayed_work(&sched->timeout_work);
+	else
+		cancel_delayed_work_sync(&sched->timeout_work);
 
 	return was_enabled;
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
index 37a582b2d4e2..b92d4e8a6485 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
@@ -117,7 +117,8 @@ struct sriov_sched {
 		ws[SRIOV_SCHED_MAX_WS];
 	struct sriov_sched_spatial_part
 		spatial_parts[SRIOV_SCHED_MAX_SPATIAL_PARTITIONS];
-	struct workqueue_struct *wq;
+	struct workqueue_struct *event_wq;
+	struct workqueue_struct *timeout_wq;
 	struct work_struct work;
 	struct delayed_work timeout_work;
 	struct list_head event_queue;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
index 10e65d28378b..ac334ceef8f1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
@@ -75,6 +75,7 @@ struct sriov_sched_active_vf_entry {
 struct sriov_sched_ws_manual {
 	/* Serializes manual WorldSwitch processing. */
 	struct mutex lock;
+	struct workqueue_struct *wq;
 	struct delayed_work work;
 	struct list_head active_vf_list;
 	struct sriov_sched_active_vf_entry array_vf[SRIOV_MAX_VF_SLOT];
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
index 2b1fd667a58e..c5c05ba3313a 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
@@ -150,12 +150,10 @@ sriov_sched_ws_manual_queue_locked(
 	struct sriov_sched_ws *ws,
 	unsigned long delay_jiffies)
 {
-	struct sriov_sched *sched = &adev->sriov->sched;
-
-	if (!sched->wq || !ws->switch_running)
+	if (!ws->manual.wq || !ws->switch_running)
 		return;
 
-	queue_delayed_work(sched->wq, &ws->manual.work, delay_jiffies);
+	queue_delayed_work(ws->manual.wq, &ws->manual.work, delay_jiffies);
 }
 
 static void
@@ -241,8 +239,16 @@ sriov_sched_ws_manual_init(
 	struct sriov_sched *sched = &adev->sriov->sched;
 	struct sriov_sched_ws_manual *manual = &ws->manual;
 	struct sriov_sched_active_vf_entry *entry;
+	char wq_name[32];
+	unsigned int ws_id;
 	unsigned int i;
 
+	ws_id = ws - sched->ws;
+	snprintf(wq_name, sizeof(wq_name), "sriov_ws%u", ws_id);
+	manual->wq = alloc_ordered_workqueue(wq_name, 0);
+	if (!manual->wq)
+		return -ENOMEM;
+
 	mutex_init(&manual->lock);
 	INIT_DELAYED_WORK(&manual->work, sriov_sched_ws_manual_work);
 	INIT_LIST_HEAD(&manual->active_vf_list);
@@ -301,6 +307,10 @@ sriov_sched_ws_manual_fini(
 	mutex_unlock(&manual->lock);
 
 	cancel_delayed_work_sync(&manual->work);
+	if (manual->wq) {
+		destroy_workqueue(manual->wq);
+		manual->wq = NULL;
+	}
 
 	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++) {
 		entry = &manual->array_vf[i];
@@ -355,7 +365,10 @@ sriov_sched_ws_manual_stop(
 	ws->switch_running = false;
 	mutex_unlock(&ws->manual.lock);
 
-	cancel_delayed_work_sync(&ws->manual.work);
+	if (current_work() == &ws->manual.work.work)
+		cancel_delayed_work(&ws->manual.work);
+	else
+		cancel_delayed_work_sync(&ws->manual.work);
 
 	mutex_lock(&ws->manual.lock);
 	r = sriov_sched_ws_save(adev, ws);
@@ -428,6 +441,7 @@ sriov_sched_ws_manual_remove_vf(
 	unsigned int hw_sched_id;
 	bool was_current;
 	bool keep_running;
+	int rlcv_r;
 	int r = 0;
 
 	if (vf_idx >= adev->sriov->sched.num_vfs)
@@ -467,13 +481,20 @@ sriov_sched_ws_manual_remove_vf(
 	     hw_sched_id++) {
 		if (!(ws->hw_sched_mask & BIT(hw_sched_id)))
 			continue;
-		r = sriov_gpuiov_save_rlcv_state(adev, hw_sched_id, vf_idx);
-		if (r)
+		rlcv_r = sriov_gpuiov_save_rlcv_state(adev, hw_sched_id,
+						      vf_idx);
+		if (rlcv_r) {
+			if (!r)
+				r = rlcv_r;
 			break;
+		}
 	}
 	mutex_unlock(&ws->manual.lock);
 
-	cancel_delayed_work_sync(&ws->manual.work);
+	if (current_work() == &ws->manual.work.work)
+		cancel_delayed_work(&ws->manual.work);
+	else
+		cancel_delayed_work_sync(&ws->manual.work);
 
 	mutex_lock(&ws->manual.lock);
 	keep_running = !list_empty(&ws->manual.active_vf_list) ||
-- 
2.34.1

