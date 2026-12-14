Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6288606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CveEbVO1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7476610F83A;
	Mon, 14 Dec 2026 17:05:37 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52CCE10F836
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbyP4rddYd1pH/XfrInwOTFYqdwZ+NJxtmCqDPuPAgnkS0JMU7Gb2h1/c6o5Jr3x0EyIvvY8twOegBL9PwbDSFDVrR2cty9X0RAbupUl6knEt09U7ZZDUV1d7DiXe6OBRXxM/w4asq+vZNHfWq4b95JcYW5E2Hy/elDXBPptcP5XhNA3Ck8tguhwmJtsSygNnY8nWSBQzF3P83nF+16j4RzQ3u7/QJTSGogg/vhhIdsfzGrCenciDj1BkXV4QdEEZRP9mJuVn5AswULPULNwDBv54CwQez9FsnWxsyEYfQj0QvZU3DflIk0UcyubKHcZCGMsS2atveezQqvC1sv3zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=64RBbgvgDr1NKsfk12X+J2khNxurb7tAo+svWJ8pAQw=;
 b=uFG06jlvlLyHfMfBLxHDXvQFobM/UZSFxdKAnfbBEwoAvi0WkvsunCARqhFbxj+RtfK+0qySspQBlDPMqHEpJZyzmHwDdMEuaMkUdK3YZG1D3GjBrmxurmmYcdBGBRgrwkjuNJvbt1ZpEaNRJOcIO+MJG7w1sIZ1P7CL1NRHeg9Wl9Fo6xOrqMXRnBVifOhJ1EcDPxlGFdzSiU00v4zFWR9YsMLlrt1sStptdCcthozF5zQU6wS5FY4b81u/l4eVs2WyYp4B5UIQiSRt28I6y7VOfDTNxzbWbb5kNhtNmUbDm01Q7Q4HRXPThlcz5/AE4iTJz1s3GpG7Lg7RlW2mSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=64RBbgvgDr1NKsfk12X+J2khNxurb7tAo+svWJ8pAQw=;
 b=CveEbVO1F4QWtPtVWBJfH9+913BbHvdAS/cXsSMvXNpkCEW61yk9WSeX2Fa3wvT1bsekuFGyAHf1+FCOY6iMBDiM/J5a1+INHtBYnnxdM1ce+uw1lmkTvDG+VuIz7Q2njBI9V6cDlfOyt99byqRJLdLfgiSjMantCititevhgOE=
Received: from DM6PR12CA0015.namprd12.prod.outlook.com (2603:10b6:5:1c0::14)
 by SA3PR12MB7831.namprd12.prod.outlook.com (2603:10b6:806:311::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:05:23 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:5:1c0:cafe::71) by DM6PR12CA0015.outlook.office365.com
 (2603:10b6:5:1c0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 17:05:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:05:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:05:22 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 11:05:22 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v4 2/4] drm/amdkfd: allocate the CWSR buffer in CPU visible
 VRAM
Date: Mon, 14 Dec 2026 12:05:13 -0500
Message-ID: <20261214170515.383611-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214170515.383611-1-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261214170515.383611-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|SA3PR12MB7831:EE_
X-MS-Office365-Filtering-Correlation-Id: dc08485c-c0f9-46ad-fc37-08df5a0470ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: pisnhZkfpqzdG/MLAvnM1kfVDDzZUkF/c0IX16MF+crBzJ/I4aznHI9qnx08e71DZ+KJvocDcveYEIFDggeeYFher7rD5UNX969lQIFXEr48yaxrs5yGu4teuJpS8Gg81vMKrfpT4wU1PQgMuSslPbmldJqfVk2GWPd8WOZKo47H8FRtyB+XUjUQk0iRuKfN+vb9yibJnW+/O7iFi0t5TP4kvXZC1mbSsPMH+DPWG26QFqKEwwpcDca/avK5QP/7n2td0ncX+LQxj/QZf+am9FetmFAoREIAXfs3cFUJuLq05R25BuA7E9tkNO+wmGawtVie2sjAG8WRwu0N85kPyoji2r9YU22OnG5WRt/FhNFm5S185/Mpud6KdXeoi86Se6U/8pBwVepNm2MJiRaGLCwb/dZrHfbQja76GS6wW9tJSAb9giKeyU/0IdnDuXI77KoSEpyVlU8fXRlRaCgjlhnvztzW5Sj1peR7+i0iWxpUTou6PVhU7qB366r/gXxwDI3Yg48951aXe6ePCAUOTsC175tgg6pavEkbExv4tphjYOe3WJGU4gJD0zz9r6eOhlhi/hglWO7qQp9pzWKZzayAfzz30Z87SC1WyvVc4KHRzI8v9arj4yEWp9WoKWPt8TP3qp3o0aaj6Vy/XXM0T2fAyK88hRHqiZqKIasGMG+avl6I5zJU2xi7DNQhTje6Qr241adt8fMHWvgrfFTd7w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: H8FLwAxC+sCTrBJY1wGr3OcMF/9hIv+evgHwoDe5GNd6ZGjCK55WtDKqVK6JuhNlRm/Zep9QzzVtjeKdPR/gk003taoAATE35A5wBzw5PwaJVarb55SiPaqGranlaNmb35mPlTJB1NPB+tZTCH70X3rAt0Kt/Pl0iYCmqo5eWp3ND7yRwCSQTy66sUbV5GeBOLd+kJod5Khoq9rXBqU8KAQjTb6FAG50mqalFUthN6lqT04qKLtEsihAO6lE6WRzxF9sO2SQzpOwHQAwfHlyQBYHyaRZ1TrEsCiBr2/NWaODtSx1uB1NDdLdu7cOukAecQ6ILQrKRMnr209PF4LuuO1wLy6AsxXz9M01KVuSg/D9VUYEUyQ7ZkQv6hZy7tN2Y9paS4uuWSZBQpJ7LLP/Ot5ZfFH0g/tadm0XM4fBOs8mQVkJlYAgz3Wl6US1y8Tk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:05:22.7292 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc08485c-c0f9-46ad-fc37-08df5a0470ba
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7831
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

