Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F88606A684
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4lG/cGNL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 976F210F2C9;
	Thu, 31 Dec 2026 07:15:06 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011023.outbound.protection.outlook.com
 [40.93.194.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 701AA10F2B0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cA9kHrpAKuFYo5aPT9ARetedQsKZkWMf4l5jZ1X889BIjD4YIXrjOxLp3CDNI+jabWsNChVp8h3KvTfLz8rYr/pwl0J6T2MnKylIsPt8RUeTUzh8AiVyWcrgWdn3W2dB/E46094KsgQXzMms2I+EiG0yShkE/zHjCH3hC6XLYmMBWtAJz5PWrwHd7sNrYWhkvkHQm/4P4OQheS61ITrnsCvHyDzM1cI2Stg2VKGqpjDHXQZZBukRi21vMPvcOI/fnZ0I8a7MxaM1+ioYMHdpQjrbjDSaxFFTDal9mtmsjhpoFQJCjBTJxfMz59OIDcqELEiDxGNQpChqyfIOuln4AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rJl6zxDggdPDdx4yrVDJt0EVXzSsdJ8Bq5dM9RNsBfk=;
 b=q3dC+CGK9c5cg5L7WKnAEyOA3dnFs2l/s4ta05GFfxuRV7Hgt4EFsHzpRgS1FAa9kzNhuNrKQGtM7KsqrdMM+guOoGRGx8zO6pvzc1WFsnBPPTk9063OPgU5W/INsOK5+EI5Mv9/1I/CnKrxezp3LTFJMvvydbuy8Ta1wWzsxCL8yX+5Br0cKAVfGuRz6+Qz2qPG2YczTUUZVa+/BYqA8a4axZbdF3DrfvMOy38IfpAnHFLcuTORAY0Nt/ygF1Y/CIz57RkFdXjsxa7jqcae59VHfSa8nAhn8GrTzhaGlV//XeZbi6fHaO6vBa65t2MVP2pbOBQuODL2DsHDO01dcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rJl6zxDggdPDdx4yrVDJt0EVXzSsdJ8Bq5dM9RNsBfk=;
 b=4lG/cGNL0FjEOgzWtTkHK75VloiFbPezbGLq3AQoGLe3MCJNN1DysZX0x1QpYaeqvri2OOtcxV1CdvpjO8ChvZwVufnfRXTKSY9aVHBLinGzno2N8tbCKvanll8AseDbz/8JlAQYpXEYFr6V2idjkkboCfzaAeJJiyjVKPLAeQ4=
Received: from BY3PR03CA0006.namprd03.prod.outlook.com (2603:10b6:a03:39a::11)
 by DM4PR12MB6064.namprd12.prod.outlook.com (2603:10b6:8:af::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:34 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::90) by BY3PR03CA0006.outlook.office365.com
 (2603:10b6:a03:39a::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 31 Dec 2026 07:14:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037BA.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:14:34 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:32 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 30/46] drm/amd/ras: read UMC ACA from the EEPROM with PMFW
 EEPROM debug
Date: Thu, 31 Dec 2026 15:11:06 +0800
Message-ID: <20261231071122.3105806-30-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|DM4PR12MB6064:EE_
X-MS-Office365-Filtering-Correlation-Id: 32a049b7-19ac-4490-3dc5-08df670db919
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jZ7q8a2YUJ/T8bWXhfOmP08xK3JSs+RPDkbi5iryjfPk8fASnVW9eTq13H71NLsc9TFxvA3/5lF+bKsNtVd6Q/o1Al6FW2NaFSwbOqZb1cjaKP/yF2ok6rl+WNgRpxQFqRFQKh4DfNzLowaphCoZSgS/N+3qnFXi1l9oR1aKXxFO0kn6kxZQpbYAh2czXVzw/dIdVS7rjMs0GgiXtbhLBjQmNIvPQqcP0N1fH75VjQ6fOjS4Hoa5zvX8963Cr0nmkCgFQzi4x42XgE2IL9y9N9rOVc7TjZGBV7QTlXaM87xYKpYqjBDzENVLKTvxNaLcMv31sWCDEuPlptBQDKfgtotJxiIizaK2tb7KloWjJl+A7bDsuWUnPos/GjpcQnTucw9yzZ06FF0rSNtA8917pbyaoCBzNt3j9s4K/eVw3Y9qkcj3EVIv+6LT22RS03O3I7NxmzM1DeXytAIeR8RqNybDAgyiODO9q4+Am1ttMilkbtxFodG8ueorsrrP/abQCCIHrHRy6Rh3scaPtnDeR7CQykyLKxl16PPUgqHtyPtErDVA23Mz4Dxy2rBUDiuNKv8eZcza8O0O4HGyuvkVM8UDoJDmtZHl1sVUCNQxOGRKUL6opre0/azd55t1hwDt/aS2tSBiWhPumesFNRuFKPFRJALbg1oSuRLXz73PNK3oUYJXlJNBS5bY+NaFJZoCtDkoAFswLKTTXFxmahuBLg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fli9kgQbQarwvmE0PbmISHLosgAHblUm/I0D+jd4DreiXi+8b7UV99c5uEcgW1FfmINfxILpO4R9z1iouRiWVF4kU/cyRXX/8o0coNv78zKwgMnZNBpL8oHJ/C+r895KcyYYwA8WD0IzPzaOTh4KkyghvEFodxWM5UDS2A4Pg9RTWEN2yTrC2ok6gAxVb7G5+Z6WOhXzpstBV04uJUbaAVkO+lGtkgbco8jfv1gj1I7A0p0hibokaHUPGMf4dgC/oGDZQ9OQo+DONeqW1OQLHw/DXcH8uZWHcFb2cwKa7sxSo/t2ApvSKfD5/rAjd2G/uR61j+82Ny+Y0+lrG+Y1ITLg6bxH+G7pv9hI7EWO3hA58mRUYm2qohbzqDydIcmZjRbWtRB5y3qNsE/QPkRIUfv9FOcxEveJ6zbnloIqhrFo0a9Mrymb6P+9q0oJFJlE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:34.6322 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32a049b7-19ac-4490-3dc5-08df670db919
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6064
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

On MP1 15.0.8, take the UMC ACA records from the PMFW-managed EEPROM
whenever the PMFW EEPROM debug option enables firmware records.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index cc661d0e32ca..cd5af86a5d84 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -141,6 +141,12 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 	switch (config->mp1_ip_version) {
 	case IP_VERSION(15, 0, 8):
 		eeprom_cfg->fw_record_enabled = adev->debug_ras_pmfw_eeprom;
+		eeprom_cfg->aca_from_eeprom = adev->debug_ras_pmfw_eeprom;
+		break;
+	case IP_VERSION(13, 0, 15):
+		/* The EEPROM is always managed by PMFW on this ASIC. */
+		eeprom_cfg->fw_record_enabled = true;
+		eeprom_cfg->aca_from_eeprom = true;
 		break;
 	default:
 		eeprom_cfg->fw_record_enabled = false;
-- 
2.43.0

