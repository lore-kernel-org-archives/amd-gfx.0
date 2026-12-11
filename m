Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9B4606A33F
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 09:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aLQT3Op1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E9B510E7FC;
	Fri, 11 Dec 2026 09:11:00 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012023.outbound.protection.outlook.com
 [40.93.195.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D841113244
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 09:10:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cr6TQ6kLbh2N8naeqBuSX6HHeg68fVSKhWlH4pirMch6t0PrnFTRnEU7x4eoHU8Mx7uiioDTsg6lPpZQ0Bn88br/48jQWC+ONnfDawTHKwXs+gHqY80rdMJ7dgkljj6FQLg6MpKhid49XjEVbfmObyLhlBNbixoHJMgdoXfXc2iZiFglu+E7AkgWnW8KXF8lXEv6zneID62AvuCFI1+S9V0R4j2cyqaYAOTyuo88sqzEF8bxR5PBSihHSvB8vag1oVoCG1gEtgxzr7y0AEW3TEU9j8PUpWcrAbuSDYRkOmlYmuxr7vfSvQmueQZJDIlwAh1CK51NYTPR+x6nR9x5Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WWdrmV5RKBBpviCwfn7F3jjRGRtGtex0T0Xcb8f6Reg=;
 b=ZUcH6sBMIZeSosVJPTWwrgWGSbl0diZ32pb84MRsjR/l1a7NsQnmLuC9NwkHyJKvzBVXUR4I/e+aZ0S8/MZIzAxcBhtikC7zIDXtki6RN8kIhmYvFJMZj+CxpjHcx+3ONT2h3fxQGL1z9yP1xFV991oHGtHLChxY7fSmvrdomQRhh4BNUlvo+BkctC8bTuG2nXs/BSqOiMAjIqYhgBsNKKUu/hfb1o4B3sPcvIlujb/4Zqu0T7ev8buLlGJJ6eAdG2KiEx1BiaoV3DNBctmpYZy+J0pDYXcf0SdqIanQdi0a404+7OFjfKWwSwx5rSR2TCte+i5SOUl/0QH1A72Low==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WWdrmV5RKBBpviCwfn7F3jjRGRtGtex0T0Xcb8f6Reg=;
 b=aLQT3Op1clA8fZ9wy239aIJ82x1/wvoFSC/UapUT6HFvIKi7at+LdQgRy4ZARFZrJc/Cva5Aw9RNMh3jQcWyEMP4uymaZBi1uNX6/1hi6MA+Gw1OcHmC/wlPw4fXLIcqbsla1PJl/W3pMTi2R+3Avx3+S7p/FwpKLZ6ffj/a+7A=
Received: from BY3PR03CA0016.namprd03.prod.outlook.com (2603:10b6:a03:39a::21)
 by FT1PR12MB222952.namprd12.prod.outlook.com (2603:10b6:170:d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 09:10:48 +0000
Received: from BY1PEPF00026956.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::4) by BY3PR03CA0016.outlook.office365.com
 (2603:10b6:a03:39a::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Fri,
 11 Dec 2026 09:10:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF00026956.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:10:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:10:37 -0600
Received: from ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:09:17 -0600
From: Zhu Lingshan <lingshan.zhu@amd.com>
To: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Zhu Lingshan <lingshan.zhu@amd.com>
Subject: [PATCH] drm/amdgpu: allow using the locked fence iterator when
 updating page table
Date: Fri, 11 Dec 2026 17:10:11 +0800
Message-ID: <20261211091011.669688-1-lingshan.zhu@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026956:EE_|FT1PR12MB222952:EE_
X-MS-Office365-Filtering-Correlation-Id: 8538fed3-bc5f-4ba3-f338-08df5766a595
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|261022075727099003|261021121427099003|261021123027099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: kwQQFqg3rieYy2/rA0glFjTXd44VW89cjPaRr1iUK2OGLbIYokL0pD+LsKeW/kAMDOb7BZDHB9w/VtBjBeEt9XbtW2yBAP2q+IwXCuZgbPHxRqWnQaOPsbUPT4nUu1syeoUdlDSQcAl5TsUmeUYYWuV6HO29lgWG8TL7B8iB8TAZFj2xqw4HQMCo42g20slw608tMwg5w1tQaQjzutpDta45D4XcCgzYFCIIyTMdF+WryJGq/EEQG1nMBielUn5CyPmW1bX5Dnm9LervG2hL4LGNI1c0S8PDHtxyly3EJYI4Pu3ZsisQ3/IAZc+dKP5pzaLuvblP/ZWoHGkzdfZpN1C+v0OSjeBhh0jn/7sAfiEA7LCrJSNYAQ+ZtnNrPSufibjp3g2s3pmzm9swqznTALy/iFZaJfw4OuYhAUyPwLrrZzwtt+jmgrqWSTEt0KnvGYd+b9PoCztUoT6kBYsfDgbuG0gCJ2/ek4NlN87AeitzsCP/6QzNrDahoa8yHHgsIviRouy8vmSZG2ehR4ArK+5hh4oiAIHzKbCTwsmGGv49qu4JrWl0ZlaZTev/hYo2z2yzBNl0yqGkAKjsSSYsXPcFVKxO3FdfqtxGg/TF9XHrOdZd6J+nTX5pVdN7B+dFRn7Mpuvnrh1/5RWSlfI6JSSGMre9R9ybgq42bsoZjGQdlH2g3MAsr8grjin1tJQvA7gL9QKZaXx6o3aWC9m+SA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ARIiV93OLSFbOQU6PZfAWY0tM2SqkGjQ8bhrE+TnECjlBIWtHBvYVfNx4glhe2yGuJgw0cR6i+VzUmiFITJIz5riabjwr37zdf9CsQb+0jqeV1ARdtxPYzoYV/m1cKkP4xzx/Zyyjf3sh+6MB1azadP5fP6ieciG2kB6QTTIkKYmOp2KKsBuzFbzu/k6G1tx2NJ4MnDVI5i47Z59uv+Ey4qJVaB1AATDI6k6CsHgZ4nHp6Af/fyz7v913c0xvBjTEU9qFJBzX+2HFhtFwSIzImuCvFPRrzDOK9v8C8rAur+n5e/FDxMLrKRh6E8VKxrDi+KLNaHzKOb0oPcBpU5hhmKolc/GVD+FMFWcgmZIR8YKBLj3hP+gU+Qg+O9DWwzqBbXqZbokBrN089z2EEw4FOycmqSMmnWvedZQ4v+KicbHzJFltuyKXOxmqF0+fuID
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:10:48.4977 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8538fed3-bc5f-4ba3-f338-08df5766a595
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026956.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB222952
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

amdgpu_vm_cpu_update() waits for DMA fences when
updating GPU page table by dma_resv_wait_timeout() which
takes fence get/put and RCU operations.

However these are unnecessary when holding the lock
of the root BO of the page table.

This commit employs a simplified fence iterator
for updating page table when holding the lock of
the root BO of the page table. SVM performance
is improved with this change.

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c | 33 +++++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
index d03b9bbe20c7..447d990a3f22 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
@@ -58,6 +58,32 @@ static int amdgpu_vm_cpu_prepare(struct amdgpu_vm_update_params *p,
 	return amdgpu_sync_wait(sync, true);
 }
 
+static int amdgpu_vm_cpu_wait_fence(struct amdgpu_vm_update_params *p,
+				    struct amdgpu_bo_vm *vmbo)
+{
+	struct dma_resv *resv = vmbo->bo.tbo.base.resv;
+	struct dma_resv_iter cursor;
+	struct dma_fence *fence;
+	long r;
+
+	if (p->unlocked) {
+		r = dma_resv_wait_timeout(resv, DMA_RESV_USAGE_KERNEL, true,
+					  MAX_SCHEDULE_TIMEOUT);
+		return r < 0 ? r : 0;
+	}
+
+	dma_resv_for_each_fence(&cursor, resv, DMA_RESV_USAGE_KERNEL, fence) {
+		if (dma_fence_is_signaled(fence))
+			continue;
+
+		r = dma_fence_wait(fence, true);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
 /**
  * amdgpu_vm_cpu_update - helper to update page tables via CPU
  *
@@ -78,11 +104,10 @@ static int amdgpu_vm_cpu_update(struct amdgpu_vm_update_params *p,
 {
 	unsigned int i;
 	uint64_t value;
-	long r;
+	int r;
 
-	r = dma_resv_wait_timeout(vmbo->bo.tbo.base.resv, DMA_RESV_USAGE_KERNEL,
-				  true, MAX_SCHEDULE_TIMEOUT);
-	if (r < 0)
+	r = amdgpu_vm_cpu_wait_fence(p, vmbo);
+	if (r)
 		return r;
 
 	pe += (unsigned long)amdgpu_bo_kptr(&vmbo->bo);
-- 
2.53.0

