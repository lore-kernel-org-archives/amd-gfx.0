Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903AF606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QLHZVFeU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21C3D10E8DE;
	Mon, 21 Dec 2026 06:49:32 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011013.outbound.protection.outlook.com [40.107.208.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A713310E897
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZF8GGO3axDxsIEUOFyoL17fcaaRGyUn6Tc4fW0lR2saOF8BGYruW95rWwwTHp4drxQTsDAQqxqiLLgIWdPo/wT5vg17PVp6NP8+XzqfjoNTZKp+mpRgh7wqkygTQKPUhHwTCS851OmwUV5wPEZ++uWPSmXEk/noYMjYpLyDlNQy+BsUyFwYn0ZY3ZrsQeuXM3yvzQo+BOI+fOcBOiJZBDLw2JPmY9mY33oMyn33/nwNlRgCK6t2WdojphVSaf6YlgbD9BjlYn5RN3lP3b9eVMSqw6Kw3JlVd3/15qYoiW7EnrR6BnrDBZ3m59nz1+pYdPWVx9bHzpLP8uUbUfgYpRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACgitw+zrwlaeqEb6EmtAezYr3FrOTKgjUBM3h5/5bE=;
 b=N9GWJaXXWRHOhWrkMNke+J66sQmRqDeaAu5pYEKOoYjowVDH8INhIPUx4Cv7QRdMV90gJep7G2C8D5pOdfTvQkvVYXEQ8WfcMb6q1ThZ5I0GzCOZau4zDsKqS86VAtmIDPb4jrX+f1yr5kaZd8wBVPLsKtG9DxX2qbi2/lTiTqt9hkPGss3NMabk6XJIlZM8D8Wp2LvxZomCH/4RrKbdeAFWLWr5e2vZgVUj6EkzNS1rvR2mHS0dhhHF0pPB0HK3f5I2MfiDSvle5bvJjWyixcIzIJ8y0UQYFUVTHXMW5SBH+cTFkZZUKGZeshOdJ2QZx3c1lMoECRfdwwpPvy1IYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ACgitw+zrwlaeqEb6EmtAezYr3FrOTKgjUBM3h5/5bE=;
 b=QLHZVFeU6eHHXp2bGSpQs2/h8NJnFLUqD+dsQGLp7IZ4u/hzmfizWiARs8ODdjfFSYvEZSsOdgu2F50vLr3r4RftTdA5wmk+UX37I8lPXCIIhyL8mAtu09XU7h8ZnoTfFjsWV1JsWJGTMKl202TyB4tIGiGCDwy4O4D69+dZuFA=
Received: from DM6P244CA0011.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::12) by
 DS0PR12MB8478.namprd12.prod.outlook.com (2603:10b6:8:15a::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.12; Mon, 21 Dec 2026 06:49:18 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::8e) by DM6P244CA0011.outlook.office365.com
 (2603:10b6:5:174::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.2 via Frontend Transport; Mon, 21
 Dec 2026 06:49:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710B.mail.protection.outlook.com (10.167.23.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:18 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:16 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>
Subject: [PATCH 15/30] drm/amdkfd: Use caller provided pasid for poison
 consumption
Date: Mon, 21 Dec 2026 14:47:47 +0800
Message-ID: <20261221064803.1501415-15-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|DS0PR12MB8478:EE_
X-MS-Office365-Filtering-Correlation-Id: ad0be85a-c560-438e-5606-08df5f2e894b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: gzXrgHUmHgi+gF5wUb9+XY8eXFf4G3ya+WwpC7Ij7rNawziE/JH02f4WazLwyo3VDuCdCzDYBFig97vqSZH026LUTM1uPMnvT2sUKfoIGqWyaudEENpSS0pffgT5fc7pYKLmaGPJ2imbTxgPLi7azxtDIT9oWhrtenRhD4jJcDU5ZDig/THxUAUCr5QBPMGf/AcyF79VY5x2+fwhdApXWR0Gpcujt/PNzN4XRE88NxvLPiylAlJf7WYCs+m/9CRC47yoK3p4ZRIYSHUtuxV4dQ1wbzXTHNF2q67yeT4bKYCfFWiia80jk2FH2Lx9WvujSTGoNCB6pCTIp41RfYv2AsXCP3wxTtHKdf7vOFb6oQ4GdKco8oPb8OVCGNBV5yme7VIrpdyy8NrPXqjM1PEKcigRXWKs8XtYen/KTwA54wjGktYCiVplDi0sNwkZZ5JROyLics6GxUIglB//009pccaYAw2Fy8W1AX9VTocFwc29UaNMFWc5W7BswFOb1d9xRAdgcgfyv+kEkA6gIlDLpggI/C8NULym9KVT3akvYr5SMYwPeunm8/QrBL8m43O1Si8IIMEYPqdLrBisWJo0jCabov8hid5bY0eOmtKTlNiCeTQ2jwL/DoGYkfxemKSgnj+ATNL4xATZbCV91htWaZmBXBI9OX+FbkC+l9FfIP3W+4Ml+Dl+OA8Z6LrmdtxrRXnq1Tw4aJFKiPYjA7LlwQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0r0Ki6v2r/wrRLAPgGZ4W10zp7oYAIfNeuqllXdpZalCBdeY9PS5jJ9TW0tcOxAHsrOyqPrbma+97tuadDr2pyEYhorajZ+s7PT+dJkHvWIUUQDe86cgzDgHeMEqLmtrwiN30uIUgWDpN5d+RL4cKO4qO/V0gYjml6SQ0IHj4hEljmynPOPmquS0yRWc2PyBIL+ArWFLRTbNIJFX9zFYurEAPbPrPY2gTtgkrApuZCcqj+wkghOwGx15dEq0YTVc+i+BuAiUMhkHDzgna6BKmvxHNWxz0Acj7AevD+2h+YEuMa2m+Vc211w6MGVH4Qf7mXVKS5ryBVhpugMZG3XPdmdbUDsX8fCxUY9QuKWPqxvnvO5daHk4gZbezxImnMsP/B8jYk8PT7fXdIf3JsdCxOoGZnqnBVFtRnsea3zFnv92S2+ypVdVVkXkF6LHA5fg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:18.5649 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad0be85a-c560-438e-5606-08df5f2e894b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8478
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Stanley.Yang" <Stanley.Yang@amd.com>

The IV of some poison consumption interrupts carries no pasid, the
caller has to resolve it from the consuming vmid. Use poison->pasid
in kgd2kfd_process_poison_consumption() when it is set, otherwise
fall back to entry->pasid.

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index e66efc1290bb..430a0a0320e2 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1903,8 +1903,14 @@ int kgd2kfd_process_poison_consumption(struct kfd_dev *kfd,
 	struct kfd_process *p;
 	struct kfd_node *node;
 	int old_poison;
+	u32 pasid;
 
-	if (!kfd || !entry || !entry->pasid)
+	if (!kfd || !entry)
+		return -EINVAL;
+
+	/* GFX poison arrives without an IV PASID; the caller resolves it from the VMID. */
+	pasid = (poison && poison->pasid) ? poison->pasid : entry->pasid;
+	if (!pasid)
 		return -EINVAL;
 
 	if (!kfd->init_complete || !kfd->ih_wq)
@@ -1915,7 +1921,7 @@ int kgd2kfd_process_poison_consumption(struct kfd_dev *kfd,
 		return -EOPNOTSUPP;
 
 	/* Fail early so the caller can fall back to a GPU reset. */
-	p = kfd_lookup_process_by_pasid(entry->pasid, &pdd);
+	p = kfd_lookup_process_by_pasid(pasid, &pdd);
 	if (!p)
 		return -ENOENT;
 
@@ -1937,7 +1943,7 @@ int kgd2kfd_process_poison_consumption(struct kfd_dev *kfd,
 
 	INIT_WORK(&pw->work, kfd_process_poison_consumption_work);
 	pw->node = node;
-	pw->pasid = entry->pasid;
+	pw->pasid = pasid;
 	pw->ih_id = entry->src_id;
 	if (poison)
 		pw->poison = *poison;
-- 
2.43.0

