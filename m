Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F521606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J2R7Wdds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09D1610ECF0;
	Mon, 28 Dec 2026 02:54:45 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012020.outbound.protection.outlook.com [52.101.43.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1F1210ECC5
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XbHPW+IjwErFfdRVhXIJg19z26HkorpzUUuptWR1W8NFj/QBgxNru38kxTfCpMDVf79G1a18wVKACW+UgKLhUMTo5DwcyWb0HDT5cSnhdqBty9z8/iAHSCusCCzVTE1XEKLtsPZg1NUI7Hohm1XWlf+2vJnTjt3eot0qE0QZCnTil1S/XrAKMlo1SJSYXheEqcDr6A/CDpIKdZk+aA/DDeMcXUWpTOzyHaw/rzPwFImmbo/cNApH9QJPAbn4YVVhe7UnoKhMo2/+Nd1rHcuVFHmR3Zay3JtL8PBtOPuVUGfVx3uwlCFttJ57KO4Ztvs1RgHNiXvgQ66qtCEHnYXoUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=40vwUfDbXaIxj5ife2Mt41PxO3JI/6a0ADP3gmxkTAY=;
 b=seTji6YpZ7jR+PrZOJOB7Nv0G84xiy/H5VrowyF5kMmuvzalXo2IedUpdsd22iDF0o6RJ5rH4MdrI6K6UheY3mfXVMRQazAC2KD6VVc87riZvUU724ij6LuIKU8yFZNXGuYasHDYUKrGUge486SD14CJawKbLs+RhbwbzyFy8+YrGsmojCpuBxCj847w+3I+wuKV3E7Ypxpyucq4DRFGfcwQnkInzlRxZTSOogULfS1oEZ680fOkz+sl2yviaQ6Xm/y9k/OR5GBno98IGi03OsgsbQbexH5FnRNZ9D+acFQQKiAVa4DiYQ1hX0WRDvWQ0cKxPAYi7YlR2+ucJGWSFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=40vwUfDbXaIxj5ife2Mt41PxO3JI/6a0ADP3gmxkTAY=;
 b=J2R7Wdds//oFWGd5P91kYQ/L4UcmMKYYp2Ywi5Kvm9+yuCjC7J2dKeQ624kW8/zJ6Mv6noJM2vNB8zRR6lr66sjnMTMBWj2QryBqA/gpNjQ7FtqBuilTB3IRayZcRS9wxAhv06uKhxKo1ijvt+wJwR7G3zWBaC1qgZXtn6L8rDo=
Received: from BY3PR05CA0001.namprd05.prod.outlook.com (2603:10b6:a03:254::6)
 by DS0PR12MB999263.namprd12.prod.outlook.com (2603:10b6:8:424::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:30 +0000
Received: from MW3PEPF00001659.namprd21.prod.outlook.com
 (2603:10b6:a03:254:cafe::2b) by BY3PR05CA0001.outlook.office365.com
 (2603:10b6:a03:254::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001659.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:29 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:27 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 33/38] drm/amd/ras: keep the RAS process thread alive after RMA
Date: Mon, 28 Dec 2026 10:51:31 +0800
Message-ID: <20261228025136.2488454-33-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001659:EE_|DS0PR12MB999263:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f99626b-7290-4db6-55a6-08df648de474
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7hnkWdXvN9H80Qxok4rFF/hXnlFB6t5RkK6fuFUWOuHvd3lfSzOiWMdL5A8MJSJg7OH3jYCII8cuRqok4wwCokzOup1vtHbkZcut6JhlyrRinsG2Tqc12IaJOR9YKKda9MkOIsTPHSanHBbENh+wQWMYSEXVin2xL+K7l9cshA9HQJ5/GbriW0jdjBMrwTQbxX7jX8XzQwR1NC+2N2Vh0Y15qENvTp2t7UPcaPRWhPYmIM/Z/hm6wyWSBc0jcL2THs6DyBhaQ2T8m9uK0mv+3nbUYSGpbCZy1/mdWxZkxDkHTUKgs7wRYqtD5ltHKkveOROmHY651WbkeAYQYrT3/gZw0QyMzNZ0tlcyOVHoWR0zB3RVSmgwS8FuqUx3B1gN3bCV3byrWQdbl84ZykqixpMH4uza9VRCNBTfXKP8o7raOQNYw66IUa/Ry+56p0GimlubO6ZPHcyx6D0ZAjyHJ+1ISxEgLCZJFQk10OSshEeb9Z6nWAk0HgcVAANLuo1UZRlu7jxGWsOE41+gMBV4FmRbbrq0MRDf1N+8wuEPQfK2ksQ9iMySjoRDUHrYd3c0AERZSarPN7eqrF97tsOw7jT+mdYOcPobbu0Pw6KPIRKW25PrX7SKO+UpIu4zWz2zH42wDMTfl8dm3VgpfaB+0IHH4iNQp4LcEqQ3CX+XxKxtPRXJwBcREh/ipzOkBzGNA8eagTHoXmZA3QwxJYNduQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zNhCM/mGv9FPGBTxmxTFtzJIIlF3DRzr3XziFksRpxaPrn/venI/yvLYrEP8AQhfQp8qTjjbdndjfqJveN+lHjCkGsx4wPAvTerXq7lfEIIr7JxF11bgXcbSaCMesZjg2nOicpZgk1v2RSR9cn4tnS+M68zjLH14Qe0ri2pb0u9tdk+DGup0SHWlmCSL9NuysB4VX33yXPFsld1XkjLhWWzxVV81We3YilVBN5dBL5S5IDGMkLx45b6F9Q7mkL9+Hvlq+VkzX/0UGEFDmj2+ik9RJ84kEF6wTNw1OmFPxNRZ7ZlkCC8q7FcismxmwbhRbzTlbmrJc5pvsH1DohlptYnh4YWW4yw42PP+ChGEMWomIRATMGknGtOV7WFP/7Fqsqq05lXSBzwny+NNMHIGTdNS6OXVllIRyu1+1vLfTE0n0aklrGU2zB9CroCFfzVG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:29.5164 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f99626b-7290-4db6-55a6-08df648de474
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001659.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999263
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

The RAS process thread returned on RMA, so kthread_stop() at driver
unload acted on an exited thread and module removal hung. Stop handling
events after RMA but keep the thread running until it is stopped.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_process.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index ad9fa1649058..1bfa5d142304 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -245,6 +245,7 @@ static int ras_process_thread(void *context)
 {
 	struct ras_core_context *ras_core = (struct ras_core_context *)context;
 	struct ras_process *ras_proc = &ras_core->ras_proc;
+	bool rma = false;
 	int ret;
 
 	while (!kthread_should_stop()) {
@@ -255,7 +256,7 @@ static int ras_process_thread(void *context)
 		if (kthread_should_stop())
 			break;
 
-		if (!ras_core->is_initialized)
+		if (!ras_core->is_initialized || rma)
 			continue;
 
 		atomic_set(&ras_proc->ras_interrupt_req, 0);
@@ -268,9 +269,9 @@ static int ras_process_thread(void *context)
 		else
 			ret = ras_process_handle_ras_event(ras_core);
 
-		/* GPU Device is RMA */
+		/* Stay alive until kthread_stop(), it must not act on an exited thread. */
 		if (ret == -ERESTART)
-			break;
+			rma = true;
 	}
 
 	return 0;
-- 
2.43.0

