Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0F0606A335
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=h0qMlk/u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BE9910E60B;
	Fri,  4 Dec 2026 10:53:53 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011053.outbound.protection.outlook.com
 [40.93.194.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C1EF112E3F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:53:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wXCk8aFKKCPSDiLFvZ0ckGfdXe/Xs6QgKPAcacqoyMXepp0+IcqJNCWMXDWfOIQJDGlJVJY4hoKUmZuiWL6I7y+qQyAoQXh+LC9HbOB20ZmoCQ3i4qRzB1jXh7hlBYM9E48iX3dk/QpWGUHgjhKRzyQmp2QWyuxaz4uqswnbz//0F4FMwlavAkdLIpeU295q5SmByWxxXx+41FCDz+hZwdr7WPeqoTulxKKLyF2+8slWqGBXaxhS1MXP2t3C8KYd/h3lNF3wwbfl9DU69PLboaqbQWqjUl9uRXlduYe9rtE6Qvyuou+FaR6kmXe/ODmNKYSklEMpVI+rTGZhdlM+Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P1A2UmlfIvdDRv83LybotxdYx7uqwBSQ+etoUU0ot+o=;
 b=ZiWDZ5QSLmAliOH57lZ1OW0XiuQHTcargEtlJ25O8VwUZHqJrG4E2wGA5flYMmKP/KhXMZKHtt/y6eigIoRDHq0eI+KwkJqZkpyDlhkYonITaATDpKL7by1S19CS30mhL+1Xn2nzucp04NiCY94aHG440xksUbEyfr2FhooVqi7j/PRspfgx2vqI++nErNgtAT5W1gzR/Hk7xgxyDaZU4zJjFK1ZryuTEqhtAVS9PKlouNzdJppg+DgY9ldZTsc0Z93UkF3w5Pg8FtJicJk2CZgKj2Y1DhR/+JYFMXiq5/ZZRCK74R/BbCt8Q09QPmA2UjBz3a62qg4CgOesTaWSbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P1A2UmlfIvdDRv83LybotxdYx7uqwBSQ+etoUU0ot+o=;
 b=h0qMlk/ueBwXxO5SPlsj4OEd2Q7atk58yaqIQF5NBsV1JzbQ/8NVJVKrMZFb8qBeUVxi4Bo3SKFnKR3LWfl4sMGO0OBtJ5bkOL6ldVG+ZQ7/Gmv7ez+qKuEgUdSfm/RwOzL5ECejzupcyJA8EuKA9E9yNJsaDfhy162QXWHgRYg=
Received: from BY5PR17CA0069.namprd17.prod.outlook.com (2603:10b6:a03:1b8::21)
 by IA0PPF84D37DD5C.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:53:36 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:a03:1b8:cafe::64) by BY5PR17CA0069.outlook.office365.com
 (2603:10b6:a03:1b8::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60F.mail.protection.outlook.com (10.167.243.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:53:35 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:34 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:33 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 09/34] drm/amd/sriov: load PF RLC firmware variant
Date: Fri, 4 Dec 2026 18:53:32 +0800
Message-ID: <d1329ff28f2b7bdb94afbc51609eb75c371f5e1b.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|IA0PPF84D37DD5C:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a466789-2a82-46d0-f0e9-08df51f4d87b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|261102123227099003|261022115727099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: bfzgU1pYzLLAKwkSKsQMLl4UAgMahOVGM6ook18NQj9R6p0FwvTgQBz954rgvbWM/+v+5MsAMaaYVQwamc7XXyg1de/Lw1Inx0g91miBLKqxTOkB6qCUCW0I2Wk9ny3tV/n9p+SPq4RfHTPPLcWSX7ywiuH9ZREr2xSkYMaZWqb08Xn4ilKJCNraLx4kuYOTBvg8G6q+oFkDbcLkWswfimcLXS7cN7f0WGl8p3JmTOikfO8mFpfl0FAKhbK8GL3vb94KFglvcDItcLeC6q+3L7jmBZ2Ov3YJr4eFj2nRl9ni9XBGhJ3FGHpB2P51lSY0ierlTtrvgcrOpu6QHw+U3OobzNOVYfPXztgaAQHtQb0Kw1zMDb+Zy++HxkHt/bvqQ3oIPzKVDNlu1zEXLsRN5wbBsXCMgCBF9g0m8hveNkZDFlEXpt6fjmGgGKgggLscNlFJhYde6iD3W4pGSGffTo520CUe/ISkbj746ogEcvc7sfZmsUGSlLdIU7VgTIEta1XYxG1RGheKBZb0HUXc2F9v6srsllZggAlHTy6357v0+gJO1SCtoXLXixULgtGifLtEKq1mjq8QSQZ0ujPwtd4HpqyAtV9hZzO/kzQa6aWOT/N14aWq5Z6XFvw7tnPGJVcLnfP8QOpy9XCPnQnUKXUb6zmn+HC8ZEMQl+veJ8ti9K4bEwHIQHOo64zOgjsqLAEta1I/xSHCBHkr9pgj/A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(261102123227099003)(261022115727099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oy2wsvSq4orQI1pp6wZG1c+NRq8dNvQnKu/jKf4Zqw8PFgyUcdGmHQQWDm5YFelyjW8yLVRwNySN3eiXVnWCxbc3tB4j84EHpHEGB6eYvJ3ptFBO4CiOnDiVf0etRFkwkuKl+a06FaVpkj19chuSBUexOSiSs/ru/t5m1kwyIrAtHegQpk4ulSptu7BcBOwbUImjw12Y+k3GtgHWYs+G3EFaqXhrMmHkMmoyZAJ0SWIfFxu2U7RlWq6KR8jSk9R32o5+wWFNI2ku2KtN5/iSV37YvqbHo6RUgTn0kC+NIf2SBVoLg/6ZEqcHARlsWpRqI/A63vv+JT9awySBgw60Isv1yRBxUIP7I5woVUBL+QsCd6F3RprkosIac93rU3jpzJlSJmqKwnmSLCZbty9L4xeLgOexqNELMSgZWgT9mB83ZEO+6v8KQWgsuWtIFSE8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:35.4646 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a466789-2a82-46d0-f0e9-08df51f4d87b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF84D37DD5C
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Load the SR-IOV RLC firmware image on SR-IOV PF hosts and extend PSP
firmware staging for the additional RLC slots in the PF host bundle.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>

Acked-by: Alex Deucher <Alexander.Deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c   | 6 +++++-
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c | 6 ++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 488cf0ce81be..3ccde40643ff 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -72,6 +72,7 @@ MODULE_FIRMWARE("amdgpu/gc_13_0_1_pfp.bin");
 MODULE_FIRMWARE("amdgpu/gc_13_0_1_me.bin");
 MODULE_FIRMWARE("amdgpu/gc_13_0_1_mec.bin");
 MODULE_FIRMWARE("amdgpu/gc_13_0_1_rlc.bin");
+MODULE_FIRMWARE("amdgpu/gc_13_0_1_rlc_sriov.bin");
 MODULE_FIRMWARE("amdgpu/gc_13_0_1_toc.bin");
 
 static const struct amdgpu_hwip_reg_entry gc_reg_list_13_0[] = {
@@ -614,7 +615,10 @@ static int gfx_v13_0_init_microcode(struct amdgpu_device *adev)
 	if (!amdgpu_sriov_vf(adev)) {
 		err = amdgpu_ucode_request(adev, &adev->gfx.rlc_fw,
 					   AMDGPU_UCODE_REQUIRED,
-					   "amdgpu/%s_rlc.bin", ucode_prefix);
+					   amdgpu_sriov_pf(adev) ?
+					   "amdgpu/%s_rlc_sriov.bin" :
+					   "amdgpu/%s_rlc.bin",
+					   ucode_prefix);
 		if (err)
 			goto out;
 		rlc_hdr = (const struct rlc_firmware_header_v2_0 *)adev->gfx.rlc_fw->data;
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index 4d494eb5ac3f..de2bcdc3a86e 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -746,6 +746,12 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_RLC_DRAM:
 		*type = GFX_FW_TYPE_RLC_DRAM_BOOT;
 		break;
+	case AMDGPU_UCODE_ID_RLC_IRAM_1:
+		*type = GFX_FW_TYPE_RLX6_UCODE_CORE1;
+		break;
+	case AMDGPU_UCODE_ID_RLC_DRAM_1:
+		*type = GFX_FW_TYPE_RLX6_DRAM_BOOT_CORE1;
+		break;
 	case AMDGPU_UCODE_ID_SMC:
 		*type = GFX_FW_TYPE_SMU;
 		break;
-- 
2.34.1

