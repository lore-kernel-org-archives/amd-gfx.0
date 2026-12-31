Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C780F606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TqAZQKCx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F72710F29A;
	Thu, 31 Dec 2026 07:14:27 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011055.outbound.protection.outlook.com [52.101.62.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4724B10F288
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q2HxtkUkv7x125k7CGakFJpIFzI9WHmSOJrx8pNV+KeEp02ebBy9i11INO9TIG68shn9bANH6rtzXtzKd02LUr+ozCd7lpcmFya7/atcf3yCDL7mkDo4e4gByyozWhEy8FOllCGySDubCIPE2TV594YCtdbbtDNjYJjpA3nIA3SWlF8QN/s3b/w2cmDCS9dfdFmGr5dU71hZ55nL2eAbwN3CDvfbiOD/9SX2HUcTK43IJJ17eCJ6SiHY2Zh0EPNn0AIHECXj+kI+ckmOQHOlVtLzkgCSMGAepYOUR/vB2LB4f8ku8Sg9Wq8U0KoUBA10Cqe3gnd4SGwGZfI7jF8ceA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wxYPPzXzTHGdO3THhj+m9HBmi+sGDgPEXlyAtNGZ148=;
 b=BCuwo/TSieyAo3Z2dGJZ/A9PgCe3APHQRqXJWBAOwo6HKyGParZoT++enUBPDAAgD4jkww0/BSVDm6asP9Gv4CFdJx8JEyUl4i+m6jc2Bvu+hYuriDCzFuSOvo1dGFWpk2K7qZHGDNsdXC4IE6n9CRyAkoEKZkIHn8Gk41QSX4imKMuoTrawdVMxpARTEffGTZ7xneuS0dMl9W8Pfk8+ewEG9o/metRdoCyBSRJZcbZMmhxHqtmpByMOBrg2cyqdrdRIHs220td/gFGHcq3C8+57A2hywtSpytdsFc7YUohGEH7/J+0PbseMsQMPTU26YHIuHJY2X748RUQXShUeqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wxYPPzXzTHGdO3THhj+m9HBmi+sGDgPEXlyAtNGZ148=;
 b=TqAZQKCx+hbW9dTfVXlkhFkeET6xHf92492wtt3fcxWqcMi2IrK432LJETUYB/waKy15qnk87t/stVnTiDh01JGkNwIvMkntxy+BL0cLThCPX+pH3mJIB/C3CiLys0rgap47Jpea37/W7ypj5KL3+jTHH/GhRFtqcgfc8X6jS54=
Received: from PH8PR02CA0038.namprd02.prod.outlook.com (2603:10b6:510:2da::10)
 by SJ5PPF000ACABD1.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::984) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:14 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::96) by PH8PR02CA0038.outlook.office365.com
 (2603:10b6:510:2da::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:14 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:08 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 19/46] drm/amd/ras: skip FRU text decode for aggregated ACA v5
 banks
Date: Thu, 31 Dec 2026 15:10:55 +0800
Message-ID: <20261231071122.3105806-19-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|SJ5PPF000ACABD1:EE_
X-MS-Office365-Filtering-Correlation-Id: e4226ed8-5f02-45d1-a362-08df670dacdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: w6NZFlX0ysSjwCGkUCyLUWIlU3qYUJqRQwyNwM4Tog03Q3qCljOZcSi3JCvVTs/pj3gFN4nlHbLGM5MiZBf7cDE9yIHzrnd6k7oZT25F7IBJwUIkfCE6vrHLYQDJHVbTXybcbG8GPCiwBYWB3DHWNBQTnjUF3U0+M6kuS/tXOEDJmkDKJsa4IxKJ9pqM0C6ng9lv1w/25cTL8HE0tL75cbgWWozCKioFKIL2Wc6puAX/tkFKDqoSSRVsC0lEtjr5dVIM+FcurLdoBNAD0b0tFG57nt5OzoEwc45fe4YVqzLvDVzgu97h0dUAhmLJ8qJYt29X8B1zNK1U3N8rkfvAEvs56nd71+ngfCJsa3m7mzK4iUus7yN/eiewGM9eVwvFKaejIFWX6IHVdKiANm4UHgTEeWvK0I61bPWW/BN1eX3uDPVm3ws7oM8xzgl3RKOxE28gg0jCiE9i3kcp6oCIUxsmQnILrv7caEWX+5Ptt5lKKQGtpiDCLrrilhv/e3bigdyi+7KQoqe/gXEqm7qxofh/7nz/3Ek20JI6EVuWXV8Cc1FUy1/E4yjWS1iKvftcSlXws8Gk0HTzT1vNMSASyDF+eAStFiVoJeaUBh23ndghnmm/QdmoTUABsGRYkPBApp7GdMUqStd618XKHMrtzsMXD0uE+xsKQhsMm8ix4/paDQmgP6sml+xxmAfA4oZqJ+zxBFoGWXmRa3UKKq3EtQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b9cG9vkD7byGZxpy+3YoyW2BGmaRH4sxealpOVoOq1dh5kR69D8HsROslLgLSuib7KNUXA6Z8tSwEElySkdQ/RGy6PEh/hlMBrJVY/dW3WUbfdy86TjHi6glwYo2lV8TMwQczncy4Hh/D5KPFjeY5DG5+WnHq413L5lkQAoG3C3ytYPvHIQfG6YkOxn5Y56eGpdcRj/LjGHzafXluRjXH7bCATmgHTzyXdxsj44EqQBliOX421sTzts2b0NuuZLBeA3Vyf/2GFXXlr6dbBc800bPqM5KVc5f1ZseIOPXWfz9TgCGZH3uj0YOaSvgEKu/0YJXwD6M23ZTgJsz+2v52Bb33F7++ZBaCZmztbPEDbC+EiQW+UzoQwxiDOrbUC6wxbG0jfKYZi91g+G1TKH1Qmk3CT3/XoDH0SzcBayUsuxFOtw7TGMDRF0KItsJX9So
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:14.1594 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4226ed8-5f02-45d1-a362-08df670dacdd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF000ACABD1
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

Aggregated GFX MCA banks carry the original GFX syndrome and IPID in
SYND1/SYND2 rather than FRU text, so using them as the CPER FRU text
produces garbage. Skip the FRU text decode for those banks.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Stanley.Yang <Stanley.Yang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c      | 20 +++++++++++++-------
 drivers/gpu/drm/amd/ras/core/aca_v5_0.h      |  1 +
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c |  2 +-
 3 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index eabc2f4ef90a..ebea1738e543 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -90,18 +90,24 @@ static struct ras_aca_hwip_v5 aca_hwip_maps[] = {
  * type in SYND2[7:0] (GFX MCA Decode with MP5 Aggregation); count them against
  * the GFX block, or the SDMA block for SDMA in an XCD.
  */
-static bool aca_get_aggr_bank_hwip(const u64 *regs, enum aca_ecc_hwip *hwip)
+bool aca_v5_0_is_aggr_bank(const u64 *regs)
 {
 	u64 ipid = regs[ACA_REG_IDX__IPID];
 	u64 status = regs[ACA_REG_IDX__STATUS];
-	u32 instidlo = ACA_V5_REG_IPID_INSTANCEIDLO(ipid);
+
+	return ACA_V5_REG_IPID_HARDWAREID(ipid) == ACA_MP5_HWID &&
+	       ACA_V5_REG_IPID_ACATYPE(ipid) == ACA_MP5_ACATYPE &&
+	       ACA_V5_REG_STATUS_ERRORCODEEXT(status) == ACA_AGGR_ERRCODEEXT &&
+	       ACA_V5_REG_STATUS_SYNDV(status) &&
+	       (regs[ACA_REG_IDX__SYND] & 0xffff) == ACA_AGGR_SYND_CODE;
+}
+
+static bool aca_get_aggr_bank_hwip(const u64 *regs, enum aca_ecc_hwip *hwip)
+{
+	u32 instidlo = ACA_V5_REG_IPID_INSTANCEIDLO(regs[ACA_REG_IDX__IPID]);
 	bool xcd;
 
-	if (ACA_V5_REG_IPID_HARDWAREID(ipid) != ACA_MP5_HWID ||
-	    ACA_V5_REG_IPID_ACATYPE(ipid) != ACA_MP5_ACATYPE ||
-	    ACA_V5_REG_STATUS_ERRORCODEEXT(status) != ACA_AGGR_ERRCODEEXT ||
-	    !ACA_V5_REG_STATUS_SYNDV(status) ||
-	    (regs[ACA_REG_IDX__SYND] & 0xffff) != ACA_AGGR_SYND_CODE)
+	if (!aca_v5_0_is_aggr_bank(regs))
 		return false;
 
 	/* XCD MP5s sit in their AID's TWIX windows, the AID MP5 outside them */
diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
index 06917dc95bce..6e47571b34dc 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.h
@@ -61,4 +61,5 @@
 #define ACA_V5_REG_IDX__MISC1			10
 
 extern const struct ras_aca_ip_func ras_aca_func_v5_0;
+bool aca_v5_0_is_aggr_bank(const u64 *regs);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 7c3467935d67..a09a026ad65e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -97,7 +97,7 @@ static bool cper_v5_0_get_bank_fru_text(const u64 *bank_regs, char *fru_text,
 	if (len < sizeof(synd1) + sizeof(synd2) ||
 	    !(bank_regs[ACA_REG_IDX__STATUS] & CPER_V5_0_MCA_STATUS_SYNDV) ||
 	    !(bank_regs[ACA_REG_IDX__CONFG] & CPER_V5_0_MCA_CONFIG_FRUTEXT) ||
-	    !(synd1 & 0xff))
+	    !(synd1 & 0xff) || aca_v5_0_is_aggr_bank(bank_regs))
 		return false;
 
 	memset(fru_text, 0, len);
-- 
2.43.0

