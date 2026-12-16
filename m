Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD053606A326
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EZC7dGRn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42E5F112506;
	Wed, 16 Dec 2026 08:14:43 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010022.outbound.protection.outlook.com [52.101.46.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E4981124FF
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MpvEtUNAvUa1C66Bmduj6/ozbhQ6gZ8R/N8IBHh+QFi3zA01lCVRhKHgOrKRORHdw3N9Iwp6isb6cZnqdOxxiZKSG7UEQLvsHhqFjIQkPTFRNBgEva3YEMXqCytg9/7fE+grV02qpQibmXqTlhSNYG4THs5w2EwWPSITd983ud0NA1yuuEkphX6ivBC3yoaKylWsAzZlan+SrcvDPYNDQvLxcYRpfhy3UGzRvRMLVi7yLitMtk27s3I/Dxlop78wSInplMw76WTHMqWuDp6A0SPCpX3r/hanTYP5hyXpw63EP66rAintKhe77tFUhPBS9MNnjLkQPNM8B4zravH2Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VFG4kS/MLe03EwQlL9m6mlq7LvMAclosAM/H5nUke/I=;
 b=OQjgFWnztL8GG8ExoUB+34XB2QrdwgoRGEGZzrlu2wy5y0Jf5uHK5Z3IrvQbLZlgaUlNeZO5QX8LIEUASK9+WF5E0co1+Vecs0zyeQG/nUS3rgUS1/I1UmuOmX9fkU+/yOFn8LSX+KfO20Huq1Vd6v/BYrB+H0RFeK4lqUpLFCJ6AZyUow9CSc5o0nnlvJclTKXWN6ueuat9dmdhyV42alxFiNwVrDiEBS/J/x/OiUTPFGFxU+RsQEgUJHViSLNKIUDQt6FY6kPunWv4cXQwDlswp93TFGk0f/PfoCI82bzK1Dzw47N6IYkB7TlTIL6n9rrpAbOgAcSHMGKxAaDrpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VFG4kS/MLe03EwQlL9m6mlq7LvMAclosAM/H5nUke/I=;
 b=EZC7dGRn5raJi+H28/UwuEHh7UqHlFdpY+woiOyYbQGM+YTvNB9btZjgZeh9ow6/RUE5Jcjb/12sWwqB9CcfCb63VNyXqyrux6Ra7/LHJIl+apf0WXRFaks9QzAjAck6AFTK7JTVGO27hCT/RKgs3up9f2Ye/+hp7dbM1rdFozs=
Received: from DS1PR07CA0002.namprd07.prod.outlook.com (2603:10b6:8:456::10)
 by DM3PR12MB9389.namprd12.prod.outlook.com (2603:10b6:0:46::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.16; Wed, 16 Dec 2026 08:14:33 +0000
Received: from DSM2EPF0000000B.namprd02.prod.outlook.com
 (2603:10b6:8:456:cafe::46) by DS1PR07CA0002.outlook.office365.com
 (2603:10b6:8:456::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000B.mail.protection.outlook.com (10.167.23.5) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:32 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:32 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 00:14:31 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:30 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 10/14] drm/amdgpu/gfx11: add a gfx engine soft reset
Date: Wed, 16 Dec 2026 16:13:22 +0800
Message-ID: <20261216081405.1981029-10-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000B:EE_|DM3PR12MB9389:EE_
X-MS-Office365-Filtering-Correlation-Id: f661424a-f9f7-4769-74fa-08df5b4c9d8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|6133799003|22082099003|18002099003|261021123027099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: RH9/6zZKU1c/KvCLSmzoEIqcQEwO5ibT9ceyq8FbCCc/L1Tlwosm5dVXqm4PyLs1XjDZGnoM/bmdDdR0+oL6VGUR7HBgoatP50tvC+OkyZAYAgziD9nGzGsxjZ1ox34L4rnI9N+F7JQc60m60VU6oM+mtTRJBaFP5VJZcshVJ3VFLnywNcx5Nzmg8+W1e/vgRGYJcUX4lmDO5GomZMUz+mscmdwib2tCfPaiXLEvaXwZR3Oulvkd7F0MnN7zKRFh22jiDtlgChzw012hJcOiZnefRyd8FuORavdQRkk35bW125xeNji7fwQckX9zK+qhqyblWyrba3p8kHb4bxOz1sCsWuBbb9Qa2ldE7VKT3iIGsBTlafze94uI9AeQJ95Cbu7TzwjOzO8BviHar+cQ+Kf+7dJRsSuyMCumftuav1j9OIhJa3Td0zi6bC7QhWKP+2migkOfM9XXbIoVdUHAbIn90iVbkWIGG+4qmhhuWd8PNL14bQ1104jB+4a9MHNQVocz6YnaQYOXd3zJBLI+vv5v2+3quy459bjVFx2lLogu8DNZJGv6T2U1MNbwGfMZbgFogcszKN4EFnmlw8p948SpGELOn8epfnZ5ZI+Evzz2XlQ1O3qa/Ns1ox5cBxgLVnwoem+P6RbtHUt1vdL+8kSFvQVwsgZ8LUygctCUxeux6awU2igtjDhT7ZLSZq5N
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(10067099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XjexOcI9MTIFRFKR72LMoQIzPgnco2iVbIQxyOL2gbtYDeA2yManVSPVgM5Hok9M+BfNwJQhOBLp7yKSFHejHTsD9z1U+wrH1ibJlgtOEHq1E+gqRCMTHyUIlkFVE5GKCsuvH7pFqCWlu7ftMEqPHa+1JjIrSTwAMMJbrhf/g1RuLHUEbwatNhqvg9hrpstT4YQZ2NqiZ1ilZhtve7zExAoj+bc51rDl0ouRzN2km25QYL6uNm8DQVp10cAxOmXNx7EwV7oaF8wxc/shnP3OPBUnPW5dwGPz8blqIr5ndW/1tYOYaH3yY/bd3GJlC5v4IkXAm8x7s8iKXto9BCjR3QQIbP3sdlr5I+ftIt6qz651tMM3L6qocuFnAcKQj8upGlNQpf+NdJ5dqXk6vJCVsJgEOG/bH/VRyhfhISC7kk5Dv2KBWbkRAEUT5Q6KVz7V
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:32.7826 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f661424a-f9f7-4769-74fa-08df5b4c9d8a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9389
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

Implement soft_reset_engine() for the graphics engine of gfx11, as for
gfx12.

The CPF/CPG reset already puts PFP/ME back at their firmware start
address, so unhalting them restarts the RS64 and F32 firmware alike.

v4: Implement soft_reset_engine() directly instead of a reset_engine gfx
    callback, drop gfx_v11_0_restart_gfx_rs64(), and boot with
    CP_PFP_IB_CONTROL cleared for the F32 firmware (Timur).
v5: Don't save and restore CP_PFP_IB_CONTROL: the reset clears it, so
    the F32 PFP boots as it should, and RLC sets it again by itself
    (Timur).
v6: Fail the engine reset if HQD restore fails. Clear CP_VMID_RESET
    before the CPF/CPG pulse and before restarting PFP/ME.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 131 +++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 2cf149491adf..55ebe3823b5c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -6817,6 +6817,136 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu_ring *ring)
 	amdgpu_ring_write(ring, gcr_cntl); /* GCR_CNTL */
 }
 
+/* The CP DMA and the interfaces its memory requests go through */
+#define GFX11_CP_STAT_MEM_BUSY	(CP_STAT__DMA_BUSY_MASK | \
+				 CP_STAT__TCIU_BUSY_MASK | \
+				 CP_STAT__RCIU_BUSY_MASK | \
+				 CP_STAT__UTCL2IU_BUSY_MASK)
+
+/* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
+static int gfx_v11_0_soft_reset_gfx_cp(struct amdgpu_device *adev)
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
+		if (!(RREG32_SOC15(GC, 0, regCP_STAT) & GFX11_CP_STAT_MEM_BUSY))
+			break;
+		udelay(1);
+	}
+
+	/* Drop any VMID reset request left pending by the hung PFP. */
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
+		if (!(RREG32_SOC15(GC, 0, regCP_STAT) & GFX11_CP_STAT_MEM_BUSY))
+			break;
+		udelay(1);
+	}
+	/* A VMID reset the hung PFP didn't handle survives the reset. */
+	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
+	amdgpu_mes_unlock(&adev->mes);
+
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
+static int gfx_v11_0_soft_reset_engine(struct amdgpu_ip_block *ip_block,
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
+	r = gfx_v11_0_soft_reset_gfx_cp(adev);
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
+		r = gfx_v11_0_cp_gfx_start(adev);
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
 #define GFX11_HPD_QUEUE_STATE_CONNECTED_MIN	3
 #define GFX11_HPD_QUEUE_STATE_CONNECTED_MAX	15
 
@@ -7085,6 +7215,7 @@ static const struct amd_ip_funcs gfx_v11_0_ip_funcs = {
 	.suspend = gfx_v11_0_suspend,
 	.resume = gfx_v11_0_resume,
 	.wait_for_idle = gfx_v11_0_wait_for_idle,
+	.soft_reset_engine = gfx_v11_0_soft_reset_engine,
 	.soft_reset = gfx_v11_0_soft_reset,
 	.set_clockgating_state = gfx_v11_0_set_clockgating_state,
 	.set_powergating_state = gfx_v11_0_set_powergating_state,
-- 
2.50.1

