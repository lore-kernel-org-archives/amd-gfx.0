Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C383D606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mRnYFHq5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B38D10E0D0;
	Mon, 21 Dec 2026 06:49:17 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011007.outbound.protection.outlook.com [40.107.208.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 634BD10E4CC
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wEkFI8I1c8z/162j5gLDoqzOdKjUVOhnhqGU7LaxgDblGEEFCvkHR3Sh6W2DKBs4TN2rsmWFSjo0Z01KXIq5L4UEIL3xnynOduTGEQahYoAiPKzuv8Xh2rT22DoWm2WZUUzgIot8C9RWz1osI5TZ2ohAnEorF8rLLNxQYrXOVgxqfWxZP9d1wV+YHsMMNLen21lUNnJfj2+X/BtUYQnbBcwSdG9vIFU8EZqAamKjGgYiVqrs+LbkYiP9FdOr0ZLEybZ9KWF/UP5Wy75emgf15P5qA4ttiUoDoyLQhjpdBJjZ6s+5Oaxp2l7b/aSb3faLSfF7di10On+q/7MxhOyHew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sn19gewl96qwG/2qoY8fI7i/XYW+VoEhXg1uoP+cIgg=;
 b=aAO7srwEaUEtImR5Z32/Wfca83dghDACkjtGrAQ2OyYEJoelrbPu7y+Ppc8e+9196siIAbc8PrUkH7EvJHrHYY+7PBz12UhZewIQDS2dM2plpeHteQN8vld/vUW8/et9Lb/dgkG2KBmaPVz1T6qtN1Palq6kDXxOrEQyAx0uu9aoRL9DxPOYBVm+Fxt8+FEAt2WEvXJe6ln2RIqCpn2zlPSqE3YuvhtRrXKGAaaP3PaEiZdb9cJL2WH3q5b/JaWH3S3wpzCt0drmK56kHzcujEKh7YGoYYgiz8CuH9gm7Fh5EA+wCAleBHI74QCMU5qYLgnQzEkUZdCR8k392z8Nmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sn19gewl96qwG/2qoY8fI7i/XYW+VoEhXg1uoP+cIgg=;
 b=mRnYFHq5qUCJs2k6OZYqj5bLwCPTmKg4FI7JhihWs6wh14Go3+LcjVvHZq1N8zr/RJoiItjOWOY6Mlyko/U6HJ07grfy4/p30Goeb6E4zKfBQe608O2YksfrX3wGCV105hJ7CUyj1CLQ2hidAWGOSYZNNefJCnpRAw3VALc52ts=
Received: from DM6P244CA0014.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::36) by
 CHAPR12MB999226.namprd12.prod.outlook.com (2603:10b6:610:2ff::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:06 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::74) by DM6P244CA0014.outlook.office365.com
 (2603:10b6:5:174::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.2 via Frontend Transport; Mon, 21
 Dec 2026 06:49:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710B.mail.protection.outlook.com (10.167.23.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:05 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:03 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 09/30] drm/amdgpu: Introduce feature interface to gate bad
 page retirement
Date: Mon, 21 Dec 2026 14:47:41 +0800
Message-ID: <20261221064803.1501415-9-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|CHAPR12MB999226:EE_
X-MS-Office365-Filtering-Correlation-Id: 499f33d1-9306-4555-bdc9-08df5f2e81b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|11063799006|56012099006|22082099003|18092099006|18002099003|10086099003|6133799003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: RfvgmSHmOlCkngkK02fdhNlVw55Utcl4xHKP9EhmIED+ebnYDtmP6VmEx4VEo8hiQSWJSJ/6tsvLl01Fw7ueSIXpFyS0DNkg+u0CtYa5PZkw6cUBPAxYBrryte9WJjbwIn6kvstGek4t7DeVtL5B8E+P8oiUwXpK8JJu3Ya0DcbNJ49CCx5Z4OzpoOEgqjYhDHsfz9rgVopdlDcuWneE/T/pbl6bKnN9NCGWbFF7TPqzARhNv7KbsLDyD6ESZFBPpiGoFE82DiRIwXBe6onE1K/dJxEvM7Q8AAssRnWU0evQBduUdxiH7XwgHHiBSLMFOmkJ8SBnjekcdfjpwDj8vzisuQAw7Ze6Q1Rnb3LG6BQzzxnB9qpueX1miMo3m4TKs7bxjQ1z+nHtM7L9Ee8PLzBXzuqECYfDoF1j2qjbHSliRwJQS4/+vorjEX1lLQQ8DmillcdnSCjlJSaUI6GdFS12dkAEEvlvjtdg3T2R5WDi1MyWRRGxizmmCH8rvly4N15H8PJb+Idn2H3uKqvfC+pUtl96D4CGjeCCXoT9FJ6vGHyKt5flaqoQemtD3ifJJS9RW63Pcu0nFoaa0W6iFY6CxMD+lM40zCGxh0i1EkB6tir+4gNiuD60uwLCkPesj6kprNKJKWNss6/wKSOJRhDQ8uew5YMVGj6iPGFdV0+FA57haZ8mEbglQfZ+zxxVmp7A+dWU/F+B3okgB72wwQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(11063799006)(56012099006)(22082099003)(18092099006)(18002099003)(10086099003)(6133799003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rwbjYg0gKylCLwg/NIslrFcJPcKno7kmNft3RF326d8r8Rh+fv8I48i7Tg6Wn993AyDdJhuVfWoq6wUqUQqi9VBj2cMjRD2GQG8NsYp09tt8wAV185WLkgtNDcTY2xeu7VXxmzaBgVru8NYlRaR8k8v6HFN2hdp2eeH8SmcGzVYM7i4bL8iv0tLbpRk9i8azBzY80HS5PuxlbwLoYB1D1h9rvQlsbu4a515CwJx1Z7cN0CnXGDAPwjU+32aV/uU8crDy4K1A26YmGceCLPMsvLeTyyEQBaSpS1dSZ6vMLmLreMxKfFDxSpyB3HWKLH6KIIs9svJh9NhbHhvAJryIH8fvIJcA2NtL22KN60cRWdyC+Mu27vmu7vBZSCg71tgvzNDp6Z0CpPTNlgsKo8wsosUF0G97I33+OnoxUOvDvDFP5hWS+4CRbbhY0CZ4UI/K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:05.8454 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 499f33d1-9306-4555-bdc9-08df5f2e81b5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999226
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

Both driver-managed and PMFW-managed bad page retirement flows will be
gated by this feature interface.

Currently, this feature is only enabled under debug mode for A + A.

v2:
  Add gating check in ras eeprom recovery initialization.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.c               |  3 ++-
 drivers/gpu/drm/amd/ras/core/core.c              | 12 ++++++++++++
 drivers/gpu/drm/amd/ras/core/ras.h               |  3 +++
 drivers/gpu/drm/amd/ras/core/ras_process.c       |  3 ++-
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 11 +++++++++++
 5 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index 4289e968d331..a0b7e2920411 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -262,7 +262,8 @@ static int aca_log_bad_bank(struct ras_core_context *ras_core,
 	mutex_unlock(&ras_core->ras_aca.aca_lock);
 
 	/* Log ACA bad bank when FW management EEPROM is disabled. */
-	if (!ras_eeprom_mgr_fw_record_enabled(ras_core) &&
+	if (ras_core_retire_page_supported(ras_core) &&
+	    !ras_eeprom_mgr_fw_record_enabled(ras_core) &&
 	    (aca_blk->blk_info->ras_block_id == RAS_BLOCK_ID__UMC) &&
 	    bank_ecc->de_count) {
 		struct ras_bank_ecc  ras_ecc = {0};
diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index 68757ce5b2df..fe24151efc09 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -293,6 +293,9 @@ static int ras_core_eeprom_recovery(struct ras_core_context *ras_core)
 	int count;
 	int ret;
 
+	if (!ras_core_retire_page_supported(ras_core))
+		return 0;
+
 	count = ras_eeprom_mgr_get_record_count(ras_core);
 	if (count <= 0)
 		return count;
@@ -354,6 +357,7 @@ int ras_core_sw_init(struct ras_core_context *ras_core)
 		return -EINVAL;
 	}
 
+	ras_core->retire_page_supported = ras_core->config->retire_page_supported;
 	ras_core->ras_eeprom_supported = ras_core->config->ras_eeprom_supported;
 	ras_core->poison_supported = ras_core->config->poison_supported;
 	ras_core->early_init_service_enabled = ras_core->config->early_init_service_supported;
@@ -876,3 +880,11 @@ int ras_core_add_log_event(struct ras_core_context *ras_core,
 
 	return ras_log_ring_add_log_event(ras_core, event, data, data_sz, NULL);
 }
+
+bool ras_core_retire_page_supported(struct ras_core_context *ras_core)
+{
+	if (!ras_core)
+		return false;
+
+	return ras_core->retire_page_supported;
+}
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 4bbc62ebad8f..36e602b88485 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -367,6 +367,7 @@ struct ras_core_config {
 	bool early_init_service_supported;
 	bool poison_supported;
 	bool ras_eeprom_supported;
+	bool retire_page_supported;
 	uint ras_debug_mask;
 	const struct ras_sys_func *sys_fn;
 
@@ -391,6 +392,7 @@ struct ras_core_context {
 	int max_ce_banks_per_query;
 	struct ras_aca ras_aca;
 
+	bool retire_page_supported;
 	bool ras_eeprom_supported;
 	struct ras_eeprom_mgr eeprom_mgr;
 
@@ -493,4 +495,5 @@ int ras_core_get_module_param(struct ras_core_context *ras_core,
 		struct ras_module_param *param);
 int ras_core_add_log_event(struct ras_core_context *ras_core,
 		uint32_t event, void *data, uint32_t data_sz);
+bool ras_core_retire_page_supported(struct ras_core_context *ras_core);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index f313f2021f24..87c341e593d3 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -171,7 +171,8 @@ int ras_process_handle_ras_event(struct ras_core_context *ras_core)
 	ras_aca_clear_fatal_flag(ras_core);
 	ras_umc_log_pending_bad_bank(ras_core);
 
-	if (ras_eeprom_mgr_fw_record_enabled(ras_core))
+	if (ras_core_retire_page_supported(ras_core) &&
+	    ras_eeprom_mgr_fw_record_enabled(ras_core))
 		ras_umc_dump_fw_records(ras_core);
 
 	if (ras_eeprom_mgr_get_gpu_op_status(ras_core) == RAS_GPU_OP_STATUS_RMA) {
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 978dd7f4ccb6..6db8047376bb 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -278,6 +278,14 @@ static int amdgpu_ras_mgr_init_psp_config(struct amdgpu_device *adev,
 	return 0;
 }
 
+static bool amdgpu_ras_mgr_retire_page_is_supported(struct amdgpu_device *adev)
+{
+	if (amdgpu_ip_version(adev, UMC_HWIP, 0) == IP_VERSION(15, 0, 0))
+		return false;
+	else
+		return true;
+}
+
 static int amdgpu_ras_mgr_init_umc_config(struct amdgpu_device *adev,
 	struct ras_core_config *config)
 {
@@ -314,6 +322,8 @@ static struct ras_core_context *amdgpu_ras_mgr_create_ras_core(struct amdgpu_dev
 		init_config.early_init_service_supported = true;
 
 	init_config.sys_fn = &amdgpu_ras_sys_fn;
+	init_config.retire_page_supported =
+		amdgpu_ras_mgr_retire_page_is_supported(adev);
 	init_config.ras_eeprom_supported =
 		amdgpu_ras_mgr_eeprom_is_supported(adev);
 	init_config.poison_supported =
@@ -330,6 +340,7 @@ static struct ras_core_context *amdgpu_ras_mgr_create_ras_core(struct amdgpu_dev
 
 	if (init_config.umc_ip_version == IP_VERSION(15, 0, 0) &&
 	    adev->debug_ras_disable_eeprom) {
+		init_config.retire_page_supported = true;
 		init_config.eeprom_cfg.fw_record_enabled = false;
 		init_config.ras_eeprom_supported = false;
 	}
-- 
2.43.0

