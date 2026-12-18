Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03C7606A337
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kc0y5riU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F410113995;
	Fri, 18 Dec 2026 18:29:15 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010034.outbound.protection.outlook.com [52.101.85.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08CA8113991
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:29:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qa6IdFtc4IPSv+C3KxkTERv0Vd/R9PlTmKYwWXWMwzlBaTzvp9yUViPx+lI3cSDcz+mSi7PZNlrQEHImcT/inYGK3PWTGmjTr6H0H5KxSZpPw4dal2zCNHHwrq3S5BJP76LoU7lfLVsghI5TlsxT8STTWbGfHaTWnOOx3kwab+dLH4gdwipTMrcGtKaWWt/JRy/SNvdrWGLWMPvjo5mbSHwVTPP819N5K0K5gVujOBUGKUVtXCLoG4Ub1DHJ0VWv53x/0iP/mT0OMKS3SaJn3AlUJz26vMgTlNRy/wZCSpgTBTgRQZIhFBpTex0pdlui7D0YgBHCMxqOJy1ibEd4nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QJYtokPsXC+pxtFKeqF/L2CpD1MvmZxy2uDECMz/f9M=;
 b=gBbd4YRzVNj5Xbv+3Li9Roh7geTTMhuuVfjLkUjZDsDgmUgnyxnTpyvQ3Y2/PKUEDG5+EGEiY0W2Wam05JDBD3uBDdOAntH2wofVqiMR3rIns99vOZkLDNTIMBAlwzTVSt33Wb5D9OUvJspPKRz1YNVPMbX8x8/oThJBEWcH/IEhO2WbxHnhWT7JVgOrlDjHgeS8DgRTkQjVkvODz5QFUGYlmNr3FrOj2ynqD8jDkMLCG0KLdO5FmPT9wcTZbHu0EO6bKrF25cIhmMdd/AwJcWrlnfd93FlLtZQV6PisItW3ccBxCzpcIaI1Qifa4eP9jHu5xbneKeqvg/03vYHHdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QJYtokPsXC+pxtFKeqF/L2CpD1MvmZxy2uDECMz/f9M=;
 b=Kc0y5riUAP/DoNDxxYMgoOW75TS5DXqDSxpQ5u8SL9qSGvAF5tPMT5nRYQYfNYKFDZYaTB7/v9HM+v111lamEUPSt1IVDNUTegpcjr5zjYotSO5UBeaCo00B9y35KuHiySEy4bd5bIwj4E0UdDn+i1Su92KtXA8rKdl+BpDxG4E=
Received: from MW4PR04CA0098.namprd04.prod.outlook.com (2603:10b6:303:83::13)
 by LV3PR12MB9141.namprd12.prod.outlook.com (2603:10b6:408:1a7::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:29:01 +0000
Received: from SJ1PEPF000037AB.namprd03.prod.outlook.com
 (2603:10b6:303:83:cafe::12) by MW4PR04CA0098.outlook.office365.com
 (2603:10b6:303:83::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:29:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037AB.mail.protection.outlook.com (10.167.244.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:29:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:29:00 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:28:59 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Kevin Wang <kevin.wang@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/3] drm/amdgpu: add aspm support for nbif 7.10
Date: Fri, 18 Dec 2026 13:28:48 -0500
Message-ID: <20261218182849.1352355-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182849.1352355-1-alexander.deucher@amd.com>
References: <20261218182849.1352355-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AB:EE_|LV3PR12MB9141:EE_
X-MS-Office365-Filtering-Correlation-Id: ee7c2b4c-0388-4410-302a-08df5d34c949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|261102123227099003|10067099003|261026121527099003|261021121427099003|261009221227099003|261009223027099003|261009221727099003|261009220027099003|261009223327099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: j5KSwVLhadwJeLy/QaAgjz4hRcG57WE83aNV25lpxTm2vQx1SV0rw14p0C6ManYgWJPJ0XsopKISZPKi9KLF5zUySDfKzx++D96E3t/DBegZ61GElp/d4V33vGNPTZnW1jQLObQVNDvzO0Zi0/aoOfcqC2Z3EtUQfQ+QkRUlQanjoYXU7T/gGITZStzL9m3/M394BrL7Q7r0t1b+3S5aeAwjkrDQa0udQmv0ehVzzCbAya6OYO+0Mj3/SMHS9993eUsrPa9mRThFjTEevx9H3WmDQ6lGOIAztmTm7VZgTUGdOVYKo9FhU4f3UqEs7029WRy9LCsa7xHgj0EbH2/pC9aG4aqdN8AVDkpyN8qGHoLgpUuAHzb0+L/0DFtSbyKjevs/H2u5gOJ9/0t0Znbfu+YbASfujSFAunJYe1pM4IRgdPIWagwPtyNHpm6ksWlGEZHzb5Ltgq971tzDeIx501QVIqXYgm1zU117o/TcBjkuFoxGJi9JbCP25lF5gT/yivIIUmz+fRL5Nit6h1YZ8yJwI9hHrFSbnVX11X0KG8tqtiePjVwmddjN00me0EOkX6lgSkD46sAC3SpMbm3VrJ8PjyLM2X4uiyChJFtI6OoGp6Dg52GQsR797sR4O+gqbQsOJp68suUy0iQNTbrvvhYposUvaiaSEOAW5Pe+/H+I2younRBzQmcb4NKx+Bdh0cm76QX9vy4bBi/9fgO70A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261026121527099003)(261021121427099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009223327099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KVWhgDHyZ9kCS08oe3UGGNeYgtP3blAEkpWByiFj8Ow+Z5BpcYF44bZE9bMay9+TcEz6D3ldstTnNLmTpY8VMxm8agU3ghdz55ISa+9wPqe45khaTGugsypKIfkVuCCToDAqPtoE6Ol/UXNgRKKqXVyXgbYWfTf8FMGpK0PZazNAAHrMVNnvK4DnWXt06+iR39iVM2Q77iZw3fkhaRAPVaMQsEnLMvTpm5tO3acgZCy4oouN8SUS4qtA439HvXxD2Tu5bS3ep6ASBIFb24Fp5uIyliSxl9LT6DOktnfj4Ko7Ny+QDA+Z+6Zj1V2pkXncsIt2XGglBmRUF3ql5/IrEGXMaEzpDUgCIOuB27vx08TP93JwmYE9+YXP70cE65cTEcXMksge3ShTjER9l7YedOuf7bnl6EJ+mv9AyvvkK0jWopqJ9sSks6WTI9dZipLM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:29:00.5531 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee7c2b4c-0388-4410-302a-08df5d34c949
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9141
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kevin Wang <kevin.wang@amd.com>

update pcie l1, vlink timers and ltr register setting

Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c | 153 ++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c   |   3 +
 2 files changed, 156 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
index 3a32a29958c1f..de1be80deb306 100644
--- a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
@@ -311,6 +311,158 @@ static u32 nbif_v7_10_get_rom_offset(struct amdgpu_device *adev)
 	return rom_offset;
 }
 
+#ifdef CONFIG_PCIEASPM
+static void nbif_v7_10_program_ltr(struct amdgpu_device *adev)
+{
+	u32 def, data;
+
+	def = RREG32_SOC15(NBIO, 0, regRCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL);
+	/* Snoop/non-snoop short latency: 1.28 us; long latency: 163.8 us. */
+	data = REG_SET_FIELD(0, RCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL,
+			     LTR_PRIV_S_SHORT_VALUE, 3);
+	data = REG_SET_FIELD(data, RCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL,
+			     LTR_PRIV_S_LONG_VALUE, 5);
+	data = REG_SET_FIELD(data, RCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL,
+			     LTR_PRIV_S_REQUIREMENT, 1);
+	data = REG_SET_FIELD(data, RCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL,
+			     LTR_PRIV_NS_SHORT_VALUE, 3);
+	data = REG_SET_FIELD(data, RCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL,
+			     LTR_PRIV_NS_LONG_VALUE, 5);
+	data = REG_SET_FIELD(data, RCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL,
+			     LTR_PRIV_NS_REQUIREMENT, 1);
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_EP_DEV0_0_EP_PCIE_TX_LTR_CNTL, data);
+
+	def = data = RREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP1);
+	data |= RCC_STRAP0_RCC_BIF_STRAP1__STRAP_GFX_FUNC_LTR_MODE_MASK;
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP1, data);
+
+	def = RREG32_SOC15(NBIO, 0, regRCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL);
+	/* Scale 4 selects 2^20 ns units: 3 * 2^20 ns for snoop/non-snoop. */
+	data = REG_SET_FIELD(0, RCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL,
+			     SNOOP_LATENCY_VALUE, 3);
+	data = REG_SET_FIELD(data, RCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL,
+			     SNOOP_LATENCY_SCALE, 4);
+	data = REG_SET_FIELD(data, RCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL,
+			     SNOOP_REQUIREMENT, 1U);
+	data = REG_SET_FIELD(data, RCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL,
+			     NONSNOOP_LATENCY_VALUE, 3);
+	data = REG_SET_FIELD(data, RCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL,
+			     NONSNOOP_LATENCY_SCALE, 4);
+	data = REG_SET_FIELD(data, RCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL,
+			     NONSNOOP_REQUIREMENT, 1U);
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_PFC_AMDGFX_RCC_PFC_LTR_CNTL, data);
+
+	def = data = RREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP2);
+	data &= ~RCC_STRAP0_RCC_BIF_STRAP2__STRAP_LTR_IN_ASPML1_DIS_MASK;
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP2, data);
+
+	/* LTR requires support from the Root Complex and every upstream bridge. */
+	if (adev->pdev->ltr_path)
+		pcie_capability_set_word(adev->pdev, PCI_EXP_DEVCTL2,
+					 PCI_EXP_DEVCTL2_LTR_EN);
+}
+#endif
+
+static void nbif_v7_10_program_aspm(struct amdgpu_device *adev)
+{
+#ifdef CONFIG_PCIEASPM
+	u32 def, data;
+	u16 ltr;
+
+	/* Disable link and VLINK entry while programming ASPM and LTR. */
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL);
+	data &= ~BIFP0_PCIE_LC_CNTL__LC_L1_INACTIVITY_MASK;
+	data &= ~BIFP0_PCIE_LC_CNTL__LC_L0S_INACTIVITY_MASK;
+	data |= BIFP0_PCIE_LC_CNTL__LC_PMI_TO_L1_DIS_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL, data);
+
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL3);
+	data |= BIFP0_PCIE_LC_CNTL3__LC_DSC_DONT_ENTER_L23_AFTER_PME_ACK_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL3, data);
+
+	def = data = RREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP3);
+	data &= ~RCC_STRAP0_RCC_BIF_STRAP3__STRAP_VLINK_ASPM_IDLE_TIMER_MASK;
+	data &= ~RCC_STRAP0_RCC_BIF_STRAP3__STRAP_VLINK_PM_L1_ENTRY_TIMER_MASK;
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP3, data);
+
+	def = data = RREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP5);
+	data &= ~RCC_STRAP0_RCC_BIF_STRAP5__STRAP_VLINK_LDN_ENTRY_TIMER_MASK;
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP5, data);
+
+	pcie_capability_clear_word(adev->pdev, PCI_EXP_DEVCTL2,
+				   PCI_EXP_DEVCTL2_LTR_EN);
+
+	ltr = pci_find_ext_capability(adev->pdev, PCI_EXT_CAP_ID_LTR);
+	if (ltr) {
+		/* Let the private LTR registers determine the reported latency. */
+		data = REG_SET_FIELD(0, BIF_CFG_DEV0_EPF0_0_PCIE_LTR_CAP,
+				     LTR_MAX_S_LATENCY_VALUE, 0x3ff);
+		data = REG_SET_FIELD(data, BIF_CFG_DEV0_EPF0_0_PCIE_LTR_CAP,
+				     LTR_MAX_S_LATENCY_SCALE, 5);
+		data = REG_SET_FIELD(data, BIF_CFG_DEV0_EPF0_0_PCIE_LTR_CAP,
+				     LTR_MAX_NS_LATENCY_VALUE, 0x3ff);
+		data = REG_SET_FIELD(data, BIF_CFG_DEV0_EPF0_0_PCIE_LTR_CAP,
+				     LTR_MAX_NS_LATENCY_SCALE, 5);
+		pci_write_config_dword(adev->pdev, ltr + PCI_LTR_MAX_SNOOP_LAT,
+				       data);
+	}
+
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL2);
+	data |= BIFP0_PCIE_LC_CNTL2__LC_ALLOW_PDWN_IN_L1_MASK |
+		BIFP0_PCIE_LC_CNTL2__LC_ALLOW_PDWN_IN_L23_MASK;
+	data &= ~BIFP0_PCIE_LC_CNTL2__LC_RCV_L0_TO_RCV_L0S_DIS_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL2, data);
+
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL4);
+	data |= BIFP0_PCIE_LC_CNTL4__LC_L1_POWERDOWN_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL4, data);
+
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL);
+	data |= BIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL__LC_RX_L0S_STANDBY_EN_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL, data);
+
+	nbif_v7_10_program_ltr(adev);
+
+	def = data = RREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP3);
+	data = REG_SET_FIELD(data, RCC_STRAP0_RCC_BIF_STRAP3,
+			     STRAP_VLINK_ASPM_IDLE_TIMER, 0x5de0);
+	data = REG_SET_FIELD(data, RCC_STRAP0_RCC_BIF_STRAP3,
+			     STRAP_VLINK_PM_L1_ENTRY_TIMER, 0x10);
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP3, data);
+
+	def = data = RREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP5);
+	data = REG_SET_FIELD(data, RCC_STRAP0_RCC_BIF_STRAP5,
+			     STRAP_VLINK_LDN_ENTRY_TIMER, 0x10);
+	if (def != data)
+		WREG32_SOC15(NBIO, 0, regRCC_STRAP0_RCC_BIF_STRAP5, data);
+
+	/* Keep L0s disabled; use a longer L1 idle timer behind Thunderbolt. */
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL);
+	data = REG_SET_FIELD(data, BIFP0_PCIE_LC_CNTL, LC_L1_INACTIVITY,
+			     pci_is_thunderbolt_attached(adev->pdev) ? 0xe : 0x9);
+	data &= ~BIFP0_PCIE_LC_CNTL__LC_PMI_TO_L1_DIS_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL, data);
+
+	def = data = RREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL3);
+	data &= ~BIFP0_PCIE_LC_CNTL3__LC_DSC_DONT_ENTER_L23_AFTER_PME_ACK_MASK;
+	if (def != data)
+		WREG32_SOC15(PCIE, 0, regBIFP0_PCIE_LC_CNTL3, data);
+#endif
+}
+
 #define MMIO_REG_HOLE_OFFSET (0x80000 - PAGE_SIZE)
 
 static void nbif_v7_10_set_reg_remap(struct amdgpu_device *adev)
@@ -344,6 +496,7 @@ const struct amdgpu_nbio_funcs nbif_v7_10_funcs = {
 	.get_clockgating_state = nbif_v7_10_get_clockgating_state,
 	.ih_control = nbif_v7_10_ih_control,
 	.init_registers = nbif_v7_10_init_registers,
+	.program_aspm = nbif_v7_10_program_aspm,
 	.remap_hdp_registers = nbif_v7_10_remap_hdp_registers,
 	.get_rom_offset = nbif_v7_10_get_rom_offset,
 	.set_reg_remap = nbif_v7_10_set_reg_remap,
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
index 92349794e8199..2b1bb87cb703d 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
@@ -411,6 +411,9 @@ static int soc_v2_0_common_hw_init(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
 
+	if (!amdgpu_sriov_vf(adev))
+		amdgpu_nbio_program_aspm(adev);
+
 	/* setup nbio registers */
 	if (adev->nbio.funcs &&
 	    adev->nbio.funcs->init_registers)
-- 
2.56.1

