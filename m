Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A25606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p7/xwna6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B748F10E282;
	Mon, 30 Nov 2026 08:30:40 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013006.outbound.protection.outlook.com
 [40.93.201.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73D3A10E193
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u18E0noGYKlKov3bnsz8+Qtg6CrNCU5j6j5Q2e4VjpJj/PWh8h3h3e0u1BT5UttCyGXkFVG2dhT63xFg1i9IhQ8XaLMhLuu8gx+/t1gx7v+SAghQ/TYKmhgzPJ6uDE8a/ZUSzT/jweXBo1EdDEMLTEHvykEkAfQqJ+/7Z4Zl/inV6J1N6MLQl7A0UshqPvM/85ZbqcEhfSLP7nhZ7taV95dnwPI8q8ctdv8PAyEKXGUMTQXuJNs8ln4gtS8eZGFuAljKkOBtSDDLzWXkKdkiGQ92Q3KH40vgZfvIBH35njKmV1sXbjjzSg+f2SjTUgs1lKF5BKbP7hNbIVhwj8LSyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6RMVwEAqs8fDwzSGlL7twFPmU0u6xtkvf6douxFrmuo=;
 b=pzl7v3k/DUfYCIyOsnC29EUi6dJmtaoLkI0hCjtbS07eGam5jm//XTINtQ9l7/WSs6iI05F60O1cWWoU9OBBlbyXDjAssMRfcm3SASSjHBTIGCIATyd2H0dgg2aEwINQ76zHe5iofeOaREQKLgVQTald/NJp953mBiEEnbHNN2RzKssOgmI7fBqMoKGEVDgHMwSNP+lFV+7hRxgVTq63HaAdEbvTb0zGNbIpa2fTmPxV6PbX1BnLirlOLjGg1Cb0Kb7jJjB4enfRHjum9SwI2V1WILV8uL74nPQUSMiUP/7U3aw4AD4z8XLtq70zdPy2nzjMs6NnZD9GHugIzQAAMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6RMVwEAqs8fDwzSGlL7twFPmU0u6xtkvf6douxFrmuo=;
 b=p7/xwna64frju8YbOYz4T4beyw88iVX3MgPpdr36+QS124SOG57XI4hckrQGDxjqoCWaeR52th0JevllLzLP2yZHJXmQr7kR8LZPuII1Hv2/SwCjmYpY2on+P/nGDlDNO7Ra9sCIYWldn/hIZxDoQTlhNQ4TDejmTJfCnUHwRXc=
Received: from MW4PR04CA0105.namprd04.prod.outlook.com (2603:10b6:303:83::20)
 by DM3PR12MB9434.namprd12.prod.outlook.com (2603:10b6:0:4b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:30:29 +0000
Received: from SJ1PEPF000037A9.namprd03.prod.outlook.com
 (2603:10b6:303:83:cafe::16) by MW4PR04CA0105.outlook.office365.com
 (2603:10b6:303:83::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 08:30:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037A9.mail.protection.outlook.com (10.167.244.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:28 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:27 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 00/11] drm/amdgpu: WAIT_EVENT notifications and lifetime
 updates
Date: Mon, 30 Nov 2026 14:00:00 +0530
Message-ID: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A9:EE_|DM3PR12MB9434:EE_
X-MS-Office365-Filtering-Correlation-Id: e7d40c39-903f-4662-d448-08df4ebc30cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: MCGIt8JagFTS0QFdlTpjamHWxfE4ZvcGk+cCltaznm0guKPzLtQAiQuGQXdabnpX2vj2lMt1/thyWw3iG1XhnbcQPmDcE9P5pi36iQZbLCbPRPRUpLkAJONW1iDS1BjaR1yUC2Dg6Ww0ErRa20vXOpLaMtjCl3ab5O/+bUNaRUgFijGfSx1sM6CIBAJVk9Z0Y0BdNmdTFXUVocmm41PsuWF2Z8A/gNbWtmO2n5TJY0FNChjGtk1VxffM1+mMs6D9y5iFzs9fH/ln7zvDJMqhvtJQP2Db0c9eD82F6vKnwgReVYGbM6QKcHOEavZ3PoLU8Lztleukx53SBNPwqfWNF790bU8HVcGv/x3F7MTx4yL+5JUhIpdD7NW4Lzw0uj+tqa9xsM1a3N4cy9Nio+ktaIMgDiLIUNacLe/A8F82U3SfnNIYBM/t+fAqgN8HGB3kfn5fLvDYAEaqmVFIsFr1AYr3AUQ0Aam4AmSTH7EYhuKtxq4aJ9/cZaXI3//MYSUq6TpNut6EBWoPTjQ1EhvpShJtjLdQn4+I94VtRUms9e+SoTYr9v6/vuPVbG9mxQPFx/O4Lmj+CPBfbyoM52HholBWZcJv+sVBJ7kEYRPOxPgZ/P5fO50p4zLbzfJLHuR1pajeNqj3htyDqVFoAD3Isw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5/Q+JJxdhUwnSHw9RdHDeDbG0Xj3sOdPEWlFpdijxBffOvMIt9xzTwtyrz7P1W6XMOnNTplz2l7lrRZP4yLs8ouZepRZtVVJwrwnrmcGda/pgftVl9monqH9ALrUuyUz/j27BzI64s+M3QvUtBY3vDc2H2l/VJY8Q1wBTv4UYLO32oN60KsLzs44TrHFrWw/4Z1h3iGRQZp4My7SieLTVBq+4WKO9uR0t81sl5O2y/PYVQmWEuV+Csrw6DUiN4RBJC4cAQAZzoBGxFcROw5dK4HFiSAXHOUvRKH9iI6yYWTEkIvYVnjWAmHv4BOEo5UGnNfzQ5ra1B29kSqGhbAsZ533iFT8lP4E9y9D+KP3PN1Ab8dnEu1I5T5IAssOiY6SOkvm0joA5rTESGK14S/o7mlvvo0hofwXJFtJvRAjz9R3HSZVql9qj3HKzxBdYXBj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:28.8437 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7d40c39-903f-4662-d448-08df4ebc30cc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9434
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

This series extends WAIT_EVENT support for additional event types and
addresses several lifetime, teardown, and robustness issues discovered
during development and testing.

What this series adds
=====================

This series adds:

  - Documentation for the EVENTFD and WAIT_EVENT interfaces.
  - GPU_RESET WAIT_EVENT notifications.
  - MEMORY_EXCEPTION EVENTFD notifications.
  - MEMORY_EXCEPTION WAIT_EVENT notifications.
  - Support for process-scoped WAIT_EVENT records.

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

      Add WAIT_EVENT metadata delivery for memory exception events.

  08. drm/amdgpu: Clear PASID ownership before event manager teardown

      Prevent new PASID-based event lookups from reaching a closing file.

  09. drm/amdgpu: Wake WAIT_EVENT callers on device unplug

      Wake blocked waiters and return -ENODEV after unplug.

  10. drm/amdgpu: Wait for USERQ destructors on close

      Ensure queue destruction completes before manager teardown.

  11. drm/amdgpu: Bound WAIT_EVENT records and report event loss

      Bound pending records and report metadata loss when records
      cannot be stored.

Base
====

This series is based on:

    amd-unified-interface

Thanks,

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

 Documentation/gpu/amdgpu/eventfd.rst          | 134 +++++++++++++++++
 Documentation/gpu/amdgpu/index.rst            |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c   |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c       |   8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h       |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c       |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |  67 +++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h     |  14 +-
 .../drm/amd/amdgpu/amdgpu_userq_internal.h    |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |   7 +
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 135 +++++++++++++-----
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.h    |   9 +-
 include/uapi/drm/amdgpu_drm.h                 |  42 ++++--
 15 files changed, 381 insertions(+), 71 deletions(-)
 create mode 100644 Documentation/gpu/amdgpu/eventfd.rst

-- 
2.34.1

