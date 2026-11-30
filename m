Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896B3606A685
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FK8596tr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A7E310F01E;
	Mon, 30 Nov 2026 13:31:48 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010068.outbound.protection.outlook.com
 [40.93.198.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0716710F00C
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gBLpttZwM8G9HyJLI1tihGySIJxDYd8zQ46hhprt3GBdPSpQVRxYD2+ypRv7r4M+a/uswB8eD5qlWeAc4Z8jbh6iUGr70AGaRruBXU01L83/wPIaoUGwWGDWnUXpSHzdAC3Q+X205HFfg8l/LoLveuHieiHHu8fS1m6ihFHSpbHAxbQXEJaHwCWBEAE1qmkaD+lPbgk4/I3UyNrwtEkyY87lKyDEK+nhTroxi2AtNPH6k8Om0LmZel4m1pJGYlO1c3pbOD74Y7aDxpzj6num4jfglf/EZ/UqvZwSWQJWWmB/0A9hsxY+jfFEf5JxRwQgF+arYaQqcfanAZ/r4ddyDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8L13OdvWKbaxfuEuZmJp59JvzDvoenwjmpggLkdy9+c=;
 b=tooFbc813D/0Eq3xbvsxvU7HEC1MOdfae2dUPyOiMzJSsMNt25Ks9EHQZdHWZ6lEEyjl1uOgamvmlSliqzXagRve9IXeY30e2TUani84inatuZKA22yDVDF9qX6c8fmSF239BaCWskktYtEwatM6/0xt0ATX246qNEob3wN7gQhab52BLC18ICeI25yT3ooPsvRuQhxFkKtjDqj643YQFnNXDaFcPv0Wxk0OcfGti4u/3RpcGuKQoooZu/D6arHGnVaR4DjkVMdqpRZvWvpe1kElYLiFsGg0EJUF96oIAbwwuu7wGSymNSS46it6P9430jtYVfKxuqMAldE/5fixBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8L13OdvWKbaxfuEuZmJp59JvzDvoenwjmpggLkdy9+c=;
 b=FK8596trFqKxdTtyiUYlq+uiMAxBPijE/RvQLjllb+rdQHzYSc49+g1bwfQVXh97dP/ApMCbz/eKM9XbPd+q1+GEtG6CH/L9cgKc1qTWr8+mjsylOpjcfIG8BsdK2EYd/3VFitOsWqKrUslLMefEK6BP5i0zfVAdL6c/Q5AGkj4=
Received: from BY5PR16CA0035.namprd16.prod.outlook.com (2603:10b6:a03:1a0::42)
 by BL4PR12MB9481.namprd12.prod.outlook.com (2603:10b6:208:591::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:36 +0000
Received: from SJ5PEPF00000205.namprd05.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::2e) by BY5PR16CA0035.outlook.office365.com
 (2603:10b6:a03:1a0::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000205.mail.protection.outlook.com (10.167.244.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:35 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:33 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 06/28] drm/amdgpu/userq: add a helper to remap the compute
 queues of a file
Date: Mon, 30 Nov 2026 08:30:55 -0500
Message-ID: <20261130133117.3281156-7-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000205:EE_|BL4PR12MB9481:EE_
X-MS-Office365-Filtering-Correlation-Id: 850d59e3-7d40-4786-d66a-08df4ee64124
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|5023799004|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 7kOVKRhaLA5gqHNm2Vbe+caxv+T9WRnTOEHvkp3DTMNdk8DP0489SbY+09xHrnN3na6PjUmJ1fFdoUbiYC7OuxjwLlfAqncccoItxDttcEhYc3MP1q8WwWcWjiYoqlMHACuDeQBS4/02tZWgCBQLrSCg3o0GwbziwCExEuqfQrWXHgwRzTGB6tlSHKWmcMYJ8G7tP/xjRifm2r0Bk7blRPx1NtrW9ke9FKo5XV2qU+h1Hpz5aRWZKrqUstUoef4pv4xW9/H7MWYlgT4r1NTB2QmPnAMX7reki92se/ivhfUzRgVZF2w4+DS1lI72fys2hAvabI97/ay+zNCwjZVqp7U49IuvvmahcohIM+hbEOncC8OrOWwGIAs2SEdK3MO3X2b3pPbram/RJZ4pk9N6/wgSrkb+Fv/E3qPnBF62bPheObpJv6NIaO4EattMw6k0C2+ZCpXBVxAglsi89eslpEhwFT1CMMDM8J9Z+5QhdyO3bVxnbTy29fvUTT2xihVjc++L32Y4ZT1srnhnLz3f3gIBLkevUiDoBxjUy5jbmLF3ZPCrwtDRSARqa9KnJtU+PMt6aam7j97/uLvybmpW7L8KqpUbDG7HUpV0UY7Ou2rFgSBWxthwusuP01wecD1CBSZFNyRIe+0XD9VG4/JtJBLsJVvK8+Ey4sLiTYLeZcaz7xb/VUUsJZ/2lcIkGMZAdutHg3KgCBuO27cS23ynLQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Nymlbi8FAG6owdnaAm7whDDWSvr+1bGlQjxl7zMjNQbXHgBi2emtKFqk5NjVDdz+XxbRjjQOv0nVNm30cq4tNyPLYjuOSEb5VPk8B06hpJh/EvTfZJFK97nkStiDNLWAhdCOy5SjEP4SsJhTVRBSBNoYOb4kt2lRIwfqiWbYKfxIMTa68qbCcDzUVNVOPHw0Tg2XyJgUeb4HEi+nccQ+d3Q4AIe+uKYwWCXs7EOn7HyDnXN7FjdQNavqJg7giPQkoni0U300H2fGWC0AKyGI1erVBylzDhzmjepVid17NQPk9IdM1bNDQq2Ht8sX+HfHXmdjndHnilOiwJtUP7/HHXJpjKU8GbNc6+sW5VZcZUw1bL6Z/10fFbrKNNYUPVR2X4SHOHUDeaeZ003TBYVF1ya0nCkLBTTtDccSq3REMf8NmwdKUZ6vHs1GRxcgnsjB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:35.1260 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 850d59e3-7d40-4786-d66a-08df4ee64124
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000205.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9481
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

Add amdgpu_userq_remap_queues(), which unmaps and maps again the
compute queues of one file that are mapped.

Unmapping a queue makes its waves leave the GPU, which waits for a trap
they are handling. PC sampling needs that when it is stopped for a
file: the waves of the file must be done with the PC sampling part of
the trap handler before the stop returns.

A queue that fails to unmap or map is marked hung by the existing
helpers and does not keep the other queues from being remapped; the
first error is returned.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 47 +++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  1 +
 2 files changed, 48 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 1aa638fb4578..44d048dd2755 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1778,6 +1778,53 @@ int amdgpu_userq_resume(struct amdgpu_device *adev)
 	return 0;
 }
 
+/**
+ * amdgpu_userq_remap_queues - unmap and map again the compute queues of a file
+ * @uq_mgr: the user queue manager of the file
+ *
+ * Unmapping a queue makes its waves leave the GPU, by draining or by
+ * preemption, which waits for a trap they are handling. So on return no wave
+ * of a queue that was unmapped is still in its trap handler.
+ *
+ * Only compute queues that are mapped are touched. A queue in any other
+ * state has no wave on the GPU or is dealt with by whatever put it there.
+ * Unmapping and mapping take the reset domain for read, so this must not be
+ * called with the reset domain held.
+ *
+ * A queue that fails to unmap or map is marked hung by the helpers. That is
+ * reported here; nothing is done to recover the queue.
+ *
+ * Return: 0 on success, or the first error of unmapping or mapping a queue.
+ * The other queues are remapped all the same.
+ */
+int amdgpu_userq_remap_queues(struct amdgpu_userq_mgr *uq_mgr)
+{
+	struct amdgpu_usermode_queue *queue;
+	unsigned long queue_id;
+	int ret = 0, r;
+
+	mutex_lock(&uq_mgr->userq_mutex);
+	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
+		if (queue->queue_type != AMDGPU_HW_IP_COMPUTE ||
+		    queue->state != AMDGPU_USERQ_STATE_MAPPED)
+			continue;
+
+		r = amdgpu_userq_unmap_helper(queue);
+		if (!r)
+			r = amdgpu_userq_map_helper(queue);
+		if (r && !ret)
+			ret = r;
+	}
+	mutex_unlock(&uq_mgr->userq_mutex);
+
+	if (ret)
+		drm_file_err(uq_mgr->file,
+			     "Couldn't remap all the compute queues, ret=%d\n",
+			     ret);
+
+	return ret;
+}
+
 static void amdgpu_userq_set_perfcount(struct amdgpu_usermode_queue *queue,
 				       bool enable)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 3cd0c97698a8..d83b53c7ba2f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -183,6 +183,7 @@ bool amdgpu_userq_enabled(struct drm_device *dev);
 
 int amdgpu_userq_suspend(struct amdgpu_device *adev);
 int amdgpu_userq_resume(struct amdgpu_device *adev);
+int amdgpu_userq_remap_queues(struct amdgpu_userq_mgr *uq_mgr);
 
 int amdgpu_userq_stop_sched_for_enforce_isolation(struct amdgpu_device *adev,
 						  u32 idx, int target_xnack);
-- 
2.56.1

