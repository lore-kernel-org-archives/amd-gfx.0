Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22595606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nuDSfXGQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96C9910EAB0;
	Tue, 22 Dec 2026 09:07:07 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011069.outbound.protection.outlook.com [52.101.57.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C693210E24A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y1Nci6gh+W4ERccKLHu1X7zwTZDB+Ahv6wYmoOEKuVkGTi+g6bi//SiKCcPJX2JhQe/K0ffPlUKnjqoeKKM+NM54Z6JZ9i6LuaAisFpLCWLaoU5HmrEyRYWpTzruR4VFoHoaCHxLmz8S+W/E8/DOX3a9eRcdA/0weqOAm4wusc+7EpbxPynGjbtwXzcLkPTzmAgg0B4w/K558H8yynE5yR4NjP/7dKBdWzVfAmQloyXXmgErQ8y4oFVzvQGo3QbM0qFE3xsogDwxRmx18QPb4LbiXQJP1cG3jCVI6YAI/OrMATIcpojRpleaS1dldrKCosLCRNEr3JVtR/5ruEUSUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N5gQTTn4xwXM4qrVZBCjx8scwJowXA265XBBLk4dYfM=;
 b=pbUBHFBuEzhvIDk0K5Il1ZMq+F7nEkgv3jNyffN9kyLOrBa9ueTKdYcubTm/L9OSe/LfmFsGcT1mpHYPH9w9cJxojLqS84Fo3cT0ibIqUe44Y15agsbJCOKjbmZCQMCkIVmGAD4C+b3w/EFFxJp6trPBFnctPZxMrX6eq+lMK0qVcKBXZ5mN2dpVfddXenjuFC2yyBjnYPmw6JP0q9botQJcEQlPmwcW7/RjQvlAqYhaDZSWEXzY89mxDsfwKosgTBbBEvKUjGzfKKncDw9jb67TykuOZFAPXdiyV8BcixHmDzXfo3on4TJ2cbu28jRdSRDKOIjLiU55TmD4TkjGfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N5gQTTn4xwXM4qrVZBCjx8scwJowXA265XBBLk4dYfM=;
 b=nuDSfXGQ3pUp3vH6foJ2FNGwu1OfNy8S2Edy1EqIxPpBpB6kssT1H6YHPgrdAMvab/0P7imgGQ1g4L2VNyWTlLEz5b8diwc7NvYxs0pkSSg62wV+Ybqx7vK5tiPNvsZKPIXtFBsxiZGleDfq9+2VXRnIn4VVCR4lTb9c8+LJyKs=
Received: from BN9PR03CA0529.namprd03.prod.outlook.com (2603:10b6:408:131::24)
 by CY8PR12MB7730.namprd12.prod.outlook.com (2603:10b6:930:85::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:06:51 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:408:131:cafe::74) by BN9PR03CA0529.outlook.office365.com
 (2603:10b6:408:131::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 09:06:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 09:06:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:48 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:47 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 07/11] drm/amdgpu/gfx11: add a gfx engine soft reset
Date: Tue, 22 Dec 2026 17:05:35 +0800
Message-ID: <20261222090629.653594-7-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|CY8PR12MB7730:EE_
X-MS-Office365-Filtering-Correlation-Id: 78dc3d06-d94c-414b-d8f8-08df600aea00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|18002099003|22082099003|261009223027099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: v7Dp0ig4j/DbAhEUPz4Y+u+rWQL88MsLy64UsX9D4PnsDmoKWF0Juekj0mTuBKJcTy1TlZa5yCGD1DbrnGQOvG4itF/4SwA+nzY5xWxUrULviiCoiF5jyCHMD6LKhgeguRkqnj7O1NvpSXiyEcSNAnBJ4CyKHYtwh3G00/6xqTTmKMPdjGYJBAoTspT9pVTWWYyWlMkr/oazNQ3Vbi4GicleiPZzxDDTPPZt0mj3cJOSJVaDzHHCbm6IgpZranvQhzLmf9AS8203pk8vRw6rIIzzpzaWKkSX7w2+AWyegSqhUB0NfA6ksmiI6OwYLXfBjQDl9fpXrew+YfqaTCGtFZDBkiBiZeAJ+yU1IHtwl3jZhN1zCEfL1F4G+UiRmjLo/pWWawM/9dAWZLvQXVbgNpkSZGQGwf7JjhqIHVlibZ4OGR+nbbq9P3HFCsEyktDujXwky3sibco+6rShZxnCEK5FhH93whXOGBc7c5E09xd+YTIiXJ+hEdqxISGTI9IC/2D2oCm5tgrlVFvOasijpKQ5UlNlUPGES8Sa0Xd2XDTAeMeyOgYn8uqO14EgGkxQhtMt6+hvW5sPJ5nlGjTExKO/CufZKcLxCycVo9OaxxSwZMN+58zB96XPtwVSWid78DYfLhb7SN5kvUcQ59dJqHrOUJD4lx/1xcB01aAl2udggON72MmJEGEejtbqGUWMl8qBQVESnIJJx3pGrG/+3w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(18002099003)(22082099003)(261009223027099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WNVMgHVwS8SCA6R/xk6Owqj4Fx2t7j25+pdOB1a+87cOTYU4FgJ15ewGS1eQ6jGjSDonZxDEUiL6wb+svPIqFeD9dISRcEqpTMjlNXaHJ3sGPg9b+V2ELAGhbwAwHJn97dC/3AkmEKC50XVxBjWInMFWDsJFyBvaydA3pltAhH8r/UtEiYKxOCq4o4/1vL4k0B8fqvhPiF9wnkMgkpvGL1wLYTks8+XRADceegpFLVs8JujHMqsFNhkrtSnYx8FAF1BSUrN5K6tckf8pJRbhwa0UcSxohaup31FwOG8lROjNPKs1jfP6Msc0VgQP6oK/IYEQSua6e4YA0VAeeLicCMan4zuJZsqDWjxUomE1/jZ0u0hsTwAsNHZuDT7owjq7TxEGOoHLdX0Dn2ZHF9O4+dU+mTwhIicVEeMP8Bom2XOJ9mMQLhKBcaRCXB/X+8r5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:50.1391 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78dc3d06-d94c-414b-d8f8-08df600aea00
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7730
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

v8: Fail the engine reset if CP memory requests do not drain (Sashiko).
    Use RESET_QUEUES to remove kernel graphics queues from MES after
    their HQDs have been reset (Sashiko).
    Require MES suspend/resume-all and legacy queue mapping support
    for engine reset (Sashiko).

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 144 +++++++++++++++++++++++++
 1 file changed, 144 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index a7a8f6bd05ae..75f1225ae313 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -6823,6 +6823,149 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu_ring *ring)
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
+	int i, r = 0;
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
+	if (i >= adev->usec_timeout) {
+		r = -ETIMEDOUT;
+		goto unlock_mes;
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
+	if (i >= adev->usec_timeout)
+		r = -ETIMEDOUT;
+
+	/* A VMID reset the hung PFP didn't handle survives the reset. */
+	WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
+unlock_mes:
+	amdgpu_mes_unlock(&adev->mes);
+	if (r) {
+		amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+		return r;
+	}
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
+	if (ring_type != AMDGPU_RING_TYPE_GFX || inst ||
+	    !amdgpu_mes_suspend_resume_all_supported(adev) ||
+	    !adev->mes.enable_legacy_queue_map)
+		return -EOPNOTSUPP;
+
+	lockdep_assert_held(&adev->gfx.mec.reset_mutex);
+	amdgpu_gfx_off_ctrl(adev, false);
+
+	/* A hung gfx stream can keep MES from suspending: reset anyway. */
+	amdgpu_mes_suspend(adev, 0);
+	amdgpu_userq_save_hqds(adev, AMDGPU_HW_IP_GFX);
+
+	r = gfx_v11_0_soft_reset_gfx_cp(adev);
+	if (r) {
+		dev_err(adev->dev, "gfx CP reset timed out, CP_STAT 0x%08x\n",
+			RREG32_SOC15(GC, 0, regCP_STAT));
+		goto fail;
+	}
+
+	/* The reset cleared the HQD of the kernel gfx queue: map it again. */
+	r = amdgpu_gfx_disable_kgq(adev, 0, RESET_QUEUES);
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
+	return r;
+}
+
 #define GFX11_HPD_QUEUE_STATE_CONNECTED_MIN	3
 #define GFX11_HPD_QUEUE_STATE_CONNECTED_MAX	15
 
@@ -7068,6 +7211,7 @@ static const struct amd_ip_funcs gfx_v11_0_ip_funcs = {
 	.suspend = gfx_v11_0_suspend,
 	.resume = gfx_v11_0_resume,
 	.wait_for_idle = gfx_v11_0_wait_for_idle,
+	.soft_reset_engine = gfx_v11_0_soft_reset_engine,
 	.soft_reset = gfx_v11_0_soft_reset,
 	.set_clockgating_state = gfx_v11_0_set_clockgating_state,
 	.set_powergating_state = gfx_v11_0_set_powergating_state,
-- 
2.50.1

