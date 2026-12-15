Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEC2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GkN17KlX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C82111122C5;
	Tue, 15 Dec 2026 21:18:47 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012046.outbound.protection.outlook.com [52.101.48.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1C351122C5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:18:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wzdNAflJsnluRB1t1TPzEqpnvgZ7K7QrlLleagrxkSKQb4JBSqX9M5pWWv/MB2lyQLqj7Jm3SvMXiv2JHQEmfF0gdiUXeuWGIKi93Pv/1DX/3GLS98f/mtgQtPfLAN5LDxB4z/sV8TYW9OOI+K63/wqwPVHNwe/65LQY00DSGl+iGq9wuIKT//vLrtsDLue2sdjlkAjwO78F27FOdGCAokyLVDNKfoplxGCukF2IW2P4aXVIoHGtCfRvbzsdOeJoxLia7SQGke7F0hmDDdL/E6IXorrL4UQLZwzN8dKFQks7am+0Y9tk+CP3Nyi4q9GWvC8Ew8CEZKPAn3MrIpkCXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LJ9M7a1RSGCK1WX1Qmafc2wH+VMiSN+WesPRQHlATtk=;
 b=HxTndaABVrDiEFYZ2pdnO0f2AlTMQp66FtrLWd5zShs0QBhNXnuKKr4TKQ6RgUUEdCVWt/zrG50TUPer6k0l2ZXch/GcqLoAFRp6TucOhEJFeP3ZdA+PTMsvADbkVzrHQL12ickPkQHQECx/Xrn54VMZMUcTL3MTZME3OUhfq081PO7VKvMM/ZpbOvnFNrjSjItJ7FCYMFGR/qiHZZzBSRmkfmZx81aXqvjBmRoe8RkCzKouFbONgbjWsgrbZLBm9BJGjCr+NyVAb109uQmORLHRvTDu/zyqP6TH1BexxtMCXS/NvMOUk+SjBnZsCkfUhncAa61mtGc3MZeLURMi/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LJ9M7a1RSGCK1WX1Qmafc2wH+VMiSN+WesPRQHlATtk=;
 b=GkN17KlXMa4f3wE+a94c7HqBBOztN+kb6azouVWV7pfhWLWAjo1wh3u1cEOrYzEXMcn3a6Eh8aOoPiBMB9dKkvS72o+BjhFGruQSuF4aMx4mq3lR1qr+dzPZZLssAlXL3GYj6NYIxm4vnJST/l7TQQORoK/TXA5X0iNrfib5/N8=
Received: from CY5PR15CA0180.namprd15.prod.outlook.com (2603:10b6:930:81::22)
 by DM4PR12MB5747.namprd12.prod.outlook.com (2603:10b6:8:5e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:18:38 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::a4) by CY5PR15CA0180.outlook.office365.com
 (2603:10b6:930:81::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:18:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:18:37 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:18:36 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Deshui Guo <deshui.guo@amd.com>, Chris Park
 <chris.park@amd.com>, Charlene Liu <charlene.liu@amd.com>
Subject: [PATCH 13/29] drm/amd/display: Set DCFCLK hard min on DCN315 low
 power entry
Date: Tue, 15 Dec 2026 16:15:06 -0500
Message-ID: <242834380549b85228498717dbb0894cee582bb3.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|DM4PR12MB5747:EE_
X-MS-Office365-Filtering-Correlation-Id: 9690299f-3f0e-4063-b827-08df5af0fc1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261009223027099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: 9MkNQ7GejfkOF38vm7MFZU6tdgrjwJagBviDTM47E8CwR5tBek69gstEpxct3l9Z+izx1M8sMS06sPki2S9+SZ1m6hNAoS5YgYld9pGCNp+x9m2pl2nkd5tSzL7rTRQKPouJteQxwh/wq3MVpBn/TV2qxitMKoIlL2tWy9dKahT8Sas9bszGL2SacFhC4JOC4BIfJHu6X7U2pIOj9SVZGMOpZ/XGSgFvuDMRUFf7dewFE1nO3ADuWfu9RXUSUkZvh6HRBaKHJOjN8J2vUucZTxSLl0YRghhtS0rnhojTEWdh5mvLk5JwcoJmdhm9XzlXyzosnfIKMaJjQQnaGDcxNj3k0Zok2WPbDRFpgV9tAlDrGldBFfIpMH4fsyT026zYzCjvbpJ6p3S5aNNI5OuK64BEIQ8VU7SRIknPxiFihshWFzt28Dn6A7AQAWkCqbVzZs4unRG6PEbkpRZ3a5lLLKO3vFjfnsPfBEWNL92r9Fvuk4KOc1AF1YAdOGQDpT94u4kN2yVxxJUureJUwTMTBjSZc+Fpr+uQw5DgPrvh8g39sce91kf0qOIaSannBkC64gprmOnwHKHEvxwl7EG6U5MOShnEEs2ibbeozSmv9Zin0Uzy610LmegArzqjXSSBCZvenMCvEVlU7hzsahM7TcoN3RStBH7oSn7BpSCC002uvDYKpEBgIYm5smTly0WtEi+h6HXMco4hY9aV0ZCNDg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PYrKJI9QPvB0Dy1xMZp3mo4w+vgvJGKzv+UVm5Ydm19kl814M0tU5DV9MkTUJVANYtW8PDN/xOrAL8b8QY9+ITxAvJKCuqIBQHHj3NML0HdVt78EdRI1sMX1IFpSONA+kmxZMnaR5BAKtk8vCDUdp2dYQZ3GbgWB/Cza0LECCEhpKOQSTDxmex3uGXErOS6/NmtqcCNAn4+D2kquRjtgbYprMAW0THRotWprTG83yyNkpXJxV9Uoc70++lNFpAdpgb5DadNNiBV2A0xqChzCjKXB+jFYcNZPXoORqyIHN7t1f42KlIbWnTVliZbAm1q/dyQeFT8WeVc/vcBwX4OfJG+jvwiFJLH7VMEFKV1d6xmA4BuWu1tDL/dmMQZlLYaFphFWrUSmXuqrJnrCUJ1tqDsnPw7z64kGHG9Gk8V1ZBShdu0VyngGoG5K3f0qg4Hk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:18:37.6851 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9690299f-3f0e-4063-b827-08df5af0fc1c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5747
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

From: Deshui Guo <deshui.guo@amd.com>

[WHY]
After S4 resume on DDS systems, the internal panel stays on the dGPU
and the DCN315 iGPU has no stream. No display commit runs, so
update_clocks never replaces the DCFCLK hard min set by VBIOS at boot.
The boot floor keeps DCFCLK high and keeps the hardware out of its
deepest idle state, even after the idle optimization message is sent.

[HOW]
In dcn315_set_low_power_state, when there is no stream, request the
lowest DCFCLK from the clock table (bw_params entries[0], populated
from the PMFW DPM table) as the hard min after idle optimization is
enabled. Skip it when clock updates are disabled by workaround.

Cc: Chris Park <chris.park@amd.com>
Cc: Charlene Liu <charlene.liu@amd.com>
Signed-off-by: Deshui Guo <deshui.guo@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c    | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
index 374b4fc092e6..7735e4e96a06 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
@@ -605,6 +605,7 @@ static void dcn315_set_low_power_state(struct clk_mgr *clk_mgr_base)
 	struct clk_mgr_internal *clk_mgr = TO_CLK_MGR_INTERNAL(clk_mgr_base);
 	struct dc *dc = clk_mgr_base->ctx->dc;
 	struct dc_state *context = dc->current_state;
+	unsigned int min_dcfclk_mhz = clk_mgr_base->bw_params->clk_table.entries[0].dcfclk_mhz;
 
 	if (clk_mgr_base->clks.pwr_state != DCN_PWR_STATE_LOW_POWER) {
 		display_count = dcn315_get_active_display_cnt_wa(dc, context);
@@ -616,6 +617,13 @@ static void dcn315_set_low_power_state(struct clk_mgr *clk_mgr_base)
 			idle_info.idle_info.phy_ref_clk_off = 1;
 			idle_info.idle_info.s0i2_rdy = 1;
 			dcn315_smu_set_display_idle_optimization(clk_mgr, idle_info.data);
+
+			/* Without a display commit, the VBIOS boot DCFCLK floor is still in effect */
+			if (context->stream_count == 0 && !dc->work_arounds.skip_clock_update) {
+				clk_mgr_base->clks.dcfclk_khz = min_dcfclk_mhz * 1000;
+				dcn315_smu_set_hard_min_dcfclk(clk_mgr, clk_mgr_base->clks.dcfclk_khz);
+			}
+
 			/* update power state */
 			clk_mgr_base->clks.pwr_state = DCN_PWR_STATE_LOW_POWER;
 		}
-- 
2.53.0

