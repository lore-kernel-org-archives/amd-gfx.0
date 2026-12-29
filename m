Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82935606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jk4kv5YX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2069310F69C;
	Tue, 29 Dec 2026 15:17:47 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010023.outbound.protection.outlook.com [52.101.85.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5218110F69C
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 15:17:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WjxFQzgyMLL9gud4RWnsSp4XVrv1pYOpNZQwY/GxzMCE/YJii4VrYvF41M2hJSWRyrdbXw6yJBplaXUMBeUCedhXffiHyhhsBmDXaGez2UvHINdAdvfvs5nvh1o7XKGNCBKobI43mWVbzwQUFi7ModqGblpPJMysjenasKSPKx9PXx/pKBW3tyRoTRc7UqhEGqy7lz2G8vWx5oxKLA09bzjHbc2CMbzEhmm4xheNSi7LSsTvOB+mtL6vGup6dAwT/4TX1XivRyxZ2sA2Xi8X5gHqi8LDUtWx39bP7d89UVj5EZX0mbJa7/q8IwDb8r5TdmnfU/tIENApgtww/hZF1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kieqHNQDPVe08qM7xxwo6nvoEXMz9Rn4w0GFDeLWk6o=;
 b=NtJUpGvEO44YgABFMbrG4mWgTtfEjzeNNXwmJ/bxgmL7g23/4rLTqk4nUJ10PlPVPXyXf3HImkOln458jaHKAOM3N3nfATcvXocM4LKlej3jvoTYN+MAU/Pi1f4L8JbAbITLqUP9uzHOiQJ4HptD7AvvL8wan7RNV+lOm+caAKV24UeK8Zg0jSXgyvAI3tP5DsLx0Y4rqMKSqH+gxd+I43fBCIdokOWfawan1Zr+2zrPhdFtWNWtzPhrq0Y8Orgq9+gEyaFp1okAEyzuiTBHLdCfPpEqRv0TVW0FtLA2IMHYDn4EkPJV3n4iBMfo5XOn+zghaMHN0QIHwQh+AlDdQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kieqHNQDPVe08qM7xxwo6nvoEXMz9Rn4w0GFDeLWk6o=;
 b=Jk4kv5YXIWH3m6YJMXcCEglNliZyVHb1/kypbisL3n9bw0N5rzwnlqVa7kpVStRsOgzj013+W6R256VaBXsm/bB3Kj61vPmuzQPtFdsfAJJX2FpvIQhHZfIG4sLs2QJdoID8+bGL0+QlUonMBNVQAPtRnq2E9M5DX/Y3NJzPHBQ=
Received: from DS1PR02CA0027.namprd02.prod.outlook.com (2603:10b6:8:44a::7) by
 DM4PR12MB6351.namprd12.prod.outlook.com (2603:10b6:8:a2::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Tue, 29 Dec 2026 15:17:35 +0000
Received: from DM3PEPF000265BD.namprd04.prod.outlook.com
 (2603:10b6:8:44a:cafe::4) by DS1PR02CA0027.outlook.office365.com
 (2603:10b6:8:44a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 15:17:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BD.mail.protection.outlook.com (10.167.23.250) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 15:17:35 +0000
Received: from MKMWIAITKEN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 09:17:34 -0600
From: <will.aitken@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Will Aitken <will.aitken@amd.com>
Subject: [PATCH] drm/amdgpu: extend reset timeout for sriov
Date: Tue, 29 Dec 2026 10:17:08 -0500
Message-ID: <20261229151708.7971-1-will.aitken@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BD:EE_|DM4PR12MB6351:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fca19d9-1573-4576-1550-08df65beddf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|23010399003|1800799024|82310400026|36860700016|56012099006|11063799006|18002099003|261022105027099003|261009223027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: r4NF2j3FxdO/LYSIrNz7g9IiagNbTK+pUy9cgGCqfvG7w+nf5KoZnrtD/eugfIaM8qZR93OSbJc7mmcNnDSGsIj3Lo15cwTtTPn3nRjQvoA9cXKl3N/2z/Zjs2chdMNckxd3ToUytLMlVnF4TVVasT53XNEVTVZb1MkJotTpxMq1F6bLzkrsgrtDu5Nd6b4w/O9zknfgdEO1xolN8ga1ETuClJh3Zbo7A1vuaqF6kzJiPiamTBZ91rTDsrdAKen0dqNr6i0v0Cd3LcY/Drvyf3FtLAurkjgfS66JavpMLrP+M2qjAjKwGBQwkXWi3FLbVOC/Oy0AH8ZCIuUBR3lf0B2xc0mJTfMxM5gGUognBCAXwbENcBSH1SKdyK6B7BgTM8JbbTt52NVdYtEV79DyKOQgOn+CJPSn8KRWN61bZKszOHJYSmvRT/h+H/fL4JeB1nyrf8Rq/rSXjJ+soDCV0ZzHVKXogSwBTxVcxVTpoSXaA7l1LmhFf7ZL8ss+Yq6CDNDP+rFt7FoWNclu95/r1LIzd8wshFwntxMN99fM4FmNbAR4WWeu7IwS3tVgo6dw7+razB+e5flHqXeN6l97YsFVDPr2V5fGd7M4oCH9XmzKJrQr5Q6bl6pjlZDok8n61VFfplRM6SJCQJkv+CThNGYQZmvPZRHtj/UZhjE0ga5gBjhHuXXN5ydn5m+RFDBn
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(23010399003)(1800799024)(82310400026)(36860700016)(56012099006)(11063799006)(18002099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5j06N+CXUcirvXBDQldXmBO75tW5EaMfcX5mhn0HzXB0igcGWFyzG5FMQqd0ymDUq1TB0CQ128W6JrDyypOa4FcxhiVe5pyQxdOQl75oPs/jK9BG9K4dMMgY4v2iO1toQv56h0WvxG1PUH5Gp0rvqv0cku7Gi4h5dZ9jAkZdIMBbo9O1Z2L4FtGGh6nqq+LfQYi7EGolCW5cwkKO0RfaByDT3JeX8OWMOVBx6It1CJoVyzJxby6t5csl2HLbqakZC+8WaauwdZfx9QYBn1kXY7hZur22dh8MFVhZK5dTIp1ILvh02eJuGL622tM8zbRQmRnzvJQH0TwZ95uRNn7qgKWR9KfOC+2kSS03rHVIZZLyPaxecbSAST1jZBKvIaZpxff9F5zhGN6lY4Ile4fxshXCbcS6T/kwc/Mx/a5VeMY3zt6uGHU0WsiCav271Jpm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 15:17:35.1366 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fca19d9-1573-4576-1550-08df65beddf8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6351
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Will Aitken <will.aitken@amd.com>

A worst case whole gpu reset for mi3xx platforms can take as long as
12s. Extending the timeout so all normal resets will fit well within
this window

Signed-off-by: Will Aitken <will.aitken@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
index 601a062382d0..948334c3f8ee 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
@@ -26,7 +26,7 @@
 
 #define NV_MAILBOX_POLL_ACK_TIMEDOUT	500
 #define NV_MAILBOX_POLL_MSG_TIMEDOUT	15000
-#define NV_MAILBOX_POLL_FLR_TIMEDOUT	10000
+#define NV_MAILBOX_POLL_FLR_TIMEDOUT	20000
 #define NV_MAILBOX_POLL_MSG_REP_MAX	11
 
 enum idh_request {
-- 
2.43.0

