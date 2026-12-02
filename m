Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847B8606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 23:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2mb88mh1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 227A510EAF6;
	Wed,  2 Dec 2026 23:39:56 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012010.outbound.protection.outlook.com [52.101.43.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6C60112674
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 23:39:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j+PoTKLUprQnkQoHJz5WugAFJI5u+qb1b75E/esWCFSP1cVQlPEKzH07P2DcpTyXw/3RO2M289GMzDl/eQsYslZm0SD1NmlmulHShOXkej4KF6FKaX0tfmNQA7ENO9VVoxGVKOthxCvLRebE2Cpyzn9bJXRdTH9YRhEaz2YbTGZRHKH1doubkz1pFfSdgd2pJIKx4xUEPTtU13f1xWSmCwlSGr19K7epwP2R4+B+WwlQpwEXj1pSWoELmyGs5fmKnxZH1iksTwEEstD1dE3w14lHOvrVOZ/3BxNiUAL76lHcxoMc+Vio9sX+WVyTZU4/cbTEa76DWj1cWy1Ur7F1xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vMSiCC9tWfcfZpHaTH0yzxWcnLU3HuxtGlfpDO5OBYU=;
 b=XqhKJm0XfGLXAn0JMUHAQVyRj02X7zlqV5yy/pZHumh/V6e8Ca8X31mK3MhWkHfdmBlMSj8zM9bpVp0aGUT7ZQLWuNUcRGqOkWAKrk7nSAv7nvhUASmSmLivkWqU8hxTSlOQ5hv72AKtrMfHeJmYGTAtMAfImJycKv7CHmO05zSKzA4yleF73gKaKe4MuwK9Pb0Knx9RH/KbIzqMjh6QpTMWDYp4hSzG5xGeDw0LwL5+r6PPX6otPOdmHZ2Ro8PPCExCFzOcc3psItbsAQW3iW45DGvawFgXeK6h54SYEX9snFrbNBhKg7xIj6JR/0DYg7qWDCXmkBw9AOzj2Bs8ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vMSiCC9tWfcfZpHaTH0yzxWcnLU3HuxtGlfpDO5OBYU=;
 b=2mb88mh1f49rAeu3C+eLuL06Zqgw1Xl6spE7pX7k83j31YcgF/u2V9AGu7oDfxqgSs/kAHsmOsCchq2zfqIQ8UMlX/POI8jtu9skmdcqcFHmOgi1QFY7nI95gCtC6uv/xeS7CC59EamA1p7y5AWwjCOoBhna9YVWQOT9FgR5oQU=
Received: from BLAPR03CA0025.namprd03.prod.outlook.com (2603:10b6:208:32b::30)
 by CY8PR12MB7340.namprd12.prod.outlook.com (2603:10b6:930:50::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:39:41 +0000
Received: from MN7PEPF00000150.namprd04.prod.outlook.com
 (2603:10b6:208:32b:cafe::4b) by BLAPR03CA0025.outlook.office365.com
 (2603:10b6:208:32b::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 23:39:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN7PEPF00000150.mail.protection.outlook.com (10.167.254.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 23:39:41 +0000
Received: from aus0006770c4n-lx01.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:39:40 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH] drm/amd: Apply the suspend state guard to dGPUs
Date: Wed, 2 Dec 2026 17:39:27 -0600
Message-ID: <20261202233927.947719-1-mario.limonciello@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000150:EE_|CY8PR12MB7340:EE_
X-MS-Office365-Filtering-Correlation-Id: a5ce1098-2a6b-47e7-835b-08df50cd8956
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|56012099006|10067099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: WtwzKU2GxHmyan84slB9MdW5LooLmnxHQS0sLGApQFo3FfdQfWSRjaIYgIpo7aoT5kc7NOyef5Edb3hEbSnauRJFoNsnvFdEbbNZ72IK9tNj0vNb10tpd6HhGuAMKGii2G48IfZIFk3Hkz+x2AoE8QmNoxua8NeIoMJ6YI9NmxQoRUAZcCjZ8h6DedO88++BR9D56H6YcKR7Wcjws+J5sHKwyAtDUfiYPi2z6MrV0YuIcNaABu7Ce+vQQbI319nDSeBwg8FP8aVpGprMdLttLwaT5lnYufGottaeonRcpnLCxCAYEhdx0wtOVjMhaDBd8CaDM5L+YrMGAgwVmpfb4X0vw666yPA3Em80aHQbPLEZHPf67tBssXXGlwsuXPU79/qkBLa9ZDyXqBUTgj2XxMseMvjlszOesBuW2taXJ/zUT9naJSGNNtDE7QdyCdcUJWnQQdRPV4Mr96+nPbT54eP87+4MTmjMDoO77Uj3S6lCIU5NkXr4T2heKlJME3czAmVlCcQ7pCjddXcfJ2uRhRp5qDAdeICNZ7E3ebNCW4HzU/ZTn7slID4lAdFISyUiAuklWBaTJQtsr4F3UgZs8Ah9UhU4yeR8LD70m+Lido707pL1kCQfVLZZgYvHERBXcW438TdCTopRXs/kys86uA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(56012099006)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6dlGMYALLa2IHLYQ2kM6wdInecHM2HbznlDvBguOe6Tq9zGZh8tMf1Pmsvx7wjns744hTasq8Rant/kxrHQGAR8VMAIQkrrF4WvbPepi7JlDX87yD1+Qj3656FJ85bIoCHuPs2+VcWA6BBWKIB15eP90cxrzlsh03IV9CwBxwd1Nm8OXVo0WEqongN5dYC+qS4DH4B+us+WrzrXO3eOEYIkqwcJxV7fKO663DMF1HQq9MDVpotv4+lI+Q600slUNl9TTlwJ+RnPyMdtbw/u9BSG9xBDZ2Qmgfyg4da8v6w3cSndv+Q2FmrDehoQhNyTwXPIjfMXhSBt6nyggIIZuuSomofoWexWCxz/GayK4lLfFPt6ovqW8aNyohSri1aOhyLIneg2pkIoKKmyBICmwF+qtxG4GG3w9UTDCOEbwRz2NLp7d5h5xwJdlzlN4p4ry
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:39:41.2125 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5ce1098-2a6b-47e7-835b-08df50cd8956
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000150.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7340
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 1657793def101 ("drm/amd: Forbid suspending into non-default
suspend states") refuses to suspend into a different state than the
previous one, so that a failed 'deep' suspend isn't followed by an
's2idle' fallback.  The check lives in the branch taken when neither
in_s0ix nor in_s3 is set.

amdgpu_acpi_is_s3_active() is always true for a dGPU, so in_s3 is
always set and the guard is never evaluated.  A dGPU whose S3 attempt
is aborted (e.g. "Wakeup pending. Abort CPU freeze" after the noirq
ASIC reset) is then allowed to suspend to s2idle, and fails to resume
with an unresponsive SMU and a failed GPU reset.

Evaluate the guard before in_s0ix/in_s3 are decided so it applies to
all devices, and so that a rejected suspend doesn't leave a stale flag
behind.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6202
Fixes: 1657793def101 ("drm/amd: Forbid suspending into non-default suspend states")
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 26 ++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 2a86142699842..5223cc4d38492 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2655,22 +2655,26 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 
+#if IS_ENABLED(CONFIG_SUSPEND)
+	/*
+	 * Don't allow going deep first time followed by s2idle the next time.
+	 * This needs to be checked before in_s0ix/in_s3 are decided, as
+	 * amdgpu_acpi_is_s3_active() is always true for a dGPU.
+	 */
+	if (adev->last_suspend_state != PM_SUSPEND_ON &&
+	    adev->last_suspend_state != pm_suspend_target_state) {
+		drm_err_once(drm_dev, "Unsupported suspend state %d\n",
+			     pm_suspend_target_state);
+		return -EINVAL;
+	}
+#endif
+
 	if (amdgpu_acpi_is_s0ix_active(adev))
 		adev->in_s0ix = true;
 	else if (amdgpu_acpi_is_s3_active(adev))
 		adev->in_s3 = true;
-	if (!adev->in_s0ix && !adev->in_s3) {
-#if IS_ENABLED(CONFIG_SUSPEND)
-		/* don't allow going deep first time followed by s2idle the next time */
-		if (adev->last_suspend_state != PM_SUSPEND_ON &&
-		    adev->last_suspend_state != pm_suspend_target_state) {
-			drm_err_once(drm_dev, "Unsupported suspend state %d\n",
-				     pm_suspend_target_state);
-			return -EINVAL;
-		}
-#endif
+	if (!adev->in_s0ix && !adev->in_s3)
 		return 0;
-	}
 
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/* cache the state last used for suspend */
-- 
2.43.0

