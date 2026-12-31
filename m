Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38D0606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=twqjKNEY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5390210F296;
	Thu, 31 Dec 2026 07:14:13 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010016.outbound.protection.outlook.com [52.101.61.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D68A10F28A
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o61IQSq8rUltlcagYv1evBED6rq8dyHPrT1qXOeultGbYJPXfD9gKqqoFyRBQt4rgki/6HhudpZ1TXZ+K3KKV2SfvQK5I0tFCY2FImCrrWD2vZ4Z1Am+Udr3/zBxcuEOLN5aI900YPikwXwkMXxmdM5qI86uTySCOjKJJ2jcaM4A23BOdAODqq9i+0CjTei+aPVWxoEpT9vn+NgRgcCUhNySlZyC8m5w9Wm53CIoinmy2m/wHABT0sthzqn5UB3mILuSC+5PvK2qcRZ/SA6OdYeppy4/XEur5ftV/Y/EvJWVuZk1ty21wj3q3j+Tr4ZPQLC2d2m2q/9HcUQEy7xH9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C1HeWD4UiBCZiWNx6Y4Umlwm3LSXm4ACoPzni2lp3Hw=;
 b=R3OcSuraEOQO0FvECWdhoiWTLO7+8cs7NAf32orpIfwid2KztRBCQs5QiaGU2p54Z23Vm7AoBj5UXSvNZnOWgbhkbPAxA/oqhpSheXLGwIZlMUdHbPZridf9NQqWTrPtzqBHuWcbP6D225VFbem1XZUbBXKvZyfjOEhQa30qOaZP2Imbez/Wj01YniYOy+4MHCbbPcCLEIEtqsQoTP5rMYVvY35eTNzlxFK3+6GKo93oLj8idR0mw7K77XSiYfUt0tuNRaDMW20bEwF7yVs0fr0dTegSSGO1onWyz5f14Phz7nn0ytxgs3CcIdr2UIypiqdhehmMgwxQbIq9GrvjQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C1HeWD4UiBCZiWNx6Y4Umlwm3LSXm4ACoPzni2lp3Hw=;
 b=twqjKNEY+M27gH5TOPFf88AEYzQPPdXii9OS9lquT3EG13kN6lJkE4MqPNE0x/j2UExNLY/a2Uur00wuBeFPOyk/VpAh/zhUOCbN8PJEb+VM0rpZLxa+PX6NyTHljQQkMdzedyx3ZB0o7GTD7iHygM/oBvC4dbSuliP91NYT44c=
Received: from PH8P223CA0014.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::33)
 by DM3PR12MB9352.namprd12.prod.outlook.com (2603:10b6:0:4a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:01 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::a6) by PH8P223CA0014.outlook.office365.com
 (2603:10b6:510:2db::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DD.mail.protection.outlook.com (10.167.247.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:01 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:53 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 12/46] drm/amd/ras: destroy umc mutexes on sw_init failure
Date: Thu, 31 Dec 2026 15:10:48 +0800
Message-ID: <20261231071122.3105806-12-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|DM3PR12MB9352:EE_
X-MS-Office365-Filtering-Correlation-Id: b619072d-2de7-4241-c7fa-08df670da510
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|376014|23010399003|36860700016|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7ixSQH2Q9iZNvCgsML5k5Hm1Nk6pyJAANEINfo4iz/3qeH4OPlr0uah76eGoqTTdBycmqhNOIyoIfX8sMAARgfxar/cnqdjNnxUgRRdJQlTusy10O5rdUqH4Ac8UTPVCa6r/Zc0V3+/eF3pxWH5awb66o+Ln0JcQP8/P7CP6Uv2uASyWIqwqG4FirOdP8FoQKTT+IcBTskvkNvjg3JKoXMOsIN+MDgW2RG33RsAMVR9OZgI2YUOP9cpj5ve251bfPKH4hqinXjcptD9bio+TqkwDAgCwcPy+7Wu2fwA4Qa4uo+fv6st9TNS6GHCJa18UQe3A2Jvajl6ep9Vy99sZ+w9lOv2yksaxyjCxG535doUwErV2mYHPYj0m+jDyfnujtjRMLP5+te7hkiBMgjijb1oP5EBbnJ/1ZDTAIR2IFhBXfcbGgKy/HLV81UPjt+hDXe8/DsbC+eGfNMn810s8jNDy7G3bjI4PwMenY6Nn7jQgB8hTwscq5eXLKzxN9yVU9klh3lfL0j9TaubdBHHCw24W5xfaUXxi13wRRhl8aVpiEwnMASCadyosTCQAUJskCKGIYDpoijHDrFMXUsNx6f7YUXqq5gnkkSfzi5Qw5lOL19wYsUYOix0QJgfvLpIyKK2M4qUktr7OjAn1QsMdge4GCmDMYrD/uAcgyeXrhb+o44qa9aFsNkpydo4MO279jm5PXNQh/wxJ1uiYs0Q9Rw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: APsW0XPzlTzif+/qnGtwrqoa8pSJ3StoKCplJvhMz5gA138T3yWzr2X8iYyfPIZ5doX8qLMvQsMXM3RiR9hWVTHyL0INJQySZybFR5CZcDP5m+lsOescwKM514MxVjPA07P0WqQLenMcXNwnWkJOXied13RyuqoKzzcas+ECr1TyWhmN6XVUa5KDoAdygeumZzt5C4dPg36gluW/CrlSjds2I7lxOEZqRnFvsvBZo+NsY/mqWjplEvVXDjBfKrKZkrgPPOV8lXH8j23ED2wTkM5Dj+9Ji5ebkwu+SmErXNTkoZy3TDJgG1231pfGKNxXwyCJ8GnajZ/go3d57jDyOHxiM2cZctE8MorsV+sfZz4aFykzSpeM6JTI6cuMmixSWuJFsFfXQh0dDOpWFy0cGNoSHYf8e6E2nngw9GpmjtDp2tBgK8/C/b1Yo0MQKvWt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:01.0593 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b619072d-2de7-4241-c7fa-08df670da510
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9352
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

From: Tao Zhou <tao.zhou1@amd.com>

A missing UMC IP function returns before sw_fini runs. Destroy the
mutexes initialized earlier in sw_init on that path.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index d55af47e970c..f0fe775c775d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1163,6 +1163,7 @@ int ras_umc_handle_bad_pages(struct ras_core_context *ras_core, void *data)
 int ras_umc_sw_init(struct ras_core_context *ras_core)
 {
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
+	int ret;
 
 	memset(ras_umc, 0, sizeof(*ras_umc));
 
@@ -1179,10 +1180,20 @@ int ras_umc_sw_init(struct ras_core_context *ras_core)
 	ras_umc->ip_func = ras_umc_get_ip_func(ras_core, ras_umc->umc_ip_version);
 	if (!ras_umc->ip_func) {
 		RAS_DEV_ERR(ras_core->dev, "Failed to get umc ip function!\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto fail;
 	}
 
 	return 0;
+
+fail:
+	/* sw_init failure does not run sw_fini. */
+	mutex_destroy(&ras_umc->umc_lock);
+	mutex_destroy(&ras_umc->bank_log_lock);
+	mutex_destroy(&ras_umc->tree_lock);
+	mutex_destroy(&ras_umc->pending_ecc_lock);
+
+	return ret;
 }
 
 int ras_umc_sw_fini(struct ras_core_context *ras_core)
-- 
2.43.0

