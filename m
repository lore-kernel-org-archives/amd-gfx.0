Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B58A606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VQi8WNEZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3C151124FF;
	Wed, 16 Dec 2026 08:14:48 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011040.outbound.protection.outlook.com
 [40.93.194.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABCDF1124FF
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FxTlWcXCpfzeYeryaF5pn8RUxaFV+cJWSxQQ0aK4DWjCcGlJIXZNcMLLJqIv1Ae7DHgCtZWRx4fUCuQswGEwb2YC3RVBfITuzRwxnGG29exJElBbK1e6lyUNi1Xg5OROufBcLIzvlwtu69W8B91MEBjNkbVrgKcXa1950DNDBNn4vnNcxcOuNP+kPeeFZkd8MjY22sEVkOkP+cOPzxj1yyVBvHywwWoZYKq2MGqQz2LBEOjMlGJeCavuqELW8dTlOB4UWWAxE6OD1+LGNE+lAt09YRagZuRXAm4JV9eHgH40cOVzh63oXgtWNvAg+vt4+Oy+pt57YZagzi8xkRwNDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7I1QWU46lX0vrsQxXocdiZBn9feYPDUs+j96vKBZr1o=;
 b=cVR1W6HbxfwSA0f591ordaicJwhb5NSVaH7duYKaeH2HZJeY4bFd39yxBRIgDe3MyXs4uxCye8HmFGnGYTrEdX8JdIPALuPziRYgQ8waLlCQD2Q+U40xafNX8gP8/rwH3aqOxPzsAngXAu7kwDDP0vdKkAWCzbatIfkGUm7sLdv97zxPlBaWiMSgB6Cwqt0mwAObr1HuxMRdk74mb5eHqD8N7NrLLwlWvkTVw77/vPm6gsfKiM8a7bRcCvN1YeaPZvyj9OVWT4RLDyk2i8gwXP/J0Z7KuI5/WuxI6rPbSL3UuqnwJIADD6GzO9/wttGtJQSKsHSRs0QCO4fyUpS4fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7I1QWU46lX0vrsQxXocdiZBn9feYPDUs+j96vKBZr1o=;
 b=VQi8WNEZ0t/DRaYVnlm+g+tZBmLmGz1B3j3rq/SDTHWi4MboUJOR9Nx3lgJtstwwWy8XrK05QerpP6plZFQX9BeKEGXrU0W3abVFM+WiVq7cgK9G95hlsyagDqlzlc30RGhFmq0ap4h4LSluqS6y3ldnW2mjd5GByon/uPTn5T0=
Received: from CH5PR05CA0017.namprd05.prod.outlook.com (2603:10b6:610:1f0::7)
 by PH7PR12MB9068.namprd12.prod.outlook.com (2603:10b6:510:1f4::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 08:14:38 +0000
Received: from DSM2EPF0000000F.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::37) by CH5PR05CA0017.outlook.office365.com
 (2603:10b6:610:1f0::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 08:14:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000F.mail.protection.outlook.com (10.167.23.9) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:36 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:34 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 12/14] drm/amdgpu/gfx11: include SOFT_RESET_GFX in the gfx
 engine soft reset
Date: Wed, 16 Dec 2026 16:13:24 +0800
Message-ID: <20261216081405.1981029-12-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000F:EE_|PH7PR12MB9068:EE_
X-MS-Office365-Filtering-Correlation-Id: ed603dc7-a5f4-4443-922c-08df5b4ca061
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|261022105027099003|10067099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: SX+dzL9KXk+pja0hPjgloKOWZ7bIL4MSiUsjvT13MmQOY/1qymBNIxHKoQnWsbiJlETEjI2vHhZ0WL0rxOSX/zNaOmtxZwVQFAB4nbOkgW60SPC6ai2NIahhAuJB9oQBtw6v60Q3tkUNFN2y7L8CiUtC2KrrKW6OSGoT8Z7aLTstDorij4Owdy9GPLnG6Yh3FjnfK7/aT6WE06JkAal25Z08oZmqaD7gA6h86uE+Bb4SCjo8JXyaVZkVsirZgc5Dte01QoWD2SQ6wlA/u4nVxuRGIlZCt42AuZ+EcRf0w9zP0zWlCokMpYUyC8z9JfYn7QlTv5eTukHczM7VO5t1j+Njhsjmn9Q0sS0mF8cnRenbgtDNK98a6Siv95Uhpbw5TQl5Fd+IBv31hJMg6oWpgpy82UZg/Is4w7i4SDyiaUs7Fs9ZIt5Tbj791tZ3dmCH6OQazbWsqdspY3A2JMJ4e74S8pAVtg76EMDWk7mmKiLGV4DTJed5yZQAmEFS9yKDjT3XW0FSlJZazo2pFsKjN32OYbp6BuKxRAELzYC+IdPAEELKCjPcTQZKid89N5WvI35cAxmgYhnAs45fCtNHnbXZsOZjIEZryGAOClhG9DRD13x9NrMab+mqqYbyF2Cl2ShMHPIp7xYRmyGNIaOjsYbHM7cy6pPGLNib9r3ERRt/xM4slITyCPIdAXijvmpp4rdpmNViDo+YZvhrv3fIIA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MxjTndVZTYkQ9IgyOTL/hEYVB1ijb1K6fSMtktlWwfU30GHKMbRuBQ1YIgrNOPEocUYgjwj/RxP7zn+aMJWhl+9nlchjzseCfRInC+2F1lKK5KmnTSc8uls0AepNLl5SQF/wqS1tKwM1DX057DZSke7eUUoNcjabnBOQwgaG9nM1r3UWuYYNxtSmpVTQEVYJgOSvC7tMeeWhYs/mcdrlTULholyDm6cVaql75NUb+z74L6kPcbqBHXHqiDxK6rorzzdojTKU26vEAWVlkonFNWI5CAWoN52VxVqnV1PuUmANAe1Z0rGNhBM7SPamyJO2NBq6hJWE3M5q+tuAdRJ1fyWLUxUPPS2+5n6BA/bCx7wPE5dcOMYVMuF7mDwG2gy20bTU7WzFdK10OpJEpzM2pSCr9gEq5vEtjYyOt8NbDojnPEiVi/gvKEkzLNZCDkn7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:37.5492 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed603dc7-a5f4-4443-922c-08df5b4ca061
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9068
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

As on gfx12, pulse SOFT_RESET_GFX with CPF/CPG in the gfx engine reset,
with MES and RLC F32 halted and the GC drained, so that it recovers hangs
of the fixed-function pipeline too.

v6: Store the GCVM_L2_STATUS register offset in each GFX11 GFXHUB
    init and poll L2_BUSY at that offset before the reset pulse.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h     |  1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c      | 96 ++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c |  1 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c    |  1 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c  |  1 +
 5 files changed, 88 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h
index 8f0672ed5b67..45cf21d07a82 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h
@@ -126,6 +126,7 @@ struct amdgpu_vmhub {
 	uint32_t	vm_inv_eng0_req;
 	uint32_t	vm_inv_eng0_ack;
 	uint32_t	vm_context0_cntl;
+	uint32_t	vm_l2_status;
 	uint32_t	vm_l2_pro_fault_status;
 	uint32_t	vm_l2_pro_fault_status_hi;
 	uint32_t	vm_l2_pro_fault_cntl;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 55ebe3823b5c..c2ab109fda02 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -6824,15 +6824,75 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu_ring *ring)
 				 CP_STAT__UTCL2IU_BUSY_MASK)
 
 /* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
+/*
+ * SOFT_RESET_GFX drops the memory requests in flight through the blocks it
+ * resets, and their clients then wait for them forever: MES still fetches
+ * instructions with its queues suspended, and RLC still writes its DRAM log
+ * in safe mode. The reset halts both, then waits for these busy bits of the
+ * GC memory interfaces to clear.
+ */
+#define GFX11_GC_MEM_BUSY	(GRBM_STATUS2__EA_BUSY_MASK | \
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
+#define GFX11_RLC_MEM_BUSY	(RLC_STAT__MC_BUSY_MASK | \
+				 RLC_STAT__RLC_SRM_BUSY_MASK | \
+				 RLC_STAT__RLC_SPM_BUSY_MASK)
+
+/* Wait for the requests in flight in the GC, with MES and RLC F32 halted. */
+static int gfx_v11_0_wait_gc_idle(struct amdgpu_device *adev)
+{
+	const struct amdgpu_vmhub *hub = &adev->vmhub[AMDGPU_GFXHUB(0)];
+	u32 busy, cpc, rlc;
+	int i;
+
+	for (i = 0; i < adev->usec_timeout; i++) {
+		busy = RREG32_SOC15(GC, 0, regGRBM_STATUS2) & GFX11_GC_MEM_BUSY;
+		cpc = RREG32_SOC15(GC, 0, regCP_CPC_STATUS);
+		rlc = RREG32_SOC15(GC, 0, regRLC_STAT);
+
+		/* The halted MES and F32 can stay busy, not their memory requests. */
+		if (!(cpc & GENMASK(21, 0) & ~CP_CPC_STATUS__MES_BUSY_MASK))
+			busy &= ~GRBM_STATUS2__CPC_BUSY_MASK;
+		if (!(rlc & GFX11_RLC_MEM_BUSY))
+			busy &= ~GRBM_STATUS2__RLC_BUSY_MASK;
+
+		if (!busy && !(RREG32_SOC15_IP(GC, hub->vm_l2_status) &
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
 static int gfx_v11_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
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
@@ -6856,16 +6916,21 @@ static int gfx_v11_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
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
+	r = gfx_v11_0_wait_gc_idle(adev);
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
 
@@ -6877,7 +6942,14 @@ static int gfx_v11_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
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
 
 	tmp = RREG32_SOC15(GC, 0, regCP_ME_CNTL);
 	tmp = REG_SET_FIELD(tmp, CP_ME_CNTL, CE_HALT,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c b/drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c
index 5b9efd09493a..c3625fa334ad 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c
@@ -534,6 +534,7 @@ static void gfxhub_v11_5_0_init(struct amdgpu_device *adev)
 		SOC15_REG_OFFSET(GC, 0, regGCVM_INVALIDATE_ENG0_ACK);
 	hub->vm_context0_cntl =
 		SOC15_REG_OFFSET(GC, 0, regGCVM_CONTEXT0_CNTL);
+	hub->vm_l2_status = SOC15_REG_OFFSET(GC, 0, regGCVM_L2_STATUS);
 	hub->vm_l2_pro_fault_status =
 		SOC15_REG_OFFSET(GC, 0, regGCVM_L2_PROTECTION_FAULT_STATUS);
 	hub->vm_l2_pro_fault_cntl =
diff --git a/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c b/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c
index fd7a0f1f369b..d7152a613ec9 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c
@@ -536,6 +536,7 @@ static void gfxhub_v3_0_init(struct amdgpu_device *adev)
 		SOC15_REG_OFFSET(GC, 0, regGCVM_INVALIDATE_ENG0_ACK);
 	hub->vm_context0_cntl =
 		SOC15_REG_OFFSET(GC, 0, regGCVM_CONTEXT0_CNTL);
+	hub->vm_l2_status = SOC15_REG_OFFSET(GC, 0, regGCVM_L2_STATUS);
 	hub->vm_l2_pro_fault_status =
 		SOC15_REG_OFFSET(GC, 0, regGCVM_L2_PROTECTION_FAULT_STATUS);
 	hub->vm_l2_pro_fault_cntl =
diff --git a/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c b/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c
index 6c4b110f8048..b2cdf4512238 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c
@@ -524,6 +524,7 @@ static void gfxhub_v3_0_3_init(struct amdgpu_device *adev)
 		SOC15_REG_OFFSET(GC, 0, regGCVM_INVALIDATE_ENG0_ACK);
 	hub->vm_context0_cntl =
 		SOC15_REG_OFFSET(GC, 0, regGCVM_CONTEXT0_CNTL);
+	hub->vm_l2_status = SOC15_REG_OFFSET(GC, 0, regGCVM_L2_STATUS);
 	hub->vm_l2_pro_fault_status =
 		SOC15_REG_OFFSET(GC, 0, regGCVM_L2_PROTECTION_FAULT_STATUS);
 	hub->vm_l2_pro_fault_cntl =
-- 
2.50.1

