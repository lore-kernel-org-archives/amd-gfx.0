Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2399D606A334
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5G0EdX+H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CCA910EFF9;
	Mon, 30 Nov 2026 13:31:53 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012021.outbound.protection.outlook.com [52.101.53.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB8FB10EFF9
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XMJ8ZV9P15nLXSFVVyz6GJf0Om0AcrMY961Zp9parZ48Em7y5DyeWArtad5YCAiMnXbPdmu79UV9+E+RmTZ2OlgPQ6YjMyvozD/5XaxJXW021/nzvtRnov6g5OuESloTgLLpbGkqB7Oqbb4+DhQB0nI0TlPFm8ywjOAmEDy1oiUT5IdcMrOjMghGRiDB+bX7u2DgXEHJjzKjY1WdBMisDujQg5Rjs/zb+y8U1XXbfSOSLBHunP4zQSU+Q3iE+CEHEwrDE1huu+Vd/XL+qPr8mT60dHsgQpeNfa0THB769Hs2xcMci3XGucnhHc37MoKYdblrLTVns4raXj51riwmcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w4OAt77ass8vPWI3nLXA5FBlIMu7+/G4hHvRweGpEDU=;
 b=GVQIqn9U1OtSVURlg9c4UreCU1ShkaJmUPfFcXmBBTcZSiFJm7jMLR2X+63RtO2AgXN3zO0jKGNrStsjPQHwsqmGidbO0YzfxEZ84Di9p/6akGMOQ1EePwgobjmZ8aCsQLwTc2hzsRQI8xJocfpASE2MptEbd8toZP4Uky7cBbl6CzSBfYt/1vbvNPi2DXvW4P0Om8uRdqpcV+e7GoyIY4YNKXlZPH0HWUIZNrubuabgv1mC9tsPsggikJ5AHuOWz4ed9U1rb4pGs9N/VowXLOQZ9Hx5gngebu10Jr2r24U7HywtZAYlbaGf4nNniJoi040ICzlEJ2EBwtCbi/AmqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w4OAt77ass8vPWI3nLXA5FBlIMu7+/G4hHvRweGpEDU=;
 b=5G0EdX+HtmEI1L0Zrg+gnpa9iJQFZaYA3thllqRWlLUdiZjAwYI/azLcxY98pQFJ36IIrKrstxZKU3Osj+g6ITt7e9HXBtyWf0unSB0PkwlinkL0JxXvvDdD8+HcaAY1FSodEcEgaub8AmMjNlumUPaRFBs/KddAMhgfx7Lp/7A=
Received: from SJ0PR03CA0293.namprd03.prod.outlook.com (2603:10b6:a03:39e::28)
 by BY5PR12MB4259.namprd12.prod.outlook.com (2603:10b6:a03:202::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:40 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::6d) by SJ0PR03CA0293.outlook.office365.com
 (2603:10b6:a03:39e::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000206.mail.protection.outlook.com (10.167.244.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:39 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:39 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 15/28] drm/amdgpu: add a helper for the GFX instances of an XCP
Date: Mon, 30 Nov 2026 08:31:04 -0500
Message-ID: <20261130133117.3281156-16-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|BY5PR12MB4259:EE_
X-MS-Office365-Filtering-Correlation-Id: 81648c82-a60f-4b39-4233-08df4ee64409
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 0fL1QdN+J/7X1TIbFpYLiD4eEK81+ogwUmqc4hFQ4VtRe3Jw0cWM2LvH0uWDsRfY8kDWgXM9lZzXjtCACTZGKBB5vSRmQX7jC/IHg9kg/axRKIC1shUoEtcrcmXgn77hnPfFAbZbt2fJluzq5rImKWmXfL7Yy4VrPIp1neoZisrKLWDMdjLNYR5Jx8reXVUyUynbd6FwqkZc3EHqHT8SSswqkQ4k9KMJH1yq/dtF2MyooJdL7cgA2q8DtPjbAVIyrhNcp0/WXOZV2TTj2xbKDPJiQaPNzr8ghaxn6GvWLobm/VfH/+yjDKltcKABOuLuPeVT/q/eJdS4QSORUBjIUwEU/CdwvLjv5omP1YVD417ZUJMi7bVROKYFAxmSMNn7RK/PGYp8nyf0uyhTj8b6mc7tWrtIu5DX2LgaNGaSCyACZGfVehS6f8qIa1F6JdZIbru/2dz/ijO37Kz7lGfFdBTTNcLQm3gQ7ntmbPSuf+6LlabO09iDXJTfeP/6cd1yzBZ5FVMhEAdewEF0xZqh6hpB0OK4A1HErkm1RINY/z1mal899BmiRKAnFjKrvNAK4M31OT5fsTKO1Zu3KHYrh2sXaOdg68dxQtddwXi/YCCV942NLkCgUCfMsiorYOaD45vShNznCIjnxGuTVONH9U9XsPaZLYbJhIzqistMIsrWqMiXx/0NN5R1sQfu7XGP+95FxnuUfI6wK4nTjjkrnQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tEqsl9F6iXCOl9BPjKx1JwwWfP823tNriMTRsxLXUUW9Cvx+8s9EkZhR1+RVAeiSeuAEDI1rXSK5tWDoqa6CYzGtUr0mw1ynbEPTRpAL2DICtbpm46hErGuBAmB05AC4T/GktSUCy8+Hdixi7uKHLGnrve0/WjypwinVzYe9wQFw8vU6b1POmszVSR+mzXtlB9OX9eXLBEUBCzE/za8d3rgkOraNgGiBGhttfhnm1ztPedu9Lob7zxIhq3F+VBEWcuNAFoD8O5UsvfIkRGKXaiLGAN5fWl198dce21gcKaYrlh7m4BNhfLzVcIahpjXghj+BFRhBiFeVdwvKdMIsWL97gTstcsKzmIx3bJBHIAHh4DA5PodYjeAygSq64mzlKrnrdlOy34Sw8TOdT6ggCxO975QKu0bS9XOELVGi+okpIX0RC1H7eKk0vYBQr5VP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:39.9811 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81648c82-a60f-4b39-4233-08df4ee64409
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4259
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

A profiler feature that works on the GFX instances of its XCP has to
know which they are. Add amdgpu_profiler_xcp_gfx_inst_mask() for that.

The mask holds logical instance numbers. A GPU without partitions has
all its GFX instances in XCP 0. An XCP that is not valid in the current
partition mode or has no usable GFX instance fails with -ENODEV. The
mask is read under the lock of the XCP manager; a later change of the
partition mode is not followed.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 44 ++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h |  2 +
 2 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index e44bcdf45b68..b913b9d4497c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -275,6 +275,50 @@ int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 	return ret;
 }
 
+/**
+ * amdgpu_profiler_xcp_gfx_inst_mask - the GFX instances of an XCP
+ * @prof_xcp_mgr: the XCP
+ * @inst_mask: where to return the mask
+ *
+ * The mask holds logical instance numbers, which run over the whole device
+ * from 0 without gaps, also when XCCs are harvested. It is the one of the
+ * partition mode at the time of the call. Takes the lock of the XCP manager.
+ *
+ * Return: 0 on success, -ENODEV if the XCP is not valid or has no usable GFX
+ * instance.
+ */
+int amdgpu_profiler_xcp_gfx_inst_mask(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				      u32 *inst_mask)
+{
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	u32 mask;
+
+	if (adev->xcp_mgr) {
+		struct amdgpu_xcp *xcp =
+			&adev->xcp_mgr->xcp[prof_xcp_mgr->xcp_id];
+		int ret;
+
+		/* A partition switch changes the XCPs under this lock */
+		mutex_lock(&adev->xcp_mgr->xcp_lock);
+		ret = amdgpu_xcp_get_inst_details(xcp, AMDGPU_XCP_GFX, &mask);
+		mutex_unlock(&adev->xcp_mgr->xcp_lock);
+		if (ret)
+			return -ENODEV;
+	} else {
+		u32 num_xcc = NUM_XCC(adev->gfx.xcc_mask);
+
+		mask = num_xcc ? GENMASK(num_xcc - 1, 0) : 0;
+	}
+
+	/* No instance, or more than there can be */
+	if (!mask || (mask & ~GENMASK(AMDGPU_MAX_GC_INSTANCES - 1, 0)))
+		return -ENODEV;
+
+	*inst_mask = mask;
+
+	return 0;
+}
+
 /* Called once from amdgpu_device_init(), before any file can be opened */
 void amdgpu_profiler_device_init(struct amdgpu_device *adev)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 785867d280f3..7ac263799184 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -160,5 +160,7 @@ void amdgpu_profiler_mgr_init(struct drm_file *filp);
 void amdgpu_profiler_mgr_fini(struct drm_file *filp);
 int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 				  enum amdgpu_profiler_feature feature);
+int amdgpu_profiler_xcp_gfx_inst_mask(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				      u32 *inst_mask);
 
 #endif /* __AMDGPU_PROFILER_H__ */
-- 
2.56.1

