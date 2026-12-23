Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1CA606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 14:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TLLaTb62
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 213B910E700;
	Wed, 23 Dec 2026 14:51:01 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011064.outbound.protection.outlook.com [52.101.52.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB61610E6C0
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 14:50:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WREDWX0FeeH/UgM8yRoafcGEy+M6P3hCQBpqA+feIr5UOla1jstEEcWxE2UnO0dJRAquvD2v2L5KPy7HQR0gIoLf4kfAtiFKtWx/csgUzD6iEAsm7rkH0Wi27ic2JejnqbrSnQ6jGHvN+4XNEyMtxXavoENXlv+GRX+Upz3d9+tY/bdLaF+W4t3uPraX6gVnJa6MOhoBuzQHoMsdgXNy2hG2gT6ERbIIVQfUHpfrRs4UVxwQFFfKWHOY1li0ZQy34glaCyMoSgyoX/XOkOmYAF/8axxrzeY4t5KyaDWfFbVa649LBS1lu2zZjZA5zVOnhS02hiXCN5+QkYRJLj+CQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DFoSE8IqCssSUq7J9FTfe08va4i2z8SF/I/H5HQUCAQ=;
 b=cQ8zFZWEyVBH4z3eSLPXblVxFTrnXYeV/Dvf3eERT+5RQTh2OJENRL5T0sZ7s5b3zEfO54WltxARnvGfEnqQWTi0AuaLz70BEsSFKYBgrZWBTqkPvMfhrqulzpjzNqSdkFn9m72si5uiFxqtN7ZVeubTRVBwy1Nmxa8PWhX8e40A2yYD9LVRMuazSUTkaJaU7JRZ+1g0xmQesnwborAbMO7pYSIWRzK+0ijpUypDpw0p2V3MKT9qlJQajjelhn8P1W+YKDc9rs6EvAiQq+/yYpRAGZKaljGlnRtLeng1dFCowuAk0z+e/jBITxqLe6JP4lVk+Fcrk0ImGZMeNM6UVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DFoSE8IqCssSUq7J9FTfe08va4i2z8SF/I/H5HQUCAQ=;
 b=TLLaTb62xY1ONjgophwDgAKK00/80DaVmwdoTyLo8OZYo/cejQ9lHmzdA65NSoIYmqHHCHGSb1dAw54ky+tgWRYIEJejA9PY8yXK+VxZZJy7g+KjKWN+RcFQYnXzQvX0M3m9UChTil7/9eMX7CP4+M8xNSY47uLW++xSMhjHh4c=
Received: from BN9PR03CA0031.namprd03.prod.outlook.com (2603:10b6:408:fb::6)
 by BY5PR12MB4244.namprd12.prod.outlook.com (2603:10b6:a03:204::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 14:50:49 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:fb:cafe::16) by BN9PR03CA0031.outlook.office365.com
 (2603:10b6:408:fb::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 14:50:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN6PEPF00000074.mail.protection.outlook.com (10.167.248.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 14:50:48 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 23 Dec 2026 08:50:48 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <harish.kasiviswanathan@amd.com>, <mukul.joshi@amd.com>, Siwei He
 <siwei.he@amd.com>
Subject: [PATCH] drm/amdgpu: Refuse partition modes the memory partitions
 cannot split
Date: Wed, 23 Dec 2026 09:50:35 -0500
Message-ID: <20261223145035.3975547-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|BY5PR12MB4244:EE_
X-MS-Office365-Filtering-Correlation-Id: 99973f3e-5f84-43a9-c1bd-08df61042216
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: rooBL9arqL72R17HfvE7JOvah7YhWT/RQYZ2uyOBcfopZ9Rd9yCwkFc2L/TTjayNT40/1s6uhllOp3g5WR6z8/9ut0HKRBDMw0dT4UOQnkGHMgdtCkj+vfoM9RSdfFMk0BKV4WrdnrKQTB3PDQ5Sl/OB6GSUaAZVWPqc2uP8aqNbmoZTlyV6mf5mRSFNr+ijKgWTsIbwCi+dUQBcbM/jTivnUaFYiCXNX3E8TYwetJiukXHfPCb8yeq/oiBRHZU+8DMdUzAeyMT3c4DNrITn7nEi2D0OLyYQjkG9Rj+HsB9AYVTuDSuHSUNi743b3N28lSG94LqI2K2PPNNWUjvaIY2oa13GiKCIQ/+BuaHX1M86KrJOZvBosX/nZHXkjzQb5n1Ru00iEmcZ8SrUb1Fdo7xQMPd9spITOvjni+G0yumP61IYZ6c3QaRG5GKWNFq2KO0VSH7S3lLZisw0aSMP9SogJv4eZuXLvxz67pFfk6uSZm55Zeg1UyhkZaM+Gx3G3ome4PfdSwgYAz4ckYqktDWsX6kJgCIUhn9X41IOTAq1F4eyqzDvwc/go3jFbwtodAuaWbEoH2s5PyQsH7xPeFXHhsLA/D+pd2H6bTxEpruCumlVKnl0Nq4OJChZjq+dtvIkx55cSulYdz3R6XkSZly7VtdQII7B/J6KpieBdu1Kx465yEc9aH5NT6AAX2To0wX9XIARVJgqrS2jBXtxZA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PRtKaKjQF6oOlJ+q+Ri2k2LfmLveqbNl4+AMCDJWU78Vh5x2GTO7EvwuS2QKiotaXDiLDEnbXmjySB6Ak5sthbTkMXbnO5ko+tDfovF6Nt8R6Jl+GHI78FMwLJ6xqEZjKa2QNLZ4WxnH+4SbP9SSBnbzl2pIssiuoBYWkyXd6DYRcNXZ0EWhOs10ToyEcUD2RfiSc8PK8TLfGhZ49iz4AYzUk5kQCiFdwSS/61Lgk0o2Fmqvr+KJloGL620tiDPoe4HTYJ2rIsr8Tvjqq00PTA/dsSlPHg8PTyyn5JW3B+durOEaelczFAk71Qb77wU33LLm5D0oFdIX0MFqUtJ/HZhIPlUFka9KSk58en9TqJsMSNk67fxKYkNZWlV0SLILCsiIZ0gjmIL0RwkI65d/Ut48lfQ7rEipJCTM/o90TJY0O9zUyO2WNRuONIeZS7nx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 14:50:48.9153 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99973f3e-5f84-43a9-c1bd-08df61042216
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4244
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add more partition mode check when NPS mode is also used.

Signed-off-by: Siwei He <siwei.he@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c    | 14 ++++++++++++++
 drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c | 17 ++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
index 9184a9e27f69..7d7e92b3dead 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
@@ -150,6 +150,20 @@ int amdgpu_xcp_init(struct amdgpu_xcp_mgr *xcp_mgr, int num_xcps, int mode)
 	if (!num_xcps || num_xcps > MAX_XCP)
 		return -EINVAL;
 
+	/* The memory id of a partition comes from dividing the partitions
+	 * among the memory partitions, so refuse a layout the memory
+	 * partitions cannot split instead of dividing by zero below. Callers
+	 * that pick the mode themselves check this first, but the SR-IOV guest
+	 * takes the mode the host set with no check of its own.
+	 */
+	if (!adev->gmc.num_mem_partitions ||
+	    (num_xcps % adev->gmc.num_mem_partitions)) {
+		dev_err(adev->dev,
+			"%d compute partitions cannot be split across %d memory partitions\n",
+			num_xcps, adev->gmc.num_mem_partitions);
+		return -EINVAL;
+	}
+
 	xcp_mgr->mode = mode;
 
 	for (i = 0; i < MAX_XCP; ++i)
diff --git a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
index ec8b0c8f5e6d..3f91c1e9aa73 100644
--- a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
+++ b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
@@ -331,6 +331,19 @@ static bool __aqua_vanjaram_is_valid_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 		return false;
 
 	comp_mode = !!(BIT(nps_mode) & supp_nps_modes);
+
+	/* The memory id of a compute partition is derived by dividing the
+	 * compute partitions among the memory partitions
+	 * (__aqua_vanjaram_get_xcp_mem_id()), so the memory partitions have to
+	 * be able to split them evenly. Without this, a mode compatible with
+	 * the NPS mode but with fewer compute partitions than memory
+	 * partitions divides by zero there, and one that does not divide
+	 * evenly hands out memory ids past the last memory partition.
+	 */
+	if (!adev->gmc.num_mem_partitions ||
+	    (num_xcp % adev->gmc.num_mem_partitions))
+		return false;
+
 	num_xcc = NUM_XCC(adev->gfx.xcc_mask);
 	switch (mode) {
 	case AMDGPU_SPX_PARTITION_MODE:
@@ -403,7 +416,9 @@ static int aqua_vanjaram_switch_partition_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 
 	/* Init info about new xcps */
 	*num_xcps = num_xcc / num_xcc_per_xcp;
-	amdgpu_xcp_init(xcp_mgr, *num_xcps, mode);
+	ret = amdgpu_xcp_init(xcp_mgr, *num_xcps, mode);
+	if (ret)
+		goto out;
 
 	ret = amdgpu_xcp_post_partition_switch(xcp_mgr, flags);
 	if (!ret)
-- 
2.43.0

