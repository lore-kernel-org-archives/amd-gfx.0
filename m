Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C97B606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SFj904Df
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE1A910F2B5;
	Thu, 31 Dec 2026 07:14:43 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012008.outbound.protection.outlook.com [52.101.48.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E4E710F2A4
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSPiwV60nXswUq/DwtXtWdRrFQmw1cO3GP4stqI7OKI5qrrQI7nbI/6FBDOhW/M5QeaXtbB1MphQvVSnwUCAt5mNbiookmoAIEg7XJFE+gFoe/DoJWtP4l3BHn9frXrpJtx3X94rDOhhOB1Z4Igfuj9qH3CBiktE9qGyDLb3z5oNE3HFxwQmhB40vQ0UW8DujaTRlnYkXluYf+dsgZlrQwcw/kPDs+EFPrf8EyaT95bWpv7LSwiMBtVd/zFZsnZ0+UYuh6TEPcHivf2zcsPKtSJDT6KuEVWxnovilT4JXyb2UpKvgFvHXvx3YbE/2YyBh2377SYclj/UMqwZ7qiVBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r8/hvKEDLqZCggz2rldMgzYharBMMSLlHD2EeEOcmGY=;
 b=nGXWoYzaipERUTn7tv9uY3AfkTDjKAJ1Mu2ADf9SIm0G/8de5KBsgUaAY4VeKBJ0axHxbrPeIrX5bRChK4Ma9/1wjzmX1oZE4SDTScs/Nd0I0d4BSfXgdM/Jh8/rHlyrpEqj+BnbtVGjSeavoy4wLJpuYPlmUtzotlsA6oykuXChlBUTpp8ddNQE76FDQCI9si47opM5lG5zClNCJQytYeI0HKdYKR9tZtmHLNdVd/YEn5VnA9svc0TAtF57HsXh1zyk1kSRnYyOFVmuV6Ude9ijTejLUXs/ORna/FLMGOQWxbJcs+gdAuA4FQ6k8ppjNr6O492DUcj8eOPJA7lGDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r8/hvKEDLqZCggz2rldMgzYharBMMSLlHD2EeEOcmGY=;
 b=SFj904DfSaqnzzwrbbRtNfBQ3R/6s+YetSMUOwYZqLNOFf2ChPAbp7fkokFq08nhLKvEUSHSR3qeThDUHRX/AoEElNM4Y0QcBZ2C9aiz5TYp0mu+SWsaie5rPT79qqadrztQUptt+tE2YlWE3oFuTQNx4azaWkPi7zYHnrgBzMU=
Received: from PH7PR02CA0013.namprd02.prod.outlook.com (2603:10b6:510:33d::21)
 by IA1PR12MB9497.namprd12.prod.outlook.com (2603:10b6:208:593::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:28 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:510:33d:cafe::65) by PH7PR02CA0013.outlook.office365.com
 (2603:10b6:510:33d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B4.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:14:26 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:23 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 26/46] drm/amd/ras: free the bad page BOs reserved at early
 init
Date: Thu, 31 Dec 2026 15:11:02 +0800
Message-ID: <20261231071122.3105806-26-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|IA1PR12MB9497:EE_
X-MS-Office365-Filtering-Correlation-Id: 760ce653-ca46-48e0-72ff-08df670db448
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|261009221227099003|6133799003|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: HPQ7+S4u0a848k9s+6sxp8TNzGz8w/Wo3gzpkDYlErkPpQAmFZj8A4IUFUyv007Wiqv87XpZKQBKdVkMEzUJC2OiJPlj3ZLGDZabwbDZp1PIWanpiyeJk9PfM2xc7+etWIGxO/oFdooVJo4y39fiq34ffC2+VxuZLxM0KKmSn4iqUXGKdBRSCg4Hjb3vKUpXq/xE/KfCN8q6WumpP5vzSVYDuo/jrjCcVNbn4CBSeunTQ4VkQ/nVHrTFfR4jJBp9fNK2s7PgvnkmpWlRwdwmhXs7YqjUyjzl90zUdM5C/MqLPhiaDBLKfTf8VSuPX5yKGdgyhDbMlbn2yF6/wsXDCziqnffADHrIRFBmxKCIUtWvGiquV64MXFUONANBM3NvKYWbNVUan/NaJh0OXkcA934lY0MVZjQSK9XhYieSGfcf1ss641alKTp5cZwR1kh0HNOOIu9MnJVMwZDskyL96iEFwJWdwK0Qqx+vlp+sFk606LwPpPq+LpQh48lY3i6vtuKxjKmDsbjw+E9optKNZ3d3aIW8AwrYabN8vsrA7RTYIcrepIaXWLzVD5GWI4Kbh3fhTCgMXIAGYOWL4tWPE0M4e6zB6CUBaLmFBoQruv2RKO/NSXOrRX/G8rYVYHA56BPoO4dPGzojg0OohbMm4t1z3OGlYUqHqzpWJNycJoyA0M8uKyQcb7FCWTE7JtynjeqvgoiEvZl5XJ7kaCmy9A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(261009221227099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: u27TkxZXydbiICUy1HUd1rMPM9XYsjkiYWLIoUDZM6j/5OIVrWqRAc/jE/VjNsVz0tn0Ac4txHiE73QdksFb2TxEGicAT+nqT0637q081w0x94CDFgGznl2hJZTfGl8Ng9XA8XYj7hksVGVI9Reo7acoXcYMsqTMTn5lPCV5Si3+HnIEFDD2br5R1JKuj3hKPMmmvgfl8dqEkuyLK0IiBL8SNwpD9xnPhIgOgxoUTSXW6rKlrGdBohriNsogEbviJzwiavXo3189NXzH/zbx0PvlXAocIPbAe6FYvIP2DNzGz8vKUb4lZ7DUQ/e1ft+n9VS+KBGj6I3WzpgCBgvQz4MvGwb2wRg3O0WjVvjNA2rPae4tZw3Rm8oSIWyXOPt64bp6q0urA/2Ta2OzlhAc+2jZHioVn1wLVqRQ+6rgO7e67uw0RCDDCaPYoQwKCtLj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:26.6100 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 760ce653-ca46-48e0-72ff-08df670db448
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9497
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

The bad pages reserved during early init are pinned kernel BOs whose
handles are dropped right after creation, so they are never freed. When
the VRAM manager is torn down on driver unload or a failed init, the
buddy allocator still has blocks in use and warns.

Keep the BOs in an xarray indexed by pfn and free them before the VRAM
manager is finalized.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  1 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  | 15 +++++++++++++++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h  |  3 +++
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  | 19 +++++++++++++------
 4 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 642150d60c4b..b90cc4523a97 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -2345,6 +2345,7 @@ void amdgpu_ttm_fini(struct amdgpu_device *adev)
 	amdgpu_ttm_free_mmio_remap_bo(adev);
 	amdgpu_ttm_unmark_vram_reserved(adev, AMDGPU_RESV_FW_VRAM_USAGE);
 	amdgpu_ttm_unmark_vram_reserved(adev, AMDGPU_RESV_DRV_VRAM_USAGE);
+	amdgpu_ras_mgr_free_early_rsv_bos(adev);
 
 	if (adev->mman.aper_base_kaddr) {
 		iounmap(adev->mman.aper_base_kaddr);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 6003ba0b88b5..cc661d0e32ca 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -383,6 +383,7 @@ int amdgpu_ras_mgr_sw_init(struct amdgpu_device *adev, struct ras_module_param *
 
 	con->ras_mgr = ras_mgr;
 	ras_mgr->adev = adev;
+	xa_init(&ras_mgr->early_rsv_bos);
 
 	ras_mgr->ras_core = amdgpu_ras_mgr_create_ras_core(adev, param);
 	if (!ras_mgr->ras_core) {
@@ -945,6 +946,20 @@ int amdgpu_ras_mgr_early_init_service(struct amdgpu_device *adev)
 	return ret;
 }
 
+void amdgpu_ras_mgr_free_early_rsv_bos(struct amdgpu_device *adev)
+{
+	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
+	struct amdgpu_bo *bo;
+	unsigned long pfn;
+
+	if (!ras_mgr)
+		return;
+
+	xa_for_each(&ras_mgr->early_rsv_bos, pfn, bo)
+		amdgpu_bo_free_kernel(&bo, NULL, NULL);
+	xa_destroy(&ras_mgr->early_rsv_bos);
+}
+
 int amdgpu_ras_mgr_dump_raw_eeprom_table(struct amdgpu_device *adev,
 		u8 *buf, u32 buf_size, u32 *valid_size)
 {
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 9f127d815b43..e47964ed4ed2 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -61,6 +61,8 @@ struct amdgpu_ras_mgr {
 
 	bool is_paused;
 	struct completion ras_event_done;
+
+	struct xarray early_rsv_bos;
 };
 
 extern const struct amdgpu_ip_block_version ras_v1_0_ip_block;
@@ -69,6 +71,7 @@ int amdgpu_ras_mgr_sw_init(struct amdgpu_device *adev,
 		struct ras_module_param *param);
 int amdgpu_ras_mgr_sw_fini(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_early_init_service(struct amdgpu_device *adev);
+void amdgpu_ras_mgr_free_early_rsv_bos(struct amdgpu_device *adev);
 struct amdgpu_ras_mgr *amdgpu_ras_mgr_get_context(
 			struct amdgpu_device *adev);
 int amdgpu_enable_uniras(struct amdgpu_device *adev, bool enable);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 403cb882bc96..1e28a52778c4 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -150,18 +150,25 @@ static bool amdgpu_ras_sys_check_critical_region_rma(struct ras_core_context *ra
 static int amdgpu_ras_early_init_reserve_badpage(struct ras_core_context *ras_core,
 			uint64_t pfn)
 {
-	struct amdgpu_bo *bo;
-	void *va;
+	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(ras_core->dev);
+	struct amdgpu_bo *bo = NULL;
 	int ret;
 
-	if (amdgpu_ras_sys_check_critical_region_rma(ras_core, pfn)) {
+	if (amdgpu_ras_sys_check_critical_region_rma(ras_core, pfn))
 		RAS_DEV_ERR(ras_core->dev,
 			"Early init: Bad page 0x%llx is in critical region, set RMA!\n",
 			RAS_PFN_TO_ADDR(pfn));
-	}
 
-	ret = amdgpu_bo_create_kernel_at(ras_core->dev, RAS_PFN_TO_ADDR(pfn),
-			AMDGPU_GPU_PAGE_SIZE, &bo, &va);
+	ret = xa_reserve(&ras_mgr->early_rsv_bos, pfn, GFP_KERNEL);
+	if (!ret) {
+		ret = amdgpu_bo_create_kernel_at(ras_core->dev,
+						 RAS_PFN_TO_ADDR(pfn),
+						 AMDGPU_GPU_PAGE_SIZE, &bo, NULL);
+		if (ret)
+			xa_release(&ras_mgr->early_rsv_bos, pfn);
+		else
+			xa_store(&ras_mgr->early_rsv_bos, pfn, bo, GFP_KERNEL);
+	}
 	if (ret) {
 		ras_core->is_rma = true;
 		RAS_DEV_ERR(ras_core->dev,
-- 
2.43.0

