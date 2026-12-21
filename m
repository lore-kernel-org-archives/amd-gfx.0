Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7244F606A334
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1u6SrPb9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E87B310EBB2;
	Mon, 21 Dec 2026 06:49:42 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E5F310E907
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xmLM24LOeQSsPsU3P6nNqOkb9DFN1zPw7gIH4YADFuRUMftZiPamNs6NMFGnCljmD5UpGVLoKcol9mLH3AVyFS3J+wM2VQ/hkMbGC8ELxUWK9iLSxX492tPfYWk3gE3vVdYPb/aPg8G1/CT4Q306pZKa1VfGXtjtXxtV8yMa9kvo5xl/RXv/stto4NOivY7N63pUdrlSbSQXRo+SXqOudNp18ry7RR8Kqx6Y2qK8eNMzPIuuzN/o234A0cJk1+u1JEaaJvcwv04sadkIzg8O7OA51WbMxeyyV2H5ZClkBUR/8zIW/OLYsyI5o/lffx/F/yEypTuXTh5Cs4ARUGdc7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3jnFVdOLxF7eTdw4qNDWl8mepvQj+hK9lnWRIup4fzg=;
 b=h/CA3i/ZNJlOASqiKMjijQzot/APN0vdpM3FiuNOMkvPCGDQmpEBMT9MtPgVsurPTGGq6q3NRw8M6fyypj41sxFZk/1Oi/nvZcjGDA6ta6niumiEL94k76M+P4m4kaKJwFqnEdPTF+J8XQE71DHzEfVgDOX6hoBCCVfX4gPztgOEX1Nz78z/7U5ffWnBYm+7RKlzc1mngdvVDFce1BOoJ7KkBZ6nEZN7wujHEBHx/VG6j0usbZlqprpLmAs7KfW6bgbUFx7vlQT0FlIFpYBQG/XXWHxPhrS+BjI/sXP03oiagb5vTMpysBFxaws1XtDLahjFQpJm3U9kbkkjtX53bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3jnFVdOLxF7eTdw4qNDWl8mepvQj+hK9lnWRIup4fzg=;
 b=1u6SrPb9SW35i3olDtw1CYGwJd4hHNRQwyCZH32buCjAeLv6tVijRlXtE7UnWa9NQ3RZAb4HFmJN9f8IwyyZ33pVyQefZe1QKxWgmOfPKLP8oOmTLJZJ03qIZJd8n4osjrQ7vV+zYlVs7d7WViYAGxB/1vBVI4Wr/g+NWlLsFG8=
Received: from DM6P244CA0005.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::33) by
 SJ2PR12MB8927.namprd12.prod.outlook.com (2603:10b6:a03:547::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.12; Mon, 21 Dec 2026 06:49:29 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::a) by DM6P244CA0005.outlook.office365.com
 (2603:10b6:5:174::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.2 via Frontend Transport; Mon, 21
 Dec 2026 06:49:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710B.mail.protection.outlook.com (10.167.23.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:29 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:26 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 20/30] drm/amd/ras: Bind ACA decoder at sw_init
Date: Mon, 21 Dec 2026 14:47:52 +0800
Message-ID: <20261221064803.1501415-20-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|SJ2PR12MB8927:EE_
X-MS-Office365-Filtering-Correlation-Id: f1d90fa2-6e94-4994-fad8-08df5f2e8fa6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2H6QiU3LlLwIIPYorDTV7xGc4zE+ClcdvHG67SfmSEwgoO4Y3R9sJ96qq0vnWA+3yqIQ9bD+M2Hbh4JowmjKGpu8oNNaY35vFJWRbZmIaMKprSBbLeVbwKUlfgaQa/gzu6yqYB7eZ8higWpEsKY/rIlCCy4E+Q+a19fPpEC4Yg4iN2XoMwgXMEdzLHhf+w5dCW2BrQNmnr+qy4rsTWuz6+5TLAT/A+yDVjwvAnDTRnj7d4P/jxqADmTmGCFlXwqQ4BuDaJDm+ejBF3Xx8sxfv5TRPfjQ9fkevGxwPYCBqJOa/3fbiGKR+7iz3psXH/TREHW2S3Tm7cUrQ6IGtRME7oOMeXY6D540cQ65dsdaChHsGPEWOg45Ib0Ngbqh4p/E+3yKb1hTuOrQm6In0qjaY/ekDSuR1VhflhMqjxCqwPhyMB3rbAwOfDt9CQLD/iQM0WtuqOoc0lC0JplVY8dn8Zv2Vlsk9BIhNkFzy2liVneTujouVSEplfqzD+7C2M9sJlDY6wxlBWKH16i8uR8h73EKLNr9GD9VHfREm3CMbc9QdX9Hc0ZD1ww+OkMKqepI3zeGZsNpH/FFuAtnb2vh83LQh9KkOF1eBSZuP9XaN9FKl4JqYjCMU14PR2BqW+7PYztnIorLX89vjydCtlZAmk+mtLR7JXvM8DxT7SWnFk/Dt1ZxvcqPcXQ733azG3e/LgCCqCyafBDtwpBtxXJdEg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wnvz/XYHftzz1fA0cius/i+tqpK51W8ojWI5Xrt0qTJyFyIjSTTXsLQic24hwWjwePJoeESsRZ+AgQHa2DIIGUjAPnT8VkH/hUpV+ILxn1QE2BKr0DIMX92cLTfNC117XLuJjPnR8jb/LwqWbmislkO1Un70I8MyIqWX8jxu3dv3xozdAH+pjKnPnC1wTy9CaizyoQ5Q0uJZiR2iUTZ78AQJt9hQzpDT0TbwDu5sEqgnF8llWO1YNr1xa9dtzJRrzw8m3bQPwxZZEek8AaziAvigCALX6AriqSm9/dHSaCOmA/SXEQXwyNxkNKGSHCZ53NMGjLhDwoPdsxWkUC5nhH+aYAuO0HvjWeuKqGi6mxWrcPn7TIfHPytKvdRvmH2RDNRRkWJnhzE86fUDRI65/pb9CBl3L0ahzHutB/8AcQQ/9UvQYAe74rsbLUwvaxxU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:29.2318 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1d90fa2-6e94-4994-fad8-08df5f2e8fa6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8927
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

Boot error records are parsed during sw_init, before ACA hw_init runs.
Bind the ACA IP decoder and block info at sw_init so GPU bank sections
in BERT can be matched to their socket.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index a0b7e2920411..dafb9816905e 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -597,10 +597,11 @@ int ras_aca_sw_init(struct ras_core_context *ras_core)
 {
 	struct ras_aca *ras_aca = &ras_core->ras_aca;
 	struct ras_aca_config *aca_cfg = &ras_core->config->aca_cfg;
+	const struct ras_aca_ip_func *ip_func;
 	struct aca_block *aca_blk;
 	uint32_t aid_num_per_socket;
 	uint32_t xcd_num_per_aid;
-	int blk, aid;
+	int blk, aid, i;
 
 	aid_num_per_socket = aca_cfg->aid_num_per_socket;
 	xcd_num_per_aid = aca_cfg->xcd_num_per_aid;
@@ -629,6 +630,16 @@ int ras_aca_sw_init(struct ras_core_context *ras_core)
 		}
 	}
 
+	ras_aca->aca_ip_version = ras_core->config->aca_ip_version;
+	ip_func = aca_get_ip_func(ras_core, ras_aca->aca_ip_version);
+	if (ip_func) {
+		for (i = 0; i < ip_func->block_num; i++) {
+			aca_blk = &ras_aca->aca_blk[ip_func->block_info[i]->ras_block_id];
+			aca_blk->blk_info = ip_func->block_info[i];
+		}
+		ras_aca->ip_func = ip_func;
+	}
+
 	mutex_init(&ras_aca->aca_lock);
 	mutex_init(&ras_aca->bank_op_lock);
 
@@ -649,21 +660,10 @@ int ras_aca_sw_fini(struct ras_core_context *ras_core)
 int ras_aca_hw_init(struct ras_core_context *ras_core)
 {
 	struct ras_aca *ras_aca = &ras_core->ras_aca;
-	struct aca_block *aca_blk;
-	const struct ras_aca_ip_func *ip_func;
-	int i;
 
-	ras_aca->aca_ip_version = ras_core->config->aca_ip_version;
-	ip_func = aca_get_ip_func(ras_core, ras_aca->aca_ip_version);
-	if (!ip_func)
+	if (!ras_aca->ip_func)
 		return -EINVAL;
 
-	for (i = 0; i < ip_func->block_num; i++) {
-		aca_blk = &ras_aca->aca_blk[ip_func->block_info[i]->ras_block_id];
-		aca_blk->blk_info = ip_func->block_info[i];
-	}
-
-	ras_aca->ip_func = ip_func;
 	ras_aca->ue_updated_mark = 0;
 
 	return 0;
-- 
2.43.0

