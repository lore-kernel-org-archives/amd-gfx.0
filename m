Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2346606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qdAjgyw1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EF8E10E09C;
	Wed,  2 Dec 2026 15:52:23 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB96411235F
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwRW6F5ni17gaYbIGRYVmfhXJPAN9c52bOT1969bCO8NdTCip0qyYqUajTSvTsfFkmkT9L8ps5I4DJSWJKf/S+2pQylJD/zRRNwliCQI8knpF6NtnnFxalUrq6auQesmNJFtm1HcoNpmcas/+QXFifOCqO8S7WRWDZdrlHomK4rFIXvvIlf/iohEplt45l0GvMdN9y2/LbkiAXMu3by74hZ9R+R/ijkYOYmKDKs0QoEOEdHMoRXWmn1Qc/hbdAmnbUitMk1KDFTK02vbzU13KZ4ZwlHLTZHzu1NPumq/hMf07fDXpCsn1HmyUiwguIQz/BPaWArRkXpGRUIel5xWig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7xUpkwZ8aeVrgK/cZW/Rb9lBjQDVHYyxiiQoY2Op4U=;
 b=BYHv+pm6Q6Avs0O3AfZXNHWhlIOJIBY9H1gzEWTOBLlV7vZsVWCVd/AADJpQ21Mk6ZELWCJuGIyjBXLEjP8/Bj8KlFb1UBvxXM0sngO4Z6dlB4UB5+3HK3mZMa6ZCZg+p5Pdy3oiA7f113P5f+I5pHa9YEDfnvnq9GFC6NorvTm+t7I4W5P/wjhHpqj2heO9etIZt/ey3feRB4hTm8AMFSg8osDgAtFUPvlvxEd7VTpg+VycZvL9HNH+Ebdj+O2B5dvPYUJW0cSn//NMTID8Kz9UQezZAduiLr78HYLTkPuRls4qO2CAzFrjiL/pzIMEjnAhANryG/8YZ9G56GspPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n7xUpkwZ8aeVrgK/cZW/Rb9lBjQDVHYyxiiQoY2Op4U=;
 b=qdAjgyw1p2gIITw6LsY4bviM3l//8D30gSN8aluY7OAGkJewW5FMENk6Z4ZrfReiexakTT8MzIb7CUjJdBTMNOKs1+/AU7FiyQkezq6AqmmLytw37ku+hJJ5rvZGiJGLE4hao1D41XMtB++4icB6WFZb6Sp/uK8yil9V2oJ9qMo=
Received: from MW4PR03CA0305.namprd03.prod.outlook.com (2603:10b6:303:dd::10)
 by MW4PR12MB7000.namprd12.prod.outlook.com (2603:10b6:303:208::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:52:09 +0000
Received: from BY1PEPF0001AE16.namprd04.prod.outlook.com
 (2603:10b6:303:dd:cafe::47) by MW4PR03CA0305.outlook.office365.com
 (2603:10b6:303:dd::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 15:52:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE16.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:04 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:04 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:03 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 06/11] drm/amdgpu/userq: add callback for gang setup
Date: Wed, 2 Dec 2026 10:51:32 -0500
Message-ID: <20261202155137.1102730-6-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE16:EE_|MW4PR12MB7000:EE_
X-MS-Office365-Filtering-Correlation-Id: 8752901c-a4c0-4a2e-d1b2-08df508c393f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: SCUyIQdtMsA/En6IavL+/MmYYy6aPMu578itpSildA6X16NvJADcrOTABPs1V5/MGJxCGPwCQtRHVQLoqbta1O/OrnBOz3x+jpr6OBeOmY2HwIExoMqgwX2T2W44ztG3b4KXJgshh4Y+T1IMNhZC0aqmDzX5VpnGR5g8eNGNo1HZFXlTLNOOxB5FaRDQbns1qFAXi04Plg3/BYPslyB9uE8d8qHZnIDyMZaOy4P14dXpk0ps9UjeJKWaxM477O5YGX2+bF/J7YaTfTT9dHGtLe6FK7idEIGnllqZg/FdtqJtephVRsnt04lowZcuwl+Qt0n3X0raJTQZiDIcr+oaMpcjtWHObZqcdm3aXAL5G/ZlcA1NlFAhwjX2LeHiykzh39tvOJZ67eiaiwaM5mdZkNRMTW8c2+9tx+nxz5Lp3pYwGeK+urAvFXg+In7+ykkB5RjSPWLKlHZqALlJf/u4XWaF1lF6VkHzwUrOOODAng4sirKSAH67JhiEGAKL+UFu4aPceXvy+hzjmZDpdBAmX1X+0RpenY7gCltLDXg6RaILigEHVuDR5KSs0ndh+FR7PpIWnHvgnS7bI+aBkawlrKPzxm12O966IcK5nzZD9k/LBs/ZE7qaVTsBCU7SxsZ8Pfmx+m612mESAij49CDfbYf1bKcWALBORooY6eFjxBX/UjUOt3YvR6pC5V/6nrBPthjMXYn17CggUUoQThH9uA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hsWxtx/FTx4rfJJJfsu2CsWYd/cJUhhTzkxFzTqrtFavLfmVQME2QkQr66R+MAkFESKsIHU9eBFGC+Z2+Np/J9mtt6KcwYwSB+wRCAincRe4oVJdjZXs8ONvYxrMMMBZHhyzOztstlVY6dNoC+Lmakt4W7FRS22EAL0ha/i9D/T+dGjBj3PAI6IxIscN8ozk3n70Xf46sKep7QroxGeuEggpDK0i7N0LLaH9hRnZ8meWAfH8dj0r46tEON8iuFflFDWjubbc2E8DNW89/WXZV2ohTqyQcRf3i2o1ULAng/cb7oHOjXZReQEfIbSDQllVxjlZ2K6amQIO8yF4e56H4NjP/A9i5404G9a37ub1Et5Kp64gyhOS2AtvIWQs/NNDqpzwSbt6SAmVI6vLUx89uZgJi/h1ahmKJdfYioRkZfagx7LEz43Y0EhOGK5o2y0H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:09.5404 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8752901c-a4c0-4a2e-d1b2-08df508c393f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE16.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7000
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

Two queues can be ganged and will schedule together.

v2: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 488dc21d7c81b..a58f0c0a671c6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -115,6 +115,8 @@ struct amdgpu_userq_funcs {
 	int (*preempt)(struct amdgpu_usermode_queue *queue);
 	int (*restore)(struct amdgpu_usermode_queue *queue);
 	int (*reset)(struct amdgpu_usermode_queue *queue);
+	int (*set_gang)(struct amdgpu_usermode_queue *leader_queue,
+			struct amdgpu_usermode_queue *follower_queue);
 };
 
 /* Usermode queues for gfx */
-- 
2.56.1

