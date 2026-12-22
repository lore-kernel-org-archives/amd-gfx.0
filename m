Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F548606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=23BwAxn1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A037710EA80;
	Tue, 22 Dec 2026 09:07:14 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011027.outbound.protection.outlook.com [52.101.62.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4B7610EA80
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:07:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LyaOGBa3dIjHL3JxO8v1yVH4yI6ZoaGYlsCMxs7DPKStYc6CxbkgyfiXMU4htUavsR/sppQWWqGkNhOQZ6f13gym6gj346H+xQysxwvhoh1EuODe5kKb/J9LzBU0+NEnjWsa2xAgypl0970BYeflCrE3/1Ja2YTtOztEITOw7kJlzjRuQK6dRsMScanbXzVzWxU5Rb+08S+6oKN/65XRTmzZfCEziAy/Ut2W2qaPVqMKX2vVQ5YRU+XdP1faGRUDUe8J1hqq0lt6/8CRO9GSiMODNEiJlmo7A1vyUtQ2PRQVRZbd+325tHXo4VAMfqUs3HHN/rgB9soOOXlHSIyE/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D0zuAYlsoHHDpSg/DY7KZG4qHXrdZFHlysnFdxTwmO4=;
 b=xMObL08p7KllV+/lSCJVDa404DCyKnCfVbu8YQGZhS7eBz8crVDIKUYzFICIFo1h9Dhp10G5uy39fHBFGgI7JQ6QhSAXbK/LGn2gYMaZ1pt8McduqsUvb+COKBsGqj2ftdUB2CeLfxq25N/w9fyxGvzUNFcN+Yk7MyT+4cJq463+xi+6PMOsTYOlCdNGNlmv+JGaE8nTDPIuv6hR9ZpyJsFIQWfyUpUgqj9kKokR/PKbOLo8cmyLh6y+LgLv3v8wq5oDA0LEUgPLRByRtCBVJAGc9HNlIbaw9621XDBfoy+U4+LGdsv+a8hRPprj4wZjb8B2Vw7XGLrAnyWJ3Du6Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D0zuAYlsoHHDpSg/DY7KZG4qHXrdZFHlysnFdxTwmO4=;
 b=23BwAxn17QT9vBkq84aDuO0TJQ+Z7VLJlDhNlRgcyi5W8UEgEzXZI7qOdN4GODCv3T/MPsMfZMwXaQ7juvOj3lMl1x/xFqh06WKnlBElZVWt6acnpv89+lTOHs135zgNq+xdKoEK8Qng+GjRgJidzqmnNhLpc4izrRk6zFYM5RQ=
Received: from MN2PR22CA0001.namprd22.prod.outlook.com (2603:10b6:208:238::6)
 by CY5PR12MB6527.namprd12.prod.outlook.com (2603:10b6:930:30::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 22 Dec
 2026 09:06:53 +0000
Received: from BN3PEPF00022BC1.namprd04.prod.outlook.com
 (2603:10b6:208:238:cafe::28) by MN2PR22CA0001.outlook.office365.com
 (2603:10b6:208:238::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:06:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BC1.mail.protection.outlook.com (10.167.248.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:06:52 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:50 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 01:06:50 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:48 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 08/11] drm/amdgpu/gfx12: include SOFT_RESET_GFX in the gfx
 engine soft reset
Date: Tue, 22 Dec 2026 17:05:36 +0800
Message-ID: <20261222090629.653594-8-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC1:EE_|CY5PR12MB6527:EE_
X-MS-Office365-Filtering-Correlation-Id: b44143c9-45d2-4d8a-6482-08df600aeb70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|56012099006|11063799006|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 327eX4MHS4PgmONzn9XDXJHAZqUauSN36gwTYgkEwLCObn011hIO8plrGdUkykjxqsfjP0RdpDo+dxuroP0Auho0fhmV3J5ETVczYRZrEGB+I4uQW5ghrxIcWpqyJHINkOI1aABiJuL6MxCLVIr9BPOUhtNVty7IQy2BsmQiU5Po4bys46uvAaG+Bo7n5mpeawfk7hITyymo6d1JttiZ3MDkkvprj2ufKUOhx9yAgkCSzpvqCkqjXgJIZybszbCd4lNcXeVfsbbnY7plANTf6brYsHGik7pAF9ECByo1P16X9SW8HU0/sN7zxMj6zdneBY8dsNbfaQrd87fm6ViQ41lTWB4LuybCfoEqA6vJ3fiwI2Xn+TcuWfEdkz6oRxJDSQHXVnmRTQPBG/LRxUVMCWoX5uEIuJu4hs7uArDVMkcoDNWVsgmrNn2EFs83yDbM0qv5lGr4dN+r20Z4lETEtL4vdQ6kAgKKVy4C6fAFnImlkoua3R1fw9dIjHvAHmaT6lO/92AfWFVYKz/d8X1OpfbmEIYh4UvQoLElB7aaEi+fmx50NDA9XMno5wDh7nyLyzBXqRCgS27J569h+/tVtJRzThMGmVqWAYBth7Q/8Le7mXPBICbdCZpyJy8jTIs+6pyoRcxnDLofLUBCewRkWVXYoVh3PTC9yAegWHUOJJv6AY8Bd9qEcqVc10M+QkP+FI6ZkriVGK5K14MM86Y7xg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(56012099006)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /yDN6kUVj7twsFQkoxv6Hl9X6ce/U0EkzQ3h073IglTL6sCRSWjT3rEKdkQvVkzKc5bH+exbHhpHh0vamImW5jp/qJrj//2uW3yD/TMA8TuhGv8lA8jQMG/p8HFwdG62W8cHE2H8mH40Qnb572trT+AcsZvyAxcxIlLhlK0LTYxCyQeCOfJvEod6FoR2HC8QA1cUWUebuSzkbUS5e5cLs1loG0xRJm1xJj4oN3rHM6IkBFdNNIccLvyODAuPLcpFO6A/IEI9sm8X3MhfNqMxTZRgJPWjs887gOUezMFtD4P7AvXviVmS2Tq38VTrQes0k/OYGcw/EQpnJrrnyllScv30J6MXSvcHyWUPTUbQrGxZ9ilqiSMuov2u5iKd0ZJQ8Pcg/ynJVEjgOKrN1yKkhevtevXS5fmbEgmoGtpGOMJMqv5nFalt6NBWVUEHIfH1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:52.5449 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b44143c9-45d2-4d8a-6482-08df600aeb70
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6527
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pulse SOFT_RESET_GFX to recover SPI hangs that CPF/CPG reset alone
cannot clear.

Halt MES and RLC F32 and wait for in-flight GC memory requests to
complete before the pulse. If the wait times out, skip the pulse,
restore the original PFP/ME halt state and return the error.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 102 +++++++++++++++++++++----
 1 file changed, 88 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 67e6bcb2c7a6..d6b39d3085ff 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3888,16 +3888,77 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_ip_block *ip_block)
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
+	u32 tmp, cntl, me_cntl, mes_cntl, rlc_cntl;
 	int i, r = 0;
 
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
@@ -3913,7 +3974,8 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
 	}
 	if (i >= adev->usec_timeout) {
 		r = -ETIMEDOUT;
-		goto unlock_mes;
+		WREG32_SOC15(GC, 0, regCP_ME_CNTL, me_cntl);
+		goto restore_rlc_mes;
 	}
 
 	/* The CP must not be doing a VMID reset while it is being reset. */
@@ -3925,18 +3987,28 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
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
+	if (r) {
+		/* No reset pulse was issued. Restore the original halt state. */
+		WREG32_SOC15(GC, 0, regCP_ME_CNTL, me_cntl);
+		goto restore_rlc_mes;
+	}
 
 	/* The halted PFP stays busy: only wait for the memory requests. */
 	for (i = 0; i < adev->usec_timeout; i++) {
@@ -3949,7 +4021,9 @@ static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
 
 	/* A VMID reset the hung PFP didn't handle survives the reset. */
 	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
-unlock_mes:
+restore_rlc_mes:
+	WREG32_SOC15(GC, 0, regRLC_CNTL, rlc_cntl);
+	WREG32_SOC15(GC, 0, regCP_MES_CNTL, mes_cntl);
 	amdgpu_mes_unlock(&adev->mes);
 	if (r) {
 		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
-- 
2.50.1

