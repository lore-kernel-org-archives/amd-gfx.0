Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F77E606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u1Ry2EfY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B92D110E872;
	Wed, 16 Dec 2026 03:16:41 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011035.outbound.protection.outlook.com [52.101.57.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1330510E872
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 03:16:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vEHL9YyT4FQspfTSYPqaxe/xb/M9adrrFPzgrXMBNChowWrXogifJpNpBGpf/MV+p42wN045S7Y2VZG4s+e5u57Xdyc04uNHJaaMxyakT1edIXCIihfhm4/N2PeaJ1GucJqMBU7RCkVN4yI8RxD0G5dVm4S93C9BYjX6GJ/u2KM/fiKOcEBktBRjUapiprOYAeKPUKEfuuPpFJmWCXWiu5/7zQlOxejp5xNHTKuEW4PdYwoMQye/oVODH+kIr9BKUMz0sWrjq476JYbW+tlzCPyMPRMzaezFSc/eNWy8A5VSg8/xpUCtZlkOBH1FuEqHokGph8Ur6OUKChjFE1yqsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TYyMhtd2POwECBIP9Xcv8wtahL10jvG2Hqqmub/49qU=;
 b=iqFiKFWE5bmxUXTV76L7OswUgxBL+mFY8KhiKC+c2NEzi4CsKINHdOQzWeQ/UrKVzLfk3CfEcP7NDfjwU41ksNNSg9YN53+cZ4l+U8fC6+COoKu/6HUbfbBHIOfXiokY1CCOVgako8zJFdj3HXFyb6GeoPfSbquTEMEvw0rDXV7Uic5eic569f0hyr/IJWGZhmUR8uZzjnUBnqsyNt1uWUukmno+n2HjNP6rxKLMXwwUjtYbOEn1V9diDlVsIGe5su2ukbopnCPYpbqIxJ/lOF04lXeKw0o6Xpw1ZNuUTwzOB05CAJNlkGZGNN7oERxuvW7bw5HvUUPuDQE8pce0gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TYyMhtd2POwECBIP9Xcv8wtahL10jvG2Hqqmub/49qU=;
 b=u1Ry2EfYRo/xLp3GQROx0OEbglM4LKXnwVZyukpAPJbNT3QLfWKBG4uuj931qIo47V+ZQ210QAoDAt/YoPf1JFKhJPo1Ap00ECNiz4G49dSUX87re0TElm9BT95MryRUSvEnoe2ZXnSlgk7xRHVw98vORblIkp82zuzq8J3kRvI=
Received: from DS1PR03CA0025.namprd03.prod.outlook.com (2603:10b6:8:233::18)
 by DS0PR12MB7581.namprd12.prod.outlook.com (2603:10b6:8:13d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:16:18 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:8:233:cafe::70) by DS1PR03CA0025.outlook.office365.com
 (2603:10b6:8:233::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:16:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007108.mail.protection.outlook.com (10.167.23.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:16:18 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 15 Dec 2026 21:16:16 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Yifan1.Zhang@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <perry.yuan@amd.com>
Subject: [PATCH] drm/amdkfd: only format the runlist dump when debug output is
 enabled
Date: Wed, 16 Dec 2026 11:15:29 +0800
Message-ID: <20261216031529.1186457-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|DS0PR12MB7581:EE_
X-MS-Office365-Filtering-Correlation-Id: bdebdcae-8ad0-49cd-00f7-08df5b22f3ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: hAw9mLt+H2f0qDAbQ8sGP9Cide9uE7BGFeK0epNyaFZoSbGTZ870FaA700z4qyURvG761BUuQ2YONcEoaJZL1ZBj5KQTHmxg+g5C2mcyIe7E/FdtHDN9HABYB2i1NnUer9Mp7BiyLYXe/ZN3Ss3nXjWzhAdBUQr2KXRnqn9A2hxKW+UgmyVG1MG0ry+YR8ORaFwJXTYmTgKtYGB6z/XZLMPWz7z+E6rbzmZGpTNgu/u231RWAH2Z72qlaGiSGyuAzewnYXjrmou12sd9pmV2JN/U3pt7C1Rct0+5EuPQzdXw9XwliLaLwWwWSoD8T9ddxY4I3GK5rWTewBue3N9wFuBpg773sKy76+oVhZt+6f0nMpvi7Kv9gkSWSzYBnePSaElABnA1x8RJBKnxp2KtXcoOYSnfBivn6e2zBkDSUzhl8s4wXOb6N7T3bnpzlXjEgaF9ZOoJVIcxEZB0bKaouRORga89G0+UaMxtEzfAUTIPKtmL5nKKc6Bj3K+ACJGMqiKSeC/FPI3Z+K/lP9GPcm7G0+IVMOI0wgBK4S0mW0z7dwCeJU2MCkebW9kTRL2rebXVOEbHvO1W3z86rSS0PA/zL6/tCmLnBjzASeKjqGJ3suNtyAwTt7ux5ZEjTmFS+6Fe2A4tqheonQ/WzMkbLMGiUKXJ83NCA82jV+DBH0MEIXkPrPWLaz6LBkOKspoPDJLYSAc49z2kwxw1KXMWRw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UXBGXcqBGTHsgr3miPz+S+3QiUXUdfT+2zaPCe/bCoO1eB4vksRpkM4+pv7McFHjKCAbMvklw3VxTHRTpjfOtLcL7yVvV61+zEPhLdGrZIsD0pC4t118jJ59w+ZbkWeVFGZ3QmpdWRMFHtmqH5YUeQ9R4zbNdnIBLApeTT5JZAeAbZd2BvPQd0PieF9rPRxY+FKUky+imdg1GMHnxR9dc19P8zd8BwMhp0NRj20KrfHZxE7XoMMxNdQmRFcgdBItsLZFzZEF2iUEBlLGJnkWrXnIPQphweFfYbJYFnRl4YkR91pHAOGaFf4f0qLJCaVqFlIXhRIz1FnK9HqH/X7srsJHek7ViwmmviFPpR44RXWYiEErX+kfs2B8962Pofrv6jyJAraiEvwx4aGnarclbABbzz3xa4bNuU81ewpz9mk7td8oasRfTj56VwmcaSSm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:16:18.6273 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bdebdcae-8ad0-49cd-00f7-08df5b22f3ca
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7581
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

Since commit c53d678cad30 ("drm/amdkfd: Clean up debug runlist printing")
the runlist dump is formatted with scnprintf() on every runlist
submission, even when the debug message is disabled.

Use print_hex_dump_debug(), which only does the work if the message is
enabled. The output keeps 8 dwords per line, but the line prefix changes
from a dword index to a byte offset.

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 .../gpu/drm/amd/amdkfd/kfd_packet_manager.c    | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_packet_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_packet_manager.c
index 85bf1790a6c8..6ae70c49c1b2 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_packet_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_packet_manager.c
@@ -139,7 +139,7 @@ static int pm_create_runlist_ib(struct packet_manager *pm,
 				size_t *rl_size_bytes)
 {
 	unsigned int alloc_size_bytes;
-	unsigned int *rl_buffer, rl_wptr, i;
+	unsigned int *rl_buffer, rl_wptr;
 	struct kfd_node *node = pm->dqm->dev;
 	struct device *dev = node->adev->dev;
 	int retval, processes_mapped;
@@ -269,19 +269,9 @@ static int pm_create_runlist_ib(struct packet_manager *pm,
 	}
 	pm->is_over_subscription = !!is_over_subscription;
 
-	pr_debug("Runlist dump:");
-	for (i = 0; i < alloc_size_bytes / sizeof(uint32_t); i += 8) {
-		char buf[128];
-		int j, len = 0;
-
-		/* Dump 8 entries per line with an index for each line */
-		len += scnprintf(buf + len, sizeof(buf) - len, "%4u:", i);
-
-		for (j = 0; j < 8 && (i + j) < alloc_size_bytes / sizeof(uint32_t); j++)
-			len += scnprintf(buf + len, sizeof(buf) - len, " 0x%08x", rl_buffer[i + j]);
-
-		pr_debug("%s\n", buf);
-	}
+	/* 8 dwords per line, only formatted if the debug output is enabled */
+	print_hex_dump_debug("Runlist dump: ", DUMP_PREFIX_OFFSET, 32, 4,
+			     rl_buffer, alloc_size_bytes, false);
 
 	return retval;
 }
-- 
2.34.1

