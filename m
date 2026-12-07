Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2BC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kH9TLPvA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E303D10F18E;
	Mon,  7 Dec 2026 10:23:12 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012015.outbound.protection.outlook.com
 [40.107.200.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F36610F18E
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DT19q8ucSS8C1owy+XRN+THWQZyaU8i3zbSNkZFHi0wnKVLhnsqC7pVQ1qQH8E88pCvj+96io/XwXHtAaXWuE9TZSMcT0d6G8tLxMgusU5fTzKQHoIRUyPATlpMaEh6sD8sJacHiH7RB1E86xB/hRysWz5iEfZFbsjhcB+HJaF3zLVTQPhl5++pEQnz6VuYsL67KTNTDEcZCjXg7YG3cyUvxlBb1/1Iqyha6qwftPVbVI2URPxNWTCXkuCzeT/6WG4C2sAJMVQab31Kcopd6eRdgFrJHqkKXoWdxqSF5YwFHGKe2M5lAYJLo8cUEcDOxjJBRtjPNMUWWEoFV8vNCbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SjWD+Abap/q7fry8068FA/vQS4x1YOaX2eUR8MUjimE=;
 b=uJ8mIW3M7Ao7dKKizM6NzLsOCv0dUjQpY70Qof49WVyA7y+IeuDp++eaZdEjMI2DnIjVIncgG1DE23442jyDVLBC6pu3eHR2uHWmw38uALdJxn86Y5ic4MtwjxzNqVxTmri2n1LOirrbe/kOH5TbTqXlaJ/RAyECjdJbGJkoSoyED9bUUrha66hRcz6HIfSu6JbriwBvO9zqNJ2hvb/iLa55zkfNEa+FkVmAcfBiGMlq0E1uPSAn0i7JYBftTTfexBPBcILW+W96vNhPbJohlFtj25dunJe7tDUIiNGZAM2Yq+NqzPjbtfYQ3ffVvwxe/lPazp7VYxo3Luuj3FiLww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SjWD+Abap/q7fry8068FA/vQS4x1YOaX2eUR8MUjimE=;
 b=kH9TLPvAL59iclJ68FvmbZN1ljTnF71so29QnwDFZaenK4wNsZ8uB8flDsXGIqXvCCJDaooFHh0ZtMQh8wNJV1quJveYmNaYOjCaLnOxFOHNb3O5y2kPoptm6+8wCPYsC9slj2grAohjpQNsdhL6YB3MEGGGSqCS2mbf1WqqDwQ=
Received: from DS7PR03CA0033.namprd03.prod.outlook.com (2603:10b6:5:3b5::8) by
 DS7PR12MB6047.namprd12.prod.outlook.com (2603:10b6:8:84::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:23:02 +0000
Received: from DS1PEPF0005344C.namprd04.prod.outlook.com
 (2603:10b6:5:3b5:cafe::85) by DS7PR03CA0033.outlook.office365.com
 (2603:10b6:5:3b5::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:23:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344C.mail.protection.outlook.com (10.167.23.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:23:02 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:02 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:01 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:23:00 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 44/69] drm/amd/sriov: document whole-GPU reset
 and VF FLR
Date: Mon, 7 Dec 2026 18:22:59 +0800
Message-ID: <96d7a21e368d0e311e9f003bbe3b28ebc224cf1a.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344C:EE_|DS7PR12MB6047:EE_
X-MS-Office365-Filtering-Correlation-Id: cdd42f88-fca6-4c7b-b4e1-08df544c130b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: xtZdgWDb+WlMTRJ+T3NciTDtxsPJDxS/zuK93g7qu5XdHRTQQu0cw1MWqyi8Mw5nfqxeA32DGlRl1ahB5+t0HZqYvfhQYzl4n6eNVjh2czpLPzKvk1HPds9mOdoV8XkZYDGOibaDnKIxADBlL6236sM35MVdDhcUAToyO0J1ZIpZQan37nUHsoScQHCXe53bJ9yH+G/ihEL6xqoAT/6Z5I1VUvg0OSo1mDvxQUO8VY/bkdA86YKl4DLhiXA96C/f4IS3akXgcNiFsGk1bzt7qIYuJe8D6ZkPUT8bbCuZWIb3yL4TV8rERxv1vwXvQDh6EFTtutxJek5usYbRz1cAKtE5BIlcYxyoS38/J+QNhZqeT2o0YD18IDFBQt+LmNYhXXRyWAQ/9M7kVKxZN1eqVQlEvq97HNkei/GYG0WPg7dS2dWkHWmx8D8nTWvEs9WNSrnhiCLL/pTINlJ1C2w7e+BiIQ3j79mzAeyK+PRH+5dlp1c8BGSuYXF+0PxRvCABrRFbt3K5tglcJ3gUE2R8u6I2PasicMjWam1sovRF8gCdzVI0gr7VlHRmxUqds+tPHnjP1pwhdE3+yI/c5ubwR3vVmPfvCMA6tXjdn/gglBWTUybbEXGzTPRHWWxP2sdIV+ryt4ru785SuVKAbkIlLoc0xy2RGp2GGylMxPlgUWc0euzMpVNhRhxel3OMqaYr7gtpDzMmGK8myxRGnIlbcA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1P61tC76XlHpWSnoOHJ9Md00KF0m3deuKQ1dKZdcoptkkg1P5BJoR+76g5lQmqGvpojiHSkEjAyVC6K9fJ1WZ3XQ+31gLx8IzxYIr508/3BoRiUb8Vjahb6aPZG56k4EHGA0S4G19HeCQFQ1lj6nH0jH7RJhVc3wQHOzOnGdT7L40WPZq0oapM+SVOM7ekXzNkRjczo0bFjejIUs5Ojhu7AS6AFPxdHwPmuUSPQu9gBmwn6HU/YS6J6B3FlPzNVTqavpAmAsQcNebfAg7X+Ki2NAW3T/BOKBIOKPd3NtjdX/xf7KuEmN3ICOcCjK0W5WTRqPUaWHubRSdsGHx1NRmFZ39gkK6kV/Ai1c5EZmOwIJiuUIyx8/LgbRmVEaUZqHoz1vPVZr5z2MDi/bvkQzHC5MIKAU3OHVxlGZwff/4WaJ76nFkjotcuKwzkjkNVpE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:23:02.3067 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cdd42f88-fca6-4c7b-b4e1-08df544c130b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6047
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record the reset sequences and the scheduler calls that enter them.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 Documentation/gpu/amdgpu/index.rst           |   1 +
 Documentation/gpu/amdgpu/sriov-reset.rst     | 246 +++++++++++++++++++
 Documentation/gpu/amdgpu/sriov-scheduler.rst |  65 ++++-
 3 files changed, 303 insertions(+), 9 deletions(-)
 create mode 100644 Documentation/gpu/amdgpu/sriov-reset.rst

diff --git a/Documentation/gpu/amdgpu/index.rst b/Documentation/gpu/amdgpu/index.rst
index 991275bdcbb4..2d25a3969f7a 100644
--- a/Documentation/gpu/amdgpu/index.rst
+++ b/Documentation/gpu/amdgpu/index.rst
@@ -23,6 +23,7 @@ Next (GCN), Radeon DNA (RDNA), and Compute DNA (CDNA) architectures.
    debugfs
    process-isolation
    sriov-scheduler
+   sriov-reset
    amdgpu-glossary
    ualink
    ptl
diff --git a/Documentation/gpu/amdgpu/sriov-reset.rst b/Documentation/gpu/amdgpu/sriov-reset.rst
new file mode 100644
index 000000000000..c605b9f0bb11
--- /dev/null
+++ b/Documentation/gpu/amdgpu/sriov-reset.rst
@@ -0,0 +1,246 @@
+.. _amdgpu-sriov-reset:
+.. SPDX-License-Identifier: MIT
+
+==========================================
+ SR-IOV whole-GPU reset and VF FLR
+==========================================
+
+When AMDGPU runs as an SR-IOV PF host, two reset paths share
+``drivers/gpu/drm/amd/sriov/sriov_reset.c``. The scheduler calls
+``sriov_reset_vf()``.
+
+**Whole-GPU reset** (WGR) recovers the PF and every VF by running the
+amdgpu ``reset_domain`` path. SR-IOV services quiesce and replay through
+``.suspend`` / ``.resume``. Unload does not use that path; it uses
+``.hw_fini`` / ``.hw_init``.
+
+**VF function level reset** (FLR) recovers one VF under
+``adev->sriov->reset.lock`` and leaves the rest of the device running.
+If that local sequence fails, and the device is not already inside a
+reset, ``sriov_reset_vf()`` falls back to whole-GPU reset.
+
+Scheduler full-access, world switch, and the guest ``REQ_GPU_RESET``
+handler are described in :doc:`sriov-scheduler`. This page covers only
+the reset sequences those callers enter.
+
+Who calls ``sriov_reset_vf()``
+==============================
+
+The helper tries VF FLR first. On failure it calls
+``amdgpu_device_gpu_recover()`` with a full reset, unless
+``amdgpu_in_reset()`` is already set, in which case it returns the FLR
+error and the in-progress whole-GPU reset owns the VF.
+
+Callers:
+
+* ``sriov_sched_handle_orphan_vf()`` — a VF that is still **active** when
+  ``REQ_GPU_INIT`` or ``REQ_GPU_RESET`` opens full access. The VF is
+  removed from rotation, switched to LOAD without RUN, then marked
+  **available** before the reset.
+* Full-access timeout — ``sriov_sched_exit_full_access_timeout()``.
+* A hung world switch while entering full access, and a handler that
+  leaves world switch hung.
+* ``REL_GPU_INIT`` when ``add_vf()`` fails.
+
+A failed one-time world-switch loop is only logged.
+
+A guest ``REQ_GPU_RESET`` whose VF is already **available** does not call
+this helper on the success path. It reinitializes the scheduling context
+inside the full-access window and leaves the VF non-active until
+``REL_GPU_INIT``. See :doc:`sriov-scheduler`.
+
+VF function level reset
+=======================
+
+``sriov_reset_vf_flr()`` runs under ``adev->sriov->reset.lock``. It
+returns ``-EBUSY`` when the device is already in reset, and
+``SRIOV_GUARD_EVENT_OVERFLOW_ERR`` when the FLR guard window is already
+full. Neither case starts the hardware sequence.
+
+Prepare is ``sriov_reset_vf_flr_pre()``:
+
+1. Mailbox. The guest is notified when the VF is **active**, or when its
+   full-access event is ``REQ_GPU_INIT``. Notification sends
+   ``FLR_NOTIFICATION`` and waits up to 10 ms for ``READY_TO_RESET``.
+   A send failure or a missed acknowledgment is logged and prepare
+   continues.
+2. Scheduler enters RLC safe mode for that VF.
+3. VFMGR saves the VF PCI state and MSI-X table, clears bus master, and
+   closes hardware access for every VF.
+
+The trigger enables the NBIF VF FLR strap, waits for pending PCI
+transactions, disables the strap, and sets bus master. This series has
+no hardware VF FLR trigger yet, so the path returns ``-EOPNOTSUPP``.
+The guard event is recorded after that attempt, including on failure. A
+failed accounting is a warning. ``-ETIME`` marks the hardware as
+triggered. Only a zero return marks the FLR successful.
+
+Post always runs:
+
+1. GFX waits for RLC autoload when the FLR succeeded.
+2. VFMGR, when the hardware was triggered and the FLR succeeded, restores
+   PCI state, the MSI-X table, guest memory config, and VF access.
+3. Scheduler leaves RLC safe mode. On success it resets the VF world
+   switch, turns framebuffer access off, loads and saves the PF
+   scheduling context, asks PSP to clear VF firmware, and sends FLR
+   completion. A clear failure is a warning. The VF is then
+   **available**.
+
+::
+
+    sriov_reset_vf()
+            |
+            v
+    sriov_reset_vf_flr()
+      notify (active, or full access is REQ_GPU_INIT)
+      RLC safe mode
+      save PCI / MSI-X, close VF access
+            |
+            v
+    VF FLR trigger, then record the FLR guard
+            |
+            v
+    post: RLC autoload, restore VFMGR, scheduler post
+            |
+            +-- success --> PF context load/save, clear VF FW, completion
+            |
+            +-- failure, not already in reset --> whole-GPU reset
+            |
+            +-- already in reset --> -EBUSY
+
+Whole-GPU reset
+===============
+
+``sriov_reset_gpu_recover()`` stores the triggering VF in
+``wgr_trigger_vf_idx`` and calls ``amdgpu_device_gpu_recover()`` with
+``AMDGPU_NEED_FULL_RESET``. The SR-IOV IP block does not accept host
+suspend outside that reset: ``sriov_suspend()`` returns ``-EBUSY`` when
+``amdgpu_in_reset()`` is false.
+
+IP suspend phase 1 suspends display and, when its hardware is up, the
+SR-IOV host. That host suspend runs ``sriov_host_wgr_pre()`` before
+graphics hardware fini, while the command processors can still finish
+GPUIOV commands:
+
+1. Stop the event worker.
+2. ``sriov_sched_stop_all()``. A failure is logged and the reset
+   continues.
+3. Under ``reset.lock``, send ``FLR_NOTIFICATION`` to each **active**
+   VF. Wait, sharing one 500 ms deadline, for ``READY_TO_RESET``. A
+   timeout is logged and does not abort the reset.
+
+``sriov_suspend()`` then walks service ``.suspend`` in reverse init
+order: scheduler, VFMGR, FFBM, mailbox, GPUIOV. A failure resumes from
+the failed service upward and returns that error. Phase 2 does not
+prepare guests again.
+
+Service suspend during this walk:
+
+* Scheduler marks every hardware state machine and world switch
+  ``SHUTDOWN`` in software and drops VFs off the manual active list,
+  then clears full-access bookkeeping. While the device is in reset it
+  marks **active** VFs **available** and leaves ``reset_notified`` and
+  the world-switch mask in place. The PF slot is marked unavailable.
+* VFMGR closes VF access, marks VRAM lost, and saves VF PCI config.
+* Mailbox snapshots the PF transmit buffer and ACK, then disables
+  mailbox IRQs.
+
+Resume phase 2 brings the SR-IOV host back before GFX.
+``sriov_resume()`` walks ``.resume`` in init order. Scheduler resume,
+when ``amdgpu_in_reset()`` is set, records the WGR guard for
+``wgr_trigger_vf_idx`` and then runs PF ``context_init`` (PF world
+``RUN``). A failed guard record is a warning. Mode1 has cleared VF
+enables, so VFMGR resume programs the VPE doorbell and keeps VF access
+closed while the device is in reset. The VF PCI and MSI-X snapshot is
+written back later from ``sriov_vfmgr_wgr_post()``. Mailbox resume
+resets the mailbox, writes the transmit snapshot back, and enables
+IRQs.
+
+IB tests run after that resume, with the PF world in ``RUN``, and before
+late init. Scheduler ``late_init`` saves world-switch context and
+re-arms the event worker. It skips ``sriov_sched_start_all()`` when
+``amdgpu_in_reset()`` is set, and when it is running on the scheduler
+work item.
+
+``sriov_late_init()`` calls ``sriov_host_wgr_post()`` only after every
+service late init has returned 0, and only when the device is in reset.
+The return value is ignored. ``sriov_vfmgr_wgr_post()`` writes the VF
+PCI and MSI-X snapshot back, then restores VF access except
+framebuffer. ``sriov_mailbox_wgr_post()`` then sends FLR completion to
+VFs with ``reset_notified`` set. ``sriov_sched_wgr_post()`` clears that
+flag and calls ``start_all()`` unless the reset is on the scheduler
+work item; in that case the PF stays at ``SAVE`` until the in-flight
+guest request initializes the VF. If VFMGR post fails, mailbox post is
+skipped and the scheduler post still runs.
+
+A late-init error returns before post, so a failed context save does not
+send completion. An IB test failure returns before late init and does
+not post either.
+
+::
+
+    amdgpu_device_gpu_recover()
+            |
+            v
+    IP suspend phase 1
+      sriov_suspend()
+        sriov_host_wgr_pre()
+          stop event worker, stop_all
+          notify active VFs, wait 500 ms
+        service .suspend (scheduler, VFMGR, FFBM, mailbox, GPUIOV)
+            |
+            v
+    IP suspend phase 2 (graphics fini), asic reset
+            |
+            v
+    IP resume phase 2
+      sriov_resume()
+        service .resume
+        scheduler resume: WGR guard, PF context_init
+            |
+            v
+    IB tests
+            |
+            v
+    sriov_late_init()
+      scheduler late_init: save contexts, arm event worker
+      sriov_host_wgr_post()
+        sriov_vfmgr_wgr_post(): PCI/MSI-X, then access except FB
+        sriov_mailbox_wgr_post(): FLR completion
+        sriov_sched_wgr_post(): start_all() unless on the scheduler work
+
+Service suspend and resume
+==========================
+
+Each SR-IOV service on the ``init_func`` chain may implement
+``.suspend`` and ``.resume`` independently of ``.hw_fini`` /
+``.hw_init``. Whole-GPU reset calls the former pair. Driver unload and
+a failed probe call the latter pair. Init order is GPUIOV, mailbox,
+FFBM, VFMGR, scheduler. Suspend walks that list backwards.
+
+``stop_all()`` is part of ``sriov_host_wgr_pre()``, not scheduler
+``.suspend``. Scheduler suspend then marks the state machines
+``SHUTDOWN`` and clears runtime bookkeeping.
+Mailbox suspend snapshots the transmit buffer before it disables IRQs.
+Mailbox resume writes that snapshot back after the mailbox reset.
+VFMGR suspend closes guest access and saves PCI config. VFMGR resume
+keeps access closed while the device is in reset; the PCI and MSI-X
+snapshot is written back from ``sriov_vfmgr_wgr_post()`` together with
+reopening access. The matching ``.resume`` callbacks rebuild what
+mode1 wiped. Guest completion and ``start_all()`` wait for
+``sriov_host_wgr_post()``.
+
+Ordering
+========
+
+* Unload: ``sriov_early_fini()`` calls ``stop_all()`` while the command
+  processors are still up, then IP ``hw_fini``. Scheduler ``late_fini``
+  only stops the event worker.
+* Whole-GPU reset: ``sriov_host_wgr_pre()`` in host suspend phase 1,
+  service ``.suspend``, asic reset, service ``.resume``, IB tests, then
+  ``sriov_host_wgr_post()`` at the end of ``sriov_late_init()``.
+* VF FLR: prepare, trigger, and post under ``reset.lock``. No
+  whole-device IP suspend. Failure falls back to whole-GPU reset only
+  when the device is not already resetting.
+* A VF FLR that observes ``amdgpu_in_reset()`` returns ``-EBUSY`` and
+  leaves the in-progress whole-GPU reset to finish the guest.
diff --git a/Documentation/gpu/amdgpu/sriov-scheduler.rst b/Documentation/gpu/amdgpu/sriov-scheduler.rst
index 1400d0ad6528..e39e2a76abdd 100644
--- a/Documentation/gpu/amdgpu/sriov-scheduler.rst
+++ b/Documentation/gpu/amdgpu/sriov-scheduler.rst
@@ -151,6 +151,11 @@ ws_mask / hw_sched_mask / block_map / time_slice
 init_data_ready
     Guest boot tables in VF framebuffer are valid.
 
+ready_to_reset
+    ``struct completion`` completed when the guest sends
+    ``READY_TO_RESET``. Whole-GPU reset and VF FLR wait on it after
+    notifying an active VF.
+
 guard
     Per-VF guard counters (``struct sriov_guard`` embedded in
     ``struct sriov_sched_vf``) described in `VF guard limits`_.
@@ -251,11 +256,22 @@ statistics. Scheduler **hardware** init builds spatial partitions and
 ``ws[]`` objects and the per-``ws`` manual workqueues; it does not start
 the event worker.
 
-After scheduler **late** init, ``sriov_sched_event_queue_process_start()``
-sets ``event_enabled`` and schedules the worker if events are already
-pending. ``sriov_sched_event_queue_process_stop()`` clears ``event_enabled``
-and cancels timeout work without tearing down the queue. That path is used
-during scheduler late fini teardown.
+``sriov_sched_late_init()`` saves every world-switch context, then
+``sriov_sched_event_queue_process_start()`` sets ``event_enabled`` and
+schedules the event worker if events are already pending. It calls
+``sriov_sched_start_all()`` only when the device is not in GPU reset and
+late init is not already running on the event worker. ``start_all()``
+queues each manual world switch and returns; it does not wait for that
+work. While ``amdgpu_in_reset()`` is set, late init returns after arming
+the worker. The event-loop tail calls ``start_all()`` when no VF holds
+full access.
+
+``sriov_sched_event_queue_process_stop()`` clears ``event_enabled`` and
+cancels timeout work without tearing down the queues. Late fini is only
+that call. Unload calls ``sriov_sched_stop_all()`` from
+``sriov_early_fini()`` before GFX ``hw_fini`` disables the command
+processors, and ``sriov_sched_hw_fini()`` calls it again when hw_init
+unwinds.
 
 Queueing
 --------
@@ -323,8 +339,14 @@ Typical REQ_GPU_INIT sequence
    calls ``sriov_sched_add_vf()``, and restarts world switch on the
    affected ``ws[]`` objects.
 
-``REQ_GPU_FINI`` and ``REQ_GPU_RESET`` follow the same full-access pattern with
-different handler bodies. A delayed timeout work item (3 seconds when
+``REQ_GPU_FINI`` follows the same full-access pattern with a different
+handler body. ``REQ_GPU_RESET`` also opens full access. Its handler runs
+``sriov_sched_context_init()`` and does not itself call
+``sriov_reset_vf()``. Hung, orphan, and full-access-timeout paths call
+``sriov_reset_vf()``; that sequence is described in
+:doc:`sriov-reset`.
+
+A delayed timeout work item (3 seconds when
 ``num_vf_per_gfx_sched`` is 1, otherwise 1.5 seconds;
 ``sriov_sched_full_access_timeout_ms()``) aborts stuck full-access
 sessions from each VF's ``full_access_start`` timestamp and increments
@@ -527,8 +549,9 @@ Scheduler-specific hooks:
     bind ``sriov_sched_ws_manual_funcs``).
 
 ``sriov_sched_late_init()``
-    Save PF context and ``sriov_sched_event_queue_process_start()`` (arm the
-    event worker).
+    ``sriov_sched_context_save_all()``, then arm the event worker. Call
+    ``sriov_sched_start_all()`` only when this is not a GPU reset and late
+    init is not running on the event worker. See `Event queue processing`_.
 
 Runtime membership only:
 
@@ -707,6 +730,29 @@ during scheduler ``sw_init`` / ``sw_fini`` or ``sriov_sched_init_vf_state()``).
 This prevents a misbehaving or stuck guest from flooding the scheduler
 priority bands with reset or init loops.
 
+Reset interaction
+=================
+
+Whole-GPU reset and per-VF function level reset live in ``sriov_reset.c``.
+This page only records the scheduler-side calls. The sequences themselves
+are in :doc:`sriov-reset`.
+
+``sriov_reset_vf()`` tries a VF function level reset and, on failure,
+falls back to whole-GPU reset. Callers include an orphan VF that was
+still active at ``REQ_GPU_INIT`` or ``REQ_GPU_RESET`` (marked available
+before the reset), a full-access timeout, a hung world switch while
+entering full access, and a failed ``add_vf()`` on ``REL_GPU_INIT``.
+A failed one-time world-switch loop is only logged.
+
+A guest ``REQ_GPU_RESET`` whose VF is already available does not call
+``sriov_reset_vf()``. The handler runs ``sriov_sched_context_init()``
+inside the full-access window and leaves the VF non-active until
+``REL_GPU_INIT``.
+
+Whole-GPU reset runs scheduler late init with ``amdgpu_in_reset()`` set,
+so that path does not call ``start_all()`` from ``sriov_sched_late_init()``.
+Probe does.
+
 Interaction with other SR-IOV blocks
 ====================================
 
@@ -741,3 +787,4 @@ Suggested reading order
    ``sriov_hwsm.c`` (``sriov_sched_ws_load`` / ``sriov_goto_state_manual``).
 5. Manual switch actions (``context_*`` and ``sriov_sched_reset``).
 6. Guard checks in ``sriov_guard.c`` before queueing.
+7. Whole-GPU reset and VF function level reset in :doc:`sriov-reset`.
-- 
2.34.1

