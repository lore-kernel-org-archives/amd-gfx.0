Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0456A606A333
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OeT/TVrw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9071910F16C;
	Mon,  7 Dec 2026 10:20:10 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011061.outbound.protection.outlook.com [52.101.57.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86BD810F16C
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lrTpEXeH8ZOGXoG8k9v/QsozPVOMIk0wOC8mt3LXjo+RJQV4ZxkhywWcaX03KfFCZ54UNR1cVrxSC/ykpnAGEuI0jHubgi0lpfi8dWbKS3G1tl5mfoy6AWzgfqsSYx3q4Ipwt4T6xd5Yy+lEOmnC+wh2OKFH8YUFMjUQokxhY9wtHGdcLL/Baoa0HgjJvFqu6zosFBeAuP+TVXdU1Lkathvkz3XT8Xf3fNhvE9ViiZil34pRegEGOXjzlKjSWm73OLSYtnP/xWUWIdpRvwo9KTCeMyFHqlEJPHF7cYnmx55Gwih0Kyh2rn50rUfU20WpiCS8R07aLXnCVUi6KsYLWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iGJTR/Ud1ybrmXq1WKvT0arpTM3IhSJaWFr1lOOb4Ho=;
 b=Tdrya4VPiri+w78A90EN8aSSMM69aEh9qS/sT4YZPUKnjN+vAqmHBtGGm1Wzha0rUF4ifH6c1feO+1Gs9uOgdMY14UZZmcwSzbqd2t0IEQ4PPR9S15GQCcJbTXkQcQqBoHI+pS694J6uxEEpllpFobWoElj4a/jn8p0DA50vzQ0mImtZbD4GZ4DRpObLFjwnheJR45nLpklAuVJtQFaCWHuMVXmRwzs00iRkPNi2hOKCvVU1RRtt8eA0SsGAKu8zUI3oRAnBGjs7aIXNOPGyMhWPUzRvVV2vuf8LcupGjS85qeKYFve+KUyLNaUwco5dyKeVdbpxrwfqmr1RUuPTug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iGJTR/Ud1ybrmXq1WKvT0arpTM3IhSJaWFr1lOOb4Ho=;
 b=OeT/TVrwVyYQFGbinNg+Co2dn5Dfbw5D45ORQrawKrf3l/sqy+BaTfjhkgo0L1mvEALKpjX6B4eKqMDjrjGXIvzjR6xx6Y0DUsUyMEgo6zwVfVKgiLXLzpvIhPnGQmS5+9k34hC+p0Thbb5HpT9ZQfH/uWB+tXz39Xft+K/RMP0=
Received: from CH0PR03CA0251.namprd03.prod.outlook.com (2603:10b6:610:e5::16)
 by IA1PR12MB6042.namprd12.prod.outlook.com (2603:10b6:208:3d6::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:19:58 +0000
Received: from MN1PEPF000793FC.namprd05.prod.outlook.com
 (2603:10b6:610:e5:cafe::15) by CH0PR03CA0251.outlook.office365.com
 (2603:10b6:610:e5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:19:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FC.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:19:58 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:58 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:57 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:19:56 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 24/69] drm/amd/sriov: gate GFX before the first
 PF context init
Date: Mon, 7 Dec 2026 18:19:51 +0800
Message-ID: <4a9c34f23df533b9b3f9b7f728482893c9542744.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FC:EE_|IA1PR12MB6042:EE_
X-MS-Office365-Filtering-Correlation-Id: 273acb1e-7ae8-4bc2-e78a-08df544ba57a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7q/VQjPgSK5uojEXQOWXhDKke8KwRFfg1YDuD2Fp9UdgfBtOXFVZPlnsDT5RBrNfpJJQX5SAKANKLt2u/uyJE94YlwVgeOvq1Y5rrvXmFKIgmUcp0q75zXh9o8/5ArUZTEFA44ZnP9TO7rzPuTywWd0+ngHtuP8LcBRyj3CKTS4Fe4sfic6ljSgokz/+cmDVvNfo+C6ua9jeYwh9o8qocIZ7uejR3aKVs4iksbbTo5rsRZexJcO7LS2JPQSjftdExbvc3Kgut+WWoTcNdUjI59HG8lJSCdd+NcV6hce43wguQxsL/3JybnXuwnSA2aGmn69BpH+v1bXxdA60HzCQIxZ1p5m32ExqdvUk5wbvlk920QxYRUQ4zaFERIXEhY2bSHMdk+zgjt5lcFn0Vvx8O/0zchMySJDGp8LbdVln41KSfH8FuIdxpJMd6FZm2VaI+U3QDpUuHfmw3zO3ElUNQoleejZJXvPxHYeEExuBQfYZBewXTP4wuzXuh4c9aVQcO9EnKmCK8IJfW8yUE8MxJjQgIZvVtACN9CNwAeSq/pZ4Wqgv5N+2iPed/DUThIiXVqQ/LPJqbhgyS2OEn1FFWsdmRwUmhmFKkBpqChB2Cl2Ja/MLS6fWNJL1zCB5qZCP4plzeD/l6QzDSBsetTNDmlrZf419fORFjcUK/lE+9h9xKNF+OImwZv0ezDwjE3H916A3erHvTKMnAZhm6jZt5g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b1h/O0E2tIm+IQT0p+srCSIhTlQQD8cPb9EJ3X4mTK10jTM1oESLHT3hFoow6nOkF+GcQwas3HxyP2SSyHKWmb2/FhwB+CqDbdEAq+cKohs4LRgwOEKNsm8FIoKSH5ietrExLjtGv+PR7OWMgCU8nBvKZSbZNqtiihJIef5twgcZ/BqW9Q2nVQBBmnliO2upu85F/RqjRbAO5B7JZMvAh/DYiNwmbp2H/TNCin2p0Tq2C0rnUE5HABV71yBBbRlNo70nEwqeceZrtWNBOcbRza0MRk+AZwUCZLAppR1kWcyUPIc81LzwcrFLzHbxAdlpSfUtsZ7kF0thj5bOsQes6Y+xdWUxJyTMNwJId90UTa79g9KHN3hOYcD60QJ3L5WuxqBZtZh9wLnJo0htfzYWwUrDGYlYzhirOsqEOxg5Kb3g6G/nZvDtlnnbBa2RslSF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:19:58.5031 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 273acb1e-7ae8-4bc2-e78a-08df544ba57a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6042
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RLCV snapshots GFX registers at the first PF INIT. Gate GFX from the
scheduler immediately before that init, and again on resume, so the
golden CSA includes CP_INT_CNTL. GFX13 provides the existing update
through amdgpu_gfx_funcs.

With CGCG already enabled, gfx_v13_0_cp_resume clears the GUI idle
interrupt before MES SET_HW_RSRC. Enter RLC safe mode around that
window on the PF so CGCG cannot gate MES.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_sched.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index d22fa8397b69..0fb49d2f19f8 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -130,6 +130,14 @@ static int sriov_sched_sw_fini(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_sched_gfx_clock_gating(struct amdgpu_device *adev)
+{
+	if (!adev->gfx.funcs || !adev->gfx.funcs->update_gfx_clock_gating)
+		return -ENODEV;
+
+	return adev->gfx.funcs->update_gfx_clock_gating(adev, true);
+}
+
 static int sriov_sched_hw_init(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
@@ -145,6 +153,10 @@ static int sriov_sched_hw_init(struct amdgpu_device *adev)
 			sched->vfs[i].state = SRIOV_SCHED_VF_AVAILABLE;
 	}
 
+	r = sriov_sched_gfx_clock_gating(adev);
+	if (r)
+		return r;
+
 	r = sriov_sched_context_init(
 		adev, SRIOV_GPUIOV_PF_FUNC_ID,
 		SRIOV_GPUIOV_BLOCK_ALL);
-- 
2.34.1

