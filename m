Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A310B606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NbkeUY4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4058510EB1C;
	Mon, 28 Dec 2026 02:54:11 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010066.outbound.protection.outlook.com [52.101.61.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8B4F10EADD
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+7kOUzxbN0kP0AafzetpK1tJ9Dd/pxilzwUuW3cdZr9wRv1/BnysdrdpiOKmvx/xesAi/nqvshc7pyGFBqfLpzzA4Y0eySFIjfa5SFHrlXmU2hKJ8osy+Guq3ZJQ6H+/yQwlgfrpbRVpfK7Qg0jtBVwYFeTV24t0WcNoGrZYB9HZjWMhVIU9U8D/oqBeMGUDVDbC6/hdc9tGy+jXXUywYYS7Wkj686P3zhBGVLa/EbY8DKPrXSvxIBOf5JPx6VPB9bKBr8etTTPDiIHvMKa8KvIY9gq6rGkclFUDihDY+YVTcicGKzR7xPrimL6kYSe66Yt96U5zWMrqckMOIu8+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9jpaZ30Vt4++Xc+uqZPKcySJOhloUAx2uRUqyku9C50=;
 b=Em+Pcvwu5Yg20AKSlirF8O7BoggSbWrVA1K4IdjNMwDTeLwE6Nk4CfVS1JhjL181oL/dxyydhmIKzIpkpJejjZf5LPcc/3odCVfL35q/C6w84QKVMwSrelu8KH8CB23BzGM0z+dv3W3s/ZBzgtkBf+kOPC8W1wZwmkfN710rtxeG/kEE2vBFD9RqW1dNGbnBgSNYQBHfPv7XkdeuL86df4FQd80OYhkFOkIuaqsj45F7gIc/uovNUJINoII8pO4we/KmI/rWDrBvOtPWcTZvfhArbq8JDEgZzU7fz9luKIjsw5zNM+b+MRK349kFROyJY9ajeWKLHJNLzV8EAG6+Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9jpaZ30Vt4++Xc+uqZPKcySJOhloUAx2uRUqyku9C50=;
 b=NbkeUY4qdGZaFaiLvY97KIIW6n+Z+oCSg+v3wH8pjSoD/vvp7jTvOwoz5Gm1iKL0PnALQCpe0dFz2GPcHMVTGHwlkHM9tez+N/1FWzc1s6JsuFPs8+5GZE9MDG+hWE0JzoplrLlActQn2E9IHN+auiUfkDHLseVs/s5mYD/fmKI=
Received: from BY1P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::16)
 by DS7PR12MB8347.namprd12.prod.outlook.com (2603:10b6:8:e5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:00 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::86) by BY1P220CA0008.outlook.office365.com
 (2603:10b6:a03:59d::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001655.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:59 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:57 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 19/38] drm/amd/ras: use the SMBIOS UUID as platform id for raw
 BERT records
Date: Mon, 28 Dec 2026 10:51:17 +0800
Message-ID: <20261228025136.2488454-19-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|DS7PR12MB8347:EE_
X-MS-Office365-Filtering-Correlation-Id: 533651e3-a6b6-454f-dd47-08df648dd2e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261028144727099003|261022113327099003|261022075727099003|261022115727099003|261022105027099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1zDlqnIgrJE7PMotZi6dqRALBLxgXkWcspmEM4Vld9QDoGsmjS1cDTF0IU4L5Lmf9Xls2dHWrXgEmuViUiGYB8Lql20qlRDhIGVuHkI46I35zQOGerX/mj8aU047mEB7pf6taU4GmtKttMTX9nGX8edWOsaW5WQdNiuE7MC3LleLdq/5sDUn2LgvzOeGFcrUSMxs1HXjZgv/wArXL6h5QSCpTwxawBunmnU/5rLOS4udj4jtv65TSr0HQXSkdZi/I7JWJCyiMHgMIBJ20hU8HYfWFRNLDFNChzN53z/knncm3c4lBv+cGEuHHUyh6LwkP5xxZalmvdGnGX/FHsk3wIktK4+LWdXtlUh/3YkLBQY111zbDs0H4rm1BGMWYzI8cx+swE/oRTapCv56Ep6Yc068sP/XxldE4PC78/oPf3QK2//2g6ETvbA9E439UidMQp4rW8FyIwQbKn3AAAOAkdm1qtN+158M1RjfI1Od3c0VKRJT6Y+jU1MjNojh+nR0xuaFkdtCkmqSE1xAvlFalLGEZ5gcnJ6oowVe4aYjObYuOLQqBeyalNg8AnpOzv1dsEJ1eGXdOlz475k04EY1tTiVBahMj/OsHryhl+bckpbGDsDHkIFF2OZVf1hkdTVjnM3raHVOa2gpMBCIHCN6SkozMbpBfXyhQE6HoyoiJSviveftHaaSaxoSJwqwE22vNj6d6TqlTmGvHD8cNHlkKQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261028144727099003)(261022113327099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Glwyo944uefGqwGhIGnKKLb6YUImbUqILBo+aNLmLm53d9mqHZYo58oWzI78BeKBFpJv/OlmxZ7tkS0zsv8v9AUYe0ejccXcGfCl50coduz71ZmwBImrlCrFuPN/HwcKwm70Dme1LNGIetPK5/uErMQ9cAWMDXcve4wzBOc1R5v92szlIN8/re1oMJViTCA6/kKiweb3lsCvRNBzOQLB5eBBgVkcp+kKi7V9bHQvvpQ1MZ+pHM3Rhp7zkRbMuPFBtIyq2uWC5t7ig3KBybqgIMM8X9sOuZ5D1XNDb1p0XQF960K6rMJEMtQinT7+fOZ08dwtIn2O1AHOz//lCZyuv9mYX/MFs9y7A38poUKLezWX4B7G9oJfon97/gtqIg1UTrk6cITJyqcKd8ObtM/sG1LVwpTqiGxdyK7gO2sQUbci2dDQNgY5ycDAbuIV3QLE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:59.9946 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 533651e3-a6b6-454f-dd47-08df648dd2e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8347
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

SMN and platform memory BERT records describe platform errors, so
identify the platform the same way as CPU records.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_cper.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 5b1242872152..6b196d6604cf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -721,10 +721,13 @@ static int cper_generate_raw_boot_records(struct ras_core_context *ras_core,
 		struct ras_log_info *batch_logs, u32 nr_batch_logs,
 		u8 *buffer, u32 buf_len, u32 *real_data_len)
 {
+	struct device_system_info dev_info = {0};
 	u32 record_size = 0;
 	u32 offset = 0;
 	u32 i;
 
+	ras_core_get_device_system_info(ras_core, &dev_info);
+
 	for (i = 0; i < nr_batch_logs; i++) {
 		const struct ras_boot_err_ctx *ctx = &batch_logs[i].body.boot_err_ctx;
 		u32 size;
@@ -757,6 +760,11 @@ static int cper_generate_raw_boot_records(struct ras_core_context *ras_core,
 						  RAS_HDR_LEN);
 		fill_section_hdr(ras_core, hdr, BOOT__TYPE,
 				 ctx->error_severity, &batch_logs[i]);
+		hdr->valid_bits.platform_id = dev_info.smbios_uuid_valid;
+		memset(hdr->platform_id, 0, sizeof(hdr->platform_id));
+		if (dev_info.smbios_uuid_valid)
+			memcpy(hdr->platform_id, dev_info.smbios_uuid,
+			       sizeof(dev_info.smbios_uuid));
 		hdr->record_length = size;
 		hdr->sec_cnt = 1;
 		fill_section_descriptor(ras_core, descriptor, ctx->error_severity,
-- 
2.43.0

