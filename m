Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B431606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zertP4i5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E47810F2DC;
	Thu, 31 Dec 2026 07:15:26 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011048.outbound.protection.outlook.com [52.101.57.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F74110F2C4
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ppajFeh3+2YKl6WGMxxMfKA8ODnGVbo1Kw1DBi1LeSgH9Pe8KtrtX44nhWtFT3qVcsfGTg13z8uPm3EYbu4ESs8onjbo75lbg7cTmljaW4o6FrlUNKCceMCMjQwVIFSyzZvbdnMQyiGYSd/4IIhL7hmsTS8LFnxJx6zfh01H39ppkZDJn+nzOM1NM3L4mPIPnIRlNy2s61rYoMoEQ9vluMWpALmcaYpvSIYivWj8Ntg3chuAjvJQKm3oK+T7fDpBUXpSNBYdrZRzVp31qmuDdjeaemzEhhWYqFeRLcgc5XfMbExJgkclp4zb+xshZ9XfItn0bKEVGndOynBNoTeMwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPpvzG0xvGv2FCkWpoeus/ApKDAA6dG16WLeKbXjgJs=;
 b=BgmXfPgOAtHTIAkwpLt5gGi2hwJEKCIN9U78Z/P4qo1BfmnzgILEyUct9RYYYlljPkUZp4BtH23vZ3+KWxHTN9iRdwMZ5WxBNZyD7pzyNLOCxw9FBh6f1ws3j3AoLuqpdZc765d9h7ofz53Om/iisnmn28gB7o1Rink7ufYJ2v5no/nl4t2WDZc24oeNp8LpFQevNYHdMjsLCMWEKj68V8ETESbBqHolben3OnPfnHjmBcwyOsuHdEVwPZ5DL6qAZTTNstifSJ7J78E4b5sZD3HhVaxwvOydS+fuLz6tFXlZWO619IRnOhw2hvEtReraEkiqCYjjZei036sXa9yqQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CPpvzG0xvGv2FCkWpoeus/ApKDAA6dG16WLeKbXjgJs=;
 b=zertP4i5B9LkBbJ7mGhZV7ljGEteHdY7xDKkueirza4E+FBTy2X9WaD5ieXEpELzh4GoaYBgRWajIJw9hVBdp2ng0NS7NgRbqkt634Ygi/ZTO9GZfgE/Wc1TJ7nWCK+NXYin/LXI1n/koXt9iwaIUubh0PP1khJU6Hvfcx7K55E=
Received: from PH8P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::14)
 by PH7PR12MB6635.namprd12.prod.outlook.com (2603:10b6:510:210::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 07:15:01 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::73) by PH8P220CA0008.outlook.office365.com
 (2603:10b6:510:345::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:15:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:15:01 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:58 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 43/46] drm/amdkfd: don't leak the global kfd lock if a node
 fails to resume
Date: Thu, 31 Dec 2026 15:11:19 +0800
Message-ID: <20261231071122.3105806-43-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|PH7PR12MB6635:EE_
X-MS-Office365-Filtering-Correlation-Id: c8b7e74f-3a6a-4b5c-e359-08df670dc8e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: CPS3CUzDNogt7NdaD4BcJtJiYNiN1ZFI7MzKlQtD7Sb8zOHxrFaqAnec8NR6TAikSuLJxy+dP7Jd4+lFD17xpwjk0hO/PM09FpMJ5Aw097lpzFbeYmC7UNVykJj8rjKYsSXlxxHp0Gezk21fB9Vr3EPl3xguN2CTm4axlegagcrlbUonTsFOfmdmWR94Blylh0B+qeV93hD0LyOezibkNguBOPhL+eTIAXNR6d/KpJEg4vALLYHlqoFnPA5G/Hnueu2qLIzmdrQ5GCgU/OSEon4EoMvTYKBkLTzwMMRLj6KFDfRrK40YzNY+6bfMIIomEbGiTbksDzZ2exc1xYQznYiD3gaa86XctOja725DYwhqgc+Kw9AQ1j4oF7YRKstGz0ggJCD5Lwtl/tRJm3U0hgkEBrCSRqdN+xTXsfD/M0VWSN6+Qj/bnPqwRgHodPN08Wvyx9e39WIpLLHpu/HEn92uNhfoNamU4lk+H6weF7heCpOvUjw7ZgBP+J0DITSVmgDdUmRizaF1kaLDQFjKjo4kFeybg1WcyXLkZFOSEygyAv8AWa5LxWsv+tBIbyfJm6ifj8vWGgly2UZs1CHTvITiT/Wpx24q/rWnXoNP2IM/2UFAiZWEV8iH3ucYqzf5jFr+vCo9bRf9TCqmiMH4PPnaYQgxOKLpEC5wgycOCAdbaJM4lKy3/msQBr3462PR3gSgQVMjO3SFaVKNrcIsTQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LDHTDyPh0/rKC9vujCiGnTwPIT/Fq10GO6X3yyurWjPZALb657vVeC5D62A1ND5ogeaq8p0GoYFoo1b8SPRLMlJvbk3XbNdOEXbEe1qUQi0QFQ+HtUm8/N2ohG5xbmA0KmCfQTfSO2jIQh1iBTrtcFBOiK5gl1Kx9chUZIpGKNWCXX99RtRzxU9BwQssf6SGKLnB09rGrc3SPU0xn4Rx8vZ4NJXUcghPFT95cie/XZ6+5y9nbtie7wmrlqpAevBN/owN3wiq0nQHzjxNvkPRyrIXxzso1XwF7MHXp0CDKBiXn9i8KOrhY2BbKQ3nkf+j3upPvzvfh4nFP1sOatKivJ5mlNvdq1OF6qK/JfLWUhELWuamPVjNbhcRookqk7sMx+cdhxkcJfUdIMSp9rmhxmSuKxH38vHwrD9I9AH6e5+GsXy20XhWwfnonZzbTyoS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:15:01.1533 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8b7e74f-3a6a-4b5c-e359-08df670dc8e8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6635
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

If kfd_resume() failed for any node, kgd2kfd_post_reset() returned
early and never dropped the global kfd_locked taken in
kgd2kfd_pre_reset(), so every process failed to open /dev/kfd and
even the healthy GPUs disappeared from the ROCm/HSA stack.

Resume the remaining nodes anyway, always drop kfd_locked, and only
then propagate the first resume error.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index efb80f3ed967..b256da880968 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1061,7 +1061,7 @@ int kgd2kfd_pre_reset(struct kfd_dev *kfd,
 
 int kgd2kfd_post_reset(struct kfd_dev *kfd)
 {
-	int ret;
+	int ret = 0, err;
 	struct kfd_node *node;
 	int i;
 
@@ -1072,15 +1072,22 @@ int kgd2kfd_post_reset(struct kfd_dev *kfd)
 		kfd_dqm_set_queues_as_reset(kfd->nodes[i]->dqm);
 
 	for (i = 0; i < kfd->num_nodes; i++) {
-		ret = kfd_resume(kfd->nodes[i]);
-		if (ret)
-			return ret;
+		/* Resume the remaining nodes even if one fails, the global
+		 * kfd_locked taken in kgd2kfd_pre_reset() must be dropped in
+		 * any case or KFD stays locked for every device in the system.
+		 */
+		err = kfd_resume(kfd->nodes[i]);
+		if (err && !ret)
+			ret = err;
 	}
 
 	mutex_lock(&kfd_processes_mutex);
 	--kfd_locked;
 	mutex_unlock(&kfd_processes_mutex);
 
+	if (ret)
+		return ret;
+
 	for (i = 0; i < kfd->num_nodes; i++) {
 		node = kfd->nodes[i];
 		atomic_set(&node->sram_ecc_flag, 0);
-- 
2.43.0

