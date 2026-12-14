Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A049606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ggssmY1n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08C9E10F987;
	Mon, 14 Dec 2026 18:50:49 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010056.outbound.protection.outlook.com [52.101.56.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A857B10F981
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:50:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C59MNHQGx/HEKXGyyYlN48GstJUtNAN6QQ9HjreXOCTefN9LWN+TGktbspp2bBbAL1zqHGZpMjrd5JS1baGY06SzIhPj7A+htQA4gPrz4ppnwiPnPDgzDlIeQuGTeVP5Nx3zOkD7pWQDN1brrd3LuE1o/8vkfItBPeIYBW+jUbvCmj8s5QTzubhkWh2lYEPf2U3XtlLS441pv6ie0mAAvpBeIdSA9IWYzO0tAhx4BJsjM01IsTeTzRYSrfe6x6xB9TtFJCPDx2RHKjuoZegknBp9ifT9UkCcJIn5vLKgGUGXz3IRfdIDGwSvF3X1mPV2uuSLO+oiW+UJkuq0ABzDsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=64RBbgvgDr1NKsfk12X+J2khNxurb7tAo+svWJ8pAQw=;
 b=fuYjwGNluX/UBCgJgFttxfwqMakXALjaRAtIVaZ7I5SQxHMe/M9zURCN2JQHgsWtQWQtyjgtplb0aQLa22JYx3Z6U+tUKnQCYIX2BRvpaS5ad9CMCicQPgSZJ3PVa3lSTocijOqgXd4YgGC9EFrSbM9jbnpVIA+3/RbPW4o7bi6kJpUohy4VaVPGiJwmwjjw1noMhFA5Fl8kxj9UbgT6rqNsdM0f9+uVpMJkiPTyWeotktD+TjGzsCpLG9aeaoSf6yDwEDWUdOpBKBDoFHAaxpstgznLaupYHSefOFXfFdlvDP3xYucOKUh0bQ9WuU5WhI5GU3OSk0eFRRQBF8iDfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=64RBbgvgDr1NKsfk12X+J2khNxurb7tAo+svWJ8pAQw=;
 b=ggssmY1nKv+JaEVTXD6yGlkRG75qgmP8V5mfzsHl7MM2qj7ew1Gc0tIrEGecAze8zWofROMY3MJEGSkrS8g63xBi1uifp68xadxZM05XmKniybjvXr0bF25SCwCb7dpP6xbca4fog5m2RoqicEvhz2m1cgVz1hKK5VbYZGFn7EA=
Received: from DS7PR03CA0019.namprd03.prod.outlook.com (2603:10b6:5:3b8::24)
 by BL3PR12MB6570.namprd12.prod.outlook.com (2603:10b6:208:38d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 18:50:29 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:5:3b8:cafe::99) by DS7PR03CA0019.outlook.office365.com
 (2603:10b6:5:3b8::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 18:50:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:50:28 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:50:28 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 12:50:28 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v5 2/4] drm/amdkfd: allocate the CWSR buffer in CPU visible
 VRAM
Date: Mon, 14 Dec 2026 13:50:25 -0500
Message-ID: <20261214185027.390012-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214185027.390012-1-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|BL3PR12MB6570:EE_
X-MS-Office365-Filtering-Correlation-Id: e12a42c0-a24d-43f7-d426-08df5a131f82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: iITi4+nHsDb8CkeuGlaURFj/41bY5yrZVY1//qHkcCYQA9sxhhoz4Tdf/VZOcsrp+JBE+pvgoiC77PQxx3sh+WdTdNPlIFb562j+S1hJteQpCTdPr7Jr+uaQs1KdCj5sSlU9bF95T63x/AfQCdZ5zNFEQjrHLNeZmBHvI+Sn2apgYL0lpuAFzKGkXIvAjh/xlnjuTajLfPrRa9ZVQou7a6unUrv3tzVRlgzLEm5caGjRDq4CV9LVVjWs9euiCi08wSvOo5qEnwPNtKumnDf+DTUOIyBJ87RP3lXZBteGaoIOF8cMSERk1oyPH9JkOWlix+atQDMcsIdQAnQ+E1t5uicddzgTBkbe2m6Vj3SFRBJS2egPx3PLdzECZJAH0uReeFKQ+lbzBj4vdhEkkunjWsmaQ8Q1oCaqmA0zwSUirOKqPW3o3x+S6xsqFZtc9vGS8u3LjMTmU6zT1iGu7oVnKYMeMixg1NfOkdv9K1EFWmuD8UH1xUx0a5kPwByrkY0w48J3PJe4QMuckDZmCCQttOfQg3TcIQ/0vbFtGs+dxMjt5xLok4auCTkmN4G42gkboNIJ5GJqHAK+wrj5m6eUVkmvJ1ovNbAcuXAiMJNRj6EMtckgfXX7MKXJmra8bxtPvixeE95s/PkCtRRCV4VDWIJnmvWe00YYiuRNEdRSx0ztr9D4jOBPqonTmPgg6r6TPegyDfM0USRiZpMiRU1jfA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: m5XUe5CwAEMk4R2WZ9vi/vWVR3pkjYuOExwuNVDRBl06CM0v1z1DDOdM4Di3ZHjguk4cDQ8uFYb/syBN0ZXKLmmcFZp/Mwdyooca9U3maox+tu5wQds/3/pvuF2WG+R/x9poK9hb5uH5t0wyKIrZX3ZC6Ro1kIGGoA+zWd5GINnX0uDq0dhI9yTPqMoac63IVb5/D6E+kztZ/x7onM3iaBCpy8iJP9EQCwzTDUJxMIYfCA3SltdqC7p6+HgMONGXvTEkXqvGempIWhjvCovBvw1q83XvgnUTQF62YWH3pcmxz/iWEwa7xxUFUmqz/IQBXQaTa5noFboKkyhWbY+Siosc1R7kT4L/maAnEJ+HZXG/GAVYajGMfNXl6wyVwKJFOzh7f39GeJjUvhADpvf258uWjPy+xBOhlcPwFaiiTViyD+Bd3kB+p3OE8yTIC8SM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:50:28.8974 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e12a42c0-a24d-43f7-d426-08df5a131f82
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6570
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel always writes this buffer, so ask for CPU visible VRAM from
the start.

v2: new patch (sashiko-bot)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 2ffe247b0d72..c7296a0b284a 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1686,6 +1686,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 		ret = kfd_process_device_runtime_get(pdd);
 		if (ret)
 			return ret;
+
+		/*
+		 * The kernel writes this buffer. Ask for CPU visible VRAM, or
+		 * pinning it for the kernel mapping moves it after the GPU
+		 * mapping was set up.
+		 */
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
 	}
 
 	/* Allocate CWSR TBA/TMA buffers */
-- 
2.56.1

