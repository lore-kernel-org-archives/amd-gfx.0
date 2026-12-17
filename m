Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAF6606A320
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rWPk/4/I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F3CB1122CE;
	Thu, 17 Dec 2026 06:34:30 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012047.outbound.protection.outlook.com [40.107.209.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E137E10E941
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KD1WMKkacoX986lcVX1/T0skt9HZzGEuEekuz1eKhg8TiumuM6oYEs+Mqf7hZQtSnrsa0B5O8e3Kn9JuHZSR2TIqKncxwxwYHipBqB/RjMjitLuxcVMk4AeVAilTSj2O3zfeVyc1knznN2jLq4fXMk2sIqzsysOHP1pp5IN5a/ZghqKhb8NFMhJfdRH5nHd749KZvwiES3upJbxmjhoPzvfcCXlYYR+ZCoybRfHP+fcSnGeJKh30+KqCpV36etbfrWDNdS2iaH2/OLmiNzsiy374IhubaA9iJnuZqs028t+RWenF+ux2bN1e5Xr0i05/qeV/vrQg/f5/nB2z0rUuNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0iCL3T3+1UhiBIhqJbd1kKR8tBCpYqTGGrAZWkHmljE=;
 b=fFwWEMo4EVNCLx+UR2ArntnDtoEeSBiVVt/2OY4Djx7XLAhpLRy+uH1GV35mh70yQCH6bfqsrD4hWiRKHPdtrDCvoKRBaMgWPwa5Dmm19k2lyU1NKhYgUDOnT8RSZPBX8yAZNmDPTRRo6YiE073R3CUPOzCn3hrKMchGm/jcNumg8C/4bJb/iH7j7OxTQrQ4nzp3fyVJv6q9E9LY+K7IYUjiVO/OmRfGJT7J5e5UtPPBP+bnA1oNOGJ1CBefxSpwJ2F5QSP4qfC6GSLyMaNXP37nS5jcyGlrPS8Y18O/qEsyRHTdNkuby7jNburfDcgcLj5nT4gds278tJslDy37TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0iCL3T3+1UhiBIhqJbd1kKR8tBCpYqTGGrAZWkHmljE=;
 b=rWPk/4/Ig21lSzsP6eKNI8YV1u87NKaru8gf+kwBjeIqqrGEQ6MRrjkKGG4KwxvbWGPzq804RiTrwHuKRIJ/fzu1LmswnLeaWPvklqNqqplvhvagLKqM7gDyERdJYofQK1wiqr8+asF5b/O0YGzQ+UVaZZfQh7f/J2g/xcsE06k=
Received: from CH0PR03CA0098.namprd03.prod.outlook.com (2603:10b6:610:cd::13)
 by CH1PPF8423FDA82.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::617) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:34:13 +0000
Received: from DS2PEPF00006E25.namprd05.prod.outlook.com
 (2603:10b6:610:cd:cafe::91) by CH0PR03CA0098.outlook.office365.com
 (2603:10b6:610:cd::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E25.mail.protection.outlook.com (10.167.23.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:12 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:11 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 22:34:11 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:09 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 02/14] drm/amdgpu/ring: preserve pending backups across
 reset escalation
Date: Thu, 17 Dec 2026 14:32:52 +0800
Message-ID: <20261217063402.2388301-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E25:EE_|CH1PPF8423FDA82:EE_
X-MS-Office365-Filtering-Correlation-Id: bd0df450-5102-4253-5ecc-08df5c07c3d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|18002099003|22082099003|261009221227099003|10067099003|261022113327099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261009220027099003|261009223327099003|261021123027099003|261009221727099003|261009223027099003|261102123227099003|261026140227099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: 3G3Dndo8EvQS21iRmzpuh1TdMRVy0LTzAxhFyeOT0/BHquFl+CogfCW06n+DLtnUlqmXDMaizv/v76HjuIM4LsfV3LHNq9s4HuSe2oJH8plt2d0IKeX842AJEbjcoeD4DC6gpYM/o9NIDJA0aYuI5VIgZWQK4pyOJsgF2oX2BWfM9sLzEfWINE2oAZexmL2dIydh5tgcFRYDN7qy8gIifCvqQePsivhzsUsrmNVdvyYmNVMsCTknnvURWXMVu1BoTxXSsiQaRJwe++tNvSsNsREpSj3oO9kssvbF/vjdhg1ySVPrq0OVcYqHbKPftUWtKqKf+PVzVpcexRAfazLKim9YM8SeLcaYoSNgyzJcZwQD4Vv1YClE7PDnQiqr+M8DDdEOmriiI89cdiayDsQ/hHw6JrMvT5yOOkEF4ov9Ckb+R/GjDWPBeV7I+pJCdEQJe6eXup7iyKV2tyyGHxzsyan9RHcE4jHaU+806LLYqA08I5zMb5wUOJP3T3lXJUd+CvysBzUEc7gSiO2VbOkFVoxQ6Ky+/jsYJdBSuAVDtaVk6XTN9J67ek9j1mNBDCE7SElEvhqHT++bHKyQI7jgbc8g1326s0NQ6FVj7mS92ermoglJyS4rwcBZ08HyBz0XFMzjUkH+tZE9bEnHcKkmsw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(261009221227099003)(10067099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009220027099003)(261009223327099003)(261021123027099003)(261009221727099003)(261009223027099003)(261102123227099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jny6q7eIaTkhQ66bFmPCFq+Xzc+XR/Qh+MppTlTp6VfF5hHYqR6Lkygd3GnAcdINXQq07yCXheF6v7u5hEW6efNx7/5dm6rDSRJl1jh+2zQM04l1f7EUXKN7n606CtFl0MCzkm5MZov7XEsjolN9hjJTqUHfY1hTWrDloQIeBUaQrq+9ppspl0AvVWoXZ4YUUOVu9gCPnoezDIjyT0jtFnfUYX8pXnhTrvBKO2RylFFXPNa61j8dWQkeN3iMBdpy6ZNmvN7IVE4YxCSigRZT+hptVDtVm3gkAhiUqRzTGAMiAdsvbWsiu6sl+KnZWCM/psAB9CZCJZBmfePq3WYrtCMGKZqw6bHSG29swg6zxbHDSBK+kc3iVNXGwJBYTHDZjBjZxuYq430xa/czUd6kJsGZQ0KmO1Sr2dCdHw7urA30c3JN0TlbrYk8iZvaCvjN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:12.9067 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd0df450-5102-4253-5ecc-08df5c07c3d1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E25.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF8423FDA82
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Timur Kristóf <timur.kristof@gmail.com>

A failed queue or pipe reset may already have cleared a ring whose
commands are still needed for replay. Comparing guilty fences cannot
tell whether that backup is still pending or was replayed on a previous
timeout of the same fence.

Track pending backups per ring. Preserve the first backup on escalation,
including an empty backup that suppresses replay of a repeated guilty
fence. Keep the guilty fence for error completion in that case.

Consume the backup after a successful ring test and replay decision.
A failed ring test leaves the backup available to the next recovery
step. Discard it when full recovery forces fence completion or when
pipe recovery leaves the original ring running.

v2: Skip the begin helper for a guilty ring already backed up by the
    failed ring reset (Jesse).
v6: Preserve each ring's backup across reset escalation, even if empty.
    Clear the pending flag before schedulers resume.

Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/158705.html
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-November/158714.html
Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  7 ++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c    | 12 ++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 11 +++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  1 +
 5 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764..8161bfe86130 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5778,6 +5778,8 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
+			if (ring)
+				ring->ring_backup_pending = false;
 			if (!amdgpu_ring_sched_ready(ring))
 				continue;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index faeaa65355ea..054b96fe65b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -671,6 +671,9 @@ void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 	struct amdgpu_fence_driver *drv = &ring->fence_drv;
 	unsigned long flags;
 
+	ring->ring_backup_pending = false;
+	ring->guilty_fence = NULL;
+
 	spin_lock_irqsave(&drv->lock, flags);
 	for (unsigned int i = 0; i <= drv->num_fences_mask; ++i) {
 		struct dma_fence *fence;
@@ -820,10 +823,8 @@ void amdgpu_ring_backup_unprocessed_commands(struct amdgpu_ring *ring,
 	 * Avoid replay loops for a repeated guilty fence. NULL identifies a
 	 * collateral ring, whose pending commands still need backup.
 	 */
-	if (guilty_fence && ring->guilty_fence == guilty_fence) {
-		ring->guilty_fence = NULL;
+	if (guilty_fence && ring->guilty_fence == guilty_fence)
 		return;
-	}
 	ring->guilty_fence = guilty_fence;
 
 	while (last_seq != seq) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..5338244f19cf 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2255,9 +2255,14 @@ int amdgpu_gfx_reset_mes_gfx(struct amdgpu_device *adev,
 	for (i = 0; !r && i < adev->gfx.num_gfx_rings; i++) {
 		struct amdgpu_ring *cring = &adev->gfx.gfx_ring[i];
 
-		/* MQD rebuild clears wptr; replay only rings rebuilt by pipe reset. */
-		if ((ctx.replay_mask & BIT(i)) && !cring->wptr)
+		if (!(ctx.replay_mask & BIT(i)))
+			continue;
+
+		/* Rebuilding the MQD clears wptr. */
+		if (!cring->wptr)
 			r = amdgpu_ring_reset_helper_end(cring, NULL);
+		else
+			cring->ring_backup_pending = false;
 	}
 
 	/* Leave stopped schedulers to GPU recovery if any part failed. */
@@ -2517,8 +2522,7 @@ void amdgpu_gfx_pipe_reset_prepare(struct amdgpu_device *adev,
 
 		if (amdgpu_fence_count_emitted(ring)) {
 			amdgpu_ring_reset_helper_begin(ring, NULL);
-			if (ring->ring_backup_entries_to_copy)
-				ctx->replay_mask |= BIT(i);
+			ctx->replay_mask |= BIT(i);
 		}
 	}
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index be91143d9aed..fb1edb113684 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -402,6 +402,8 @@ void amdgpu_ring_fini(struct amdgpu_ring *ring)
 			      (void **)&ring->ring);
 	kvfree(ring->ring_backup);
 	ring->ring_backup = NULL;
+	ring->ring_backup_pending = false;
+	ring->guilty_fence = NULL;
 
 	dma_fence_put(ring->vmid_wait);
 	ring->vmid_wait = NULL;
@@ -905,8 +907,12 @@ bool amdgpu_ring_sched_ready(struct amdgpu_ring *ring)
 void amdgpu_ring_reset_helper_begin(struct amdgpu_ring *ring,
 				    struct amdgpu_fence *guilty_fence)
 {
-	/* back up the non-guilty commands */
-	amdgpu_ring_backup_unprocessed_commands(ring, guilty_fence);
+	/* Preserve the first backup across reset escalation, even if empty. */
+	if (!ring->ring_backup_pending)
+		amdgpu_ring_backup_unprocessed_commands(ring, guilty_fence);
+	else if (guilty_fence)
+		ring->guilty_fence = guilty_fence;
+	ring->ring_backup_pending = true;
 }
 
 int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
@@ -921,6 +927,7 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
 
 	/* set an error on all fences from the context and reemit */
 	amdgpu_ring_set_fence_errors_and_reemit(ring, guilty_fence);
+	ring->ring_backup_pending = false;
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index db8fbe92a261..3aee661fd189 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -311,6 +311,7 @@ struct amdgpu_ring {
 	/* backups for resets */
 	uint32_t		*ring_backup;
 	unsigned int		ring_backup_entries_to_copy;
+	bool			ring_backup_pending;
 	bool			reemit;
 	struct amdgpu_fence	*guilty_fence;
 	unsigned		rptr_offs;
-- 
2.50.1

