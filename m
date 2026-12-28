Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4872E606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5nSnqUzp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D478410EAD0;
	Mon, 28 Dec 2026 02:53:58 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010008.outbound.protection.outlook.com
 [40.93.198.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB5D310EA35
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ec1IrV87LHFISrDZxpT4XOBVLlusuoItXn3lBlJbV+orebrfP483WsDPeENW7CiF950fGWPgThFOzLTKIdkl5NNQmfWDREGym3Q9nN/nrIigUR28pj4AO5RMx6zWlU/w1ln3bUOpaYeBxNCc//HYCt/UOrkl0ZN61WlckCJWkppOejoOleV5V0RqG3QKE/Y1gkp0X1wp+Dj2bKwtb3vc/iB+W9r3f0YTlWMPlIFeD/Y2qbdyuIt+J8ApTu4dFR+YBJsG3gYwu5h27Sh769OVrIIgp0mPofZaUIaqJj+u8RrOuSrg5StlO9cyG9m2rKhh5UdJAT7Rc63ORh54q3e6EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mN5zHHE6h4ywirheocgoUth9uhuOgnza3KJnxGrYMs0=;
 b=zUbC8m+oa0b4QsVbZy/nFu+Wh+0BzunTrwyfpWORWPbgTq/tHII3W4lK4TGPUXOQVXXYY9ZNrhGpdc9olm8HEEuvqspIbWsLowrk8GPpRboq9VW3c8jqratXt7dlR2blZygKcqrreUkEHR0ndFwBcCQBOTji0UsmkBkrSbhkZbISw2zLNu1+O7WAfUYOGkn/fp/EKHMgP0BMR4B7VEo5UCQhExH8IckpKaDLJcKO+pC/tFHYr7uTLl9FGGeNaLbjZTNk1pcjhDfd2fZDirdK4Lb8Z9eXgZ+0ODkvLJzWr3dJ9FaAePtXWaq4XYX1KHof5BpG3pp0deycD/XJp6qFvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mN5zHHE6h4ywirheocgoUth9uhuOgnza3KJnxGrYMs0=;
 b=5nSnqUzppNamPqtls4KIcssGGq2h6mYD4CvcF/vbtGi059odbIjrUfBnH4lBoWi/rQiNFawbu4M4sm5OlZ2aBR3AGkzmDOJXNqrt1Fn/3ohntBlY+f9Il3T7mx2wGW2vAbwU0hpItBTkssWXIPGgkqgF7YoUCY+rHwNn2YqNopI=
Received: from BY1P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::14)
 by SJ2PR12MB9240.namprd12.prod.outlook.com (2603:10b6:a03:563::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:45 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::a) by BY1P220CA0001.outlook.office365.com
 (2603:10b6:a03:59d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001655.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:44 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:42 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 12/38] drm/amd/ras: realign DESTAT/DEADDR/MISC1 in ACA v5 BERT
 GPU banks
Date: Mon, 28 Dec 2026 10:51:10 +0800
Message-ID: <20261228025136.2488454-12-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|SJ2PR12MB9240:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a8d515b-cdcb-482c-0548-08df648dc9d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|261223233116899003|82310400026|18002099003|22082099003|10067099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261021121427099003|261021133027099003|261021123027099003|261021135927099003|261021130227099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: rG5r8rqb3HqWEJlJk1nWRTE3cyFvG9CA0eIA0IpM7TotiFtvlaAVO+fE521Nz4hFFifdxJNFZp8y4WYhOys4ADI+EfQn4dFqLO4ZJS+slxFf6BxGStDzlEu8Q/r+UDelDkiYWlyXRaYtZ1XvO3p7wLGkZuufztge9gMPLI0uvWwwHtm1tUmDnT8rK/yY7vYYBMUgTGEpqBx/lx5FtqNXw/M+LD+jzZLgsrVmqMPH46JW0T3M9paiFb0c8aDLB4TkiG9MF7eCxCottU3aeslXoMPxwfJh6P7h1BzDDXcmvxvuVduQhLoUI2wgDENCYYa4lNR9QV6ayCBou5n/nabrCZKxD+2il4CkKklAKqnP1nvtaCc7QSs2gYgNSDRpnm4OJBXzGHZ134hffP3PoKQScLPKa5vmyYp7B+6BkSCJMlwmtxmFPPaJwyXObc9gBjT82rJqZtKnze213E6/TWK8X/17HKUh1G/dj/MyuB81BbZSs3QGjzDYOpBLJomGGyD6pwTiGLRTbPCK5M66i7GAdcnY7KkIW2E7hBJR0X18mfwhM9RcZt+inPs61N5JtAcXZHhYnPW1ddvIox/R0L28AqLxg3tNprvp3vCGFHaMjPM15Yjfwd3e2WMQeQEyclcX014bMGUwjT3VsHsuH+owS8OvrE+SHgCy1TXmno8zugV81TMv09gODvNVdqIocKKzOON+5P6KjgM69CyDq+a0kQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(261223233116899003)(82310400026)(18002099003)(22082099003)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021130227099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5ZuNTpWrVVfkizZCQDQFJsxbh1qM0PxzeHrXJxnbvhMa/jArkba5R52ujDg/Z7OGkvwf6OP3FaNPvrUkDU3Pu+g8VADCw1I81DIUn2KYaRkeeQaQ8W3aSubLk8usUYCgdDAp3k42g7YctriNZaSRVzZCyvpv6wZhI52wuMSyTYeEH3T3eLj2kl4H6EVD1xDG9/3Yrl7iVGs/C9TMSHteNzVBkPMadMO0su1VI0i1z7hDIt5gbASymW9CLc/ftMv8mccMUXxNZjb6+W44x+3HJZqUgdXUQpVdL4Q8ed9v2ctqgsditXp1uIKBJMU9hXtJt/utJWBE9Apredq37ZfswO0csLr5NnxwGCYvDbLEkL2r1F3SjjJ4wu9h8oZ6ymqBjLVnUheVYyduEhCd4gmf/1wkeIr65KG+QcaBVZw/6zpw5q7nPFxpDh8jwhibFzNi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:44.8074 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a8d515b-cdcb-482c-0548-08df648dc9d8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9240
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

On ACA v5, the BERT MSR context for GPU banks places DESTAT, DEADDR
and MISC1 one slot early, in the reserved slot that precedes DESTAT.
Shift them back to their ACA register offsets and clear the reserved
slot so the logged bank and CPER record report them in the right
fields.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_bert.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_bert.c b/drivers/gpu/drm/amd/ras/core/ras_bert.c
index a77d6bd7780e..bdf169ffb19f 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_bert.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_bert.c
@@ -407,6 +407,13 @@ static void ras_bert_log_gpu_bank(struct ras_core_context *ras_core,
 	data_size = min_t(u32, ctx_info->reg_arr_size,
 			  sizeof(bank.regs) - sizeof(bank.regs[0]));
 	memcpy(&bank.regs[ACA_REG_IDX__STATUS], ctx_info + 1, data_size);
+	/* ACA v5 GPU bank BERT contexts omit the RAZ slot before DESTAT */
+	if (ras_core->ras_aca.aca_ip_version == IP_VERSION(5, 0, 0)) {
+		memmove(&bank.regs[ACA_REG_IDX__DESTAT],
+			&bank.regs[ACA_REG_IDX__DESTAT - 1],
+			3 * sizeof(bank.regs[0]));
+		bank.regs[ACA_REG_IDX__DESTAT - 1] = 0;
+	}
 	if (ras_aca_parse_bank(ras_core, &bank, &err) ||
 	    ras_core_get_device_system_info(ras_core, &dev_info) ||
 	    err.bank_info.socket_id != dev_info.socket_id)
-- 
2.43.0

