Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53503606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IDLOt/YV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF04C10F2BB;
	Thu, 31 Dec 2026 07:14:49 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012031.outbound.protection.outlook.com
 [40.93.195.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F420C10F2A1
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=viuDPckfuJDMOx1OE8nsHxpdTlyh8H1XNLTNxxTAWAVbvp2eN5wLiZLmjrWuNecyBDzDMn39+0suZxOGIvVMa7ZosDuixgp5xlWqBXIpO2Hzv0mVCGNf86wIjYsa9sUNWxuTLi0fviMo6kHwEDKfIeQjPCqU/MMNZ73/0RiZ8UJa+99VroRJwHr5eW2qtOYtNePVPePpVBPSzuoiEFOvoZLA3tRnhrBwjcYHr3dcyaPAK9dqEguxfqkLTkHxdxJYpYc4w3l3Dp4iHlDp0/LeaoAsl2TbGabYSwV2FLwqE9jkLvgeJ6Krzu2dFhRWDrGHhraYXJAijyrv42O77sRfYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7hrVb3PyALppa35Mp314WGOwXAC46Q0no2eMj37zSFQ=;
 b=YSr4A5QS7nEC+E4JcYzSBGGuwg9L7zjGA2+8uuJNxfP2iNYDt7AiyFTTJIe9p1SjT2AUXFVnlHu9inoj75KMNy9AUXipqMNfgfZNFvA5BtHilPgd7t3UgRRH2f0jRqsmkiCTNbFevysN4xHhev/0XUkRjjTZ9CgfDhJxfivqndQrup3C0xMOWuL407IXHE+7HwRXMTV7p/nhuZ5FiUN+9NOmvbk+huOjNhaCxkoI8qjMJ07Ics3peUSt9U74CHAxtzGBablQOrslFjuPn6yMC10/ABkQbKsak+p2xJTpyN7F2lczHeJElS8XX6qLgJuxCUNELLzTo7uxIz74nOjp9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7hrVb3PyALppa35Mp314WGOwXAC46Q0no2eMj37zSFQ=;
 b=IDLOt/YV/132XRHqrI+mhvliIQC0uM2/7fe7nTD25UMrwXvytKHKWSM3+2seejdFCiHbwXp3LaHXDkhKQG67uUc7hEuHKLHRNnAI5PlG8KEt2YcFYA8OTSU/OO7P/dSn8ruZoMfebiYB/ELTkWaUbJXbsZWaYtiPqvISUm40IoA=
Received: from PH7PR02CA0002.namprd02.prod.outlook.com (2603:10b6:510:33d::33)
 by DS0PR12MB8043.namprd12.prod.outlook.com (2603:10b6:8:14d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:29 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:510:33d:cafe::35) by PH7PR02CA0002.outlook.office365.com
 (2603:10b6:510:33d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B4.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:14:28 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:25 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 27/46] drm/amd/ras: retire the full row for a SOC PA on v15
Date: Thu, 31 Dec 2026 15:11:03 +0800
Message-ID: <20261231071122.3105806-27-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|DS0PR12MB8043:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ab7f7c3-096d-4440-ef5d-08df670db599
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|1800799024|82310400026|23010399003|36860700016|11063799006|56012099006|3023799007|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: L1g+IlGjU16z7iD2jXidl+1eRiNCcmFiggIDYiN5Q7Q70m7Pr6yLHI8c8//OqAVvO/cDOLTv2bqLoKC/wDl868/pBpBC7VJ4wNuAVnmRyTH2xwLOyq1Nb6kIpHMgbrZTvnCpCB3SQCqh2F06KKXf2ABEuIumCcuKT7QE9t13psCAp+HjNMSoiyqo2jNuz18YMgkxM7CbY69vIWZj6yrGwm8ljtflfAgLbGatVstQUA4qkKW7rMi0f3W1IMGnxAAps+/nTw0LkuvzW0sI8J36TFCl7B51Nyqrfnqfk1B2Sf0WadxjuVq62b/bR0YvL+Yj9c1exS8+G6yNk0rJokApCCbYGVOTCJcrjwV5RNfdZp1HRsrGS+E5NuggHV4YibuskZyobOR0ckPmvx5kCiP8Uf1bDndIx5isVuL0FN44EnLSWAf5WOQtpwnWHgbAaQxQ/kn4VtNtbAEHMebYIWks1Imm17QAPqgc0pT7YodvwY9gwBqex3S6P9pYlPXYHw41egxUKHORo5C1PJQGBfQ7fBmwXzCu5gsCjTD7SqWTiyLQ0C3W0OHje09QLosWbPrDxtXjeHqJkWA4MuhH9S7WFZIczO6OD6LLQQA7GAEdTAdT1AO5Pjcnz1VFYVZQOOW5k54ZMUr8XQPEh3GnEW28Ivfe2x9iBspG6Jty696Lhc7Hu4PFfFiLqdDb45IMYaq0VglzMJVZg0aaZ7p5UBNJqw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TZKbxAMiaZ6qJGORSRwzRgmzDhsQx8CcXjTjdG4OBnjJ1wMKddnQ01aOs2+SIIyG8Am2z20PwF+hLHojZcLXmO8ypbvc7kZDpOui8x5R/SLVhdp/t4BGC05AtT0KXmLFWEB6U3TkMOKfSLM2Zv1VGKzJYjHyWEiKCpQm93pBnDhyjpeGVfkg8y/374W6F3+DKUWLpQS9+AbkiYPCMMoSLPV4EZ8SWORCwtxAPI8SKuGRIjRYgdtjD5GaOrTbXzs4v0RFRncu4FSkn0yAuQSmjRcNuY/7RaTWu38+t1AKqz8An9Fjf2476Y9MRNupaZzQ15ejYdMkrGmoij9at8v4Io3UZI4QYXRmXpNoLP2EM6HV+MFbliFctf/d72gM3TXT+wM0+2+WeL5RYqp29dNiA4h5lujSmG2czQIg95dNdONkazNCAqN66Sv7QDduvFiT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:28.8156 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ab7f7c3-096d-4440-ef5d-08df670db599
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8043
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

A record built from a bare SOC PA has no MA or channel, so v15 cannot
look up the row cluster for it and only the single page is retired.

When the v15 NPS conversion gets such a record, convert the PA to its
MA and channel first, then query the row cluster from the MA, so the
whole row is retired.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 51 ++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 97b96797ceec..265bbd1a221b 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -104,6 +104,50 @@ static int umc_v15_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 	return ret;
 }
 
+static int umc_v15_0_soc_pa_to_record(struct ras_core_context *ras_core,
+				      u64 soc_pa,
+				      struct eeprom_umc_record *record,
+				      u32 nps)
+{
+	struct ras_ta_addr_input addr_in;
+	struct ras_ta_addr_output pa_out;
+	struct device_system_info dev_info = {0};
+	int ret;
+
+	memset(&addr_in, 0, sizeof(addr_in));
+	memset(&pa_out, 0, sizeof(pa_out));
+	ras_core_get_device_system_info(ras_core, &dev_info);
+
+	addr_in.pa_in = soc_pa;
+	addr_in.nps_in = nps;
+	addr_in.nps_out = nps;
+	addr_in.para.socket_id = dev_info.socket_id;
+	addr_in.addr_type = RAS_TA_ADDR_PA;
+	ret = ras_psp_query_address2(ras_core, &addr_in, &pa_out);
+	if (ret)
+		return ret;
+
+	/* A PA query returns no row cluster, so expand it from the MA. */
+	memset(&addr_in, 0, sizeof(addr_in));
+	addr_in.ma = pa_out.ma;
+	addr_in.nps_out = nps;
+	addr_in.para.ch_idx = pa_out.para.ch_idx;
+	addr_in.para.node_inst = pa_out.para.node_inst;
+	addr_in.para.socket_id = dev_info.socket_id;
+	addr_in.addr_type = RAS_TA_ADDR_MA_CH_IDX;
+	ret = ras_psp_query_address2(ras_core, &addr_in, record->addr_out);
+	if (ret)
+		return ret;
+
+	record->address = pa_out.ma;
+	record->cur_nps = nps;
+	record->cur_nps_pa_flip_mask = 0;
+	record->cur_nps_retired_row_pfn =
+		RAS_ADDR_TO_PFN(record->addr_out->pa_out);
+
+	return 0;
+}
+
 static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_core,
 		struct eeprom_umc_record *record, uint32_t nps)
 {
@@ -118,6 +162,13 @@ static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_co
 	if (!record || !record->addr_out || !record->addr_out->row_cluster)
 		return -EINVAL;
 
+	/* A record holding only a SOC PA has no MA or channel yet. */
+	if (!record->cur_nps && !record->address && !record->ipid &&
+	    record->cur_nps_retired_row_pfn)
+		return umc_v15_0_soc_pa_to_record(ras_core,
+				RAS_PFN_TO_ADDR(record->cur_nps_retired_row_pfn),
+				record, nps);
+
 	memset(&addr_in, 0, sizeof(addr_in));
 	ras_core_get_device_system_info(ras_core, &dev_info);
 
-- 
2.43.0

