Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9158E606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KxOIUnKe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22A81112507;
	Wed, 16 Dec 2026 08:14:49 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013058.outbound.protection.outlook.com
 [40.93.196.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97F9D112501
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kinVYsUeqrcS5R6ida0tDevNRHRGbmYjEckfsrQ7LGxKX8dumLQ8G8VrRgEe2gi42rWNxSt99oirR0N/dsec4iXxAzEcc7s+GPOuooxju0Q4Oxqn2fr0KHYRf+2lrdeTtHABtUWfZOUzXElDtA6pisc/dmlkI4Bsf002ESWi2CqzEtf9x77i0LvCjMWkVs0F1UWLUFRVfn/1FAGDiJZ1+ZTvnmZYtFPjU+e16z9itmHO3KEzX7DU+u7fxtELvWsVxgbGcy2BL41eEIZFLOkW9ttYnfOeH8NzkaxQmbSUMxthyjKPpnY1qnokVIwkFWiJmXwGDHjMmj1Z63Nny7MVtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1lXW/E80RcmktaRnRdQLEiniruQZXCUjhWqO7Nz1W08=;
 b=RjCi5KH8L0r1SjbDmyCEmhZioGYCkWceXJ5QCGounNcyHCOk8c4SeZ0Etcf25AM1gEnzpgAVMwX0rb9lmdQYRCbX5egxUiV+XhMcgfTcv+izJZvGeJyEn6v3pgrDMGuxZ51eJJYgQybCji+XCv4JUdwSB8aP5QA31wKOPQQDO5Jys/IOep0OEq0O9MNte3IfOdjqA5WjIu2J3M3sg46V+5EnI4fyAvwGhD7tqAGaINeYAEOKs75Cf0QUYgwP0uESc/y+2ENCDQA8ve0nxmYaBZf+X4trfqaJNfMRI2ldjfNcYU0GTCDQ5stN9rYvr+wziz2RUHDZ612tf8HbjQIKsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1lXW/E80RcmktaRnRdQLEiniruQZXCUjhWqO7Nz1W08=;
 b=KxOIUnKefz/opjDfx+8KY6Z8ZAxROxmAJ30odb+uqfRAtaWcWn00ipZ+NCIHzUAxtlwU7Xrti+LRbMbI1jClj0tcK5+yO5WKnFcez8YJaH/5b7fddwdLEB4u0WUVk9t3qTRkZeexSrheDIX5vWbi79zjFuBBNSilj30Wnvp9/jk=
Received: from BN0PR04CA0136.namprd04.prod.outlook.com (2603:10b6:408:ed::21)
 by SJ0PR12MB8166.namprd12.prod.outlook.com (2603:10b6:a03:4e2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 08:14:34 +0000
Received: from BN3PEPF00022BCA.namprd03.prod.outlook.com
 (2603:10b6:408:ed:cafe::78) by BN0PR04CA0136.outlook.office365.com
 (2603:10b6:408:ed::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BCA.mail.protection.outlook.com (10.167.248.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:33 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:29 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:28 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 09/14] drm/amdgpu/gfx12: add a gfx engine soft reset
Date: Wed, 16 Dec 2026 16:13:21 +0800
Message-ID: <20261216081405.1981029-9-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCA:EE_|SJ0PR12MB8166:EE_
X-MS-Office365-Filtering-Correlation-Id: d8007ea1-e13d-4ac4-01aa-08df5b4c9ddc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: CfWniPFAMHSHutGb0ELI79ATmHoYpEzNIO8h33i4UKa08MV/BWNBQhsppRMZxaWqKYPOs5n0D+7VvCG++cGPO98Nb09TYodceLiQYCcTMAv/nnTvKHZADgiLkK8swBhLwD60nx2ug+CrNAUfaNDyNjOGijaF25TuqClJrb9DiBvafJdc7kmkdMFagkR9NLFMETUOqMZ2Ml+iZEaK074dcE20yxllGw9+bh/Lrwyq9lx+vkIgm22jKZ+UOz6lmC1jIJlHms4P/w2Uepma3CFuIAq1/17RofETRtowEbhBYgcZ3xrMqjcqUi1g9Zpag9zRgs7wHcjlKlrJwa9tS2eI6VKUI0KeSvLo0Vc+fVUIeTKPc+zXQbswSRiUnLHicS/rcIzvRfU7qv+TbQTjdK1TDS+HkI42NtKLEg06SGONVenwn6Fk3814saqU6dSd6d1BzBBWRwdOrV3V/HeaB1YT8q+U5At0JXMv65n4VKAxFDPCMp4THUXKeEL4JC2Rf8hNC8AF1Gar8vOJMOzREFFVWSAsm0dyKVl8fhqdfjz2pY2/IkkxgSEkdAoxLL5V9Fzffyk7NBH1caT7+6A3bbCI106I7fb1i/+Q+W7n06aDGkjgHbLxLp7c8iWy37yoa81jzbZuZBVGknZsbv/iZxQRBzJ+304okAPLmltDtL1yAM5kYtl+4/PS3oUvMiNO4ADvCvEllC3kErWyfGpFXOsQ4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9QYozjmkUxkZ67p/cywTavEOMvOFuHg+epaUXaeZrddS1R5gRxm/ucDry7TpGHRexicq/c/NX+1g0nbI9SKL+cYjVc3gCJ2JcoCvgAgomOp3fCld3LFFZeOZqQa3SgPtxBJHypze6N4/o/2YIOYffSNP+QaTqIoUXXr0pEqC3WuaYRRW7ZQbMAQPBE2fsItUSeG6W8T8DNny6dDFeqfQ0em/3fIfd4ZNb1ZCEYeP/xXOofIZR4WNeHx6CJA79Pb7LH17v/0+j8TkUBp8xwU0h9N8lS3A9dm4Iun5dFVh2PyJyf80nlrOOyBpFrjrF5jALof0Lm2I8ekNrFxpeEF/T6C+OE1t6VDFIq3AxzMOVPPBoBRbUNPQgVip/WNeOkpdyZ37Ash58+Y+XTOcs3eSPGH/GSMu3gnQvtKjFw2jFQUOe7aRb4BKuGOwmI7/jxnx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:33.3554 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8007ea1-e13d-4ac4-01aa-08df5b4c9ddc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8166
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

Some hangs leave the gfx streaming engine of the CP front-end stuck, eg.
waiting for packet data that never arrives. Neither a queue nor a pipe
reset can stop it, so they end in a full GPU reset.

Implement soft_reset_engine() for the graphics engine: halt PFP/ME,
pulse GRBM_SOFT_RESET.SOFT_RESET_CPF/CPG with
CP_SOFT_RESET_CNTL.GFX_ONLY_SOFT_RESET and GFX_HQD_REG_RESET, restart
PFP/ME and map the kernel gfx queue again.
MEC, MES and the compute queues keep running. The MES lock is held across
the pulse, as MES fetches its queues through CPF, and the CP DMA is
drained around it, as a request in flight leaves the ME busy. The hung
PFP leaves a VMID reset pending, which the CP must not be doing while it
is reset and which survives the pulse: clear CP_VMID_RESET before the
pulse and before PFP boots again.

MES is suspended meanwhile, and the gfx user queues the reset clears are
saved and restored around it. If the CP doesn't go idle, the reset fails
and a full reset follows.

v4: Implement soft_reset_engine() directly instead of a reset_engine gfx
    callback (Timur).
v5: Clear CP_VMID_RESET, before and after the pulse (Timur).
    Don't restore CP_PFP_IB_CONTROL: RLC sets it again by itself (Timur).
v6: Check the HQD restore result and take the existing reset failure
    path if the queue owner is busy.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 133 +++++++++++++++++++++++++
 1 file changed, 133 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 0819872466ca..5c976ff3ab56 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3883,6 +3883,138 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_ip_block *ip_block)
 	return -ETIMEDOUT;
 }
 
+/* The CP DMA and the interfaces its memory requests go through */
+#define GFX12_CP_STAT_MEM_BUSY	(CP_STAT__DMA_BUSY_MASK | \
+				 CP_STAT__TCIU_BUSY_MASK | \
+				 CP_STAT__RCIU_BUSY_MASK | \
+				 CP_STAT__UTCL2IU_BUSY_MASK)
+
+/* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
+static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
+{
+	u32 tmp, cntl, me_cntl;
+	int i;
+
+	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
+	/* MES fetches its queues through CPF: keep it out of the reset. */
+	amdgpu_mes_lock(&adev->mes);
+
+	me_cntl = RREG32_SOC15(GC, 0, regCP_ME_CNTL);
+
+	tmp = REG_SET_FIELD(me_cntl, CP_ME_CNTL, ME_HALT, 1);
+	tmp = REG_SET_FIELD(tmp, CP_ME_CNTL, PFP_HALT, 1);
+	WREG32_SOC15(GC, 0, regCP_ME_CNTL, tmp);
+	udelay(50);
+
+	/* A CP DMA in flight during the reset leaves the ME busy after it. */
+	for (i = 0; i < adev->usec_timeout; i++) {
+		if (!(RREG32_SOC15(GC, 0, regCP_STAT) & GFX12_CP_STAT_MEM_BUSY))
+			break;
+		udelay(1);
+	}
+
+	/* The CP must not be doing a VMID reset while it is being reset. */
+	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
+
+	/* GFX_ONLY keeps compute and MES out; CPF alone leaves the stream stuck. */
+	cntl = RREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL);
+	tmp = REG_SET_FIELD(cntl, CP_SOFT_RESET_CNTL, GFX_ONLY_SOFT_RESET, 1);
+	tmp = REG_SET_FIELD(tmp, CP_SOFT_RESET_CNTL, GFX_HQD_REG_RESET, 1);
+	WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, tmp);
+
+	tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
+	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
+	WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
+	tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+	udelay(50);
+	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 0);
+	tmp = REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 0);
+	WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
+	tmp = RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
+
+	WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, cntl);
+
+	/* The halted PFP stays busy: only wait for the memory requests. */
+	for (i = 0; i < adev->usec_timeout; i++) {
+		if (!(RREG32_SOC15(GC, 0, regCP_STAT) & GFX12_CP_STAT_MEM_BUSY))
+			break;
+		udelay(1);
+	}
+	/* A VMID reset the hung PFP didn't handle survives the reset. */
+	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
+	amdgpu_mes_unlock(&adev->mes);
+
+	gfx_v12_0_set_pfp_ucode_start_addr(adev);
+	gfx_v12_0_set_me_ucode_start_addr(adev);
+	tmp = RREG32_SOC15(GC, 0, regCP_ME_CNTL);
+	tmp = REG_SET_FIELD(tmp, CP_ME_CNTL, CE_HALT,
+			    REG_GET_FIELD(me_cntl, CP_ME_CNTL, CE_HALT));
+	WREG32_SOC15(GC, 0, regCP_ME_CNTL, tmp);
+	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+
+	tmp = RREG32_SOC15(GC, 0, regCP_ME_CNTL);
+	tmp = REG_SET_FIELD(tmp, CP_ME_CNTL, ME_HALT, 0);
+	tmp = REG_SET_FIELD(tmp, CP_ME_CNTL, PFP_HALT, 0);
+	WREG32_SOC15(GC, 0, regCP_ME_CNTL, tmp);
+	for (i = 0; i < adev->usec_timeout; i++) {
+		if (!RREG32_SOC15(GC, 0, regCP_STAT))
+			return 0;
+		udelay(1);
+	}
+	return -ETIMEDOUT;
+}
+
+static int gfx_v12_0_soft_reset_engine(struct amdgpu_ip_block *ip_block,
+				       enum amdgpu_ring_type ring_type, u32 inst)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int i, r;
+
+	if (ring_type != AMDGPU_RING_TYPE_GFX || inst)
+		return -EOPNOTSUPP;
+
+	mutex_lock(&adev->gfx.mec.reset_mutex);
+	amdgpu_gfx_off_ctrl(adev, false);
+
+	/* A hung gfx stream can keep MES from suspending: reset anyway. */
+	amdgpu_mes_suspend(adev, 0);
+	amdgpu_userq_save_hqds(adev, AMDGPU_HW_IP_GFX);
+
+	r = gfx_v12_0_soft_reset_gfx_cp(adev);
+	if (r) {
+		dev_err(adev->dev, "gfx CP still busy after reset, CP_STAT 0x%08x\n",
+			RREG32_SOC15(GC, 0, regCP_STAT));
+		goto fail;
+	}
+
+	/* The reset cleared the HQD of the kernel gfx queue: map it again. */
+	r = amdgpu_gfx_disable_kgq(adev, 0);
+	if (r)
+		goto fail;
+	for (i = 0; i < adev->gfx.num_gfx_rings; i++)
+		amdgpu_gfx_mqd_reset_restore(&adev->gfx.gfx_ring[i]);
+	r = amdgpu_gfx_enable_kgq(adev, 0);
+	if (!r)
+		r = gfx_v12_0_cp_gfx_start(adev);
+	if (r)
+		goto fail;
+
+	r = amdgpu_userq_restore_hqds(adev, AMDGPU_HW_IP_GFX);
+	if (r)
+		goto fail;
+	r = amdgpu_mes_resume(adev, 0);
+	goto out;
+
+fail:
+	amdgpu_userq_clear_hqds(adev, AMDGPU_HW_IP_GFX);
+	amdgpu_mes_resume(adev, 0);
+out:
+	amdgpu_gfx_off_ctrl(adev, true);
+	mutex_unlock(&adev->gfx.mec.reset_mutex);
+	return r;
+}
+
 #define GFX12_HPD_QUEUE_STATE_CONNECTED_MIN	3
 #define GFX12_HPD_QUEUE_STATE_CONNECTED_MAX	15
 
@@ -5418,6 +5550,7 @@ static const struct amd_ip_funcs gfx_v12_0_ip_funcs = {
 	.suspend = gfx_v12_0_suspend,
 	.resume = gfx_v12_0_resume,
 	.wait_for_idle = gfx_v12_0_wait_for_idle,
+	.soft_reset_engine = gfx_v12_0_soft_reset_engine,
 	.set_clockgating_state = gfx_v12_0_set_clockgating_state,
 	.set_powergating_state = gfx_v12_0_set_powergating_state,
 	.get_clockgating_state = gfx_v12_0_get_clockgating_state,
-- 
2.50.1

