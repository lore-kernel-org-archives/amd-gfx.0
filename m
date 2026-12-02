Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FD4606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uqGCuT3W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15DF4112023;
	Wed,  2 Dec 2026 09:50:39 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010051.outbound.protection.outlook.com [52.101.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9A2910E44F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k+EaOTO59dH3CwTPqR7BZxqmwqQ2bZHllm8Cu7aCeueocZqRw3ALMbid1hIRcoCTgiE7DFZfFxmrvAHSw+UWBbolGa9MwP7lXH5dTMWxhK/Wffd2chvX+RcPYJAJxwFVKti25A0sHVVyhXCMhswShgLrKv1i47FoEAxpiwvvDkJX6GRyhj/r2al+1fgQlfmb2Uh0X/iiLB3K+qGUkPQ6ZYa+SbUjSyYxOj3/2DHtAspkdCSEdYIz9/xnIARyz5hWDWZ8pCk8RtPKln9I2IcBf9eJ0H/O9mwrap6OCT+IbEqJ/KKB7RQazHtPChSGa+ud6dUmUP/ukj9ZDcDoqf0Rog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZpHnfp2a6aNegHnBZlIDHAoC0/yIafBLsgR/nzCT1Zo=;
 b=d4Ula08xMmeFpqQbfF/oBizHtLx10PQdCl/SXB1lxpmiwfLaZntjyF+dKyh6xvrZuQ6J1OLb6dYkyR5IN8w5lolJccPycA1nFGFIGUeJtVnwzr8WoBCYDtT9X4k82ywk+hlkpjNCoFHgLlM7eFMULPihwBCc8jmBnjSQaD7SVz24vIOivGsNpEEPuvDFVaGUYVUNTX6JadJrSlphRZ6KwN4YBkNcUUqFz7CcsrJcbxRgzUg7KdDSEITXf2U2vyWB358YDhfnC2wxDgENfHRNQnF/79wWjGfw/uUg8neEcLBzw5gO6IZr85dlhbjozG1TbyiCaLcSr3mpsyTklPOsNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZpHnfp2a6aNegHnBZlIDHAoC0/yIafBLsgR/nzCT1Zo=;
 b=uqGCuT3WwLbMrRbJ9i1Wu96Hl839ZwQIXlObcNJJ++NifHA4uebYvrwO4nECNJCfPgj8z4r2LWLn6xjpaqsDJewI7fAv7KUifBD7moK2N7XCyXnb7irQrR6A09m0c35ZN7q8HAATwRdGI5unz6dhD/28qZqbR3hiaN3ZTHZja7U=
Received: from MW4PR04CA0284.namprd04.prod.outlook.com (2603:10b6:303:89::19)
 by SJ2PR12MB8980.namprd12.prod.outlook.com (2603:10b6:a03:542::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:28 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:303:89:cafe::51) by MW4PR04CA0284.outlook.office365.com
 (2603:10b6:303:89::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:50:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Wed, 2 Dec 2026 09:50:28 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:27 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:26 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:20 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>
Subject: [PATCH v3 01/14] drm/amdgpu: Document render-node EVENTFD
 subscriptions
Date: Wed, 2 Dec 2026 17:48:49 +0800
Message-ID: <20261202095013.4175988-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|SJ2PR12MB8980:EE_
X-MS-Office365-Filtering-Correlation-Id: f4a5001f-904a-4a16-a9f4-08df5059b284
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: /pgfb7DIV4sEAdBvytcMSwRUVFxjeB573Es3/q8xQmp5JVzhpglYnZfl9BTARylvIgRI99JwN7m9nrTCE+wtLfAJQkJZEyxlIUhk0iwli5rc8zVdZp9YQgBUPXS43b1ij/ogL+dL8mPxqiMCeZjjojlpG9YGgYi52gAJdenq2NJkGAIW/J8V6ZxWAnQI+YiHvcKIBnzqpctG1y1KREDaRSKe3pCd9U80pRops15fJrUMcCj6FV7o9FuJ/juaXjd4W2+5zM7n4EWAtOh3nivaaZ0PnK3mKg1NH0OnidPUt7NrBBGK5TVxi+lXaSws7O0C42Nb/dJ6R7+SKokRtLgrdWLRTtQklcFQumqWHl2FNzGWGVoIRgv0+sE+cQcHVBjx8Exo2flLUidM43ubG8cmiI5IoPpID8fIPlIngWvbDvBwP4Rb2KXddKHQ5I8NR4mq+i+talQt22sMGCDgq6SxafuyuJaHxN/gWMu2bwx6vGj1GZbmqvCrRY24fk7MghCC8UlAC2oiY/b1HLuz+HgfjgqDudWTtE2rAbJOdv2Fj2ZzOYFY4iZwKJ7q5qP8pyHr2J6nO6NWMwogM4ZDe1T8jZE3iogau26GQfXfQkBWTx2KheKEQYX0WxhfvgdjPYnk6azYlHDkQsiFldZCDmuSe92LMEhTpRQFVaGxQm2Yrd8OJq7uf5tUeBSPzUerqLoH0GAW+1CXtTVnfh7PMj6dag==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 93bajzgTG0O55Fp3E6J4wM2btTfrNid1ey5Xk8xI5nqnm40KqjCcfZ91OwpTX/EGrDFddq+IAbGFSSsaBHkxavZV23szEeBXIT3F0I+TAybScnKsDQD9Ljyj/VyCvYmX9BCmeSXZC43+5czEuaYNTokWQUjOg20AjiLNmZK32Aj8NjoTu/XiCpcjoOGlfLfdHWaWJA4UI0PR1U7o56xyOh1ZTsMJMQvfwK1q9JUyLtmfTBJeK75RpAYJhFwG/TfDdzlhHKdOnxG3VGnSCpAdz1UWLc8hPaYDvJWMSqPi05fcFt1iwX9MhtnUSwzecMRUgJ5hX8V20mDk+zdLnKch1BiKwkhL9pd/I8vXiMyn2IOKYkMaZtYcKYEphiiUpzARkdG75cVDfcLWgW3px11bX+uToLbSpJ1gPOmWC+OVZ0yLArGxKagH8ZC73T3ZWZ74
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:28.5912 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4a5001f-904a-4a16-a9f4-08df5059b284
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8980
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

Add documentation describing the render-node EVENTFD interface.

Document the supported event types, subscription model, queue-scoped
versus device-scoped events, subscription lifetime and cleanup, and
example userspace usage. Also add the document to the AMDGPU
documentation index.

The documentation matches the current EVENTFD UAPI and is intended to
serve as a reference for userspace applications using the interface.

Suggested-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 Documentation/gpu/amdgpu/eventfd.rst | 134 +++++++++++++++++++++++++++
 Documentation/gpu/amdgpu/index.rst   |   1 +
 include/uapi/drm/amdgpu_drm.h        |  24 ++---
 3 files changed, 148 insertions(+), 11 deletions(-)
 create mode 100644 Documentation/gpu/amdgpu/eventfd.rst

diff --git a/Documentation/gpu/amdgpu/eventfd.rst b/Documentation/gpu/amdgpu/eventfd.rst
new file mode 100644
index 000000000000..1ad34abf1322
--- /dev/null
+++ b/Documentation/gpu/amdgpu/eventfd.rst
@@ -0,0 +1,134 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+==============================
+AMDGPU render-node EVENTFD API
+==============================
+
+Overview
+========
+
+The AMDGPU EVENTFD ioctl lets a render-node client subscribe an eventfd to
+driver-defined GPU events.
+
+EVENTFD is a notification interface. It wakes userspace when a matching event
+occurs, but it does not carry event metadata. Event-specific metadata, when
+available through a separate interface, is not returned through the eventfd
+counter.
+
+The ioctl is available on an AMDGPU render-node file descriptor and uses
+``struct drm_amdgpu_eventfd``.
+
+Creating a subscription
+=======================
+
+Userspace first creates an eventfd with ``eventfd(2)``. It then fills
+``struct drm_amdgpu_eventfd`` as follows:
+
+``op``
+  Set to ``DRM_AMDGPU_EVENTFD_OP_BIND``.
+
+``event_type``
+  Set to one of the values in ``enum drm_amdgpu_event_type``.
+
+``eventfd``
+  Set to the file descriptor returned by ``eventfd(2)``. File descriptor zero
+  is valid.
+
+``queue_id``
+  For queue-scoped events, set this to the user queue handle returned by the
+  AMDGPU USERQ create ioctl. For device-scoped events, set this to zero.
+
+``flags``
+  Must be zero.
+
+Userspace then calls ``DRM_IOCTL_AMDGPU_EVENTFD`` on the AMDGPU render-node
+file descriptor.
+
+The driver resolves ``queue_id`` to the corresponding queue object during the
+ioctl.
+
+Repeating the same bind for the same event type, queue, and eventfd is
+idempotent.
+
+Queue-scoped events
+===================
+
+Queue-scoped events are associated with a user queue and require a non-zero
+``queue_id`` belonging to the same render-node file.
+
+Examples of queue-scoped events include
+``DRM_AMDGPU_EVENT_TYPE_USERQ_EOP`` and
+``DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET``.
+
+The event-type definitions indicate which events are queue-scoped.
+
+Device-scoped events
+====================
+
+Device-scoped events are not associated with a user queue and require
+``queue_id`` to be zero.
+
+Examples of device-scoped events include
+``DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION`` and
+``DRM_AMDGPU_EVENT_TYPE_GPU_RESET``.
+
+The event-type definitions indicate which events are device-scoped. Event
+producers may be added independently of the subscription infrastructure, so
+the presence of an event type in the UAPI does not by itself guarantee that
+every GPU generation produces that event.
+
+Receiving a notification
+========================
+
+When a matching event occurs, the driver signals the subscribed eventfd.
+
+Userspace reads or polls the eventfd using the normal eventfd API.
+
+The value read from the eventfd is the eventfd counter. It does not identify
+the event type or contain an AMDGPU-specific payload. Applications should
+maintain their own mapping between eventfd descriptors and subscriptions.
+
+Removing a subscription
+=======================
+
+To remove a subscription, userspace submits the same event type, queue ID, and
+eventfd with ``op`` set to ``DRM_AMDGPU_EVENTFD_OP_UNBIND``.
+
+The unbind operation removes only the matching association.
+
+Lifetime and cleanup
+====================
+
+A queue-scoped subscription retains a reference to its queue. The driver
+removes all subscriptions associated with a queue when that queue is removed
+from the USERQ manager.
+
+The driver also removes all remaining subscriptions when the render-node file
+is closed.
+
+Usage example
+=============
+
+The following example omits error handling for clarity::
+
+    int efd;
+    struct drm_amdgpu_eventfd args = {
+        .op = DRM_AMDGPU_EVENTFD_OP_BIND,
+        .event_type = DRM_AMDGPU_EVENT_TYPE_USERQ_EOP,
+        .queue_id = queue_id,
+        .flags = 0,
+    };
+
+    efd = eventfd(0, EFD_CLOEXEC);
+    args.eventfd = efd;
+
+    ioctl(render_fd, DRM_IOCTL_AMDGPU_EVENTFD, &args);
+
+    /*
+     * poll() or read() efd. The returned value is the eventfd counter,
+     * not an AMDGPU event record.
+     */
+
+    args.op = DRM_AMDGPU_EVENTFD_OP_UNBIND;
+    ioctl(render_fd, DRM_IOCTL_AMDGPU_EVENTFD, &args);
+    close(efd);
diff --git a/Documentation/gpu/amdgpu/index.rst b/Documentation/gpu/amdgpu/index.rst
index ba2ee7327867..41ab045dfa5f 100644
--- a/Documentation/gpu/amdgpu/index.rst
+++ b/Documentation/gpu/amdgpu/index.rst
@@ -25,3 +25,4 @@ Next (GCN), Radeon DNA (RDNA), and Compute DNA (CDNA) architectures.
    amdgpu-glossary
    ualink
    ptl
+   eventfd
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 8a546e0ae0a1..543f698b83cf 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -223,6 +223,13 @@ union drm_amdgpu_gem_create {
 	struct drm_amdgpu_gem_create_out	out;
 };
 
+/**
+ * enum drm_amdgpu_event_type - AMDGPU render-node event types
+ * @DRM_AMDGPU_EVENT_TYPE_USERQ_EOP: user queue reached an end-of-pipe event
+ * @DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET: user queue was reset
+ * @DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION: GPU memory exception
+ * @DRM_AMDGPU_EVENT_TYPE_GPU_RESET: device-wide GPU reset
+ */
 enum drm_amdgpu_event_type {
 	DRM_AMDGPU_EVENT_TYPE_USERQ_EOP = 1,
 	DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET = 2,
@@ -230,6 +237,11 @@ enum drm_amdgpu_event_type {
 	DRM_AMDGPU_EVENT_TYPE_GPU_RESET = 4,
 };
 
+/**
+ * enum drm_amdgpu_eventfd_op - EVENTFD subscription operations
+ * @DRM_AMDGPU_EVENTFD_OP_BIND: create an EVENTFD subscription
+ * @DRM_AMDGPU_EVENTFD_OP_UNBIND: remove an EVENTFD subscription
+ */
 enum drm_amdgpu_eventfd_op {
 	DRM_AMDGPU_EVENTFD_OP_BIND = 0,
 	DRM_AMDGPU_EVENTFD_OP_UNBIND = 1,
@@ -241,18 +253,8 @@ enum drm_amdgpu_eventfd_op {
  * @event_type: kernel-defined AMDGPU event type
  * @eventfd: eventfd file descriptor
  * @queue_id: queue identifier for queue-scoped subscriptions, or 0 for
- *	      device/GPU-scoped subscriptions
+ *	      device-scoped subscriptions
  * @flags: must be 0
- *
- * This ioctl lets userspace register or unregister eventfd notifications
- * for a render-node event.
- *
- * Eventfd signaling is notification-only.
- *
- * USERQ_EOP and QUEUE_RESET are queue-scoped events.
- * Userspace specifies @queue_id when registering these subscriptions.
- *
- * MEMORY_EXCEPTION is currently GPU-scoped and requires @queue_id = 0.
  */
 struct drm_amdgpu_eventfd {
 	__u32 op;
-- 
2.50.1

