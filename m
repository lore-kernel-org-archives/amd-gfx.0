Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FDA606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PnHPyqmN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 974E710E98A;
	Tue, 22 Dec 2026 09:06:47 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010040.outbound.protection.outlook.com [52.101.201.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 340C010E0A0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uzkV+4VtZVX/fKnc1Xi6gA/uKA7ezQlwc5trHsifyFquw3JE17imDMmvHfWqg/k184YVKWwoF6FuP9DPOBJCbo3H+wNMzXr2ccGWjyIQ13u3yB0xNkzbykFxtYp5sei+GUowUQ71hXYxUuWezRcrm1dEVim/9NfN+F7yr6fXGmJUEPXpjiJaiPFTfEMMCSNY2j5Q86hXPS/Eie86sgN4NZFyiFKWROlwdmge4OWvkCCUtGDiQf4gIZeG66ywdOg603jJd2vtEoCsWoJiD/7XDcmfbEzCoXB5aHyr5pWI5/PWbKpUNRmo+LK4tM945Aud+mS7uhjjOOJBn5t4hXw1BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0RnhZ21tIJzYuB24Gee8AEnoRNcsP4zvaKKBzdLv8uo=;
 b=FmGrlCGitmu6bXrODIJIZV4tZ/wc/wxZlVTb+wYb/tda4yXaqVxb3it2uWftlB6GVXRQa7LyvpJ88yOQedO0ae8RsasHs1qWujdkWzJ6GHcrSObJF1v16s3WCtoAJGihGkpi/mGtsdQJdNp5bIIXI8UFnNyZm2GTaPWcu5DTCkwmoZn5vJPWATnQqa5OGpWxHD4dtssJ8TLS9DyevS7g2Y2A016BTqq+5+aWMXKnqqSIPcL6BPwnVOXhtgmNPZP7WwVVczgHdpEbKVExGzrWQjp8OfVN5jge+DmXuHPJPd5bPpT7d3cT106TAjVkRtVBb+b2imxpzo3Z+ORCilEsWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0RnhZ21tIJzYuB24Gee8AEnoRNcsP4zvaKKBzdLv8uo=;
 b=PnHPyqmNzmezzzVLvJV09iqE80GnrO3yUeKksT2xNnFQDVlGsXvXdnc/oUYtRpHYcgrJL0B/IlvUW2QIUmIVms5XoszxzbvuByPNeYn7E07TOVp5p/vXlenvkWBSfALZN4f2yikwBhcaoe6/iJ328r12Dm/O/YpWY7W4s6x9WxE=
Received: from BL1PR13CA0213.namprd13.prod.outlook.com (2603:10b6:208:2bf::8)
 by AT6PR12MB484643.namprd12.prod.outlook.com (2603:10b6:170:111::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 09:06:38 +0000
Received: from BN3PEPF00022BBC.namprd04.prod.outlook.com
 (2603:10b6:208:2bf:cafe::29) by BL1PR13CA0213.outlook.office365.com
 (2603:10b6:208:2bf::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 22
 Dec 2026 09:06:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BBC.mail.protection.outlook.com (10.167.248.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 09:06:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:36 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:35 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 01/11] drm/amdgpu/gfx: skip ring isolation callbacks during
 reset
Date: Tue, 22 Dec 2026 17:05:29 +0800
Message-ID: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBC:EE_|AT6PR12MB484643:EE_
X-MS-Office365-Filtering-Correlation-Id: d5335267-b2f5-4111-0da1-08df600ae28b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|56012099006|11063799006|18002099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: hRSChsUL6pH5UBeVpE5G1VFv0rSgZzaLadmF5iCQt46M8ZxM7827WJ3Upi23qr1eaiOtgewCXAPVJ1MaQyvkok5uY4inmr1t2kJ4SaYHZDQ228dtklW4FAUD6LU64jnR9g6erFwdP74feDrUvFw3R5fIWzs85sDJhHB5T2ge9HWKaRD68jY06vNRqAeiw3KnuoOFjT5nB3Lwst242ou9CkwEV5TUWfcBP175ebkOrvi3kK1Aw+s9Lx4vc4/cHsOBaxomOgY2GnrNp6cEkwDeWONmIKaIah75LtsP1IlLEZqIv67Gwe527MOuSCWrZY7Qt1AsghgfPu49yMtvL+4xxlRTtJuwBDD8ggtG0ICYWd9Q9T4+BCQrrTvSZBweG6c09GxyqdFzl3lGRNxvG1dGEemvfFF4RG4L4jDe/UQI0kTqRL0OzxS/MmlP4tVjRNT7WOlm1eh753S+EM6BGlOQBLeHCi8WcKFcNKnaA3ABE3n+Wths8zHTDko5ycDmItXe9xgFNs8NvLmei2s2Zv7tPf+/UXBCcglXkFiGy3DxNUcdX5gkRyn71ZiVaMAkb+EBl++3WezcXLTltAv0UWFSIPKcn9hPvPcvFf9s/LHmGFN/EZDxzC3UbtlRwmmUUsb4c5BH072+SKQnsO9IC6ZEAtRozfv//EeZ4MER/Nx9vTKJbTSGVXxhTbhPVeRYDux25ZB/EaeaizKbIIZ95in8pg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(18002099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nvEAh8BieAwob2i6QTyFeFMc03nwetW/IOyQDXOpKLFTEph5OMRlgnbLEz0k7qqDlptjKgyVzo2EQ6z0pjF2ycuNQNN+o3aS7nqLm8wg3emTWTAotA+hDm9ni7Wb//2TFhc/JSsIHb15gL2wB/6w8jx03rGD9khT8Li270AZoxcYP9rSCujjsoAEH0CFp4TRYgLpox8ZDFcZ68/Yk56Jg3znYt2OWOSTYMAujl56P8OSma/R8qsL+HZnvB6MurtykDXK3z8ccxZAm4fWxq9Om8c+KvF4V6K4EP+931meSV5qrQi1d23eY9OpNrv60R4QO9f/wAvvK9MCyX1SDi9kEo+s/FRJl92VA4fgAQkwTYcPUeT532/PH1Tz7SElx3/TUYicJze9uEPZT+OqgDtfSqKh2ZhbIgiXGrlNS1JNMF/Aop+Ilq8573wMZRQNqgip
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:37.6170 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5335267-b2f5-4111-0da1-08df600ae28b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB484643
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

Ring submissions during recovery can enter the isolation callbacks while
the reset-domain write lock is held. The callbacks can then wait for
userq_mutex while a user queue operation holding it waits for the reset
domain. Skip isolation handling in begin_use and end_use when the reset
domain is marked in reset.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c  | 8 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..fc8a1c1427e8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2942,6 +2942,11 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(struct amdgpu_ring *ring)
 	if (!adev->gfx.enable_cleaner_shader)
 		return;
 
+	/* Use the same reset decision through ring commit or undo. */
+	ring->skip_isolation_on_reset = amdgpu_in_reset(adev);
+	if (ring->skip_isolation_on_reset)
+		return;
+
 	if (ring->xcp_id == AMDGPU_XCP_NO_PARTITION)
 		idx = 0;
 	else
@@ -2982,6 +2987,9 @@ void amdgpu_gfx_enforce_isolation_ring_end_use(struct amdgpu_ring *ring)
 	if (!adev->gfx.enable_cleaner_shader)
 		return;
 
+	if (ring->skip_isolation_on_reset)
+		return;
+
 	if (ring->xcp_id == AMDGPU_XCP_NO_PARTITION)
 		idx = 0;
 	else
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index e29eb3f65d4c..b91a02d6eb75 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -351,6 +351,7 @@ struct amdgpu_ring {
 	 * ring. This value is updated based on the ring manipulation.
 	 */
 	int			count_dw;
+	bool			skip_isolation_on_reset;
 	uint64_t		gpu_addr;
 
 	/**
-- 
2.50.1

