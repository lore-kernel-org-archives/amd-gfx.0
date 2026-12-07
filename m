Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A0E606A33F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qDVWgq3i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A65C10F1BA;
	Mon,  7 Dec 2026 10:25:46 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012060.outbound.protection.outlook.com [52.101.43.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 867B510F1A8
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:25:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ijhIPPGvG/0M4/oKW86eLIFNXjmszcMLVYys3KPytBR3fD8eV1RicsRvu9M814MFhIAZcXOng8mtxUeGu20PT4R1tlHV9wC6jbKtvbrIlIlVPlgU6ZF2yXYa459h40uEFOOKiVWR+gZ5zXccYM/A4RucDrgxKLOpsKKf82lcEjOC9SVV9cIqUE5ArKu3Z6TwdddsGjStrKhfn9dCLQGz7qMjWPHFj0TeoB9WMvwvy4VfiuhM2qDrCokThBdUZQNRVySdWxXptVDPgrcjdxq3nQAAjeMopw5RqB+HYiD5e8CbEHQ+b0ZeOJiUpRAdl6JrGom2lNI/CBgkWi9GYyK1Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0x4teMpL+7N3L15G7mx2gmj+lV8GjCk4OwX8O8B+elo=;
 b=tSqfdUZLPCYtTRFJuXpvDlKfBX1KsUKs3cwfCfYdlTjTeuETW8NCDsAKcSfCm/PObJOSFmUB6lFlJx4qTPH9t8dPXXTFOBEs22tfD/EjGdSGl1mtClmyViy0d+mvrgMhGL5qOlV8j9ed8oatjMa21E4BYOkCAEG6QioVM//WjGvYx24CAWaqXs0OcDY7NS9QzS9Wizh7p12O/wwWQaRYbT4f1iBRGtjPZrjssUWfMsCanbH9S4ARuzSE/kQDz5Mzd5R5kAtuBcP5JEcaBmtvUSn1wLamOwFnwxgqcc3NpDi8as88KQZCiH72Rs7DQ7Kn7b+EBVo5Aetsph2awywRww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0x4teMpL+7N3L15G7mx2gmj+lV8GjCk4OwX8O8B+elo=;
 b=qDVWgq3isMCUuUXf8BD7eCotnBHoIHPQ45L8SSl+gHBh4l9Y4z0VtZS0/AGAhSqiFEjPAY+/U9PkOYwzfRyJ85fQ+RUtN9YnpfgCZkvpZWNbh+hbAG3cslXFV7Zw+JMJJ+qvhmza85GLOMhCkGCT0zW/GKWUU2vzRcxU6avvDHs=
Received: from SJ0PR03CA0254.namprd03.prod.outlook.com (2603:10b6:a03:3a0::19)
 by SA1PR12MB6847.namprd12.prod.outlook.com (2603:10b6:806:25e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:25:37 +0000
Received: from CO1PEPF0001885D.namprd02.prod.outlook.com
 (2603:10b6:a03:3a0:cafe::7c) by SJ0PR03CA0254.outlook.office365.com
 (2603:10b6:a03:3a0::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:25:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CO1PEPF0001885D.mail.protection.outlook.com (10.167.249.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:25:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:30 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:25:30 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:25:29 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 59/69] drm/amd/sriov: add GFX 13.0.1 CP_INT
 save and restore
Date: Mon, 7 Dec 2026 18:25:23 +0800
Message-ID: <10518e22c376f67d4b5b6362b96c43591d176ab6.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885D:EE_|SA1PR12MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 60992d96-c3df-4969-86bf-08df544c6f0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: l4SpyAuqMl2LJ5Gn7J42fKEhFqkvdc5mSa+fNaDRiNclKP+xTmM+hGOLsc4UXTSuX81Go78WYMj1DoILn3dwbbhQKAOBLAg5urLY53hzhLXnH+F293anqM+C7vl6qFJMuzlj45LnL30oVm7M2TZcai5+ZzWo2WMGWd8THziZ3AdFNqG5fyNwGM9LXKFCEE+Gs4xPDvTgZQoqCbtiWEd84v4HFQm9i+E2O7CMtAAEGy0RsMTOK3cbSYpmsQyfERW7QOOlCS8pISgESoNtVXblsv0DDMDHVbpx81BlppRjIqrqxgz+w5m8CJapFq9muQBRbUmnzya6v1pGSCqwPPgtctj91xCJMr4zKvAbxOE6MkC24TU4MBP9Z/LLcG6MVD3XlU8c4DAa28spglMaOloDQwtWz+tkFY88fXIGNErhJmfelIf1P1Dl+mxjSDQBVPhZcaCJhQGIN5TuvKxf1MPZFl56sMHSoP6yMOWITIRQciIJPiLWPh+ogDLpPKkz1cWNT/8T0XynqAcgvVfzfDE3Fcbs0n/qKlvcSLYcjCLaRhqHQbxiwsFIOuu9Sqiz55KlBn7iXJqzlT9SHnYtn507/XWiSjKAKzTchm6pYFoWgtwXY0g4XNPSajXGNHSGkQZ5MJS8Tuz8joNIjNE/qfI9R0AK5uNeen/Bn6ljO+BlpBtcl3npRdw/YE5vKPV4lJqG4Hj1zQflSwTojZCzR832fQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gPlpBw1VoM3J9OBM7/tBtwdPHkbq8B3xuiNdqmf5Irr3v4p7wrq4MpjLOgvYmAyIa1zL6cJ+dxH7Zo1oYJkGitZu9PTfwX2WkFeAuNc2iqMyh7l+W/+G7gtZ4qstRGNg9DA9vIQ7rmFurdQ1Net1O/LsUzp8P6ibV/DL0dISU0a4EQT3a1KQGdwjtiYjtUAmhX+svqLwRyApxX5bElexqJduOyDwjrTczGHRHw+nLWinl8pbCMJnvSo4IguMKneNThWcM2xNmGqI+Bw/CG4QJX8qTa+Z3qV+u/+DAtmefTWJkFc0nb6oOuirfyFia/uqLYD2sEI60ZFdsKxn1aAHXR7iWPTJa9sePx1Cdtz9dH2Y62FmxTfhk8pTZT61AOsqT392m+fd+BKKsr0dK2oSu/PBOzqNXoYKOab6u6lxNY0FQbVmCzoCeeRX+arbTPjq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:25:36.6650 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60992d96-c3df-4969-86bf-08df544c6f0f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF0001885D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6847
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

Save and restore CP_INT_CNTL and CP_INT_CNTL_RING0 through the GFX
provider.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h           |  4 ++++
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c | 18 ++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 672a1bd2090a..896bb7cf9448 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -73,6 +73,10 @@ struct sriov_gfx_funcs {
 	u32 (*gpuiov_cp_sched_state)(struct amdgpu_device *adev,
 				     unsigned int vf_idx);
 	u32 (*host_crit_region_caps)(struct amdgpu_device *adev);
+	void (*save_cp_int_cntl)(struct amdgpu_device *adev,
+				 u32 *cp_int_cntl, u32 *cp_int_cntl_ring0);
+	void (*restore_cp_int_cntl)(struct amdgpu_device *adev,
+				    u32 cp_int_cntl, u32 cp_int_cntl_ring0);
 };
 
 struct sriov_gmc_funcs {
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
index 2c18e2fe5187..d36aae33151d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
@@ -285,6 +285,22 @@ static u32 sriov_gfx_v13_0_host_crit_region_caps(struct amdgpu_device *adev)
 	return SRIOV_CRIT_CAP_BIT(GPU_CRIT_REGION_V2);
 }
 
+static void sriov_gfx_v13_0_save_cp_int_cntl(struct amdgpu_device *adev,
+					     u32 *cp_int_cntl,
+					     u32 *cp_int_cntl_ring0)
+{
+	*cp_int_cntl = RREG32_SOC15(GC, 0, regCP_INT_CNTL);
+	*cp_int_cntl_ring0 = RREG32_SOC15(GC, 0, regCP_INT_CNTL_RING0);
+}
+
+static void sriov_gfx_v13_0_restore_cp_int_cntl(struct amdgpu_device *adev,
+						u32 cp_int_cntl,
+						u32 cp_int_cntl_ring0)
+{
+	WREG32_SOC15(GC, 0, regCP_INT_CNTL, cp_int_cntl);
+	WREG32_SOC15(GC, 0, regCP_INT_CNTL_RING0, cp_int_cntl_ring0);
+}
+
 const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs = {
 	.get_gpuiov_ctrl_blocks = sriov_gfx_v13_0_get_gpuiov_ctrl_blocks,
 	.sched_copy_static_spatial_part_table =
@@ -299,4 +315,6 @@ const struct sriov_gfx_funcs sriov_gfx_v13_0_funcs = {
 		sriov_gfx_v13_0_gpuiov_get_active_vf_status,
 	.gpuiov_cp_sched_state = sriov_gfx_v13_0_gpuiov_cp_sched_state,
 	.host_crit_region_caps = sriov_gfx_v13_0_host_crit_region_caps,
+	.save_cp_int_cntl = sriov_gfx_v13_0_save_cp_int_cntl,
+	.restore_cp_int_cntl = sriov_gfx_v13_0_restore_cp_int_cntl,
 };
-- 
2.34.1

