Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F7B606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 09:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0ppRH41W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31F6410E05E;
	Wed, 30 Dec 2026 09:52:53 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012063.outbound.protection.outlook.com [52.101.53.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED14610E07D
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:52:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FfEAwke8mIsz0YKwe7BdVAtgsesjrn+uG8EIqYDnm2ymn5KsDzsWNM/M48lnJQO25katflTdTJrtvtdlmP5MwCWEvOyCg9ZgT95PfK6udOyN23ZA8Ucek0y7fJqjlBLSRu+kVm1i5dw/xErGw1zsJmLf1cpbddlNkLAXn7wFNUjQag2dbQssljCdad2IsD0VU/a2EAhmDlUyBBQGYJ9FZs1ME/7yTHCbGaUAhbdlh8dIISrE9GZKYyT0WftGiNI2NX+aJDtyy0SfkqywaHK6v7Ksdr9uCpPVxkNukUf39h/iOQMahefOEpp6S6K2nP67tFMD/VZd/Maqp/d86QZ94A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s8iY4Z09/aW9J+1yo3GFZhONR6LAcGug0HkCfkWlQac=;
 b=TpsNR0QMgg90bXkvUnrOtwltoLwAJ2b2CnqGQJCGFRSpjPrjgc+PI3krtINntiX+Igc9DZ5QyJ77eT8HfNXn5q9MiuG3mMlvIhx0btWmjUDJXLuuaWZOtG+32/lrqw++aHbPhlkN/6MF1zLLbUUzqlyPZ9DHi/G9DIG23u0eAt282v5+QkDEoqjRn7LO8KeHnUUhaqIFRB6HMg7ZMKn21hnAayYl1XEw/gpq7r+1SOh17v2Vefyb1i2ySzKVGrsZa4fgoLmV7LZdqARuepHtFq2mW4UFflYTlJ5Z7c9Aw7xJVQqOS2GoMPF1e6MurOu8p0Kn9CY0atZRPrJQdAwBvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s8iY4Z09/aW9J+1yo3GFZhONR6LAcGug0HkCfkWlQac=;
 b=0ppRH41WyJLMjFdRaAvvdPNBx5ymN+e152x+LpaFtUWIV+W/G4GkZNvzgTBXKbSMOHZuuSVDqwg8UfUbhAirioH/dRpkBRmfUgM7rJ3OIai141ef0DuhxMw6co8lHtO/SkEM94O+0EokPmkPENk4wAtuyVSOmE4cn6s7AKT8sIo=
Received: from BN9P222CA0012.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::17)
 by IA1PR12MB9739.namprd12.prod.outlook.com (2603:10b6:208:465::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:52:42 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::2e) by BN9P222CA0012.outlook.office365.com
 (2603:10b6:408:10c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 09:52:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 09:52:42 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 03:52:41 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Gang.Ba@amd.com>, <jay.cornwall@amd.com>, <alexander.deucher@amd.com>,
 Lin <yahuil@amd.com>, Amber Lin <amber.lin@amd.com>
Subject: [PATCH v2 2/2] drm/amdkfd: Fix dqm deadlock in
 clean_process_queues_cpsch
Date: Wed, 30 Dec 2026 04:51:31 -0500
Message-ID: <20261230095131.3790766-2-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095131.3790766-1-amber.lin@amd.com>
References: <20261230095131.3790766-1-amber.lin@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|IA1PR12MB9739:EE_
X-MS-Office365-Filtering-Correlation-Id: 99f36538-e4df-4d51-ac16-08df665aa597
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: IGtWMazR/crC9rFLaXOCjGjn1EMr/sj0KAggQmv6LRYlsV9rCWEXSexKAIZPhK2I8GO7cahCq3Ug886K0Me+AzK+FAqhPVi7CJT/Ybg9k3fqai5XwO7xrOpWhD+ehjO2yL0Q+gSWc8gCNC9MhkKveOwHQwqKcGX3r4cRB63/9dYTGz3oktOoGDVpsPr2RlOXp8Tm14viZ+hbNDw7RGoycaSVbGP0MZtSrPhX9sRefdEiDgbhMo2HInnUIRsglSCRedvn6lVakmKUciH/culKpWfFrhUxOHE+CAxI1jwb6SBoAwDGyHt3oc6sAmP6HODW6UUwP/ggnT9jFjCqlQsszTbpe0y6btrAL9Unmk8GvrNlNR5ULP2zhnDE89b7iZA8sxu9iTIRz8V36IpTNqaCMQ67glWsv5T2Mk0RZtk0Yw/mL0ui9r+axeT8S0ejwObHkFizMI1axZZO0GEYKJ/Xqf0SKa3Je/Th99PA0AXED2kolObNob/6LdsAOaVyiv6F2bvNTPKlQ+oZ++Ez7VA75MZ6ekWMM2zn6ez4s1CfdnrCJ9RAt7G/+3QrmqCj0ldDPSYDbi9BZDgDR4rF7oJy8zzbagFrzr5lCRJuzfDVxbK36OxMlrrj83nZC6M8FsIvtMmBPpZ2Wr5TQ85Rr4BfU17sTbDcUAnCWPQuullqElZLzz2Qc8OjL6zKLOuJs/eoEIk3ENniKvmRqKX37IScrA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 050dy6JWwEZuIqv3CQh/iutxoU9QKaWU0n1tSK6uS8ao9vSdHiqqYNvEHR1gmLCGnZEtu7DPphFo6IDP2a0BzDxD7F1tRHU5Cga5ym+MautJSBGgWzUnVeX/PbLj6C/YtAK2phB0Wh735MgLDbHAFOyRC0qPKyPQXsSxpgQyCKOExpd8vCXJCr1Fny+wd5x1ffMIcDdkFrFnCTs1h9DBVdYo7pEV9v8TlD9rJDwZrTByNze1hLYTfTUpOZK5POoTdqWxxRKAJNoMdtLUqa85L7NVDNUnuIdsXnIkzDVQONGLxIJwCfBzLFizJJDbJ2QXvvApnYHWWyc6IDqmKn3JvmGNp+9vde79HbvwNLefPGCoKvvxeVNZR19lPeqnkbKcXchso13DYx2W/hv5B12zOsKAo0nxdqJxQOYbQj1yNz/rYYF8hCILWEDI94WJYKj2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:52:42.0712 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99f36538-e4df-4d51-ac16-08df665aa597
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9739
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lin <yahuil@amd.com>

clean_process_queues_cpsch() holds the KFD dqm lock while calling
hqd_gfx_clean_fault(). On GFX9 hqd_gfx_clean_fault() runs the cleaner
shader through amdgpu_job_submit_direct() on the GFX ring. With enforce
isolation enabled, this GFX process needs to stop KFD process via
kgd2kfd_stop_sched() -> halt_cpsch(), which takes the same KFD dqm lock.
The KFD IH interrupt_wq worker then blocks forever on its own lock shown
in following stack dump:

  mutex_lock
  halt_cpsch                    <- need to take dqm lock
  kgd2kfd_stop_sched
  amdgpu_amdkfd_stop_sched
  amdgpu_gfx_kfd_sch_ctrl
  amdgpu_gfx_enforce_isolation_ring_begin_use
  amdgpu_ring_alloc
  amdgpu_ib_schedule
  amdgpu_job_submit_direct
  gfx_v9_4_2_run_shader
  gfx_v9_fault_cleaner
  kgd_gfx_v9_clean_fault
  clean_process_queues_cpsch     <- already holds dqm lock
  event_interrupt_wq_v9

Add a check in amdgpu_gfx_enforce_isolation_ring_begin_use(). If this
gfx job is the fault clean from KFD, don't proceed
amdgpu_gfx_kfd_sch_ctrl -> amdgpu_amdkfd_stop_sched -> ... -> halt_cpsch

Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")
Signed-off-by: Amber Lin <amber.lin@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c  | 11 ++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  8 ++++++++
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c  |  1 +
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..1eeb924a865c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2960,7 +2960,16 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(struct amdgpu_ring *ring)
 	}
 	mutex_unlock(&adev->enforce_isolation_mutex);
 
-	if (sched_work)
+	/*
+	 * When kfd.is_fault_clean is true, KFD is using compute ring to clean
+	 * faults. If we call amdgpu_gfx_kfd_sch_ctrl with false at this
+	 * condition, it can trigger a deadlock when amdgpu_gfx_kfd_sch_ctrl()
+	 * performs halt_cpsch() where KFD tries to take dqm lock while it
+	 * is held by the fault cleaner.
+	 * Call amdgpu_gfx_kfd_sch_ctrl with false only when kfd.is_fault_clean
+	 * is not true.
+	 */
+	if (sched_work && !ring->kfd.is_fault_clean)
 		amdgpu_gfx_kfd_sch_ctrl(adev, idx, false);
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index e29eb3f65d4c..2a7dfa9cd825 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -297,6 +297,13 @@ struct amdgpu_ring_funcs {
 	void (*emit_cleaner_shader)(struct amdgpu_ring *ring);
 };
 
+/*
+ * kfd_info - Holds information when KFD uses gfx ring to submit commands
+ */
+struct kfd_info {
+	bool is_fault_clean;
+};
+
 /**
  * amdgpu_ring - Holds ring information
  */
@@ -305,6 +312,7 @@ struct amdgpu_ring {
 	const struct amdgpu_ring_funcs	*funcs;
 	struct amdgpu_fence_driver	fence_drv;
 	struct drm_gpu_scheduler	sched;
+	struct kfd_info		kfd;
 
 	struct amdgpu_bo	*ring_obj;
 	uint32_t		*ring;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
index d3bcd3a3e94c..e55b0d436778 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
@@ -766,6 +766,7 @@ static int gfx_v9_clean_shaders(struct amdgpu_device *adev, uint32_t xcc_mask)
 			return r;
 		}
 		memset(wb_ib.ptr, 0, (1 + wb_size) * sizeof(uint32_t));
+		ring->kfd.is_fault_clean = true;
 
 		r = gfx_v9_4_2_run_shader(adev,
 				ring,
-- 
2.43.0

