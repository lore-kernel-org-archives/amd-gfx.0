Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B141606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fsnXLUmR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C8A410E90F;
	Mon, 21 Dec 2026 06:49:37 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012071.outbound.protection.outlook.com [52.101.43.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB75610E862
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nhzbDDV+h1Qf19d9LPPYX2M4NfxGCjS7dzwNqBm3IFBbGduPO3x4ZhMDQQ8FdkTC+KscQaqTiUaiUBuIzTxvuXmTdFRkYaHZUiyFBxa6NLYwO9j3ZHNAVaYSjgIop8Q7o9nEFy5kZaN9gWLhtYy6JBhs8qDU1eiGaRWufX/jwBqEWPkPSxaFBKhmhatb+KDHGiSbMSTcp7PUTmqBX/H70CY4FcsUDwOWpbR2NCcl0aXzdgtiz93OW6i4ox79TgEPOIq17Lq+0Z4B1wG/GPMy364xjIj06dFzZf+wM3wsOjexJ9wbOkkC4qhkPv9Dc28aHJ9/DSErqkG94soGLG7egA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJyDdUMivvZkS5DizPRdGlywxZsftQ2NrAkXDpfiTrA=;
 b=ial9NdcAeWWd18XOySbwH+B8JFWKuYZeFX9TiXjDbwO4K/Dt6iw2J4r4dr8OLGQ7c8dWq667fT9unWsk6xKicd0vUDtxGtBi/EPlmJONOiRiK7lCpRAR9kioYG6mYztJOsEulPigSDivM3XqRJ25lHnOTb5skDLx+fPqVj0pQqRsETTMPWX1LOoTJbnpTfUPclntnmu7pRiaR394DHrlEbbQpdxmJrrqqUJ2nYshL32n3OdFkCS6bk9TEHEhJaEflMY56msVdrfSdwSe4WUBsRY87kgqBkKFepMy2bHA2VP4X09FL7sEC7Pn3tmJPhaFfcV92uVNWicduitw0GfYSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xJyDdUMivvZkS5DizPRdGlywxZsftQ2NrAkXDpfiTrA=;
 b=fsnXLUmRoB0pFd/bnK4dl1sCfejIQWO0xuBJDDllth3Am5VVwENy5UlUubaIF1+kPn7ljQdNCkqcbUnwMTeAruIImXgfTTk98/dqY+U0dn2NUe6NQY6E5oTKZuN9ijAoSpAJ2MQ516tS5axIWbal7oCSqXqIuIe2nHFeCmKpEpY=
Received: from DM6PR10CA0009.namprd10.prod.outlook.com (2603:10b6:5:60::18) by
 DS4PR12MB9609.namprd12.prod.outlook.com (2603:10b6:8:278::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.10; Mon, 21 Dec 2026 06:49:16 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::8e) by DM6PR10CA0009.outlook.office365.com
 (2603:10b6:5:60::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:16 +0000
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
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:16 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:14 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>
Subject: [PATCH 14/30] drm/amdgpu: Add gmc callback to query vmid pasid mapping
Date: Mon, 21 Dec 2026 14:47:46 +0800
Message-ID: <20261221064803.1501415-14-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|DS4PR12MB9609:EE_
X-MS-Office365-Filtering-Correlation-Id: e94f2206-330f-4e24-7440-08df5f2e880d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: hBxiHpvzlYPkjWOEVsnDwkQ/rw4/2l4gBx5sTPIjuiUbNZyRNDuzs3hHRGkglweN+7GWNcJ/a6cbovA5yTvDy2TFFbxrYehOP5+t06gw45ogBrEEy/uqCbuYN+AHTLkE3xQl6IACxhQfACtEkdURetyAQgJY9FwKQD3KAUU9mS15TVLFpgpv9z+aoP/HWLeKUI3mmrhyRHPxtMIt3gNYQF2w8oyeNu2PL+qUN0keBqN77uYF3G/v5nTVN3PGVNpJsnEz7YiKfdsPWOh/dJcQScY36I0kvm42rO8mLTn/FfN0YiU2hoyXDDdu2wkI+appbm0KidBIZhZXIi29yfqMojvqDJNKP28zVjvLMLVIc+J8r0IUzlVll1R7umGPqd5E0Hy6xa73Uw0gGXgNKIeFek8oj9mN8aPsIg0SBqt1GxOn6Nz+bQB6nQ7Oa6MujeRt+XoKui3O55H0fA1Io6Rum3eXzVLLYS0cYY87dO4Wsmgv+jEz+GEI8bVNj3Lo6mjmfw0xZxRh8kuPMzgMAFLn3cJHhcl0s+T4OxMziW+6rdhvFlz8WWSlXo/ZJeA26Y8BBDklTxASmJ4p+//cFZ9ULAcuIPAgVUYQgWLjx5S3zjXF6cDiIO0sTvJJKW0H3Et8diCZhan3nHGk++NSXVzzJ60Zc/OIiSbGo8v69PwtQ/tkRn8xSW/dMmzIkjdYUlWsBpXWlETQ8WFjjdOV2xxBtg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: z9X94pao3wyhhGa8STrCLtiCRLuctxZRT0JW5cyJd9uN1DE4iso0FERJ7fXC0utZ0irTldq+hC/EdVl3Mj3xOH07227G7BTqHirKNgaCVfokSp/IYbfX7ydX0AFGpYa3k+d5c4RLSlUEUOZ8awN+WWjC77/TD2hJWOOQv/1uAPLP0z04Nez3Yl0hqv/kjSm6dQUYrIzYSTNIvI7CO3CGr4uTvGPriWO8jFduxWyPKUCWzGvUNVr/hlEwG81Cm82t4yivYi+bq8wBUOLBU4VPXSMfI4DxHeuifwbWBY3GtJk6Ky5LsMVU9pFpT4h6t8/36ZABH0mupG3YEZoGk4v4mIAd0A9x100z/hvF7KcNiWZX1J93AzVXad4Mqs9rVpnUA076r+SV2IsAu7LzGLYlJPO9Dc4wkwWZKh9Sv691ujExJz61fsZQSNGHJ805VMva
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:16.4818 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e94f2206-330f-4e24-7440-08df5f2e880d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9609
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

From: "Stanley.Yang" <Stanley.Yang@amd.com>

Add get_vmid_pasid_mapping_info() to amdgpu_gmc_funcs and hook up
the gmc v12_1 implementation, so the vmid -> pasid mapping of an xcc
can be queried.

Selecting the IH VMID LUT bank and reading the LUT are two register
accesses and the callback can be called from interrupt context, so
serialize them with a new vmid_lut_lock.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h | 5 +++++
 drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c  | 1 +
 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c  | 4 ++++
 3 files changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h
index 8f0672ed5b67..91d436a905fd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h
@@ -167,6 +167,9 @@ struct amdgpu_gmc_funcs {
 	/* Change the VMID -> PASID mapping */
 	void (*emit_pasid_mapping)(struct amdgpu_ring *ring, unsigned vmid,
 				   unsigned pasid);
+	/* query the VMID -> PASID mapping of an XCC instance, IRQ-safe */
+	bool (*get_vmid_pasid_mapping_info)(struct amdgpu_device *adev, uint8_t vmid,
+					    uint8_t inst, uint16_t *p_pasid);
 	/* enable/disable PRT support */
 	void (*set_prt)(struct amdgpu_device *adev, bool enable);
 	/* get the pde for a given mc addr */
@@ -298,6 +301,8 @@ struct amdgpu_gmc {
 	u64			private_aperture_end;
 	/* protects concurrent invalidation */
 	spinlock_t		invalidate_lock;
+	/* serializes the IH VMID LUT bank select with the LUT read */
+	spinlock_t		vmid_lut_lock;
 	bool			translate_further;
 	struct kfd_vm_fault_info *vm_fault_info;
 	atomic_t		vm_fault_info_updated;
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
index 0a334207ef0b..61da7369cad1 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
@@ -823,6 +823,7 @@ static int gmc_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 	adev->gfxhub.funcs->init(adev);
 
 	spin_lock_init(&adev->gmc.invalidate_lock);
+	spin_lock_init(&adev->gmc.vmid_lut_lock);
 
 	if (amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(12, 1, 0)) {
 		gmc_v12_1_init_vram_info(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
index 507a9c52ccd1..220fea19ca27 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
@@ -248,6 +248,7 @@ static bool gmc_v12_1_get_vmid_pasid_mapping_info(struct amdgpu_device *adev,
 						  uint8_t vmid, uint8_t inst,
 						  uint16_t *p_pasid)
 {
+	unsigned long flags;
 	uint16_t index;
 
 	if (inst/4)
@@ -255,9 +256,11 @@ static bool gmc_v12_1_get_vmid_pasid_mapping_info(struct amdgpu_device *adev,
 	else
 		index = 0x2 + inst%4;
 
+	spin_lock_irqsave(&adev->gmc.vmid_lut_lock, flags);
 	WREG32(SOC15_REG_OFFSET(OSSSYS, 0, regIH_VMID_LUT_INDEX), index);
 
 	*p_pasid = RREG32(SOC15_REG_OFFSET(OSSSYS, 0, regIH_VMID_0_LUT) + vmid) & 0xffff;
+	spin_unlock_irqrestore(&adev->gmc.vmid_lut_lock, flags);
 
 	return !!(*p_pasid);
 }
@@ -792,6 +795,7 @@ static const struct amdgpu_gmc_funcs gmc_v12_1_gmc_funcs = {
 	.flush_gpu_tlb_pasid = gmc_v12_1_flush_gpu_tlb_pasid,
 	.emit_flush_gpu_tlb = gmc_v12_1_emit_flush_gpu_tlb,
 	.emit_pasid_mapping = gmc_v12_1_emit_pasid_mapping,
+	.get_vmid_pasid_mapping_info = gmc_v12_1_get_vmid_pasid_mapping_info,
 	.get_vm_pde = gmc_v12_1_get_vm_pde,
 	.get_vm_pte = gmc_v12_1_get_vm_pte,
 	.query_mem_partition_mode = &amdgpu_gmc_query_memory_partition,
-- 
2.43.0

