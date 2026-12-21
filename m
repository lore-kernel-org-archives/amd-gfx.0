Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FDE606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S0X6sQWm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D1C310E39B;
	Mon, 21 Dec 2026 06:49:13 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05DB010E39B
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K9VL3NHw02P4kl1yJ158ZjSzuxU0MIXscV+cA0iXiE2mfzvMpAq98pKSKj3PrOMzVeuXNjSI8dKDJxgrjMe0OX5tAgglr5Zc3n7EQP182uwdIcreE1IsEubXek01Mk3V0VrwLOM8HF3SIOFFGZcDkAedxPiZjTwMwKl+lA2qckNgwqMamFo/2GCZCKdPeLzEICNpRxtbDSa84ku13HL5gFiIYZUE04EmDPWpl77o15XdrRkVO/MWDfVmNVs7+W2mL58dK/Wx84/Wq6oFD3UoyDLAcg3Q44tTlPDn/UPSF0XQj3c/eg+UuPyGiK9FSNdwqUJef9w2OJra3OqVx+oRHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HOy0uDkKVFDmLk4/zw6MUtMdQ0DUKAC+WmLSVGWFsRw=;
 b=VeCxghJGN+IhmRq8sH7qtl/RD7dWOhm5ERtsni2r4KfqBo/GsrqEgCFvYj2NOogH1yj0DRH9XlcBikKX9fr0cosYmIkRlBOm+tj7sAnc+QZ99WNLW5/5H2zW+z8F2BfgeG7enIt65TJKyyrr/nSB/Ou9pg2ONI/M311cbTZpR7TxRFmwxlyVFZlvjoKEN8yPNrdybIK+l+hOGie5y6OEeq/vOBsjNF0tDR+8NKIEWdVVzRm+Lx/bN1FKJGxuEZ23/VVOPVEjZMmn2d38LQgLa0jOw5yHpyDwqnxytV3QAG79xcv5M0PGIXHvICam/VerWxDvY2Wye8gHJibcaz2R6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HOy0uDkKVFDmLk4/zw6MUtMdQ0DUKAC+WmLSVGWFsRw=;
 b=S0X6sQWmQxwH9sDtPMI8iSY0TCX6YjDPohUJk3xR3TU+HoozFnRC/GQHZ4KJr64DsNAJqt6DrgJT5pNXAbtbwVcY++oRe8R5EqBSHgr7K1vr7KX8OCANe57RLRxZLZW1u5n7R0Jy45pQU1sj1XjUSfc6x8fMUEKchNd0gy08vho=
Received: from CH0PR04CA0077.namprd04.prod.outlook.com (2603:10b6:610:74::22)
 by IA1PR12MB6412.namprd12.prod.outlook.com (2603:10b6:208:3af::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 06:49:01 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:610:74:cafe::94) by CH0PR04CA0077.outlook.office365.com
 (2603:10b6:610:74::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007108.mail.protection.outlook.com (10.167.23.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:01 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:58 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 07/30] drm/amd/ras: allow configurable eeprom ownership
 between fw and driver
Date: Mon, 21 Dec 2026 14:47:39 +0800
Message-ID: <20261221064803.1501415-7-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|IA1PR12MB6412:EE_
X-MS-Office365-Filtering-Correlation-Id: 34950aa4-9b53-4996-68b2-08df5f2e7f04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|18002099003|22082099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: PukK+Ne+8Hc2GmsR3CVry0Lcr3S2a3ra5afTEWc85+gG6uTmYbFWC4Vrl3Z8HrsJ9dL9uk0CkyaHCpN1DSdoYQH/mXQztfac1LXGSnybK0SX1I9xoedqC0U2QhE8nMSbAmdz0+JKRiZPpShWuLXaQBCe5YX46ssQVWP7oF8Plxtn6uGcIflYj4i6gKkq9kb9SiyhRJ8n5/BopM80e8r0uzzIlqqRfeVVS7HZlrpB5NQ8v3uaYv6V2g6n53IkyRhfuByhaz8FJPyLF5TWl3tMPjHfObMuz9Dk0jvweljovgjhWcaqbDstwk/vGgPLxEdeheap2TbJ+C8jNOSI2VoI64uGR+hgCPnpWHy4pZx+xDnJIkxMubgAVf8tfTOFJ1PY4nRJPPygTl+ESK5P92DCLSwxgdX/TUdtqffecObJ3xqW9OPYah3kFlXs1kiKpiXXKGjLTmn6e+uHrdeLmyUi7We2TxPIR20R0j6wRm1NTqFnTbILjweET9o/FsPKS52/f7dLMwJn0WXa4WRWRRlsyH8ZMUuUKUcduINz1i1i1jSLBgnHX70LEmXNe7INBK3uEFKXKZtNvz4XWTxxQEu/ltqMrl24anaw1Zg2oTMTbFyrIL1bHZ7a+q0wH2x0hva7UUGC7jLIx/NEAECdjF3AzCCaW35zhK/lA1XPxaeLCpb6sgfD8F/+f8gvtW9eNLOSVjDotR/XvDAa7Jenw78+Qw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vKAUih3W0PXoXTg+Q8zbHRZ83+wLqauajpLg6wxijZwvTpRa+gXAfOxHU90CVuL8DUmAJewjkt9OIkNEovhblC9lhKbe2v98lBZ/Sddypf8O2HfNK6pD8a8A3x+FHUDeeRnmuAFZkxRRzHwWQM4c9P2cSBwDux4YhGno+n9CelzJ664Trw5Gn0jFEUsFs5p61+jb/39kMxnQeGraOtjH5MLJMluE41IINfssZycHt+YqIKz6Kf0kC7pK70UJ9Lqw/waFalOrq3aqrIrAaiiGCwuQEE4ZR3kYSTWGeB9CIjJvzBHYRkvvMjW7jWsv5SzWS5KkH5I5rVSr8SstIG6YeYfB5ZlRkOTWYxCvTishpXQ+VghuYs0qoaH3l6PeXYUhXsilFr/VP0FF7t0nELv3M7y0ilgAR2oJ7ynqsk+VrYRJbheDRoPIevJs/TYgUcmC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:01.3224 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34950aa4-9b53-4996-68b2-08df5f2e7f04
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6412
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

Allow configurable eeprom ownership between fw and driver.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras.h               |  1 +
 drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c    | 10 +++++++---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c |  9 +++++++++
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 988db9a2507d..4bbc62ebad8f 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -346,6 +346,7 @@ struct ras_umc_config {
 
 struct ras_eeprom_config {
 	const struct ras_eeprom_sys_func *eeprom_sys_fn;
+	bool fw_record_enabled;
 };
 
 struct ras_module_param {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
index 03f853202e2f..d329a423fab4 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_eeprom_mgr.c
@@ -45,9 +45,12 @@ static const struct ras_eeprom_ops *ras_eeprom_mgr_get_ip_func(
 		return &ras_drv_eeprom_ops;
 	case IP_VERSION(13, 0, 15):
 	case IP_VERSION(15, 0, 8):
-		mgr->eeprom_early_init_service_supported = true;
-		mgr->fw_record_enabled = true;
-		return &ras_fw_eeprom_ops;
+		if (mgr->fw_record_enabled) {
+			mgr->eeprom_early_init_service_supported = true;
+			return &ras_fw_eeprom_ops;
+		}
+		mgr->eeprom_early_init_service_supported = false;
+		break;
 	default:
 		RAS_DEV_ERR(ras_core->dev,
 			"EEPROM(MP1) ip version(0x%x) is not supported!\n", ip_version);
@@ -82,6 +85,7 @@ int ras_eeprom_mgr_sw_init(struct ras_core_context *ras_core)
 		return -EPERM;
 	}
 
+	mgr->fw_record_enabled = cfg->fw_record_enabled;
 	mgr->ras_err_threshold = param_cfg.eeprom_record_threshold_count;
 	mgr->work_mode_over_thresh = param_cfg.work_mode_over_thresh;
 	mgr->eeprom_ip_version = param_cfg.eeprom_ip_version;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 7bacccb70bd0..6f29fcda08fb 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -136,6 +136,15 @@ static int amdgpu_ras_mgr_init_eeprom_config(struct amdgpu_device *adev,
 
 	eeprom_cfg->eeprom_sys_fn = &amdgpu_ras_eeprom_i2c_sys_func;
 
+	switch (config->mp1_ip_version) {
+	case IP_VERSION(15, 0, 8):
+		config->eeprom_cfg.fw_record_enabled = true;
+		break;
+	default:
+		config->eeprom_cfg.fw_record_enabled = false;
+		break;
+	}
+
 	return 0;
 }
 
-- 
2.43.0

