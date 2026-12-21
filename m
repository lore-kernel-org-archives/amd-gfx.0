Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85740606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h0gv8B5P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FB9810E914;
	Mon, 21 Dec 2026 06:50:01 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010037.outbound.protection.outlook.com
 [40.93.198.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3FF910EA14
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lroBMcwrwFb+o5/GEV9h7qw/xqoeF1mOxPCRL7mwY82YY1J4SDpBBCbKkobF34JiW04+7dqfUOhyFXsXHPa7nX/SCD0nlR+I4YfKd2+cqCs7AloCgasC3e0K61K14R3CkeTBh6yEWa+t7D4mpCGfwSF+ceIOKxp53ZcUV6tVmY9Iv9X0Z4r6PypXqZWB9Owk4ANjNlVcbdqvCPgBWekTg3xQx+EcJ4r7JFATthUpPqN+mLAbdrSRLqqgnXHpdnoq1UEHPFeiGZ4O1f20Q6edSFKGjcQcXKSEnqr6MkPJSHKy1/ASxqJZnYcopQqtNjDZ5G6vEo9C41Y5NCYBkBKdng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/GdOBotRLlulNZZCdd/NL2SdXzfJ0vVRWAal/HYuUH0=;
 b=Oopvs/6eD0Myhayf2Jkpvl/N3Syhwb8X0MPnfEX+5IDK5J9L8B6ue+2MQYLorj0BQJ+vmhaHTorc0ZFzyNFW0xBEfd5KH/dV0gvYpVg3M5MLfxNcEhtJyfSSXLCobkBLxzsnGyTkFamevP57DCa5XNavlCM7vJQI6/dzFfzpg7OkP3SNutzMfvgOMqpSF0yDsI6GHNnrr/9pyAECJgL/EoX4KSFEdNpyhf4/Jba1YVB2TOqI8G/znsArdkC7qbm0R5YdWHiXz+DhfFVY5fW1JpAErMKZCRMpvKpGydbcRaforjqVQ8iKqexcVsm+1Bi+vKZTvFCoudOJtYLttBSqJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/GdOBotRLlulNZZCdd/NL2SdXzfJ0vVRWAal/HYuUH0=;
 b=h0gv8B5POxIgTZ57DJR+pGgiU5XHOUkh0n4f85SIv8IVkjtNKaFyQ1C15Nk58UPOjx3xVKcNBTtx+wc/Dx/vYkVn8/2ZUAjn2AoI+Uym3XiRx7YNkKVDfI3sIZvjaiu3EgWAtzJgoSK57rk3pHu9SfZGeHeDqiHxW6eRrjWTomE=
Received: from DS7PR05CA0095.namprd05.prod.outlook.com (2603:10b6:8:56::29) by
 PH7PR12MB7379.namprd12.prod.outlook.com (2603:10b6:510:20e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:49 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:8:56:cafe::65) by DS7PR05CA0095.outlook.office365.com
 (2603:10b6:8:56::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 06:49:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:49 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:46 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 29/30] drm/amd/ras: publish gpu reset flags and partition mask
 atomically
Date: Mon, 21 Dec 2026 14:48:01 +0800
Message-ID: <20261221064803.1501415-29-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|PH7PR12MB7379:EE_
X-MS-Office365-Filtering-Correlation-Id: 912e4e93-0ac2-41b8-8dc8-08df5f2e9b7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009221227099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: sEyvB7RmDbb0+23YrjS5lHTv8zBOkImB/OHPF7GuzA7IRVj1F7vip5/O8+ETBHB5m6XHx072OSnp0Xkgm90OqqdqjhUQA3ZPgA5IKi+SrdBHzQoXk++xe3vBPjVOC2MI8K8zEPonE82wplMAmN8bI+gt68UmcoQSA2ETL7Tq87ClqL7b3TASlSOtUKLrCyNXSg6MLdxPJvobwkLt7aTQCbP6G8jh0SHlSiGYvzCcXxhB1Lp7wKSa9ElZZtbNRQrRr7FcRokv6De33l8oW99K8n/ndEsxQ1qlZCpGvCvEwU0A5aXmNcbTwH3IVDGdLsBiL6wUsJz8CBuMq1ZZv3EdZEqUlFUCTTUXdjsiNWYP7VtuG28+UdV/jPs5243hu6RUnRrRODBzlYCL8bDct5Xt8gaj2W/ROJ2uMlQrrHf5rPxSueLjAUvdaOaM9FtJJrnn5hyG0gDXx70ODt7U8JHx4hIEtESMU1WakFRwH0ceZpxGCyWe+1X1rSXae4bOQO1aLWoVTEnaFBRDpzOBYSx8n+HDwwX/Ir67JpwKCZl2TOz+WBIUVCTUcLFiZEXDa24eQn4oFgE5CPdCakB+RrYaVxsaF6Ubtby8o/VHcRZdbICvV5yvbP2I6/zbDopGGTUoexlDZW4SCiqdvRvIkJF+BywKAAFtQgHBU2PVryxorrTDY0w9JCStbGw4YJfMuqAYP+bv2m3Vtg3lkicKpPkRSA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vUMqVwiWw4wyLN9q4XURVH7TsBsPdxMkKchOnlqd8YPMrw2s6ImbhASXYG96Rk18Pum0712ZBg+wlbrkZdlnJeAEzFziK5pbXAA1oZaDTPMcHpBFOv7WUtkAwSTO+NzBZb9Q0orgzhhkK33jnAm+Pa3RflgPYi9L4P13cjpf1FwG6htUu6Wb7Eb2tAUqjE/bikd65iwQ+9k2GDYMg7MNvH3buBkr6ARxh7NA+TnU4rlHoYjwn1lWQSQ/8iw5XrSLvzjeR7u0x4vFSdqbtA7GD3JJznXTavGVp9sAAy+WRkbG2WMQyyusTjOHyDes1+6SGUaaexmQdw/+dH3Gt1rs8Ekar5RmcvNge7xhd7hANbBZuVvFploMed4sSM+iY+oOtQxLy/f0jROHfg2iJW1pP5oQAH1RbYLBQcM4jcPcgeHVgEeEdM6C6LPHSNpSmZ9g
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:49.0663 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 912e4e93-0ac2-41b8-8dc8-08df5f2e9b7b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7379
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

The reset flags and the partition mask were kept as two separate
bit-fields in struct amdgpu_ras and updated with two non-atomic
read-modify-write operations. The recovery worker consumes them with
xchg(), so it could pick up the partition mask without the matching
reset flag, or the other way around. The partition mask was also read
before the xchg() and never cleared, so a stale mask could be reused
by a later MODE3 reset.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <Tao.Zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c       | 30 +++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h       | 13 ++++----
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  | 13 ++++++--
 3 files changed, 34 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index 1a1bdfcad33d..e0d5b16117e4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -2742,26 +2742,28 @@ static enum ras_event_type amdgpu_ras_get_fatal_error_event(struct amdgpu_device
 }
 
 /* Debug only: force the reset level from the reset_method module parameter. */
-static void amdgpu_ras_debug_override_reset_flags(struct amdgpu_device *adev)
+static void amdgpu_ras_debug_override_reset_flags(struct amdgpu_device *adev,
+				uint32_t *gpu_reset_flags)
 {
-	struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
+	struct amdgpu_ras_reset_flags *reset_flags =
+		(struct amdgpu_ras_reset_flags *)gpu_reset_flags;
 
 	switch (amdgpu_reset_method) {
 	case 2:
-		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE1_RESET;
+		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE1_RESET;
 		break;
 	case 3:
-		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
+		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
 		break;
 	default:
 		break;
 	}
 
 	if (adev->debug_ras_disable_eeprom)
-		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
+		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
 
 	if (adev->debug_ras_partition_reset)
-		con->reset_flags = AMDGPU_RAS_GPU_RESET_MODE3_RESET;
+		reset_flags->flags = AMDGPU_RAS_GPU_RESET_MODE3_RESET;
 }
 
 static void amdgpu_ras_do_recovery(struct work_struct *work)
@@ -2843,19 +2845,19 @@ static void amdgpu_ras_do_recovery(struct work_struct *work)
 		} else {
 			clear_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
 
-			amdgpu_ras_debug_override_reset_flags(adev);
-
-			if (ras->reset_flags)
-				pmask =	ras->partition_mask;
-
 			/* Consume pending requests; ones queued during reset
 			 * are kept for the next recovery
 			 */
 			gpu_reset_flags = xchg(&ras->gpu_reset_flags, 0);
 
+			amdgpu_ras_debug_override_reset_flags(adev, &gpu_reset_flags);
+
 			if (gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE3_RESET) {
-				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE3_RESET;
+				struct amdgpu_ras_reset_flags *rflags =
+					(struct amdgpu_ras_reset_flags *)&gpu_reset_flags;
 
+				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE3_RESET;
+				pmask = rflags->partition_mask;
 				bitmap_from_arr32(xcp_mask, &pmask, MAX_XCP);
 				if (adev->reset_cntl && !bitmap_empty(xcp_mask, MAX_XCP))
 					reset_context.method = AMD_RESET_METHOD_MODE3;
@@ -4152,8 +4154,10 @@ void amdgpu_ras_clear_err_state(struct amdgpu_device *adev)
 	struct amdgpu_ras *ras;
 
 	ras = amdgpu_ras_get_context(adev);
-	if (ras)
+	if (ras) {
 		ras->ras_err_state = 0;
+		xchg(&ras->gpu_reset_flags, 0);
+	}
 }
 
 void amdgpu_ras_set_err_poison(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
index f46059465eec..a803625874fe 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
@@ -504,6 +504,11 @@ struct ras_critical_region {
 	uint64_t size;
 };
 
+struct amdgpu_ras_reset_flags {
+	uint32_t flags          : 16;
+	uint32_t partition_mask : 16;
+};
+
 struct amdgpu_ras {
 	void *ras_mgr;
 	/* ras infrastructure */
@@ -559,13 +564,7 @@ struct amdgpu_ras {
 	bool is_rma;
 
 	/* Record special requirements of gpu reset caller */
-	union {
-		struct {
-			uint32_t reset_flags    : 16;
-			uint32_t partition_mask : 16;
-		};
-		uint32_t  gpu_reset_flags;
-	};
+	uint32_t  gpu_reset_flags;
 
 	struct mutex page_retirement_lock;
 	struct mutex page_rsv_lock;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index b7713cc8ae3f..4e78054f5d9a 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -710,12 +710,21 @@ int amdgpu_ras_mgr_update_ras_ecc(struct amdgpu_device *adev)
 int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, struct ras_reset_info *reset)
 {
 	struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
+	uint32_t reset_flags = 0, old;
+	struct amdgpu_ras_reset_flags *rflags =
+		(struct amdgpu_ras_reset_flags *)&reset_flags;
 
 	if (!amdgpu_ras_mgr_is_ready(adev))
 		return -EPERM;
 
-	con->partition_mask |= reset->partition_mask;
-	con->reset_flags |= reset->flags;
+	rflags->flags = reset->flags;
+	rflags->partition_mask = reset->partition_mask;
+
+	/* Publish mask and flags in one step so the recovery xchg never sees half. */
+	old = READ_ONCE(con->gpu_reset_flags);
+	while (!try_cmpxchg(&con->gpu_reset_flags, &old, old | reset_flags))
+		;
+
 	return amdgpu_ras_reset_gpu(adev);
 }
 
-- 
2.43.0

