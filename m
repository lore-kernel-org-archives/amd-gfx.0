Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E1606AF3F
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mUFtitb2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C72D10EE3E;
	Mon, 21 Dec 2026 18:59:00 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011016.outbound.protection.outlook.com [40.107.208.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86A8610EE3E
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 18:58:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oEz+5ylGAaRmKJjj/fesyEZbkpSoP0et4N7u93vM7aj7uZmKuH86Mrmwe4Trg7cEpYEa7EN2YUm3tVScBycPsdnPAYZXX4obgWElIw5YfLIUY7sA63/3/dQ0CJNG6ERs+KdGurqYPUAABqdPs7n+YzuNiOdNkzm6AeE2l6nII0YEgn8IeUbrFm1HYbOFwc0NFDP/56op0kGbnWPaGGqJlWWmyDc6jdPNQSrfHX7c/nUw62bOmtmvo1b1IFf0+DLQov73P4mwgUi7qJEXOwjfPQYmDAHH+bFMb9LQu9ypa5lqx+m51iV6SxHfYNPWOb1JHG6lomRIwlJr39TKQ/pdWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=clWb2nuIgXmp8xcwuO0owwbuGREQMciA0Nu2V1ewPMg=;
 b=bJm2sa4vjWdOen/vPEh1ZHwvc454hwkRcV7REPauFcjWXq3mULVWoNJ13cCR6tO0TUPrxR1gymjOzZLMn/iEtXp7LSO/b2TmECaX1nxezQO0e6kuEWm7ZQeSsCLY8prGzw3RRhTZsyr95oao2tRV4TBc4NO1ZFq5NTd2xjKtRybl14ZX9ZapxSpGiAtW3K5xJ4lo2LghTK8D1CaWAZN1C5lnUTsZubSXOYeUTpVhlatrp58MpR+TKaCEJX1jkeK1kSkk3klWr4/Wv75uY8rri9eO4RAYd7Ljo2C8T5yVeUuAUwkNElpl08QkbBKuq9loTbyFqjrN0K72BwcmcVeo9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=clWb2nuIgXmp8xcwuO0owwbuGREQMciA0Nu2V1ewPMg=;
 b=mUFtitb21qfYxbk1rODLsyovfYrPRp4kSr7n4CE4qqhfbNxnmA03hMTOqlKg1AT0CEm8+Bqh/Rb4gzR0v9ZdQ5p8MbdFJw4vE3eXebWIAGVski0ka9CDZziimvImVYHkSofwAL4hQhXJ8YDCa0oXwb0HS+oKtdPhWAqKPjRxSeg=
Received: from PH8PR07CA0007.namprd07.prod.outlook.com (2603:10b6:510:2cd::23)
 by CH3PR12MB7665.namprd12.prod.outlook.com (2603:10b6:610:14a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 18:58:40 +0000
Received: from PH2PEPF00048914.namprd05.prod.outlook.com
 (2603:10b6:510:2cd:cafe::2a) by PH8PR07CA0007.outlook.office365.com
 (2603:10b6:510:2cd::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 18:58:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH2PEPF00048914.mail.protection.outlook.com (10.167.243.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 18:58:39 +0000
Received: from tuf-amd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 12:58:36 -0600
From: Apurv Mishra <Apurv.Mishra@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Philip.Yang@amd.com>, Apurv Mishra <Apurv.Mishra@amd.com>
Subject: [PATCH] drm/amdkfd: Zero hole pages migrated into a reused svm_bo
Date: Mon, 21 Dec 2026 13:57:45 -0500
Message-ID: <20261221185745.942404-1-Apurv.Mishra@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048914:EE_|CH3PR12MB7665:EE_
X-MS-Office365-Filtering-Correlation-Id: 28222cb3-90f6-4f59-a112-08df5f946ccb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: GjlqbIi4w7UT9eb5Ku3DMCH8us5TI9lPJoXlVMVGzqszYQX9J7udVf+h50bvOgjjB/dvnL0Vw5Yias79atByuMUwyRW5LZeXatGFMoesFiHk/KAauc+FBv9A831uVNZnwbOO/rytH65jwRD822XAbIJFIZxaMT48jeuc6Mr74cHPuuVd57xasreTRFQ7PoiPYuIQ/nf1+gIaeJONEFoe+gKgaw0+247AWwG1tUOI8dx7g9YLyUmaHhhe8cuH7L/wGOPmASpDnwSy+MhktUXPGTl4rfnLN1tOLGOvFiUFKlSyropzMk68e0EBWScNtHLDdmVfWC5RQo70wMKlOO0NjUbpOk86K+9AQh0XFNoxeIp1HKmikWsyV5pRqfnKz6LBYQbzFsIHULj/3rWRvXDl1YdNPMc4FqhHLLzqrC9Sefn+nO77rFF5yNB0igm0oGcVQIHkwzQNSy+mSE5bpKshMV8szydUIwzKOkdAlencSEed0SpMacX1AauBmBgGTbiTcEgneWYwlfFTOCaX2sSEwR3e6eSwI5N2OruXqjlxEyQ+6KxcL7bl+pnLUn2KlaiAWA/AfephavISMBb/E7D0RYsgxVlarED30HoxSzhGBaHFMM6lIa2jYeVRT/MnjgFlU5Fqpva+WyJZWfGVBaKhwirBDRIwlnGO/WTy9456WPS7NQzTEWEqwNAXf57TdizaTE33oCkru9v7+tBhB+4Htw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DKuzlkcE/Au7DdO01DMm+K4TranNaGgF/1Z2/p/5dlVractwubBEvlK2BancNyE4LZnRcAUrunr+lRG4etfTsPBMtwUHcViZmVW+Jcj2iAphKOxclHKCf3kf+dv250Mtmij18pHy0HdxiI7RcwzdBoe6CED0DBn/j4UoPWO00s0LZXZC4GBwV4JKMkZub2zXwEj93kq+2d7TsyUJYeIPmegILVGfSHELlVNMOhaQHkXZ5W+rFmugHsaCp0LF81mwK7wx98ufxl01v3PRcOO9UBQix576C58RLal9Ixi/Xuk4PL7oWRW2Q2TRnw6HTsruJESQTDErtZSFvmnZPXKqT255q1detkeOhUJBo0NFb9XD4Svbc1OTPlf7eFQQ2BvQxpbWWlMnawwozSxo9S3Xtzsm+BFdctXWQcyxVTkzRUiEq5NUcsD9GvdKSNXA/ZSL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 18:58:39.3867 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28222cb3-90f6-4f59-a112-08df5f946ccb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH2PEPF00048914.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7665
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

svm_migrate_copy_to_vram() does not copy hole pages (MIGRATE set, no
source page: pte_none or the zero page) and relies on the svm_bo having
been cleared at allocation. When the range still holds its svm_bo
(svm_range_validate_svm_bo() reuses it while ttm_res is set), the VRAM
page of a hole keeps whatever it held before.

This happens after MADV_DONTNEED on a range that was in VRAM: the zap
frees the device pages but the range keeps its svm_bo, actual_loc and
vram_pages, so the next GPU fault migrates the now empty pages back into
the old VRAM. GPU and CPU then read the data from before MADV_DONTNEED
instead of zeros. With XNACK and device ASan, the shadow memory takes
this path and stale shadow bytes are reported as unknown-crash or
missed overflows.

Copy hole pages from the zero page so they read as zero like untouched
anonymous memory.

Signed-off-by: Apurv Mishra <Apurv.Mishra@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 18652ecc0eb9..de3ffeb14bba 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -315,6 +315,13 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 				svm_migrate_get_vram_page(prange, migrate->dst[i]);
 				migrate->dst[i] = migrate_pfn(migrate->dst[i]);
 				mpages++;
+				/*
+				 * A hole has no source page, but the VRAM page of a
+				 * reused svm_bo still holds old data. Copy from the zero
+				 * page so it reads as zero like untouched memory.
+				 */
+				if (!spage)
+					spage = ZERO_PAGE(0);
 			}
 		}
 		if (spage && !is_zone_device_page(spage)) {
-- 
2.43.0

