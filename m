Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9E4606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xgygq+DU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A8EA10FF9F;
	Wed,  2 Dec 2026 09:15:20 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011062.outbound.protection.outlook.com
 [40.93.194.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77CDD10E50C
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:15:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QLsQf9uf12/+VOP7ZR3EeAZCGl1pZ6HYdBfTIFR9VNEnrEqGFDfIV2772WKSgcN39oTOZOASaz1YUoZXWF2lwGDNyPYb3/bAMZZ0lmJ+Z9eQmv60dzJ+BBDP90IBbR2huyrlMKYZz2r4B0W4dQcWbR8wz76SlEkKzqVCccyyeQFgDmkdkg0RzHtSVQoDViSgmpjcIx9iZllAvkD+wK+xEkyXPbXor/m1nf3SqMMpR9QLZWdGKmXVyNgLxLpHm/gv26fE63kmqFv2/jHBtILXV/2VddY6nU5bl92/onIr0k62cBM+DhHMsZxbySCkcSXpFjsH1QgvAIbtWcQUdQOXjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zij64Y09MlsRFGjlgfDD9yayqc3W86Hhoe5KhdPeT0I=;
 b=Nx2j9pAMVqOhukBezM5Ea72/ZIAYN82DivYhEi7uHGRVLANZ4ehdEnbcB5X8gG0AhO3RwW1Ru5m8mQ7aXtFI9uP1zitBbms9YE4EGWjckLraMvG6hCK5OjOose2fDlZKIbpcD9bMN7Pqo5ZTI/knZEjy6nKC1/st20Xh4/9rJrUeEDIFrxxqRCLbEDo+VwJnmTusolc5F7Blizp1o0eg/EH2ZhvgHOmjjYfGdQVY7IhRppo2Cz16k26WwvQ2QFYHcQy+cqHRDp6I/IYNMeNkLUG5MmtriaKztgbKm3Y67tPJjsioAzQB+l15nKWyqdGrQKZl/14qqwYIMzKLcTlNeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zij64Y09MlsRFGjlgfDD9yayqc3W86Hhoe5KhdPeT0I=;
 b=xgygq+DUqA+fzlW5CSkfOw0/Rj2EeEa9HR41x6cFplU14Ba2sGgrqm7e4rHdN7qYnrq/pkAAcWIJWLRxvKtFGrAMFLDdGYTf+9KJk6NcXyjbjROK7rEjRPAv3OqyX8xoq0U9xXRqchWuZYFbwo/mZ6ZWmjkJOcDeC/calfwyCG4=
Received: from BN9PR03CA0499.namprd03.prod.outlook.com (2603:10b6:408:130::24)
 by PH7PR12MB5952.namprd12.prod.outlook.com (2603:10b6:510:1db::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:15:08 +0000
Received: from LV8PEPF00000066.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::a9) by BN9PR03CA0499.outlook.office365.com
 (2603:10b6:408:130::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 09:15:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF00000066.mail.protection.outlook.com (10.167.248.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:15:07 +0000
Received: from yifan.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:15:04 -0600
From: Yifan Zhang <yifan1.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Perry.Yuan@amd.com>, Lejun Zhu <lejun.zhu@amd.com>, Yifan Zhang
 <yifan1.zhang@amd.com>
Subject: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device was
 not prepared
Date: Wed, 2 Dec 2026 17:14:35 +0800
Message-ID: <20261202091435.3183770-1-yifan1.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000066:EE_|PH7PR12MB5952:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b754ef2-2ec4-4444-6a7d-08df5054c24c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|5023799004|11063799006|261009223027099003|18002099003|10067099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 0nUAtnusTTsUIdDpceHZE3KI+mHGhsOWwH5QeUnioVY1UCTWaWTi86V5zg/HJOc6kqRHa7IEXdElxhfGBFyV8Ao5FHwnhTsUrc8TG7eausK26N58L1vzDeW68wO7+/we4MKMy3GzH5LSblpI62yMiDCk5a86ZTQ9IMgla9OAuBNBEkNXMYfAkhfnbS3ZlzemFI4mvyX+eaiHO3+P099cY1jgFoaErpXgX7d0ZJPqXm488XuvYBI2W2h8V9BabxSLuS8A3UluZAC5J3tCJezXqJAFvooZ8FLGqJ/ans1oiPcEt7GAeoAd6auA9RsSibYjQoGzHVZyoGW6IJZNaG+iGccy7MWLoDZdmff8ialgPgT2W+/avP8KTU498XH+Q1wKl1h2YKIMOILmVvwhWTkZUuPFuvbqe50WwWK/JS4pK5GkmfUdRn6Ow4PwublGG66suUL0MQ6VwmgNOqAsrduDpzoMJ/UAgESK6Xair6toAKP3ArxNVx9z2Xz+srVvPdHYmOAE7y31x54yRZ6M2zncb1cl0I3/zBG5TjRAAar33bA04pfmGkpDrTuzKJ5Qn3MDzvghgOatQjAfahFKoT4kufIfF+j7cN3AR0rr7jLQjhdyPm1vunHPx439AuNiJNRt07NgZfKkp14kunVgf+DV2Y+b3PhBFg5fbs8ID6yC/BkuoCJ3mrrTyJje63T7K7Yi4b5pDD/eSo5H/tR9E+WUaw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KsWhLu2Nm61p0d2H9bxcPSTyq8rx8hPqBmSUgbjki7VFPfK2btlpO14YeahKI4d0amDaxOgpNXGj71/jrRojauoAR5fyTSMTH0UrLSTdom73rVKRPlB7Viz/ASdS65YihEzCYLdEyb1edoqAsBnDgGAaexiLCvPjKrhJY4eUmjzsFxGDszU/5yLixH231wLkAwZYSppkp0e6wHMibV8Xzu2B7secs1JJ/fnyilMuKgxYFKrR14SO0zcUYm92M96Lyq+wEi05CpjfO66RXh6AIrAGOK6Xx7LA7UrljXc4fsC9ytmfS6oQdDgtU5I5z8rH2Vzt19QfDg8XAnQP779sWJHw32w5FlDlYP1TWd1SefdhVkwJ5TqzLPlMBpy+9aiHqZ8PuWUE0mI0bz3d//J68BTrI8GzAnm4TOmOle8ToDsVdSCu3Fuzy+P6mmOETXbk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:15:07.6741 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b754ef2-2ec4-4444-6a7d-08df5054c24c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000066.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5952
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

From: Lejun Zhu <lejun.zhu@amd.com>

amdgpu_pci_error_detected() takes the reset domain lock and halts the
device only when it votes PCI_ERS_RESULT_NEED_RESET. For a frozen error
on an XGMI hive member without link reset support it logs "No support
for XGMI hive yet..." and returns PCI_ERS_RESULT_DISCONNECT without doing
either.

The PCI core merges a DISCONNECT and a NEED_RESET vote into NEED_RESET
and then calls slot_reset() on every device below the port, including
the one that voted DISCONNECT:

  amdgpu 0000:90:00.0: amdgpu: PCI error: detected callback!!
  amdgpu 0000:90:00.0: amdgpu: pci_channel_io_frozen: state(2)!!
  amdgpu 0000:90:00.0: amdgpu: No support for XGMI hive yet...
  amdgpu 0000:90:00.0: amdgpu: PCI error: slot reset callback!!
  amdgpu 0000:90:00.0: amdgpu: PCIe error recovery failed, err:-62

amdgpu_pci_slot_reset() tries to recover the hive although nothing was
halted. When that fails it calls amdgpu_device_recovery_put_reset_lock(),
which is an up_write() on a reset domain rwsem that nobody holds. This
corrupts the rwsem count, and every later down_read() or down_write() on
the reset domain blocks forever. That affects GPU recovery after a job
timeout, AMDGPU_INFO_READ_MMR_REG, RAS EEPROM access and other users, on
all devices of the hive. amdgpu_pci_resume() releases the lock in the
same unconditional way.

Record in the PCIe reset context that error_detected() prepared the
device, which means the PCI error path holds the reset lock for it.
Without that, slot_reset() returns PCI_ERS_RESULT_DISCONNECT before it
touches the device or the lock, and resume() does nothing.

Devices which vote NEED_RESET take the lock as before, their flow is
unchanged.

Fixes: 785c536c31c0 ("drm/amdgpu: Release reset locks during failures")
Co-authored-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  5 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 24 ++++++++++++++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index d6caf06c61e6..0c1f6b96b42b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -589,6 +589,11 @@ struct amdgpu_pcie_reset_ctx {
 	bool in_link_reset;
 	bool occurs_dpc;
 	bool audio_suspended;
+	/*
+	 * Set when error_detected() took the reset lock and halted the device,
+	 * cleared when slot_reset() or resume() release the lock again.
+	 */
+	bool reset_prepared;
 	struct pci_dev *swus;
 	struct pci_saved_state *swus_pcistate;
 	struct pci_saved_state *swds_pcistate;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index ed632757e78d..5bb18065a471 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6336,6 +6336,7 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci_dev *pdev, pci_channel_sta
 		amdgpu_device_recovery_get_reset_lock(adev, &device_list);
 		amdgpu_device_halt_activities(adev, NULL, &reset_context, &device_list,
 					      hive, false);
+		adev->pcie_reset_ctx.reset_prepared = true;
 		if (hive)
 			mutex_unlock(&hive->hive_lock);
 		return PCI_ERS_RESULT_NEED_RESET;
@@ -6392,6 +6393,19 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 
 	dev_info(adev->dev, "PCI error: slot reset callback!!\n");
 
+	/*
+	 * The PCI core calls slot_reset() on every device below the port as
+	 * soon as one of them voted NEED_RESET, also on devices which did not
+	 * vote NEED_RESET in error_detected(). Such a device was not halted
+	 * and does not hold the reset lock, so do not try to recover it and
+	 * do not release the lock.
+	 */
+	if (!adev->pcie_reset_ctx.reset_prepared) {
+		dev_warn(adev->dev,
+			 "PCI error: device not prepared for reset, skip slot reset\n");
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+
 	memset(&reset_context, 0, sizeof(reset_context));
 	INIT_LIST_HEAD(&device_list);
 	hive = amdgpu_get_xgmi_hive(adev);
@@ -6465,6 +6479,7 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+		adev->pcie_reset_ctx.reset_prepared = false;
 	}
 
 	if (hive) {
@@ -6492,8 +6507,12 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
 
 	dev_info(adev->dev, "PCI error: resume callback!!\n");
 
-	/* Only continue execution for the case of pci_channel_io_frozen */
-	if (adev->pci_channel_state != pci_channel_io_frozen)
+	/*
+	 * Only continue execution for the case of pci_channel_io_frozen, and
+	 * only if error_detected() prepared the device and took the reset lock
+	 */
+	if (adev->pci_channel_state != pci_channel_io_frozen ||
+	    !adev->pcie_reset_ctx.reset_prepared)
 		return;
 
 	INIT_LIST_HEAD(&device_list);
@@ -6512,6 +6531,7 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
 	amdgpu_device_sched_resume(&device_list, NULL, NULL);
 	amdgpu_device_gpu_resume(adev, &device_list, false);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+	adev->pcie_reset_ctx.reset_prepared = false;
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
-- 
2.53.0

