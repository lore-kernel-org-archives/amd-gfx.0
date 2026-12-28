Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72F7606A686
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W21CouYM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62A7510ECF8;
	Mon, 28 Dec 2026 02:55:29 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013040.outbound.protection.outlook.com
 [40.93.196.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41D3510ECF8
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:55:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2eDWAdOt2GY9WPc4n/MOvsv1TaCfqR0RMoIysx0UzOSXdr2CeG9hBaF9OBrbgczBI0J6esCMKqPqKCmhjEF84+OFMbLwXqfByo219kzPg4+XKyOTVT9Esmbk7NfqFl4Sv4G/+gA6yfxLSEdn7yZRT5nUXoV5geRU9jCmP7qrXU4QEiacNkvfbXtWIJhnpEqOvDJG2zad0QG1cN2fTvYifmz4qcJM9+Bhh8h7GL3stWhMb15ohEwE/xVX54fcPc9FD6n9QkfDYCo6flYqoU7+tBzO9M1kOrkT69CszIECwEAO0dKcPTtfQUj9SRalvR9MmIBAlc4vo5P1oHlAewD1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HNRKfifC/WF+bGkHxGcE2HpTt33KTRLsX8dyqEOdJz4=;
 b=AjcUpyQG2fVHuXVZ2K/u+2INUvxYri9fuqKzlVBYbtN/r2yqYCYUheSFSLas/pauvq62wrzO06qFgBcP2FdKqzVfeIrMIOyMaeQLS37fuAmcnwQD5YTLpxEL6pWQN6uKgE1sdoWh/KoFxMFp3PZ/AmHNnGI1HRIN3trxRHir4JBc5R1MEsnt2zCAxlZrjwsMxzDMWOy/xbsC3GapBD2IafD4zNehQdJr+OLvbb7GdsJbnb7yYVyQc4dLYA8UfkoKEDaDiFwyaGuylOU3MIKPDyqpV5MK0lV/aKIiteClOM9KGP49fXp3Nfd38wL9A8XSJd8c5fxKgycMiXChY14Ccg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HNRKfifC/WF+bGkHxGcE2HpTt33KTRLsX8dyqEOdJz4=;
 b=W21CouYMe2xcEm1JQzcJQ3oCDPmEp9kn5ZFEv6oyTrhIqFAwiwlh9ZlDGBfndhhGLi8jF71cSvzGjwhTUOK6h3Q+QuAP5kyiIxj/RMbawvvxVdYcaT46UzZcMjpK6E5kMQxDriKoPK+Fk5fy49P5+yEgjgsJAoDRJpAZvFhk48A=
Received: from BY1P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::9)
 by PH0PR12MB7094.namprd12.prod.outlook.com (2603:10b6:510:21d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:27 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::84) by BY1P220CA0014.outlook.office365.com
 (2603:10b6:a03:59d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:26 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:26 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:22 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, YiPeng Chai <YiPeng.Chai@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 31/38] drm/amd/ras: set RMA when a bad page falls in the
 critical region
Date: Mon, 28 Dec 2026 10:51:29 +0800
Message-ID: <20261228025136.2488454-31-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|PH0PR12MB7094:EE_
X-MS-Office365-Filtering-Correlation-Id: d8848555-102a-4374-a264-08df648de2c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: eeAQXp1kyQRgQ3wuW70cNTj/Sx0z7kbYxIBLXoPizssHuPASmaIgefZqUPH7QydsoM1Vk8T/d1NXGcs0Pp+JLP+JBkQWGNbZ9yHhco/aM5M7nGAnwTh6dzJS2G8Pi1rHD100YEzSkqA64EsLGzvmnSRwyhriM9QEq9MjBnq5TSJgUp36BVvm0p3ObgK+WKmDq09lnweH6nQwdj4Dll8pfW6GEVgNQNJZ0NHDIcWhyebCosxOBy+2KWHQgPEivr6I/3985KdCOFIC8x/ZX+soozJ7cgOjXHJO0Qlw7wmxv7Sgzh6TEY7b7TeUr6NlffN5JBWRiD4egCMXCnpQUH8BVgSXiyK3Hmc3myvYtBwcoo2tAQwhBpoTGd5kuigPRGnkl4b59l6VCjeyQJT0gPRWDRqwbMynfTjcwcZvKRMKaUv/THIHaxBBu3rTbwVZF7Pe/SCdm3JfnKLL76AG5xTx6dmDfOQeAJc5hIdY+Yf2OaPmpMu7j/yWEp7M1b62aW6NEU9qHyNTaAVOnkSlHfKqFnCxPL6Tzq3jYfmU+cUp1Xpl8rhF3tvw4D9MkPCnkhNzq6jZHNy/8bu1yM0EqnNWvBpP1J1QH0oITh9f4wyM3PYFZuxwv5HTxhdg+twdlw3iugwuoQt2P/ayKe3TgKsmxhyFqMt7AMCfcu+7ysI5nltlqZ7M65i+vZzGr26352ua5WnzFqbEf6TA4uFqHev2rQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fnvrfksiSBVxn1Ekp7IVC/oh+bXgn6aBXoFPrvG05dDYd25qhzvc3J2XocJeiGv2bdaRZ0rjAvSzyhtzBX1r352qV2s7Nu0ej3uGVf419DktsG6HDgsGkJXPJF5Cu7ZuCaYiSp+49YBydFTGtBNH7SDtxiw7loLL9p0vUtiTsqKUKI9ubTAUxgIxf5xBp8Gt+h1D5LISgaagizEAO+lyYi0gklw+l3M7cTrIPHyfV7SzZLLYUNQgn8vitlhnCmnhUlWK1nFk5d0h3D11SV4mRYqrrvQoD7OewI46yyI0Lo9s7mgXd/kMNORh+5WE3SLevsUxFVad7lW/yg2rWHDhg+bBWhkTs1IA4mgWFTCFWaCCFOEGbhaYPQQzvKhJMIG8ANSIfj1WVbN9FXIWQc1Hu6uhvP3d41ch5IPxejns932vga1HTIERNEzd+ITQZ+Z0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:26.5969 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8848555-102a-4374-a264-08df648de2c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7094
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

Set RMA when a bad page falls in the critical region.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  | 46 ++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 3376a405d084..403cb882bc96 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -121,6 +121,32 @@ static int amdgpu_ras_sys_gen_seqno(struct ras_core_context *ras_core,
 
 }
 
+static bool amdgpu_ras_sys_is_critical_region(struct ras_core_context *ras_core,
+			uint64_t pfn)
+{
+	struct amdgpu_device *adev = (struct amdgpu_device *)ras_core->dev;
+	uint64_t reserve_size = 0, offset = 0;
+	uint64_t addr = RAS_PFN_TO_ADDR(pfn);
+
+	if (!adev->asic_funcs || !adev->asic_funcs->get_fw_reserved_info)
+		return false;
+
+	/* offset is relative to VRAM start, same as the bad page address */
+	adev->asic_funcs->get_fw_reserved_info(adev, &reserve_size, &offset);
+
+	return reserve_size && (addr >= offset) && (addr < offset + reserve_size);
+}
+
+static bool amdgpu_ras_sys_check_critical_region_rma(struct ras_core_context *ras_core,
+			uint64_t pfn)
+{
+	if (!amdgpu_ras_sys_is_critical_region(ras_core, pfn))
+		return false;
+
+	ras_core->is_rma = true;
+	return true;
+}
+
 static int amdgpu_ras_early_init_reserve_badpage(struct ras_core_context *ras_core,
 			uint64_t pfn)
 {
@@ -128,6 +154,12 @@ static int amdgpu_ras_early_init_reserve_badpage(struct ras_core_context *ras_co
 	void *va;
 	int ret;
 
+	if (amdgpu_ras_sys_check_critical_region_rma(ras_core, pfn)) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Early init: Bad page 0x%llx is in critical region, set RMA!\n",
+			RAS_PFN_TO_ADDR(pfn));
+	}
+
 	ret = amdgpu_bo_create_kernel_at(ras_core->dev, RAS_PFN_TO_ADDR(pfn),
 			AMDGPU_GPU_PAGE_SIZE, &bo, &va);
 	if (ret) {
@@ -140,6 +172,18 @@ static int amdgpu_ras_early_init_reserve_badpage(struct ras_core_context *ras_co
 	return ret;
 }
 
+static int amdgpu_ras_sys_reserve_bad_page(struct ras_core_context *ras_core,
+			uint64_t pfn)
+{
+	if (amdgpu_ras_sys_check_critical_region_rma(ras_core, pfn)) {
+		RAS_DEV_ERR(ras_core->dev,
+			"Bad page 0x%llx is in critical region, set RMA!\n",
+			RAS_PFN_TO_ADDR(pfn));
+	}
+
+	return amdgpu_ras_reserve_page(ras_core->dev, pfn);
+}
+
 static int amdgpu_ras_sys_event_notifier(struct ras_core_context *ras_core,
 				   enum ras_notify_event event_id, void *data)
 {
@@ -154,7 +198,7 @@ static int amdgpu_ras_sys_event_notifier(struct ras_core_context *ras_core,
 		amdgpu_ras_sys_poison_consumption_event(ras_core, data);
 		break;
 	case RAS_EVENT_ID__RESERVE_BAD_PAGE:
-		ret = amdgpu_ras_reserve_page(ras_core->dev, *(uint64_t *)data);
+		ret = amdgpu_ras_sys_reserve_bad_page(ras_core, *(uint64_t *)data);
 		break;
 	case RAS_EVENT_ID__EARLY_INIT_RESERVE_PAGE:
 		ret = amdgpu_ras_early_init_reserve_badpage(ras_core, *(uint64_t *)data);
-- 
2.43.0

