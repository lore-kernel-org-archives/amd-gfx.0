Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6267606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eh24B1f0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42E0A112D12;
	Thu, 17 Dec 2026 06:34:44 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013043.outbound.protection.outlook.com
 [40.93.201.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F02A9112A3A
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VaejlxiIiWU4Wvlx2F6rz9e72uj31XeiiGaq8JGSnMezZ7X+y4uiMjWonepeGXyhBrbIygz9Av1cp7hIZ1aJnd1sLM7qLWbCfDwExeLJAPxeyGc5CsPXvrrYSW5bY4GRiF9CQbI/JEpfTfXsOIbM6I9C0f7AI2DLcxBUPlvWXZMiZ8rUuLIC8fgx7AzuBWIfWCLUB1MZ8/0G+jc51EwbGeQRr0Npb/ZbbE/8FBDDVFtB4U+tJ9SfzVBV1UCepb2eD/O4D0N+WhzjNe9Ok7gVs1xUrhbgE2gj9XjZsnFKeleB1a6lhKH8n6z/X+uRkSLiHizUm0GM2knV6pbXSfzofA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kybg+wku9RflkNVdKRxYJ1qxijQ5GAc1yp0jNDUPtFc=;
 b=M4as6vMaOh2GnfSDCFXrQkT8NhSVgeKwiLIdaput6ptC2sg3HOQlxh1KZshh52xw0w1UGzLiHj3YwOM/tCbcGTmw/MY002dT5UQLJExBE+QeB7yY6FwPqOzaP6e/oCxVhTnyzcGw+LGN6qNVxpK4NXoJqj0teb/vqj1KXYT9rNcFcfdRYaarPB3n8T+Lla/FhCF/BLeHt1fdE322/KTgx2suAbaeU9rO9ABWosTQCQWTIb81T6RyaN6wOIvbcujQ3AvFFr+R0Wdh9NMYzo26EAKNvOh/hsQ/jwzhY6HXHHyEGlKV65MGLl6rGyIzHEJnhm+QAYVOPMe2fSlgAUrRjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kybg+wku9RflkNVdKRxYJ1qxijQ5GAc1yp0jNDUPtFc=;
 b=eh24B1f0tGJqGM4SRcktVNm/pZVWx3J0ydBExTYxLRL2a/T/PlIwAMQTTsQovcDWPCnUs1gvyj2PwITf+P7LncTYgDfOPzMZd+JgOPmbrRz/n95xAoXm4aBxU7yd62Qf//raTQS72zUPVYM2CmUY94wHpmN8tUDUVxsnq/zIAvw=
Received: from CH0PR03CA0092.namprd03.prod.outlook.com (2603:10b6:610:cd::7)
 by IA1PR12MB6650.namprd12.prod.outlook.com (2603:10b6:208:3a1::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 06:34:32 +0000
Received: from DS2PEPF00006E25.namprd05.prod.outlook.com
 (2603:10b6:610:cd:cafe::6f) by CH0PR03CA0092.outlook.office365.com
 (2603:10b6:610:cd::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:32 +0000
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
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:32 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:28 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:27 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 10/14] drm/amdgpu/gfx12: include SOFT_RESET_GFX in the gfx
 engine soft reset
Date: Thu, 17 Dec 2026 14:33:00 +0800
Message-ID: <20261217063402.2388301-10-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E25:EE_|IA1PR12MB6650:EE_
X-MS-Office365-Filtering-Correlation-Id: ac568ae0-ee99-4c56-5c19-08df5c07cf47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|56012099006|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: EIk2BKtbtrxXJQWjJX0n68GWrEtBBNvwKbPpb6A4LTSBWEBfnIMHLGIzLHOEgIKZns894uAEJDEyYJVH4CiteWYQqJt7UIfwoS5ffEASLM1p4QU4uBvxjNjc7nShLYPQy7Lqw5lMl4coCnBTkZwLK5Zl9YgQ5gkOrscbvjIc+sSkkpKCBbCtJzPo6ZfQlv3OUCrqDz6HK2JkXh/joSSgb8F1S4Hj+a7aKNB/0twsQs20VVjWzr0CpMnpidvelArR6JxrRJLf5gd8eTcxI3/M/WBjWOaQ8+NYCL7SZ9aZXJsnkYPOKag2sqloZhyq2Lpwz/33Hk6F2FrfCB+otpHFeWqe9AFb5DwfxujBiub5JM5atMUXm3BsaPtpaLd4LtN1GYcmgFFznens8Ga8piU/huy+JLg+8VUB4T8mUTAbuf0Gmu5Mj1hUm4qtS3xeZG9x1gxxW3yuq6cNDOOmPLP34965E/y3kOuwyd3p2okha2gaqI1Pz0g+5C1QP77tTyjInKYRMxd1aXy1WJ0R8218iU/jUOOyucnXYnLKDgiWB+dvGMXPOK+0+YIRI0Cmb+qHQdH7J54yUriRsW/taf9xOcvXori8v9AGbv4wM7KpZHESKf78zLJBMLMmx16CVbRWi+SMFTQN0oZrhWhs3egsjBUJtTtCrVzPieqzOtNN972PnC/GQRIELy0HETp9/WrBRD/4ZeJIjP06CJiVbkRDbg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wUviebLXjTuBuU0spILaPlEOUN2uEzBIOtgPvO3ge74jDJK/9spnaLlBC3rMDsVQGjuvi7OvxNSMdlTq+/GLHCepfNj2/FljEgFrFVqG2Mb9dHRWPVodfRksglHVihSFHrpxeCi0CGqIeiwk91n0D71UVwursYTQxhrIwjdKVDH30BTxDzDEo3UydO5WXJmloV7NfxxdfafveFZcrxSHziJzfLulB23uXIjSi89p673s6eqnBs+jjJArlW7TbQOOdyvRgNLD3blqraYmhKpRTw/FVmj0wTuQJZEP0Bp+kl+/fzpPuBekw7F2y/cHUbBKfZGOVeJ10XiOS89z0h8H69PjtIsXrY9Gi4LdwF3bl3Dd0EyjVCyG9xdcdJgf67jNTDTMdWmOIdDCclFgktxZ8r855lp5g7OgqGn13brKuznR0DZydF+uY0QaDFoj6r97
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:32.1231 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac568ae0-ee99-4c56-5c19-08df5c07cf47
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E25.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6650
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

The gfx engine reset only pulses CPF/CPG, which leaves hangs of the
fixed-function pipeline to a full reset. Pulse SOFT_RESET_GFX too.

SOFT_RESET_GFX drops the memory requests in flight through the blocks it
resets, and their clients then wait for them forever: pulsed while RLC
writes its DRAM log, which it still does in safe mode, RLC stays MC_BUSY
and the next TLB invalidation of MES never completes; pulsed while MES
fetches instructions, which it still does with its queues suspended, its
next queue operation times out. Halt MES and RLC F32 across the reset and
wait for the GC memory interfaces to drain before the pulse. A halted MES
or F32 can stay busy, as long as it has no memory request in flight. If
the GC doesn't drain, skip the pulse and fail the reset, so a full reset
follows.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 100 +++++++++++++++++++++----
 1 file changed, 87 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 3fafb1ed8f7b..697b05ba4db8 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3888,16 +3888,78 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_ip_block *ip_block)
 				 CP_STAT__RCIU_BUSY_MASK | \
 				 CP_STAT__UTCL2IU_BUSY_MASK)
 
-/* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
+/*
+ * SOFT_RESET_GFX drops the memory requests in flight through the blocks it
+ * resets, and their clients then wait for them forever: MES still fetches
+ * instructions with its queues suspended, and RLC still writes its DRAM log
+ * in safe mode. The reset halts both, then waits for these busy bits of the
+ * GC memory interfaces to clear.
+ */
+#define GFX12_GC_MEM_BUSY	(GRBM_STATUS2__EA_BUSY_MASK | \
+				 GRBM_STATUS2__EA_LINK_BUSY_MASK | \
+				 GRBM_STATUS2__UTCL2_BUSY_MASK | \
+				 GRBM_STATUS2__UTCL2_RQ_PENDING_MASK | \
+				 GRBM_STATUS2__TCP_BUSY_MASK | \
+				 GRBM_STATUS2__CPC_BUSY_MASK | \
+				 GRBM_STATUS2__RLC_BUSY_MASK | \
+				 GRBM_STATUS2__RLC_RQ_PENDING_MASK | \
+				 GRBM_STATUS2__SDMA_BUSY_MASK | \
+				 GRBM_STATUS2__SDMA_SCH_RQ_PENDING_MASK | \
+				 GRBM_STATUS2__SDMA0_RQ_PENDING_MASK | \
+				 GRBM_STATUS2__SDMA1_RQ_PENDING_MASK)
+
+/* The RLC busy bits of its memory requests */
+#define GFX12_RLC_MEM_BUSY	(RLC_STAT__MC_BUSY_MASK | \
+				 RLC_STAT__RLC_SRM_BUSY_MASK | \
+				 RLC_STAT__RLC_SPM_BUSY_MASK)
+
+/* Wait for the requests in flight in the GC, with MES and RLC F32 halted. */
+static int gfx_v12_0_wait_gc_idle(struct amdgpu_device *adev)
+{
+	u32 busy, cpc, rlc;
+	int i;
+
+	for (i = 0; i < adev->usec_timeout; i++) {
+		busy = RREG32_SOC15(GC, 0, regGRBM_STATUS2) & GFX12_GC_MEM_BUSY;
+		cpc = RREG32_SOC15(GC, 0, regCP_CPC_STATUS);
+		rlc = RREG32_SOC15(GC, 0, regRLC_STAT);
+
+		/* The halted MES and F32 can stay busy, not their memory requests. */
+		if (!(cpc & GENMASK(21, 0) & ~CP_CPC_STATUS__MES_BUSY_MASK))
+			busy &= ~GRBM_STATUS2__CPC_BUSY_MASK;
+		if (!(rlc & GFX12_RLC_MEM_BUSY))
+			busy &= ~GRBM_STATUS2__RLC_BUSY_MASK;
+
+		if (!busy && !(RREG32_SOC15(GC, 0, regGCVM_L2_STATUS) &
+			       GCVM_L2_STATUS__L2_BUSY_MASK))
+			return 0;
+		udelay(1);
+	}
+
+	dev_err(adev->dev, "GC still busy, GRBM_STATUS2 0x%08x CPC 0x%08x RLC 0x%08x\n",
+		RREG32_SOC15(GC, 0, regGRBM_STATUS2), cpc, rlc);
+	return -ETIMEDOUT;
+}
+
+/*
+ * Reset CPF/CPG, PFP/ME, the gfx HQDs and the fixed-function pipeline,
+ * then boot PFP/ME again.
+ */
 static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
 {
-	u32 tmp, cntl, me_cntl;
-	int i;
+	u32 tmp, cntl, me_cntl, mes_cntl, rlc_cntl;
+	int i, r = 0;
 
 	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
 	/* MES fetches its queues through CPF: keep it out of the reset. */
 	amdgpu_mes_lock(&adev->mes);
 
+	/* SOFT_RESET_GFX needs the GC quiet: halt MES and RLC F32. */
+	mes_cntl = RREG32_SOC15(GC, 0, regCP_MES_CNTL);
+	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl | CP_MES_CNTL__MES_HALT_MASK);
+	rlc_cntl = RREG32_SOC15(GC, 0, regRLC_CNTL);
+	adev->gfx.rlc.funcs->stop(adev);
+
 	me_cntl = RREG32_SOC15(GC, 0, regCP_ME_CNTL);
 
 	tmp = REG_SET_FIELD(me_cntl, CP_ME_CNTL, ME_HALT, 1);
@@ -3921,16 +3983,21 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
 	tmp = REG_SET_FIELD(tmp, CP_SOFT_RESET_CNTL, GFX_HQD_REG_RESET, 1);
 	WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, tmp);
 
-	tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
-	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
-	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
-	WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
-	tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
-	udelay(50);
-	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 0);
-	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 0);
-	WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
-	tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+	r = gfx_v12_0_wait_gc_idle(adev);
+	if (!r) {
+		tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+		tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
+		tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
+		tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_GFX, 1);
+		WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
+		tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+		udelay(50);
+		tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 0);
+		tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 0);
+		tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_GFX, 0);
+		WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
+		tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+	}
 
 	WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, cntl);
 
@@ -3942,7 +4009,14 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
 	}
 	/* A VMID reset the hung PFP didn't handle survives the reset. */
 	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
+	WREG32_SOC15(GC, 0, regRLC_CNTL, rlc_cntl);
+	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl);
 	amdgpu_mes_unlock(&adev->mes);
+	if (r) {
+		/* PFP/ME stay halted: a full reset follows. */
+		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+		return r;
+	}
 
 	gfx_v12_0_set_pfp_ucode_start_addr(adev);
 	gfx_v12_0_set_me_ucode_start_addr(adev);
-- 
2.50.1

