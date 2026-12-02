Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F37606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rHbrTxYV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4122B112039;
	Wed,  2 Dec 2026 09:50:55 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012024.outbound.protection.outlook.com
 [40.107.200.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 233C5112039
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sk4mateAuHtC0Nt8Q4uNcVcQOMB4S5pasuxiatgtycSO53lubQY+cMSk3yt8bXnK91xKY0XhrP4zTlja/FAnCMG/AYmuBTf7xlSL+D6lV+PTYg7Q/8r0VGtgoHzZ07zWn2NxijirjCY122YW9c2oPbXxjRO/Wlaw0ktdtrST4pAB+H+XcYil8SFbJE53rPss95tIoiJfps47QxPj8Nh/cM3Zezzbxyqzv8XnhcATkwVy/xr3EyGale9Xv5+9DdedF/uMvA4On4oghoWndKqsRpi2ioM1VEbv6RCA/E/HbNsRZ8Iut7yG1HJmsq8CzOCuB33nTomjpzZ2Y47vBsrw2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I2Q1CSppapraRXCxTdE3HPO7WwTSmETkXaQWEhvwSh0=;
 b=wUA4ZXOeh8Dv2vm25inmtBEGwqQkiWSWYJ1NdU2DaEJuxv33cL5JTxLZ39lm9X1kh+nduxHiUtLhNoRYdCuT7QuuPG3nBSU76IcmpQPeC7OIjChtLv5zjmG6MDuG07Or4Wt+d1vsZFECtDHpyYuc6PoyX3rcXQA0XO8suGC1NFYlXlAtMd3rDjNiirVsnUmeSXdEXIuLCuiNQ9wDsXJIWX+RpQP9wca96Q0/DrGUiKCBpeiWuj0HhCLKrDiKkDbNZNHITG2kQsENT88wGHDp09h3h84xfV7U9Qxg6sJbL8ne78oUtGPP9M2IhXiJeVfA1l1H933naZrZ444NS//uEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I2Q1CSppapraRXCxTdE3HPO7WwTSmETkXaQWEhvwSh0=;
 b=rHbrTxYV6bb4PjpWfUAKWYWjZlIyG6DXiGg7yi9Uz1STPVvN/8UpbdHSv2UGCidd5xWtVuIgQ35Ixl3ry991a2W9CQKUchmul5N7KSAesShUenWo+WG97gPvpIwD0qARUyt1uGO57390xWmFiJwmr4YqOgHjphs/CzV2DDSYldQ=
Received: from CH5PR02CA0014.namprd02.prod.outlook.com (2603:10b6:610:1ed::18)
 by SJ2PR12MB8847.namprd12.prod.outlook.com (2603:10b6:a03:546::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:44 +0000
Received: from BN1PEPF0001854C.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::ac) by CH5PR02CA0014.outlook.office365.com
 (2603:10b6:610:1ed::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001854C.mail.protection.outlook.com (10.167.248.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:44 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:43 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:42 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH v3 08/14] drm/amdgpu/uapi: Add the QUEUE_EXCEPTION event type
Date: Wed, 2 Dec 2026 17:48:56 +0800
Message-ID: <20261202095013.4175988-9-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854C:EE_|SJ2PR12MB8847:EE_
X-MS-Office365-Filtering-Correlation-Id: 076fa459-15ca-493d-a88f-08df5059bba7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|5023799004|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: LwB2HTxZ+LIMKkE2DTcQlzWOcvV/h66qs0DOPfFJsUsPrjcaCTnp/vlLDddIAgefYiCr/mbu8UCKGYX+zM5z97xwOJfqGvsGvIVLafbzTpyylp1PhqgfnmpkNnB/khWKQluTEvK2KzC2DYTgsNoifpUBroBgEIbKnL7lo0pDz1sTpfzbblEMABfP1hBgAqFn52NVz9kWMxMJGg0dXHkaBIrQY0jD8wS5qvVeioop5K5DuZ2jjk2NGtj4/jhd+6PZuQMvOrqKe1EUN82iFdgicEZuIfK0CMBs0UE+25rtTpS0MnWf90Kdt77OBbQ/tZBvIMGTpGvv9ECtBgLO4twQCrzuGTel0RB6kLkk20J5h6GDTD7pxyxnwQgypCoq3fp8asEpycl6wwKYBqtEMfE+XSrLaonPAl61P088ZVhgTqYqo05RJpHyzjU6T9rXoVvmHg+pvAl6JToJfZALOxM3SUw9WmSKXS14xYreOk+mlR8lq9xzi++ajQe5DoT8s5SpjODDr4RlriUPxVtg3Yj8lIw7kXfNdDHF7bHHBMJJGitag5+JlKmzZPQxG32gqQ2V/QkxhN0yUw0XzkJO5UKt2dNGmlcID0FwS1U/aXnuvFuBFcUOow2plJEZKa83flKkI0d6drpPK0F8G+Mn0iIkGoDTvZEUcxzoNCo4TX7tyl/whn5/zfH7JUWEIZJT8gLSA5ymznAkLoNKWW0h5m8oqg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tHJC4JsJ13ydgYwQ9u0VxrJCuBO4Ymxt13XhQ7O5wvH3OiLt1e/UqFW2vSbap7X4QfF10+YE+wkzp8Wf+XljuPQd6pZcI0QrCoDhhJCCBWfoK4TdYWvgYFZtNYE/dwtjnM9o5fr7gCYhCEnSRLDxNb+ZV/JN12b/9oPXvqe0N7MDDhCRxVmb99lxdrvubdItcntS+F5RuJ1u9QDF147YerOhbo/p/nAS3c+P5hqDZHtKepJ+N1NXnibQXZdGmTFpnp7jZp8WGlDPNJ1tF2UOpE+vLfO0kNYFhEn2bgX3kcXwSnMWZlfmD5/seIrt7Bwk1P04azhiIPBAnHkuCX0BENx+ak0LZ5TtIWNR91D90u9Sw+a/JdWHT2OTctbJMV8wHKVn1cvu/4thhC3qH2OXcHk3LyywryVsw9xtcdN++plzApP8iFACdA3t1UGJbMBK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:44.0109 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 076fa459-15ca-493d-a88f-08df5059bba7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8847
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

A trap handler reports a wave exception, e.g. an abort, with
s_sendmsg(MSG_INTERRUPT), M0 = (exception << 10) | doorbell_id. The
ROCr trap handler does this and then halts the wave. For KFD queues,
KFD finds the queue from the doorbell and wakes the runtime. Nothing
reports it for user queues, so the runtime is never told and waits
forever for the halted dispatch.

Add DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION for it. It is queue-scoped,
like USERQ_EOP and QUEUE_RESET, so EVENTFD subscriptions require the
queue_id of a user queue of the file.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 Documentation/gpu/amdgpu/eventfd.rst    | 5 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 2 ++
 include/uapi/drm/amdgpu_drm.h           | 3 +++
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/gpu/amdgpu/eventfd.rst b/Documentation/gpu/amdgpu/eventfd.rst
index 1ad34abf1322..d68c6f781b05 100644
--- a/Documentation/gpu/amdgpu/eventfd.rst
+++ b/Documentation/gpu/amdgpu/eventfd.rst
@@ -57,8 +57,9 @@ Queue-scoped events are associated with a user queue and require a non-zero
 ``queue_id`` belonging to the same render-node file.
 
 Examples of queue-scoped events include
-``DRM_AMDGPU_EVENT_TYPE_USERQ_EOP`` and
-``DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET``.
+``DRM_AMDGPU_EVENT_TYPE_USERQ_EOP``,
+``DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET`` and
+``DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION``.
 
 The event-type definitions indicate which events are queue-scoped.
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 42fe741ef9ca..6b950f58937e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -649,6 +649,7 @@ static bool amdgpu_eventfd_queue_scoped(u32 event_type)
 	switch (event_type) {
 	case DRM_AMDGPU_EVENT_TYPE_USERQ_EOP:
 	case DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET:
+	case DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION:
 		return true;
 	default:
 		return false;
@@ -662,6 +663,7 @@ static bool amdgpu_eventfd_valid_type(u32 event_type)
 	case DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET:
 	case DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION:
 	case DRM_AMDGPU_EVENT_TYPE_GPU_RESET:
+	case DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION:
 		return true;
 	default:
 		return false;
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 543f698b83cf..37e1787f99c9 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -229,12 +229,15 @@ union drm_amdgpu_gem_create {
  * @DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET: user queue was reset
  * @DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION: GPU memory exception
  * @DRM_AMDGPU_EVENT_TYPE_GPU_RESET: device-wide GPU reset
+ * @DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION: a wave of a user queue reported an
+ *	exception from the trap handler
  */
 enum drm_amdgpu_event_type {
 	DRM_AMDGPU_EVENT_TYPE_USERQ_EOP = 1,
 	DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET = 2,
 	DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION = 3,
 	DRM_AMDGPU_EVENT_TYPE_GPU_RESET = 4,
+	DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION = 5,
 };
 
 /**
-- 
2.50.1

