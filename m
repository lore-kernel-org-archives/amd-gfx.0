Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87B1606A334
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1jougyHJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 531FE112596;
	Wed,  9 Dec 2026 19:09:32 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011068.outbound.protection.outlook.com [52.101.52.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BFA411259B
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j/p05T950tMg8JWnU+hsyaMv0ZDEJfwHuKzO1ku+nH2WDtYIPnVp0ObckcEwITov8k9jccTe/A8NBi6Xqys3uh4PoDkcdKOxiJzOIfFhMJsD3nu6myvQDyQVIfrsyA8HC4qcWJqYPja08HnnZ0711Yi02PjYYAU3iP64Cx4iqzvgb+0VYBb9q3HeWJG7drqU2mmF5tuv2I67dfcYhbYJ30orccRY7g6EmI1IJiALh4wDtgjCVJ0p4VFWzZ0AGSq63qYbofyfYz7riga3ygxcmie5VsUuFg49Q6dlKWc2YHXI9dfl+LAlNoAdSJJSgCx7BWBKIrcheQdEvyegB/hhAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nf4z3KHsC9XSzgZIhZXtIOwdLqiH4P0l2mbGYk4hj7M=;
 b=gWXaa4kFkdb+2e0UWvTEcDFfNtttKemrAzXQCQQAUBQgclCGCSSurvs1sWWOiFw/dFi52oj/xA01lGsXtnW6gr+96S7jiL+r2wXJHYfRLVV09ly2QAXcYBB5aVdmq/aJBy/f29zviS4j1P+tWoeqaPOs5PCK/6M2iJE/ba6FtEHKPO0zCYD8Ie2ThnfRujxD4FYbH5br15sajR1j28K5+PXQDt2RRxKcHbpCXFEAhHQXsqQmUnbXbGb9tz1i7jOHOx7xGg0WcrtbxNZgLDOpTxWKCMlHK2uKYJiflTw8NVYDHgTGgscLb/iQnnMdyhQ+svO06sVzSOtiaC9zKLzydA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nf4z3KHsC9XSzgZIhZXtIOwdLqiH4P0l2mbGYk4hj7M=;
 b=1jougyHJSuSm/W0yNcLFhOvq8thw/lbi/Ks4oQ1s/tJ7MaUMDwXL9WMZc0qKzum889jcObuyk+RU4T+8x7KWXTfJfY+bghqknxSqhCsnyJIXWRU+B6fwww285mY8hmNUzVato7kWJ+NkpzO3xZb1CyT2/IgNnmXW0K/IpA3Jn90=
Received: from BYAPR05CA0054.namprd05.prod.outlook.com (2603:10b6:a03:c0::32)
 by MW4PR12MB8612.namprd12.prod.outlook.com (2603:10b6:303:1ec::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:09:21 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::22) by BYAPR05CA0054.outlook.office365.com
 (2603:10b6:a03:c0::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:21 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:18 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:18 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:12 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 17/52] drm/amd/display: Skip writeback connectors in
 update_phy_id_mapping()
Date: Wed, 9 Dec 2026 14:04:05 -0500
Message-ID: <20261209190716.1867917-18-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|MW4PR12MB8612:EE_
X-MS-Office365-Filtering-Correlation-Id: 477d1955-5b12-463d-085b-08df5627ee7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: HeUDfbm0XlZHMHZRbyg7LxVAw4ddvYLI5bQUjy3KZQqdkAYnjqFuCTkacHwEVEXz2HPFxcx+ekCxmCWhrbct0+nJkP6oAbMtn3eXvyONZMzh2pMoE1lVKHwnjaipd4U9VjBhZRHYcLVqcjtuIcmBnurtcOOHyZgYnqMQfnovh79xXVAnG+B9Bh8a951zTGFAQ6SkMGzKOxm7k0cnqMV6BeUFdETnv4wl02H0Lg46jMpAkct3vQnatzwvJAt9GISKn/AttXB2XGu2n5Wp/LzD2yWPGbMHNVG87VawE8OBj6KJbNFkFWKUqfgwnwofamNSjyaeThHVkLcx7KKxafjBd97XNiCv8oGAxk4FSw7+hzvD54kgs2D6fRbtM1590ksyGoFGwPXQwAlX6WBbuD01SLGk4LlFFBhDRUulVCLmHJSxJdYRp90HrOlqnUO5094cyGwOmcGuxNZB9qqpdK474Ql4HAfGOb9YPGowsOgIkhX2KZBuB76gik23LoNRR8ZIl+dbhm/7sHBZ8SNFwePo/ANnDrxz1jIIXAKkO0nDDOwjZ2LtsOfraLel6qey/MI4lhnj1b68NTz/wVq5yuouvnM1gl4d9UptqVzsMw/G1kr2X/J9hXIbjcbMgMb4Lozcfj1JjdfQzX/RFU8yjGqPGGc0TxIfWwjTj0om9TEUqeP+QsT5+iIcNmkwGw7xWUhzuGo2uDUuXLUXqwo8UceLSA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JtZFfqMG2L+JV2tdhX3ZCNbpfOQPLbA/3ar/Mxoc/pA8/aO9Xvul033jR1jYF4FGOOOOiRd3XNSu3pdd9nD/dlFLseWHRlvpSrxfNZUPj/CTThOSGB9TEJ8DExWh9Op4R4dbJ+5YxOGKQTObD4d73CrHCH0t1m0co82zLrP7faJHGF2DWX8P63Vna6rSukf/T0cFC/T8v/o/6CJsy1SC+jCNbCerSeR6CuaPYtFG1WP6Ubr8Ua9NXllz8/QUqvP+UEnUY8hMjFkNH9WLKitrF0MA+PLg96XiDBBH8sLi5psRzhYAW9U5LFaA4WPMsxhvtAZbvMenyBh44MWYdfS9cbvp7mHIuuYuC4BXr2PvPL4JXrAcLmyD9aQKSlHiVQWsPVQFkZ2LplLRVa4WT5ui3Pgem+5SvsnBtIpsEXZyKI+oCw24wxjcHqrTysPpAs+0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:21.3535 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 477d1955-5b12-463d-085b-08df5627ee7d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB8612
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
update_phy_id_mapping() passes every connected connector to
to_amdgpu_dm_connector(), a container_of() with no type check. On DCN
3.0 and later the writeback connector also reports connected, and it
is smaller than an amdgpu_dm_connector: dc_link reads back as a
fabricated non-NULL pointer that the mapping loop dereferences, and
mst_root is read from past the end of the object.

[how]
Skip DRM_MODE_CONNECTOR_WRITEBACK right after the status check, as
amdgpu_dm_crtc_set_crc_source() does, so a writeback connector no
longer takes one of the AMDGPU_DM_MAX_CRTC slots either.

Found by CodeQL (CERT-C ARR39-C). The rule reports the container_of()
itself and will keep reporting it.

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c
index 07b3bc45ac86..f1fbcc8c1d3b 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c
@@ -174,6 +174,9 @@ static void update_phy_id_mapping(struct amdgpu_device *adev)
 		if (connector->status != connector_status_connected)
 			continue;
 
+		if (connector->connector_type == DRM_MODE_CONNECTOR_WRITEBACK)
+			continue;
+
 		if (idx >= AMDGPU_DM_MAX_CRTC) {
 			drm_warn(adev_to_drm(adev),
 				"%s connected connectors exceed max crtc\n",
-- 
2.43.0

