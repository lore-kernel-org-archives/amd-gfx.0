Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634DD606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pf2dJ8G+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 011F310ECCF;
	Mon, 30 Nov 2026 08:30:42 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011028.outbound.protection.outlook.com [40.107.208.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB01A10E226
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZAGSSs8f/ZptpHLZKFvjaahT3M6VWcGgoiSEpGgb6hWGI6c+U/9CjBRYoCkRqTggRJ9Sl98IDwbFNgKixTWTMZJYZaOcPeBipdBewUNmwL/I/e4T7DsSc136ufRTHFG2f7pPO8PLXBQN388qg82ySPRTo27K2lZQQibTgF2QPp7CZUQuYInyEAaJwpQeAMqJZ/x+svV3MgStffdzmpFcAzVLb+HItUcjy2bCByXkY1u8ryYZT/obA+7Fb8I7HKlWpmhY8jXaRH+LA7rHuXG+Br9ku9Vd85xpb/oR4e/qcxN9qoYdW/LJm7PafG8FCx5x/LgbckESrY7Z5Tv8l404KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=028CxEB26cvP1MDMrjbZ249iDQjS/a91u8H+nmMYo18=;
 b=CA6FCKKI3w9ywSTVQYlZAROMNXuRK8xWc4DFRR4SwJrTI9JDS0RC9yamrjzJNxRK/m3V0Kgb+dH6Emnhg7HYR0DbOtFDNLhnH4j4UKlqHqCDJQYry+mH9YavwoSDFyqto7rnPMtEIg9fl3ItqNdvxlvZWT2pk92xW54v8R3LSzwL367ddvgTr/f5NhHW5sgKzL6CVoWb9HrK4EqHxnCxEreAhPfuXIRMwsY8KyOFDaDToMyswXBDhfDQFRFi/a8ENsa9NMc9EXCsdeYxZHRlI8r5+Zb/DtjTnfV8eV6Iumdgjen3E0c/tcoz53pBdRoAL9ofxqKLCIPTQHas9+QNQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=028CxEB26cvP1MDMrjbZ249iDQjS/a91u8H+nmMYo18=;
 b=Pf2dJ8G+nljypeGnEusICeFQblNM2rOqHgp9Z7BKM1IrGRRE16zEetQKrHMhOnq5lI/hHKpjS1Hku6Y6Mk12hof/CIISZukZhEwOwHcZ1Mi26vXryZO5u7GtQT3DErCTTZJjB5qXFroyDujhA2oxvKuPTJbyWzVFT6hpEvAFU1M=
Received: from BY3PR05CA0048.namprd05.prod.outlook.com (2603:10b6:a03:39b::23)
 by DS5PPF23E22D637.namprd12.prod.outlook.com (2603:10b6:f:fc00::647)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 08:30:31 +0000
Received: from SJ1PEPF000037AD.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::6e) by BY3PR05CA0048.outlook.office365.com
 (2603:10b6:a03:39b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 08:30:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037AD.mail.protection.outlook.com (10.167.244.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:30 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:28 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 01/11] drm/amdgpu: Document render-node EVENTFD subscriptions
Date: Mon, 30 Nov 2026 14:00:01 +0530
Message-ID: <20261130083011.1744608-2-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AD:EE_|DS5PPF23E22D637:EE_
X-MS-Office365-Filtering-Correlation-Id: d3063edc-b6fb-4b80-4f6a-08df4ebc31f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: iw5nKMMd9gn0XJS1BnOR9Akh/xpdwhCh/OShd8My6KRuHK/4BmzWFcRT93BV30pnsLc23tF++4kTHs9Wv337Fr5JYU4Lkrr1t6eMXbuIap5Im3nGeWsHFDBqw2614/QhaZ1aQIPnSENJxcedZHDgb2T7RGcO6M9A8eGGdKh5YOXT+SEzocg+JZ0kw8RlRRSvKHAKTPVnlI9aMYAtIrail17AOshxW/zb0phfcoYOi+SHKfxK+VTwYVrAJebJG8bB2YuuOVWCQzWkz8fmhn3NNpOJ+6tU7G69dL3uq0GRzqrNoOiN0lQpv4hdPCrCarPTFmyjEvug+MSgnHrJGZOdmy+5vXo2A88pIhhk42rU3ORqjkSS9GVInxoEchpy0q2ORVFhWXxUFuE8OULYN4uoy6TFfrJklgoMUT7U93ZMO+jdiw7QMjNH3ZQPQV16H9scs1FV754TL7GAUev+tICT3XIPhWD1jZ5A3dqRzqt/u9TOJc9lRY+W6JcvB7GoWrD1idv3U3M/+VMcz9IR7ZHDSboUxBcPu9O/p1WBQ5iQu4yqq7tCbfrfkSvG//+09zENIzrSX3TvokU2S1e74q76RjNvS4CvKYw8dnKUacMVcZbjmId+/byNy/CZ46r/MwnTBVJ5CDvKrHnaHhP5Ekis2bGyI/UCcbLqlTx4rRPK4hNZa5D3mDdZ42QR8gFNUFqwAb+viXFpdMrqh3q/QgopaA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Jx6WpQQ4JRMjtElb9vnlCkiS1UhNgdGbr8dTwmF1hZRMXz9z/D26fy/ojtov8l71k3XgJRuoktowZ6aW34Q+bB4ED/5OZWQQNOmxhwUu8f7qEjAZOSPu5wm7Yc2SWMJvgdaHi9WvBbGpQUcHUuceGLQ1E4Hm1DLbGWk3VC/QaQN5ewUa4QcwO89OSu4xwR85w2nxQ5KnR5UrC7vza6U1A+BNCLqAGcPdtHhwMvbTaIqhr5Wj9AT/whweK1PrE5KW+IckMGZ95JrPXfp5nrsbB0sD1Lyatb2xm4WQq2kgEab+KM72k0TPXviD2YI6GCDvj6V/BXp4ibAs0/eDOSbG5JhjeWqSi5YZ/cg8PYezcjqHw/boS+nhg9sRv4eQ0mW3l8jLdx2++iFfSrgvXSEBCXVOMcKW7oOnr2HV24BUcYbTJAZj3ZhYyFpsqqzvWZC/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:30.7881 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d3063edc-b6fb-4b80-4f6a-08df4ebc31f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF23E22D637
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
2.34.1

