Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DA2606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j9rBYiMX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72867112789;
	Thu, 17 Dec 2026 06:34:37 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010071.outbound.protection.outlook.com [52.101.61.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CABA91128C5
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jzy1kuKuUX9FyFiX3X72JY5hFNO0wKxp6KiyKojt+ua7k3/9OP8zBm1OiWHqpwrlugBs1kskwmQ8KPkJ8m6Mlmo3JztYXHpUkNMSX43UvSSfvY8raKBLtXRwu1yEtWIuOvbROSylb1rrWcmveOjNRPcZKPgqmDfxEGbWI5AQq3Ix3pftLySK8jm7rOldftl8LBvSJgfYc0Otq8HACNsbEG3LaGrojJ41Qd5jbqONHLg0CLUirA3vJkysp2i7LwoEcGO0DzpsFrg+/Xje4QMKvcqNMWCzphSAHvKk9l96+d2X4qEUYbd9UCHUgEST0t8Rcz2gRsrlTl2vpabvAp6lHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z6WryhCXkxZzAHQrcppwT9oGGk/ksUPvvo093pvtz2Y=;
 b=S+eyw/mroC0aNfl005SXzxK6bH3pSLYEX14wvESeA1jcLAPKdYgmfh1UKvyvl0nYYSp0Gv3lRpXSd0aOr8uWDM/0MBbzTnfTE24S6lqBZqe2ga9idCP475T4W2PkqPWZqw/QAI0tHL6Msh5HoVbB28Z0fIrTA3C9EJVNI42G/tXJiPena0L3QrXRMY3mAe+4U2fjqz9CcqsuDengLmxGzgNQ47Pql5v5rrOxdLFqAhf5NnBR7xw7koc9q+B295CyCh6bU7ODiub8CXYcgmwxLxdoEC2nGL0FkIC+73M0zYH+tuahdIAcDQJNWy+NzqtKpk696xRyc5fKCkfQC3johA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6WryhCXkxZzAHQrcppwT9oGGk/ksUPvvo093pvtz2Y=;
 b=j9rBYiMXCi9piBE4dYDjnEif1Vc5+XNE9EVTpDresHLis8lj/ZfthSgs7U5R74DCWv0dZqiafHfpuOLxBjgYWFmXjfxg6XifiRCj3H3O1kZTmRRjnrogLVjh4Sxa2P/u1d3jOXqQHk/Gjgg1mBb+8KI5ASIh8K5ZqmMTAXb0hXg=
Received: from DM6PR08CA0038.namprd08.prod.outlook.com (2603:10b6:5:1e0::12)
 by SN7PR12MB7347.namprd12.prod.outlook.com (2603:10b6:806:29a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 06:34:28 +0000
Received: from DS2PEPF00006E22.namprd05.prod.outlook.com
 (2603:10b6:5:1e0:cafe::13) by DM6PR08CA0038.outlook.office365.com
 (2603:10b6:5:1e0::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E22.mail.protection.outlook.com (10.167.23.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:27 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:24 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:22 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 08/14] drm/amdgpu/gfx12: add a gfx engine soft reset
Date: Thu, 17 Dec 2026 14:32:58 +0800
Message-ID: <20261217063402.2388301-8-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E22:EE_|SN7PR12MB7347:EE_
X-MS-Office365-Filtering-Correlation-Id: 7391f634-6983-4866-1e1c-08df5c07cc9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: n99YNSg3ZvltOoAfBVGhXTDqJqc0Jq1N/YoCeI4T7z/x4OlcXv56p2yS5WfI/NE+6kTZ+BSyqoxvfbouqWwLhmdMW5d/pDzQjadJHYy4sI86XjWEVPJ0DjkldRYO+awxFfyGT0K4kRgzWMi+v1LI9dXA8DOmt5AZCfUgFlq+f9/jHjmVjw3MJayFvu9GSFX5EjYboJy+3WKw42M3eJxAEcfpGu2APKyrhKQajEF33T+4RqX4OrQIlYTg4qKTa2YBWMsVM+V1UCUs25BLcSOOKO3pNr/wQN+rEPiQibov2HavsPcQmktkXdrkLPQxGlCY6MfJmDrmbuA380+XdXDx3oyskuJjabAlhRSfHjSSl+Xu1ANexEWszeIPO4Pw2JSmSIyt20ry0MZU9vUpUQtLkui0JAYE5m2ymP0hD27JaKoU+lRKeX8GT0F+apJ7f8IDmm7PLDV1Mkzp7lvdtcMhulq4qoAUh/Da5iMjVOqkB6gIOo+m+1OfbABS0Ht2zXY6AkQ1EZmFdlVnII3T/ZQ2mBLvUuZGk2cSlZJ4P9gHj3vguxz2G8JwH7GQW9tXU6RGwM8qUH1KLe0Y1A38mOd9JgBwOx2RUKZvCXojPrNkwKVkEM3M/XmPlFKCLg/Kdh80EC/qlgct0pLZCnnmnYtFNKEMMGWhex3ogf61W/0zPAIq4qG6dhyFCv02qagJaUx/WiVdNw40r6+tJLsuVP915Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: M7cpi2T26ENRFUuIVkrxI5QWaTCQeyyCHPz+eFRn4tCXyFnILimpKeMARQASI/fcBIBK6AgBUm4mkEgLDZu/Ae3SygSv2IKZXEe5DrMLQnVGZF7gquBfawqO/L4q2E8CWaCfUZNdOM5I57koqXkDNl530a7u3eBA8I6J26s7VSmT9b2L4zTzpILnqoKQY/zI9MAvn6SlOpTaD33lRWYT/emp/gfhw7enXftXdnGlyuYYIdwlY5pd5nPUrNjXFt0HlY7rRS+OdYUphGfTOKFQZlq3PsulE3Ayf4Wb/VMOpRIahOpGfqDAsOHd25KIL2ipwmuwYzGrEfnmKvp323gjdWRZg8VW2EUj1Ki3B42VZlNhedTrnPPdAnggQlcta08kfptRLl2ILV0p1b2kk2FLklYyALQvkLPOTby4RbSqFPQWa0l+S5z2LmDYFpnwsQ49
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:27.6368 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7391f634-6983-4866-1e1c-08df5c07cc9b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E22.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7347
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
index bba1b3493c6e..3fafb1ed8f7b 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3882,6 +3882,138 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_ip_block *ip_block)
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
 
@@ -5394,6 +5526,7 @@ static const struct amd_ip_funcs gfx_v12_0_ip_funcs = {
 	.suspend = gfx_v12_0_suspend,
 	.resume = gfx_v12_0_resume,
 	.wait_for_idle = gfx_v12_0_wait_for_idle,
+	.soft_reset_engine = gfx_v12_0_soft_reset_engine,
 	.set_clockgating_state = gfx_v12_0_set_clockgating_state,
 	.set_powergating_state = gfx_v12_0_set_powergating_state,
 	.get_clockgating_state = gfx_v12_0_get_clockgating_state,
-- 
2.50.1

