Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A23606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=khXws86c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B18210E4EC;
	Wed,  2 Dec 2026 09:50:32 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011014.outbound.protection.outlook.com
 [40.93.194.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81BD310E44F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MHmn3G8YKLHvyp8ZLJ/9ig1zRbPwPG/XTLiCx+y053BsCs3dwibpmtXKInAypygxIn3F+96kTYxUbiP/sVfmiomdtY/olRguB777sWarMpcPNvr8Q/8oc8vyOo41Exto9QebhjYLYFmIr0RNZW6JAoQeO8TMThPK20qUcEiTzPlk8wfgKyxkyCkhI84yv4ClOgqWWinFX1Op6IpAVFDWTeZ96wyiVud7xA9CXStADWgivyedfPkLTgEdQyuJqX4NfL7OXEEWoymGtn2RC50369ZuIijh6imKJto62LQS/6orTk1WopMFhW3CFcz2B74C8RpLXfIuDDHijct1KGZNdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G7ESvbGbiI56mNCvBToXM5AHfNc34FOMxjyhRhBJBm4=;
 b=Eb18R/SlV737NuogarPs8DKCBguadfC4PPERbxq5TXPMyYgFhsN9Zjv6pplOcUiY02vE5o11Azx1jrmj9WsJhPflFU/5LiXDbXhoe/YyjWFWgqoyNnXrFVyxPnxrU3j2RVpyfgoxEt4FD4XX2APfHhW5FVH8rJUbYEXcixoHnJHbgTd7fEbOmlRP/vz2ROq1fttEd+MS4a5zRqnqMBiDcknMp08NmGtLLUeLzgmeCdmT2kbSe+E+Ar8aBuzsVRfOVYIHRK+yC7pHAmzMt4qo//V68hzaI/hvTbfie5fvKmQlwjUy8XENbLgU+P1hQZ0UPqF3oId2zhjnQnGuMbw6/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G7ESvbGbiI56mNCvBToXM5AHfNc34FOMxjyhRhBJBm4=;
 b=khXws86ceCjZFNNXww1tnN+0H8Kaj7OrgaC+DQYCBUfPvZ9+g57GpTQEUUVeW6nZr2oRMxgrOGU5/U00/HUApI3rYs+v/sdLdOxjEDuilqQ8Y0EFwVekZdFijdEE3InD/PL6K2j6BooFhaDryAggWguLKkSHTHWWtguyWdV/ztM=
Received: from MW4PR04CA0276.namprd04.prod.outlook.com (2603:10b6:303:89::11)
 by DM4PR12MB6374.namprd12.prod.outlook.com (2603:10b6:8:a3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:50:21 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:303:89:cafe::e) by MW4PR04CA0276.outlook.office365.com
 (2603:10b6:303:89::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 09:50:20 +0000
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
 15.21.639.0 via Frontend Transport; Wed, 2 Dec 2026 09:50:20 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:20 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:19 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH v3 00/14] drm/amdgpu: WAIT_EVENT notifications,
 queue exceptions and lifetime updates
Date: Wed, 2 Dec 2026 17:48:48 +0800
Message-ID: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|DM4PR12MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: 53630ae7-9ff7-4e38-ca50-08df5059adb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|261026140227099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: KjuguJbAnxIIiFw5+fB/X1fhhL3s4RYQaVwGiRkDkExyOXpGelHidqsqutPtJ0Vdb98wnjQFItOP3zddckzDMfY+FPOjb5cjH8okTzOGoCr8GXRpyIxq7WZiEhzjSGjUMk9jELAJlt7HgA0UMRS+T3k7+1mbyk/g+oe0Q8JOpJOTXGebNLLKIIkp1m6LmbeA5pRoYXx46QnM7XTqdDUM9i1h3imF7YdZ57EubXjELcoKe5hOZzL/I82X9F/q1yvnb2Pq6zFjCyu3XMvEoeWOWIv9xTVUaxHhIv6RAl2tFIh4J3ADAvtCsdDmkElnlWAZZy0MOzkPPyrVZ0rgc78EVgu8jhINFwyTg1LQFMMWKb4WBxTw1YsnymlXQ7GsF34nxpaZYKDR8332KfxCjr/1zRdALQQPoDfnx/fa6k7WX/zc5xN5F/98tstgKvSGI1pMGyIVuQJM2s4yAWDN0CTyEdRKzbIBMU2VXQHkRc+yTF68xkSmC/A0i+vrXo91J8BihCgplS+UQJge9kr7adpr8uSpxluHvfymuTTybm4nf/gXV14wRxdyodTyH88TDCypMk0IaiZ6S3LVlofKhej3vuQUygCRwG+JvKq/FsY94pd/7MOt3v5KgQKvB8HNlehX8nMQqnu81xumeB71dOHJcQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(261026140227099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261009223027099003)(18002099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Onco4Y5SzMrfKr2tqq7qduRlgtpZ3Jh+SVyoHlo9y9vrbb6wsElThYID6VLffyI9+99cOX5FLogNO8PBWTmN6YS5ihlfB0ApTRd/maVkgveyOWH9jo1lb9wV5MtAJ31IIofXThCq7YWssogx/aAceUPRbtq9tayCJUutwibWo+7MiKdL12jdzkj/kQYfFerWH8EeU2Gx4DASIHqNECJ94dAHW1u3Q7ydgDXl3h2/PPKEJv06ac7nonbdSORjYrX8ukcIp/Ha7ueXBcE6XDmliecE1vEHBXynUKEvMXp02pIhJIfASAeMzEviBMaSUI9qD72P+BhUd/XMJJSy/eNjpuD+j9SqquNZfuTYZZVvPssAiPo8QKOIGlhzXJZXrGYbgWNdk0/JYttGhtEuNzUlLOu5seeXBw9xB8ReZM/h4z027Ok2lwnw9eri0OXhiqw8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:20.5769 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 53630ae7-9ff7-4e38-ca50-08df5059adb4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6374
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMDGPU currently provides EVENTFD notifications and WAIT_EVENT metadata
retrieval for render-node clients.

Previous work introduced the EVENTFD infrastructure, EVENTFD event
producers, and WAIT_EVENT metadata retrieval support.

References
==========

EVENTFD infrastructure:
https://patchwork.freedesktop.org/series/164618/

GPU event producers for EVENTFD notifications:
https://patchwork.freedesktop.org/series/170501/

WAIT_EVENT metadata retrieval and consumption:
https://patchwork.freedesktop.org/series/164813/

Queue-scoped USERQ_EOP and QUEUE_RESET WAIT_EVENT notifications are
already integrated into the WAIT_EVENT framework.

This series extends WAIT_EVENT support for additional event types, adds
a QUEUE_EXCEPTION event for wave exceptions of user queues, and
addresses several lifetime, teardown, and robustness issues discovered
during development and testing.

What this series adds
=====================

This series adds:

  - Documentation for the EVENTFD and WAIT_EVENT interfaces.
  - GPU_RESET WAIT_EVENT notifications.
  - MEMORY_EXCEPTION EVENTFD notifications.
  - MEMORY_EXCEPTION WAIT_EVENT notifications, with the faulting
    address and the fault status in the record.
  - Support for process-scoped WAIT_EVENT records.
  - A queue-scoped QUEUE_EXCEPTION event, with EVENTFD and WAIT_EVENT
    notifications, for the wave exceptions a trap handler reports with
    s_sendmsg(MSG_INTERRUPT).

A trap handler reports a wave exception, e.g. an abort, with
s_sendmsg(MSG_INTERRUPT), M0 = (exception << 10) | doorbell_id. The ROCr
trap handler does this and then halts the wave. For KFD queues, KFD
finds the queue from the doorbell and wakes the runtime. For user queues
nobody reported it, so the runtime waited forever for the halted
dispatch. amdgpu now handles these SQ interrupt messages on GFX 11, 12
and 12.1, finds the user queue from the PASID and the doorbell ID, and
returns the exception code in the WAIT_EVENT record. The other SQ
interrupts still go to KFD.

What this series fixes
======================

This series also improves behavior during queue teardown, device unplug,
PASID ownership cleanup, and DRM file shutdown.

Specifically it:

  - Stops new notifications once queue cleanup begins.
  - Cancels WAIT_EVENT waits when a queue is removed.
  - Prevents PASID lookups from reaching event managers being destroyed.
  - Wakes blocked WAIT_EVENT callers during device unplug.
  - Ensures USERQ destructors complete before manager teardown.
  - Prevents unbounded WAIT_EVENT record growth and reports event loss.
    Records are bounded per event type and a loss is reported for the
    source of the dropped event, so the events of one type which nobody
    consumes cannot cost a DRM file the events of another type.

Patch overview
==============

  01. drm/amdgpu: Document render-node EVENTFD subscriptions

      Document EVENTFD subscriptions, event types, usage model,
      lifetime handling, and userspace examples.

  02. drm/amdgpu: Stop queue notifications before event cleanup

      Prevent producers from creating new notifications after queue
      cleanup begins.

  03. drm/amdgpu: Cancel WAIT_EVENT waits when a queue is removed

      Wake queue waiters and return -ENOENT when the target queue
      disappears.

  04. drm/amdgpu: Support process-scoped WAIT_EVENT records

      Allow WAIT_EVENT records that are not associated with a USERQ.

  05. drm/amdgpu: Record GPU_RESET WAIT_EVENT notifications

      Add WAIT_EVENT metadata delivery for GPU reset events.

  06. drm/amdgpu: Signal MEMORY_EXCEPTION EVENTFD notifications

      Add EVENTFD notification delivery for memory exception events.

  07. drm/amdgpu: Record MEMORY_EXCEPTION WAIT_EVENT notifications

      Add WAIT_EVENT metadata delivery for memory exception events,
      including the faulting address and the fault status.

  08. drm/amdgpu/uapi: Add the QUEUE_EXCEPTION event type

      Define the queue-scoped QUEUE_EXCEPTION event type.

  09. drm/amdgpu: Signal QUEUE_EXCEPTION EVENTFD notifications

      Handle the SQ interrupt messages of the trap handler on GFX 11,
      12 and 12.1 and notify the EVENTFD subscribers of the user queue.

  10. drm/amdgpu: Record QUEUE_EXCEPTION WAIT_EVENT notifications

      Add WAIT_EVENT metadata delivery for queue exceptions, with the
      exception code in the record.

  11. drm/amdgpu: Clear PASID ownership before event manager teardown

      Prevent new PASID-based event lookups from reaching a closing file.

  12. drm/amdgpu: Wake WAIT_EVENT callers on device unplug

      Wake blocked waiters and return -ENODEV after unplug.

  13. drm/amdgpu: Wait for USERQ destructors on close

      Ensure queue destruction completes before manager teardown.

  14. drm/amdgpu: Bound WAIT_EVENT records and report event loss

      Bound pending records per event type and report metadata loss
      per event source when records cannot be stored.

Changes in v3
=============

  - New patches 08-10: QUEUE_EXCEPTION event for the wave exceptions of
    user queues. (Jesse)

  - Patch 14 (11 in v2): the per-type record limit also covers
    QUEUE_EXCEPTION.

  - No changes in the other patches.

Changes in v2
=============

  - Patch 07: report the faulting address and the fault status in the
    MEMORY_EXCEPTION record; they were always returned as 0. (Jesse)

  - Patch 11 (14 in v3): bound the pending records per event type and
    report a loss per event source (the queue for a queue-scoped event,
    the DRM file for a device-scoped one) instead of per DRM file, so
    unconsumed USERQ_EOP records no longer drop the records of other
    event types. The queues of a DRM file still share the limit of a
    queue-scoped event type. (Jesse)

  - No changes in the other patches.

Testing
=======

IGT amd_eventfd_wait_event on Navi48 (GFX 12.0) with compute, GFX and
SDMA user queues: event producers (USERQ_EOP, QUEUE_RESET, GPU_RESET,
MEMORY_EXCEPTION), sequence numbers, record limit and loss reporting,
queue and DRM file teardown with subscriptions, pending records and
blocked waiters, and stress runs up to 100000 events.

QUEUE_EXCEPTION on Navi48 (GFX 12.0) with a compute user queue and a
second-level trap handler which reports an abort: the EVENTFD is
signalled and the WAIT_EVENT record returns the queue and the exception
code, also when the trap handler halts the wave, and the queue with the
halted wave can be destroyed. No event without an exception. The IGT
tests will be posted separately.

Base
====

This series is based on:

    amd-unified-interface

Thanks,

Jesse Zhang (3):
  drm/amdgpu/uapi: Add the QUEUE_EXCEPTION event type
  drm/amdgpu: Signal QUEUE_EXCEPTION EVENTFD notifications
  drm/amdgpu: Record QUEUE_EXCEPTION WAIT_EVENT notifications

Srinivasan Shanmugam (11):
  drm/amdgpu: Document render-node EVENTFD subscriptions
  drm/amdgpu: Stop queue notifications before event cleanup
  drm/amdgpu: Cancel WAIT_EVENT waits when a queue is removed
  drm/amdgpu: Support process-scoped WAIT_EVENT records
  drm/amdgpu: Record GPU_RESET WAIT_EVENT notifications
  drm/amdgpu: Signal MEMORY_EXCEPTION EVENTFD notifications
  drm/amdgpu: Record MEMORY_EXCEPTION WAIT_EVENT notifications
  drm/amdgpu: Clear PASID ownership before event manager teardown
  drm/amdgpu: Wake WAIT_EVENT callers on device unplug
  drm/amdgpu: Wait for USERQ destructors on close
  drm/amdgpu: Bound WAIT_EVENT records and report event loss

 Documentation/gpu/amdgpu/eventfd.rst          | 135 ++++++++++
 Documentation/gpu/amdgpu/index.rst            |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c   |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c       |  38 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h       |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c       |   8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h       |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c       |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 139 ++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h     |  24 +-
 .../drm/amd/amdgpu/amdgpu_userq_internal.h    |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |   6 +
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 231 +++++++++++++++---
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.h    |  26 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c        |  14 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c        |  14 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c        |  14 ++
 include/uapi/drm/amdgpu_drm.h                 |  54 +++-
 20 files changed, 674 insertions(+), 73 deletions(-)
 create mode 100644 Documentation/gpu/amdgpu/eventfd.rst

-- 
2.50.1

