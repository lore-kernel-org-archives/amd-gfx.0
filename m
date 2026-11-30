Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD76606A33B
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 17:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aFdMvdfq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4157810E277;
	Mon, 30 Nov 2026 17:19:20 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011055.outbound.protection.outlook.com [52.101.57.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DED510E277
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 17:19:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DWSM5GYHIKFJzUnkx5Lclbdc51AirjUOo3tv4DdmIBV5KrvwL+NLIq1wgGZezACQ636TflroVL7NEv3h6u6hyjdZWIPD9SQ2s9eD7E4vIBR48doK/92gui2p6A7Yp/se9w/KmDXQHDkj0mOcGzFfNHFGCdWD7ztfKTq2Ed24FY90TI57QAKzHGFHu+0pGdDbTq0Pz3P6wTqZy/Rm4jZTx/TjW4c0ouBh3SRpchrqTMRjQ07BJH80Zn4UM1og6XxqN+jq6POlfHVTR63pjnnX38Z6nmVpbaeJG/QXb+fLyxWownnXd31w7FC9lX/DprgEovwXEN6XNHxuD0BWeiA2VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uk4O/dPGDGiky3+PIb9QG5z0Dmo2+QVx8a81LeFhre4=;
 b=W0wEhnWvPFa7deJjIHkyTJ44b5xeQidb2GAJCe7DRpvj/qH5esucfRuqNCZq5cDKbCb0ytMH/821wprYLWe2EBtS1EbkUIp801TS6cLgazNCAa0bhktYE/e5dPYnHSSMDLdiRsfbAjjyLwSqMZGfTxPsOaFZmCJMtfyOFmddgCxUPBXDRIMpvJ91+AlLmqQS8tHRnCQFcsrOKGSw4PGC/83PlNUh++W/+iseRN44p3EAf1fj7FhaBsOT6Jx0OrncETyxSZTgWcAHp/qqPUt/8nU4Yu8xzJp6V0+J9kG5EVByG1a4OqvqH3g71mAwZHr3x/pTfi3OVRDExeey7vB9oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uk4O/dPGDGiky3+PIb9QG5z0Dmo2+QVx8a81LeFhre4=;
 b=aFdMvdfqAB7I9xfPTmn+PgOZyufq0x8keFe94sZGJhn+4m/B3vghjlMue8Xwd39oTg5lK3XhtkcZbGL9cjnATnTZ1lEQHYbfNxmj/H6BY0bT0JF5p4DYRsJoFr9W5pO525a2eQEmSxvX5DweSbMhyVu7ZX1GJSAfbMtSrxDUIK4=
Received: from DS1P223CA0023.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:44e::12) by
 MN2PR12MB4422.namprd12.prod.outlook.com (2603:10b6:208:265::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 17:19:10 +0000
Received: from DM3PEPF000265B8.namprd04.prod.outlook.com
 (2603:10b6:8:44e:cafe::99) by DS1P223CA0023.outlook.office365.com
 (2603:10b6:8:44e::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 17:19:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B8.mail.protection.outlook.com (10.167.23.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 17:19:09 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:19:07 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Felix.Kuehling@amd.com>, <Harish.Kasiviswanathan@amd.com>,
 <philip.yang@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
Subject: [PATCHv2] drm/amdgpu: allow sparse UALink accelerator IDs in pPod
 validation
Date: Mon, 30 Nov 2026 12:18:27 -0500
Message-ID: <20261130171854.489910-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B8:EE_|MN2PR12MB4422:EE_
X-MS-Office365-Filtering-Correlation-Id: 0216cf39-dd2f-415e-d751-08df4f060be1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info: 7o7W3b40bU9TM0yyuBkjJH9DVsC/8CK6XpZggeVQ5DXSCVgwNjj9a+6B2RFs//Dd7Hxy0DbgtW4OAXSXk8v0xECSioik5iQhBcw6Oh8uEmf61UmQyxOhO3erzgjmrwcQY0KK8dLbmrtNw1eR5KVCHE4B1lL8UzEM65v/OTLzIudXtxZOeyCNIERCXiD8Mzj+PXiAIKeRAXM6Dn1VgT+reOgCql1us1X4FBU+puvE17DQ/9lGUgjcWBoLCtGn3nHsDwQOMdWaP/ll2IL5drXm1bEyv+5qjv5NLmfJb5OVcdoC+fGH75fhdtvj4kjv9nLP4rZ9+YCZ7dfwDgU65QEFnORjf+1kLJG5iyRyOEb5BUPo6qH1oPcSxVltPmpqQY7b+RGoQZb1Z/C8zYLjlZ1r2m6RQ2i0E6HvfXPKoW5Xa/ncaXKEKnt0ebuqBMZbMjAiKcxs+emVwDS7EpNeUUTOY+SKg3a9gsn3AGskZ3ktjqYpWkfHpBn+KBF5ZJh/PK0ClrvNfAwE0uLZSDr2drKik+D/20gRIM6lMdhGi+z2W9FYEvA0NeVHo+QUR/9GBGx8IZEiHU6GTVGCLZUQy/QFYx5P8shxmoUBkZN6fSQ5Ax+2TB78HcG6PNhwZP/nonKLTPJ1lnmizrEE62ZFOKWTAV0cFkwex8FcOSYf3HoIdq20b+LJQzGRj1njcWIGRVfbpVi9LtDPLO2E2FqR3JbXvw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XBLXeZrgKuSXrpn9yiUwZGOM2k1aczSMXETht7WDRSKa43RSxJEP4g4hOVDMw7l66aIfMpB7O9ufQmOcChEljd2gzDCuVras3uN21BVsNR3LvGfKn0FoItpBN3aK9KQ4Sy0DigkCKNct4joIQuQ7Pj5T/ZZVQ5AtAg73RIdy38jgZINdvIT1rHrnSnJYkch4ndl2oUWuKDz5G9pUmEQY+rLyUFiYIBn41qITH3dxpHMgRpuqYidy5p4ma9EnWymtXGS4INWlYXlMc/7jnVUoGG4GhnxlvNPYmQZULWE1/RZm4wWwCKNP0Ed/A+PtMAqRKrdN7jBinYHIkUoFMIexbW8mGbtUVsE85smEX5LzF6PpVSbxvHd7QyokMqMglZxldh0RRx7bT5YCYeIoJGxganpx/citWBwhSZEp9uxmr0fGiQ+g9g7R/sOq6irf6+f6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:19:09.7081 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0216cf39-dd2f-415e-d751-08df4f060be1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4422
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

The pPod size reported by PSP is the number of GPUs in the physical
pod, not an upper bound on accelerator IDs. Accelerator IDs can be
sparse, e.g. a 1-plane/2-GPU-per-node AFM config reports a pPod size
of 4 for accelerator IDs 0, 1, 4 and 5.

Both __check_ppod_info() and check_ppod_state() rejected any
accelerator ID >= pPod size, leaving accelerators 4 and 5 stuck in
the unconfigured state. Bound the accelerator ID by
AMDGPU_UALINK_ACCEL_MAX instead, which matches the size of the
per-accelerator bitmaps.

Fixes: af9a280325b5 ("drm/amdgpu: Add sysfs API for UALink physical pod setup")
Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP config")
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 2d4a17e11a1f..0982d8455b0c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -112,10 +112,11 @@ static bool __check_ppod_info(struct amdgpu_device *adev,
 			ppod->size, AMDGPU_UALINK_ACCEL_MAX);
 		return false;
 	}
-	if (ppod->accel_id >= ppod->size) {
+	/* pPod size is a GPU count; accelerator IDs may be sparse. */
+	if (ppod->accel_id >= AMDGPU_UALINK_ACCEL_MAX) {
 		dev_dbg(adev->dev,
-			"Accelerator ID %u greater or equal pPod size %u\n",
-			ppod->accel_id, ppod->size);
+			"Accelerator ID %u out of range [0..%u)\n",
+			ppod->accel_id, AMDGPU_UALINK_ACCEL_MAX);
 		return false;
 	}
 
@@ -928,9 +929,9 @@ check_ppod_state(struct amdgpu_device *adev,
 			setup->ppod.size, AMDGPU_UALINK_ACCEL_MAX);
 		return AMDGPU_UALINK_ACCEL_STATE_UNCONFIGURED;
 	}
-	if (setup->ppod.accel_id >= setup->ppod.size) {
-		dev_dbg(adev->dev, "Accelerator ID %u greater or equal pPod size %u\n",
-			setup->ppod.accel_id, setup->ppod.size);
+	if (setup->ppod.accel_id >= AMDGPU_UALINK_ACCEL_MAX) {
+		dev_dbg(adev->dev, "Accelerator ID %u out of range [0..%u)\n",
+			setup->ppod.accel_id, AMDGPU_UALINK_ACCEL_MAX);
 		return AMDGPU_UALINK_ACCEL_STATE_UNCONFIGURED;
 	}
 	return AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED;
-- 
2.56.0

