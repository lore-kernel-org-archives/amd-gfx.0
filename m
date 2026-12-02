Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C48606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 13:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DNSIE5p2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C18D10E3F0;
	Wed,  2 Dec 2026 13:22:55 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011043.outbound.protection.outlook.com
 [40.93.194.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3AA410E3F0
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:22:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ij5h8lhpbe4HaXpF6q5bWLjUI7lyQ+f/uSY6DBGNdTceuSrU0yYW6y0dbFJBVF3/k8gvBOPxlQ2m6BgptqokALwYRySuxV0vkWO+qQUbmG6nR2aF152XFgGAE00QTD/IvmCZOSPF/ebNWs6Bk8KWrsduRhx8bhkEL6jsZWir9ROXnm/sWnyGRfx1bHFERNYdCgzZE99sA+9Eqe/Npx/6Ukg83945CL0rJsffF8c7sU9O/21dgfQXsYa4wxK7muoeDhdgzsQss9iqeYGGp+4c93noQBFiVBgeHadgxDe4X3iHzDM6nbYeLicuWpw5zh/aJRs3VRopUtscRl0JNDpcNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kTYiJz9Fg167C12qFWFewOKX/R26qMLjJvEqIIY2Pv4=;
 b=v7sgjxs65K0+mg5Hz4OOmko/Vvw7HMc1w9MF07bAX+l2uEG3OPppTx8RZ/FnKXKdbu9sRdQJ+bysbd28p7ajxLJ5Q+GE3X1wDda+MetPZ3BaNuXoSoQZUVJg3V0f8Dw5Vf9i7xzQAqYNvqFP/+itp3UirFFSrzEEg2fgie9zgOZ935/66RODiBhfWAYYTRXV49Mh2YJe8UmmxiCtzLIYXVD/ClKtil/eydvmem2+M22sgsIt09+DDJTB43Nt8zFh0mVRE2M3wK3a4TzwoUJQtH93yr6vwNaw8aBF1v+QFWpCao2L0oicZKT14itgA0dUQJ8hIgHEZ9k08GvBFYJ6Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kTYiJz9Fg167C12qFWFewOKX/R26qMLjJvEqIIY2Pv4=;
 b=DNSIE5p2S3F496RTOqmS40Y1evjIpNee+uQB5mgHu75VG1bwtyo316AZyZL/d2uVQ8/Jeq0l7FK8ns51HL4jxtJ7/qZRoBxEUf0x9HZKWQHJwDMIQUCMdPHP5MPu9mgf+auPZF8g9tcKwKwuZse2YOj/KMIR3XIygmpyYmysVEY=
Received: from MW4PR04CA0154.namprd04.prod.outlook.com (2603:10b6:303:85::9)
 by PH8PR12MB999297.namprd12.prod.outlook.com (2603:10b6:510:40d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:22:45 +0000
Received: from SJ1PEPF000026C6.namprd04.prod.outlook.com
 (2603:10b6:303:85:cafe::a8) by MW4PR04CA0154.outlook.office365.com
 (2603:10b6:303:85::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:22:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000026C6.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:22:44 +0000
Received: from arun-X570-AORUS-ELITE-WIFI.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 07:22:41 -0600
From: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
To: <christian.koenig@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <Ke.Chen@amd.com>, Arunpravin Paneer Selvam
 <Arunpravin.PaneerSelvam@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH v3 2/2] drm/amdgpu: Reset cleared state of free VRAM after GPU
 reset
Date: Wed, 2 Dec 2026 18:52:24 +0530
Message-ID: <20261202132224.217180-2-Arunpravin.PaneerSelvam@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202132224.217180-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261202132224.217180-1-Arunpravin.PaneerSelvam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C6:EE_|PH8PR12MB999297:EE_
X-MS-Office365-Filtering-Correlation-Id: b1d18456-8a2e-4cb8-3fa1-08df507759c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: BOhuDXxe7JFMjmXdrLDMonSYTW++4VIFhA4eFT89DtNsDprRDR2yAPnTiYV07tefEogjp2gJxxe0bsVqO3Yri8evADl5JxMgSBTbpYJU0W8akByF+DbP52Ea5BNgydvPmrNn9F/KVz+3UC2r09ibnemKn0GZCvd+UkSxveJr87NBpT8fbFpUmWFnmytuk7DtYCjbsd913FvtZOjD7ZnI6hy54CHClIzIIV8QAaXmeuZ7YMpSFt4wqKjz1fgj7XgfsYoSJMLKb6otc3qmb6PM8ZyY5Tly1Jy64M7PqbajF7/UZEfvTXaqrEY5nwj6h9gsOgA2RzZD0GiBRMaI/HaossjFKGwSghDR9r18T8dqGl/CaJ1PvJYrPaWk7XZzNNcXX19P3UnEvKGvHPHu8mY0/6nWUWCc02AuiIpzqQT0DJhC6nigpoEj2hRmYZLStil4gikB1seGdZc9UyvJPSY2gVLWmoS8x2wOpajXYYqi/+XfnhhiEVOit9IM0LDCsSN5UY1n6kuRKtSuMuiH0nrncaFCsp8Bfb50ZlkSD7mmtjZtEul27YZu6TuBmVfeXAhUpiqOrJlLt38m1VxL6TRSxEZxJuMwy2IRiofFkn6SgseSvhRGcsSltohEBJ9QQpj6cizkbVR36S3fiMzE9pUVbNMCo4GLTPeNY+OLgmD1Cvz8/uvK8QZi4YSEm5CXB/hA8jLbOuWOnPXtwIxynpVECg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2DzH6IpKwMjSgxwSRMcnd6j+6WiSwVfUyVUbPAlc8mmOxYhL1+geNNGIiKCnLaSWAJshKI8++saMyalYQc0UJaAXh8gmyNE/cK8QUyrThHAJnl+uGvvZisj6XSOqTiJMQWQE2+uK8mxK+76ThKBYZWZj2jfUFvKfLyD/lhrKLg4p2NONO6W9Avc24OQDfWUAolNH343HfhQWmgzs4OcEzcVfmxgDyNbmz9p5Amc90Ps+sEG1UCOZQNs3L+ol4jKKk21b/Qt79A+gCUuvIH4GDGQf700XVePWVsgT5nePJh3921N0xrsS0THOOTQZcqb42nh3NJozJwUumRN/dAbS/6o+OLLsMav1q76vAVunEa8YBzqhL4uZKWeoIZx0vrNVomXzRLEuE5lKZVwpM1aOotO5UrzZB4+cyildTyjgLmxcOkopFFLUuQuS8UGu/yLR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:22:44.6175 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b1d18456-8a2e-4cb8-3fa1-08df507759c7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C6.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999297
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Free blocks marked as cleared can hold old data after a GPU reset, as
VRAM may have been lost or a pending clear cancelled. Track the GPU reset
counter in the VRAM manager and reset the cleared state of all free
blocks on the first allocation after it changed.

v2:
- Split into multiple patches (Christian)
- Use gpu_reset_counter, set before job cancel and on any reset (Christian)
- Check it in free as well as alloc, so blocks cleared after the reset are
  not marked dirty again by the next alloc (Sashiko)

v3:
- Drop the per resource reset counter patch and the check in free, only
  check the counter in alloc (Christian)

Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
Cc: stable@vger.kernel.org
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c | 10 +++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
index 249f07f30951..6aa6d49b8e80 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
@@ -456,7 +456,7 @@ static int amdgpu_vram_mgr_new(struct ttm_resource_manager *man,
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
 	unsigned long pages_per_block;
-	int r;
+	int reset_counter, r;
 
 	lpfn = (u64)place->lpfn << PAGE_SHIFT;
 	if (!lpfn || lpfn > man->size)
@@ -523,6 +523,13 @@ static int amdgpu_vram_mgr_new(struct ttm_resource_manager *man,
 	}
 
 	mutex_lock(&mgr->lock);
+
+	reset_counter = atomic_read(&adev->gpu_reset_counter);
+	if (unlikely(mgr->reset_counter != reset_counter)) {
+		gpu_buddy_reset_clear(mm, false);
+		mgr->reset_counter = reset_counter;
+	}
+
 	while (remaining_size) {
 		if (tbo->page_alignment)
 			min_block_size = (u64)tbo->page_alignment << PAGE_SHIFT;
@@ -961,6 +968,7 @@ int amdgpu_vram_mgr_init(struct amdgpu_device *adev)
 	INIT_LIST_HEAD(&mgr->reserved_pages);
 	INIT_LIST_HEAD(&mgr->allocated_vres_list);
 	mgr->default_page_size = PAGE_SIZE;
+	mgr->reset_counter = atomic_read(&adev->gpu_reset_counter);
 
 	man->func = &amdgpu_vram_mgr_func;
 	err = gpu_buddy_init(&mgr->mm, man->size, PAGE_SIZE);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
index e581cbf52fcb..65d9bff9e57f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
@@ -39,6 +39,7 @@ struct amdgpu_vram_mgr {
 	u64 default_page_size;
 	struct list_head allocated_vres_list;
 	struct dmem_cgroup_region *cg_region;
+	int reset_counter;
 };
 
 struct amdgpu_vres_task {
-- 
2.53.0

