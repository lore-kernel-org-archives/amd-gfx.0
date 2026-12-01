Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E88606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HDA5kfI1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0672410E949;
	Tue,  1 Dec 2026 05:32:37 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012016.outbound.protection.outlook.com [52.101.53.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C53B10E1FA
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bX4icLFDQO87S6hjHhLQ7RkGESYIf14+kzlwaYHpsCeuxRERbvZoGfj9jXDhvy3Oj5bSU8LFryJXmu3QHIJekqAQHZbFSSCSZtN8xhGPdrJXhrbd706Vf/fAyOJqBTUQ5/WtkymcLPE4Y7jIHxfU3Z7RYfkYdMKemWDKqSb1v8Ak1fYlYxZzsDG86vXkEK+QbiLGnQQm8ikQ7Sm8iLMrWTauFcsJlaGxAo1mA9qr5K9iMkFSUJp+EVgQdx2kwkEeLDSWPhSqj/MdRU6HreFL5+E+pHYfHfrA822ZvvbbXqbBRa9zySwWrfn1rQpBQz7/ONSAm7t0AAN2qZlA8L566w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gJVgc4gtzN2joQePcd7Wf9Fk9yEMeZEPHfGogFKssYs=;
 b=H0Xt/HhkuYRn2R/UccJF+DWHEb7YLiQkFiEuaZb0y7yh5FCA4HLjqWI+cmMnFsFEjyRkc19NQlsiSCZ9nf/fee6iqFeOTRiy4U9L/B9pszL7755IzeAaxUk+CtID8nhPXpkGVwnQQudLAPB+CK6bGYbKLtrn/Lg7OUvpCO4reVLv3+K8lCmgmCHBc4grtgWoSI/kR36SH18JWkFz/WPChLRebezexclDGcVbZ/t5s+OmLizS641gyRYEkPL6HXr6dZA2P2cDNoE5D6NFXBqQyYfZmrnDpsugJZMBd45WhXjpcmK9j8vdmEHel3kXo57UtZomGeerZeuBVFYeXmz+1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gJVgc4gtzN2joQePcd7Wf9Fk9yEMeZEPHfGogFKssYs=;
 b=HDA5kfI15bQINW9bLBx6i3xNRUFaVw6urratQqsWlQaLid2l50KlDxCo82gvkIyw2iJfqy3jrRQJiUuLXhG1UcAzH1CTXQoTmKXIcBqWURDJWsl42zcgTp2ZRC98Q4zYSvJqWKweYuCYP5hhnhEJbIz5xcLDmJffQYUkAE+/ohk=
Received: from PH3PEPF000040A8.namprd05.prod.outlook.com (2603:10b6:518:1::4a)
 by DS0PR12MB7584.namprd12.prod.outlook.com (2603:10b6:8:13b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 05:32:22 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2a01:111:f403:c902::c) by PH3PEPF000040A8.outlook.office365.com
 (2603:1036:903:49::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:21 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:20 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:14 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>
Subject: [PATCH v2 06/11] drm/amdgpu: Signal MEMORY_EXCEPTION EVENTFD
 notifications
Date: Tue, 1 Dec 2026 13:30:49 +0800
Message-ID: <20261201053159.2550315-7-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|DS0PR12MB7584:EE_
X-MS-Office365-Filtering-Correlation-Id: 16f35d44-c85f-4db6-3b2b-08df4f6c78eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|261028144727099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: IPQeQ6FxTfss0gvZMMU8ubV1VGfHOrz4I1+XuNHuJxuqTjcMsSjx40CpApP7HVoYH5cz9uOUcnN/MaKrJPz0WBdqdGTwJyfR3FYuXNZE33PL4BdIjXFUTKOFIlx7CD5H1iDxvyaDFolkjMrKwjD3wkmACru7WTSRK+XBgf+pJAXtIiULMn7ipsf+oFSSNCgyDSq81C7p7itdvhNahxiq/D/aBPjo2hmBrxkEbgtkndOnQlFwCkgMPeNpJKY3G8mwK1yaV01B2jmxK5zmq6PX5RVsTMOO3uBKisi/xWt7VSr96aUDGtv+PcD2SIDddADHjqRjjocIV11CgcNF3K0J3y5ht81EZ2jr/abQ2ynSrwaImbKN5K5lNClVKu8PcQYWg2AbRjDgx/WOprlAaxYzWp5ANDIKVjNWhSlvvDVxVeS7ApWtIaVxdG6NRtDVP4tJQEmcE0mS9jgyP8bvb4R4bWoui+b7oLqdl4I1vVCQvXGT1XpSt1ksZTqblyI9h1Jd0aq0lVI/u9xLrrWYNBb2Lp8dvCyv7agakO92JJIlGNatgBkwohfMhtK6WB6JvwEejGe6C3QB6PX+yEpdstjzTbYjuAk1kZlCTFKtlP4P5xvHZ6HrMqbD0GURTRwr90lPPdyTgA+YzEdgIskWiYpwjrBYym/Bw0hZGMLX6AhMM8fptAC3s+f7v8Mr6WS+kjB3405QLd1LYgt4aoikwszEyw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iz8irT6CffH3dEYB9G2wl5Sr98sGR+6UgbduhFZZqlTAw1sJ7Q2ZXyg0wjeze6DgEIb8kWX7h8cvwSECZVbo2fixOegq1juKTUM+Tg0lO4ORtXZ8YhafbsbjWTksk8ERZdTCJA7N3ETv1CQm409sZ6x9Ciiu/TAqlHQx59Xc90DWST5X52W93IAlAtMEaEVE3C6fiAhRpy3RDLl6TfTNX0lo5HBGYP7zsVu1K8mycHABrZyQssKpqGhTxFn8o7u+gODzHk7gq7JiZUDZqUlRVS3BL/PA0vMKlC1JDpfyN5MaH20KuemKCQaQInYl8VaCmLoAgM3ngmDfFWE+uuRA89StLTOQW1VAlgs0huE7nBv1asQSJ0bIsTcNRWPqrb2rNU+zp//YhRcPoa2vKRHzxadGJ2OpAPbCgycK7mJM4CnemoSuHbhKEdG8pDeo3NP6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:21.2613 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16f35d44-c85f-4db6-3b2b-08df4f6c78eb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7584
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

From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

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
2.50.1

