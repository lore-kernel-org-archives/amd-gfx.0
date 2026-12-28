Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61688606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2r8omCxx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7D3010E963;
	Mon, 28 Dec 2026 02:53:53 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCDA010EA35
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FhwxUhINf8adMDsl0Aun8+nHWvIFY2aoZIuPtXPDw2lS6bVlJoMBAnr9aw+kDmLKoBmVwA2/p3iXFuB2CmONEdnA7VrwHDG6XdYGN0kAqzXdyovg6xeqAi6EJhQubXRBJ+zNDz+7jj6lBVTAEwXS7ZbavTRsxIM8Dh3YmqW9aeNzFkfECCz8ZHC4DRHy1TLiFofsJOjrf9ptLFLlArrlQ+fRfY8q25vK4okpjZzaMAcXOo6N1AEzZed1Smm9qxtlblIWtYehCQh1eg4quC61Nme5N4ltHjrpdR+ukoIkXHksH2CxTpeqGzzo09eu+arstgEbNuj+T38NevIE2seH5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Id0Fu7Pqr3qmhgMljrQ3rcASExJ26ZpHmcTC1DO3sI=;
 b=Aw079+7i5OAVjqORG4yY1hy1yALDDkdNF79k9EIYaPNLAztrdsQ7Je74tB4bJ2lPtwbG35pzgXtCm/WhjFWNXEHxWaaIXpAWAsiXVRzDH4gU/XyCYm5l0DW9rmARR+MGhVfoxhR/hLkreJUfRcUhNHWBuf660frChKyCEM/Jw2Yp4Q7Gj3P9Y/cRljP/ZzG2ydJsl0ySbBLrqxTOzAAbcLgV8EVpOS3TUTjSf7qHKfJvKlcGmSrZ47ImjjgJnecas5XVB+XbZEhO1/1Zb0EKENvCJ/UbAC4o541CxfiIU+q/hJAXApDqbWIPandD8jbry/AT6zMxJ8UY2sDYsIPQiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Id0Fu7Pqr3qmhgMljrQ3rcASExJ26ZpHmcTC1DO3sI=;
 b=2r8omCxxZMMvmGk1SHKW/pD2L/CfVRV0/f9HCny5oaWia5BqOJquzUkOqJhvXabg1cs0v3EY9i7CEW/Tb7655Rv/iudmTBKbOdmRGkIEnHqDEmXgSJH+En65kxdCSpM7/Xo69LGeF7ntwWfuVy6Wnu7HDl4y60d3L9iabc1cXsc=
Received: from SJ0PR05CA0048.namprd05.prod.outlook.com (2603:10b6:a03:33f::23)
 by LY0PR12MB461782.namprd12.prod.outlook.com (2603:10b6:404:233::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:39 +0000
Received: from MW3PEPF00001653.namprd21.prod.outlook.com
 (2603:10b6:a03:33f:cafe::91) by SJ0PR05CA0048.outlook.office365.com
 (2603:10b6:a03:33f::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001653.mail.protection.outlook.com (10.167.249.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:38 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:35 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 09/38] drm/amd/ras: report fatal BERT GPU banks as fatal CPER
 sections
Date: Mon, 28 Dec 2026 10:51:07 +0800
Message-ID: <20261228025136.2488454-9-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001653:EE_|LY0PR12MB461782:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b68b06a-cfbc-49c4-1f22-08df648dc5fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261026140227099003|261026130827099003|261026135527099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: AL/vCSFPQDKjap//Ya+IXPippq3EofiNxcKF7YsByTg2ZIScEyOJeb4S9M2WSW7Z0aGO+lzXsroCzxlVOq5rMg1Pb4/Tw2/r3qzNDuqCGNd6nZ55Q6GXE3EIu+4EehhHzqRAEsXjE1lpcZY6ZFnB1RoP8LFQNhYPpjZYx4wLUlPUinE7XbjJ1HEuYKFg8ftrnQwv0LmuBfQR3hlNSWmQ7DnAn3HYn6YRrBgI/1YyiYc5lqsbxoYl451Z07yIkWqVgEpAMwiJKzhszQNLM1Mqn+gBw0mCSMs6nvhuYqXembmp1/mye8Vo81BHXnXDjzTtkN3FAchXBPPZZw+MiAbdxUxx+Tu/xd+nJVl6K5/7puOXxaafkeC6V5+idnZNu+JU0CQxnLcJFtG8tuB7P1H388PGZMnwK3kI1ap0P48wp96Z6MBK2Oa8d0/s6rFUoAPktRuPXcVmzzKtwey2o/k1KQ60MNqql1K9sihGb+8V3dpXAu7X80zRlwDRULV8cog638rCJ3DJ6lEUf4LV1ZKvIElT6CLXbebUXWiK0cbkhTwFa6b3rsed7w0f0XZw1LB6orSFBS6vzBlHLWj0AjZ6/g06MGWXNXiXee8Wh4SnWLxcjZeRRhj6SqDOs18I+3dLrJCVrGseb7NW0JAfSv1rqlvVPQxbbhbG6Q5pllR5MqZ8Mdoqx0x5iqrQW3FUQ2DOmWXa3uKtyISb2+oUjc7PDQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026130827099003)(261026135527099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Bj9rrM8NpjXTjbuiZbq6tLtnBouFuYHxVv9ogVJXiXHjumMsZO7yb0w2hajj//ht4elRg86NZxZdNuQiuM1KNRQyv5TtBFaW6bRgr6rIcHhxblkfSlPv/ZW3iA5DwhygSSrBwIwbcwzaMgeCoi0mCQXMZth0lQTnI7POyz0+e/TWNSoOlDzXAavU9ob5k8O2Nh5jtM01vpEcxSnW0fA/NvXlWlJhA9Q50ojjeDQU8sPL6s5p0Ul+Xv7kBXTLY8QerRAtiK20+c1yvLIWQowAd4QvOG/H3pLM/Ohul8hWR3d0w4cTQ8GxL0D5zGPDPP597RwcLHj1ckhKP1WdQHSMTmUylLLDDGvDCgWTHcsUupMKjWkedJ1OJCAYgdUMcVeSgWeccd8E0VqkMMqUbDasGoEz+S9MQMB5sgnJZfbIJ4HggNXn33lv3oZ5LZVpGmpj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:38.3192 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b68b06a-cfbc-49c4-1f22-08df648dc5fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001653.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB461782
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

Fatal GPU banks from BERT carry an MCE notify type, so consumers expect
the fatal crashdump section. Log them as UE events so they are reported
through the fatal CPER section.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index df72a34720eb..605900cc411e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -374,6 +374,12 @@ static int ras_bert_record_section(struct ras_core_context *ras_core,
 	    err.bank_info.socket_id != dev_info.socket_id)
 		return 0;
 
+	if (gdata->error_severity == RAS_CPER_SEV_FATAL_UE) {
+		ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_UE,
+					   bank.regs, sizeof(bank.regs), NULL);
+		return 0;
+	}
+
 	ras_bert_fill_boot_ctx(&ctx, gdata);
 	ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
 	data_size = min_t(u32, data_size, sizeof(ctx.regs));
@@ -404,6 +410,12 @@ static void ras_bert_log_gpu_bank(struct ras_core_context *ras_core,
 	    err.bank_info.socket_id != dev_info.socket_id)
 		return;
 
+	if (gdata->error_severity == RAS_CPER_SEV_FATAL_UE) {
+		ras_log_ring_add_log_event(ras_core, RAS_LOG_EVENT_UE,
+					   bank.regs, sizeof(bank.regs), NULL);
+		return;
+	}
+
 	memcpy(ctx.section_type, ras_bert_guid_crashdump.b, sizeof(ctx.section_type));
 	ctx.error_severity = gdata->error_severity;
 	ctx.reg_ctx_type = CPER_CTX_TYPE__BOOT;
-- 
2.43.0

