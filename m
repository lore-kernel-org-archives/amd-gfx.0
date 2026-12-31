Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A383606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3+H1Iy6I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF8B610F277;
	Thu, 31 Dec 2026 07:14:30 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F4D610F277
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g/dGXgvE/qKBdhgDL2pI1jzKTokm6zXRLvjSssxJwKFFxlxB1qlZYqlAt78Qn+wt3lC6DAju25apONJnzZjutRHW2k6I3jMErwA6L9OYcZg+xHL34b8CSKD7DxdClF4Wqqu1otdotfCBwAhWEW/ZIVXOiAdyyM2FHnwqHwlThmz7s/X2XGK3ymR+wZxx/w9lAJw9Z5CtHK1eSSycb2bmhIxiqCqGXDa20H3IMrSh8Zyhakayd4UDWXUVKbck89UbjCFATKNb8hBoSf/VjfLd4dzfK9Rdn2l2LFuCgj8Gf7MuHw6VYsCk8z56W7CJJDb5InyWos0Wu/joY43jTbYrfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jZlVqF2OtKl+xAPjpJqjIV0KkZJ06y5l9zf512JNyTY=;
 b=J2zLKhVpL2bCTPzAjJ0ag/J2Y1fTP2jS0ep1MsluYdhZKrDEVODNhSc6MIDprHhEvlVUo3W2pNNbcp0SDa4syhRSKHDQ+U1tQaX/vSKHvbPSSmwI5a5qEEV/h8GnDCYTI5VQ4uWt6cUn3yCV8xlomq3C4MiXKJsE7FRZDI31I/VK+kqTxF6+MY38u+iWM431pC3J/YQhY7yN4UpNEj3HH3kw1oTLqtD76LVKxwQqxo6UIMVbW8P7+22pBMxnVePyWIEFN1LFAkSxbcemdWAjCmXhoVrhJN+oJOgAKcobbIKxd6mKlDqbTQj7CWsekIiIpJAoykFfmi9yMrjn/PT5BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jZlVqF2OtKl+xAPjpJqjIV0KkZJ06y5l9zf512JNyTY=;
 b=3+H1Iy6I2unUB49sI3v7DkSiYSJNsr9KOkoHLr7UvyZtF2/4PQ2YCBGDwd10wCdHfvrhhnad8x8lm9Tmpqp08erRg8R2/DgYlKB+Ge4PbTNAQEtlAEcMp8IXTCS0m4qxF7iTdHdNuZbcKEHkWMHE9IivCjHAPDeYz52+SBuymMA=
Received: from PH8PR02CA0050.namprd02.prod.outlook.com (2603:10b6:510:2da::19)
 by DS4PR12MB912252.namprd12.prod.outlook.com (2603:10b6:8:4f0::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:13 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::2b) by PH8PR02CA0050.outlook.office365.com
 (2603:10b6:510:2da::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:13 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:12 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:06 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 18/46] drm/amd/ras: select whether UMC ACA comes from EEPROM
Date: Thu, 31 Dec 2026 15:10:54 +0800
Message-ID: <20261231071122.3105806-18-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|DS4PR12MB912252:EE_
X-MS-Office365-Filtering-Correlation-Id: b879031b-0277-4588-c4fd-08df670dab9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|261223233116899003|1800799024|82310400026|36860700016|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: SCLgtJlazitBFU39x8IN6uoDaxrSAlrC8O5OeEUf4kKtsfra8pwn6ZdM2kD5PV5TOegKPjvecAdjAdB+TkA937L5/qKEmyAnIQt7rHfIk3z1M5Po45nmBmJF0qB5tEUOSWP/7sUsNMfopkKZy4de0CMDrokh+iBHtBaUAoIFF2T/N7ts4sJi6OxFVJohR6RmfC7DAycZk/j5WVXwG5tMUeubSQ4OdbvfLfy/c/lUVluUXzr7Fs8sTdHHVQD1DQV4y7Wh3g9XfqzQ3nI5L+NQHuwZTdq/EJ9s3nHp/cXLVzpqqCEIOc/65UYGm7CS9seA+nSMELyZts4dH5I5N7WYuoGbV+rwXgD38O/7Ii29BKaz7MM/PVV8V7hWD7QYNeca4j4XPhOIqQri6VCLnPdBqlO4FHO51qLwv5R0DDVrA9hSekECc/54aC40XkpOJi5Ag8/9ZQpt5N+Qa1Fd4kLq1srXlJKd1MPOXUqnx11f0MH88Fwcay0/ZyJV94eIHyaGNtJ2kiZ3oGv72qPND8KXVTGkRGVe/k+LSXRp1VqpGm98H29YwEXwSvY6upjWJ4SbzShi+ngyZGEwL6o1XFQQuwBqr6Izc1RzBCIc4YL1494TnEKnzq5Y2+xmUfdc16TGsFjOGU50L+znuhZiX2+RqDyrzChd3Fwy3/ljC5IJjdKDaYLeEdIN3KmUBQQ0+D0/jZSGJxT6GvSUK3qLR7pMSw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(261223233116899003)(1800799024)(82310400026)(36860700016)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xd1T8H3Vw2uH3m10nnZaX/uXAW9WmClJvORaKZLtv6v7Zqi9vfWGoA21SW/sRObAKjd697Lata3Fz8WxS+1Zz0VWtdZ/U7FnCS8Ibg3vBpRPZPOF6JCY04xgKfmckd8waUdv7Re5bB+lu0gX/NnRWCDSFQDq5qDHNzouW3rFnpieNPNWQkprtFiSTSMIVzT8CSPMCYnARv0Sc68cwdF1hTSK9N97pFRhsEuJuzIELZ9jfN2KVxr7eKXhTDOwv0pzW4Ifwd4Vcu3gqiRRBp7cL1lMrzamY5e7RzQgT9XGogorBUDvyNK+gSxCLVqe7nWVsYNkt9qv3LpoOVefvEFmiALJ8PxCe52ml9VBwKZ+Rp6MsfgA5p8aX2gsJfolmjqzY61cuEL6P2acT692rldKtNr92JijyNsO9EfyEF4+t9MHr5lHjFFVzQVDTWeCO4bS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:12.0150 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b879031b-0277-4588-c4fd-08df670dab9e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB912252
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

From: Tao Zhou <tao.zhou1@amd.com>

Live UMC banks and EEPROM records describe the same retired pages.
Add aca_from_eeprom so only one source is used. The default stays
with firmware: log the live UMC bank and do not replay EEPROM records.
When the flag is set, skip the live bank and load the rows from EEPROM.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.c               |  1 +
 drivers/gpu/drm/amd/ras/core/ras.h               |  2 ++
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c    | 11 +++++++++++
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h    |  3 +++
 drivers/gpu/drm/amd/ras/core/ras_umc.c           |  3 +++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c |  2 ++
 6 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index cf71e25a9359..6d6b6cbbb2f0 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -269,6 +269,7 @@ static int aca_log_bad_bank(struct ras_core_context *ras_core,
 	mutex_unlock(&ras_core->ras_aca.aca_lock);
 
 	if (ras_core_retire_page_supported(ras_core) &&
+	    !ras_eeprom_mgr_is_aca_from_eeprom(ras_core) &&
 	    (aca_blk->blk_info->ras_block_id == RAS_BLOCK_ID__UMC) &&
 	    bank_ecc->de_count) {
 		struct ras_bank_ecc  ras_ecc = {0};
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 8b854aab551a..6fc27317b6ce 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -360,6 +360,8 @@ struct ras_umc_config {
 struct ras_eeprom_config {
 	const struct ras_eeprom_sys_func *eeprom_sys_fn;
 	bool fw_record_enabled;
+	/* is aca info from eeprom instead of fw */
+	bool aca_from_eeprom;
 };
 
 struct ras_module_param {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
index 08414bdb8a3c..b8f770f06d9d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
@@ -86,6 +86,7 @@ int ras_eeprom_mgr_sw_init(struct ras_core_context *ras_core)
 	}
 
 	mgr->fw_record_enabled = cfg->fw_record_enabled;
+	mgr->aca_from_eeprom = cfg->aca_from_eeprom;
 	mgr->ras_err_threshold = param_cfg.eeprom_record_threshold_count;
 	mgr->work_mode_over_thresh = param_cfg.work_mode_over_thresh;
 	mgr->eeprom_ip_version = param_cfg.eeprom_ip_version;
@@ -451,6 +452,16 @@ bool ras_eeprom_mgr_fw_record_enabled(struct ras_core_context *ras_core)
 	return mgr->fw_record_enabled;
 }
 
+bool ras_eeprom_mgr_is_aca_from_eeprom(struct ras_core_context *ras_core)
+{
+	struct ras_eeprom_mgr *mgr = &ras_core->eeprom_mgr;
+
+	if (__ras_eeprom_disabled(ras_core))
+		return false;
+
+	return mgr->aca_from_eeprom;
+}
+
 int ras_eeprom_mgr_dump_raw_eeprom_table(struct ras_core_context *ras_core,
 		u8 *buf, u32 buf_size, u32 *valid_size)
 {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h
index 07feea15d3da..271d25608b99 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.h
@@ -97,6 +97,8 @@ struct ras_eeprom_mgr {
 	u32 work_mode_over_thresh;
 	bool eeprom_early_init_service_supported;
 	bool fw_record_enabled;
+	/* is aca info from eeprom instead of fw */
+	bool aca_from_eeprom;
 };
 
 struct ras_core_context;
@@ -122,6 +124,7 @@ int ras_core_enable_early_init_service(struct ras_core_context *ras_core,
 		bool enabled);
 bool ras_eeprom_mgr_early_init_service_supported(struct ras_core_context *ras_core);
 bool ras_eeprom_mgr_fw_record_enabled(struct ras_core_context *ras_core);
+bool ras_eeprom_mgr_is_aca_from_eeprom(struct ras_core_context *ras_core);
 int  ras_eeprom_mgr_dump_fw_records(struct ras_core_context *ras_core);
 int ras_eeprom_mgr_dump_raw_eeprom_table(struct ras_core_context *ras_core,
 		u8 *buf, u32 buf_size, u32 *valid_size);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index e68fb0217609..1dd93d956600 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1508,6 +1508,9 @@ int ras_umc_dump_fw_records(struct ras_core_context *ras_core)
 	uint32_t c;
 	int i, ret;
 
+	if (!ras_eeprom_mgr_is_aca_from_eeprom(ras_core))
+		return 0;
+
 	eeprom_count = ras_eeprom_mgr_get_record_count(ras_core);
 	/* no bad page record, skip eeprom access */
 	if (eeprom_count <= 0)
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 5c940144fe23..6003ba0b88b5 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -135,6 +135,8 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 	struct ras_eeprom_config *eeprom_cfg = &config->eeprom_cfg;
 
 	eeprom_cfg->eeprom_sys_fn = &amdgpu_ras_eeprom_i2c_sys_func;
+	/* get aca info from pmfw by default */
+	eeprom_cfg->aca_from_eeprom = false;
 
 	switch (config->mp1_ip_version) {
 	case IP_VERSION(15, 0, 8):
-- 
2.43.0

