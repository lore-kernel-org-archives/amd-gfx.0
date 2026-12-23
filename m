Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06265606A337
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T9S43qiy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8019410E0AA;
	Wed, 23 Dec 2026 08:52:02 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010048.outbound.protection.outlook.com [52.101.56.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AFCE10F146
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:51:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CzjX84i5CjwM8ui9FhELlS+Z1SwrHTbz1RVRJdexknbJ3JFxwAfkLMOzpMFP9+XtMY7AZllvnE70LJ7cOvVxfG9NzFR7s10ohBOvj6kWm1iKrkvQtS0TrMF5wobsa5QbuJsnjmcp595t66nvsK8ntKFPLFHr20/tnHfnv/r+gYghydeBbBihrbEgtO14jXACzQkoefUHM5rfQTuJmDzFVWSd8ngkzFs/sIfPKhzIbyMgYKUG5nHPUYmngJ5rHJ0xVoGntvcFmKpuf0AJ+kBlScqQPAr8zSY4H1fxnNpTkiMb7/QR6Cp6tD4yqBRBXf7FkYhE6h7bxg7AAs7gYNe1qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IsL46qnUttf3wc5ArCRvR0ibdMFEGN1UCi2mOCncAuk=;
 b=tWvVl6CEiRxHrdwWK3TV/4KJEeDBrBcCNNmavqraFyAO2GozCYiVHjgxsEoI3HHTNcCn4ZdOtpnCsMltG5aoYOoxbG8xlj8Sj3Yqp8soSdcDTdbnhfc6KNTFUggmgfwBnOJVRPIcU8wc0IUSjcfaHI/XohRYg+NkGq2/b7+6gmUQLMuVjOj2XEmE43a7UoI+JTMx1nCoIPaDO30n1vkQk+Qm6vtOJkNcccYzFSC/VspAtgTy1N8Z2tHSf3WAhj+BqS8xksVsj9glmjKSmbtoSBavF+Z7sT0I1MQvoVpCvd9KyoPXNlSxYvsJZ+620i2c2db0uqo4a7JUVGyb4FO4pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IsL46qnUttf3wc5ArCRvR0ibdMFEGN1UCi2mOCncAuk=;
 b=T9S43qiyzYOa5EXffWnjcX7Tn09hHG8tu5gkrfqOCzBs6J0PyIZbOEcPis2twHKkJhesUnFif3BezaH8a40ktgfTw5roA46mR+8g59AEuMO4aQTuGKQ0Nj0WZPCWIDzJF/D12Fa1ZNX+zDezvzktC4DAfH2Ha9a5GaaecFPj9k8=
Received: from DM6PR02CA0132.namprd02.prod.outlook.com (2603:10b6:5:1b4::34)
 by PH7PR12MB6666.namprd12.prod.outlook.com (2603:10b6:510:1a8::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:51:48 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:5:1b4:cafe::8e) by DM6PR02CA0132.outlook.office365.com
 (2603:10b6:5:1b4::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:51:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:51:48 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:51:45 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Pierre-eric.Pelloux-prayer@amd.com>
CC: <Sunil.Khatri@amd.com>, <Jesse.Zhang@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH 2/4] drm/amdgpu: Add a helper to collect per-client user queue
 statistics
Date: Wed, 23 Dec 2026 16:51:05 +0800
Message-ID: <20261223085107.1784461-3-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223085107.1784461-1-Prike.Liang@amd.com>
References: <20261223085107.1784461-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|PH7PR12MB6666:EE_
X-MS-Office365-Filtering-Correlation-Id: c5654974-fdea-4316-2d5d-08df60d1fac8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0yu0NzeHjvzsSufTzgvWCLdG1Bxe2yiMOs/uYrc8OVyVsb6DYzsFNSzvxCQys9TGeCWkUWRaUdlQ0mulPXp67cP/DCobTPnmUxIJfB7NVn19Dq3C4viUck/PZgPYHbcYoi/mshyi91i6wFfOhh1JZulOUs+KgA5qdnRkOP9VSfP3K3Xntnkr/aiuWPiW35jPwJdp2b/Wcdr14kw2+bRf6Ju6S5d9uNX4PAEqlqkfYtTL6JRxD1RwSEOp2DdCQRvorLxTaq47/1JhNJxGa/G6c8Rt2RzDp85uxYV8MziqN6u3XnIIf42KlDnqxNoptnk+gd1O0dkd2JWI9X9W4qYW9tCRGHAFNB1n6J8/ggo8RTd5qyGvw8Ix5ZW9x3qVNnYGv28yUWBA+9rDNAnHblWUAMlKn+KF8EXMUjUNLKe4IdLfZrrtb9Se3y4mCLlFd6ujD1OubjHsFGdDve1nywkb6DxlSbHwH9g0v1hsz/JwVeZzzI38gySbfPr9MBE9jbNHjuTj1dgTMwkjsFQjLi6HhfoRWAmwrEX/1fdupyduvN0OTt0AtLwjUms9SfiOm8SP3DrMhI0DrHdx9Dh1bBVmLM13Y5teRXVLgfO2hI7cqRPeFOJSLX37gnIX2kX0JoQpNnQS6Oe1TOYMRxwqA9kXipnB0OVu2dsGrwynDzvkyrhttMU/3s7a3WqE4PPTgr7v4dhHhDdnbbE1Gan5MCCrFw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2+Yr0LRgEOxrmsv+5UYUDdouYbenl64m9ai+BWN0Op6NvbXzvSvTyW8R/Ok9DD3QAFMrARQHhMcrmbIYCLnXF0ON8HBF+436FbtTFoD63F64AOEtvWP0a7NC41nb0x1l93SDZ6nR0B96VBeZVGGZsEBtsYCs4/0vcUfwDkTXG2A0NLR6lhQDvi2O0Ih+3ways0ZIxIQoWrUeqnzMF0ESCDGZhB6zLPaj0KbXSwJ1rXvFJXekZNtn4Tyv6ZL1t8Kl+RcAfpj6ayKXcDiRqv+goS4lDAr8h8CtmxDeTLPzXSY00/5ClSUlSx2eNOtiF62FkJBObKFAP17cZgFTneyfRQ8QkJ31ZljFQKFin1Nci9Aow2Ub8SYLJruvFo64EhWzSBUkWkLJIg4om70vHESCHPjjE6PdYe7Uo2IfZhPL1K19lQwVLVNb8RfeCLLNmajq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:51:48.0931 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5654974-fdea-4316-2d5d-08df60d1fac8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6666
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Walk the client queue ID map under its XArray lock so that counts
follow ID ownership even when queue destruction is deferred.

Sample each queue's state once with READ_ONCE() to count hung queues
and queues with invalid GPU virtual addresses.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 22 ++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  8 ++++++++
 2 files changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index c73a3da7f785..264fb5dca649 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1396,6 +1396,28 @@ amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr)
 	amdgpu_userq_evict_all(uq_mgr);
 }
 
+void amdgpu_userq_mgr_get_stats(struct amdgpu_userq_mgr *mgr,
+				struct amdgpu_userq_stats *stats)
+{
+	struct amdgpu_usermode_queue *queue;
+	unsigned long id;
+
+	memset(stats, 0, sizeof(*stats));
+
+	/* The XArray lock pins queue membership. State can change independently. */
+	xa_lock(&mgr->userq_xa);
+	xa_for_each(&mgr->userq_xa, id, queue) {
+		enum amdgpu_userq_state state = READ_ONCE(queue->state);
+
+		stats->queues[queue->queue_type]++;
+		if (state == AMDGPU_USERQ_STATE_HUNG)
+			stats->hung++;
+		else if (state == AMDGPU_USERQ_STATE_INVALID_VA)
+			stats->invalid_va++;
+	}
+	xa_unlock(&mgr->userq_xa);
+}
+
 int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr, struct drm_file *file_priv,
 			  struct amdgpu_device *adev)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index bc763da006bd..0b351db11a66 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -173,6 +173,14 @@ void amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr);
 void amdgpu_userq_ensure_ev_fence(struct amdgpu_userq_mgr *userq_mgr,
 				  struct amdgpu_eviction_fence_mgr *evf_mgr);
 
+struct amdgpu_userq_stats {
+	u32 queues[AMDGPU_HW_IP_NUM];
+	u32 hung;
+	u32 invalid_va;
+};
+
+void amdgpu_userq_mgr_get_stats(struct amdgpu_userq_mgr *mgr,
+				struct amdgpu_userq_stats *stats);
 u32 amdgpu_userq_get_supported_ip_mask(struct amdgpu_device *adev);
 bool amdgpu_userq_enabled(struct drm_device *dev);
 
-- 
2.34.1

