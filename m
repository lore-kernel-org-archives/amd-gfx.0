Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0091606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QOJvsq4k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3894311235F;
	Wed,  2 Dec 2026 15:52:25 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012034.outbound.protection.outlook.com [52.101.43.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F31610E09C
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fdrKvs6lAyi35zDJKim3IxEHjpvhsn6c3/s1YoAt1z+rO21+hL5cr++HmMd8jLHll5xdXqvEZS2kel7j37q9GK+RD+nBljAMhMa934UGvoPGeM4osPJY5bCoBf+vxjWcPRRwRxvjXCVGt0S3q+JGN2RGGBKlruiqMBNUW8MCJI+fG6IhUF+3nEo8R1chw0XeKw+splYdOrcH2qBUxTDe8u+umSk3nw1iPpYsv3QwkV01hMxKLvLkkRsH/JVYA4OCcIp2wZmxpBaVrvWdF8x7BVBhuIhmUldD6STF9XR2xO5cBscnTVuSlV3Xi5jQ/KzGM8Bnhw5DhG67pa6o1tMQ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yhJvyjvSYqbetSzS2HjlYcpLIAw8LSr2/kOj9TxuGt4=;
 b=sWhNTFI1WZMIvfVLIr/mMs2UAGFJItI/eA5i8gxFVdN1FTpE2MrgRYQA186h5KRMf7zIrymG/4wu4ZqRrBzNKvnU7wYWPHr3M6Fh0/Yo0e/YwxcHJLUhGDT2B319Vj0SCD0nGcgpGZ57zuBHEh0lJKpFM+NFbf6O8svpDoaIVOkJpwzxJ/ingrJXBV74VG1GpOa7EJNenQucXAwWHbd7nfVOfTS8qTZVFcfySZToiGYWHDeBkjBR9E25Wpy096j0wppbMPj0sSNUTpTkIh5CVdzQq3SBtz/sAhyk1SJaFgcnKilhdgv6BVmbw0XEpZlXQeOASN0r8Z8ENhWTAYyLoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yhJvyjvSYqbetSzS2HjlYcpLIAw8LSr2/kOj9TxuGt4=;
 b=QOJvsq4kwidpXEBsQVVLCnuz5SfD6tr2ak7nQ2vghGR9t55X161n8+Ca9aP8GkFKHh7J1QzIASGXzP0Rq3I7JsZVxP6wKlXgiQpQEnKlHkb3pKBeFcHVPKXvVU+WGzrqr/PiX/gqWa7zITWbXLZNvYmJADyLoY4GDxYGtDU37pI=
Received: from BY5PR03CA0019.namprd03.prod.outlook.com (2603:10b6:a03:1e0::29)
 by SN7PR12MB7322.namprd12.prod.outlook.com (2603:10b6:806:299::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:52:12 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::82) by BY5PR03CA0019.outlook.office365.com
 (2603:10b6:a03:1e0::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:12 +0000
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
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:12 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:05 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:04 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 08/11] drm/amdgpu/userq: add handling for set_gang
Date: Wed, 2 Dec 2026 10:51:34 -0500
Message-ID: <20261202155137.1102730-8-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|SN7PR12MB7322:EE_
X-MS-Office365-Filtering-Correlation-Id: 21aa2263-2b3f-4ab3-cc74-08df508c3b28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: hbrskluh0hquhDaZ6ggaheH1VN383i8hyD8fzWS1Kasw9Cr2Arvpk9ziVLaODtnZzN5ZI6se/52rTWyGEhI6RATjjFUgj0KWFIqfu487/FGh5NT8OvCyBu91Q8s2WBBk0sLUsZ6RYagmRu9gKm06jyP8UngGxc/BVjTD+1k1DeGOEbOrlO8H3b+8yPBr8snT/EN6j6FDXrQUz11qP4ZTu2bQh+/IgqXLxZ+/p7sLV31ZpEvUOFTFjhJdDENLk+UfbUftY2lJX9FapmczKaUd7xu8NFZ0JjM2xV4dw8Ka1zH8B/BXVjnrwK/vj6SYawIs/Y3RVg7f2HcqezpTHBZjnjJMvorimtqsCg/qeedj8oGg7FOG87v33h9gxYTWCb8zjUdD3u9gFJTAXW6TlxrMR8EQjwSCo2nCIuwxjRhtVdbnaR/dLCkT+iJ6+xU1vg/QYhpMO58/4P2lJqgGLthJpm3J3Y7VJCF5OTzdu14Dj+M0FEFlWwD+/5GhLAIb8iehK/eiS3rHcAhN1UfZEbwYtgcGel/MUii84OIssYY+mJpA1VTBV8syr5m8rOekrG1avkGl5P1/RTEPApfQ9mZL5joK+8plUItsvtfwOmAMno2MTak6vSZ1Wh0Bj92YU4CsJogtXEEVMiRS6x7ytAI2uoioDDCaLx4HefnoFVlZ6JthXHiCUJaOL2c3/9AfHj3KzWcJHAuptnVMA/MYUPXyrg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: et18uWHdJVAxSysCZBehBH7WhF242q4cB7pmauQ1cJ8Q903K8zjsD3j9RMg+tQ6MPPgT/NvIPiBc6G1powJGJE/UD+yVyoWuJFOha1NsVKIG/k//Ewcc4+nfHOFtKrGZzg2+nr+iDmOm/cy9hfIiALyKSkOQBibuNp02PQ8QBbenpko92BLPSshJw2lCtif6sO9IbqlPSG//LjTkL17QA5fcxUOVITRxMvKkxXqD0TpRn4hOgzqDVRnuggavAcziwzArzh1rbS9pC/OQzS3G0W+jQrwC/RlOU1/j0MoYGf9UuIBxZ92gJqmIOhNA8QP4hznDuTtt69632bJzTBjImN8Y8oxJgJkkkwCmhFp9tpZiRFsHBCdKa4y3vJCGWsGI3w5Il3wP5cY0dkWnSTWxjZ0OAXZIHU/BYIJLV1rryVPhVy0tcPJvOaZ8KSmoiY35
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:12.6811 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21aa2263-2b3f-4ab3-cc74-08df508c3b28
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7322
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

Make sure the ganged queues are handled properly in
map, unmap, restore, and preempt.  Need to call
set_gang to make sure the queues are schedule together.

v2: rework all of the logic
v3: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 40 +++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  2 ++
 2 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index ed6f3b67e8720..0785759967144 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -303,6 +303,27 @@ static bool amdgpu_userq_buffer_vas_mapped(struct amdgpu_usermode_queue *queue)
 	return true;
 }
 
+static int amdgpu_userq_set_gang_helper(struct amdgpu_usermode_queue *queue)
+{
+	struct amdgpu_usermode_queue *follower_queue = queue->gang_follower;
+	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
+	struct amdgpu_device *adev = uq_mgr->adev;
+	const struct amdgpu_userq_funcs *userq_funcs =
+		adev->userq_funcs[queue->queue_type];
+	int r;
+
+	if (follower_queue &&
+	    (queue->state == AMDGPU_USERQ_STATE_MAPPED ||
+	     queue->state == AMDGPU_USERQ_STATE_PREEMPTED) &&
+	    (follower_queue->state == AMDGPU_USERQ_STATE_MAPPED ||
+	     follower_queue->state == AMDGPU_USERQ_STATE_PREEMPTED)) {
+		r = userq_funcs->set_gang(queue, follower_queue);
+		if (r)
+			return r;
+	}
+	return 0;
+}
+
 static int amdgpu_userq_preempt_helper(struct amdgpu_usermode_queue *queue)
 {
 	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
@@ -968,6 +989,11 @@ amdgpu_userq_restore_all(struct amdgpu_userq_mgr *uq_mgr)
 		if (r)
 			ret = r;
 	}
+	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
+		r = amdgpu_userq_set_gang_helper(queue);
+		if (r)
+			ret = r;
+	}
 	mutex_unlock(&uq_mgr->userq_mutex);
 
 	if (ret)
@@ -1446,6 +1472,13 @@ int amdgpu_userq_resume(struct amdgpu_device *adev)
 		if (r)
 			return r;
 	}
+	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
+		uqm = queue->userq_mgr;
+		guard(mutex)(&uqm->userq_mutex);
+		r = amdgpu_userq_set_gang_helper(queue);
+		if (r)
+			return r;
+	}
 
 	return 0;
 }
@@ -1591,6 +1624,13 @@ int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
 			queue->state = AMDGPU_USERQ_STATE_MAPPED;
 		}
 	}
+	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
+		r = amdgpu_userq_set_gang_helper(queue);
+		if (r) {
+			dev_err(adev->dev, "Failed to gang queue %ld\n", queue_id);
+			ret = r;
+		}
+	}
 
 	return ret;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index a58f0c0a671c6..0f64db8c1a05e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -102,6 +102,8 @@ struct amdgpu_usermode_queue {
 	} userq_vas;
 
 	uint32_t	gang_ctx_array_index;
+	struct amdgpu_usermode_queue *gang_leader;
+	struct amdgpu_usermode_queue *gang_follower;
 };
 
 struct amdgpu_userq_funcs {
-- 
2.56.1

