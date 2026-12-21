Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02573606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w60CDmJg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D6E310E595;
	Mon, 21 Dec 2026 06:49:18 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012056.outbound.protection.outlook.com [52.101.53.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1FEA10E0D0
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+Xtvl+VBGCQu9HCRE1A4hpzb6AB/5u6tl/nD/FM9RAP9SfuOjf3f3GqmJVx804b2+kkZP1MUk5QUcZvgMMwIIKhaGlNzkCXNfkCvSUtTJlfy6ewgIvPYX3eE2W2LHHr1ZyqucIjxJu8n7VfPgfXlRXPEQ/D5UNX95L8NB+IBib9SfL6d5oNr39FdxZprdI0s9VYf/kjs4++jHe9JVGAmJu35Ak+AKHeMc4FRTqJEVK55NZ7b7hymcqEh/ISjASiYBhiHnZ51vJ6KOTlkAAszR7qg40ghMgx2MDLkW1/eTq40t1POQE+yzXdSvwoM9YPQK+OXpjY+SiOD2NDRkWW6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80WMWnnEa97PI5lQDfTOwBFIsgEko59OSda9k43LQl0=;
 b=keyTscnRpdysBFRNMWjE6TqwN+xbGJuc+W+P2+ZOhDEwP2oR0lVNTiVzW5jLp5Bht3030JeYEmdKZWY8qyio9vAcvHSXnSF/bxmt+89CgGWDRCNC6Nid3tMnESlTE41zvuGBb2KmHNMYPBkJ5YIum4MT/zafL52iDQXHoSosO2WvUYBMg1gWmDLlhYbz3vEJisxNdcNJAt0k4CeMChcuC2YcAGghRdRHwQDgpxMFNbBHPnjzDt8Wr4NzfsKno6agaT9zdVZ7D+V9m6Q5WdODj/he+qZT5wO2G5Lu9Vt2waiJhYytJC6tJ/pljXS/MNhF3VzYfz6JfeyojyGnHGvX1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=80WMWnnEa97PI5lQDfTOwBFIsgEko59OSda9k43LQl0=;
 b=w60CDmJg1ugEt/ZW/f6msW82W+Rtf2K72ZWo//WW76D60N9HaQ/oycshXbqSaumSzeXJOvo7KS7cWgCBnuXr3kGgSFqC8Din8KM12wf9ZnSma5xusrZ56YfH5WBkjCmWFiLzYP9Hax6zEOVzKa1baIMMOVrt9xJrN0rhyXDiUpA=
Received: from DS7PR03CA0226.namprd03.prod.outlook.com (2603:10b6:5:3ba::21)
 by IA1PR12MB7543.namprd12.prod.outlook.com (2603:10b6:208:42d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:04 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com
 (2603:10b6:5:3ba:cafe::2e) by DS7PR03CA0226.outlook.office365.com
 (2603:10b6:5:3ba::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:03 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:01 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 08/30] drm/amdgpu: add debug option to disable RAS EEPROM
Date: Mon, 21 Dec 2026 14:47:40 +0800
Message-ID: <20261221064803.1501415-8-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|IA1PR12MB7543:EE_
X-MS-Office365-Filtering-Correlation-Id: 1434c9e4-3020-446b-bd64-08df5f2e806b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: y5B7KdjsywgHVifjemHHpe547X7z1g5xKwXFJId51WPtR8yxbNRK+xqMK93H0nnER2Nw3MuVKRXmqy1GFBuP3aWTXbG/qm4QZz3tbmxKLKzwCNrcJJdtEcnppXgIrVmvOTutBoMVrgw3/bgAlOhqMA2VAr0WmuAkG9a/Ui/MCM7RHLztUfgNKoX2pDE1YBZx31pAyJRn5H87cLnHG9L3lUcIUB5SAEofaE1yBT4xvevrsi/uGHN2jdyZS4cYMFhv67TOCQ3P6SMc2dQ/AiNYDJPXcHv8eSJ+MIHtHqohlu7vDAxmr/pQWks8NIISq0zoJghplBg7Fgw+SDaKVV8o3sYSbiyokJvsBYhWexrB6n80pR7b66S7aDfO2AC2mBDBZoCXMRIoSWf2nMx7PRfQMW8pj0MeqWtbh4Cm3+gWwREwCr/LkS82JQkrtMuqrmpK+xH0WDk1XugFYN8m2GOMLBcEKgxVcsFhC41pO818ytWc7eNxw6akO6XhxgRYQ9fS6NIc1DwIKqUILhHnT1MSi/gkZ3Dh4XXK9Rf7uN08bMYIjfNnScEoqTiJi2y7P9/gYiy/69V2hU74LqiAknN9vKRV/cqnu3XiJ05KueSmw4ekSZKanGLadoXdIbGcpmVje8/+uik99iKF1nHcHoTI/7r+YdcttFBPCYvnudmosSKjnm5PVuP0miDiZZwT+zDCM/YdAfv+j6qyQhZIERc3WA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YFEEs2DcK661msFTD1iPfsSn6MLxVMCVK8LJe41oz4dimMbrNMUw0DxBGf4xi37kxEy4Xr7bCwYeDezfoG/hslnmAe29eGz3RnfCm2PhHrMmv7cWt0tdrrwcDTOIQ5UGaZps1YrPYq5gvo85ig4TqbSNd73t613TNYZI2lxMZKKaq3NAz8MqKYn1EyZo7mZ/6pqY8n/QMhH1sibkgfLAS3ttplhf2DRnr3NQaO6CavjdBe1FhTzuvUO38CnOrXh/a/23A4ie/VcLOOeZF0ebuFo5gIyLLa7xf02Cao7E9Wg0IqgZQnwCHAQ78xE0TgA+WaA0vAaTEURRCu6yBk5ZmmEwIk7WlTUtwF8vyEWjS8aakkNTwqtsgSy5kSCGvoarazWK1P4+AilGuwphQsNsWcR0FO5lJKrD7Z0NLEe1KY7JKNXLzv2DDd58EJeKgO8C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:03.6766 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1434c9e4-3020-446b-bd64-08df5f2e806b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7543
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

Add debug option to disable RAS EEPROM for A + A.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              | 1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c          | 6 ++++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 6 ++++++
 3 files changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index ee64efdce2ae..108bfd410e64 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -977,6 +977,7 @@ struct amdgpu_device {
 	bool                            debug_hibernation_thaw_resume_gpu;
 	bool                            debug_disable_ip_block_soft_reset;
 	bool                            debug_disable_userptr_size_limit;
+	bool                            debug_ras_disable_eeprom;
 
 	/* Protection for the following isolation structure */
 	struct mutex                    enforce_isolation_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb698..361dcde5bea0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -153,6 +153,7 @@ enum AMDGPU_DEBUG_MASK {
 	AMDGPU_DEBUG_DISABLE_IP_BLOCK_SOFT_RESET = BIT(12),
 	AMDGPU_DEBUG_SDMA_RB_CMD = BIT(13),
 	AMDGPU_DEBUG_DISABLE_USERPTR_SIZE_LIMIT = BIT(14),
+	AMDGPU_DEBUG_RAS_DISABLE_EEPROM = BIT(15),
 };
 
 unsigned int amdgpu_vram_limit = UINT_MAX;
@@ -2338,6 +2339,11 @@ static void amdgpu_init_debug_options(struct amdgpu_device *adev)
 		pr_info("debug: userptr size limit disabled\n");
 		adev->debug_disable_userptr_size_limit = true;
 	}
+
+	if (amdgpu_debug_mask & AMDGPU_DEBUG_RAS_DISABLE_EEPROM) {
+		pr_info("debug: RAS EEPROM disabled\n");
+		adev->debug_ras_disable_eeprom = true;
+	}
 }
 
 static unsigned long amdgpu_fix_asic_type(struct pci_dev *pdev, unsigned long flags)
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 6f29fcda08fb..978dd7f4ccb6 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -328,6 +328,12 @@ static struct ras_core_context *amdgpu_ras_mgr_create_ras_core(struct amdgpu_dev
 	amdgpu_ras_mgr_init_psp_config(adev, &init_config);
 	amdgpu_ras_mgr_init_umc_config(adev, &init_config);
 
+	if (init_config.umc_ip_version == IP_VERSION(15, 0, 0) &&
+	    adev->debug_ras_disable_eeprom) {
+		init_config.eeprom_cfg.fw_record_enabled = false;
+		init_config.ras_eeprom_supported = false;
+	}
+
 	return ras_core_create(&init_config);
 }
 
-- 
2.43.0

