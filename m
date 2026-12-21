Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A64606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Sf4oiV4d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6490210E862;
	Mon, 21 Dec 2026 06:49:32 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010007.outbound.protection.outlook.com [52.101.46.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C97610E5E8
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rO8VA/9uAcDZoC9IcVohWLy+QivRZxgfWficvG/OksOlPc8WSS0D5GLzyGQfxIJhWme/E6hI9QQgp5bGL5736gfkMM7frHumMZRW2zr/u+36FlHYOMmJPEI6EwPtIsEDXCpG2es9t96ALgoQ1SzQH1c8lwU9t35V1s3Rd5+FXfiOYTgSkdME7mXfI1mEcs6pR3JczAgqLKhbpZ+7dNap6byzQ2aipmHDdmSIBjV/xUv8t3miuD4dXMuzlQiqNfSoEySTw7XJN+rfZSX6Q095V8ByoycwULsbIFC/7FJkeg9RiSi/OBS6sBoFJQr4iIBp7hexLS72pt9t+jmE5DDHPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P31SXrKHIoXGcbsTV7XF0c4vMER3AARSEAodUM5r2yM=;
 b=eULRltoKW/s/xseqxrYuaq8+3ltu7LkPkyL6Gou5bcN/2gtEX61a06BPgcUUfLPEasFkXCKUZ3p2AgbxcCpOeKS1Qd/+ATLjFWDul9pJC+LJYcomdeJGdJ0ikQxdpDSuoTpejLLp3ilhgDTR3UuPidbxRqdB57dARwgaZ2oa0h1dhKk0IbOiupgfCPSmOaqUo3be3oOW2IjoyWV6+TgZ93HFb7C1vWGs2aaLJPbWVisySLsZnGnX2dXYAZKw2Uu//KXAAWAMsKu94vr2oIf1DfLHubeFa3efLBTff7RoTiLEVgRtpOvaSGpX2jKPPMkKyI8kkTJztCghqp03d2t4TQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P31SXrKHIoXGcbsTV7XF0c4vMER3AARSEAodUM5r2yM=;
 b=Sf4oiV4dfTFRpUGUhcrWiQMP0oeoXt9VnebmhchoPii1vfdVAol3yismKEsIFqehRH7E34RA+RcgVlMYCsqIlMTC5nJL3VClRCxVicsIK3ImMPoJQCrWyd1aHk0IC9P2cuRwPC0+cWMpWUrYKSy+HGdIz+KzzeAIUyLW4Mlzl3k=
Received: from DM6PR03CA0087.namprd03.prod.outlook.com (2603:10b6:5:333::20)
 by CY3PR12MB9607.namprd12.prod.outlook.com (2603:10b6:930:103::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:20 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:5:333:cafe::21) by DM6PR03CA0087.outlook.office365.com
 (2603:10b6:5:333::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:20 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:18 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>
Subject: [PATCH 16/30] drm/amdgpu: Handle gfx ras rlc poison consumption for
 gfx v12_1_0
Date: Mon, 21 Dec 2026 14:47:48 +0800
Message-ID: <20261221064803.1501415-16-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|CY3PR12MB9607:EE_
X-MS-Office365-Filtering-Correlation-Id: c68eb27b-1345-4fd8-87e5-08df5f2e8a79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: WIlRoHqtWlm4Anv1OwJOG3RRuwtDbYV4Yb1+4sH3z9T4KzSwzze7l+Hk0Qmgun9rV48WrLNcuaXxZqqNLeCZl8+36uOFSiJnbzFYpR7l3c7r47N309bxsOE8vScVLsmJW99epoObTFLwyUtt8AZNV8If17V3iI8mHz+gGf62k6hFncjABYcBWiU5ZSgSkaLAHILdPVU2XkcycgnAkgOzrK3gFV5rXVjOFU1piwQnDEzC9cn2fWFKNBr/slw0gojiU2qKIR9d6EUjsS+uXgWoRETLWspAbzm//MtEbvlT3cFAWhtqR+k/POOclUtYOZoL8+qot7gNGb7rsmUT57aus7s4Xg6F2gjh5Ctiskp97vzNeUZ2B0SBX9POVXSpEAHkJsrFBHIiGItx2dQIQermj/MrsI/FnPdAQM9lmhUH8jlt1Nio12koSb2l25HFGQ5FhKIa7xcMn9cSKr8LXpIeUONX9AaWUBbPtFzrz7wskmEjYPndKbtQOpwX9+0AmUxtEUmLHw02okxognFINzJoOH/W1YkY2619zWKXd2SyBwveUuPS3mJW08uGCIvYd5hjrNgTDfXuKE0IGXVMpITgEYLTpCzKDETa/ZTrExzOIQPhRrxfRCUtSiKVdDou9jsniJzYLVrmXEIjI4LR/iI5bm1tYbZuCy7hcNSDo6jpg0u7BYUuG/Mw/7pSwEzeKEqe5e08ZgKcuyHFcQPbHNTgNQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WrdneGBzJXloAlS9lrI8wDeRVovOrUHzkkzjmQV2ohSyMFwjgHV806sxdzJtuKp8zv30chZ6CYDG4kYeUK9yFLUo8WaQYVImcthSDl1rrblzOwVrczfnXm0sdsR+OmsX2XmBfMU4Au54gE6IPAvpoVk6hIXuV4WCmesT7ejCG1SCsR7mkIBmvJk0Npb4ySLgTZnbgGwnscBQgM0RFwo8q6/JvpE9TfsA31hZM0LL51dwac9nPs9yDAGiUnrvrEEczkSSPFRe4raHZ6IecaPC7/LbFmOGLXCZvX4q8vN4vEYL4EF+17lOzt3g7jCZZJJ2gmWSg9AGazAlOQ2WJ50cFAxa2NiNxrsx7VOC5MGLY84e1tdIHloD1OCb0qDCtCVI9rdsfVk6cHRY9Py4LZBZ8QCpSuKH3a1Q6Rg3I+0oy+6bo3laMaZA1sJs61q+LvkA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:20.5455 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c68eb27b-1345-4fd8-87e5-08df5f2e8a79
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9607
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

SE FED keeps RLC_RLCS_FED_STATUS set, while the SDMA FED source is
only visible in RLC_RLCS_FED_RESP. Check FED_STATUS first and fall
back to FED_RESP to identify the poison source.

The IV of SE FED carries no pasid, ContextID0[15:0] is the bitmap of
the consuming vmids. Resolve each vmid to a pasid with the gmc
callback and pass it to KFD, so the consuming process is signaled.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 48 ++++++++++++++++++++------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 5d8dce7a727d..af888c642f15 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -3690,32 +3690,58 @@ static int gfx_v12_1_rlc_poison_irq(struct amdgpu_device *adev,
 				  struct amdgpu_iv_entry *entry)
 {
 	uint32_t rlc_fed_resp;
+	uint32_t rlc_fed_status;
 	uint32_t ras_blk = RAS_BLOCK_ID__GFX;
 	struct amdgpu_ras_poison_info poison = {0};
 	struct ras_ih_info ih_info = {0};
 	bool kfd_handled = false;
-	int xcc_id;
+	unsigned long vmid_mask;
+	uint16_t pasid;
+	int xcc_id, vmid;
 
 	xcc_id = gfx_v12_1_ih_to_xcc_inst(adev, entry->node_id);
 	if (xcc_id < 0)
 		return -EINVAL;
 
-	rlc_fed_resp =
-		RREG32_SOC15(GC, GET_INST(GC, xcc_id), regRLC_RLCS_FED_RESP);
-	if (!rlc_fed_resp)
-		return 0;
+	rlc_fed_status =
+		RREG32_SOC15(GC, GET_INST(GC, xcc_id), regRLC_RLCS_FED_STATUS);
+
+	if (!rlc_fed_status) {
+		rlc_fed_resp =
+			RREG32_SOC15(GC, GET_INST(GC, xcc_id), regRLC_RLCS_FED_RESP);
+
+		if (!rlc_fed_resp)
+			return 0;
 
-	if (REG_GET_FIELD(rlc_fed_resp, RLC_RLCS_FED_RESP, SDMA0_FED_ACK) ||
-	    REG_GET_FIELD(rlc_fed_resp, RLC_RLCS_FED_RESP, SDMA1_FED_ACK))
-		ras_blk = RAS_BLOCK_ID__SDMA;
+		if (REG_GET_FIELD(rlc_fed_resp, RLC_RLCS_FED_RESP, SDMA0_FED_ACK) ||
+			REG_GET_FIELD(rlc_fed_resp, RLC_RLCS_FED_RESP, SDMA1_FED_ACK))
+			ras_blk = RAS_BLOCK_ID__SDMA;
+	} else {
+		if (REG_GET_FIELD(rlc_fed_status, RLC_RLCS_FED_STATUS, SDMA0_FED_ERR) ||
+			REG_GET_FIELD(rlc_fed_status, RLC_RLCS_FED_STATUS, SDMA1_FED_ERR))
+			ras_blk = RAS_BLOCK_ID__SDMA;
+	}
 
 	dev_warn(adev->dev, "RLC %d FED IRQ\n", ras_blk);
 
 	poison.xcc_mask = BIT(xcc_id);
 	poison.block = ras_blk;
-	if (entry->pasid &&
-	    !amdgpu_amdkfd_process_poison_consumption(adev, entry, &poison))
-		kfd_handled = true;
+	if (entry->pasid) {
+		if (!amdgpu_amdkfd_process_poison_consumption(adev, entry, &poison))
+			kfd_handled = true;
+	} else if (adev->gmc.gmc_funcs->get_vmid_pasid_mapping_info) {
+		/* SE FED carries no IV PASID; ContextID0[15:0] is the bitmap of consuming VMIDs */
+		vmid_mask = entry->src_data[0] & GENMASK(AMDGPU_NUM_VMID - 1, 0);
+		for_each_set_bit(vmid, &vmid_mask, AMDGPU_NUM_VMID) {
+			if (!adev->gmc.gmc_funcs->get_vmid_pasid_mapping_info(adev, vmid,
+						GET_INST(GC, xcc_id), &pasid))
+				continue;
+
+			poison.pasid = pasid;
+			if (!amdgpu_amdkfd_process_poison_consumption(adev, entry, &poison))
+				kfd_handled = true;
+		}
+	}
 
 	if (!kfd_handled) {
 		ih_info.block = ras_blk;
-- 
2.43.0

