Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FCA606A325
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=s2JfeQzA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58C8510E025;
	Tue,  1 Dec 2026 05:32:22 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010012.outbound.protection.outlook.com
 [40.93.198.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38C1510E025
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s0Ajq9aj5F3x/jONobC81u2ANwpytsQXbtAEWSbp5LnxGlWMEL2JnG/qu/m2o5J2LyA2sLA25rnU9cNr0Kn0Vu2Bk4zSIth7Njsj5GVarZ8bgl9Wxc84oHq8T9idSLjUziA0ce+usLOKX063rlHEF44yVndtR3j/p5LuABhOUhEW1qE2y/7owYXVMRsMBi+crju+1TRfnaUw2gzyBXgdBq6VY4UCUmx/+ynUIxx9r/+GlGUsDXaoTKxU6xaHR8WISGe//h0cAcbQEnwMXJumGMc2Z37x6rbw+s+fxkqyW0f3UfcH7H8wJrZGT+EFvrbteuu9ZzxiVLWXqS+I/Cd+1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mk/SDI6Cl4p5EeR6fcFzWnPuVsGH8NHFTN995ph1JD4=;
 b=P9hvTYBj7XlkHA2s0Y3wORF28eVwvcn2H110Bw6tP0EqmvkyZ1bPPCCbZh+ysAG7ORkMzZhEPc3lXXr1lt/EIlcJ2e6RBCyGO/Pu6VZPqb+T8u/8edYKE9Fc10dvxqsC/bG0VK5n7DQIFpICWHHR9yTSaSKpRvwJF4uX8HDkEZS6v7hWkS1IrC6eWB56OABjw5OdF5nj6NmmGVUwgpZsJ0uJPzsVMY+BXo0grf6atbjzFJ2MShiXaUDX8klD4OTCfzMrw1lMVhVs9UeZoyEGtRp75LqG5KWHyGEpiBMKyr4jnxsNDx2ih8spZqJ1xNRuO4taFHW++Ptosyv3iX4+Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mk/SDI6Cl4p5EeR6fcFzWnPuVsGH8NHFTN995ph1JD4=;
 b=s2JfeQzAfXSEz+qwKQ2KBMUX17TV6so+q3dfnMT/U4l/OmwsdP571RLNTWp8SO77KnKsYHpgoeWjoPyglN32Ox8qodc0VUoQJXwdLq6ejGqnQ3D/gD+j+IIJpyv23xf7KwtUkhzXYXGq292rNzkcGEMj0iik1QnJVrqrstaEsN0=
Received: from SJ2PR07CA0016.namprd07.prod.outlook.com (2603:10b6:a03:505::16)
 by CH3PR12MB8903.namprd12.prod.outlook.com (2603:10b6:610:17a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:32:11 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:a03:505:cafe::1d) by SJ2PR07CA0016.outlook.office365.com
 (2603:10b6:a03:505::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:11 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:11 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:11 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:09 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 03/11] drm/amdgpu: Cancel WAIT_EVENT waits when a queue is
 removed
Date: Tue, 1 Dec 2026 13:30:46 +0800
Message-ID: <20261201053159.2550315-4-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|CH3PR12MB8903:EE_
X-MS-Office365-Filtering-Correlation-Id: c34c2aa6-67af-4ea5-8ee9-08df4f6c732d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|18002099003|22082099003|10067099003|260925021911599003|11063799006|260925021311599003|56012099006|260925022911599003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: dP0cPkFcKQ2G8vuXF1pEd1SDBWQGx6DGQxFE2wS+3rsZfafQBqEar6BqTHkFlpX00gtrpnMIBzCbpkPduAucsfjTcHO/ljZX+Fe6b6uEviFNEUanqAz24NTMITczuSg2E0KhLgnI0IQIl93WiscDXAnAO2gHcWLhvJHtAWHv6NgBzmN2tpZ9GLlbnMu/Ga9oHNQZHiopXe/Oy7GWF2NGMvOD105hwyfbQOfa4KtEQr9lfosL8K3GQBwrwX5/lQzOT/gzYO/flKwrlGHf8l0ihtG9I4ZJgHuzARyOToFjfKBuScUSy4eZDnwxqe4dASyONu3NFGJEmHJ8lWDR037FxKG6cu2YGBCwX0bG5yoPQSmY6cvkJhu9egE+XrtoGilmxtDEVQgvL9xr+o1W4u/luliYsoUDVGOPcW8IPFFUuxqLmffVW1ejKzMzqwxkLe1ccDQ4XVSFf9BIQLA4h9bfoR8YZaNUEIBFKYnmKAL1L4pk9zUYk5KNESJAFUkS2ee9RSx2WLHvbYIxsupWrVQ7zG9YUUpMnUgsqq6mLC6xXxYvzTxsO2xD1TqJmrNRP36SfYW+sKVGSl63q2qLNXRU1yI5ToW15gjdmoF/iVMQQWA09zaaoJtjFKVBYJuTvvAs+oWGkXiMiN9OklASLxm1U/f68XJ9XNorpQqw3CetIz3iHLIfNTzELmbOYex23gGH4CxTFd6pj5aNZ4JOmlQuoA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(18002099003)(22082099003)(10067099003)(260925021911599003)(11063799006)(260925021311599003)(56012099006)(260925022911599003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NmK+l/w8fqkK6HpsbrDqTABJvhyq5P22UIdeaQrfsbgzF/HVOV+bCVvEhfWiyLLfymwTzIIY/rRtqjgnFz5N4SfqjrPzrAEIRv4TrvLLyeeJIdU7pu7YIlQt8uGnjhOBb4K4b2BpRUWARWAhZHJlIANsd8xLT/lWeR/DvT5DUBLhhpO+oKPoYQ1QTlUVkK8zX1Hw/YEIZmns/GL8g7fLKS7Qr9HqOYyoxMvIhQ4r6TQC88qTpQCfcPnV2MRAlud9imWB8LPWrv28m37ISlBK3vIXxp4Wio+Kx2sKTm4/cuHMNVTzJNADTDTS95Q2VF6G43QcBkHVDIS8/C83ybGctlXYyIv/3b9MhOKjO5aXG9osRQien+BA3RWp0gc33H4817dId3snrImr20HCpiv01KUeBJIOpPbF8FVermE3PFDiKyx5m8XDYvC3uBFk7kJ0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:11.6308 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c34c2aa6-67af-4ea5-8ee9-08df4f6c732d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8903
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

From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

Queue removal wakes WAIT_EVENT callers, but their wait condition
does not observe the closed notification state. They can sleep
again and retain their queue reference until timeout.

Check events_closed in the wait condition and return -ENOENT when
no matching record is available. Use READ_ONCE and WRITE_ONCE for
the cancellation flag access and document the removal behaviour.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c      |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h      |  5 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c | 15 +++++++++++----
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index f60a9b437cff..310f254d23ce 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -95,7 +95,7 @@ static void amdgpu_userq_stop_events(struct amdgpu_usermode_queue *queue)
 	/* Match the IRQ producer's lock order. */
 	xa_lock_irqsave(xa, flags);
 	xa_lock(&eventfd_mgr->ids);
-	queue->events_closed = true;
+	WRITE_ONCE(queue->events_closed, true);
 	xa_unlock(&eventfd_mgr->ids);
 	xa_unlock_irqrestore(xa, flags);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index f2788f1eb2f1..6fb350a83328 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -102,8 +102,9 @@ struct amdgpu_usermode_queue {
 	struct kref		refcount;
 
 	/*
-	 * Readers hold userq_doorbell_xa or the EVENTFD manager's ids lock.
-	 * Writers hold both, in that order.
+	 * Bind/IRQ readers hold userq_doorbell_xa or the EVENTFD ids lock.
+	 * Writers hold both, in that order, and use WRITE_ONCE.
+	 * WAIT_EVENT readers hold a queue reference and use READ_ONCE.
 	 */
 	bool			events_closed;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index c21a10c4c5c1..5558446128f7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -447,6 +447,11 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 			goto out_put_queue;
 		}
 
+		if (queue && READ_ONCE(queue->events_closed)) {
+			ret = -ENOENT;
+			goto out_put_queue;
+		}
+
 		if (signal_pending(current)) {
 			ret = -ERESTARTSYS;
 			goto out_put_queue;
@@ -458,10 +463,12 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 			goto out_put_queue;
 		}
 
-		remaining = wait_event_interruptible_timeout(mgr->wq,
-							     READ_ONCE(mgr->dead) ||
-				amdgpu_wait_event_has_match(mgr, args, queue),
-				remaining);
+		remaining = wait_event_interruptible_timeout(
+			mgr->wq,
+			READ_ONCE(mgr->dead) ||
+			(queue && READ_ONCE(queue->events_closed)) ||
+			amdgpu_wait_event_has_match(mgr, args, queue),
+			remaining);
 		if (remaining < 0) {
 			ret = remaining;
 			goto out_put_queue;
-- 
2.50.1

