Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1AB606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Er32ohWV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38143112376;
	Wed,  2 Dec 2026 15:52:29 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013024.outbound.protection.outlook.com
 [40.93.196.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9A37112379
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nfIasQlleKH6Gz0qLHz1wh/K6j9pl3PKRufWD6FKWbEuvZlI2vTRv7M01ITMOWlUPyWg6hLYDjC9o7k0b3SWsdxclyJbAI8hVhgTbybYqxH0NQsp6imj9pNx2DxzwO62ObcvAauJyt9KgEQoLcEG149W19PjFzjT8w4+JjT5V0yi+1gjIlYnB9UV5yIaYrnvHL82rAOrAbreRa1GiTNXBRmjduSLxSgzPCtbOAXV7BDnsdauFFxjUnYuIJqSjY9bLEIO249RjuOtmrUufTblMlJPs/se8YewHP1jz1Qum22YzypIrhBzoMbe/X1F1NEQAcuKgiucuzjzmhK3svmUxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j2X81VrAS0sm7Ayq7JvtWxaTY0021foLBbURYn6nP48=;
 b=ZiR0ACfxfOSnbk8vDka+A0UmOP6Si/mYqy3neh8ZE4r5bUdhv8pkslRJNen7yTxizhukJ/GrWFalzt+PIVL6jOnuYMfvKwuw4iSUF0o4Wnpj4XViAMi8IyqOj7AarMBiW82OEwzYsdnFGhJZKuhGljl+EZt4nuDE1HovMbdSJ11JlyPZk7CCIo5KiyE28W2YpMpFTeBG9CIWuYKONaWjkI2xBjy35eaa6QbXTG1Og7X7RthaMJ+cJm/MPB0PkbAW+YnwkQxQiDqjzVmfWSSUHMUwjHBqfN3dPob1zQVV57GzoJSIBPeJ3OkBxOsJz/OU4v9/S9P+4SMBQgVr24hMMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j2X81VrAS0sm7Ayq7JvtWxaTY0021foLBbURYn6nP48=;
 b=Er32ohWVdzugAOqHc4Ud9ZzQpiThdjggo47nLLCwhY/FamqlwqPVQwXDbzr7APCTx50IZCtL0zTpyhzTIC3ez7Du5fZ8bO46jCT251o63d9c4ATz1XnE7GCJdwi3J8C3b+vx39gXelD26znwgdRHw2pFTMIkoit5DlabIma0CwI=
Received: from BY5PR03CA0001.namprd03.prod.outlook.com (2603:10b6:a03:1e0::11)
 by LV1PR12MB863539.namprd12.prod.outlook.com (2603:10b6:408:515::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:52:18 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::21) by BY5PR03CA0001.outlook.office365.com
 (2603:10b6:a03:1e0::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF00002310.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:17 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:06 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:06 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:05 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 10/11] drm/amdgpu/userq: enable support for creating gangs
Date: Wed, 2 Dec 2026 10:51:36 -0500
Message-ID: <20261202155137.1102730-10-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|LV1PR12MB863539:EE_
X-MS-Office365-Filtering-Correlation-Id: 55831ade-81df-4e6f-82b3-08df508c3e40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 0VtF/1RB5nwii3vZJRe40JS8LwPVVTX+6c1Y1Zn1djmCO2FewgeAueLWRdjUdNzH6jGvm9NBStnaCSa+RQFKJZfeE3yTn4UPR2OZ0s8nRwEFp3H74RG3UhWI4bb2IZ97/4cisD4lDCHUdYzh+ZgHCvEFvL9AERfbLv/h5/1vrXioTn9bfUHKuwccqEUm27nBDI2j+UdBPEbWTyvJPyFPg6v/xc1VUDjupnfhyx8LN0QzeokomTcrQ9ZNJY/Bx6bxvecpwyWjR/l0NQo6VzNqWven7cVY/FpNmgBFGeeUjMYWs2QuV3GcDIVoGWUupHlliEy2udm2j5kw8nJYx9VfI6dx8XNn/3cuZfR6x/fKpGYwKgoJMeu4geo1w4/GMLRoc4PNOXAaOVjF8vvy3Luj/HlknxpTM767UM5SNwUr+O9rTTh77XbyB6SZBXSZa1trpkl4V4mwoxp0f08eDm3n7RrdXVdtN2gyogqbStE5I+x1C/Rp4N9h7H4aDgphikogqazD3p68SGGjP58COUdiVpT7aoi4NK/0UW5+TDAy3CWZjVEtSpKp1wOSK3wEHjlXDkF+pqO+YcvF4uLUfppYCyIAyoLD1f5Q37BycR4QTLBuVmkGpkW3X7SF3ut5IeNN6ubmsXEc/VAa6qRETCpRkYiOw1iVwUsyVza1UuhpcQfST2msmkwVtmTlC58/9xUTpjb8ttMFkYzpPSPdgWLUiw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3w7v62lotNaC0TCtq4M0rce2m26wWDPvffVIdwGoqX0ldz/HoGosHRgPNsLmLGNrBFmbHAHDbVg2B5xEleUp/TIkybltoz/R9Roud+zc9c4yveRhmo3wRbBHgKqZNwuabyDat93aejmr4e6DrGAVSTsCUBCy9P13WRzGDcergBsPKM4hFkA5fXwcBmxlm8fcwmpV/E0jUFNTTI8/5uCqFpfQmjYyhwoFRYckeu0wwqvJXfvBl9pRXdM2adlGkPx+8/3NfMgib4hFfA+DsmRw0kbOpuXVxnbmFqqlg5lXgFTiNCmyjFRZKcI+/+Wvmk5xBs24CdbCJtr0tmsQ/pUpLw2bMkJrTvZ5zDMwENN73xD466x4QDTM970eYB1/HwqZhCAqubm6xDf+caR5W6nNKflCRzzYEoN1enBdJyeb4jgEykt3aEvguaONi9b2lLW6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:17.8699 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55831ade-81df-4e6f-82b3-08df508c3e40
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB863539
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

Gangs are sets of userqs that schedule together.  You
specify the primary and secondary queues and the scheduler
will make sure they always run at the same time.

v2: handle setting up the gang again after unmaps
v3: split the UAPI part from the internal tracking
v4: rework
v5: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 122 +++++++++++++++++++++-
 1 file changed, 121 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 0785759967144..6135a5c110ef4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -566,6 +566,7 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_que
 {
 	struct amdgpu_device *adev = uq_mgr->adev;
 	const struct amdgpu_userq_funcs *uq_funcs = adev->userq_funcs[queue->queue_type];
+	struct amdgpu_usermode_queue *other_gang_queue;
 	int r = 0;
 
 	trace_amdgpu_userq_destroy_start(queue);
@@ -585,6 +586,17 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_que
 	debugfs_remove_recursive(queue->debugfs_queue);
 #endif
 	r = amdgpu_userq_unmap_helper(queue);
+	/* clean up gangs */
+	if (queue->gang_leader) {
+		other_gang_queue = queue->gang_leader;
+		other_gang_queue->gang_follower = NULL;
+		queue->gang_leader = NULL;
+	}
+	if (queue->gang_follower) {
+		other_gang_queue = queue->gang_follower;
+		other_gang_queue->gang_leader = NULL;
+		queue->gang_follower = NULL;
+	}
 	atomic_dec(&uq_mgr->userq_count[queue->queue_type]);
 	amdgpu_userq_fence_driver_free(queue);
 	queue->fence_drv = NULL;
@@ -838,6 +850,106 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	return r;
 }
 
+static int
+amdgpu_userq_create_gang(struct drm_file *filp, union drm_amdgpu_userq *args)
+{
+	struct amdgpu_usermode_queue *leader_queue, *follower_queue;
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+	struct amdgpu_userq_mgr *uq_mgr = &fpriv->userq_mgr;
+	const struct amdgpu_userq_funcs *userq_funcs;
+	struct amdgpu_device *adev = uq_mgr->adev;
+	int leader_queue_id = args->in_cg.leader_queue_id;
+	int follower_queue_id = args->in_cg.follower_queue_id;
+	int r;
+
+	/* The reset changes the queue state and the MES is unusable meanwhile */
+	guard(rwsem_read)(&adev->reset_domain->sem);
+
+	mutex_lock(&uq_mgr->userq_mutex);
+	leader_queue = amdgpu_userq_get(uq_mgr, leader_queue_id);
+	follower_queue = amdgpu_userq_get(uq_mgr, follower_queue_id);
+
+	if (!leader_queue) {
+		drm_file_err(uq_mgr->file, "Invalid gang leader queue id\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if (!follower_queue) {
+		drm_file_err(uq_mgr->file, "Invalid gang follower queue id\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if (leader_queue == follower_queue) {
+		drm_file_err(uq_mgr->file, "Trying to gang the same queue\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if ((leader_queue->queue_type != AMDGPU_HW_IP_GFX) &&
+	    (leader_queue->queue_type != AMDGPU_HW_IP_COMPUTE) &&
+	    (leader_queue->queue_type != AMDGPU_HW_IP_DMA)) {
+		drm_file_err(uq_mgr->file, "Invalid gang leader queue type\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if (leader_queue->gang_leader || leader_queue->gang_follower) {
+		drm_file_err(uq_mgr->file, "Leader queue already in a gang\n");
+		r = -EINVAL;
+		goto out;
+	}
+	if (leader_queue->state == AMDGPU_USERQ_STATE_HUNG) {
+		drm_file_err(uq_mgr->file, "Leader queue is hung\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if ((follower_queue->queue_type != AMDGPU_HW_IP_GFX) &&
+	    (follower_queue->queue_type != AMDGPU_HW_IP_COMPUTE) &&
+	    (follower_queue->queue_type != AMDGPU_HW_IP_DMA)) {
+		drm_file_err(uq_mgr->file, "Invalid gang follower queue type\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if (follower_queue->gang_leader || follower_queue->gang_follower) {
+		drm_file_err(uq_mgr->file, "Follower queue already in a gang\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	if (follower_queue->state == AMDGPU_USERQ_STATE_HUNG) {
+		drm_file_err(uq_mgr->file, "Follower queue is hung\n");
+		r = -EINVAL;
+		goto out;
+	}
+
+	userq_funcs = adev->userq_funcs[leader_queue->queue_type];
+	if ((leader_queue->state == AMDGPU_USERQ_STATE_MAPPED ||
+	     leader_queue->state == AMDGPU_USERQ_STATE_PREEMPTED) &&
+	    (follower_queue->state == AMDGPU_USERQ_STATE_MAPPED ||
+	     follower_queue->state == AMDGPU_USERQ_STATE_PREEMPTED))
+		r = userq_funcs->set_gang(leader_queue, follower_queue);
+	else
+		/* if the queues are currently unmapped, the gang state will get
+		 * updated when they get mapped.
+		 */
+		r = 0;
+	if (!r) {
+		leader_queue->gang_follower = follower_queue;
+		follower_queue->gang_leader = leader_queue;
+	}
+
+out:
+	mutex_unlock(&uq_mgr->userq_mutex);
+	amdgpu_userq_put(leader_queue);
+	amdgpu_userq_put(follower_queue);
+
+	return r;
+}
+
 static int amdgpu_userq_input_args_validate(struct drm_device *dev,
 					union drm_amdgpu_userq *args,
 					struct drm_file *filp)
@@ -907,6 +1019,10 @@ static int amdgpu_userq_input_args_validate(struct drm_device *dev,
 		    args->in.mqd_size)
 			return -EINVAL;
 		break;
+	case AMDGPU_USERQ_OP_CREATE_GANG:
+		if (args->in_cg.pad)
+			return -EINVAL;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -958,7 +1074,11 @@ int amdgpu_userq_ioctl(struct drm_device *dev, void *data,
 		amdgpu_userq_put(queue);
 		break;
 	}
-
+	case AMDGPU_USERQ_OP_CREATE_GANG:
+		r = amdgpu_userq_create_gang(filp, args);
+		if (r)
+			drm_file_err(filp, "Failed to create usermode queue gang\n");
+		break;
 	default:
 		drm_dbg_driver(dev, "Invalid user queue op specified: %d\n", args->in.op);
 		return -EINVAL;
-- 
2.56.1

