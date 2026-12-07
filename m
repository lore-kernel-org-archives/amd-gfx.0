Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FBB60A2600
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 20:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pl1pada8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAADB10E3F6;
	Mon,  7 Dec 2026 20:42:18 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012005.outbound.protection.outlook.com [40.107.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C22E10E3F6
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 20:42:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o7MgtFtUjPvKQ6ViT6ec6/sMXpsEMo99pkacNAwuM38h5FOmRL+w37JVAhZjhRnU90RFfg6L86CqMPRvu/znbjfxjKURKrd6oFKBMwk3inxPIFFpoZWOWJm0QxCp2z9IKrC1aK6/IJ8TjeFdHvKzgUBUsR8KU0c0EnXL1QH0AmDWGwONmVGXNAGQOUflF7MlBPZjMzne8d9L/q+7ahrgMhzkdKEF2Ri6Dfwt8pE21fn3M871FMuG2eX3EEBvNDjkrUYrV3IKRHU22EprstMjVYTMT391ogL6rWmpTUdRwll8yQt/bEy5eh1ihuR4oDLWcONXsbvbFqOs47ZRDcg56A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iVaZTb1bWnPBJycH6pZwRMinQUGYeqC2dBQ1apmc9wE=;
 b=fveqV4fOAN0c8yd21MJMGbWYk/1s6qyyxbjEF1ADqXD5QKXvhl4UfEO5b8Hy2CIRQgQP8NnbXRNVxmONhlVfvHQs8pARGZLws9bBUJiUtlVjParBcz/Fa/3s50OIXmWW5pCW5apaFE6tBpgYStX8wCsfnzJPqac7zlQz1+bC18aDwffnHUe/6zozNXkm9IwRsmeO6fxubv/oE5tW27Qe6zOJySOgIXsTu4ct7omMi22VEqAN1XM0Jmp6QGyyxtg/nvXoVTtxPD/6E1QzwiWoGzGQ1bPg+c/Llzc198q3rpDZxf8iRChz59bQpluwm6Z3UDgyI/daJSL9/oEvtUri4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iVaZTb1bWnPBJycH6pZwRMinQUGYeqC2dBQ1apmc9wE=;
 b=Pl1pada8mzYTYqkNlCgCixmueeUNYL3abXVTEbw1545JK0ohC0Qsra6C74bbZhuXSXap9PTjiXOina1GktpsZxpgkNtcIT4AAXu7TsXVRPnSsmxWeXFwuw5tRDDttH+4mtCP1SWTUEH90wLnWM94r9CquNT6HbJ6opIUlhTNw0s=
Received: from SJ0PR05CA0176.namprd05.prod.outlook.com (2603:10b6:a03:339::31)
 by DS6PR12MB257509.namprd12.prod.outlook.com (2603:10b6:8:4d2::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:42:09 +0000
Received: from MWH0EPF000A672F.namprd04.prod.outlook.com
 (2603:10b6:a03:339:cafe::35) by SJ0PR05CA0176.outlook.office365.com
 (2603:10b6:a03:339::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Mon, 7
 Dec 2026 20:42:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A672F.mail.protection.outlook.com (10.167.249.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:42:08 +0000
Received: from harish-base-compute.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:42:07 -0600
From: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Subject: [PATCH] drm/amdkfd: ratelimit doorbell_bo errors
Date: Mon, 7 Dec 2026 15:41:55 -0500
Message-ID: <20261207204156.3017098-1-Harish.Kasiviswanathan@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A672F:EE_|DS6PR12MB257509:EE_
X-MS-Office365-Filtering-Correlation-Id: 37f0b6b5-e7b4-4943-1274-08df54a28fef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: Crt7fIioINK8urddOnMOYu1jKftqFlBVQ4nrUxR7AZ1otSrWtVh+Z3QaiPe510zzzswZfvi97ig9vALkJimolX6gzNH0TRRaEU69kqG8fbPeu4aQsbmUaDdF/yKJzhWOwP8JgK5ZXjb4pt9KuvnzUmJfNXTVkd3CfidoGoi4AUYTqzJ52nXkmE1yjR8dDlt0PhJrMi6qXjA1dxBjWkZwIV0FxHL2nR7G9Prkn6CKtN3iHTcSdDsTMRfy6psh2FAyNi+/0Pt0R6/zTcB+iWYgvnOJO1UsxC0glNhC8lRaE46+cgRLC8TtIgD0LH9s9iJGcMkwgDvFgjVG5SFOLV6+6hym9qMVJIRIVac38S8QJC/lEvHEfOa7gIFlLSUYITR/5cro48FkK/Loz7UJcycNiGe1+4P1MGdmGQ6EFN1RG8/BcHS75D3Y1HZTOC4J4A2bL0C7QmdoXn/tEQ6oBXl0IaokYKsNHxu1YNHlYrwHfC2/3ccnw+97PmbLnurxQ0IpN3qj6N2+jm1TI0dJt+WDOh3Jwufhs64AxqI5Iv43f71JDgVyRQn1wjC7GCA4GySnK57tiAkDeRNQeOSMKlpMpz1/AQg+e6HFXhd6eOYHfAYBFkkS2ndowxUUCyGSUX0nr0vtiWqbfLbaL6XZNH3ddeMWq94TAFhDFnXGvo4s4HUmHd7Gu3eXjMy2WadPSYYX6tAlZenpbBsZWxelqXkyUg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ebFkrvVRCFWQbJZjT0+B8yPwaKeMySNed0HPPXB0u3PmudNkZQnuLw9n4+ktgZL5ALeCynAbOxpm9VhtMtWHbSn7MQVthTbZT0iu6oyjzkVS7egTDfjZIy/lubVnGZ9Cgz5E2Ch6IuJRKOQp61fBAELm73lE9N4lNGHwUDt+GSNBzCMSfJ2PuKzd1658jeFs7ZlNqK3ZRktm3moDtwhd7ALOBdzv739ELg3XPqsn/z/eK8chx2SuOLPbplhbJpdTw+svbl3k98P2TVIG0fbHJS6B5DWnPRi9JltxW1Z9kRx30xh+nAkY73qBJjTh3WyF0TOTFulfEitRWTGYdbM924EIyPFvSqqZ5vo9dWgcFlGTz0KTxnJN13t+GKl1ookxz9oP6XSAwQm5rPhTSEjub+V/Pr2jjexC5NonAll8Qa0BCAUlbvPjmpT+DLpS5lZh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:42:08.4819 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37f0b6b5-e7b4-4943-1274-08df54a28fef
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000A672F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB257509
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

User space can launch way more processes than doorbell range can
support. Don't flood the kernel log because of this.

Signed-off-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
index 6af268a031f2..d0c5c741d77a 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
@@ -288,7 +288,9 @@ int kfd_alloc_process_doorbells(struct kfd_dev *kfd, struct kfd_process_device *
 				    NULL,
 				    NULL);
 	if (r) {
-		DRM_ERROR("Failed to allocate process doorbells\n");
+		dev_err_ratelimited(kfd->adev->dev,
+				    "Failed to allocate process doorbells for pid %d (%d)\n",
+				    pdd->process->lead_thread->pid, r);
 		goto err;
 	}
 
-- 
2.43.0

