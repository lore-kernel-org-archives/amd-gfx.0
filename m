Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB5B606A685
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kVXRjNMS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 159C610F2C2;
	Thu, 31 Dec 2026 07:15:00 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010027.outbound.protection.outlook.com [52.101.56.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A94210F2C2
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEZH6TnQtdrbO+pfYaF0c39ToiO6D7lNF7Mnu3EJc9m6PcbQ8uoOZBsDEcNYDSvCyFGJuhvdPcuxrwUSUBh9fiP3xC92DZ2dAnrqYm2NpMuC2ov+RQq1P2bG0j+PISAsPcbEFWprrMrJP1btB4mCzV5BhjOMHK0aC9mjhvFyFMLGujnHiInHYE9/wNFilMlqPlod0hpzanf+hs3f0XNYlnoHYfGb33rLWs2FWZZTmxUH/62Z/Lyh5hJmG8NfyV3qNte7absiH1mvxiyKeDQp79fpMh6N1/TQUHmAkonlvngCVeK+rsEHB+Fty5Eqcna6G6E+AfQDEOH7Wu3n7eqC0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NWWq4YDZeqgS7HAHSlVwd9+MDrlutD7MzzABDAMhRBI=;
 b=iTqj1tofO/T8KsVADwLCtoiN/+ZVJFGB6bjJZMcgVlKtNIfYKz/A79ZuOUNJEXJhNTmQdvlHijNr5VaN21D6u+JfsJhEhCmdZ3HpRWoJ4kW4TwO+Pa3fdZh6vkBQJgs2cA4sRc0XTi0pSc2/jgFrD77ZMe398fYQCscgi6N2J5QCBaD+l5Q6VIXND3JSfWWSMvxdDNzKJ9vWUylrOQxz/lT4lUblPKiDXa7/+8TB3gPeySFj4UCc7NOEFOsammIYwN1hPB3QC07QbbFGZ9OTyIWyeEu3Z0jvJJN0NsZU3v5smXAwfRxSc/3FkUMsffexcw4baduGbdnZMPPW+HW4Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NWWq4YDZeqgS7HAHSlVwd9+MDrlutD7MzzABDAMhRBI=;
 b=kVXRjNMSsZ6v+Z2U2qkcEys0GInQdZTosLMcFlsBgXRaq7Hgq2E8WWR9/1pIjhNaqcLaIOLtRtRnwAn9lr63pmwPp0SyGYYyOdT/cKCz1zufFheteaB3vodw2D+AGutvgMqX6ajd0wDK6SrJ7qg6yoE2RyH9Kzc6+kX/JeP1qWA=
Received: from MW4PR04CA0241.namprd04.prod.outlook.com (2603:10b6:303:88::6)
 by DS0PR12MB6654.namprd12.prod.outlook.com (2603:10b6:8:d1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:44 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::60) by MW4PR04CA0241.outlook.office365.com
 (2603:10b6:303:88::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:43 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:43 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:40 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 34/46] drm/amd/ras: inject RMA errors into the critical region
Date: Thu, 31 Dec 2026 15:11:10 +0800
Message-ID: <20261231071122.3105806-34-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|DS0PR12MB6654:EE_
X-MS-Office365-Filtering-Correlation-Id: fc534b2d-b4ac-4028-4335-08df670dbe6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|1800799024|36860700016|23010399003|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 18PaT1mO9WinsGR6iLoJETIn2US1B7FF8KOVXlAqwG7g4gFqTwcQkv7C4RecLN4mrP48ndr/ayd9PRZn5JtkyhyGWekA4hZfP108vdoJVlaeKv1KLkZOJHqmDjn7RPi88IojxnLXkepwtsadFPs/oP6VWf2AQNlWdq2u59++jj+UrOVSOCsLiQLuO/jnvvBbxi0lBnrqgefR8F7a7z8CnKSTCp+mDXWkNX9HUC8wZG0UfvmZX652d1zeGt+iNA1uR5E4xf1tON8mvhjuIz12JnSoxZFTaxfHaFY7CCbC3DfxNSUEPy7BeQmjMAaof2rtKkw+k7SQH31h4LQ3+/7/GKRUHNikGEG9SW61FmD9sGQm5QrrceN/XAM23Kyrg0tsh9rQLgvlZVE7kZroCwrKFmtSrtI3Kray9Ea53f3bLC2rczUwvwtGiBx+XNP6MKUf9R2WcMiUOQ1hhVOVU4gN6MMvDtK9oToRMnHzBfi0AVBZcuURlhsnTQr6pO/Sp2yV8SueiWhmszBqtoL//fss0kuWNA7SrZuHgNgEpiPl3rbgUQYxfvt4FKA/PgTYxLUvziZigjCj8Y+WhPrs3piX2nuanuIMAcuFDlqhHrYcA/6VCg5puDt4wv6ZVAwJTn4cVccuJGj2Ss+6nDtj96JKpJLLZPs0xt3l1+mBZoXsFOhJ668WELkARJBuhsZ7HpsuVOOkoO8eqTcr3X8xwL9rOQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(1800799024)(36860700016)(23010399003)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ChkFXs5x33MGXf3MBQHZ2wWKcoJSJkUb0SIhmMJRgpHmPd6DokVbjj1gpXlFjw6HIj01O5DH8jF+n/2KL/oN7xt6qgQCz/RcIS45tIcwneFshAZ6RMF1UAFJTl5cEIriYK73Cwcj9eXwB+6iFBfDSrlQQ6JeRNgjCEe/4jPabdka/CmQgS2ccjL+SX++VKvFnkGfclAcwIqlFr0uyHjG9ZWdRtpHpJhd7PjlzA90OXVisRDwSg1o9XFt/TOYrT+DrRCcZ5GSgrhY+ZQeagSVPLcg0gnLhc3o1jjh789xWt6NKiVV5npZrFSYHoRcsTqxWJZZaLynsyrmcv1k9EzNIIrYF1sfQZFtAeupjesfEzvXZiKFVQaDUiELG5A+zcOojYK8t5S3YhPYo3QNnN1oeQSONoUGIcoRujgk9IG3vNZSLZb1FZaLnnFHiu2kLtrX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:43.5634 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc534b2d-b4ac-4028-4335-08df670dbe6c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6654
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

From: "Stanley.Yang" <Stanley.Yang@amd.com>

Inject a UMC RMA error as a UE in the UMF critical region, at the given
address if it is in the region, otherwise at the region start.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/cmd.c            |  4 +++
 drivers/gpu/drm/amd/ras/core/ras.h            |  1 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c  | 25 +++++++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/cmd.c b/drivers/gpu/drm/amd/ras/core/cmd.c
index 5cd2bccd4f8a..743ad9f61219 100644
--- a/drivers/gpu/drm/amd/ras/core/cmd.c
+++ b/drivers/gpu/drm/amd/ras/core/cmd.c
@@ -405,6 +405,10 @@ static int ras_cmd_inject_error(struct ras_core_context *ras_core,
 		(cmd->output_buf_size < sizeof(*output_data)))
 		return RAS_CMD__ERROR_INVALID_INPUT_SIZE;
 
+	/* The caller must resolve RMA to a UE in the critical region */
+	if (req->error_type == RAS_ECC_ERR__RMA)
+		return RAS_CMD__ERROR_UNSUPPORT;
+
 	ret = ras_psp_get_block_ta_id(ras_core, req->block_id, &block_info.block_id);
 	if (ret == -RAS_CORE_NOT_SUPPORTED)
 		return RAS_CMD__ERROR_UNSUPPORT;
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 6fc27317b6ce..4e045e4ab875 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -114,6 +114,7 @@ enum ras_ecc_err_type {
 	RAS_ECC_ERR__SINGLE_CORRECTABLE  = 2,
 	RAS_ECC_ERR__MULTI_UNCORRECTABLE = 4,
 	RAS_ECC_ERR__POISON              = 8,
+	RAS_ECC_ERR__RMA                 = 16,
 };
 
 enum ras_err_type {
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
index fd9bddc87fca..d8f700e48935 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
@@ -124,6 +124,28 @@ static int amdgpu_ras_inject_error(struct ras_core_context *ras_core,
 	}
 
 	if (req->block_id == RAS_BLOCK_ID__UMC) {
+		/*
+		 * RMA injection targets the UMF critical region. Keep an address
+		 * already in the region, otherwise use the region start.
+		 */
+		if (req->error_type == RAS_ECC_ERR__RMA) {
+			uint64_t start, size;
+
+			if (amdgpu_ras_mgr_get_critical_region(adev, &start, &size)) {
+				RAS_DEV_WARN(adev,
+					"RAS WARN: UMF critical region not found, RMA injection is not supported\n");
+				return RAS_CMD__ERROR_UNSUPPORT;
+			}
+
+			if (req->address < start || req->address >= start + size)
+				req->address = start;
+			req->error_type = RAS_ECC_ERR__MULTI_UNCORRECTABLE;
+
+			RAS_DEV_INFO(adev,
+				"RAS: RMA injection, inject UE at 0x%llx in UMF critical region [0x%llx, 0x%llx)\n",
+				req->address, start, start + size);
+		}
+
 		/*
 		 * Only address-based UMC injections carry an explicit injection
 		 * address that has to be validated. A non address-based method
@@ -156,6 +178,9 @@ static int amdgpu_ras_inject_error(struct ras_core_context *ras_core,
 			 */
 			req->address += adev->vm_manager.vram_base_offset;
 		}
+	} else if (req->error_type == RAS_ECC_ERR__RMA) {
+		RAS_DEV_WARN(adev, "RAS WARN: RMA injection only supports umc block\n");
+		return RAS_CMD__ERROR_INVALID_INPUT_DATA;
 	}
 
 	amdgpu_ras_trigger_error_prepare(ras_core, req);
-- 
2.43.0

