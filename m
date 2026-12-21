Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6E2606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bzNlrdzy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC20F10E897;
	Mon, 21 Dec 2026 06:49:28 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010051.outbound.protection.outlook.com [52.101.56.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C339D10E82B
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PGhSfq5yUDkhuO+nz7mrCyNmDZj7wdrnnUcv3ZCWv+THvNF8SrQhvlS+wuY42dJ+09vMtwjvYrOof7Fh2g5lAgFXblI0Bt8YSi4Jb7hknc/LUqV6aD3Fq1sOZroEGkZzMQadregrKDWenenMg2UdxOA3CEv6iS3+3EYCd7SSzfnOVaXR2P5SbHPk9y4+Hvh/Cq9HNdrdDeOrEPCk2yUljcXjM/cew++Ppr7TdxsxmEyYgVckGbQK+VOfAJkWNn1xiFrKGBq2j7V3LjXkYj2M7xXXX6hAG3XlQki1ikTsFbYLTZC4yVehw4BuRpb/LPhDIlxPinq+vKSYWw23F2qX+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d0AnGnKJMIDkvuFwFhk8uyjIRZmVpaYhbAfPuoJ35uM=;
 b=n/rYSPwUxrIEfI6hHvHD2PCwGrMVAGkNih4lIj+o76T94FQBuQSZU7/EOGHKcH41zObqAwt1Dkr1KYyDV3qtoI1lQ+FPfzoQ+Hhail8GXYdy/BbNNIeZkv05o0rv33wP/SIHYbdEagQQQGd7+inK31WcTjcjFalWCAugb5VnlIIV31VMItXOEaIHJs9rouM1RE1iaf6xb7xkY1MaMLTm0M6e0A1q6+sJmCwDgJG87P6F4GHXBblzJNR/9f7EWM+QmA9BG6aCBr6HjUZfrzMNl8Gv+yRBw0n5hNTUaxUWlOIb1p7lb4ZlhwacbBQqJ+kcV89G6Jy4yraZ0Cv6pWfKIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d0AnGnKJMIDkvuFwFhk8uyjIRZmVpaYhbAfPuoJ35uM=;
 b=bzNlrdzy7uMnRA90sYAP8pGgposGp3xgKX7WkJPyxfPsDxxzmuGlLgxHHanylA8LbtwWVGvgFSBSy/BGYrAxFS+kfzubU/NgoBAqBm1jAE1kPRETmXwuEVFmqY0ThYOC7LIej2jVay/klFmdesG82i8Q9HlT5bxoFwQVijDqMvE=
Received: from DM6PR10CA0008.namprd10.prod.outlook.com (2603:10b6:5:60::20) by
 DS0PR12MB6584.namprd12.prod.outlook.com (2603:10b6:8:d0::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 06:49:13 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::94) by DM6PR10CA0008.outlook.office365.com
 (2603:10b6:5:60::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:13 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:07 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 11/30] drm/amdkfd: handle ras rlc poison consumption for gfx
 v12_1_0
Date: Mon, 21 Dec 2026 14:47:43 +0800
Message-ID: <20261221064803.1501415-11-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|DS0PR12MB6584:EE_
X-MS-Office365-Filtering-Correlation-Id: 6502a5d0-3cd7-4bf6-cf23-08df5f2e85fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|261009220027099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: H61OLj6pPk4KL4dPTxYUL99duOPzo9fVYemKFohTnAyl3u5ItQEAe2cmdUFUT4Erkm9DbZ94mL9Uf6m8r1G5HXuc1QUJz8PwB5DI9wobw8/XO884BGCtVuao0c7eTv3Qm84pRjks05e2FS9f1cNmPddpni4/tm6VNZQK091v8tTuoaIg+dtE+pDcL+sxgde/aiK8oolNSKPkdsPYcI+Npsyjy2fTiQYbMkHEx83Ixfd/2UbD/ac9OZ8NGmxfu3UPIzdBpUbpc6Xcff6M3MMWSzvQUwdQ1UtWR+W6It/ALvaJzAKLG3BxEE4xGLoOe2i608EokgFB2XRi1ilEovkzs+ifBhF99jdQ1WR8/B34PwNvuKx1rve4kCL1Aa99OYJl+5GoJXk7SeUT//aaa+QhPSIgAKMAiksc4YRjTh3bH3KrubVgxwVUYxmNLCJEGJr1ROlVitEslt9S5yN7kERg/sQxO4KwI8oFeNlMbt62PIMSVv2d3cjT8T3BhAeEUnCSDruWokOEkVrmXX8qMNN6BMC1zoH06Mwfr5c3CWAbTf2vFIdQneAH3aqOKZ8M/UyOVPjE2sr2/UGEFpS325YwlGIp4hFGHRZ7CjaYDv9NYwQG6w5mOt+wT5jFyiwyGdyU93z1adHVaFeLZyVMXwc8TuyYuciDLLMVpKIRJcULceYUszyUyb9SCA5EpdfnfbRcH0YumFGm7bLGKtpJ0Pcj1Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009220027099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DfeYU4lB19rD8nljEgxnHvec4hWPFmWLqoTzZQRMvwejGulpRdjRTSEdfQWOgLWMGQM+i5sVF9pyGB3ks0+jgFSMWq4+hjc/akllDPROwCcC0mzEEaStT4FZjInIBnXFPCxEDLS9l4LJFIi6eUODuUTEp+pq48hlYx3z3a4Vb+Cxcbn6lVN3jmE4KnaLVYnC8XCNvIMsD5W7ATep6fL8LvVdd72GOOk7knvx5u8ls1UfFFpyzQ552qK7ly0qCeJnEfyhOnsoZa9DCuFuIoAMtEFA9+VkhbGS/pBodTb/VUXMQQVfZUKO6MdsrYqEPEW1N5DoR1pcyzXepDwvjF2clIdiUr5fkfU2AinoaPOHmKGOwWuSxTTKOAvpnHW+LzW5fC/4XelU6nvxuHO8I+WMtOrhgh0BuYmusmo3vEeG41LQhT5R/I/ER2gqwzvnFPyU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:13.0524 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6502a5d0-3cd7-4bf6-cf23-08df5f2e85fd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6584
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

Handle ras rlc poison consumption for gfx v12_1_0.

v2:
  Add partition_mask and xcc_mask on poison interrupt.

v3:
  Use RLC_RLCS_FED_RESP to identify SDMA FED errors.

v4:
  Change default RLC poison reset to mode3.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    | 22 +++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    | 17 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h       | 12 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c       | 31 +++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_umc.h       |  3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c       | 16 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h       |  2 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c        | 40 +++++++---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c       | 77 +++++++++++++++++++
 .../drm/amd/amdkfd/kfd_int_process_v12_1.c    | 71 +++++++----------
 .../gpu/drm/amd/amdkfd/kfd_int_process_v9.c   |  7 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h         |  3 +
 drivers/gpu/drm/amd/ras/core/ras.h            |  6 ++
 drivers/gpu/drm/amd/ras/core/ras_process.c    | 18 +++--
 drivers/gpu/drm/amd/ras/core/ras_process.h    |  2 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  |  4 +-
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h  |  4 +-
 .../drm/amd/ras/ras_mgr/amdgpu_ras_process.c  |  8 +-
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c  |  2 +-
 19 files changed, 255 insertions(+), 90 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
index 7f6c172e7e53..d184208994be 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -820,16 +820,20 @@ bool amdgpu_amdkfd_is_fed(struct amdgpu_device *adev)
 }
 
 void amdgpu_amdkfd_ras_pasid_poison_consumption_handler(struct amdgpu_device *adev,
-				enum amdgpu_ras_block block, uint16_t pasid,
-				pasid_notify pasid_fn, void *data, uint32_t reset)
+				const struct amdgpu_ras_poison_info *poison)
 {
-	amdgpu_umc_pasid_poison_handler(adev, block, pasid, pasid_fn, data, reset);
+	amdgpu_umc_pasid_poison_handler(adev, poison);
 }
 
 void amdgpu_amdkfd_ras_poison_consumption_handler(struct amdgpu_device *adev,
 	enum amdgpu_ras_block block, uint32_t reset)
 {
-	amdgpu_umc_pasid_poison_handler(adev, block, 0, NULL, NULL, reset);
+	struct amdgpu_ras_poison_info poison = {
+		.block = block,
+		.reset = reset,
+	};
+
+	amdgpu_umc_pasid_poison_handler(adev, &poison);
 }
 
 int amdgpu_amdkfd_send_close_event_drain_irq(struct amdgpu_device *adev,
@@ -966,6 +970,16 @@ bool amdgpu_amdkfd_compute_active(struct amdgpu_device *adev, uint32_t node_id)
 	return kgd2kfd_compute_active(adev->kfd.dev, node_id);
 }
 
+int amdgpu_amdkfd_process_poison_consumption(struct amdgpu_device *adev,
+		struct amdgpu_iv_entry *entry,
+		const struct amdgpu_ras_poison_info *poison)
+{
+	if (!adev->kfd.init_complete)
+		return -ENODEV;
+
+	return kgd2kfd_process_poison_consumption(adev->kfd.dev, entry, poison);
+}
+
 /* Config CGTT_SQ_CLK_CTRL */
 int amdgpu_amdkfd_config_sq_perfmon(struct amdgpu_device *adev, uint32_t xcp_id,
 	bool core_override_enable, bool reg_override_enable, bool perfmon_override_enable)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 9890b64362e7..7f574343e1d4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -57,6 +57,7 @@ enum TLB_FLUSH_TYPE {
 struct amdgpu_device;
 struct kfd_process_device;
 struct amdgpu_reset_context;
+struct amdgpu_ras_poison_info;
 
 enum kfd_mem_attachment_type {
 	KFD_MEM_ATT_SHARED,	/* Share kgd_mem->bo or another attachment's */
@@ -289,6 +290,9 @@ int amdgpu_amdkfd_stop_sched(struct amdgpu_device *adev, uint32_t node_id);
 int amdgpu_amdkfd_config_sq_perfmon(struct amdgpu_device *adev, uint32_t xcp_id,
 	bool core_override_enable, bool reg_override_enable, bool perfmon_override_enable);
 bool amdgpu_amdkfd_compute_active(struct amdgpu_device *adev, uint32_t node_id);
+int amdgpu_amdkfd_process_poison_consumption(struct amdgpu_device *adev,
+		struct amdgpu_iv_entry *entry,
+		const struct amdgpu_ras_poison_info *poison);
 int amdgpu_amdkfd_reset_mes_queue(struct amdgpu_device *adev,
 				  uint32_t node_id,
 				  int queue_type,
@@ -368,8 +372,7 @@ void amdgpu_amdkfd_ras_poison_consumption_handler(struct amdgpu_device *adev,
 			enum amdgpu_ras_block block, uint32_t reset);
 
 void amdgpu_amdkfd_ras_pasid_poison_consumption_handler(struct amdgpu_device *adev,
-			enum amdgpu_ras_block block, uint16_t pasid,
-			pasid_notify pasid_fn, void *data, uint32_t reset);
+			const struct amdgpu_ras_poison_info *poison);
 
 bool amdgpu_amdkfd_is_fed(struct amdgpu_device *adev);
 bool amdgpu_amdkfd_bo_mapped_to_dev(void *drm_priv, struct kgd_mem *mem);
@@ -480,6 +483,9 @@ int kgd2kfd_stop_sched(struct kfd_dev *kfd, uint32_t node_id);
 int kgd2kfd_stop_sched_all_nodes(struct kfd_dev *kfd);
 int amdgpu_amdkfd_stop_sched_all(struct amdgpu_device *adev);
 bool kgd2kfd_compute_active(struct kfd_dev *kfd, uint32_t node_id);
+int kgd2kfd_process_poison_consumption(struct kfd_dev *kfd,
+		struct amdgpu_iv_entry *entry,
+		const struct amdgpu_ras_poison_info *poison);
 bool kgd2kfd_vmfault_fast_path(struct amdgpu_device *adev, struct amdgpu_iv_entry *entry,
 			       bool retry_fault);
 void kgd2kfd_lock_kfd(void);
@@ -607,6 +613,13 @@ static inline bool kgd2kfd_compute_active(struct kfd_dev *kfd, uint32_t node_id)
 	return false;
 }
 
+static inline int kgd2kfd_process_poison_consumption(struct kfd_dev *kfd,
+		struct amdgpu_iv_entry *entry,
+		const struct amdgpu_ras_poison_info *poison)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline bool kgd2kfd_vmfault_fast_path(struct amdgpu_device *adev, struct amdgpu_iv_entry *entry,
 				      bool retry_fault)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
index 84799c39ef81..c789dc6e196e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.h
@@ -391,6 +391,8 @@ enum amdgpu_ras_error_query_mode {
 
 #define AMDGPU_RAS_GPU_RESET_MODE2_RESET  (0x1 << 0)
 #define AMDGPU_RAS_GPU_RESET_MODE1_RESET  (0x1 << 1)
+#define AMDGPU_RAS_GPU_RESET_RMA_RESET    (0x1 << 2)
+#define AMDGPU_RAS_GPU_RESET_MODE3_RESET  (0x1 << 3)
 
 struct amdgpu_ras_err_status_reg_entry {
 	uint32_t hwip;
@@ -465,6 +467,16 @@ struct ras_query_context {
 typedef int (*pasid_notify)(struct amdgpu_device *adev,
 		uint16_t pasid, void *data);
 
+struct amdgpu_ras_poison_info {
+	uint32_t xcc_mask;
+	uint32_t partition_mask;
+	uint32_t block;
+	uint32_t pasid;
+	uint32_t reset;
+	pasid_notify pasid_fn;
+	void *data;
+};
+
 struct ras_err_pages {
 	uint32_t count;
 	uint64_t *pfn;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
index 34702e5cb1b6..7ec51bffe51c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
@@ -227,20 +227,23 @@ static int amdgpu_umc_do_page_retirement(struct amdgpu_device *adev,
 }
 
 int amdgpu_umc_pasid_poison_handler(struct amdgpu_device *adev,
-			enum amdgpu_ras_block block, uint16_t pasid,
-			pasid_notify pasid_fn, void *data, uint32_t reset)
+			const struct amdgpu_ras_poison_info *poison)
 {
 	int ret = AMDGPU_RAS_SUCCESS;
+	uint32_t reset = poison->reset;
 	struct ras_ih_info ih_info = {
-		.block = block,
-		.pasid = pasid,
-		.reset = reset,
-		.pasid_fn = pasid_fn,
-		.data = data,
+		.block = poison->block,
+		.pasid = poison->pasid,
+		.reset = poison->reset,
+		.pasid_fn = poison->pasid_fn,
+		.data = poison->data,
+		.xcc_mask = poison->xcc_mask,
+		.partition_mask = poison->partition_mask,
 	};
 
-	if (adev->gmc.xgmi.connected_to_cpu ||
-		adev->gmc.is_app_apu) {
+	if (!(amdgpu_uniras_enabled(adev) &&
+	      amdgpu_ip_version(adev, GC_HWIP, 0) >= IP_VERSION(12, 1, 0)) &&
+	    (adev->gmc.xgmi.connected_to_cpu || adev->gmc.is_app_apu)) {
 		if (reset) {
 			/* MCA poison handler is only responsible for GPU reset,
 			 * let MCA notifier do page retirement.
@@ -279,7 +282,7 @@ int amdgpu_umc_pasid_poison_handler(struct amdgpu_device *adev,
 		    (amdgpu_ip_version(adev, GC_HWIP, 0) >= IP_VERSION(12, 1, 0)))
 			amdgpu_ras_mgr_dispatch_interrupt(adev, &ih_info);
 		else if (adev->virt.ops && adev->virt.ops->ras_poison_handler)
-			adev->virt.ops->ras_poison_handler(adev, block);
+			adev->virt.ops->ras_poison_handler(adev, poison->block);
 		else
 			dev_warn(adev->dev,
 				"No ras_poison_handler interface in SRIOV!\n");
@@ -291,8 +294,12 @@ int amdgpu_umc_pasid_poison_handler(struct amdgpu_device *adev,
 int amdgpu_umc_poison_handler(struct amdgpu_device *adev,
 			enum amdgpu_ras_block block, uint32_t reset)
 {
-	return amdgpu_umc_pasid_poison_handler(adev,
-				block, 0, NULL, NULL, reset);
+	struct amdgpu_ras_poison_info poison = {
+		.block = block,
+		.reset = reset,
+	};
+
+	return amdgpu_umc_pasid_poison_handler(adev, &poison);
 }
 
 int amdgpu_umc_process_ras_data_cb(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.h
index 9e6d8681b073..45ff2f6ad200 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.h
@@ -121,8 +121,7 @@ int amdgpu_umc_ras_late_init(struct amdgpu_device *adev, struct ras_common_if *r
 int amdgpu_umc_poison_handler(struct amdgpu_device *adev,
 			enum amdgpu_ras_block block, uint32_t reset);
 int amdgpu_umc_pasid_poison_handler(struct amdgpu_device *adev,
-			enum amdgpu_ras_block block, uint16_t pasid,
-			pasid_notify pasid_fn, void *data, uint32_t reset);
+			const struct amdgpu_ras_poison_info *poison);
 int amdgpu_umc_process_ecc_irq(struct amdgpu_device *adev,
 		struct amdgpu_irq_src *source,
 		struct amdgpu_iv_entry *entry);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
index c8f2a063492b..9184a9e27f69 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
@@ -434,6 +434,22 @@ int amdgpu_xcp_get_inst_details(struct amdgpu_xcp *xcp,
 	return 0;
 }
 
+uint32_t amdgpu_xcp_xcc_mask_to_partition_mask(struct amdgpu_xcp_mgr *xcp_mgr,
+					       uint32_t xcc_mask)
+{
+	struct amdgpu_xcp *xcp;
+	uint32_t inst_mask, partition_mask = 0;
+	int i;
+
+	for_each_xcp(xcp_mgr, xcp, i) {
+		if (!amdgpu_xcp_get_inst_details(xcp, AMDGPU_XCP_GFX, &inst_mask) &&
+		    (inst_mask & xcc_mask))
+			partition_mask |= BIT(xcp->id);
+	}
+
+	return partition_mask;
+}
+
 int amdgpu_xcp_dev_register(struct amdgpu_device *adev,
 			const struct pci_device_id *ent)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index 2f595c221cf4..fdd47ff52a4c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -178,6 +178,8 @@ int amdgpu_xcp_get_partition(struct amdgpu_xcp_mgr *xcp_mgr,
 int amdgpu_xcp_get_inst_details(struct amdgpu_xcp *xcp,
 				enum AMDGPU_XCP_IP_BLOCK ip,
 				uint32_t *inst_mask);
+uint32_t amdgpu_xcp_xcc_mask_to_partition_mask(struct amdgpu_xcp_mgr *xcp_mgr,
+					       uint32_t xcc_mask);
 
 int amdgpu_xcp_dev_register(struct amdgpu_device *adev,
 				const struct pci_device_id *ent);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index e3cbb45e9c43..5d8dce7a727d 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -3689,28 +3689,44 @@ static int gfx_v12_1_rlc_poison_irq(struct amdgpu_device *adev,
 				  struct amdgpu_irq_src *source,
 				  struct amdgpu_iv_entry *entry)
 {
-	uint32_t rlc_fed_status = 0;
+	uint32_t rlc_fed_resp;
 	uint32_t ras_blk = RAS_BLOCK_ID__GFX;
+	struct amdgpu_ras_poison_info poison = {0};
 	struct ras_ih_info ih_info = {0};
-	int i, num_xcc;
+	bool kfd_handled = false;
+	int xcc_id;
 
-	num_xcc = NUM_XCC(adev->gfx.xcc_mask);
-	for (i = 0; i < num_xcc; i++)
-		rlc_fed_status |= RREG32(SOC15_REG_OFFSET(GC,
-					GET_INST(GC, i), regRLC_RLCS_FED_STATUS));
+	xcc_id = gfx_v12_1_ih_to_xcc_inst(adev, entry->node_id);
+	if (xcc_id < 0)
+		return -EINVAL;
 
-	if (!rlc_fed_status)
+	rlc_fed_resp =
+		RREG32_SOC15(GC, GET_INST(GC, xcc_id), regRLC_RLCS_FED_RESP);
+	if (!rlc_fed_resp)
 		return 0;
 
-	if (REG_GET_FIELD(rlc_fed_status, RLC_RLCS_FED_STATUS, SDMA0_FED_ERR) ||
-	    REG_GET_FIELD(rlc_fed_status, RLC_RLCS_FED_STATUS, SDMA1_FED_ERR))
+	if (REG_GET_FIELD(rlc_fed_resp, RLC_RLCS_FED_RESP, SDMA0_FED_ACK) ||
+	    REG_GET_FIELD(rlc_fed_resp, RLC_RLCS_FED_RESP, SDMA1_FED_ACK))
 		ras_blk = RAS_BLOCK_ID__SDMA;
 
 	dev_warn(adev->dev, "RLC %d FED IRQ\n", ras_blk);
 
-	ih_info.block = ras_blk;
-	ih_info.reset = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
-	amdgpu_ras_mgr_dispatch_interrupt(adev, &ih_info);
+	poison.xcc_mask = BIT(xcc_id);
+	poison.block = ras_blk;
+	if (entry->pasid &&
+	    !amdgpu_amdkfd_process_poison_consumption(adev, entry, &poison))
+		kfd_handled = true;
+
+	if (!kfd_handled) {
+		ih_info.block = ras_blk;
+		ih_info.reset = AMDGPU_RAS_GPU_RESET_MODE3_RESET;
+		ih_info.xcc_mask = poison.xcc_mask;
+		ih_info.partition_mask =
+			amdgpu_xcp_xcc_mask_to_partition_mask(adev->xcp_mgr,
+							      poison.xcc_mask);
+		amdgpu_ras_mgr_dispatch_interrupt(adev, &ih_info);
+	}
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 3d49a4d3b744..e66efc1290bb 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -39,6 +39,14 @@
 
 #define MQD_SIZE_ALIGNED 768
 
+struct kfd_poison_work {
+	struct work_struct work;
+	struct kfd_node *node;
+	uint32_t pasid;
+	uint32_t ih_id;
+	struct amdgpu_ras_poison_info poison;
+};
+
 /*
  * kfd_locked is used to lock the kfd driver during suspend or reset
  * once locked, kfd driver will stop any further GPU execution.
@@ -1870,6 +1878,75 @@ int kgd2kfd_reset_mes_queue(struct kfd_dev *kfd, uint32_t node_id,
 	return ret;
 }
 
+static void kfd_process_poison_consumption_work(struct work_struct *work)
+{
+	struct kfd_poison_work *pw = container_of(work, struct kfd_poison_work, work);
+	struct kfd_node *node = pw->node;
+	int ret;
+
+	ret = node->kfd->device_info.event_interrupt_class->process_poison_consumption(node,
+			pw->pasid, pw->ih_id, &pw->poison);
+	if (ret)
+		dev_warn(node->adev->dev, "poison consumption of pasid %u failed: %d\n",
+			 pw->pasid, ret);
+
+	kfree(pw);
+}
+
+/* May be called from IRQ context; the handler itself runs on kfd->ih_wq. */
+int kgd2kfd_process_poison_consumption(struct kfd_dev *kfd,
+		struct amdgpu_iv_entry *entry,
+		const struct amdgpu_ras_poison_info *poison)
+{
+	struct kfd_process_device *pdd;
+	struct kfd_poison_work *pw;
+	struct kfd_process *p;
+	struct kfd_node *node;
+	int old_poison;
+
+	if (!kfd || !entry || !entry->pasid)
+		return -EINVAL;
+
+	if (!kfd->init_complete || !kfd->ih_wq)
+		return -ENODEV;
+
+	if (!kfd->device_info.event_interrupt_class ||
+	    !kfd->device_info.event_interrupt_class->process_poison_consumption)
+		return -EOPNOTSUPP;
+
+	/* Fail early so the caller can fall back to a GPU reset. */
+	p = kfd_lookup_process_by_pasid(entry->pasid, &pdd);
+	if (!p)
+		return -ENOENT;
+
+	/* The pasid is per process-device, so pdd->dev is the exact node. */
+	node = pdd->dev;
+	/* Racy early-out only; the handler's atomic_cmpxchg() on p->poison decides. */
+	old_poison = atomic_read(&p->poison);
+	kfd_unref_process(p);
+
+	if (!node || node->kfd != kfd)
+		return -ENOENT;
+
+	if (old_poison)
+		return 0;
+
+	pw = kzalloc_obj(*pw, GFP_ATOMIC);
+	if (!pw)
+		return -ENOMEM;
+
+	INIT_WORK(&pw->work, kfd_process_poison_consumption_work);
+	pw->node = node;
+	pw->pasid = entry->pasid;
+	pw->ih_id = entry->src_id;
+	if (poison)
+		pw->poison = *poison;
+
+	queue_work(kfd->ih_wq, &pw->work);
+
+	return 0;
+}
+
 #if defined(CONFIG_DEBUG_FS)
 
 /* This function will send a package to HIQ to hang the HWS
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v12_1.c b/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v12_1.c
index 4c7ad5aaaebc..1deacc3874f9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v12_1.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v12_1.c
@@ -183,48 +183,33 @@ static void print_sq_intr_info_error(struct kfd_node *dev, uint32_t context_id0,
 		REG_GET_FIELD(context_id0, SQ_INTERRUPT_WORD_ERROR_CTXID1, WGP_ID));
 }
 
-static void event_interrupt_poison_consumption_v12_1(struct kfd_node *node,
-				uint16_t pasid, uint16_t source_id)
+static int event_interrupt_poison_consumption_v12_1(struct kfd_node *node,
+				uint32_t pasid, uint32_t source_id,
+				const struct amdgpu_ras_poison_info *poison)
 {
-	enum amdgpu_ras_block block = 0;
-	int ret = -EINVAL;
-	uint32_t reset = 0;
 	u64 event_id = RAS_EVENT_INVALID_ID;
+	struct amdgpu_ras_poison_info info = {
+		.xcc_mask = poison->xcc_mask,
+		.block = poison->block,
+		.pasid = pasid,
+		.reset = AMDGPU_RAS_GPU_RESET_MODE3_RESET,
+	};
 	struct kfd_process *p = kfd_lookup_process_by_pasid(pasid, NULL);
+	int old_poison;
 
 	if (!p)
-		return;
+		return -ENOENT;
 
 	/* all queues of a process will be unmapped in one time */
-	if (atomic_read(&p->poison)) {
-		kfd_unref_process(p);
-		return;
-	}
-
-	atomic_set(&p->poison, 1);
+	old_poison = atomic_cmpxchg(&p->poison, 0, 1);
 	kfd_unref_process(p);
+	if (old_poison)
+		return 0;
 
-	switch (source_id) {
-	case SOC15_INTSRC_SQ_INTERRUPT_MSG:
-		if (node->dqm->ops.reset_queues)
-			ret = node->dqm->ops.reset_queues(node->dqm, pasid);
-		block = AMDGPU_RAS_BLOCK__GFX;
-		if (ret)
-			reset = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
-		break;
-	case SOC21_INTSRC_SDMA_ECC:
-	default:
-		block = AMDGPU_RAS_BLOCK__GFX;
-		reset = AMDGPU_RAS_GPU_RESET_MODE2_RESET;
-		break;
-	}
+	amdgpu_ras_set_err_poison(node->adev, info.block);
 
 	kfd_signal_poison_consumed_event(node, pasid);
 
-	/*
-	 * resetting queue passes, do page retirement without gpu reset
-	 * resetting queue fails, fallback to gpu reset solution
-	 */
 	if (amdgpu_uniras_enabled(node->adev))
 		event_id = amdgpu_ras_mgr_gen_ras_event_seqno(node->adev,
 					RAS_SEQNO_TYPE_POISON_CONSUMPTION);
@@ -232,8 +217,15 @@ static void event_interrupt_poison_consumption_v12_1(struct kfd_node *node,
 	RAS_EVENT_LOG(node->adev, event_id,
 		      "poison is consumed by source %d, kick off gpu reset flow\n", source_id);
 
-	amdgpu_amdkfd_ras_pasid_poison_consumption_handler(node->adev,
-				block, pasid, NULL, NULL, reset);
+	/* Faulting XCC unknown: fall back to all XCCs of this node's partition. */
+	if (!info.xcc_mask)
+		info.xcc_mask = node->xcc_mask;
+
+	info.partition_mask = amdgpu_xcp_xcc_mask_to_partition_mask(
+					node->adev->xcp_mgr, info.xcc_mask);
+	amdgpu_amdkfd_ras_pasid_poison_consumption_handler(node->adev, &info);
+
+	return 0;
 }
 
 static bool event_interrupt_isr_v12_1(struct kfd_node *node,
@@ -298,7 +290,7 @@ static void event_interrupt_wq_v12_1(struct kfd_node *node,
 {
 	uint16_t source_id, client_id, ring_id, pasid, vmid;
 	uint32_t context_id0, context_id1;
-	uint8_t sq_int_enc, sq_int_priv, sq_int_errtype;
+	uint8_t sq_int_enc, sq_int_priv;
 	struct kfd_vm_fault_info info = {0};
 	struct kfd_hsa_memory_exception_data exception_data;
 
@@ -354,10 +346,6 @@ static void event_interrupt_wq_v12_1(struct kfd_node *node,
 		/* SDMA */
 		else if (source_id == SOC21_INTSRC_SDMA_TRAP)
 			kfd_signal_event_interrupt(pasid, context_id0 & 0xfffffff, 28, true);
-		else if (source_id == SOC21_INTSRC_SDMA_ECC) {
-			event_interrupt_poison_consumption_v12_1(node, pasid, source_id);
-			return;
-		}
 
 		/* SQ */
 		else if (source_id == SOC15_INTSRC_SQ_INTERRUPT_MSG) {
@@ -379,14 +367,6 @@ static void event_interrupt_wq_v12_1(struct kfd_node *node,
 				break;
 			case SQ_INTERRUPT_WORD_ENCODING_ERROR:
 				print_sq_intr_info_error(node, context_id0, context_id1);
-				sq_int_errtype = REG_GET_FIELD(context_id0,
-						SQ_INTERRUPT_WORD_ERROR_CTXID0, TYPE);
-				if (sq_int_errtype != SQ_INTERRUPT_ERROR_TYPE_ILLEGAL_INST &&
-				    sq_int_errtype != SQ_INTERRUPT_ERROR_TYPE_MEMVIOL) {
-					event_interrupt_poison_consumption_v12_1(
-							node, pasid, source_id);
-					return;
-				}
 				break;
 			default:
 				break;
@@ -402,4 +382,5 @@ static void event_interrupt_wq_v12_1(struct kfd_node *node,
 const struct kfd_event_interrupt_class event_interrupt_class_v12_1 = {
 	.interrupt_isr = event_interrupt_isr_v12_1,
 	.interrupt_wq = event_interrupt_wq_v12_1,
+	.process_poison_consumption = event_interrupt_poison_consumption_v12_1,
 };
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v9.c
index 0bd8e781adec..d2d801c8452f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_int_process_v9.c
@@ -193,6 +193,7 @@ static void event_interrupt_poison_consumption_v9(struct kfd_node *dev,
 {
 	enum amdgpu_ras_block block = 0;
 	uint32_t reset = 0;
+	struct amdgpu_ras_poison_info poison = {0};
 	struct kfd_process *p = kfd_lookup_process_by_pasid(pasid, NULL);
 	enum ras_event_type type = RAS_EVENT_TYPE_POISON_CONSUMPTION;
 	u64 event_id;
@@ -284,8 +285,10 @@ static void event_interrupt_poison_consumption_v9(struct kfd_node *dev,
 	RAS_EVENT_LOG(dev->adev, event_id,
 		      "poison is consumed by client %d, kick off gpu reset flow\n", client_id);
 
-	amdgpu_amdkfd_ras_pasid_poison_consumption_handler(dev->adev,
-		block, pasid, NULL, NULL, reset);
+	poison.block = block;
+	poison.pasid = pasid;
+	poison.reset = reset;
+	amdgpu_amdkfd_ras_pasid_poison_consumption_handler(dev->adev, &poison);
 }
 
 static bool context_id_expected(struct kfd_dev *dev)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 07dd981b6498..e47d45440b42 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -233,6 +233,9 @@ struct kfd_event_interrupt_class {
 			bool *patched_flag);
 	void (*interrupt_wq)(struct kfd_node *dev,
 			const uint32_t *ih_ring_entry);
+	int (*process_poison_consumption)(struct kfd_node *node,
+			uint32_t pasid, uint32_t ih_id,
+			const struct amdgpu_ras_poison_info *poison);
 };
 
 struct kfd_device_info {
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index 36e602b88485..106330c10a95 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -245,6 +245,12 @@ struct ras_time {
 	long tm_year;
 };
 
+struct ras_reset_info {
+	uint32_t flags;
+	uint32_t xcc_mask;
+	uint32_t partition_mask;
+};
+
 struct device_system_info {
 	uint32_t device_id;
 	uint32_t vendor_id;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index 87c341e593d3..2037c92ce74b 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -120,7 +120,7 @@ static int ras_process_non_umc_event(struct ras_core_context *ras_core)
 	struct ras_process *ras_proc = &ras_core->ras_proc;
 	struct ras_event_req req;
 	uint32_t event_count = kfifo_len(&ras_proc->event_fifo);
-	uint32_t reset_flags = 0;
+	struct ras_reset_info reset = {0};
 	int ret = 0, i;
 
 	for (i = 0; i < event_count; i++) {
@@ -132,7 +132,11 @@ static int ras_process_non_umc_event(struct ras_core_context *ras_core)
 		ras_core_event_notify(ras_core,
 			RAS_EVENT_ID__POISON_CONSUMPTION, &req);
 
-		reset_flags |= req.reset;
+		if (req.reset) {
+			reset.flags |= req.reset;
+			reset.xcc_mask |= req.xcc_mask;
+			reset.partition_mask |= req.partition_mask;
+		}
 
 		if (req.reset == GPU_RESET_CAUSE_RMA)
 			continue;
@@ -147,10 +151,10 @@ static int ras_process_non_umc_event(struct ras_core_context *ras_core)
 				req.seqno, ras_core_get_ras_block_name(req.block));
 	}
 
-	if (reset_flags) {
+	if (reset.flags) {
 		ret = ras_core_event_notify(ras_core,
-				RAS_EVENT_ID__RESET_GPU, &reset_flags);
-		if (!ret && (reset_flags & GPU_RESET_CAUSE_RMA))
+				RAS_EVENT_ID__RESET_GPU, &reset);
+		if (!ret && (reset.flags & GPU_RESET_CAUSE_RMA))
 			return -RAS_CORE_GPU_IN_MODE1_RESET;
 	}
 
@@ -176,7 +180,9 @@ int ras_process_handle_ras_event(struct ras_core_context *ras_core)
 		ras_umc_dump_fw_records(ras_core);
 
 	if (ras_eeprom_mgr_get_gpu_op_status(ras_core) == RAS_GPU_OP_STATUS_RMA) {
-		uint32_t rma_reset = GPU_RESET_CAUSE_RMA;
+		struct ras_reset_info rma_reset = {
+			.flags = GPU_RESET_CAUSE_RMA,
+		};
 
 		RAS_DEV_ERR(ras_core->dev, "Device is RMA, stop gpu work!\n");
 		ras_core_event_notify(ras_core, RAS_EVENT_ID__RESET_GPU, &rma_reset);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.h b/drivers/gpu/drm/amd/ras/core/ras_process.h
index 28458b50510e..1b1b4a711806 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.h
@@ -32,6 +32,8 @@ struct ras_event_req {
 	uint32_t reset;
 	void *pasid_fn;
 	void *data;
+	uint32_t xcc_mask;
+	uint32_t partition_mask;
 };
 
 struct ras_process {
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 6db8047376bb..411f3b561a3c 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -707,14 +707,14 @@ int amdgpu_ras_mgr_update_ras_ecc(struct amdgpu_device *adev)
 	return ras_core_update_ecc_info(ras_mgr->ras_core);
 }
 
-int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, uint32_t flags)
+int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, struct ras_reset_info *reset)
 {
 	struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
 
 	if (!amdgpu_ras_mgr_is_ready(adev))
 		return -EPERM;
 
-	con->gpu_reset_flags |= flags;
+	con->gpu_reset_flags |= reset->flags;
 	return amdgpu_ras_reset_gpu(adev);
 }
 
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
index 3d4eca4ac2f1..3ee0b874a3ba 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.h
@@ -41,6 +41,8 @@ struct ras_ih_info {
 			uint32_t reset;
 			pasid_notify pasid_fn;
 			void *data;
+			uint32_t xcc_mask;
+			uint32_t partition_mask;
 		};
 	};
 };
@@ -72,7 +74,7 @@ bool amdgpu_uniras_enabled(struct amdgpu_device *adev);
 int amdgpu_ras_mgr_handle_fatal_interrupt(struct amdgpu_device *adev, void *data);
 int amdgpu_ras_mgr_dispatch_interrupt(struct amdgpu_device *adev, struct ras_ih_info *ih_info);
 int amdgpu_ras_mgr_update_ras_ecc(struct amdgpu_device *adev);
-int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, uint32_t flags);
+int amdgpu_ras_mgr_reset_gpu(struct amdgpu_device *adev, struct ras_reset_info *reset);
 uint64_t amdgpu_ras_mgr_gen_ras_event_seqno(struct amdgpu_device *adev,
 			enum ras_seqno_type seqno_type);
 bool amdgpu_ras_mgr_check_eeprom_safety_watermark(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
index 9dd44fb5b885..71dd2b85791d 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
@@ -89,9 +89,13 @@ int amdgpu_ras_process_handle_umc_interrupt(struct amdgpu_device *adev, void *da
 
 int amdgpu_ras_process_handle_unexpected_interrupt(struct amdgpu_device *adev, void *data)
 {
+	struct ras_reset_info reset = {
+		.flags = AMDGPU_RAS_GPU_RESET_MODE1_RESET,
+	};
+
 	kgd2kfd_set_sram_ecc_flag(adev->kfd.dev);
 	amdgpu_ras_set_fed(adev, true);
-	return amdgpu_ras_mgr_reset_gpu(adev, AMDGPU_RAS_GPU_RESET_MODE1_RESET);
+	return amdgpu_ras_mgr_reset_gpu(adev, &reset);
 }
 
 int amdgpu_ras_process_handle_consumption_interrupt(struct amdgpu_device *adev, void *data)
@@ -126,6 +130,8 @@ int amdgpu_ras_process_handle_consumption_interrupt(struct amdgpu_device *adev,
 	req.pasid = ih_info->pasid;
 	req.pasid_fn = ih_info->pasid_fn;
 	req.reset = ih_info->reset;
+	req.xcc_mask = ih_info->xcc_mask;
+	req.partition_mask = ih_info->partition_mask;
 
 	seqno = ras_core_get_seqno(ras_mgr->ras_core,
 				RAS_SEQNO_TYPE_POISON_CONSUMPTION, false);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 291b2a96cbb5..af0bdffca91e 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -170,7 +170,7 @@ static int amdgpu_ras_sys_event_notifier(struct ras_core_context *ras_core,
 		ret = amdgpu_dpm_send_rma_reason(ras_core->dev);
 		break;
 	case RAS_EVENT_ID__RESET_GPU:
-		ret = amdgpu_ras_mgr_reset_gpu(ras_core->dev, *(uint32_t *)data);
+		ret = amdgpu_ras_mgr_reset_gpu(ras_core->dev, data);
 		break;
 	case RAS_EVENT_ID__RAS_EVENT_PROC_BEGIN:
 		ret = amdgpu_ras_process_begin(ras_core->dev);
-- 
2.43.0

