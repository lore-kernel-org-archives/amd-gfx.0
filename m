Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4190606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kX5jmurg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F18B10E3E0;
	Tue,  1 Dec 2026 20:26:51 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012057.outbound.protection.outlook.com [52.101.53.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B44D10FCD5
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sRE7b0ScL6c5eDf1zg7bekm0O7uE1xtOmYQCrUc58jchdOpy36mnF/yIfd79VxBP3vUmRNmXlGJ7X3VrblS0iZARc9pC/QHCzeJJXchlDpYB88PLBH0isb/rxkAP4yYCOPcdQt06xhMRJdWlQs5gb3ciY/BAVw9/NJlWHSJnNjQez+52FEg4DhZAyRxxi5EnY+broNeH20U9XMpMtVrQFGKgb385648eSbSKo0Lpv6AYP/S+DTnHcGwZTgZnIcQ4+66gUnHb/JIC4NTQ4s+xv71n65tdE6dvKtsvt5Xjns1aNNsJSCYyOg2FyJgyLWSft9RyduD9tqx0GeJZG12Asg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M3DJB7AZpTs2VW9k6841K4waGGZxA3vkQ5Sc4fvbl3A=;
 b=VR7IDZy8bQgO0ROd2tBMsfE1mtoT40ZOBL93UYUBYygIQkI1kCywgbf0WbfD7L7iltS98XtFYNigy5WYrTEVxr5oWsu85kTG2sd3R5/DN3dgJIWoISUoEYNsN/nnQrIV46Y5OAVtBZfPFQMY3IN2GGrOxtySoVGciu2wXouxuZUyv8AwFmyztZ0hqR9FThqKwDi7nmk+1tfd4nZIDUEj7iP8jhslU7NPGFb5ttEpK9EdU5MKQc6f50L7Wd8/BZcANMjxbts+nZgl8dNyva0CTb6G4WKpfSOOVaUHBQYVxVZG5z7yNlwk7r1ED43ihy4SHa52uGHpNSOL6OtQ+HdHCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M3DJB7AZpTs2VW9k6841K4waGGZxA3vkQ5Sc4fvbl3A=;
 b=kX5jmurgrcNFpPkQb80/usjBZn/kKlfTEITwfDhcM7WWws0kynar5CAkQ7JhFQdmHgSM891QS9o38KLgU37uJ5S6qNWYpUJyqCtkl0HXx5ukPfyCY2IyrpD/7livZvn8OOw63iAEmHQ+1FiDPk4ZH8KF8MK/bYEZidoRjMd0hoU=
Received: from DS1PR06CA0023.namprd06.prod.outlook.com (2603:10b6:8:23e::16)
 by SA1PR12MB7248.namprd12.prod.outlook.com (2603:10b6:806:2be::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 20:26:32 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::72) by DS1PR06CA0023.outlook.office365.com
 (2603:10b6:8:23e::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:31 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:25 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Alvin Lee <alvin.lee2@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 08/30] drm/amd/display: Read max LSDMA BW from DMU
Date: Tue, 1 Dec 2026 15:22:42 -0500
Message-ID: <20261201202451.463794-10-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|SA1PR12MB7248:EE_
X-MS-Office365-Filtering-Correlation-Id: a2a7bc78-504d-4476-60a7-08df4fe9632d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|36860700016|82310400026|1800799024|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|18002099003|22082099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: DPDB9fji/0guL16QDFBSQAZJKv0+DJu8BdRtI/bn/JikpOThi3Qs1SZNOGcjgHz8EQjbW7WXOKCmNwdqZCVuYps3fvLkZD8pLvUQ9+PGBfcU7oYj5wxWt+GJ9V6jdiDfV+/4nXk4SSERJ/lYwech4G0Ouq2E1yEy/WgRHlmln15fw/Te1C7acKPPyzm1uhTiG3p9DBpg9byQ6HXYtflBrOTLMxvMBYkpM3isavnlysdeL4gNnIIddD9hWJsh6+pYJp/eQ+eqEV8yQ4Pii8J43OUcDJw8e0UyWGkFnZkZ0KratIAsM0SVbd+ZJFppAdv02CJiFhG2T4+k0GnjbYY5DEIvCiNnMvsOmISepFYZt+QTOS8QOYZokD26QiEtG8hoNdjioYP1FgIf6SaXMmfXr99HMv1JSo5Yhr827IPOsSg9A6UbnSeYXwU3/Zji3ZhyU9hNASvUGHnMAFTAMufcgtZjaUtSyuiBZ2SguJGP9KkeqXuOJvESXF2k2DoYw6fgCnMnGraI4yRTXrVT4Jlk3iCbzFIxGStCTpM4Hec3qDshLzvXbifVG1iELvW+zySwrMVmAVlxwOOpBbiCuqev1nRU/rht43e0oFEotdTwmaBXDnHJOkWE0Blzmxy5ro50K+cLh/RevniaRe10CKwQTSGcagC0hVNidgKvavH9GmI=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4mmNwpDJYxlwPh4neDMkMkzuv4QxvXWi8ZrA3PqWiNGtRCmnNAFB8U5+GMsLItTNo8ycBKJ0UHN3BOPEP2gEfHi7AfIrs6U3JHRZSQDDjKQx6v6GU88G+7c4GzPdJjsVyt5PZ113tpA0Hwu+SvRKEg3s+sj5gOKzvCQin3ocs1hjO0SLNKK/gC3OpHY8n608p8dynOJk07Pgu77Egnxixdz8nYO+GLctCTokP+yW1DGarRUJ/1vrNhZ/bVASRTIiKnnOyC6aKuNpLnZOZGwmyVor7R8xK+1X+eXsBNNMi2TK+U9nSQSTR5JOZoYsy6Z6GsQo6Q2MDi0pk3KNkoxwDdorl64v4YfAdWi6+h76nylg37GHRkggMdu1Jvb7ukxtEbi6OyFWR4rdEhgEOZlN1BBe8c4Vc2Ic/HWxdXdjRRtxW/UUaTo/YgtEfeIXTUVt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:31.9244 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2a7bc78-504d-4476-60a7-08df4fe9632d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7248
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

From: Ivan Lipski <ivan.lipski@amd.com>

[Why&How]
We parse LSDMA bandwidth info from DMU, so we should set it to the SOC BB.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c b/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c
index 9c92c5bf7a0f..a7aad081d750 100644
--- a/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c
+++ b/drivers/gpu/drm/amd/display/dc/soc_and_ip_translator/dcn60/dcn60_soc_and_ip_translator.c
@@ -78,6 +78,8 @@ static void dcn60_update_soc_bb_with_values_from_dmub(struct dml2_soc_bb *soc_bb
 	if (dmub_bb_params->alternate_dram_carveout_size_mb > 0)
 		soc_bb->power_management_parameters.alternate_dram_carveout_size_mb =
 				dmub_bb_params->alternate_dram_carveout_size_mb;
+	if (dmub_bb_params->max_lsdma_bandwidth_kbps > 0)
+		soc_bb->max_lsdma_bandwidth_kbps = dmub_bb_params->max_lsdma_bandwidth_kbps;
 
 	/* populate alt-channel info */
 	for (i = 0; i < 2; i++) {
-- 
2.56.1

