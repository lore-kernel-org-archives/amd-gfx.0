Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389A5606A333
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 06:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Fp1AsKKd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1ACC10E259;
	Wed, 23 Dec 2026 06:45:13 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013032.outbound.protection.outlook.com
 [40.107.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADD9010E259
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 06:45:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UWoCQvcUN5+N1nqj84/7jbthH7QvjnavD4YcozjyZA2he/xxXsW/xRdnBBhYm2TrHHbaS15ptKrgCmVBCN2bkA7iaZhcBmHljaAfWBucT3t+Fedqhw+riO76OpoK3CcLfUgRwNIWe1Pqfsyrumol0R2++7SQKYeS12QQbPN7KQCYW9NodXFMP/pkW0adDJ9Ci9pMqaEydj5q+tivwADWl7d6Cp4a/7vEJ10lgZqxuuTswAyYC5lyx920oJjNhMlKStE2F63YL2TBxmZg9Z2GwO70nlQ9IOfRI+WydsYrC3xzeeYi9MvypzpyoFOnEFnSLeU4H7MaPCjAvpKnCOxd+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6GqVgY6W0vUYAW773sA43Dsb67G0yGUcSfXZQD9qOWE=;
 b=FCwpLjYLUFsSNVtzlkLKB+CzBVQKsLSn+NGzl8mR2vJ+/7H84FXGHmxUp5mT7sHHlc+9caMIE60yOQ4rBeyGV2O2eswT3h3TEMJmOAnSpTikXdx77B7yR4bYuyvRDxoi12Pv+mYLanXY1Rz8mMBWE3ubQkEdlBJTWpVuhiZnDlbkt+/cTXwp52SetxKJ9mld/i/SdXFaNnlqS/OAPksjVWecwvRfnz5QmJDZYQQKSE7puFTuJJDBHjLsYWv7ZghEYmFIaXe7qeRkKzxigurNBPo1R5nqncrO8gUkc5HQSrm8uwSVRwBFb65/e71TdK/eBsNxbemgixAfRrLl4IGGdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6GqVgY6W0vUYAW773sA43Dsb67G0yGUcSfXZQD9qOWE=;
 b=Fp1AsKKdw9+R0vpH2QzW3mbaTsbHYk+aZh9yIU3Xj/31YX47+Ljk/xEvI8X7kHAUm0/dVvCHRbVLdgWqs2+qn70d7Ztd9Csp9MisT20ogfPGai4uAULi7XPvW5E4vu1dVMHK09BPgqdVM9fzd2MsJDTcUn/Ez7WFTOmhpFNnpaA=
Received: from CH2PR18CA0047.namprd18.prod.outlook.com (2603:10b6:610:55::27)
 by PH0PR12MB7907.namprd12.prod.outlook.com (2603:10b6:510:28d::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:45:01 +0000
Received: from DS4PEPF000001BE.namprd21.prod.outlook.com
 (2603:10b6:610:55:cafe::53) by CH2PR18CA0047.outlook.office365.com
 (2603:10b6:610:55::27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Wed, 23 Dec 2026 06:45:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS4PEPF000001BE.mail.protection.outlook.com (10.167.23.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Wed, 23 Dec 2026 06:44:59 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 00:44:59 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 22:44:59 -0800
Received: from victor-aws2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 00:44:57 -0600
From: Victor Zhao <Victor.Zhao@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Lijo.Lazar@amd.com>,
 <christian.koenig@amd.com>
CC: <Zhigang.Luo@amd.com>, Victor Zhao <Victor.Zhao@amd.com>
Subject: [PATCH] drm/amdgpu: write the VMID0 PDB0 entries directly
Date: Wed, 23 Dec 2026 14:44:49 +0800
Message-ID: <20261223064449.2881345-1-Victor.Zhao@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BE:EE_|PH0PR12MB7907:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b599bef-2bdf-4d6c-3cb5-08df60c043f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|261009223027099003|10067099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: 6ER8yY6s2Ip6PwR06PizlC1iQ3lNasQrLTNxXTLe3uAlqdrw6tkS73zqRB0lNbtVHj3ZuTkx5T6S9EALq99agAGk5UPd7+hyJvwKnJhUW+993cKfFbK+A/Fe2IvotZdbzv/6dMzTSx5ls+uF9itJRijEx2PCM+dmHftxEgaR4Qo0aOVUq0372ViO0a2tjK08h9ZrPmvLGSYDIGRnkj2pyl4aT7ZEIHUbgoaC8Mjjh9SKEM3qpJSIDVpukKiyRPGDaI3n3lTucRV9+ipD8WMj/owvJanv3dL6gzR9nlRzTAdPha8m6t50wgIlyMM3MJI/G5OVsBvjjTntY3Inltmx4d4BKjn3Ji+yjx8ibUjl3i/Zj7OlM1zlKNpRgt4Oc9rhcEXqWBeEFPDZujjcfgZCBjEWksDmj8G7WLL6EKvsdteNvScdTfn8G7bBkPwVHes9tlQf0PsaQO+q/ignk2Z+84P6t9imF11H9OauwJERyVhu7V17RLP9qBUlPNce82ClqwNMZVVxHvK7g3eguuPy4czk3UDDgNNUz3YB4axTGDG4slWUMg+TLLMn7BR9LP9IP0p7zbAT8yu/XLn/XWg+DwIlzD3UP7bgOOTdyR5yfVa0fusCJH6slG78dY0VzjhwzFLfYzLfbqdJmSW9mNlaJ6gHLmr62hGI4pktHXfe74XtHvhg8IO1yc6h8rLytrPpCSGtSk8KCVlgfEuaptpqNg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003)(10067099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: neDa/fE2nVzPTYcd1/4BuaX4NGhE570G3GhVJiPr5HrBn3Z2+FrW4X0MWvF4+EB7HvyFwWwH4WsXXo4WSppvxyxStrbWBGDTfog/z2OeYnfa3m1DnwUs2/4fKM8zt8GerXIqaFLdvpn91fPZB+wk5AJgHXRpxF5tMNyvtxguMlG99BwIXBqZq/7ZZvI9sYkEQoHVYbc+cAGySttzjAPBGD8vKwFd3wUbWL0ErelXaoC3e7xuGqsmWjC+39Ds2CxUG7Yqp+rPhmXXJY4ExYx1LeUNLkDGHHSMP+JW7DuWxQLSduCk3oOWye7uC75oTr+rJNGrZgXIuUMz6ENF/F0I5Jtq4z7EnA5Cstf3PxUrPMF6E9iSJBNTXdsmL2DYe1lZXbY3jDC7PGiL3YSgUUWZuS3ZWwTfaL1tfHWJwqVCjLd3n+9Vo9dKSaUZnf85BiwT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:44:59.9244 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b599bef-2bdf-4d6c-3cb5-08df60c043f9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BE.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7907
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 7a904a97c410 ("drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde")
routes amdgpu_gmc_init_pdb0() through get_vm_pde() with level
AMDGPU_VM_PDB0 so SPM gets the SYSTEM bit.

get_vm_pde(AMDGPU_VM_PDB0) encodes the PDB0 *level of a VM page table*.
With translate_further, GFX 9 clears PDE_PTE on huge-page entries and
sets TF on PTB pointers at that level. The table filled here is the
*root* of the VMID0 sysvm (depth 1): VRAM entries must keep PDE_PTE as
leaf PTEs, and the GART entry must be a normal PDE without TF. Those VM
PDB0 encodings do not apply, so using the helper corrupts the root.

On GC 9.4.x that yields VMID0 faults and KIQ init failure:

  [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:0 pasid:0)
  ring kiq_0.2.1.0 test failed (-110)
  hw_init of IP block <gfx_v9_4_3> failed -110

GC 9.4.4 SR-IOV VFs enable PDB0 for XGMI migrate and fail to probe.
GFX 12.1 leaves PDB0 flags alone under translate_further, so A+A was
unaffected by the bad encoding; only the SYSTEM bit was needed there.

Write the entries directly with the GART PTB physical address, set
SYSTEM for SPM explicitly, and resolve the GART BO after drm_dev_enter().

Fixes: 7a904a97c410 ("drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde")
Signed-off-by: Victor Zhao <Victor.Zhao@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 28 ++++++++++---------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 20b623c5aeabb..9066e6ccb17a7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -1275,17 +1275,21 @@ void amdgpu_gmc_init_pdb0(struct amdgpu_device *adev)
 	u64 vram_size = adev->gmc.xgmi.node_segment_size * adev->gmc.xgmi.num_physical_nodes;
 	u64 pde0_page_size = (1ULL<<adev->gmc.vmid0_page_table_block_size)<<21;
 	u64 vram_addr, vram_end;
-	u64 pde_addr, pde_flags;
+	u64 spm_flag = amdgpu_virt_vram_is_spm(adev) ? AMDGPU_PTE_SYSTEM : 0;
+	u64 gart_ptb_gpu_pa;
 	int idx;
 
 	if (!drm_dev_enter(adev_to_drm(adev), &idx))
 		return;
 
+	gart_ptb_gpu_pa = amdgpu_gmc_vram_pa(adev, adev->gart.bo);
+
 	flags |= AMDGPU_PTE_VALID | AMDGPU_PTE_READABLE;
 	flags |= AMDGPU_PTE_WRITEABLE;
 	flags |= AMDGPU_PTE_SNOOPED;
 	flags |= AMDGPU_PTE_FRAG((adev->gmc.vmid0_page_table_block_size + 9*1));
 	flags |= AMDGPU_PDE_PTE_FLAG(adev);
+	flags |= spm_flag;
 
 	vram_addr = adev->vm_manager.vram_base_offset;
 	if (!amdgpu_virt_xgmi_migrate_enabled(adev))
@@ -1293,29 +1297,19 @@ void amdgpu_gmc_init_pdb0(struct amdgpu_device *adev)
 	vram_end = vram_addr + vram_size;
 
 	/* The first n PDE0 entries are used as PTE,
-	 * pointing to vram. PDE_PTE already holds a physical address, so
-	 * get_vm_pde() skips translation and sets S for SPM.
+	 * pointing to vram
 	 */
-	for (i = 0; vram_addr < vram_end; i++, vram_addr += pde0_page_size) {
-		pde_addr = vram_addr;
-		pde_flags = flags;
-		amdgpu_gmc_get_vm_pde(adev, AMDGPU_VM_PDB0, &pde_addr, &pde_flags);
-		amdgpu_gmc_set_pte_pde(adev, adev->gmc.ptr_pdb0, i, pde_addr,
-				       pde_flags);
-	}
+	for (i = 0; vram_addr < vram_end; i++, vram_addr += pde0_page_size)
+		amdgpu_gmc_set_pte_pde(adev, adev->gmc.ptr_pdb0, i, vram_addr, flags);
 
 	/* The n+1'th PDE0 entry points to a huge
 	 * PTB who has more than 512 entries each
 	 * pointing to a 4K system page
 	 */
-	flags = AMDGPU_PTE_VALID;
+	flags = AMDGPU_PTE_VALID | spm_flag;
 	flags |= AMDGPU_PTE_SNOOPED | AMDGPU_PDE_BFS_FLAG(adev, 0);
-	/* MC address. get_vm_pde() translates it once and sets S for SPM.
-	 * Requires the GART PT to be 4K aligned.
-	 */
-	pde_addr = amdgpu_bo_gpu_offset(adev->gart.bo);
-	amdgpu_gmc_get_vm_pde(adev, AMDGPU_VM_PDB0, &pde_addr, &flags);
-	amdgpu_gmc_set_pte_pde(adev, adev->gmc.ptr_pdb0, i, pde_addr, flags);
+	/* Requires gart_ptb_gpu_pa to be 4K aligned */
+	amdgpu_gmc_set_pte_pde(adev, adev->gmc.ptr_pdb0, i, gart_ptb_gpu_pa, flags);
 	drm_dev_exit(idx);
 }
 
-- 
2.50.1

