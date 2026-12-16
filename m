Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC2606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JmMasnkV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D84331124F4;
	Wed, 16 Dec 2026 08:14:29 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0F8C1124F4
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gHBKWiVvtxxwgGH2qiwndkav1h94olutxjVBsJrSHIimv8h2nX9CWoLhzyCAHYAgVXJ+/shlZYrmD9KThBSx5Uu4ehJ2hRbbpfZJSY9Stk36Dy37Q4Q0lEU56ksbDCk4HOH63Fi+LpBd6r4z4RrSQr0YrI4CNrU5vqdFiODZ/yausow+lBgmqzUxKdqycU+s5gq90mETE3DpEPyIxGZtQG6fA+LUiAeOPkFCA9TnFmOiFdZ2Z5XP6N+QQJSU1qYFFBQzS5YgmHZTbwbs8DVODU0RJ/xBl4P1/LomGZWQ93Rrpf6ElqIqaZXENKQ18yhP6V57JQ6cBQmPg5R0lW2BJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0iCL3T3+1UhiBIhqJbd1kKR8tBCpYqTGGrAZWkHmljE=;
 b=ZuZp/WfCUNIXyQ3cgdmaA9sgBF1QHAYuptcrDFpbHVu1fnTB5atrXDFZh4JWnBXZjnliXQPkJ7tS7eXxNT7zJX/lJJikp86a0ZGx7ll6SPWXMBOlRhBdfcu4I/oavMYgsHJKGypqumWNMmVjGn0jSFaYMhoITw0/QZN4zWR7ttjmBBAKZ5vgX/0HZdVXASwf7XDKLFJ8m6iwehm8K6/U1WuAlPLIu6Sm80ZJWiSBeaImwD/Vqy7tOXY/WnmjtCkzN57w55VQTJQXdgXjlnVFIPxmiMrIm92sHvaGAGM5wuEQoEGCfTHBK/gYiWit9rSmHokl5sP+bKxMa+XnlVL5TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0iCL3T3+1UhiBIhqJbd1kKR8tBCpYqTGGrAZWkHmljE=;
 b=JmMasnkVKdmdEmybLmDiFUa5rcf668734qqC1Rt53H1081qIsvAg6PE5L7Zy6is10GjqviqBdl4L4xk6QtW7thqo79mDxYbkBHtd3zkPdSDJUvXzPINRMd/lHGOdzHa7yhPtOFZPbzgm0eG4hpufQ5zRdX3JVlUtTWTQJr50zoI=
Received: from LV3P221CA0023.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c2::6)
 by MN0PR12MB6176.namprd12.prod.outlook.com (2603:10b6:208:3c3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:14:15 +0000
Received: from BN3PEPF00022BCD.namprd03.prod.outlook.com
 (2603:10b6:408:2c2:cafe::2a) by LV3P221CA0023.outlook.office365.com
 (2603:10b6:408:2c2::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BCD.mail.protection.outlook.com (10.167.248.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:15 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:14 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:13 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 02/14] drm/amdgpu/ring: preserve pending backups across
 reset escalation
Date: Wed, 16 Dec 2026 16:13:14 +0800
Message-ID: <20261216081405.1981029-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCD:EE_|MN0PR12MB6176:EE_
X-MS-Office365-Filtering-Correlation-Id: 239f151c-e9df-4111-34eb-08df5b4c930b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022113327099003|261021123027099003|261026140227099003|261022075727099003|261021121427099003|261028144727099003|261022105027099003|261102123227099003|261009223327099003|261009221727099003|261009223027099003|261009220027099003|261009221227099003|6133799003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: x5ra4UhKYQmu/eMsnCj/hpgEUfctSIyMg6EnN8aJLLFwBAL6W3BJR9YGNqEWk98GBKWyMyQypG67rg8LqLomvgaAe2/gWHGF6LwCG3O0J6JwXsswchFlOPbWh8b6J5QzNGVkzOs99DRZiF6Pkxw3jtcshHLRwmzidIZQ+woMBmZeMIdk70c3WNVxZlHz4jqf9oewruVhkxVbxa93XROlWk8MZkw00Wnz3bpXkCM5AU5XkLMN/P6Yzuxp0cWsv9Rz68ZQHf3sDz8KX7LcQYg0rLlSwNSc1LdNvtOcnAFXqCeijBGdsdH04ZSj/ZJ7XKiNl6G6wRbBGQLhgBmVH4pilYNasW/RmIQSMRYdTb5BocobsHV2mY6M/VolOS8f73xuPg6aPwUj9XJZvOSd4gQP17pRkfQQmDMO/bharMefcpFCKw25PXuLF7Crn6miU/oEuu7Ka96gdvxUw91bfCDPzqiYNr7lauvyzLwVgCTmzBzUgK8fQlB3eP/cnamWya9wLDE09q7hFh3q8hoX3tBlh9OEkyBwODD1cBLkfY+zK5DexB1RXCCKrYYW+27PdoRVncEXRMGI2cPqRjQ7ekfxUt8s0/x4+QRYYlK4k1W2d7zADtzChJX2pECFWB8BIDOV7VzFTmVfy489M2LuSTbJHg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022113327099003)(261021123027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(6133799003)(56012099006)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QsU03ytP0OHpX/40QqgXpb6svYdE9jRRMY/N9KF4+cKsf9PUHOOIi+X5yQeHJkW6pSUOeE6AGxsB5PrZK7wCo2GdmPRiYFLgh7ci0iHKvQxlois5R5J0ZsjXlFCE3PXVoryOplsezgsd7Y7MvBzkPNoy7IrwHqYo7sKKnl1PZixtiBNr+hZHX7q0vXiKUbaB9uHoguUWkrTleX/UuxOopllOkwWhd6ncBNZsqAXjRaHJ7ApzxlRZVUfkWqnl+guMtj1SNVq0aAM+IL46fg7aS9/ep3CMrftdM9U1qUZV/WNkTiNNwKtEqkMUbOn4dMKJ7Zr8SzReJmvBcHbUE8K9/jwLUrX9dWb4xgQiZoYaUPHI9RDUNqgGYbaqrpNXrUDY+dVNDtYQLnzUM/1586cBQk7yNXMBOZUjJNv0BT0i0UGXXvu5vhXyyNnu0Dbltsb+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:15.2125 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 239f151c-e9df-4111-34eb-08df5b4c930b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6176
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

