Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45FA606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TTmSs/F+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AAB210FAF5;
	Tue, 15 Dec 2026 20:50:50 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011018.outbound.protection.outlook.com [52.101.52.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE7B910FAF5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:50:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yqvx8qX5UoohbrW9EY/4ksHe7fFBzics6ELiQeqhPWOkPDqX9Ku1rziDGhuV3PVB/p66r9py0gYbeixozgedACIK7SUGfS5+isuqWCJKg6MADl4B7iZtWQaJDAAMbl9G+5a1JKOy4nE5YzDNj7xhz4kLHFJ/mzlCE5qCZ0ebhzoBW9rWQQda/iIJNAXMJbNAWQ2+g/9aAdXdnrdXKClekrQNae/pzb9n9G26kVDFk5O1PxbT9tM0IbP3CfnUFtPcxq3w1W3mQH+mZFTJf8xCHZ8G0FxzXdgIKDKwd2f7G1wU2wewZkzbaah4eizI0VT3Jzm6k7Kh9sbgRIBMERglQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0J5x/wluWSWy+Zpjrm5rZKYCOeL7GFQ8fajzQPsy3GM=;
 b=HolIvJVp2vE76KvFA12UbYdyiJUirw1iOgbRZ2yY/X1iAEVLEXhN69+nLIHLqvCQQeENB8K8q83tBQ7GO/BpJpL3fAXgXnWcW3XzHi34k/xWe3/V8TtDpu8au1M1O1pMzLh5q+Un5+ILWsDnG/4TIwRUzx52IKzKGnDN7rtISczUxV43wTe6zre65lNxblnMqEkfGxzo8Hg/xCOeBF/da2mghiObjOos2w2OYPFd3DMfosacozkKSvV/M+OS3bdK8TlcC8yZUaXHOOz+x3Ly/DxjW6NOinnf51P/OUb2E7t7V8XLpLQasdwqaKVSrAqPXqQH51xsPSFrGAZX2Pp1Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0J5x/wluWSWy+Zpjrm5rZKYCOeL7GFQ8fajzQPsy3GM=;
 b=TTmSs/F+WHCHVWHWUfoWmG+rwtQu9DxiAPK9BrxfFpaPnngX98Pb6NpviRfXhwCSe1D46imD5uPSfF9huSWAzgcQermcEc8rRW2+jyzk/sM6xVVEg0AvQkNB1/EQdNA6jFWOjXyf4WA0TySBODRfhPeKMqBGdjKEdXLpNqKY2T8=
Received: from BN9PR03CA0306.namprd03.prod.outlook.com (2603:10b6:408:112::11)
 by SA1PR12MB8919.namprd12.prod.outlook.com (2603:10b6:806:38e::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 20:50:36 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:112:cafe::72) by BN9PR03CA0306.outlook.office365.com
 (2603:10b6:408:112::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 20:50:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 20:50:35 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 15 Dec 2026 14:50:31 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <siwei.he@amd.com>, <Amir.Shetaia@amd.com>, <Mukul.Joshi@amd.com>
Subject: [PATCH] drm/amdkfd: Reject write faults on GPU read-only SVM ranges
Date: Tue, 15 Dec 2026 15:50:03 -0500
Message-ID: <20261215205003.2256447-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|SA1PR12MB8919:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ce1dc38-2648-4370-7604-08df5aed118b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: I/qQvyojNc0Amy9U2ktC1uW5ervEPDNN7SvGsw72/6nMsHwCwyEtVBO0nvOeotwyBeo8+ibK4vdhXjh6hKUWckuGgMsjnY4ppE4ERpDIiHlHEv/xe46swb2F8AgUUdIVmx+aoPc3KqhquBhpepdndbM7IuByphUtkTs7ijJl11lVrDv7vHEEscPichdVt5FEm6nJ+cIzAEt6yg3EO1jZZUc0Rz/t4zuoXFniCc68kK6+gl6XHVEI32yNBrrYGfex1mZk8S62vlWCrQ50TC1HG+An/Sp4YAxrsZC67ZPSMs3ZsuLhK4QOhZlFfeBtbR4Fy0lVD0Dw3Ajw8PS0/we5A7qk9P6Jc2aXfQ+y1bKwFzOW6QvzOZi6t+XW3s/gw9EmTkSepBUS0LdkbZ9Ipo8su65gnmUU2usApoxiotL7nZu0xjoYIbZYyjuK4ZmVZ0OxWteaf5y2GbU6mJ24gW0wZ32xY29bQ2UNhqMWDMl2m0FU8zeco4xhuLYwlNP5mnXRlUS6wqElf7B1OwG4dM/apLLp7IAAQeDqhQQA6ATpsp6dySf5g0luWIML2BwILM+vyT3zYU8pPX0iYoh4TBlvlw5WYKGd4mdmp2hGtfnCrPmgIIAi2pxtQ6oIg0r+Qxp9KCq66XbbvDUmRsVnRUXb4hEWj7WZIb2zeKdQyDmj6v+OfotKxYY1kP7nOoTqWKPU
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7L7K4hgyec0EPvm4ICvrKKGm3ny0FjqfTMkJCzMtElnXQcEW54LgYornDzip8Axco+Z6cjesX7vRfotQJsMgbL5IhEnLa9eTXGCapmQ53lmOkeqVsJaDDHEHR+XDm3JeGaZ59H8vVlAVIFLOW33d/knm7Wl8L9CNrWMgA7g0UIV/MFCvs6kvoavxVGzACXnuNd3u6voVrcjmk89dTmDsd/v2ZPryXVhywwbNlnL5+9bE8Ny7EipSy/UtOwemZkwqFvp3GYaDMYFuEaUTUdmuh7DWBCWZ9ZbtnjY41xvsBe3zbqQpSVqcNZsbloEMdKWxGLdtBePrSrp2vS59eOu2xReqwIogZa9gyz2vjpJapiJ08NxR3DgtHxxS0Dht3VAhGII79ATWkcG7mTHVcHaEb/+966XLM/LSLxSiaBYJUqDF5tBcaZtXrDNxBenzvNHn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:50:35.7568 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ce1dc38-2648-4370-7604-08df5aed118b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8919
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

svm_range_restore_pages() checks CPU VMA permissions to determine
whether a GPU page fault is recoverable, but does not account for
KFD_IOCTL_SVM_FLAG_GPU_RO.

When the CPU VMA is writable but the SVM range is GPU read-only,
a GPU write fault is incorrectly considered recoverable. KFD
reinstalls the same read-only PTE and reports successful recovery,
causing the GPU to retry the write indefinitely.

Reject write faults on GPU read-only SVM ranges with -EPERM to
allow the existing non-recoverable fault handling path to report
the memory exception.

Signed-off-by: Siwei He <siwei.he@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6a..d0bd3235231b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3144,12 +3144,17 @@ svm_range_count_fault(struct kfd_node *node, struct kfd_process *p,
 }
 
 static bool
-svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
+svm_fault_allowed(struct vm_area_struct *vma, struct svm_range *prange,
+		  bool write_fault)
 {
 	unsigned long requested = VM_READ;
 
-	if (write_fault)
+	if (write_fault) {
+		if (prange->flags & KFD_IOCTL_SVM_FLAG_GPU_RO)
+			return false;
+
 		requested |= VM_WRITE;
+	}
 
 	pr_debug("requested 0x%lx, vma permission flags 0x%lx\n", requested,
 		vma->vm_flags);
@@ -3303,7 +3308,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 		goto out_unlock_range;
 	}
 
-	if (!svm_fault_allowed(vma, write_fault)) {
+	if (!svm_fault_allowed(vma, prange, write_fault)) {
 		pr_debug("fault addr 0x%llx no %s permission\n", addr,
 			write_fault ? "write" : "read");
 		r = -EPERM;
-- 
2.43.0

