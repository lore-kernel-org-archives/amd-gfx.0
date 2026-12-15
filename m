Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7B0606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=am6gcEza
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D29CB1122CA;
	Tue, 15 Dec 2026 21:19:48 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012044.outbound.protection.outlook.com [52.101.48.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B7A51122CB
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:19:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KXsZhRyzzdEgAY8ycPNY3bSw8Is96p4vL9yPjV3gph6l3ajiStwraV2t5DFzvx61H6dRR28o651DuA00VthS4OsA9Halimcr4u9AW6KSrMA6phT+J0NMYb8dzYmuenGWfph4NBHOMp308BCoGcFY+HPCO7YuCt2DQ95y1FKDXCgIR4M8Id0iSCBEu3DH/zIK+k4y+04gIsqXBLJ/6Qc2CcmCCk5a8lnh5j1qvQgdNOsIBDUuOdE1JSF82sQ9SSK/KVUI/2FPrTu99jil7Uk36tRbR0EX05SiF4DTfqK2mWGNOeaAmgt4J0GHKIxYuhRKiNCh9pbtfRcnCe+PdgJbAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dt99aXzFK3kkD1qo1qfCWODZVatXAxCn1MShQma/i6A=;
 b=QR8IRRow3kfAjrnqNTwpiliI+HPUi9D9NUIxqt7qg7/U3SLMzbOmvXZs74J7wiLxZpjfttoufb1EsZyuuBqu4SDxR03IYmHYMvTHt8z3DL5LOGuboGvuuBTrsW3TgWrn9xQN2hKcpQnSUfE1PtpXnb2MduO2TCPSxb9GNN/H36y5n90NjQuJ8zw5xYXfNxaWFrV2KD+NZc8z+xLS5PWYQM+99Ji61JEHjBNfomJgwMNbzDp3R99X55pQ7yp/Taihqqugh9ZCusFuOWPs75iQXwZ0K3nkVr84JjrsImmvSozClz8KT/skb4db03hY9uUJiGcLqUk0m+gVY1LCDgIUow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dt99aXzFK3kkD1qo1qfCWODZVatXAxCn1MShQma/i6A=;
 b=am6gcEzaPyVNmEZ8WGvPo+XIe/g1GkDPQl/qkU4/zNuDW3LyfCJ1sD9G0ARUIub6NFngebxe4unTE+syaYKMXjlbwJNVUgHSIi00v4qGRpPFiBHB3ll0pkFB9t1jnRszY+R52+9EdL0uM/is5aN/YnJ3JWs9OS6/9RMtVt2tntM=
Received: from MW4PR04CA0355.namprd04.prod.outlook.com (2603:10b6:303:8a::30)
 by SA1PR12MB9245.namprd12.prod.outlook.com (2603:10b6:806:3a7::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:19:38 +0000
Received: from MWH0EPF000DD30F.namprd05.prod.outlook.com
 (2603:10b6:303:8a:cafe::85) by MW4PR04CA0355.outlook.office365.com
 (2603:10b6:303:8a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:19:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30F.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:19:37 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:19:36 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Gabriel Abarca <Gabriel.Abarca@amd.com>, "Dillon
 Varone" <dillon.varone@amd.com>
Subject: [PATCH 16/29] drm/amd/display: Fix uninitialized variable in DCN6
 watermark calculation
Date: Tue, 15 Dec 2026 16:15:09 -0500
Message-ID: <681ec3e624872bfa3897aaa8b2cc80b646e3270f.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30F:EE_|SA1PR12MB9245:EE_
X-MS-Office365-Filtering-Correlation-Id: dd40ac88-e694-4031-4a36-08df5af11fd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|36860700016|376014|18002099003|22082099003|261026121527099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: FnF9Ja0rj5uvfJKMnLMYO6UwbFY0F5QFNxQ6pSwik2+++0uDsVGNpnUMne4WpzcKCofeflIwoMOj7uI/SrB3g7x2t2NmG7QLU5UsiW754eSeIfD/3wITHyz8tbWra3PsFasTBq6gwKFIo7F2LSkKaCadCOKVhkKSym459Tgag9HZmM1Iwaef5XPDOK10rU7qKVO7oPwnXC75i9WteftOrrTFyJAQrslYSuelKwSHNhCvLgghDsmmPG1F03m4G43kxF07bapXtOBbjkXur2Ky82rhZAzyuTZoexTt87wNvFubFngvAyYylb409+jV2mr4kL403fJ1VO0lpCvDZ404TlgNLHfJrMwTnheeI6DSJtKzzbl7RRXtAglFM0CUVB4MlccWX4dIbhZhJ6wxHF7YWx+9evXvKJbq4Ekd1QwIgdlwy/gVyVBh8G4cCPYnZrAvrHBkcN7xQSuI1dsnVxjKrIqm8ZeXeanCHI9iXS72nPFVpIyt91F1Gz7SumdG1FkX1GW9BAKR8D9z02CCTcK5zhsqOUScDT8WvufRcm712GN42I3lr9fsylagw1uHJ1RjBKW2Ewx1HxWP84YqHJg+YCvCJf7zisSLatMnV18BQI6WqSRxJs8dm3inm36raibh8w9e5oUw3meCAMk+p+34AImTqKD4j0ZPvYmEC17PIIQIq4DOWHCr/zgp8Lm3UMJsYD8OXfOREdgOl4/zDtCoTA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(376014)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: U2IM0hWNYacrq+ETjyCGxMRbYvyAQxv5F6L65h9LXig6Rs5T8Moov6456phPC/AqLzV/EtVT7QE4uDrErWuIpvI5ATMhxiIE4HBwv5EtlhWiOYq4Ronry8gLn1IahvJbWXKp/y0KOgSSbkLhh2V6b5GL2052z/gaCFHckORU3OR5PuYqtwJVV5rIY/R8Bt9w+PRSyqfkoemLOhD+1Bb+dJuddhldWtsb6XNCLJQvCWAOMVPCfpsc57LtJnrwLMrkg25acJZxoLGAUacO+NXUQLUMv4tebqsPmzpb+oXl7k26MZVHiiyK85ILlwEfIm008HHXhe06kSc0tnbTTCudNEUOA9h/IKWPlYUFVS9jNsKM0+fNy1wFFSuMfEW8/+mLEr+XGmILwoZoL5p2joioltGcE7SVsvayk5Al/u6/a3BMdUCH5GmMrv52KSWvMw0g
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:19:37.6180 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dd40ac88-e694-4031-4a36-08df5af11fd5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9245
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

From: Gabriel Abarca <Gabriel.Abarca@amd.com>

[Why]
global_dram_clock_change_support_required was read without being
initialized in dcn6_calculate_watermarks_and_dram_speed_change_support.

[How]
Initialize it to false alongside the other global support outputs.

Cc: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Gabriel Abarca <Gabriel.Abarca@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
index 95b2754724e2..55f36d7138d5 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
@@ -1229,6 +1229,7 @@ void dcn6_calculate_watermarks_and_dram_speed_change_support(
 	*p->global_fclk_change_supported = true;
 	*p->global_dram_clock_change_supported = true;
 	*p->global_temp_read_or_ppt_supported = true;
+	*p->global_dram_clock_change_support_required = false;
 
 	for (unsigned int k = 0; k < p->NumberOfActiveSurfaces; ++k) {
 		double h_total = (double)p->display_cfg->stream_descriptors[p->display_cfg->plane_descriptors[k].stream_index].timing.h_total;
-- 
2.53.0

