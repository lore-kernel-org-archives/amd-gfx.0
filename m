Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48E2606A324
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cusnolmN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D63011227E;
	Tue, 15 Dec 2026 21:09:52 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012046.outbound.protection.outlook.com
 [40.93.195.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE52B10FF6D
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:09:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CQR6CKc3EDNUDkZKs/6iv+lXL4dwOgYqS0qYE+W8Ip8WdTeVYoDpUiGzOaWjbE8VtP4d7NBQvWhNWPRCJP2KeIWTML60sZui3vNx6wAKcpJ3Kz/+8Yafj+kVe0/4Uw4Dx/vpMuHF+qTZqJbD9luV1+lFdhOsLNYWOpuYHfmZQZ5U0+kS5AIfL7kqQMDOV5Ygb46gli/JBkoqQ3jwn89VsqD7hgdUr3HFZsAYG/gP8jvBd2c9LPKyo8wKp/xmvQiwCqnBsVwcTXS+sdKLNN/2PUwqFI65dBctnOL9Du7yipHoQM44vLjz9jvYhdgcq11w4/TagTygRM/NTI6f1CuvNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qKn1sdM/2KGacBZADfptzy2tbm6708oHD2Rvk5PUovg=;
 b=vlJuWh32xEheEs2fsv4dY4M/oqdAQOnSU9Ss0fCfCLkfMdmEjc7JyYcp2V6ezbJCgHopaoBzVm4r0XVBiJ1TgsYf8ERaHn+5FpZIP5866bWPpNBb+U9J3U7UAvHEgYgcNCkSJO1tbzOSK0VuvLi2pW0ixzsaLnSOevp2fZ+Gjr4tkPjGTDTzyd6TH70vFXzqad59ylwbN+XCkdw3DF86JLeTC6YOS0s9v3nZHAB9EsvixYLVJSrPwPalKMLrugNetxYWQV5/VG5THGjevmhGXstQSzAy/okp8IcxfOgoKNipGFtyRCUBKot+ltz1iIXH+fA2Lyu3HFO7z57yzNG6gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=bestguesspass action=none header.from=amd.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qKn1sdM/2KGacBZADfptzy2tbm6708oHD2Rvk5PUovg=;
 b=cusnolmNfSv0BvQKxn4RT3MuLyj7Lj/QPZXg5j5qLl3UT7QaOywiIW2RkfHHAyk7On2DUZOCzdyUoEQCwDk3LTP+J/jqGUtbykz98zy6rtfFte7JBc4AQL/299O+aobUzOypSlgP39mfN2+yFZuKunhRupiqAOl+x5bzpWyqr78=
Received: from CYZPR12CA0012.namprd12.prod.outlook.com (2603:10b6:930:8b::21)
 by DM4PR12MB6399.namprd12.prod.outlook.com (2603:10b6:8:b7::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:09:36 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:8b:cafe::22) by CYZPR12CA0012.outlook.office365.com
 (2603:10b6:930:8b::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:09:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:09:35 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:09:33 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Alvin Lee <alvin.lee2@amd.com>
Subject: [PATCH 01/29] drm/amd/display: report alt-channel support in
 capabilities debugfs
Date: Tue, 15 Dec 2026 16:08:20 -0500
Message-ID: <fadbd056849baf831cbc475f7cb4c26560332d21.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|DM4PR12MB6399:EE_
X-MS-Office365-Filtering-Correlation-Id: a927ed59-1e30-4dc9-3ac8-08df5aefb8df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|22082099003|18002099003|261026140227099003|261009223027099003|10067099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261022113327099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: ap8teaLPKEjoyCH6wXoxeFev/Dvx1ALSwaCwmAT8vukngAXL/4c4rTbP6Ll9Vq9+SJBqpE0KyNU2wgObOiP5qqkfHdDMW6lJb2frJMEtJ/u99h+4R047J/3R7CD12BjVjjubeE7m+r+7MaKndDWDBjk2I98ExnE43af7+7oUiWVQ8dCLogXcm/Va5RzZLc68KzOBuriZMMTLIKgkty4pVsB+j4UjFecTEb1Xs8UrRWLXscZW+I4JT7Oh/w6MWWiCrOUB7zc+ArQhZwQNxLEZcAExoIRFwMTcV4/p4bk20L7VfqIAAfOx0VoQEbV3NnSwa9Iu3BhgrRMu3aZEsDfxXIEOGLa4cfeYkpBtaY/B78YQBpAazfu75SxTlAVxgqmwJmY5UG4stRu9SjbIYmLL5ZYJlaprGiuiV14xO3rlm6axvy5mm/j+Y5bUocY+jxaUK4ELutKNSKBIesC067aVk1Z5tizHTVMi8z7vQW5sQhEoc7837xQghBx7m8C7oWjQtkDvfKl/LHlape6ruZDK3nUeaRlRHUflsr467pVOzS6OTeYKvWoqk4SLn3y+DGVBHFbDQqBmK0CZwALc7Q3puItpkGw+Srxd65FzwfORHMV2eb/cEP1raEZJ2DaQvwOvqY4+P+xOpBDlO065TXQshHq6Knd1Hagz7TDKRmmvxTSZVG7sOJ18epJJOLJZAmdEeY7S1MkOgUezbtolhEqHtg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(22082099003)(18002099003)(261026140227099003)(261009223027099003)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022113327099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: L0m4ymuNeEbSYdolVOjzgTwLegq+BjQO6Isglq5/oR0SudIQcqabXseJ3oU+sugVq9i8NiteYLUN9WVDC/q16BkebRYAeiGNVVnAYwh2lQ1HB2t42hDeXpOqZ7lIfWepWIdvuYXxhs6TEjt0V/LiNBXEhtjGYvpr0zr0wJR9E2cT8NF+YeoyqXbI3ZwSzu2AFZwOoPks2KVXXEH8D9y73ujy1S0pg4y7p9AFS3wmcWyS/CnHaoMu32F7gFPOeRpE/J3bcqV5MJMqCdmTlXqhQHpyZmOJTwZ8/Du5fcVZmIngl9cCQYpp1u9N49oRhAkL6tGVYw1YFi/+PxHawA5sQxH7E3IvFL6MQQrMK2ti40HpKIwciQsV8zmf3wTXiteGXt2UDrr9g2LBP08WPhpoi652nCkQGbMLtGMiyyAPYx+AkDhtrIyP7ZXz3Klumxfa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:09:35.4367 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a927ed59-1e30-4dc9-3ac8-08df5aefb8df
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6399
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ivan Lipski <ivan.lipski@amd.com>

[why]
The amdgpu_dm_capabilities debugfs node reports MALL and SubVP support
for IGT, but not alt-channel p-state switching, which DCN60 supports.

[how]
Add an alt_channel flag to dc_caps and a get_alt_channel_en hook to
dc_cap_funcs. DCN60 sets the flag in the dcn60_resouces file and
implements the hook with dc_state_is_alt_in_use().

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  | 7 +++++++
 drivers/gpu/drm/amd/display/dc/dc.h                        | 2 ++
 .../gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c | 7 +++++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 58eb418bdf32..c94ebf8c9417 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -4343,8 +4343,10 @@ static int capabilities_show(struct seq_file *m, void *unused)
 	struct dc *dc = adev->dm.dc;
 	bool mall_supported = dc->caps.mall_size_total;
 	bool subvp_supported = dc->caps.subvp_fw_processing_delay_us;
+	bool alt_channel_supported = dc->caps.alt_channel_support;
 	unsigned int mall_in_use = false;
 	unsigned int subvp_in_use = false;
+	bool alt_channel_in_use = false;
 
 	struct hubbub *hubbub = dc->res_pool->hubbub;
 
@@ -4354,10 +4356,15 @@ static int capabilities_show(struct seq_file *m, void *unused)
 	if (dc->cap_funcs.get_subvp_en)
 		subvp_in_use = dc->cap_funcs.get_subvp_en(dc, dc->current_state);
 
+	if (dc->cap_funcs.get_alt_channel_en)
+		alt_channel_in_use = dc->cap_funcs.get_alt_channel_en(dc, dc->current_state);
+
 	seq_printf(m, "mall supported: %s, enabled: %s\n",
 			   mall_supported ? "yes" : "no", mall_in_use ? "yes" : "no");
 	seq_printf(m, "sub-viewport supported: %s, enabled: %s\n",
 			   subvp_supported ? "yes" : "no", subvp_in_use ? "yes" : "no");
+	seq_printf(m, "alt-channel supported: %s, enabled: %s\n",
+			   alt_channel_supported ? "yes" : "no", alt_channel_in_use ? "yes" : "no");
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 2e4bfdb2aac9..75e9096d18f7 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -437,6 +437,7 @@ struct dc_caps {
 	/* limit of the ODM only, could be limited by other factors (like pipe count)*/
 	uint8_t max_odm_combine_factor;
 	bool utm_support;
+	bool alt_channel_support;
 };
 
 struct dc_bug_wa {
@@ -564,6 +565,7 @@ struct dc_cap_funcs {
 			const struct dc_dcc_surface_param *input,
 			struct dc_surface_dcc_cap *output);
 	bool (*get_subvp_en)(struct dc *dc, struct dc_state *context);
+	bool (*get_alt_channel_en)(struct dc *dc, struct dc_state *context);
 };
 
 struct link_training_settings;
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
index ae7e4d0a4f9b..bb6d77185c04 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
@@ -1835,8 +1835,14 @@ static void dcn60_destroy_resource_pool(struct resource_pool **pool)
 	*pool = NULL;
 }
 
+static bool dcn60_get_alt_channel_enabled(struct dc *dc, struct dc_state *context)
+{
+	return dc_state_is_alt_in_use(dc, context);
+}
+
 static struct dc_cap_funcs cap_funcs = {
 	.get_dcc_compression_cap = dcn20_get_dcc_compression_cap,
+	.get_alt_channel_en = dcn60_get_alt_channel_enabled,
 };
 
 static void dcn60_update_bw_bounding_box_fpu(struct dc *dc, struct clk_bw_params *bw_params)
@@ -2071,6 +2077,7 @@ static bool dcn60_resource_construct(
 	dc->caps.dp_hpo = true;
 	dc->caps.dp_hdmi21_pcon_support = true;
 	dc->caps.edp_dsc_support = true;
+	dc->caps.alt_channel_support = true;
 	dc->caps.extended_aux_timeout_support = true;
 	dc->caps.dmcub_support = true;
 	dc->caps.utm_support = true;
-- 
2.53.0

