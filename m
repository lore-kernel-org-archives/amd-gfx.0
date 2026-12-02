Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF1F606A681
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 11:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VTLetgzH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17CC4112120;
	Wed,  2 Dec 2026 11:31:13 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012058.outbound.protection.outlook.com
 [40.93.195.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BAC1112128
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 11:31:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+xY7sn/7SdF6ncMumotETHgbRO4gYN2Wpf/un56TyrRmwAi5zAcfOw+3ouxde7fEmn2Tlxgv9T+ctxLHjeJlqTikyNH0GCxuFsSkB4rb3QYdbk+zoUc4DP6NDHWbN252KiwN7w8HdnZ4BhmDa+9VV9L/2L+2HGtVKctVu+2LRwcE4dRj0JNffH02wO0dHdlxKAxPbK+chqJVTELlcvK3In+81iUbEmkq4Dr/HnLJ5IMP3P/JjOzNZw46XNYwNAuCisuXt7dhZKeKB2ifblSuYq/gE5zXKP38DFay47QEccXR4IWAqH8d/jQii60vl8hkjwKuH4Q9fuE7dOK8mBHOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xL34jH2C5nOz5EpzZxxW8/4n3zCdV2K2DxjQ7Mg9QSM=;
 b=LmyOxd9llxcHZ1wW5IES2K9Q8eOWsgc8VU63KyuQWQHGNWJAaJYl2JDZEaJlILgj6bgn6lrbi4ThBhpag/mSfbf5Zz1yEAmVRbuRWD2G8iNj5iMQlpvx4OyZwRB4nUp8eIGZVwYsi/kIm5ulDxvTjB4NJRzGQVzYo09Z6gmeI8c1U/Aszb3BJJ4rh8WVWR/dJjUhs6RJ4Q8lgH6kYLdZgaXONg+G264TwrSv/BCyOFv+df3JZEr6WEouQok+mIqFArncQAxKgdyHyTeA3uoHa0OYDpsPPHZX8FvANRHZy5Pt+YLJ9I3AGjCm5hKqoUtMoBUeGX0lhKKsyK94tTGbeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xL34jH2C5nOz5EpzZxxW8/4n3zCdV2K2DxjQ7Mg9QSM=;
 b=VTLetgzHQoOLx3BusJcgjOF/e2L93NaU9Jv5Vg81UyOzL+dGO03wIY27VMe2Hu/wJZRsqw76LZ8Ks58SJhRVU4YD2HPmmLwpVGWQ/HrONiHG82rhro6ZeTKEQQQIDDy7P/qbxnYslQa+yzAI7nGC1cXe+u2SWTVGKVWKppE1wlQ=
Received: from DS7P220CA0112.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25d::9) by
 CH0PR12MB8531.namprd12.prod.outlook.com (2603:10b6:610:181::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 11:30:58 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:8:25d:cafe::56) by DS7P220CA0112.outlook.office365.com
 (2603:10b6:8:25d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 11:30:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 11:30:57 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:30:55 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>, Sunil Khatri <sunil.khatri@amd.com>
Subject: [PATCH] drm/amdgpu: Report SPM VMID root BO reservation failure
Date: Wed, 2 Dec 2026 17:00:36 +0530
Message-ID: <20261202113037.1806655-1-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|CH0PR12MB8531:EE_
X-MS-Office365-Filtering-Correlation-Id: a0ad836b-56cc-40c5-ec9a-08df5067bc34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|10067099003|11063799006|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|18002099003;
X-Microsoft-Antispam-Message-Info: wnCM9ppSQU/9+uclTZAo3vSC8w4i17hpOibsi7isAyXUhI1BI/OGKK+RAcQVqf2Df4F6VhG+DTHprvMHDgwu34IUjFLnbjJSXv0zWlvXZcu6hhYbCdqsXGsSdGzpc+fZdPQjQ3O2Lr1GR5l1SpEndd+XlF2SgjdfxyUHZc765HHsjCLGGMX6NDCzc4uN01heyFvB6lAbOpTkWNOXOHm84O+iYo6ezLzEgtVkm4z/VEyWKK4cBt6VR1dDzDUUmqTso+8kg9Z9F9v7tRdyLWepwnjPE7zCILqeR/F2eGH1UE3J9RNssgQCXjI63dfbs1HYEAD8ZDSq146eIj3P8Z6aP3pau+Vl3S7LrxzLavIwO+OmRT7De41syEnHHcvTNQslBQZ3R3QJb9v4LHqr3722HpMj4VpzSTOuyFnBFZ54gtG7r/Y5PjWHeRje8ELqyDvBGCZenUQ0okp3ZhaV6481Gzgq1zEJfO+3va/i5jHq0a0n/dp5KfQ6cqyb2uD6iDPe+OzZgwip3WRRIw7Hyi4DX64f5kNfA6dWoOMtcPEVtgw+uuioZOIn7KOECZsnwuwyIfj9g+y4Ndt/dFCGfr93GDPirra3v847QcXODnSe7bwAKWU7CSvpFPAzrz0YkI7NJDHxo5LLL1i4X9MO2aeja1cBpxOIAIKFGEdEjd8O0Hot3f9u5HMXr0PKq96uuGFJaIWAWKHcY4C4HB3PDnoVHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(10067099003)(11063799006)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VJHA/sWFjvhcTk7eNw2bEK6JbHzIa0Rj1ulZqaUf9GURIILUkxWM89LyrJFXUWB7ZNp83JGFpu4lYtWjPo/E0fUUn+YLrMxRcG5jyx5NuJ3sq06otUxEXZYZyFv/3ISv9+YsVjQNhHGfAjZ/tUrUuZCVxG2wbwzmYJjcVoe/IpRiBGsxJmoDhBLE1YjOXOn48VDTReqm24k63k4AGiODDBxazp41572DJGR0JSmoky9iASXnQ6HLIfCYpw7x7faWoYFKBW8ZIeBYrfpoybiQtD6ArER7fG1SiK5ohsV/BgIJgqUlKn2hBCcZuVv58bZ3y002veVoyIZl3yR2p8lomgOBoMxE90/iyzeIBqRYl2tlJ3K1qoam5kfzgTQ1lByBZjPkcbu0L1xuy04DWFrLjb6pmADViSZ8mUexj8u3ZiNmGu1ZdGZsEisF7yYXx8+v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:30:57.8592 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0ad836b-56cc-40c5-ec9a-08df5067bc34
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8531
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

The reserve ioctl can report success even when it fails to lock the root
page table. The SPM VMID is then reserved without being bound to the
process's page tables.

Lock the root BO first and return the error if locking fails. Reserve
and bind the SPM VMID while that lock is held.

Fixes: ba56c52af8fd ("drm/amdgpu: bind the SPM VMID's page table to the reserving VM")
Cc: Sunil Khatri <sunil.khatri@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 19177ff37ac8..8eb5f28bca7d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3051,11 +3051,15 @@ int amdgpu_vm_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		int r;
 
 		/* We only have requirement to reserve vmid from gfxhub */
+		r = amdgpu_bo_reserve(vm->root.bo, true);
+		if (r)
+			return r;
+
 		r = amdgpu_vmid_alloc_spm(adev, vm, AMDGPU_GFXHUB(0));
-		if (!r && !amdgpu_bo_reserve(vm->root.bo, true)) {
+		if (!r)
 			amdgpu_vm_spm_update(adev, vm);
-			amdgpu_bo_unreserve(vm->root.bo);
-		}
+
+		amdgpu_bo_unreserve(vm->root.bo);
 		return r;
 	}
 	case AMDGPU_VM_OP_UNRESERVE_VMID: {
-- 
2.34.1

