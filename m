Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3274B606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yGSsTDRI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5B6A112674;
	Wed, 16 Dec 2026 09:40:33 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010017.outbound.protection.outlook.com [52.101.46.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CBBA112666
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:40:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gbl2KJoUKiPUUbDxDJcVIUoDU45v+lxewK26Bxom2LgIqBRYGfWzW+zWcQWDPGKkX2LyhN+YOT8hizKdzXZr4zSXA+xfdsTp+fWBe507ek1kHwMYnErlRRCRlMj6DPnzcKMp2UX1X0ekiXfsiNGgM7cyQ1fpZd7K9HWDKeBUgFw17T5em+ntViEtT4qZprDkHawv6bPAapfgKaGugJ5VsbGyXG/SgzGz2MP3doguC2OLk5hNu3iGecobb7+fhkRXlQmwzC8y8fVeeee+rmAfyRvAxDHitSpf0A9Og/abAutNih/fjJhTE6ISZQ+U5n4+rAqEJKMm1Zmlqhalin28dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TSoR8uRQihU5FqUvIGA7qKhCdQSR1Y+RBTZdLRHX0z8=;
 b=ogOc2ICfGvCDbTyZc7NfWXO44TjnM4COlv1+8zuKfI6Y8LrKVyHo5uIsnCbJzDRyqq1EwSjiuXq6Na0XT6Fa07MVOh3/BwX5Oh1KULBUXfSxjuZpUBBis2uCTvwTrvA6ZU4OAbz7aDWeKZ5QN7ABHd678J9ovx68oykrLKMxiZBLqaRdrvWJ0Q/d6jrUp3BXPgXVJQdc2xUOQHsKjwda+Z8nuuvOGXRbkPZYEZIeOjPZ8GkXad8CSY3iRd0GUjN/fJhUZv1Sv+3gDBIXJyRCgIWmg0Ir72N5H3IxFYa30AmGsBkki+FSDM8ZbSgL6+p8twuXO/BRwQZaCSGRlXySsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TSoR8uRQihU5FqUvIGA7qKhCdQSR1Y+RBTZdLRHX0z8=;
 b=yGSsTDRI/VhbyauaC70eIUl/6TkDsxAeK8LRl+ND7oQGHtUuj4GZnfigFsqZII3vg0j5smlVXnIwtMeIn9pr9dFGM+ZkHZgENzAtdmxEdjayRCzCMyakhCXZzk+wnF8vJbW3NdRn7h8hKRQNvBsd2CgRzUYnVOGg+DdlC4MuU1s=
Received: from CH2PR04CA0013.namprd04.prod.outlook.com (2603:10b6:610:52::23)
 by IA3PR12MB570242.namprd12.prod.outlook.com (2603:10b6:208:715::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:40:23 +0000
Received: from BN7PEPF000000A8.namprd05.prod.outlook.com
 (2603:10b6:610:52:cafe::63) by CH2PR04CA0013.outlook.office365.com
 (2603:10b6:610:52::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 09:40:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000A8.mail.protection.outlook.com (10.167.245.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 09:40:22 +0000
Received: from satya-SPLINTER.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:40:19 -0600
From: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Lijo.Lazar@amd.com>, <Kevin.Wang@amd.com>, <Christian.Koenig@amd.com>,
 <Satyanarayana.Yandapalli@amd.com>
CC: <Priya.Hosur@amd.com>, <Pratik.Vishwakarma@amd.com>,
 <Veerabadhran.Gopalakrishnan@amd.com>
Subject: [PATCH v3 1/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
Date: Wed, 16 Dec 2026 15:09:15 +0530
Message-ID: <37396f8f8f7c60600ade30a58067fd05d6ff1119.1797413007.git.Satyanarayana.Yandapalli@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797413007.git.Satyanarayana.Yandapalli@amd.com>
References: <cover.1797413007.git.Satyanarayana.Yandapalli@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A8:EE_|IA3PR12MB570242:EE_
X-MS-Office365-Filtering-Correlation-Id: 2875798b-2597-4c2f-b5a0-08df5b589b14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: JmsOmmjgPd9Wzs/d+wkHW4U8r2VgvDwMmwMbxL1+4zcMA582ut38nHXyCEBT6qf+MNNFE7oKeFrR2UAefz3raDb+XBQzfNxRjnxrrLG1LgvWhnTvCndRbbLWtMZubF4UYw+4I+pcr/LVQi2/4RrIlO3mEh5KLeqpFb55d98KZXFNcLWQ8oqAtmuQq6eTqASEq6SYXeNIGBvyUha2kUaoVz5QGAPAsnmaFCOUD52jmfYOlUPBXiNemKAwm7U/8IctJPtzV97td2jPZQHgOdOOk/lsYe0l52DN3KOwc4bzxPx/YZpw1XyHk0LKsCh4wel6hVqDU/+KSfr/zBwpS2uwCtlfKADPuM7kTFb9WeGGElVLMkr4x/+itldaG5uilEUDO4oUgTEJ/LRYxqDMWXgo2Wm3pQBXQG+icePxLuDSHu403NO7Q7SMxDD//wd8n0KD3cqBuBC3TrYV0gc2II4L1LbJE5Vv1r+1pD5MvEoihBuep3rm54xBerzPHoKMA4CcqX1s9L8ahIfvGqDYDPdGSav/P5eqR+e8GbiUim2XzIXlyAsMeJG3jWGiQRRV2T+d7A0M0U3iulBSt6UsLdTc5qmEQl1Ec7XMm6aUAJ2RP20A+QWjmUSJFwywEeKhaOZFVaRqg/eR2wzMfE5rXSDC5aeD/QPod3w0JkQy1NhGiT5urrWJBGPfyq/TuzGzt9hD5v3RYsZGFW2yIFbFEUn4JQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jP8RxhZsj2ImI7TpuIRFAGClsur1xYeqCYyHnEMF5XWXr/whwKm1R0cJxJgM1a/eaGq6mVD38DntFtElIaXZcQbZGc75+8WKUm4DXT9aJskIWyXvby91lSlYAWr0aZFhVpGBxul3I7r2XuxRGZR2+Uax4UhlEBA0Ub8HBd8F1NwL4UVliL6bGLOJ8pJRKLjLRUWUUClPHj7n968inuSqjYbmH1VP4zyEQDyRK6GUT6gLQedgzViamo03elNQZNQiKDP5lXkfu+jhCFTekCmhE1gzukUBG/XbMWHLPm2IoqB+wc/A6f1u1MwlzcrKZ2DKZSGSCf7uOLMnSa1NiF/QrbJhqKKbDOV8cuL19zFkqCFYJ+Y66mRM4umEP8NpBoiBsuhzYmn9Ehchga4g7eZ1frBzU1pjwgwZ0LxwTBVQL58R+yKorDTxLYyBplyyheSR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:40:22.6595 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2875798b-2597-4c2f-b5a0-08df5b589b14
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB570242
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reading pp_dpm_fclk on SMU v13.0.5 currently returns an empty result.
Although SmuMetrics does not provide the current FCLK, the DF P-state
table contains paired MEMCLK and FCLK values.

Report the FCLK levels from the DF P-state table and infer the current
FCLK by matching the current MEMCLK against the table. If there is no
match, report the levels without marking an active one.

Signed-off-by: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
---
 .../drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
index f95b15af436d..2d951ac028bf 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
@@ -871,6 +871,8 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
 	int i, idx, size = *offset, ret = 0, start_offset = *offset;
 	uint32_t cur_value = 0, value = 0, count = 0;
 	uint32_t min = 0, max = 0;
+	int current_pstate = -1;
+	uint32_t mclk;
 
 	switch (clk_type) {
 	case SMU_OD_SCLK:
@@ -928,6 +930,36 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
 		size += sysfs_emit_at(buf, size, "2: %uMhz %s\n", max,
 				i == 2 ? "*" : "");
 		break;
+	case SMU_FCLK:
+		ret = smu_v13_0_5_get_current_clk_freq(smu, SMU_MCLK, &cur_value);
+		if (ret)
+			return ret;
+
+		ret = smu_v13_0_5_get_dpm_level_count(smu, SMU_FCLK, &count);
+		if (ret)
+			return ret;
+
+		for (i = 0; i < count; i++) {
+			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_MCLK, i, &mclk);
+			if (ret)
+				return ret;
+			if (mclk == cur_value) {
+				current_pstate = i;
+				break;
+			}
+		}
+
+		for (i = 0; i < count; i++) {
+			idx = count - i - 1;
+			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, idx, &value);
+			if (ret)
+				return ret;
+
+			size += sysfs_emit_at(buf, size, "%d: %uMhz %s\n",
+					i, value,
+					idx == current_pstate ? "*" : "");
+		}
+		break;
 	default:
 		break;
 	}
-- 
2.53.0

