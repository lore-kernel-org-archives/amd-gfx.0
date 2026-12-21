Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4B7606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MJu5Ap08
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D380D10F6DE;
	Mon, 21 Dec 2026 14:40:34 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011033.outbound.protection.outlook.com [40.107.208.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A18710F6DB
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:40:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LmU97T4hfcrvPwtY4IerBGkYbDu4Mw1B5GPFRt5Dp+QeXJg7kNsZQJbnqWMLHQSzmuPb1Wrd2i77E5D2D6NoRZ/o2E/XjrOU5TLQ/W454lts3gb+6e3o0hFIg5Ntg85f92L/xulNp5pp28sZmPU0iUwQYm3ysBrED+cyuLV/HnxxgTkRQNfQ4UGnbWE/uD9oWtNr5o+wm0EQlNC/JklYiu9/pZqZCBMOLYKSqa2UtGjnhGu3S1Pi3UQMSxHhELQrH9wxwMpt6xzCrfslkmpNDDeb2J4W1Gky7bWM7mJvsEnaBE5yYSjiK67mfwOY40913rNffGGZCzftYf1gOtVCXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v/f5DyyTyWN9CXXh+mYwlK+yZS/mELP/rcn6W4rTue4=;
 b=S1GfoPn/3Q6IxrpkZFosBmr7NkYm5yefFFaZNMEMSSWOaedwALp5GdjSNGufbb0+R3ETRqTou0Ju7AW5FttlHXziCP2pgjgDmyn7zcbmVuZ7IPXIxtfVkgdDCah6Sb01pu56bbM1wEA3nrp5HHFRh9PT2yTErDY1xMBp9dhJ4XADCym/OtD/RMK3UoOp4ZGzRpSzR32KWCRU2jSQ8tlkcw1mCrq5HIhqx7/BAY2CFW1ILZKr0qyP6cZQLJfMFlpMbfi263ybvQWMyL8KJg2pI5bcCLoSPteUFidUcDdBKGdboWMJA7sgSXJQ/uBD9pudcWBuG0RtgNzu8BqGdJCkyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v/f5DyyTyWN9CXXh+mYwlK+yZS/mELP/rcn6W4rTue4=;
 b=MJu5Ap088zAGUQixII0d7QA3g56HC0D9LC0+8GJV/XybPhDKihf0t2N4QUR5zhO3iQEoox2KjaIivzRoA2ZOUxVtUOuTpsTGqoSBAgdOXzi73lLSdOzLffKgjXKfZ9Qh4P6hVe8aW3/yxmlDVeSx71SVOIZupsdM8oVSzmdPHdU=
Received: from MW4PR03CA0118.namprd03.prod.outlook.com (2603:10b6:303:b7::33)
 by IA1PR12MB7637.namprd12.prod.outlook.com (2603:10b6:208:427::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:40:25 +0000
Received: from EA8PEPF00000007.namprd05.prod.outlook.com
 (2603:10b6:303:b7:cafe::64) by MW4PR03CA0118.outlook.office365.com
 (2603:10b6:303:b7::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 14:40:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF00000007.mail.protection.outlook.com (10.167.249.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 14:40:20 +0000
Received: from mkmvskvorts01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 08:40:18 -0600
From: Victor Skvortsov <victor.skvortsov@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <lijo.lazar@amd.com>, <Yifan.Zha@amd.com>
CC: Victor Skvortsov <victor.skvortsov@amd.com>
Subject: [PATCH 3/5] drm/amd/pm: Use GetEnabledSmuFeaturesSelect for smu_v15
 VFs
Date: Mon, 21 Dec 2026 09:39:43 -0500
Message-ID: <20261221143945.8453-3-victor.skvortsov@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221143945.8453-1-victor.skvortsov@amd.com>
References: <20261221143945.8453-1-victor.skvortsov@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000007:EE_|IA1PR12MB7637:EE_
X-MS-Office365-Filtering-Correlation-Id: 562055db-91d2-475f-c8a4-08df5f7056e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: TvAdYlj5KnyASEW9vV21TL7m2a/Yq2ATf0cqmJt6PvGzpSLODa1DObigeumXnBOb+Vy2Z0f576/k2m2uPC2JxFay0jzoP0/0VLhO8Ax7bkuC5NHNYD1fH659qjFzrp6brSf746I1YHEo6jsvnWN25B3fwNb8PtLEZgN6rMtLm/yplIY2zQUWp1tKMgQa08oWeNatEW7wdxfRAt5wceKyXhoydv8nTDyXqZGi5pOaK4rjpF4m1H50DTIMJBmQH+kUYL/dLrCQEi+pU5UUvR9L4NU7lrTU6QPIbazPCAmcDPFy9ifX+AOP60CM7MPlFzIKvcdyDbWV5lb9XqYkQx5ViRGtYEcUndUUXUA2qVqme13ZzArJfJCRJr6mYNdTZ+YbRyEFDZQgR9iwiiZxwG1AAtRfHdMwdzKP9ty1pPZ0iQ19NCEaJp4jUmfbFDpSMML8xhyhwSn4djeK2jVAGeb0KhHAsjIlboJHxh43/2PisC1lEu13elUUpLJ18Jk9hrEdFQcdVZNKzSxhaFIgr7qSfVJl58ImOX5Y32NCxDiy5AyqVZpwCa2Tm8Y3l5NpU46CP7UmxuEy8ZKvNklW0topgJPLCbYWN2TqsEnd1vUqUW0DzKcd8+evdBNB0JkkyotHkp5OIl1Xeh7/e5MSh2kKRfjfmNpFYUUoqZS9SQITm5zKPzQhrrIm6K70Lv09/mMW8Y81rpjNZ6mUCQf9/EoZTA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YZjk4VkdDojmV9XkTzUnflpnNj4c4XdmASyXvFdVxR0wRmcqGeekiymmUcF2/S1pCspfpTZPfGE8VDuRYDQVmrqOOp/ZtZfrbdNUPfA8hGf1+aYVO0Ujylf2zkyOJUmckphnC9e9zYNDIHsUueQH2Eh/saFLK+osfqbk2ee0D9NWi8NVEFLLof3hgNpiDh1AwH7TFTaGm8oOKsZjsEjnbHK83udKrUt1FedjGyMlu9D4dw1xMUoY7dJnM+g1EXltZp7Xrj1LiShM5/qYImxAWmuWbNxCTGG7mgJRctyKDsMDCC7yFP3WgYSplHXjPtSQd+gDlahtZ1gAGfh4eNeIACJJUhgxSIAKSxkGQlpBDpqNgGU/3fG1oKZUd6jhmrx49Tt+rVomBUi1NoC/iWhjQClAI8pmjUncbxrkVAcq/hwKTlQjUS73Qe01usdfSLHJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:40:20.7293 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 562055db-91d2-475f-c8a4-08df5f7056e3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000007.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7637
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

The arg register selects the bitset PMFW returns.
0 -> bits 0..31
1 -> bits 32..63
...
etc

Signed-off-by: Victor Skvortsov <victor.skvortsov@amd.com>
---
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c  | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index af86c882a0c7..330e9603e14e 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -1479,17 +1479,27 @@ static int smu_v15_0_8_get_enabled_mask(struct smu_context *smu,
 {
 	uint32_t out[2];
 	int ret;
+	int i;
 
 	if (!feature_mask)
 		return -EINVAL;
 
-	ret = smu_cmn_send_smc_msg_with_params(smu,
-					       SMU_MSG_GetEnabledSmuFeatures,
-					       NULL, 0,
-					       out, ARRAY_SIZE(out));
-
-	if (ret)
-		return ret;
+	if (amdgpu_sriov_vf(smu->adev)) {
+		for (i = 0; i < ARRAY_SIZE(out); i++) {
+			ret = smu_cmn_send_smc_msg_with_param(smu,
+					SMU_MSG_GetEnabledSmuFeaturesSelect,
+					i, &out[i]);
+			if (ret)
+				return ret;
+		}
+	} else {
+		ret = smu_cmn_send_smc_msg_with_params(smu,
+						       SMU_MSG_GetEnabledSmuFeatures,
+						       NULL, 0,
+						       out, ARRAY_SIZE(out));
+		if (ret)
+			return ret;
+	}
 
 	smu_feature_bits_from_arr32(feature_mask, out, SMU_FEATURE_NUM_DEFAULT);
 
-- 
2.34.1

