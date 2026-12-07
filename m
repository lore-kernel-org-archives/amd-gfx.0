Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1F4606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=R396eu5F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 063C310F196;
	Mon,  7 Dec 2026 10:23:34 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012049.outbound.protection.outlook.com
 [40.107.200.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90FEF10F191
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oKNI1j8ZF7fePXeMRCykllaQcpwpK9lIZCfeI35fQqdCqZs1yNghvhjLqSKljJQi98ZodavtgLU4P0iH/xLgw61NHIKMK36WAmfXnJvH10trgzQ4TPwJ6hgbxSzNaY1iwweL9edXfQTmsbh30NFl8zHQlUBNjQHbOSddCi3ofpl4vl93CVlg5WshFp7RzE0cJZhzwKaLO/N5G6BaTCAPxIhbQNpTCy1gXX4GbPViWJdkheiVEh4rdQIb+IDxDU42o7C4D0ri+hz7JtrefCEVTOwownt5c4Lls5/58wOxv/iiCVru83RsX8+/d1Voohoi0hXzsLUdETMG4NIDpEZ6gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L35do/GZcuyVhBO3EoYE2IFau6XmIqkgQN1oRhDv8n0=;
 b=ESMIIMhw2xJWt8cSOrhogahrM0eeSH/153CILYyAiOC80TY3hrxOt0MdWnwkGJ7Tz7H55m8E0dleWjFUEth5Bh63B4V+oZ+sZBslPaTiUTBP+Rxk7RjsJlnMe9tAURGWPDpobidsYr7hHbjS1UY8/k7IBqccSa0ZZiiRqqp+BgHbdh/T5a98J9Pbp90OIAH9gBmIm2eJ2BXm36c8tz7qmAR+QwIgdoSOckl+9s5/uJjJ8SQ+ZKwy1DqKCnw6D9QrnFtLN6Bk4+zPbrMEXwxj5eJKGu4zGC4kL04VukjKTEMIDiYBGXdxi9Ejf+scxg0bveuX+yZ1gkuhAqNzW3yjfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L35do/GZcuyVhBO3EoYE2IFau6XmIqkgQN1oRhDv8n0=;
 b=R396eu5F10xPHg3/8WCF8Gh5tUkdq7uUQ52iWB6QcqPJRoWe+ukaFVYpuPphGazWwAsmSRe88/BHV92BqMrWA5eFAfZIii2ymAm9xqTHACzuFgFkdpxFazN3KG9XjzDQkJ70Re2/JSxwU87LzG/lqf4JUk+1ggMkjODEPvLeyVU=
Received: from CH0PR04CA0035.namprd04.prod.outlook.com (2603:10b6:610:77::10)
 by LV0PR12MB999069.namprd12.prod.outlook.com (2603:10b6:408:32a::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:23:22 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:610:77:cafe::16) by CH0PR04CA0035.outlook.office365.com
 (2603:10b6:610:77::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:23:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:23:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:21 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:21 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:23:20 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 46/69] drm/amd/sriov: enable VF FLR on NBIF
 7.10.0
Date: Mon, 7 Dec 2026 18:23:14 +0800
Message-ID: <2eb09369ddd417d1cf8a124e3826193141e04e0a.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|LV0PR12MB999069:EE_
X-MS-Office365-Filtering-Correlation-Id: 29b835fd-957f-4280-1195-08df544c1eeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: p6D4jsy3VOoNwWtCvvqr0+wia3p36uImpQ0ceJP8kxeL40nx0u9BM0oGWtwKMOFgvr+dxP2wnT2QYK74iFknfzzGllSxL7eZ5yrZDiI1slrdsX9BpIud++LuF0K2E7Q0/mgbcxRhOEEiWW/xhXZT+1WQ5vn/fAYfs1qoxyZyGV7G85d17rkgfHv/cvdiTB1sCzFiu36e6JXYqA6EjGTjauvVP6iAIAtLeNh+006YJoQCAway/chnVRv5deZZ+0rZHLopK/nEGBCxtFdUbOuVizBnnHbgdPfFVolSjySabKzUh3zV4zKm+PD6NaV8N+jXgxKsNVkfpw2atsLIluQF82t5XfIS9M/+7vnMOGMZP8JM336Sly082HvYb3Xy/MJzlDyLuXPUh6B6wN02Oy+/+M+OWD54T+iCdvQPgB3ZlERAh+z7he+ZtS/RAu+vGlTx4022e+4hyQH+WE0Xuho0ab1HY+JHIPULp9ehqsN+JjIjUaeSYRMXYNWWpEWlb9hqlqQBu221JD0OUnh3fbSiLs2sAReKD1Y7GyEixtR99Kn3WFsbHrzBhRgUlPwgTm3I9qREtpfm4iHMvRTeokg3Kle3cfsSv7Loxnjgs3Y6/3WJLjAQx3kIJf4m1/erOTDmRPNIcv88KRZWNmBU30rAiGhckZ/GXfwrubsi2V6NCcU2Tqjbosx6lIxTsd5Dctp3ufudOAipdk6yZooSlcoE6Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jHlASHiEKeE4UI/3NGGXQAmqsBq1Dqy14Dj5gF27HNNe6EWaLmYCCwXJxDSLc4csdltlznc8ZIryJP02qP9lUEmIXnLsljM6UTDGX/p5lUunxBEAP7stVoKleOncD1kRKQeU0dNEts1UoHSvA4EUkPsYRWTzwkXUFyE3Qve0OzpZ1v/ctaBUqyjVZ/+qWzWEX0al2WCBS1dFDBeHiMZqaT595iCjbZlF63E4Z+3/yspRqVt0MOsbWve5XzPnWiNTcAHBCSXUAtdI4oT8mRkTP2TCAISxNzejlZSD4KvAIub43rr/PVsRB7Tl3pyWx5T3NfMIQ0KSRWBSydQXAZpnv96zjHg+vTrWN+lD6FJvra2Kmp4iWjbgMz4EXIYgqpepjSs2Bb4fi2RgqnKdXmOCbmau0LhnyhNH02IGlpxNIT6t/lecGg3X6Ax8XmUqbOk+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:23:22.2302 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 29b835fd-957f-4280-1195-08df544c1eeb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB999069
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

NBIF has to set STRAP_FLR_EN before a VF function level reset can run.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h            |  1 +
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index d06a19b445d0..6735ea58071b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -87,6 +87,7 @@ struct sriov_nbio_funcs {
 	void (*enable_vf_access_mmio_over_512k)(struct amdgpu_device *adev);
 	void (*enable_vf_reg_write_access)(struct amdgpu_device *adev,
 					   unsigned int vf_idx);
+	void (*enable_vf_flr)(struct amdgpu_device *adev);
 	void (*disable_vf_flr)(struct amdgpu_device *adev);
 	int (*mailbox_set_valid_irq)(struct amdgpu_device *adev, bool enable);
 	int (*mailbox_set_ack_irq)(struct amdgpu_device *adev, bool enable);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index 37e2be81b9b8..9c832050f086 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -138,6 +138,18 @@ sriov_nbif_v7_10_enable_vf_reg_write_access(struct amdgpu_device *adev,
 	       val | BIT(vf_idx));
 }
 
+static void sriov_nbif_v7_10_enable_vf_flr(struct amdgpu_device *adev)
+{
+	u32 val;
+
+	val = RREG32(SOC15_REG_OFFSET(NBIO, 0,
+				      regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4));
+	val = REG_SET_FIELD(val, RCC_STRAP0_RCC_DEV0_EPF0_STRAP4,
+			    STRAP_FLR_EN_DEV0_F0, 1);
+	WREG32(SOC15_REG_OFFSET(NBIO, 0,
+				regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4), val);
+}
+
 static void sriov_nbif_v7_10_disable_vf_flr(struct amdgpu_device *adev)
 {
 	u32 val;
@@ -375,6 +387,7 @@ const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
 		sriov_nbif_v7_10_enable_vf_access_mmio_over_512k,
 	.enable_vf_reg_write_access =
 		sriov_nbif_v7_10_enable_vf_reg_write_access,
+	.enable_vf_flr = sriov_nbif_v7_10_enable_vf_flr,
 	.disable_vf_flr = sriov_nbif_v7_10_disable_vf_flr,
 	.mailbox_set_valid_irq = sriov_nbif_v7_10_mailbox_set_valid_irq,
 	.mailbox_set_ack_irq = sriov_nbif_v7_10_mailbox_set_ack_irq,
-- 
2.34.1

