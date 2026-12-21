Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D971606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Bi6ej0+r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 980F810E896;
	Mon, 21 Dec 2026 06:49:28 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010037.outbound.protection.outlook.com
 [40.93.198.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 357EF10E5E8
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZnOoLBgVo/43+8gWjZ/5yNUanE5gAxzKOzWoCxC159F+aN62rSoqD3eSbQgkA4jHP7R93pI7tF5co5j6Ovu73HLVtArDAUqsEJhDM3uCW3J/7bl/ZNfiV/svB1ThZR2V7s81nlwBrZVIeQ6XJkQMVDXDSe38PlnSj2Fy4DHziqGArEiPEkL1ZUrCR4ynT7Z6XxdqjqQ1C1RYCFl08NFp+74Ce3at20WPPri8ZOFc4y8IgkC/TcJg/0TyjrAeIM8NLj6E3A+0RpZNoSnHcKqkCt1eLbv8r9FWI29HAP59/lQz1SvC0+PdpLkysB2o5uzBtTqarBBKqE0sYppf+hs/Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=krvWRk6O1r8xay5eV5rje+0LrU6mIv2B2ZD+LgPJtX4=;
 b=fj9I3zbwV2Vz7VMh7C1WJX8Ha4cK7oLZl1aiD+yQer2pKi4YqBq3RSbR75rYtNmX9zV6AlyUlK7/UfsSXUrH8f84SHZ9AoPdcYpuphYc1T5CFkFE+DsEH4Zq9hOEtwZxX3iWEQblmksyJtjf3uFlpCX3UosYqhHspm7w2qa6BbqK8hCFrgQrjNZLb45ckKHU+oOAC3W9979sUoMGR232sjvmeZR0Q0tMaIfikCxVJnhEMTJL2LueqmH/cfKIc9mAmDi//VCKChk1u9h/C4SuzKynhMKUs1sa8FY69fUBDZwcQWHKNrC3ueITHi81t5LleF5LNIsJ4QVYiun3tgBjfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=krvWRk6O1r8xay5eV5rje+0LrU6mIv2B2ZD+LgPJtX4=;
 b=Bi6ej0+rvdaiEP/rB6CjP1Wi5PB5WeHh5waHkLEKLqLFOtPv3vvLxprabtl7Yu9njAfYiZj6YxZfz8f51BfpS181rorvuynh/AkWQW+tVs5mUWbNKOVQkpDSJnsMvtH4/iKmH6d0IeQSA7IX6vfdPtbLV0Mq+GY0u5ZaMbQnpL0=
Received: from DM6PR10CA0016.namprd10.prod.outlook.com (2603:10b6:5:60::23) by
 DS4PR12MB9635.namprd12.prod.outlook.com (2603:10b6:8:281::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Mon, 21 Dec 2026 06:49:15 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::93) by DM6PR10CA0016.outlook.office365.com
 (2603:10b6:5:60::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:15 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:12 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 13/30] drm/amdgpu: add mode3 reset to ras recovery flow for
 gfx v12_1_0
Date: Mon, 21 Dec 2026 14:47:45 +0800
Message-ID: <20261221064803.1501415-13-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|DS4PR12MB9635:EE_
X-MS-Office365-Filtering-Correlation-Id: 36f093ad-a1d2-4a9f-4e96-08df5f2e874c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|56012099006|11063799006|6133799003|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Wc4s8JdFBUU7CaLFwGrNQvxO91Ad0eFfmFr+DMgU+LlRvwF7fUQVTEMPzGbKJ7MjRWwS6ClTGerRT+0AGMuKx8C9JbQcOt1W7tl+kf2lNCMR+Azh7UhcQ8eWnbXnuVMFXLYFlOxWn+aD4Tg7nVGXgRpRAMLoa7jSQ74rqM3SWHUDbRhAz6apQSOvUo52cTyDu+TnyVN/C/epe4E7QYcu/qFvrdioRKNbicz90iVjcQLOzejqmemticP6EjLmcjICdq39YcbEtm7mMBXTRVMZt2SsTvwiPyzqWdno6K9n8tD1of8PWxqFtrGsPK/YpwnKadfPAco9N/i3eIrJ+GmGb9aG4x+10kW8oIFjbGvw7rTdhn17QsaIU4zODbara3xSI5q4qsyO+FKLe5OSBWQ7Bwrclbl6v+fIFHP8CIwywX8zqHzYkfMdG1I8RZK/2u1CPu5FooADhA8jfAkzbJ17lKLOyY2BV/IRqBrRyvKJ7S353asm38FwXBohxAVsMXyFt1mRhlOyyolRJMtX4sHZ5o3A2lvyuDc9dJ8NUJ0rNRIkKmcx9usEp7JfWxwJGOl7oDf0lCXxGCm5MXK31o4lnfiONEKIHVW/jA9stJLobnWdRUnh8z2IjLHqdPbqhwAzFYvYqJpt8YMSvg7MsSS+4jsVNkVA9r/ezGPy0qYY3X5okR86xAQAQzijFZHFnTkD
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(56012099006)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +dIqqQtAEbgU4C3/b9VVqldvtpXSzdwM/DqlQiG9pJiA2QRWPNGNpU1ClUgvF2BfrH3fCuzNtfgDVeGEf9KL9GlLipxuelNu14Z147jHcuElg/do3I80vT223mPKLrFerYbM58pASXdhcBpj770naB9dmy5UpPJKWClyk0oh82/qt/6twdfPHhxYHk9s6i8/x48juxDDufnIzUtm7BZlR9XuBbSiMsqh0xdtSHEu4NkZBrLap372bzWhw5KF2c/q3agHx8zoxXcfbTLNHQKWnwGtX4PcEuOPxBDfTm6wJbpD+iecSDGmJci+aq+4+q2apW4t7ZW3LcHxTVNy75pwQYfC2t577X1+Yg3o/9M5FSsL3IJ+ZqEsDHocGicGDJ1sz0Eei/rw1g9W26ncyk4M4BmtK5LAAIuf6W5BGZglvD5dHqhfs8xH8spQJSHNOZ3o
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:15.2162 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36f093ad-a1d2-4a9f-4e96-08df5f2e874c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9635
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add mode3 reset to ras recovery flow for gfx v12_1_0.

v2:
  Pass affected xcc/partition masks to gpu reset module.

v3:
  Rename mode3 debug mask name to AMDGPU_DEBUG_RAS_PARTITION_RESET

v4:
  Change code to support mode3 reset.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |  6 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c       | 68 ++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h       |  8 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c     |  7 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h     |  4 ++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  |  3 +-
 7 files changed, 86 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 108bfd410e64..4ab2231eeea4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -978,6 +978,7 @@ struct amdgpu_device {
 	bool                            debug_disable_ip_block_soft_reset;
 	bool                            debug_disable_userptr_size_limit;
 	bool                            debug_ras_disable_eeprom;
+	bool                            debug_ras_partition_reset;
 
 	/* Protection for the following isolation structure */
 	struct mutex                    enforce_isolation_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 361dcde5bea0..97c1c9ba92d9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -154,6 +154,7 @@ enum AMDGPU_DEBUG_MASK {
 	AMDGPU_DEBUG_SDMA_RB_CMD = BIT(13),
 	AMDGPU_DEBUG_DISABLE_USERPTR_SIZE_LIMIT = BIT(14),
 	AMDGPU_DEBUG_RAS_DISABLE_EEPROM = BIT(15),
+	AMDGPU_DEBUG_RAS_PARTITION_RESET = BIT(16),
 };
 
 unsigned int amdgpu_vram_limit = UINT_MAX;
@@ -2344,6 +2345,11 @@ static void amdgpu_init_debug_options(struct amdgpu_device *adev)
 		pr_info("debug: RAS EEPROM disabled\n");
 		adev->debug_ras_disable_eeprom = true;
 	}
+
+	if (amdgpu_debug_mask & AMDGPU_DEBUG_RAS_PARTITION_RESET) {
+		pr_info("debug: RAS partition reset\n");
+		adev->debug_ras_partition_reset = true;
+	}
 }
 
 static unsigned long amdgpu_fix_asic_type(struct pci_dev *pdev, unsigned long flags)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index 132aab9a22d5..e813f9603c86 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -2741,6 +2741,29 @@ static enum ras_event_type amdgpu_ras_get_fatal_error_event(struct amdgpu_device
 		return RAS_EVENT_TYPE_POISON_CONSUMPTION;
 }
 
+/* Debug only: force the reset level from the reset_method module parameter. */
+static void amdgpu_ras_debug_override_reset_flags(struct amdgpu_device *adev)
+{
+	struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
+
+	switch (amdgpu_reset_method) {
+	case 2:
+		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE1_RESET;
+		break;
+	case 3:
+		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
+		break;
+	default:
+		break;
+	}
+
+	if (adev->debug_ras_disable_eeprom)
+		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
+
+	if (adev->debug_ras_partition_reset)
+		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE3_RESET;
+}
+
 static void amdgpu_ras_do_recovery(struct work_struct *work)
 {
 	struct amdgpu_ras *ras =
@@ -2801,7 +2824,12 @@ static void amdgpu_ras_do_recovery(struct work_struct *work)
 
 	if (amdgpu_device_should_recover_gpu(ras->adev)) {
 		struct amdgpu_reset_context reset_context;
+		DECLARE_BITMAP(xcp_mask, MAX_XCP);
+		uint32_t gpu_reset_flags = 0;
+		uint32_t pmask = 0;
+
 		memset(&reset_context, 0, sizeof(reset_context));
+		bitmap_zero(xcp_mask, MAX_XCP);
 
 		reset_context.method = AMD_RESET_METHOD_NONE;
 		reset_context.reset_req_dev = adev;
@@ -2809,21 +2837,45 @@ static void amdgpu_ras_do_recovery(struct work_struct *work)
 		set_bit(AMDGPU_SKIP_COREDUMP, &reset_context.flags);
 
 		/* Perform full reset in fatal error mode */
-		if (!amdgpu_ras_is_poison_mode_supported(ras->adev))
+		if (!amdgpu_ras_is_poison_mode_supported(ras->adev)) {
 			set_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
-		else {
+			ras->gpu_reset_flags = 0;
+		} else {
 			clear_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
 
-			if (ras->gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE2_RESET) {
-				ras->gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE2_RESET;
+			amdgpu_ras_debug_override_reset_flags(adev);
+
+			if (ras->reset_flags)
+				pmask =	ras->partition_mask;
+
+			/* Consume pending requests; ones queued during reset
+			 * are kept for the next recovery
+			 */
+			gpu_reset_flags = xchg(&ras->gpu_reset_flags, 0);
+
+			if (gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE3_RESET) {
+				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE3_RESET;
+				if (adev->reset_cntl) {
+					reset_context.method = AMD_RESET_METHOD_MODE3;
+					bitmap_from_arr32(xcp_mask, &pmask, MAX_XCP);
+					amdgpu_reset_request_submit(adev->reset_cntl,
+								    AMD_RESET_METHOD_MODE3,
+								    xcp_mask);
+				} else {
+					reset_context.method = AMD_RESET_METHOD_MODE2;
+				}
+			}
+
+			if (gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE2_RESET) {
+				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE2_RESET;
 				reset_context.method = AMD_RESET_METHOD_MODE2;
 			}
 
 			/* Fatal error occurs in poison mode, mode1 reset is used to
 			 * recover gpu.
 			 */
-			if (ras->gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE1_RESET) {
-				ras->gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE1_RESET;
+			if (gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE1_RESET) {
+				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE1_RESET;
 				set_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
 
 				psp_fatal_error_recovery_quirk(&adev->psp);
@@ -4097,10 +4149,8 @@ void amdgpu_ras_clear_err_state(struct amdgpu_device *adev)
 	struct amdgpu_ras *ras;
 
 	ras = amdgpu_ras_get_context(adev);
-	if (ras) {
+	if (ras)
 		ras->ras_err_state = 0;
-		ras->gpu_reset_flags = 0;
-	}
 }
 
 void amdgpu_ras_set_err_poison(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
index c789dc6e196e..f46059465eec 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
@@ -559,7 +559,13 @@ struct amdgpu_ras {
 	bool is_rma;
 
 	/* Record special requirements of gpu reset caller */
-	uint32_t  gpu_reset_flags;
+	union {
+		struct {
+			uint32_t reset_flags    : 16;
+			uint32_t partition_mask : 16;
+		};
+		uint32_t  gpu_reset_flags;
+	};
 
 	struct mutex page_retirement_lock;
 	struct mutex page_rsv_lock;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index c8016fa55a92..618af4bb9569 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -360,3 +360,10 @@ bool amdgpu_reset_in_recovery(struct amdgpu_device *adev)
 {
 	return (adev->init_lvl->level == AMDGPU_INIT_LEVEL_RESET_RECOVERY);
 }
+
+void amdgpu_reset_request_submit(struct amdgpu_reset_control *reset_ctl,
+				 enum amd_reset_method method,
+				 const unsigned long *xcp_mask)
+{
+	/* TODO: To be implemented in subsequent patches */
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
index c9f23a8e8db8..4477b38d60cd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
@@ -81,6 +81,7 @@ enum amd_reset_method {
 	AMD_RESET_METHOD_MODE0,
 	AMD_RESET_METHOD_MODE1,
 	AMD_RESET_METHOD_MODE2,
+	AMD_RESET_METHOD_MODE3,
 	AMD_RESET_METHOD_LINK,
 	AMD_RESET_METHOD_BACO,
 	AMD_RESET_METHOD_PCI,
@@ -145,6 +146,9 @@ struct amdgpu_reset_domain {
 int amdgpu_reset_init(struct amdgpu_device *adev);
 int amdgpu_reset_fini(struct amdgpu_device *adev);
 
+void amdgpu_reset_request_submit(struct amdgpu_reset_control *reset_ctl,
+				 enum amd_reset_method method,
+				 const unsigned long *xcp_mask);
 int amdgpu_reset_prepare_hwcontext(struct amdgpu_device *adev,
 				   struct amdgpu_reset_context *reset_context);
 
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 72e97fdb6ec1..b7713cc8ae3f 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -714,7 +714,8 @@ int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, struct ras_reset_info *
 	if (!amdgpu_ras_mgr_is_ready(adev))
 		return -EPERM;
 
-	con->gpu_reset_flags |= reset->flags;
+	con->partition_mask |= reset->partition_mask;
+	con->reset_flags |= reset->flags;
 	return amdgpu_ras_reset_gpu(adev);
 }
 
-- 
2.43.0

