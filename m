Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B20606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j6sywCG6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E48AA11259E;
	Wed,  9 Dec 2026 19:09:59 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012057.outbound.protection.outlook.com
 [40.93.195.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CA7311259F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GaTsPY/qn+Y8bpzIA3wdwdHF5FrVAe9SEQ1AY1xGAxGWFP0HCPWdPwDfUxsMT87xPr0+gFvO/4U+FkES5fvcP/flPh8Hfif1aXazm6BkcKfKW0Tf4Tm8T2fxdFNI/gAlbk6R7qLKJqtK7+w+BMYmJ02qz2yn+0MVi8vWk4FnyL4dYLXNEpnMKd6EIOgv+rZRMfC8OL1rUqZSN7b9wN7afXKL8Fmb3u37wJHcsjsZVA93Moo2FYJUmIx+j1TGSnXWQGXDDo+lB/b6cCQn+0TSWp67lSsTV9xGCPy7CzRDOlDhGJurE2mpiDmNNozUm18QgzEHLOekbQSenYEATDF0tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o1/k/n+8MizX8P8H2PMpt1Di5hMNQbeoffVCsh77kYs=;
 b=SCjNOPqBqfbZ6F3zg6P6JY26JqPM2x7zg92Do4vJVO9DAtgoPYFA/FSmp4qOSJ5Sg15RFJ6t8DHsWGeujz8E4Lg7iFFQdWn3XyqENJfr4qE4BhojyBRsPc69NVdcEA6S5+LolnKFVETO+N7WTQS175C7rFgduMbIrCFUKQIAE/BFPPLxXxPG8qYkgjhHZegK6KbnO+6cs+v+g62xPn9jeMSjYHeOJ5pRCls3d2CQNr5YXDaDQn5VgtJ1oUeHsF9NfnIMSDkIMyDNR5VfXUogSYrCYQqdOe2NWfOL5UeCuFVwABPR6miXGByvDOrJ8tXH5bRc8k0Z1iWfs0RQWtkP+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o1/k/n+8MizX8P8H2PMpt1Di5hMNQbeoffVCsh77kYs=;
 b=j6sywCG6Z5e6oA5FSS34OQn4TkHx63asy8LMjONa5OzJo1fTy15nIhgJx/44WZ6tf/WrFfgAjx4UIBdp4fgI69TKXFeZ/wxlR5ugv5UK5qWEtCO1/b2oRLpXRdPnV9b7uWQMGwKZGdx9g+8bEQW0G3h2v70IpxNh9/6J7sJ25mc=
Received: from BYAPR05CA0069.namprd05.prod.outlook.com (2603:10b6:a03:c0::15)
 by PH7PR12MB6396.namprd12.prod.outlook.com (2603:10b6:510:1fc::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:48 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::3f) by BYAPR05CA0069.outlook.office365.com
 (2603:10b6:a03:c0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:48 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:33 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:32 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Dillon Varone <Dillon.Varone@amd.com>, "Nicholas
 Kazlauskas" <nicholas.kazlauskas@amd.com>
Subject: [PATCH 30/52] drm/amd/display: Block CAB notifications per ASIC
Date: Wed, 9 Dec 2026 14:04:18 -0500
Message-ID: <20261209190716.1867917-31-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|PH7PR12MB6396:EE_
X-MS-Office365-Filtering-Correlation-Id: a8fb7fab-5cc4-4f6e-db2b-08df5627fe99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Q7dYgOaGTYLDDEJapLEPxBrktGv8BtRYXlYQZZvaqxvWPcGEo3DNejTFTXxmq0t1+ZPivoWMQCvKu7+tUJ7aE5g2hZZK9s+k5tHFV8P9wz3AJWBZhUmXyNK15BZvquiIOQZUufx/MQxZPdM9AMZ1HXRtnB2JnZ8caBXNUzJxTGWfxYHcfy3WmcxQdxRghfOfZOyzG23zU8MQ70aXD3PZjwPg2ghadHtX8q5owtDbRsTqZthlVdQmS9e/7twrTr/uuJFYnzLYZW870y5ODvCfe77UUVEEmydYWHz3FgF2QRaZlIjG1Zq/RdtDUaQdUf1VfV65RaJW3PCdvm5ic84wAYt0JiNviOoqDWVmwOkCWWtwi87PgUtgAHh39kJL0x2AmOyFRvDkQBe2uh/LqKwJKhUbHO2ihiAFf31dGHDc9QS44mb1pMe/RgjeJSW+TlbvwQiIdYdg28pNhx8FpT7yzjDepkQU3bSz/oGXhJnOG9W2QS/JSZyyHhvLb9d1V9z7CcUSuADfUMV6oTk5Ui5TBSPsxtRHRdjw7cM7K8HX4o88QkB46ZMAyGKPQ6i9Py+Yy4o6ZFLqtINm4X4t8brhRowz9csja97aCIQtamT88Q3Dq2DXO2QuhplARy33x4J4anL9Ez8qQTxQCPygJj28asrxMNQdJJdSWueKzsKZUB9cpFV4AL3GtQK2vj6opFsgJCoCG0LWM2ZawRYKD2ptCA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uEod4oRSOIhtDZ0psgBk2kwK8ICEipc4mFeXpciy88uMgXZPTM4P6mmqRInaDjT9MUH3jn8rZTJFgWQcFijsEt0lr+HHm79cMiLK8p4APloh9PnX7IdY35pU9QUzbNT6ilX6BKC9HOpNoYuQveQ6ceF1c6e+fSfaJWexYFZSsb3xBF4r50uHq3RCPz6aCPhTB9jzNGzDRzmmsXukhKHeUSD6zYZSGnuf5+ENijPOZJbnD5HBP9qQKHXMh7dCHU3F5vQ6RSl3mkc6Hu10wRGmVGss8JVBNUtaLJlrwlG4Q5geSMBSkWvQT1JFhl4isq2F4QmvcKOfAk6zsSIuk6ALd6yB2KjVbpKXUmqWGToYCEApwLxOdJQu+5w9MNGVyZGmvSdCt0QlF4rKzMP/uv1f5G7zR4DhFRQ+Yi6m5/HGGwtwCi31+1R+rapXylWxL+p6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:48.3829 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8fb7fab-5cc4-4f6e-db2b-08df5627fe99
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6396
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

From: Dillon Varone <Dillon.Varone@amd.com>

[WHY&HOW]
Some ASIC's do not support idle optimizations via DMU.

Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Dillon Varone <Dillon.Varone@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
index 6ef513d0d36f..e69d8771a2ab 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
@@ -1568,7 +1568,8 @@ bool dcn60_apply_idle_power_optimizations(struct dc *dc, bool enable)
 {
 	struct clk_mgr *clk_mgr = dc->clk_mgr;
 
-	dcn60_notify_dmub_of_cab_status(dc, enable);
+	if (!ASICREV_IS_DCN6_VARIANT_LITE3(dc->ctx->asic_id.hw_internal_rev))
+		dcn60_notify_dmub_of_cab_status(dc, enable);
 
 	/* Notify clock manager and PMFW to disable PHY refclk or DF coupling. */
 	if (dc->clk_mgr && dc->clk_mgr->funcs->set_idle_power_optimizations) {
-- 
2.43.0

