Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876D1606A325
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K0XXHHRj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25BBC10ECFB;
	Mon, 30 Nov 2026 08:30:56 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012047.outbound.protection.outlook.com [52.101.48.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E857B10E193
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HOzIJxw3L31qr3SbASdNiW8PDMOFZql6PrBW/IIq506R1DB+ph26sQD54yYk/VeMPPsBDmktd/YRBEcgSUZZajYbdnw/Vui1PrUu9TZFjWKe0K/gP5kZgX6HVMAcjubfOARE64UjZpJzgof+iw0H5hF6CMtVHqpwCbt5ul8zpeewC2p5/yrzTZ6F7jm4giAJk0Ux8hxLyCtGrBRz3NhJujPbKqcW5R/Tlq4Utz69DNhhQZRPgoOsIR5GE3xOoGzJ8Q+6cUxOjLTfUculTDrgxtP4j/88FfQcQT9ICC+YHVqNWJhDJyp2QYSdz+yILpyTVlV3gG/NAA1eC9DZXs+FPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pfYj9fAuqEzmI3IIIgsjNLJVXDyOPGnXETE8YSveUYY=;
 b=pGf+B+PGwvbuKD0w+Zkp9A4xTl2f1xgoK4KlTe9OfB1uIM8Nc9M3gulWrFfHBc4avV3xivxNOqN7a8vd7CcgP1uy8fss5gETQX4OpOdUz/mZ8oiAMbmvGGMa5keqo5L1kCbRHUpx0vOpcSLXkD75lemCnFwjWBiNRVnI0MzX6KjAB8tIc8zogS5csyzrExhmc1vHiUvAyv0qnp35f0aEKc+D2/YRiijR+6YLpzm2XbAjfGRxK1Ja0ZLTSHejo5LRYmNRTPs+ogCtjhpozCNv5eeaDjop7/259kcelPIlx9XrXBILyo+u/h8FwzqaQTXyknd9FFieiyKMcbUVbEN8sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pfYj9fAuqEzmI3IIIgsjNLJVXDyOPGnXETE8YSveUYY=;
 b=K0XXHHRjUg86IPcEb+EQX/i0ugUmLtqvvWUKOx1HrVtaWFZo5x3NsCKZo3XqCrq8QggzWJ6COKd6/RXpzsUHXg6l3Nzuszlx7jTptct+F18YnJA2sguGPuJW4BRTKRGbxaGyi10rb0cz32kIzl07bCJefwZYe/lN66TYUc8eyjY=
Received: from BN9PR03CA0618.namprd03.prod.outlook.com (2603:10b6:408:106::23)
 by BL3PR12MB6474.namprd12.prod.outlook.com (2603:10b6:208:3ba::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:30:40 +0000
Received: from BN3PEPF00022BCD.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::9) by BN9PR03CA0618.outlook.office365.com
 (2603:10b6:408:106::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 08:30:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCD.mail.protection.outlook.com (10.167.248.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:40 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:38 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 06/11] drm/amdgpu: Signal MEMORY_EXCEPTION EVENTFD
 notifications
Date: Mon, 30 Nov 2026 14:00:06 +0530
Message-ID: <20261130083011.1744608-7-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCD:EE_|BL3PR12MB6474:EE_
X-MS-Office365-Filtering-Correlation-Id: b4b416b0-ea90-430c-bae7-08df4ebc3771
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|18002099003|22082099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 7KURV5BVG20UEW0bZlYzERHV5Zg9OxkskHuNGy5n6gTyNh/AHFjBQNw8KylqKjOkynZgL0R8xl4Cvy6akCcoYVnGHOC9vFF4W5ym7eQJ+9muhxf/7I82nMnHF7zvxzihL9gg2imolozbBZK21N4ogGLwWu+t1KNLV7JWJ+0AsRQxJsgpy/Ob7Od2l/7CPDV5tpBeyQRpbJx3zw46Apj+R2QhbOOK33rtr8NNTxDN4Jbvflrru/kYzkO8leUFTKF354uBW+on5gHbfTzJEm5ACl5z7gNt+4AtgOk/nDqJVLn2nnS1iLK9+qQnd0mLbq/Z1Q6G4DauyV0pOe7Cjbhptnl0kIqbKy38goAly+XqMxlM2WThp6bAne1zDPtrZ3MHEQ/RsZO9jHK8+fP6fxwvu99J05Wycbyeo6Sln+znKO/xgxnOpPGfvugD2yUVqN+ujg637cOKCLwd7Q9smOAmw2SaXO834RR74r1LW9gjDT7RqxVPfLNGj2RJnCPvR5S1kNp3PpKhGQBs6MzXOOsOvH6TimeAkQLRS3rt6lSxrXbEGDyUfmQEnYCOaJxVfjkZO4aYeRDITcGO7nMFSgqypM6LPDET/K/d4HpaASh552xxBMA+Df8BR94i1/AJ5ERj8jUPVkpSrVJEOAzyfG5WLB4eIGXt6cZBQvfqkdH+Dk5IkQ2uJ05xQs7x9wIcqKqNdqu5SQuY8ECAwPKLsnnRvg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XILfTMVo2L/8OBXcdZvwjifMIrKWxd5qkgE7+BaNnoPP56Jp/6GxOJT2+4kVKSjBHGmlFypikPbvTsDWG9VDdv9nnjj1dZ7SXgwPdqjYq9SPdY+y2qa0tge+Pab+Ur89WvZ8Un/0CTfxvRyc9HTfNY9wQfbFQkCO3YzUhWuYWbaKfmT7dGDx5pEmC/HBjEuszuo1BcqM0YhvkWoTbetgG0nlhiDvfTPHLnS2tSvJSoOJEif/GaIiB9MKm7r0fi2S0XxLVFvWOAQ2WZUIWz1nVRtUE9/btlGALlEDMcHdGHCzMmsLRLk90nwjw/fuKjJfAJzL7g5GV4vGq9i3d/o1EJu6TvzyDNZhYlMrM7SD80yolLVBN7rZlLTODilTXWY79+k5oiy2FSSliJGwa6P2l5sSLw3c0U1tNV2wpFue2/Kw65kflHuy+Xgy3Pc6uigG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:40.0484 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4b416b0-ea90-430c-bae7-08df4ebc3771
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6474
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

Signal MEMORY_EXCEPTION EVENTFD subscriptions when a GPUVM fault is
recorded for a DRM PASID.

The PASID ownership mapping now resolves the DRM file-private object
directly, allowing the fault path to notify only the process which owns
the faulting address space.

Perform the notification from amdgpu_vm_update_fault_cache(), as part of
the existing PASID-locked fault handling. This avoids taking sleeping
locks or walking the DRM file list from interrupt context.

MEMORY_EXCEPTION is process-scoped and does not use a queue object.

EVENTFD remains notification-only. Fault details continue to be
available through the corresponding WAIT_EVENT and fault-query paths.

Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 96603f6a80c0..27a6a2c3540f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3420,6 +3420,9 @@ void amdgpu_vm_update_fault_cache(struct amdgpu_device *adev,
 		} else {
 			WARN_ONCE(1, "Invalid vmhub %u\n", vmhub);
 		}
+
+		amdgpu_eventfd_signal(&fpriv->eventfd_mgr,
+				      DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION, NULL);
 	}
 	amdgpu_pasid_unlock(flags);
 }
-- 
2.34.1

