Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5675606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=r9YuKhmX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 575B110ECCF;
	Mon, 28 Dec 2026 02:54:12 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010051.outbound.protection.outlook.com [52.101.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2513310EAEB
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkFThT9sAsZFKUc50Fei0SU4p3e5GPS99FpDzCr6SvOyW0c6ixXDaYgYmLV/1Wp6hPQlxC93/xO8LmYknnVXcNm4BftfeJt1sriAVpWFBeJLvMJKsT5LcpZu1aOJiyI2H1lOxzRKvD+orBHOYVTi51Ssko4BtoJZARDtNUmEZe2Of773NRa8sMuSCnRNVvI2Si3Vc0/29qM+lcP4zvVuY9wuKgtgeJX9EdlGZCL528nEXQn+VkgxUWKRXd5il88vvzNVkdJpwWxkydqjTqwZGl24ol3jR+nxiH1r4K7S+JheWoIAhcDylFnimqvg5cLXntS2laKgTmsr3ddSy9F4RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GWFdx51fnEhfkpu5Vd04KBRU6O7tpU17gLdsHOebxnQ=;
 b=fm7g1gskiQZEGVrMnWi/kkKf1OFnkkRd+OQVOhI+Kz0EgyIyJgjuitHeI1aLrm6Jbxa5W7Wg+DxciRs5Ct67RY5nPcUOVwwOHM2i/d7NM5l6hJcQibNbMz1rYLIQeG4gCZJf2ATncaMEbCpjrWmDoCNvkXlbahRx3YGh/JyhJJQFmAPhS4TPX3p9SKBo8BCzkjG9Ue3MtzxzjVLnADfD5QjkGh6BXPP2MDgfauLWWr3p5wfVgySqvl6H/Ng3jmapL6robESbBHzTHrA5k/S6rEbsOMoCq40v5DNpZWG/aDudTkbPcZEGb0jTmnZBtOJk7/WRBODw9VCg8sfSB6yf3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GWFdx51fnEhfkpu5Vd04KBRU6O7tpU17gLdsHOebxnQ=;
 b=r9YuKhmXt/C42YKtlJ1uuERoBO4RDPh7mzLzmdNQ1jaJyiUAd4Ap0ISDCcRjUEOmnAZ9QBglUDGy0lWX6Sxlp4jI/paeMd14HJX10dM0ViOGxk9cxZnCo3XbCqZQsDbo2F61TE+m/lOXBD2YCnEElZA0p7Eck6rzWIhuYhQzgpQ=
Received: from MW4PR04CA0120.namprd04.prod.outlook.com (2603:10b6:303:83::35)
 by FT1PR12MB777854.namprd12.prod.outlook.com (2603:10b6:170:24::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:02 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::50) by MW4PR04CA0120.outlook.office365.com
 (2603:10b6:303:83::35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:02 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:59 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 20/38] drm/amd/ras: skip empty MCA banks in BERT processor
 sections
Date: Mon, 28 Dec 2026 10:51:18 +0800
Message-ID: <20261228025136.2488454-20-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|FT1PR12MB777854:EE_
X-MS-Office365-Filtering-Correlation-Id: ae5bfbcb-129f-4637-398e-08df648dd42e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|82310400026|23010399003|1800799024|36860700016|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261021135927099003|261021130227099003|261022115727099003|261022075727099003|261021133027099003|261021123027099003|261021121427099003|261022113327099003|261028144727099003|261026130827099003|261022105027099003|261026135527099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: +Fk9YLZLs+kzOgBbgmDH3sj7vfszf4+QvwffiJBF0AU4RBzN7zcdsd0gLPYrkdnkBd9sVxXtQn/7ap9Ohfwf/g2Bavmg1XVT88dDtbEJ2Dt5tPvz5jHGK9VOt/iBU55d3urBuBBrdFnV0NG6OUkgTzRbZVu86kK3xAhCmNu3RqHslv95rB5o2VW7soUt5eEDnWt3eyj4wpCI9D6iWVHeCIcpCu232Q9D9oPJKFXR5g2lah7v1tHykrQlrVH8xnyUc46NZdeb8YeaGScXfE9mlGuxbNkx6o5JI2oxqUcgzEuhJen4iiUHg04n/2zurgaSfNXhuLQ7B9CEMzZ1tO1Nr0Z3bGhnt/+EbESR3qbIYgizKWjqYzZRRF1w1F1+vkQCnh5UDGnCEflTGMvj0/rkBQ8wq4nSR0HnDKmF5mziVgstE8c4ALzjWh+w2pW6V9pFyjQQiTtLdSYWusEqRsSvMpCRQFvZZBxRbuTyJaWZmAmDCGa+RLhYwWKUoysgrd3Hq2XBx1rQyA0l5D7ftWh80Bzaw18zKf5qn8yD/oQIglzNnsSzQCmjchsdMqpl3tvoDb7CB1PGoxeR2SB8pigntwnqlseg0xfYSISzh9UyWPyoIT5EXlpLGnRHjdU6xVYJVP8pQMCB1xdtvJdrIggA8phn436nTR3FV/2OKuS67ra429pCB1xqkkX4Oe9yYWHKmN1Mhn2WJ7gczgLa4rMNZw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021135927099003)(261021130227099003)(261022115727099003)(261022075727099003)(261021133027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261026130827099003)(261022105027099003)(261026135527099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CrHOTQieSeJPtiswtH+QI85ju3e6Gp+SUfnzz0tFKSsS/QRqJqPIYDj8d3pcsdBzQZbvAsxWo7cnN2zjiojyA61FGpbxEei1CilpuXCoZcwjGBwurZnw6+9kKDNZVVojD6fO2fkZ80vMJvY7N2O2YeA7qfOKNtaCVKmwO0iJ48XxCUZabf9DtGY3qHsVYXVrJKQTtAe78ZvZ6YCb93n5q+NAEC7OI215cbede7N4bnXX0h3bciiSk7LWVI72yfZCmWUW6iog5oX8xbR2YpMyVku8yKJaaXP8hQx/B/9nwXjppu7pDkbaCKnd1/xtJZTHXoMgcywDjTKNAlbbaVRAZT/pxNmMGa5nkXXtBkn/kxlHk/kTUNKbI4/yqH5fH48X94n1PgjF6UrnQZs7pcWup4Xlf+trGhQL24D7+x7n6t0rmukZHMekViORlHBczeBR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:02.1484 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae5bfbcb-129f-4637-398e-08df648dd42e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB777854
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

Ignore MCA contexts whose STATUS has no bit set besides Valid, since they
carry no error information.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index cbc5e30834cf..4cf690bf6120 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -37,6 +37,7 @@
 #define CPER_MEM_VALID_ERROR_TYPE      0x4000
 #define RAS_BERT_VALID_FRU_STRING       BIT(1)
 #define RAS_BERT_PROC_CTX_TYPE_MSR      1
+#define RAS_BERT_MCA_STATUS_VAL         BIT_ULL(63)
 
 struct ras_bert_hest_generic_status {
 	u32 block_status;
@@ -370,6 +371,7 @@ static int ras_bert_record_proc_ia_section(struct ras_core_context *ras_core,
 	u8 *section_end;
 	int ctx_count;
 	int err_count;
+	u64 status;
 	int i;
 
 	if (gdata->error_data_length < sizeof(*proc))
@@ -407,6 +409,9 @@ static int ras_bert_record_proc_ia_section(struct ras_core_context *ras_core,
 			goto next_ctx;
 		if (ctx_info->reg_arr_size < sizeof(u64))
 			goto next_ctx;
+		memcpy(&status, ctx_info + 1, sizeof(status));
+		if (!(status & ~RAS_BERT_MCA_STATUS_VAL))
+			goto next_ctx;
 
 		if (ras_mce_check_bank(ras_core, MCE_BANK_TYPE_GPU,
 				       (ctx_info->msr_addr - CPER_SMCA_MC0_STATUS_MSR) /
-- 
2.43.0

