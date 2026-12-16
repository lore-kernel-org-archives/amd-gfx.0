Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A293606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WcBqskU5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05972112503;
	Wed, 16 Dec 2026 08:14:46 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010071.outbound.protection.outlook.com [52.101.61.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C200112500
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MyHqegg0WdURUkHhLV+uJG2meK+QRfdnYESF9FBR+XJLGApg6OE0k0Bn0St4uTocMksQrz4JuNEZb1HAX17i0JyUOhSVUmYRyehb2bEm4kxbfNJA54hsU59K0lcQ0rFZK7g2/Kp/B53193DiPehjka1B4mxnQlXobWIH9wmB9rybK4R+ddpXL/z4wZQxTLmY4Ucd7hJiDD9cZ+ZQ1y/dWIaPY/CZmI4q8led1VymO/qxLaE6i8BENCkD8/5Z5lMUkmXYqcYXaJl7Lg1lRicCEuNfiR4gDpPis4dEi0HNqUazVXfZbIItOnzyL14XmHig/UUiS3EtS75hjF0zHhheig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f+/88AkIwRjvFGkyWCPTVNjIBGZzSp66p/4d8GgLrP0=;
 b=Bv9by120rIZxIeQtMXZN405XMKXGNGXksmPXhFJbLZQGrf4kFa4LAwU/P+PY3tbU/Y5jIFjMW2UNGWaJlEhzSGrFfOIU9EdJNEMRLBRM5P3uBpOdK5t493Z9O0BqLPWzZOMMa50RLY48ftEDXSQQ3uGxVcxl1iUl3fYTw1QKO312NIxCVBsk1ZGxBua/qtF5IOiYqR9aJhpzOMXS3hO46377JurG2qGla/fru5nzZ1kQXqTP9+gVjYTGmWd/QTZ0mg8jHmS7u+ZBacak5aE5J73PL4e642fn/ZD0+Y3LIlP1rPN0wnSrYV/wiiFBqETWWpCkr6bzm5dH62f+iigwLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f+/88AkIwRjvFGkyWCPTVNjIBGZzSp66p/4d8GgLrP0=;
 b=WcBqskU5eaPGNNtDJyZ0whAvMlxQaQki1c/x3xyKdDKXEDFyyj2LkPleyLnEXUuHxlNbgXFzDXoC1F4T4VwqquqqqMzFnY/VrkiTFNVIN7tKXLkrqzqxfFc2rAKp1fBBIpIojHRJEBgvfVTfNjmK/Xhgjw35BQlneyHJcHXkHHg=
Received: from BN0PR04CA0131.namprd04.prod.outlook.com (2603:10b6:408:ed::16)
 by BL4PR12MB9508.namprd12.prod.outlook.com (2603:10b6:208:58e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 08:14:27 +0000
Received: from BN3PEPF00022BCA.namprd03.prod.outlook.com
 (2603:10b6:408:ed:cafe::67) by BN0PR04CA0131.outlook.office365.com
 (2603:10b6:408:ed::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BCA.mail.protection.outlook.com (10.167.248.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:27 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:25 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:23 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 07/14] drm/amdgpu/userq: add a helper to signal the fences
 of a queue up to a point
Date: Wed, 16 Dec 2026 16:13:19 +0800
Message-ID: <20261216081405.1981029-7-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCA:EE_|BL4PR12MB9508:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fcd7539-ab31-4342-5a0c-08df5b4c9a53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: qFUgrV9c6rlLppoGmEZ3qinJwVpZ0IdwxyjqxNG8tFgBLnteY2Xk0xUamp8kFPqEs3JfT2+395MiNLRYkXLpIYshqDAjPkZDHHDnTY/UXPoC9fZBeotQP6jgF18Jgtlxe+xr8HTbfDyZ1LeRnNCTovy+eGAhjtaXLivRowiL3O86oTCQpyZ/vJYRb+crs7YHiwlY12qJFqtzQ6Ac/+u1P2gY4og40GfO4YeTtC+4jgGtAFy+B44eFtKpzOHj+SXxqAoYVEP1g8IamsOSRslI9BniTph4Ps46mj1giS1QFFttxxIjqHgrN5n+3VXu/Icy+QZb01VPGSFi6etd8bqTNDJaWGo7sKm7/Csr+YSCyi1ZPD89dLmMjCkozy+etiQeWSWMVgvnI1u51xwh4SsC1YK84CPfiMqkwJNQeGSF+1K935SUfd3eaqJ+wBGYMgUPjosUtzq1HoJzYvG+NfXm0vC4+KImgyHEM7/aiLvo9TEt2iXeW4f5Zd6vw1v0WOkPrkeu6bl+OAJddm9tzZOsDA8eBKoulbf2tuXoLPYsjGPgMJZY++u+DbzeyBowInLC2AFz7Z8xSE4zxdTgjsy7S6QJhcs7gMrYt/ah5j2UMqzlyIIbgtCkwLau4crPiaYC6FJhp8kkUYG43Xhph7ivebRrdFDhMNNn2/i/4JoddZsdhxJDpaLyTgNMSgeR0rEx25Mee78t+jvY5i9LNVz6rw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CUbSoub4ZbCOjkF86YhBWMLfX7zXIUg6Un7i5JbzvudhQTFSPjNE+16rckuIey9vIa2z6gDdaXe+PYRNqQHr8x6DQ8gLeNcX33BgSysQVXlWbhykqlk5P7cwwhnL0h9JskXbl6oyHWxtKeRSLKP9T5I0Kt/tFcfqPQMczNkrHirRFHUv6vAt//YNRHaA+21CCr3IFKATsdfI7om5lr1n157b17qKOPSjNpcq5H4L2eC2jWm63MIzoygeMQI82/Te3u4wTkoefaJvyQAwT8Sg7EbYAPu08cgKqFDzooSXVcYSnqdsOCnu3fCoEtA8aYdN/9vWaP0ESR/T4oDo8N+1Sg1CVVc9MF5+xGitvVDiDXXuJxvCakbgvd6gc6TeO/2/0iL0ivgLIR9I02kxCF0SuIrd4mTlzMUL0kgRJrNsHMpDEk+eaCCiigcRhNjV9/s+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:27.4269 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fcd7539-ab31-4342-5a0c-08df5b4c9a53
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9508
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The fence value of a user queue is the write pointer of the queue when
the work was submitted. amdgpu_userq_fence_driver_force_completion()
signals all the fences of a queue, as after a reset that dropped all its
work.

Add amdgpu_userq_fence_driver_force_completion_with_seqno(), which only
signals the fences of the work up to a write pointer, with an error, for
a reset that drops only part of the work of a queue: the work submitted
after that write pointer still runs.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   | 31 +++++++++++++++++++
 .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.h   |  2 ++
 2 files changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index dd976a50e053..d20dce32168b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -460,6 +460,37 @@ amdgpu_userq_fence_driver_force_completion(struct amdgpu_usermode_queue *userq)
 	}
 }
 
+/*
+ * Signal the fences of @userq with a seqno up to @seqno with -ECANCELED, eg.
+ * when a reset dropped the work that would have signaled them.
+ */
+void
+amdgpu_userq_fence_driver_force_completion_with_seqno(struct amdgpu_usermode_queue *userq,
+						      u64 seqno)
+{
+	struct amdgpu_userq_fence_driver *fence_drv = userq->fence_drv;
+	struct amdgpu_userq_fence *fence;
+	unsigned long flags;
+
+	if (!fence_drv)
+		return;
+
+	spin_lock_irqsave(&fence_drv->fence_list_lock, flags);
+	list_for_each_entry(fence, &fence_drv->fences, link) {
+		if (fence->base.seqno > seqno)
+			break;
+		spin_lock(dma_fence_spinlock(&fence->base));
+		if (!dma_fence_is_signaled_locked(&fence->base))
+			dma_fence_set_error(&fence->base, -ECANCELED);
+		spin_unlock(dma_fence_spinlock(&fence->base));
+	}
+	if (amdgpu_userq_fence_read(fence_drv) < seqno)
+		amdgpu_userq_fence_write(fence_drv, seqno);
+	spin_unlock_irqrestore(&fence_drv->fence_list_lock, flags);
+
+	amdgpu_userq_fence_driver_process(fence_drv);
+}
+
 int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
 			      struct drm_file *filp)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
index 0bd51616cef1..0407c8c2575f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
@@ -65,6 +65,8 @@ int amdgpu_userq_fence_driver_alloc(struct amdgpu_device *adev,
 void amdgpu_userq_fence_driver_free(struct amdgpu_usermode_queue *userq);
 int amdgpu_userq_fence_driver_process(struct amdgpu_userq_fence_driver *fence_drv);
 void amdgpu_userq_fence_driver_force_completion(struct amdgpu_usermode_queue *userq);
+void amdgpu_userq_fence_driver_force_completion_with_seqno(struct amdgpu_usermode_queue *userq,
+							   u64 seqno);
 void amdgpu_userq_fence_driver_destroy(struct kref *ref);
 int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
 			      struct drm_file *filp);
-- 
2.50.1

