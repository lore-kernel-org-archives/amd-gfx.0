Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92711606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Mxco3lTh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3270E112028;
	Wed,  2 Dec 2026 09:50:52 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013051.outbound.protection.outlook.com
 [40.93.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2048D112028
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G60aOvgzgVFIBL07Ta10jRf3WYhIHb+f/Mn55Dh3+wu9s1lJ5Os4MWu53KOhfFH9oGQV+qb0k/cSkzl68SINwy/FsBfv+AqINNJS0pN5ed8lWhlILMwNFJh5aAsP7lt5PIB7UPdrAp12oH9jBzh6TZNyxfQC4N/lg7lfh+E1F4Kr/VsuxkzSY4ZFLGRyFswNLioZzKxVq90+aXiBwOKC8eCDnLNp0dQrxi4Lts5FeIqCVu5IHTbog2YHQBE7YH2eA94bsqtpdIse41UA88+xhuHA0akKQsXrkjOR5QXmZfAcG68arQ8MTqwMs1N2gh/uKlaZiy6l5gWjZIHg6FJ27g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gJVgc4gtzN2joQePcd7Wf9Fk9yEMeZEPHfGogFKssYs=;
 b=mgFBu94SvfUw5ApLUZRvG3irE49rr+5Si5Z0Sp7tfWoqD+INWXh3HOYL2WhdweRN6Nm0hODKCilnn6+L2v8iMVPs41yZgksj4UBae5+7fVWY3iQr4xHn7nHQft+AhkAybxIi61VaKu09GKcfab44bOMKjssaHPDabmkXc6wvEOiwx10buNa9YDHZZPMw8w3EEz3VN//WqTUcsgrZJrUGgvxcPRHtYxNDvbrxq0TNS8a4pEWeBiFPqU8Q4nloqLvAe4NC8TY0/65d8zZsjTWtjzbYCNyCQceHZDnmv6FjFH2Dra//aRGDqWtt0xp+ydNDfeGiVj0FY6ItK+UUWSd3CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gJVgc4gtzN2joQePcd7Wf9Fk9yEMeZEPHfGogFKssYs=;
 b=Mxco3lThnDStKOV2OXz3Z6ocMyHl5oD7DsSTbIt4WD13YM6+vzCqUY2tq+VnvsfK64FCuRksZ58JE6OSYJF95EUg3oyTSGz5io03kqvWCfP7TYi+BlO4k2uJta0MdPnVTkH0yxLAfIwJKFutZdkcAkzUDhrKAY9aCHyPnw0Exk0=
Received: from CH5PR02CA0011.namprd02.prod.outlook.com (2603:10b6:610:1ed::28)
 by LY0PR12MB967422.namprd12.prod.outlook.com (2603:10b6:408:3bc::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:41 +0000
Received: from BN1PEPF0001854C.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::97) by CH5PR02CA0011.outlook.office365.com
 (2603:10b6:610:1ed::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001854C.mail.protection.outlook.com (10.167.248.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:41 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:40 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:33 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>
Subject: [PATCH v3 06/14] drm/amdgpu: Signal MEMORY_EXCEPTION EVENTFD
 notifications
Date: Wed, 2 Dec 2026 17:48:54 +0800
Message-ID: <20261202095013.4175988-7-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854C:EE_|LY0PR12MB967422:EE_
X-MS-Office365-Filtering-Correlation-Id: 085915ac-22bc-4d97-1bea-08df5059ba1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: MpH4LtnspV92lS8FBqmOQCRBmWCtUG72EneiwTQkD0km23e7dmA9R742JYYfaCW9uOVRGjGecwMdHGuNEgWAuo81pdpdSlQPz5GejKsytqfOjyKlE7ma0AW4IGINycVdXh5ITjGwUVkbI7NldHUnuWmm4Nv/gIaxm0Ror9D2A9fHb8kzj/7iw3VZSOGubsx7jgtaRj8Cv4dYniAo6k/bt2lP58p3oQZxO6wqypuZdlpciCy05Gv2NzATEQlgMcTijDaoCJvq0hOga/KAdK1IIaRVQZ/ZZ6BQE9su4RE+PTllC0c8aDSuTVyEygAFgiDAOzxKkpuAhQWf65sikeQMpRYpGtZwUu8p1X0OFhZGH9+ELVyBuRzI4/Wxk1+9oI70P1jL6TJM20cc/siPZndOWJkjlDqv+SFRJ+aO/mPjArGSSKnBkN5DIGYEkC3bZyl0u/Xuqkb9xidqPTqhh3f/4GurzjgLNAlelQs4mQMFjITXodOnBS+/TA/3dHNnjDXMBK93c/WvJbIDCsocyBlNsp8pIuB8Tb3bm9SQEJqaWjAiTjVhsMLDijHrQcsrgZSn4+ZM196MjK9nl8ycz2nLTddygb1qIWlDEq6fyl5E8EA3bIWMWmw7XBVplY87oumk/9aGQ4rsf2k0HdN2CeXcP1Ix1lgb0ohDEoOOeu6/3u2BBVDUHFtCSI+rAAYj2yFfJ1PCSvawHhVkVFbvu67C0g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Wfm5PvpsmnUQkV/pOCHy+iSk4wkJUMFgkOePfMDDkgnL4GnubujgjUV5zbOyfr7xWnXnVcbjUhpdTqB50dIejU1/75f2rJdmpfNNpsUm60Vkz6ZqpEOggq0Ji5giacPHiYNRl8PWOzm8VKmuRJKMZLSdHICQnQ53Sut969OjkNxIEMilm12pHUhxmD2+qtLjeY/dDTQWgMPOKL64o6sbrQaKxwOkfw8o8qK9Tg0pcKvAflisu4erliaoGTtso25J7Ts+wB+fKCWQG5YDm4ae7QotPxOFsVhqKSFtWoODNRHrjOsaRA/2jRIULHh3WGW4XCuUAB6B+R6sAsw/ERX3ZoGQmkOiArtVKzvP0Blub+VgamvwU5IQAtEsMzPwGJe6QdUmTapxdWh7dgybWIY42KSwhsPV1tiW2CpFJe22BFQ1ldUZk+gnb5SUusHbFUyO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:41.4311 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 085915ac-22bc-4d97-1bea-08df5059ba1e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB967422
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

