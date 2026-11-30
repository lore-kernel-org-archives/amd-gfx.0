Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E243606A32D
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2jKoJSGG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC45410EFF2;
	Mon, 30 Nov 2026 13:31:44 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010070.outbound.protection.outlook.com [52.101.46.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 212DE10EFDD
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cD4EEzwtfEIczhQwV/3EbROlhlqAvWaEXaYPTYCz7Ia0O0rL86B97ZqvalJPkP4VVEWjjBB0+EOKnaYIUBFTsxZ2pmG3lQ2tVsDRNTTcXhcv/P2f2OP56SujMBhaCZP1SM7Dc74PFp5euPnYs/M1yoiJ3zCrTvU5T+oKah4qKU26pX/HkxTW76AS5Inw0diy38Z0gFWGnWXQ2/w3/eLhHHTE0FpOMS0jItSzYLW+CfUh4dBHJ3BaiBnoEwnLJ6YqP+wyLHiiGT2EI+scoHQKd2ypfKcEs5D3kLvqXaMN0S36GqNvULVcNNwXRTnag0ughP/PRmyM8cCimRHdm9PAXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OQLQFF7yWRM0hmIPVw+cgGyrngWnSEaM5kMc4e97Az8=;
 b=e/byKgNxeyriw5SokL6uFEWi9Lc9uTR7gGKESEz2az2Xp3D7ZyE477bgf5Kvm6MJY0alPmo/QOGSXADRf/KP07a702IRUB44582w4A/Utxx42LNrvz1z6ek1MQEJVzjZM8UL5eCy/ngFYBI2o+a496tkuqPer8nDNRLHYdm+OcgLVUaVALQFn6SWJGzPeATjN4WN/18ARNEjDKbxYgMi5FZ2WeW29MvglgepAxIfcysu6oZi8KzEZM1aPp6cbmMZGbaLaUAv5WGJUKXnKHN1fe55sQn5iumR9/n95ks2xQXFnbqqwk1xZbrMw9QvCR7bElHM0V+x5mAuewb1agPjNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OQLQFF7yWRM0hmIPVw+cgGyrngWnSEaM5kMc4e97Az8=;
 b=2jKoJSGGv+ebwq3eyuCE07g6P3h+5MK7q9WALRNrN9y+PrCChZW2WFLgE6euqG6e95Mq+nXK2B87JPMrhcEJ6vfhBVV2fm2KhWrTr5FFIbg6ZG4idgILLlpGWEqGm9A1fddT3DWk9I0DsslJVQvCWgI6UdMVvOCAvNAnDhUGKkg=
Received: from SJ0PR03CA0274.namprd03.prod.outlook.com (2603:10b6:a03:39e::9)
 by IA1PR12MB6281.namprd12.prod.outlook.com (2603:10b6:208:3e7::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:34 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::11) by SJ0PR03CA0274.outlook.office365.com
 (2603:10b6:a03:39e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000206.mail.protection.outlook.com (10.167.244.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:34 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:33 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 05/28] drm/amdgpu: change single trap handler flags in the
 first-level TMA
Date: Mon, 30 Nov 2026 08:30:54 -0500
Message-ID: <20261130133117.3281156-6-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|IA1PR12MB6281:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ce8df84-c3f0-469b-e630-08df4ee6407d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: CwBZrz6ZUBbb6DUdcur22617K1P6ezqJFJOrOXTvYSMFklPaZ3H7HZP+1Z4WBmStMFG7w2sCfVfIBSGbGPZW6ZGwww2h+Tp0lD1MqMfa74cLC42L1m8gSd+gRReVOl3MY6yEkLK8yRWimnbVeaYWh0qGciISAKfqeICX8t5o8WD9n70ovqM8kMccOoyZE5dEsq3HnD3w2GtptIpGiu30gg0hcLYkWUN4ev0Z/XVVk99I7UlbOGU4KXHVxSN/W3p8sRvp9oNn5XfLJ86I/xK9qyHfEzfYFPu0sOoguQ+2Z7Hv01MX8VfuN6mjz+ztcTZs4OMJ40uBDrWu3QHIKQG3UCEMgYOljZ1Wp3Yo9W13UaGotBFqSaEt9S5RegpDeuSCayepUAGF8yaQR2UjPHsJcRXGAHcyhXVW90Hq1Uo2yOYG3TL7PHk/yRbM3pmn3G6JZ4fT0wZlxZsKNizSSDKUWGsK6BY07Rz17GCHf1m2d/Mw76lfg8yIUuWfrHC8eW4Xdv7Q3itQ0EQfWrLiAtNVthRTa4/cD/IK49ciq3L7zIEUj4n1l8RRuYJFso9y3phEFwB3/W2HdGSPB2voM8/ypNlaV7Oh782d+YzirFKtYE1L0wYI1/gY4pzHMRvhMpm83SC0UDLJjM6Uu6a4dMUeUcppdMyT5PtiIopWQX1is/cI5uO616zaDrJ4LSOzbkFRUUawFZ2nBxZESgru7deu5g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: da/hcMVoVN49IutQXqD3cFNDM4s3rCrYRTF8MMl4PTkCs8Nl/SArzz+T3AqhBQXbrLkOFqwD7TQa1kZqOx4JUy8BScF0ZRKLhJYE6IRLAYWmFL9e+IaSJXL7IJHTDmQlPeG0wEZ/PlZe4ia/MrvHJzvfygDPhAh9Qa7vQPcbVZoFzUDcMWCO47L65GHR08RJ+qgzM/s4VoeYv89V/NtXvl6MMWfKEZ+rhwQTzpW+E9KoPy66ccN+4kk1YnRYAmlkJBVR0dTd5Uyv7iTaEMLferQRpVAsVAqYbT5/PwwM8+TZ+UoIWDcW+YyagYWv2OdMfZ+f8OzDkS0KjtNKPsgfAkc2wWf1MUTfWE9xxeCoKrp37uqUMfDDJ1Cy5jnZQIOs7tuP9ZhW3u55+lOVzukB7NGvUid7ViJu10segvwemt6LZqCq/miN9x0GH0PwLhvw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:34.0327 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ce8df84-c3f0-469b-e630-08df4ee6407d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6281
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

The first-level TMA of a GPUVM has a word of flags that the trap
handler reads: bit 0 enables the debug trap, bit 1 host trap PC
sampling. amdgpu_trap_set_trap_debug_flag() writes the whole word, so
changing the debug flag would wipe the other bits.

Turn it into amdgpu_trap_set_flags(), which takes a mask of
AMDGPU_TRAP_FLAG_* bits and changes only those, with the reservation of
the VM root held. Waiting for the reservation can be interrupted by a
signal when flags are set, but not when they are cleared, so that
undoing something does not leave a flag set. It can tell the caller
whether a bit was changed. The function has no caller yet.

Define AMDGPU_TRAP_FLAG_PCS_HOSTTRAP as well. The layout of the word is
unchanged.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c | 32 +++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h | 29 ++++++++++++++++++---
 2 files changed, 48 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
index 6e7ad1411071..090de682f294 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
@@ -30,11 +30,12 @@
 
 /*
  * First-level TMA layout used by the second-level trap-handler ABI.
- * The trap-handler ISA reads L2 TBA at offset 0 and L2 TMA at offset 8.
+ * The trap-handler ISA reads L2 TBA at offset 0, L2 TMA at offset 8 and a
+ * word of flags, AMDGPU_TRAP_FLAG_*, at offset 16.
  */
 #define AMDGPU_TRAP_L2_TBA_INDEX	0
 #define AMDGPU_TRAP_L2_TMA_INDEX	1
-#define AMDGPU_TRAP_DEBUG_FLAG_INDEX	2
+#define AMDGPU_TRAP_FLAGS_INDEX		2
 
 extern int cwsr_enable;
 
@@ -740,12 +741,13 @@ int amdgpu_trap_vm_clear_l2_trap(struct amdgpu_device *adev,
 	return r;
 }
 
-int amdgpu_trap_set_trap_debug_flag(struct amdgpu_device *adev,
-				    struct amdgpu_vm *vm,
-				    struct amdgpu_trap_obj *trap_obj,
-				    bool enabled)
+int amdgpu_trap_set_flags(struct amdgpu_device *adev, struct amdgpu_vm *vm,
+			  struct amdgpu_trap_obj *trap_obj, u64 mask,
+			  bool enabled, bool *changed)
 {
+	size_t offset = AMDGPU_TRAP_FLAGS_INDEX * sizeof(u64);
 	struct iosys_map map;
+	u64 flags, old;
 	int r;
 
 	if (!amdgpu_trap_is_enabled(adev))
@@ -754,7 +756,12 @@ int amdgpu_trap_set_trap_debug_flag(struct amdgpu_device *adev,
 	if (!vm || !trap_obj || !trap_obj->tma_bo)
 		return -EINVAL;
 
-	r = amdgpu_bo_reserve(vm->root.bo, false);
+	/*
+	 * Clearing a flag is not interruptible: it is what a caller does when
+	 * it ends or undoes something, and a pending signal must not leave
+	 * the flag set behind its back.
+	 */
+	r = amdgpu_bo_reserve(vm->root.bo, !enabled);
 	if (r)
 		return r;
 
@@ -762,9 +769,16 @@ int amdgpu_trap_set_trap_debug_flag(struct amdgpu_device *adev,
 	if (r)
 		goto out_unreserve;
 
-	iosys_map_wr(&map, AMDGPU_TRAP_DEBUG_FLAG_INDEX * sizeof(u64),
-		     u64, (u64)enabled);
+	/*
+	 * Only change the bits in @mask: the word is shared by the users of
+	 * the trap handler. The reservation of the VM root serializes them.
+	 */
+	old = iosys_map_rd(&map, offset, u64);
+	flags = enabled ? old | mask : old & ~mask;
+	iosys_map_wr(&map, offset, u64, flags);
 	dma_wmb();
+	if (changed)
+		*changed = flags != old;
 
 	ttm_bo_vunmap(&trap_obj->tma_bo->tbo, &map);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
index 516840c6fa40..8be2564f9edc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
@@ -161,9 +161,30 @@ int amdgpu_trap_vm_clear_l2_trap(struct amdgpu_device *adev,
 				 struct amdgpu_vm *vm,
 				 struct amdgpu_trap_obj *trap_obj);
 
-int amdgpu_trap_set_trap_debug_flag(struct amdgpu_device *adev,
-				    struct amdgpu_vm *vm,
-				    struct amdgpu_trap_obj *trap_obj,
-				    bool enabled);
+/*
+ * The bits of the flag word in the first-level TMA. The trap handler reads
+ * them to know what it is to do for the waves of the GPUVM.
+ */
+#define AMDGPU_TRAP_FLAG_DEBUG			BIT_ULL(0)
+#define AMDGPU_TRAP_FLAG_PCS_HOSTTRAP		BIT_ULL(1)
+
+/**
+ * amdgpu_trap_set_flags - set or clear flags of the trap handler
+ * @adev: AMDGPU device
+ * @vm: GPUVM owning the first-level trap state
+ * @trap_obj: first-level trap object
+ * @mask: the AMDGPU_TRAP_FLAG_* bits to change
+ * @enabled: set the bits if true, clear them if false
+ * @changed: if not NULL, returns whether a bit was changed
+ *
+ * Changes the bits in @mask of the flag word in the per-GPUVM first-level
+ * TMA and leaves the other bits as they are. May sleep. Setting flags can
+ * be interrupted by a signal, clearing them cannot.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int amdgpu_trap_set_flags(struct amdgpu_device *adev, struct amdgpu_vm *vm,
+			  struct amdgpu_trap_obj *trap_obj, u64 mask,
+			  bool enabled, bool *changed);
 
 #endif
-- 
2.56.1

