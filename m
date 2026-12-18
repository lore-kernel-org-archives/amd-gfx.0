Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A4A606A689
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yGlp0lmX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F01710F08F;
	Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013071.outbound.protection.outlook.com
 [40.107.201.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DD4010F08F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:29:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rJTcdD3MBglsXhtQDGKQSeiuMqvCuJ314XDgVqtk9SI8ZUlScCmK6uW0oMehpnhWnWzUPiphGtcUF22ico2Fng3f1Dy1M0vo+8lgRQjUfSMxfSspYuoNrLv9VmbjPSc3kFVaxPE4eTF3Hyj43jgFieuGwBRVQCT6shY8iqs4sLjVlfm3/0zQTS2jDnQJD2M0RvRTZ1hsbnJlsHHVzCtDyt8vmHfHgw2mq027JQv0VskBFDRrqcM3etRb6ozLIzrsITUpORatN9pVhVKXluneZMYUn9DkKpVtKRDayMRCEknI8hHLhbvF+6H85bfcRt9Q4W4OE1X97/xYE0LCcHk3Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zIr3mu2iOOzWPD9XVaknRIpL7FeM9YOligrthK+BMIM=;
 b=OGa4MOMSyNU6cwnnEqslhPrfANm6e2Ap01HtxrEtky7QivczE7xyOzRzeh11PaXryluQZpFNkYhZaDFeiQGeXLJsemFTLAwru9CqTZMMA10+QPnwaTPh5wKhEN0C1YxV1b/ML4L2X2js81EKPYH0wRZEBsjIzXUFp/gP/5JdI9GsiUbc1CHHHq9oAfB3Z6RUgCBBTjT0ZGEk5vNXsjA2tVTC99bFY/YG5d2Ka0IIgKfQVv/YSCgayTZOj/C4USIEGRMG2vYUVuEXjYF+ZXhQdcv3aD4W8Khb2d7s7lx8294BqqCI8e2KJJ2Fi82DgDcJqRqnl5GBKBTlBY2laRea0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zIr3mu2iOOzWPD9XVaknRIpL7FeM9YOligrthK+BMIM=;
 b=yGlp0lmXDjmkOF79e72AdZ20ow3W8u5z0Pk6yT4XJkAOKDXvGiSEfMIPgAFVp0CPLahoAIU+OqsCNDbbQ9rIcVpkKXzKqltcKt+tH7UsHlCrbc9tSFBfUwo8ZJunij93143NfRtCD5fXWFC6KcIpyjDkpuE9/N6IKNMkLqfi770=
Received: from BN9P221CA0016.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::18)
 by LV8PR12MB9617.namprd12.prod.outlook.com (2603:10b6:408:2a0::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:29:51 +0000
Received: from LV8PEPF00000067.namprd03.prod.outlook.com
 (2603:10b6:408:10a:cafe::6d) by BN9P221CA0016.outlook.office365.com
 (2603:10b6:408:10a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 20:29:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF00000067.mail.protection.outlook.com (10.167.248.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 20:29:51 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 14:29:50 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, Shiyuan Li
 <acitewhite@gmail.com>
Subject: [PATCH] drm/amdgpu: attach KFD eviction fence for all compute context
 BOs
Date: Fri, 18 Dec 2026 15:29:32 -0500
Message-ID: <20261218202932.339205-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000067:EE_|LV8PR12MB9617:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e92ec66-8165-4789-ae04-08df5d45aaef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|5023799004|11063799006|56012099006|18002099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261102130727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: p8V6nKA38JeND+2TtAP5Lyr6vuDYxQRkvcpAkft7IC7d7I9CwUJbcowXZNSte5OOs3PBBWDfqHQzHNK5CdWFVZKw+EgCse7rvkX7PSQoPZIdeA37Tkcrjpk9h82KBqMjq3lxnwlAnrmKEkD8d5cJ+i4Z6k1f69nijtmO49RCw92vZTd5X5OIoJbmNmjRenauzUH2S7+kkTkBeE3jJi4S2te7IFX0eMC0XjtJdFpRlQ0gjAAOMype1+cm/u0E+Q3utVH8FKmC7ZUmPNZoHq3As6cchoHhgalv4TiLq4ABeRb5bfwKuE5UxqMpJxNGVGtpTjUpM7+1rkmzi0L4XsW1ZXl5ggLRfY7K/Gz3PC8r2LpS4xEdKDfRV3mEqc1ETwPhvm0vsxwV0TAwJ5x0rTIBm1+iZmm2TTXp5vIbmu3ruJ8NQFql2miTkgn8ApGv4dsOHeT6N+BKVuBPV89z9CsmjxPn66SSUqpuoKDJPrCIj2PYL2GSssM/Ne8gKp6UQ95np0U6buaRckIO2gHM5QkiPrXWZ9OLcJ2SI8uVaAwl57mGrNCQhnWW+SijEC5BYMncp5nNgLrrPocXfrq7BLcC7p6fdBsHdBGip5H99DlQrZqF1TIK+vt2AtilugqnHkuF39YlG/q6Lg4Z+35vZ3LPycGkJb9FzF/5pdEypeHCWDAhC9spR3fV1UdItoiWV5i8cVtKbXMQIzcXbMvtVtpYdQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(56012099006)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261102130727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3G1AQygkSwuv8qrIpIRiSjHvs3PahoflNILhdxz4h1Brt7aHF4pk3i88hvTo/0ksqFgwU8rk2BhDN10K4j7aeyyoGL4Uhl7t5TYFIlO+RNuvY//HHkUv/lqPIfIL5tQ16XllsbxuGdO0QFh2fYS3Y7PYKqaWwOTroxlup8GvCB58KY9q9ui1Uu+9n+b3zDWce2IKJBSxY0WzCqJdOzGojP+vCxVtqnQnBiVJJmO01mq4A5MxqTClKaZT5qVZmFWn+Z+h2MXWgae+rfsrD4UkPCVSJ88IlneJrA5Fbd2riqzVpADopvsSmg0rFljf6l1hBxNC+ti7F2Y7etK50G4Eiw5UvwUdA+qeHuqPU8jLqB4cwzD8YRPG4l9Pw8QxAvJyqLyunDwyJxG1pXeM3UqnfpcG9jWvVpBqQwEz97+AEu0dPVxdf5BK5Q8vZvDOSlXl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:29:51.1419 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e92ec66-8165-4789-ae04-08df5d45aaef
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000067.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9617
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shiyuan Li <acitewhite@gmail.com>

When a buffer allocated via VMM API (hipMemCreate) is evicted by TTM,
the KFD process's eviction fence may not be in the buffer's reservation
object. This allows TTM to hand the physical frames to another process
before the original process's page tables are updated, causing two
processes to access the same physical memory.

Fix by extending the existing fence attachment in amdgpu_gem_object_open()
to cover ALL non-always-valid BOs in compute contexts with KFD process
info, not just dynamic DMABuf imports. Use the BO's allowed_domains for
validation rather than forcing GTT, so VRAM BOs stay in their preferred
memory location.

This ensures that any buffer mapped into a KFD process's address space
will have the eviction fence attached at open time, preventing TTM from
reusing the physical frames before the process's queues are stopped and
page tables repainted.

Signed-off-by: Shiyuan Li <acitewhite@gmail.com>
Co-developed-by: Gang Ba <gang.ba@amd.com>
Signed-off-by: Gang Ba <gang.ba@amd.com>
Assisted-by: Claude:Sonnet-4-5
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index f0815ae8c994..8696fae070a9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -251,28 +251,26 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
 	    !amdgpu_vm_is_bo_always_valid(vm, abo))
 		return -EPERM;
 
-	/* Validate and add eviction fence to DMABuf imports with dynamic
-	 * attachment in compute VMs. Re-validation will be done by
-	 * amdgpu_vm_validate. Fences are on the reservation shared with the
-	 * export, which is currently required to be validated and fenced
-	 * already by amdgpu_amdkfd_gpuvm_restore_process_bos.
+	/*
+	 * Attach the KFD eviction fence for all non-always-valid BOs in
+	 * compute contexts. This ensures TTM waits for the KFD process's
+	 * queues to be evicted before handing physical frames to another
+	 * process, preventing cross-process VRAM aliasing.
 	 *
 	 * This runs before the BO is added to the VM: drm_gem_handle_create_tail()
 	 * does not call the close() callback when open() fails, so nothing that
 	 * would need unwinding may exist yet.
 	 *
-	 * Nested locking below for the case that a GEM object is opened in
-	 * kfd_mem_export_dmabuf. Since the lock below is only taken for imports,
-	 * but not for export, this is a different lock class that cannot lead to
-	 * circular lock dependencies.
+	 * Use nested locking for the case that a GEM object is opened in
+	 * kfd_mem_export_dmabuf. This is a different lock class that cannot
+	 * lead to circular lock dependencies.
 	 */
 	if (vm->is_compute_context && vm->process_info &&
-	    drm_gem_is_imported(obj) &&
-	    dma_buf_is_dynamic(obj->import_attach->dmabuf)) {
+	    !amdgpu_vm_is_bo_always_valid(vm, abo)) {
 		mutex_lock_nested(&vm->process_info->lock, 1);
 		if (!WARN_ON(!vm->process_info->eviction_fence))
 			r = amdgpu_amdkfd_bo_validate_and_fence(abo,
-					AMDGPU_GEM_DOMAIN_GTT,
+					abo->allowed_domains,
 					&vm->process_info->eviction_fence->base);
 		mutex_unlock(&vm->process_info->lock);
 		if (r) {
-- 
2.43.0

