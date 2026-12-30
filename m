Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D86606A687
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 03:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=akZF0JMF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 112C110E2AE;
	Wed, 30 Dec 2026 03:31:17 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32D3410E2AE
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 03:31:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ssi/4JD9KzFsgD2/64pyzYNJqNhYtTo0F9VLpPXODEcXsrbZMn5BiLNUKuIw1fj4CDNKuc/mR1dZHLwE9BJbzTlrZD5T/pTXPpjEUweeXpOUDOgTrcW7kqZpWpgeh7+0kzxzjxbAkKYR3C+50pTWtm8oQVgd8v4Ils2gJf69cvUJ6hlWdndcdZFLdUfyDt3+LK9HxkKDMS+QYxHs6hnDMvALLD65ZfVpL5FrbqMOek8xvVxySqWL62uzE/74QoGXXYV/rELgtey7HbtVBQtAL1iXIyDAbo05eHAqIb9ZJSc6RVw9nRpz6X6Vr1pB63URvdqrrw9nJPB1kgFyPYQV4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=da8yyp3jteSr/p6/Horrj5Qp+5Qt0K6SPiTlXviowC0=;
 b=UoGY/swLb2Q18YZlym7fVSJMznRN65tC9Xj2YoxW0YcXMLREfXiJt5iTLItsREuA6FC4ByqcbeqmRuvJvnnzq8qUFPdHrHeQY3LheDxoM/sifJaZfLIXRCCMCxB1A2Hg9dc4mkTWZ/EGDHBU+s71fNrPvF/oCKF4Myjz6cQjF1P/cuz2HWUtGU74U/CJ1eh5TAClACCVJbAVFQra6Oc6q/r+xpU/lP1TxjM0lyfq5q1lKT9CkbwS3VpUmWNGV84qx5bUVUOjfsNzSOitDBpZmBJmbLxBD8NrNm+/3wpTriLrhzDxFlKm1JizDG/4SItH0OAyMfOW4VmCwxYZkGgTrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=da8yyp3jteSr/p6/Horrj5Qp+5Qt0K6SPiTlXviowC0=;
 b=akZF0JMF3ZtatAZV+m+djBBShDHbdfIVH0ZgbA536KheXnihLi9zvwUgCUcPDBD0+YVFhVuUY7taw970NHY20wrpE2lF2cAFrCika2HpmLT2OvJdjJsOoHa36Eqe6etMjDKeg7MUTdQgDIAjkfaiEQoXKKvtH3aNktXVH/9jGhU=
Received: from MN2PR20CA0050.namprd20.prod.outlook.com (2603:10b6:208:235::19)
 by BL1PR12MB5804.namprd12.prod.outlook.com (2603:10b6:208:394::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 03:31:05 +0000
Received: from MN7PEPF0000014C.namprd04.prod.outlook.com
 (2603:10b6:208:235:cafe::ab) by MN2PR20CA0050.outlook.office365.com
 (2603:10b6:208:235::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 03:31:05 +0000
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
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 03:31:04 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 21:31:02 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Lijo.Lazar@amd.com>
CC: <Sunil.Khatri@amd.com>, <jie1zhan@amd.com>, <Vitaly.Prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>
Subject: [PATCH 2/5] drm/amdgpu: Stage the PCI snapshot before locking
 single-device recovery
Date: Wed, 30 Dec 2026 11:30:35 +0800
Message-ID: <20261230033038.1916165-2-Prike.Liang@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014C:EE_|BL1PR12MB5804:EE_
X-MS-Office365-Filtering-Correlation-Id: aa520a7e-21e0-4687-7ce4-08df662555d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: heHWshpYFSA01LtTQJvr/jbJYBBYGGhmOtq7S3bO0Zc5h+4JyfK1a/7FOrmW+Ns3BrxzCVT5bSldz8KZJT9sTqgytxbHjV/Akt4+lb0zhXr292LKT43agblmcF38nCHmB8R5SI/O1c/SNcLAND4300rb8vuX2CPEtRDqFtffxW+PRwYRFAvv7FU1Ej+3wnYQnHciE9WlnUgoKm3tEITqmDjYcIFm3fVRN/ejgKd6ElNitOCLRbFGj/g+ToEk2HX6/VbPygC/uzZYUXPUClLLEiKsRwEBGSCMOlik0aMhqoDLnqnHjBEV8cCk1xs3RZi1lTbIADYBMTxyGv2xeVvxevkrbo6qTrc22O9rZtyNM3URe/VAftNnA+9NwZCn5oDNuHAE7EaYU2KocswjoGa98LhOk4nZ01GHQY7NKdm0O6sIkQkQt/rwzLZLhX1/LsxRLHyzR4qHiQVHst7RRQwrnH9kvr2o9Ww+WZWK+I197RuorWeqH5J75lKarWXyRnjqGlHMIBKkxWzxxIM3UDBfb1a3KCmXy1tcIgxWM1POmJh/pZ1y+tuAv74QtDvqPVFHiyCd+seq1z8UXtY1sODwmj26k3up7tScbY5r2YXMg23iRiuk4elsNPo+fR3r2j4RUbNx1n/IuTWaE63Cnbp5L2d6B9xM7NRoEdm+iiB9vPQmJks7sTs2kj33xSIMC70zxe0t+RXAMPg5EG7FPxfw+A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lnYKHgW4fbskTytYFiPGXdIfY7Ml/D+BRWOuTHKR1KFYysfPMYduAQ71WSbL0ZbYADmAF5HPDXa39pF2HjymlhOuyRBXENDF9Muv8Co25MZwl6jNl3nNXKvlFGdPP5TuFXcRR0je9ZZXtJNWepqYpjGbZ/mjba8SHynYTQMeviIW6SD5YLXN3XAOYNHPOmstariMl2n2MFOszW3nVEQKzZyNi5EBLCyPMH/vmkqk2KtVOPxwlByvxBGbI4E9BV+rKEP4uTHobz/5Bqx7i5hYdwl495Sh8AcYb2PJuFM7uJ3byylw83ROodL+5/6JUpghQvPEHEFwwijouobmbZKCHjr8Bf9neVEK1jgYM6zMBZfQYHssMtaf5q2xKRe9xMvbR0QgtoGYBorObIONBZc5GxqOcCCK79pZZjKzzN1Yi0lFpDo+yddidAgs990CAQ+t
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:31:04.9263 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa520a7e-21e0-4687-7ce4-08df662555d4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF0000014C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5804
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

Saving PCI state for a mode1 reset can allocate memory and enter
direct reclaim while the reset domain semaphore is held.

For single-device recovery, save the PCI state before taking the
semaphore and keep the snapshot private until the lock is acquired.
Consume it on the first mode1 reset and free any unused snapshot
before unlocking. Keep the existing save path for retries and other
recovery paths that have no staged snapshot.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 31 ++++++++++++++++++----
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index ee64efdce2ae..7f0dbcb454d7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -932,6 +932,7 @@ struct amdgpu_device {
 
 	bool                            no_hw_access;
 	struct pci_saved_state          *pci_state;
+	struct pci_saved_state          *mode1_state;
 	pci_channel_state_t		pci_channel_state;
 
 	struct amdgpu_pcie_reset_ctx	pcie_reset_ctx;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 61ee216845a5..0e187659db98 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5083,16 +5083,20 @@ int amdgpu_device_mode1_reset(struct amdgpu_device *adev)
 	u32 i;
 	int ret = 0;
 
+	/* Consume the snapshot staged by single-device recovery. */
+	if (adev->mode1_state) {
+		kfree(adev->pci_state);
+		adev->pci_state = adev->mode1_state;
+		adev->mode1_state = NULL;
+	} else {
+		amdgpu_device_cache_pci_state(adev->pdev);
+	}
+
 	if (adev->bios)
 		amdgpu_atombios_scratch_regs_engine_hung(adev, true);
 
 	dev_info(adev->dev, "GPU mode1 reset\n");
 
-	/* Cache the state before bus master disable. The saved config space
-	 * values are used in other cases like restore after mode-2 reset.
-	 */
-	amdgpu_device_cache_pci_state(adev->pdev);
-
 	/* disable BM */
 	pci_clear_master(adev->pdev);
 
@@ -5863,6 +5867,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 			      struct amdgpu_job *job,
 			      struct amdgpu_reset_context *reset_context)
 {
+	struct pci_saved_state *snapshot = NULL;
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
@@ -5922,6 +5927,19 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 			goto end_reset;
 	}
 
+	/* Keep the snapshot private until we own the reset domain. */
+	if (!need_emergency_restart && !amdgpu_sriov_vf(adev) &&
+	    list_is_singular(&device_list)) {
+		r = pci_save_state(adev->pdev);
+		if (r)
+			goto end_reset;
+		snapshot = pci_store_saved_state(adev->pdev);
+		if (!snapshot) {
+			r = -ENOMEM;
+			goto end_reset;
+		}
+	}
+
 	/* Cannot be called after locking reset domain */
 	amdgpu_ras_pre_reset(adev, &device_list);
 
@@ -5935,6 +5953,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 
 	/* We need to lock reset domain only once both for XGMI and single device */
 	amdgpu_device_recovery_get_reset_lock(adev, &device_list);
+	adev->mode1_state = snapshot;
 
 	amdgpu_device_halt_activities(adev, job, reset_context, &device_list,
 				      hive, need_emergency_restart);
@@ -5963,6 +5982,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	kfree(adev->mode1_state);
+	adev->mode1_state = NULL;
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
-- 
2.34.1

