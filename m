Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77418606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 03:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XRLIqG8j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1018310E387;
	Wed, 30 Dec 2026 03:31:20 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010004.outbound.protection.outlook.com [52.101.56.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 549F910E36D
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 03:31:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PJNgYeRprbe5Zyz52gDiA1AQr7gyunkQX4drC3J70HfqXgDqHSCyxD0aJPw/Bo6ZakOXNb8JDoJZHN5+qVbc9qClERUDci7T92e5TVjGX4O9YZz40KOC9Q35/rKr3r4cFn1D2ppNs7+hlAjUqQ7yiNRaLw/YPAgy/gme9PGYC7h+kdcxeO9jwpexstozLyeSvx3I6ZJq0qWV9/tTQ2wE0St95h5LDzp20OKnpU2xNQ+xHCkKK5MQ8tXTxRGwE+G4d/dW869uc38PloOUAYSNAGlVJsAv8rvj1p8Ii9ZTsRV0J/4bvfrRsS7Na0x/+wsO6Yz81brvZWdHVfl+hCADVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ipfJPQotEv9YeT90gxXsjZZtMi7HCbalSC+9nm0xNNE=;
 b=htGbXOPy4dwXqaEcgBMgak8G5m0seYS/xpln2pN78o5kVncUaxziXvUfbbffNV8vhCXdafTaNWEYCZY//3i9igiq/nnjiPptRMKwjl2gkz9avjfompJEMgdY9wbs+VVDcxm10mrhiW6mNqgsGDEUa+nDEjmdf+OVSCCxNWWlkQwYGAEhc7O2XbbrTUpNIFjwUVnnBgtISr3nW9sg2QPyu4+I6I3nP8Pvk6MbZkzEKoKmfGMN9ZGzm8Ae5wN4xpG9L1f9C6j7uaR9KvLivRf1SIfx2XwUkytr9nqDCCH8xRMenPHAikdwYRsIsuFYkJek/5PDRqosa6iZ4Yb6zPhWlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ipfJPQotEv9YeT90gxXsjZZtMi7HCbalSC+9nm0xNNE=;
 b=XRLIqG8j+u+EM5W6zR7ZfVRgU5JQA2KrB1mrq1wYIjY7pIVt/uh4Mm6JAqjjSBSHfuYFg87gvUHOPYDVDmjB8Wa8UnP+O7Qii6GeW7ZtQqRaso3dp7RpR9UqWjtGpl1y0cXXf/dN38X36gCzCqdYCunNuKpTsBcsDQMZHc7/4FA=
Received: from MN2PR20CA0044.namprd20.prod.outlook.com (2603:10b6:208:235::13)
 by DS0PR12MB7946.namprd12.prod.outlook.com (2603:10b6:8:151::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 03:31:07 +0000
Received: from MN7PEPF0000014C.namprd04.prod.outlook.com
 (2603:10b6:208:235:cafe::1b) by MN2PR20CA0044.outlook.office365.com
 (2603:10b6:208:235::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 03:31:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN7PEPF0000014C.mail.protection.outlook.com (10.167.254.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 03:31:07 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 21:31:04 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Lijo.Lazar@amd.com>
CC: <Sunil.Khatri@amd.com>, <jie1zhan@amd.com>, <Vitaly.Prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>
Subject: [PATCH 3/5] drm/amdgpu: Avoid direct reclaim during locked GPU
 recovery
Date: Wed, 30 Dec 2026 11:30:36 +0800
Message-ID: <20261230033038.1916165-3-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230033038.1916165-1-Prike.Liang@amd.com>
References: <20261230033038.1916165-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014C:EE_|DS0PR12MB7946:EE_
X-MS-Office365-Filtering-Correlation-Id: 370c960a-85da-406a-ea79-08df66255737
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|36860700016|82310400026|376014|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: GmyuI6xisIGfsmTOv4lLP8lxFnfnrJmqSK24al2FFgfD1SyrwPbd9Fw/9WLEcp6tfzncGvIDgBYYDI5KpKwUPbK2ilQOE9RMOCsU4XyoYxscUCLasfEYX98aIOCd965/kV1SsIitjlhuFeK3bV4zRfN3ily2hb6GtV54b3i2oP5OZohvkfP6M8E26rK/jjpUxXh5cXSoVbH+wTsudSCZU8du9KqQ57G7xWodq8dJjVzqg5PgqhAxrSe4/UmphOnirqAKW4a40NebVkQZmB9ffaBD35IqJN3tgvgpFBRZjLwd7Vo4p5HJDNlrb+rvSsg/+0wm6ijmpLrfptiY/M+xbonplvok8Gq8oQrB5nUy6pxQr1Bd6IgjZ59NZ7a61URm2UMe/mho36+6jgXd4EiSiFyyPZ1aw70TYalBchQ5lwA0YWL0hzVQ64uCTeAWoe1HdCGj689iSqzM1ciabkIPQ4jeU7JT1dqZ82ffVqptEeSCL5kwVqmg9J63ZUrC+0llsXlBIZG++VXT/3A4orxIiaAA4OM/HP8D8yk+ynV/GYPnWbOhs8752z7qZHI7Vr9/ifNqWzJHObduYkdi34yl6mSyDtsu8F8/TyYlImDFpdW0v4+XNeb6xMdGJhs2nIPSWKcFtLjLfueJAn0bCp9n96pMORdQLkLrMzdeLcZpRr2SpMfINOsBvLn1ZohHR54O0u7lo6EQFHGB15iKfQgVHg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /pJ7pKX2UdoaNsg/yc494y9nvxK6pd2UTicfO8oQlUf/VsFCYHn7HOcxynyE3AH3hX1npzPXjOSU7CCe4ILvOVX91Fw6jHgD/aXEXIi0iYBzFDfwEOGIkzAhuArFGs4GY9BiHbktZ9qM91mWB1ORBtVXwL/5Y/tCJ7mpMjjd0sMPLGXNq9tFPsQSxfNMN/6lYcgMfdz3XaBhP5G378YLmFbH/zvXTB9C+VzUcC7BjHkpdCtGQy+vCiMMNqOYi9v/uBSNRccx6Moqy0b3ueiyATLIBX69NEQojABKmYhYGFE2PV1hpfMywuN3h/SmkEpIi2yUJYbTNXI8p2BG9E9a5f0OIPYJ+1daMzFSZ00X6TkLR6NSsCpFTqQDP+sigZJN767i11j5KDounPeEOD/xq+pnB6XeWwuBpFPnNF9SQzLrj4zlSlg1MZVcylThVYnk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:31:07.2552 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 370c960a-85da-406a-ea79-08df66255737
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF0000014C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7946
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

SMU late init queries AC power through ACPI during GPU recovery.
Its allocations can enter reclaim while recovery owns the reset
domain for writing. Reclaim can wait on a USERQ eviction fence via
MMU invalidation, but the eviction worker needs the same semaphore
for reading before it can signal the fence.

Use memalloc_noreclaim_save() around the reset critical section and
restore the task flags at the common unlock path. This interim fix
allows access to emergency reserves until USERQ eviction and recovery
synchronization is revised.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 0e187659db98..8aa001a8f716 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -28,6 +28,7 @@
 
 #include <linux/aperture.h>
 #include <linux/power_supply.h>
+#include <linux/sched/mm.h>
 #include <linux/kthread.h>
 #include <linux/module.h>
 #include <linux/console.h>
@@ -5868,6 +5869,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 			      struct amdgpu_reset_context *reset_context)
 {
 	struct pci_saved_state *snapshot = NULL;
+	unsigned int reclaim_flags;
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
@@ -5951,7 +5953,12 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	unmap_mapping_range(adev->ddev.anon_inode->i_mapping, 0, 0, 1);
 	amdgpu_amdkfd_clear_kfd_mapping(adev);
 
-	/* We need to lock reset domain only once both for XGMI and single device */
+	/*
+	 * Reclaim can wait for a USERQ eviction fence whose worker needs
+	 * the reset domain for reading. Avoid reclaim while holding it
+	 * for writing, including in ACPI calls during SMU reinit.
+	 */
+	reclaim_flags = memalloc_noreclaim_save();
 	amdgpu_device_recovery_get_reset_lock(adev, &device_list);
 	adev->mode1_state = snapshot;
 
@@ -5985,6 +5992,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	kfree(adev->mode1_state);
 	adev->mode1_state = NULL;
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+	memalloc_noreclaim_restore(reclaim_flags);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
 	if (hive) {
-- 
2.34.1

