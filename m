Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD8A606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ro9JX2uP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5FB910E699;
	Wed,  9 Dec 2026 22:38:58 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013038.outbound.protection.outlook.com
 [40.93.201.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89C0D10ECE1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:38:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=no0izRyz80MmC0KZc2riTRr6om0TxRvZd0BZXZ87AmIMbEIeKjoQ2s9OeVI50odGjgFivZH0bb2ICsKLCAHAxx36uRytSybasEsHMpJQ076jJc8XULzJ2n4pNiUw2/FRI4nXMtlvWGQOXjAfaP7utQAKGgfM+6ah3zk0v+1Zl+52dt4+8QkmXXCDN8yCHloQY/IkNMKJ/BpLdkG8ads0yQdY+8bc0VxI6N/7yvcvywkprwAng02MrO0mI+TJOiAyAE+kpO5D0otxtdsnJ18d9cwLz6fFzzZ5OEtn+IisGt9iNB5vAcRAtG2eGT4In6RmOi6N41BUYdn4wHMLZsfZ4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=od0tqlz8EcfSI4LGLjsJU7Mns5Slqokf3Mk1QROYNnQ=;
 b=sRXz6057DEbkNga1dTZiO0hpG6lL2l5fOxyBXs51Qa3IAXOxuKFC3mNMmK9/uPHLuBal62lpmYew/IsppjXyqT53NJzP+7TWPMEVL8Qt5ekW5U+K0TcPVCgR/ynviESgg/KtHQ3cKTgjcdp4mMTyRYkaKGElw5F9eMVEtHuZpTyjVrlCoORDsxh5W9SE0ReqeHanUQW91OKC7+/FG0BjyO5rtjpxuZJG44amVqEzxuODGkJX0k552RtAAueFDXTPzlpo8cMLu1M0ITwNendH1jhgw9wOD+1cifI5bsq6hKDChBnK1Q9w4bVOCooE917nfSL0wtd4OMU0LJ5L1ATjSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=od0tqlz8EcfSI4LGLjsJU7Mns5Slqokf3Mk1QROYNnQ=;
 b=Ro9JX2uPG89BGTc41FJym6ixQXsfQdsocv2KEF/q0ypU9Ii3z/hWbsRkfPh85uRh3INn2fSYY4TL9G5WNoQ8a2v6E5SSYUecuCazXx6pgS8kdqr+c1JLFop+k/ILOirV9mrfTuTh4nQmdrpHyNl418v6EuLGgqqIK+QdomGupOY=
Received: from CH8P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::33)
 by DSVPR12MB999149.namprd12.prod.outlook.com (2603:10b6:8:383::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 22:38:49 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:25c:cafe::9) by CH8P221CA0022.outlook.office365.com
 (2603:10b6:610:25c::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 22:38:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 9 Dec 2026 22:38:48 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 16:38:40 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v5 2/4] drm/amdgpu: move and restructure trap handler VM
 updates
Date: Wed, 9 Dec 2026 17:38:24 -0500
Message-ID: <20261209223826.279139-3-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209223826.279139-1-shahyan.soltani@amd.com>
References: <20261209223826.279139-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|DSVPR12MB999149:EE_
X-MS-Office365-Filtering-Correlation-Id: a57e6f9a-f96b-49d0-74a9-08df56453153
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|82310400026|23010399003|10067099003|261028144727099003|56012099006|261022075727099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: YzMzoGvZNxY1S/bV5tFcztaCzGjVPmyRVTrqEWjW+FkA46oAlnaZGV1R2/jQTsTMTA/6X+HLqP7d0rMR9JkvaPoqcWLodpSVXMc59zm1G+YgEqf+p5SGEYHEK54C7252fPjxpFkHD5U2DqoYOMeJPcYn0CdOJU57usVa4rDL0PR2vFp+q5LxstRz0eUlvPT8L4Kf2pbOS0jGmRXNdcpCBB1p3Mg+/LQTJVTUQcsFfufndNT7BDv6rYMIM7A1LJNrZawL2gtnAlSJwTwRSPE4UAJziWVR0wr+Cm9HGKhefzXkuhgFxKo4Mztz/Cs6GGTFjGkm8elzkGEBoHNZOMbH2Gd9DLW/wEsu5/3UBn4EAxC5Nm0COYJ2kZyhEkP9w5/c6GB1ae76wCj2gJk5epVl7NC1H3lNJkqrx8zh9CaRpcpU9/p2gNfr1uBV9jMQrUQI+a46cnGj6NEvS8qdUM7ugr3WsRaua9N5P3wx9/fNa2mSnLAcT8ph0n7/Vwm++KEWakl1V3qRPj+MDuhe4LyaSjkEZhS77Bad8bzVEzrtGNVBsEwUR7hkw8jLdU8nYoF5CPv1YNQ6Z/bDdpHFZLP4r6Cu0fVMNEzj4DmmHSwujdecBh3KXut/O1zEG6YvA/1fzO+rvMiZJrVF0DmcbPMNGTfKEDpRipWMAIjQpiziErESxqQDK8X1UOzvoQ9fRd0tdPYzRaxmDHzDRHvZa3ac+w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(10067099003)(261028144727099003)(56012099006)(261022075727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ign/VoB8O+Y418Oc3OrVTjEc7scckHLiDN1u+9T84vsMKfbbpZT7y5lN6v9LdTlQfRUBpxAv0FTA9EsyG1Gq8QQiptOF1s85aC7hidUsMLLJPeCBjmK5oWjda6KBSoyCnLBFpsu0ZuE/oG57+TQ0A1peI2DvPBwtJi9nKLQo9tGpLotWvURwwUCwi6jutXWu5gnhS15MeiWkS1xRPuTvKFTRXf48TEvGlguMc7XuIZThvWjtqNuS9fRh9Gd9JM+4gSvkejv2q0h1Q9Prom7VSNq5P9dHsdOl7MPtJPiC2aHg5zYQFfBt8I7ZkUPRDN8aTk6JGmFzgNufCYgdh/4AmlZSFtQJejqLu8s8rGbB+bM4Ey+sEjTg94SKfc+T61di+C5yU9IeXuPIk/4z9EZV5ORYbDR/806iXDoYsfsSpKjjQyV7W6SG0hUguLtkRe8V
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:38:48.9617 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a57e6f9a-f96b-49d0-74a9-08df56453153
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999149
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the introduction of the amdgpu trap handler, it added an
amdgpu_trap_alloc() function which is called upon early init and
requires the GPU to be awake for a VM PT update.

VM updates should be deferred to CS instead of early init to prevent
unnecessary resumes on the GPU.

Introduce a new amdgpu_cs_vm_bo_update() helper function to maintain
consistency across VM updates within amdgpu_cs_vm_handling().

Move TBA and TMA VM BO updates out of amdgpu_trap_map_region() into
amdgpu_cs_vm_handling().

Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
This could potentially break userqueues similar to how seq64 updates did
when moved to amdgpu_cs_vm_handling in a previous patch. I am unable to
test userqueues to confirm this theory, but as far as I could manually
read the static code within amdgpu_userq.c, this did not seem like the
case.

 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c   | 54 +++++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c | 10 -----
 2 files changed, 34 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12..ed48dad8483e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -37,6 +37,7 @@
 
 #include "amdgpu_cs.h"
 #include "amdgpu.h"
+#include "amdgpu_trap.h"
 #include "amdgpu_trace.h"
 #include "amdgpu_gmc.h"
 #include "amdgpu_gem.h"
@@ -1118,6 +1119,24 @@ static int amdgpu_cs_patch_jobs(struct amdgpu_cs_parser *p)
 	return 0;
 }
 
+static int amdgpu_cs_vm_bo_update(struct amdgpu_cs_parser *p, struct amdgpu_bo_va *bo_va,
+				  const char *region)
+{
+	struct amdgpu_device *adev = p->adev;
+	int r;
+
+	r = amdgpu_vm_bo_update(adev, bo_va, false);
+	if (r) {
+		dev_err(adev->dev,
+			"failed to do page table update of %s region, err=%d\n", region, r);
+		return r;
+	}
+
+	r = amdgpu_sync_fence(&p->sync, bo_va->last_pt_update,
+			GFP_KERNEL);
+	return r;
+}
+
 static int amdgpu_cs_vm_handling(struct amdgpu_cs_parser *p)
 {
 	struct amdgpu_fpriv *fpriv = p->filp->driver_priv;
@@ -1151,39 +1170,34 @@ static int amdgpu_cs_vm_handling(struct amdgpu_cs_parser *p)
 	if (r)
 		return r;
 
-	r = amdgpu_vm_bo_update(adev, fpriv->prt_va, false);
-	if (r)
-		return r;
-
-	r = amdgpu_sync_fence(&p->sync, fpriv->prt_va->last_pt_update,
-			      GFP_KERNEL);
+	r = amdgpu_cs_vm_bo_update(p, fpriv->prt_va, "prt");
 	if (r)
 		return r;
 
 	if (fpriv->csa_va) {
-		bo_va = fpriv->csa_va;
-		r = amdgpu_vm_bo_update(adev, bo_va, false);
+		r = amdgpu_cs_vm_bo_update(p, fpriv->csa_va, "csa");
 		if (r)
 			return r;
+	}
 
-		r = amdgpu_sync_fence(&p->sync, bo_va->last_pt_update,
-				      GFP_KERNEL);
+	if (fpriv->seq64_va) {
+		r = amdgpu_cs_vm_bo_update(p, fpriv->seq64_va, "seq64");
 		if (r)
 			return r;
 	}
 
-	if (fpriv->seq64_va) {
-		bo_va = fpriv->seq64_va;
-		r = amdgpu_vm_bo_update(adev, bo_va, false);
-		if (r) {
-			DRM_ERROR("failed to do vm_bo_update on userq sem\n");
-			return r;
+	if (fpriv->trap_obj) {
+		if (fpriv->trap_obj->tba_va) {
+			r = amdgpu_cs_vm_bo_update(p, fpriv->trap_obj->tba_va, "tba");
+			if (r)
+				return r;
 		}
 
-		r = amdgpu_sync_fence(&p->sync, bo_va->last_pt_update,
-				      GFP_KERNEL);
-		if (r)
-			return r;
+		if (fpriv->trap_obj->tma_va) {
+			r = amdgpu_cs_vm_bo_update(p, fpriv->trap_obj->tma_va, "tma");
+			if (r)
+				return r;
+		}
 	}
 
 	/* FIXME: In theory this loop shouldn't be needed any more when
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
index 87c0f9d0a641..03bf3e546e57 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
@@ -354,16 +354,6 @@ static int amdgpu_trap_map_region(struct amdgpu_device *adev,
 		return r;
 	}
 
-	r = amdgpu_vm_bo_update(adev, *bo_va, false);
-	if (r) {
-		dev_err(adev->dev,
-			"failed to do page table update of %s region, err=%d\n",
-			(region == AMDGPU_TRAP_TBA ? "tba" : "tma"), r);
-		amdgpu_vm_bo_del(adev, *bo_va);
-		*bo_va = NULL;
-		return r;
-	}
-
 	if (region == AMDGPU_TRAP_TBA)
 		cwsr->tba_gpu_va_addr = va;
 	else
-- 
2.56.0

