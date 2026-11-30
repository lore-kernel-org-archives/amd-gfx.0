Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2278606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kCi0MJRq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 696D210F459;
	Mon, 30 Nov 2026 20:41:49 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010019.outbound.protection.outlook.com [52.101.46.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 706C310F459
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:41:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Du+4DhpuFHVY+TS98Q3aVbk0whd9OYM46JqGCzmfmt7V3ADlIH5qEllpmVSy/OJsPPzmCiY28YBY6u8T33E24xaOg6G2ZnLPH3RNC1KV9Xub2fJSKOXlcOh8PkUg1RVxoEJv3Ng4NqLcVcJAjSkEdDJll/AqwPZqK9cVLoLrhBTHVIp+nADgR1zZBWe1/jOIbbH795EbeYSuHogCie/Gk7sCYuv+vtfOdfmRbAf0mQYZrsV6jX0XoSRC52ost2XXMF2s0NWgAdSIWxfe4yfqYUH8sTKnh/ro4NMMsFZ8SRYU+8WHxgff3KTYlR67R/UZgO05ATowck1RPO9FVRB6wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NpWOD8VZXAa/OsEfWL5J6EpYVNmXgan9YoDwUy7BT5c=;
 b=GZ8n8YClKXqckJ9onge4y2/wGCGLxL82pcKDR2EBWLx/cUsCjN1e4oSLHWbrg0+1JtgzFlNRJZHYR/9LP2w3rLC94q5VVv2Fy5xzGDoPXndPgvADXWm0NQrGLJPZ5yV9vWf99IDNKU+xuKgdsXBLPGhceV4tKIF93mK1sQaKkcfobsVSIQTAASzMATatn/qt1KClbHinY1fOVQK45DwIhhdWfrgO4MKhuRg4E3kGflJjY2ZWIGkkRphBU/eKwNHkrVtd0SxIVwPsCAUGGra9V6mcJmPXeFPJps5XhOzB+2Z7U/DwOfxHHJMHopb5aZKvCb7EqYr3JMGnhEnzw2i6gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NpWOD8VZXAa/OsEfWL5J6EpYVNmXgan9YoDwUy7BT5c=;
 b=kCi0MJRqnKu31hTRWmNGrTtSlTUG5N8vBSVCI/uZV84vyNfRVlErXF0iMv+Uyva6PMJNMIwmxUrRXS8jTRAYMCm3iJQY6ZZvzXsKGevBt5dvnR+xpVVPOZ7Y/qV5CIQy+YtC6E8osEVT8+q7tMnki2FUnCiU3pajkUF1wd410H0=
Received: from BN9PR03CA0844.namprd03.prod.outlook.com (2603:10b6:408:13d::9)
 by CH1PPFD8936FA16.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::624) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 20:41:40 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:13d:cafe::4e) by BN9PR03CA0844.outlook.office365.com
 (2603:10b6:408:13d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 20:41:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 20:41:40 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:41:38 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v4 2/3] drm/amdgpu: defer amdgpu_vm_pt_clear() to validation
Date: Mon, 30 Nov 2026 15:41:26 -0500
Message-ID: <20261130204127.95599-3-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130204127.95599-1-shahyan.soltani@amd.com>
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|CH1PPFD8936FA16:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fe6f7cc-ae2e-42a6-eb06-08df4f22561b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: dSSHQ5amNpTldlgzuGDybKtSNjfDM1yFRR5CcgMaey2aBra8f/78sRlHpkF0Yp1yoHoZUCTBha3Hvz/iIFirAqFVxX3hdxiT1rd2bW/E9+17jAzTmgm7OikoLm6inywifntkylzF/ybjVSSx9MjXuB/MZgbfuB0suXToAHzohH8cT13m7USTFgy27MrdsI94bCBg5toPp2tCxycCbHGRm7B5m8lZ+CmwdcJBNMuTnZKyPAlToUCuqyDy4uc69rciyyNdaE3oP/vi6wD6i/XrhgVVAoAeRC1osHtSDmweb5/hjcGuYCWFbufrodGuyr0g8Tj3jQnlJJuQz8Km+jASIcbhkub+vTDF8EfDRQvtvMkF+EUfU3RWU4NIDQUCDZimPN119AnDFEKEgNk9z/v8+PG/wJ2Jlw9FWxriEZAmbu4+5haSRqFxRqn5muNkSSIB806M/2E9NOYT9Q+n+yhnh7fyAJnaM2eXn9BWZt0zoUttztX7QB2msGLQNJPNg5wa8BsspoxQ8nmB4B5vdbhgdi1urzTEvWTqCD0guUFTfkqfmOJVtaveuZ7TJwZ1RezOo4Fg+jLFfQh71aFhgmvdmFggDF5xyjhhFSl3Ek940J4RTpaKJn6XNvAAwfh+XHgHszmMNqvDYlC7zfNTxte89rMTfRH+HVcNAwIFU8kbZv9sHhNgx9+NIcTGhftS3F0C4DPruMuO+nfynqAcQpp04g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VzPQXC95w+UOYevqtYxehck6ZnzOV6rK6SXmgGMqqlELAf4ZAsDr3swR8TDWQX5dbFGpn20O6i6vlfLOcimEoIlDSvn45XyVrZEjnZJOpsAV5E11wYWmrmxy+iaATNXCExr662TvjKdc2/f4L6nkCUFp+1WLd1op2Gd0UdH58HcFE00Zb/up7f8rVjt+bi+M8EzYO1CBw36xN2WV5DF425mKZ4332d8lyd2g+H7bwB9jiMyttuItGpfyOJO1nsBA2aDA/+ZmqNUakknX91Ckyb7hJUvD70zd7lSG4vn5yhLSPIpUWiDcy92k+m7vdaSni7pxpHE6RhHf39aSzj/3AlunRkz/78yxsX03bHLkcfOHaEtS327bWdHMPNXMZNce6pzE/l2pH98gz2gRyZaoOFIFQ28dy9/Mb+s+p5ppMNzHEOycGJfYLLLpxSe0vf4x
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:41:40.1621 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fe6f7cc-ae2e-42a6-eb06-08df4f22561b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFD8936FA16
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently amdgpu_vm_pt_clear() is called at open time in
amdgpu_vm_init(). It submits an SDMA job, which needs the GPU to be
awake and adds complications when it comes to preventing the GPU from
resuming when direct hardware access isn't required. Instead,
amdgpu_vm_pt_clear() can be moved out of amdgpu_vm_init() to run later
on when it's required, such as when amdgpu_vm_validate() is called.

Introduce delayed virtual memory hardware initialization by changing the
vm->generation assignment on amdgpu_vm_init() to ~0ULL. By setting
vm->generation to this value, it will force a mismatch to occur on init,
processing the amdgpu_vm_validate() logic, and clearing the root PT much
later on in the stack.

Set the initial domain of vm->root.bo to 0, this will allow all contents
of the root PT to exist in system memory without requiring the GPU to be
active. The vm->root.bo is then put on the evicted list, which will then
migrate the PT to its preferred/allowed domain at the best possible
time (usually through amdgpu_vm_validate() on the CS path).

Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |  5 +----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 13 +++++++++++--
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 2f47a9c29c5f..437018c95683 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2678,6 +2678,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 
 	vm->is_compute_context = false;
 	vm->need_tlb_fence = amdgpu_userq_enabled(&adev->ddev);
+	vm->generation = ~0ULL;
 
 	vm->use_cpu_for_update = !!(adev->vm_manager.vm_update_mode &
 				    AMDGPU_VM_USE_CPU_FOR_GFX);
@@ -2720,10 +2721,6 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	if (r)
 		goto error_free_root;
 
-	r = amdgpu_vm_pt_clear(adev, vm, root, false);
-	if (r)
-		goto error_free_root;
-
 	r = amdgpu_vm_create_task_info(vm);
 	if (r)
 		dev_dbg(adev->dev, "Failed to create task info for VM\n");
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
index 8f1e0bc7d65a..7c835545419d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
@@ -453,6 +453,7 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 {
 	struct amdgpu_bo_param bp;
 	unsigned int num_entries;
+	u32 set_domain;
 	int r;
 
 	memset(&bp, 0, sizeof(bp));
@@ -461,9 +462,11 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	bp.byte_align = AMDGPU_GPU_PAGE_SIZE;
 
 	if (!adev->gmc.is_app_apu)
-		bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
+		set_domain = AMDGPU_GEM_DOMAIN_VRAM;
 	else
-		bp.domain = AMDGPU_GEM_DOMAIN_GTT;
+		set_domain = AMDGPU_GEM_DOMAIN_GTT;
+
+	bp.domain = (!vm->root.bo) ? 0 : set_domain;
 
 	bp.domain = amdgpu_bo_get_preferred_domain(adev, bp.domain);
 	bp.flags = AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS |
@@ -490,6 +493,12 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	if (r)
 		return r;
 
+	if (!vm->root.bo) {
+		(*vmbo)->bo.preferred_domains = set_domain;
+		(*vmbo)->bo.allowed_domains = (set_domain == AMDGPU_GEM_DOMAIN_VRAM) ?
+			AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT : set_domain;
+	}
+
 	/* Assumes that reservation is shared with the VM root and that the
 	 * reservation is locked
 	 */
-- 
2.56.0

