Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B70E606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MIqM3IVw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0FAA10FFA2;
	Wed,  2 Dec 2026 09:25:24 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010069.outbound.protection.outlook.com [52.101.46.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87EC210FFA2
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:25:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OKxURO+Y2cwABDfhPxesNGHC+JVATNpTKNZk0+r7gIYvkoUzflWVmFaBpfNbnawCrvlbsISn5SZIy2iT45dc50mkmzDjQTu+rK7OYtGm1svFZ0tJU3ul7q4Lma7GRxv9ene7VSpEGV3PLHvoQIex0kWhw2RMTYgLvzcIhVnR1TOnQZSDF51a2oLaNWN413eIA1TvmM42gB/ynE26NsxNP1cxHc+jBQ+6sjRpLGrt3Mw+DQJ8PmEmF5VJ4Uu1GdSM8Ypx31fQ1dZighpWgHV+DQxiMV3PijtATt/Ax4+eXXpyoA+6jfFi9yAV+MSTDEq7dVpruKUlHxHB0lAjJcKvzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PkZ2wSu3aCQei7wZ/7HAeDsjddFUOWcE+XDgIjFJT6I=;
 b=mDE2kFEL9w5ZewQiO7eKZ1K1GAsyuSplQP9PfjN0p4an0xM4Lxnnc91C3uWyqwD4SNWDxnvKrLkhyNShDZgpLxLPi4xEhIplZTvU7TzNxByvAcuJgotSOYp6qqC+pqKsyWqgAdBPx/GnDzu9AA2cayn+kXpj0bUGuvacOujmK+pvZFRT5v+XvIZXWQuuoh0QTp1lIwWWSaprnXJZrjtytQnQIhijidVtIhIizeReHQxupBkM2rhXyxVfJyFBTQ8M1ADfIA4sshSF+8o4l3O1JcZxY++gD7i7vNiVzOoDmt36HGUY4P1dGhk0QXNV9XZhwvQ+cfidkBj9hTHHeifNmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PkZ2wSu3aCQei7wZ/7HAeDsjddFUOWcE+XDgIjFJT6I=;
 b=MIqM3IVwmyNNj7rSl2EEjEZtBCkx8nOokORtrvGU5bTy7EFkfe9CTT7rzPVAIgKNz5AVuyv1kSFC9ZV0yeQSlCLPA4tvSaYrR/YO9JF9HCE/bRO1oyP4un33/oDYyE6fj0x+C6+XudavIw0BtEqnjOrx7kpaa7u8lGP7jFXaKX4=
Received: from PH7P221CA0071.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:328::24)
 by IA0PR12MB8254.namprd12.prod.outlook.com (2603:10b6:208:408::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:25:15 +0000
Received: from PH4PEPF0000B60A.namprd21.prod.outlook.com
 (2603:10b6:510:328:cafe::50) by PH7P221CA0071.outlook.office365.com
 (2603:10b6:510:328::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:25:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60A.mail.protection.outlook.com (10.167.243.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:25:14 +0000
Received: from coding-vm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:25:13 -0600
From: Kevin Wang <kevin.wang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <Jesse.Zhang@amd.com>,
 <christian.koenig@amd.com>
Subject: [PATCH] drm/amdgpu: preserve userqueue WPTR BO relative offset
Date: Wed, 2 Dec 2026 17:24:57 +0800
Message-ID: <20261202092457.713512-1-kevin.wang@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60A:EE_|IA0PR12MB8254:EE_
X-MS-Office365-Filtering-Correlation-Id: c72dc730-e56d-4b6e-8e69-08df50562c20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|18002099003|261026140227099003|10067099003|56012099006|11063799006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: vyC0PBCAeNZEJoQXpJoIkLizr2Q8aDBB5x0LOS1V9h6IEz+KSBT6N9+flXUfHgWd2Af9LYHNLbASxTSCjGrZq4FI57wVRWi5dvuJEKj01goOYsJjrwyCvSIcbaSDxHYb+uQGiA6YAnlLF8JAgL2m06z0GEYE8fnig4krPX+VsK0DmdZJMJdsctSC1crEk5QQta2UNWNJfNiy0LQcecLR77tnQTqyqpK8lvT5TWX+Fx2KGWxNotBv5tcly/ULnE+8+9Y1ypTAZJmFyds1HHf0p6vb5F+N0SZ62BeNCo6G6u2g4jVSC7OPWUyZbE8PGIP1uX6tTc1lASWg8sOfh2k/SiclZxPveIhvX4rJdrnskA/JJmjkKVZxVwL26OTt6PrDxCDaZI5H5Yrv8NmFIm6+pVzFb7SvVFEUrD1JqYA0/BbdxiS/GGBKYwC4HJyI1UZwMVJPdKqOhnKxJb/iDbUJRSN6H9APgqRgKKRipWNzarZhb2jxWu+I+jb+KW0gtmmHT2DBUBQHHs9UVD/YhOYl+MtCi6A9Iy1BUHu7Y/KZt9n/bnJwhFxBYiZZkldOEzYUkoTNhh4C8SsqldseX7mPTQ+yR0sQw19fMNfvqopSbIZtjwt3Zr0p+GmXnQfcjpNCwNBszPZ0Omz0wsdEHBOuCtO6nPC7VUl4DoRucfUWX9eDXtwsckDUoKec5tIgedSvOFoA+WAaxzVzw4eL2w3W7w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(18002099003)(261026140227099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zbqtxpt9d6Ap6xontBFkTExOm3cymsibt64QYYhap68F2nyIKyl/S44bAx5WXHcTxI7roaul+0ScWLz/69LbmiATHLJNbgUWXry6ga/IVHcZX72dNhHOKiEEx18+YMZbQkb8OmjbZbwH2TxUdeMvUGehMneH8CKFfU3E8a4+PHNdjyA5SKUamPmMemf+4UzHE9+UjB7/T/JWxSYugnIh3/Yt64pMVuEpHYL0FdJZjTP8plweegrDVGCBju02sj1y5EV+DJOUx8RWmoy1QKDjQd4G/o4H9E4SPXdqQhspBSRWdDraZAt0+qoLOX1MYUxAKovqTqEos8s6Y7fadVerD66kJXQI+AD0UkIxQtPSb9Y68G9D5Ui+5BXIEQ4ikLZtQyCbtHqNZ4DvST8a0YNF0TyyN6oh8ni935WtD9b04X7MkySlas0qQL4F4tkqQafZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:25:14.7008 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c72dc730-e56d-4b6e-8e69-08df50562c20
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8254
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

The WPTR producer word may live at a non-zero offset inside its backing BO,
e.g. when the user shares the BO with RPTR or the queue buffers.
MES polled the start of the BO instead of the actual producer word,
so pending work incorrectly appeared idle.

Track the offset of the producer word in the queue and apply it
when computing the WPTR GPU address at mapping and restore time.

Fixes: 5fb2f7fc21a3 ("drm/amdgpu: map wptr BO into GART")
Signed-off-by: Kevin Wang <kevin.wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  | 2 ++
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c | 4 +++-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index ed6f3b67e872..44807c703b71 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1224,7 +1224,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 			goto unlock_all;
 		}
 
-		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo);
+		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo) + queue->wptr_offset;
 	}
 
 	ret = amdgpu_evf_mgr_rearm(&fpriv->evf_mgr, &exec);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 488dc21d7c81..e3c14e784f24 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -62,6 +62,8 @@ struct amdgpu_usermode_queue {
 	struct amdgpu_userq_obj	db_obj;
 	struct amdgpu_userq_obj fw_obj;
 	struct amdgpu_userq_obj wptr_obj;
+	/* Byte offset of the producer word in the retained WPTR BO. */
+	u64 wptr_offset;
 
 	/**
 	 * @fence_drv_lock: Protecting @fence_drv_xa.
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 7abb9d95ef59..450d26ffc527 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -77,6 +77,8 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 		ret = -EINVAL;
 		goto fail_map;
 	}
+	queue->wptr_offset = wptr - (wptr_mapping->start << AMDGPU_GPU_PAGE_SHIFT);
+	queue->wptr_offset += wptr_mapping->offset;
 	/* Keep WPTR BO under eviction-fence control instead of pinning. */
 	ret = amdgpu_evf_mgr_attach_fence(&uq_mgr_to_fpriv(uq_mgr)->evf_mgr, wptr_obj->obj);
 	if (ret) {
@@ -90,7 +92,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 		goto fail_map;
 	}
 
-	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(wptr_obj->obj);
+	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(wptr_obj->obj) + queue->wptr_offset;
 
 	drm_exec_fini(&exec);
 	return 0;
-- 
2.56.0

