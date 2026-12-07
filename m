Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D00606A322
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wHoGpR8k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E40C10F14E;
	Mon,  7 Dec 2026 10:18:17 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012065.outbound.protection.outlook.com [52.101.53.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD98F10F153
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:18:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o9opzaAObYGoTut16VZnYBBRq55ixZzSZAqAjN7HAiN6ySfDcxGA5pa1HA1ekq/OGuFtGrQkjaUmBdXo+SGIBepg+rUtPIwSDSz9gS88upU+1x+/IFNEnEyKpDRrjjxIcuFy/qaV/sOyvBa5oRjT0PZp1SwV2dFRJFBBee0TPiWkLl7JN+lwZyisNWe30DtU50K0Lohw6quDaTbzKutfw2wQx7kuIwdga83OoQd2tL8Bi3Ej9GGese4VvqQiVa6dS2+vT+pfKUjn3sS5D+KF8/hR3bxg2+16GDKv6EUuTDPnzGq54pvIKfiS5NWdvq5w7kizVcoI8ncy3KQ9OqTkZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KCwPB52vOTfUl2n1WgcL3xf+TAQR3BRn1Qvz9P4Y3YA=;
 b=IVStadLpfl/e//G0T4ZjORd+MNLB4UcLOD57740KaaUF3vsndHTu3ojuPX3q1rkNONJnYkiR+Cplgqe8YCYBEWsdwHEsBWZ3QlrglBVJsXXi50tHzbIXZQ3QFVmXOB4uI+IsH9SSCE/taZX/r/JyvDHOBoRSK1aj8w+cvAVWQF5NJ00AybPSCHcNbEySfUfy2DtbBYJ1lgPwc8nfH4wavl2aMQyA6AHz3TSmUo6viegAsjXsOpmExQI3EcNC8l5O5lhnnz86ATfxcFT0z0QVApZ7Hk+OheTQBGfbT18+648LUvh8Rl5kcecV48k7yVAKbiubckzmNJzDlviqI1g8AQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KCwPB52vOTfUl2n1WgcL3xf+TAQR3BRn1Qvz9P4Y3YA=;
 b=wHoGpR8kg9zPNWPC+Tr3Sq2LANtv72vQxsvtBVjHr2/DdO09EelsqwYa65YDXAvKaMy6V6Szu6+13+i47mzHPFTgRShPbCIwZli9kLtUZFl7TNU6C9K1OljzqCyV7FpEL6B9dhh2Okr+070FwkdkV7TfWVVr50G8fjeflKdNN+M=
Received: from SJ0PR03CA0025.namprd03.prod.outlook.com (2603:10b6:a03:33a::30)
 by DS0PR12MB6462.namprd12.prod.outlook.com (2603:10b6:8:c6::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:07 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:a03:33a:cafe::a6) by SJ0PR03CA0025.outlook.office365.com
 (2603:10b6:a03:33a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Mon, 7
 Dec 2026 10:18:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:18:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:06 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:06 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:18:05 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 13/69] drm/amd/sriov: drop the PF PCI atomic
 request enable
Date: Mon, 7 Dec 2026 18:17:59 +0800
Message-ID: <c96e88e2ce2a362a35bd25fc4329adce5f00967b.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|DS0PR12MB6462:EE_
X-MS-Office365-Filtering-Correlation-Id: 03009a64-22d7-44da-93d1-08df544b62dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|11063799006|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 12Eb0NnqfDWV35ZNMEeuJNu0zCm2Ax2V30AElYJ7APP7/EL1PcjcMeh+tbY/lt01RBzJA7jcltWpGRCHqUcUQEWFiC0ZqcVrLHm+SzLeuxSFMmZaqmr3xXn8H5VCjhrG2Tyi1K/TnbYTy5ywjsWC5vSc9JQc/s35o4lyRMs3AU5Dd0Sa163hThFQiILhbPBpvBqBYjQOuhqVJIzpjqIF0R/555WE1ykTYlmR9bujzXj3WHZOv0tea6hPJs92O9szzvAsHXmwr3oF+fYd04T/AtdMt8ITzPiSsoEV3c7lxS6l0IkUpAwlL8hC6kY03qKId2H4ii0t3JIt1GEs1HxUzKSRDIZ6TuAxGkNBw3qmh7UnDacq8VXoAZaGQuywVIMItRNF09zHDA9dofKNEq+QxZp04WiChdwnWJvfRpRfOFbCe8f9IqpmV0M/4nTfsS5Kxr4jWoQMY6FLbQLbe+ISRRe61TnCbGNzUb0FFvhLTM2dBLCuSHLT02O2wt+HbSlIICA4TEIdzuSdQ1gHrw4XaiWAHM/DXgcKH6QYHN89F1vgOjFNfJmWTEZZNyE/h30NYnUo5arZnLrKQ68uDa76iSEHBAJiCUH11QxMmtA1J63vLQqiGJCpxA4a9+2vP5/iZdM0cEZlm9JnyAuvA6ssnRK1pcC01Rv2He/8HcJOxYsYh2nzJnOXDv2ei0VPVPEQ8qHB2ggkfzAUBsr8cU0kFQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6hyYlDZN69uTT/9fVCTc34Xot5dzUSZo4NjExlCC1CCwqcl/Qu7JOZo0w3k0/nCrO0KYScM8PwJp9FdJeh0OK66nRn/tsjIPXaiBRIdOEmBiwp654nRevPoOjA/F7x0+hcMRNIz2yDExw5UpMH5bc3xWJ1Pki+NY/MlSw3pamKsJBx5xoCpgByHBTAEycyzN+3RMWbD8PD1RibOzK3xNbBZ6UuVL/MNGfwu7+Ou7c89bFQJaP2QPavn28ejUiKXxwKNtzjAN3BnlWuCTj/ZgVs+UZpkuQTWFA8CEX4AK/l61nFS7Atj7V7CSpB6RS5PXbxNNkzfwdqhUUF2YxpWJ8mfYPNf+a8IMvJhylzjFO0WJwrcBCRo8xiFGhbRRl5bN71YY6BbkR/pxC6HZHo4WRh3jA3djvtquwoMIgibifhYxe2LwO6tyWRKKrM2dl5rI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:18:06.7194 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03009a64-22d7-44da-93d1-08df544b62dd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6462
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

amdgpu_device_init() already calls pci_enable_atomic_ops_to_root() on
the PF, which sets the same Device Control 2 atomic request bit.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h            |  1 -
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c | 19 -------------------
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c      | 10 ----------
 3 files changed, 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 02dd536af76b..ff51831c924e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -87,7 +87,6 @@ struct sriov_nbio_funcs {
 	void (*enable_vf_access_mmio_over_512k)(struct amdgpu_device *adev);
 	void (*enable_vf_reg_write_access)(struct amdgpu_device *adev,
 					   unsigned int vf_idx);
-	void (*enable_pci_atomic_request)(struct amdgpu_device *adev);
 	void (*disable_vf_flr)(struct amdgpu_device *adev);
 	int (*mailbox_irq_enable)(struct amdgpu_device *adev,
 				  bool valid_enable, bool ack_enable);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index d0e8b2a34163..c108d81947f3 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -138,23 +138,6 @@ sriov_nbif_v7_10_enable_vf_reg_write_access(struct amdgpu_device *adev,
 	       val | BIT(vf_idx));
 }
 
-static void
-sriov_nbif_v7_10_enable_pci_atomic_request(struct amdgpu_device *adev)
-{
-	u16 val;
-	int pos;
-
-	pos = pci_find_capability(adev->pdev, PCI_CAP_ID_EXP);
-	if (!pos) {
-		dev_err(adev->dev, "SR-IOV: PCIE capability not found\n");
-		return;
-	}
-
-	pci_read_config_word(adev->pdev, pos + PCI_EXP_DEVCTL2, &val);
-	val |= PCI_EXP_DEVCTL2_ATOMIC_REQ;
-	pci_write_config_word(adev->pdev, pos + PCI_EXP_DEVCTL2, val);
-}
-
 static void sriov_nbif_v7_10_disable_vf_flr(struct amdgpu_device *adev)
 {
 	u32 val;
@@ -386,8 +369,6 @@ const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
 		sriov_nbif_v7_10_enable_vf_access_mmio_over_512k,
 	.enable_vf_reg_write_access =
 		sriov_nbif_v7_10_enable_vf_reg_write_access,
-	.enable_pci_atomic_request =
-		sriov_nbif_v7_10_enable_pci_atomic_request,
 	.disable_vf_flr = sriov_nbif_v7_10_disable_vf_flr,
 	.mailbox_irq_enable = sriov_nbif_v7_10_mailbox_irq_enable,
 	.mailbox_get_index = sriov_nbif_v7_10_mailbox_get_index,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 6f7c2bff149a..1406784a7b64 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -246,15 +246,6 @@ sriov_vfmgr_enable_vf_reg_write_access(struct amdgpu_device *adev,
 		sriov->nbio_funcs->enable_vf_reg_write_access(adev, vf_idx);
 }
 
-static void
-sriov_vfmgr_enable_pci_atomic_request(struct amdgpu_device *adev)
-{
-	struct amdgpu_sriov *sriov = adev->sriov;
-
-	if (sriov->nbio_funcs->enable_pci_atomic_request)
-		sriov->nbio_funcs->enable_pci_atomic_request(adev);
-}
-
 static void sriov_vfmgr_disable_vf_flr(struct amdgpu_device *adev)
 {
 	struct amdgpu_sriov *sriov = adev->sriov;
@@ -1389,7 +1380,6 @@ static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
 
 	sriov_vfmgr_enable_func_doorbell_access(adev, true);
 	sriov_vfmgr_assign_multi_media_doorbell(adev);
-	sriov_vfmgr_enable_pci_atomic_request(adev);
 	sriov_vfmgr_enable_vf_access_mmio_over_512k(adev);
 	sriov_vfmgr_disable_vf_flr(adev);
 
-- 
2.34.1

