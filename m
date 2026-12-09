Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BF9606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aEjrFDyO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42ACD10EC94;
	Wed,  9 Dec 2026 21:30:40 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013005.outbound.protection.outlook.com
 [40.93.196.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2C6810ECA2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:30:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eqelX3yrLg65ze80eoVIdSYODYleWVLAchnD4xO8eC9gVnRFS9NV0hrgoGvt3ghSBHNJtjKXBCnwuEGpz6xLaA5XjM7YfIYid9x8wY3xawU+B5021Sx4iwTLaWkrL/RBvhGVSepwzF4Qol5c89ce7BG/oIvQ3OaPQfciZuCpw3C+oYI1GZDXNjHOS0xMMBX/oxDp+JwVUBfEW9p9N2g4CnmnpCeNu69dRTs7UYVeUhqPCaNk6aociTz4w46aqf0d15apAGuuP9qJq7dauKqWfDlOZ+FMY2VV6rfFCGJZgf5k+uTNGz0Caj4gilvP2/sppgetVKw6vLp0hMXMAArw/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1VIFZxf6TLRa6pBI5smdKFhVlREoOW2TyrT7EBFxubY=;
 b=k5FjxEaTTtp9IgX1gVSCj6SWb8u8FFl/Hr+uY+TahvDS4nL9vSDPz5vyA6SHytlQ58sL9DndFfdlPpgJk4EIVzEdyOUn5jmH8HmHy9A72Za7n/TBsprsTi+V+YEZG6ZKskwFb/g2OI/CrdP/q2OVu/qmTvnfB51mbuedoQxpQyHeOlhNMti153jz+MroCJROuAC+rrfUT70/tL1xt3Bng2/YRP97YdY4jLZuQiXJz06s4JYpr0+YBiXLDzqZ+d78Oa9Dg4f2ESf7n+ipsHpDORa+5rMoL0pDDLW6eNzyV4dBLouzhsBt+8FUo7dfPvs2GdtFOCd6H31ijSxnxfP6yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VIFZxf6TLRa6pBI5smdKFhVlREoOW2TyrT7EBFxubY=;
 b=aEjrFDyONKjTAg1sFi+M4n/CykQJzjD64rDE6nxJrbjD6NDVj/RcwYknMtzSoFW0ssgC0JZL0PkS1Ycs3VsQEHp+bHJkvCso2iL4ffvGSKjSSEebI/i7cIRuqrWpmNW/xSFST9igCwW00GOkL5NJZ1lNNB41fZbxGUB7T2RitiA=
Received: from PH8P220CA0044.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::11)
 by PH7PR12MB7820.namprd12.prod.outlook.com (2603:10b6:510:268::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:30:28 +0000
Received: from CY7PEPF000000EC.namprd04.prod.outlook.com
 (2603:10b6:510:2d9:cafe::93) by PH8P220CA0044.outlook.office365.com
 (2603:10b6:510:2d9::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 21:30:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000EC.mail.protection.outlook.com (10.167.247.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:30:28 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:30:26 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: drop kunmap lock, log failed frees
Date: Wed, 9 Dec 2026 16:30:06 -0500
Message-ID: <20261209213006.1896549-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EC:EE_|PH7PR12MB7820:EE_
X-MS-Office365-Filtering-Correlation-Id: 94d74595-4f7d-491b-946a-08df563ba520
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Nv/AITTux1TnORNuDGykQhIuklCWNqGh7jyu1xDiL11+FHAezxPKcsZ4BhB804Bcm7foIrIuJBwDFdXJTpJgaOzZX84/d/ELmWMGC07gnvESosY0PD/XsvBdYpS5pMfxJJHBs4hugqKz2urThrxMADyOsI5HLq9KxkR/KA5/cKqFJ9hW1HjUWDv07WmLFusFxzCiU4tJifcsbkkIJJlZjg4j/g0JDCkO05PXo2jPS9QgJZFXQeXIbrhuCqn/7qjjMIwJUPzz62rrJKhFegstJZV7csDnkFNYw6pnhQ2jF+CmktQwdPzhUgEY6XHmVps1AilYkjs+b0NdtyBrkcp3yZahNcNldp1iGKz/zG0/hEqPNxuvRxugIjRhtytB6c7Oo9ZM0UpvbLzSWHzpn28nIYAUK137tOa1zqgvh57b3QchOiBxjqPyLZ67wCOkHNpWP8eALodRGTTQcP5p5gl62pmNkJKX7OM4xg+yQDGNBvloBKnWIX1wVawJqlELR8/Ogr1E0GYGwYv0JYsrMEMgGkmzXGqBVZfBFTbW4SbSV62Hu6n5ALV5Wbu/O4Hi4Fyckm7CgDx9KuTES7U56Y9u4N+Cuw4GRl1t2wxx1LyrIyRPeYqF7NFlqA3Z7ASvD9qUepEZY1pc71ltKnMNQQBnWgmf3fk5BMKISZ1KjMEZQLUetc6LhcUpCeoEwgiKjLgqhtf65Pni5ry7zkmMeUrevA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021123027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NOofrULIg0ccUKaI3nqlOg8+jLvNGghTI6jag5c04hJkmWZhRJe4b+zeJyFZakt/YxmmNzAc9oUnSm8ddX4sliwbTRrq6zZMWT24CQqoV+PtwkMI3GuFLUjIouXMx/1Eav/23uqENKALE3rqPZLm3MRoFtFOJDUEiUqviQG9vNyEfYgm51dvIuSZEk78s088WKAgkLE9ibtX9h3GcvGqNKIb1AkpTqgTOEgl+ikbKvxLRjSsOoYOyT661tRrgn/KbC5hvo5DVYZTzogkJWHr+YdCUhL1rCHTkFgS0pNb3kdjztzI0taajAud4VE3G3x7ito4j+ZxAD7Ou3v+7a1yrrlg56auZU7/Q99h9ZKtgvOUNcADilHsvPaifd91edZmfUiOGVKmPDvOqPMBJ3z9vGK8ifIfJ6N+9FM8rf0sQvybRgqmpOlYLwZDHyUKD1Ok
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:30:28.2447 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94d74595-4f7d-491b-946a-08df563ba520
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7820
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

kfd_process_kunmap_signal_bo() is only called from
kfd_process_wq_release(), after the last reference to the process has
been dropped, so no other task can reach the process. The caller
already states that no process locking is needed. Holding p->mutex
here could block the release worker forever if a task died while
holding it, so remove the lock.

kfd_process_device_free_bos() ignored failures from
amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu() and
amdgpu_amdkfd_gpuvm_free_memory_of_gpu(). Log them, except an unmap
that returns -EINVAL: that means the BO is not mapped on that GPU,
which is expected at exit. The handle is still removed in all cases.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 32 ++++++++++++++++--------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 5cd496859f900..c465e5c8e4790 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1114,6 +1114,7 @@ static void kfd_process_device_free_bos(struct kfd_process_device *pdd)
 	void *mem;
 	int id;
 	int i;
+	int ret;
 
 	/*
 	 * Remove all handles from idr and release appropriate
@@ -1126,12 +1127,27 @@ static void kfd_process_device_free_bos(struct kfd_process_device *pdd)
 
 			if (!peer_pdd->drm_priv)
 				continue;
-			amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
+			ret = amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
 				peer_pdd->dev->adev, mem, peer_pdd->drm_priv);
+			/*
+			 * -EINVAL means the BO is not mapped on this GPU, which
+			 * is normal here. Warn only about other failures.
+			 */
+			if (ret && ret != -EINVAL)
+				pr_warn("pid %d: unmap handle %d from GPU 0x%x failed: %d\n",
+					p->lead_thread->pid, id, peer_pdd->dev->id, ret);
 		}
 
-		amdgpu_amdkfd_gpuvm_free_memory_of_gpu(pdd->dev->adev, mem,
-						       pdd->drm_priv, NULL);
+		/*
+		 * On failure the BO is not freed and its GPU VA mapping stays
+		 * in the VM. The handle is removed anyway, so the BO can no
+		 * longer be reached from this process.
+		 */
+		ret = amdgpu_amdkfd_gpuvm_free_memory_of_gpu(pdd->dev->adev, mem,
+							     pdd->drm_priv, NULL);
+		if (ret)
+			pr_warn("pid %d: free handle %d on GPU 0x%x failed: %d, BO not freed\n",
+				p->lead_thread->pid, id, pdd->dev->id, ret);
 		kfd_process_device_remove_obj_handle(pdd, id);
 	}
 }
@@ -1146,25 +1162,21 @@ static void kfd_process_kunmap_signal_bo(struct kfd_process *p)
 	struct kfd_node *kdev;
 	void *mem;
 
+	/* Called from kfd_process_wq_release(), no process lock needed */
 	kdev = kfd_device_by_id(GET_GPU_ID(p->signal_handle));
 	if (!kdev)
 		return;
 
-	mutex_lock(&p->mutex);
-
 	pdd = kfd_get_process_device_data(kdev, p);
 	if (!pdd)
-		goto out;
+		return;
 
 	mem = kfd_process_device_translate_handle(
 		pdd, GET_IDR_HANDLE(p->signal_handle));
 	if (!mem)
-		goto out;
+		return;
 
 	amdgpu_amdkfd_gpuvm_unmap_bo_from_kernel(mem);
-
-out:
-	mutex_unlock(&p->mutex);
 }
 
 static void kfd_process_free_outstanding_kfd_bos(struct kfd_process *p)
-- 
2.43.0

