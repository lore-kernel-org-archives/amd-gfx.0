Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B34606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QekQTJht
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DA9C1125BC;
	Wed,  9 Dec 2026 19:10:39 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1BE81125BB
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBafGy+WZHxFY9L0HZt94DHB3PR7CkMo9A7QE2bwNk/iAtpGmXkp/xeOddQlEkO3nl2FZ1Fc5Lrq1yeHz6HEBBYGXWL59iYPwPv0/57dMNlwr+dwS8oEYdYpUutS+GTQRu3qui4J/4LmHrz3V4xuh7BUvjKXQwQ4Hy6ETu80H3e90W/KKlB3e7zvt2w0u3l/W9epJ/JY400C7oZJ319PXEoSwmjf34noZs4Vm0uaWwwlD9Qz20j+BuFSqwFqJ5ITMZGWQSbsis1D7u5Asw6wlwK8HCqY2d/rya/fdfNWrEZ7c8UYfdz3l/WNONZV1dvdfXQeSEvNb/bnskszW3dggA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y58ctCxcUVb+avZUutRcEhxDqbaeRj6ExPoNXPGXVB4=;
 b=SFUWhaS77f6XN3UFpcu3dSvuLHERCtjkfny+PxAUkFuwFTGLIjxpvtIrtIfgkkhinoLoYm2gr8HtPOFUieOJzDDzSzJFcocmltiQB6dbvjVyF0/0ehu/jfnSOy+qmnVGcZ3rRB+uS+BGG6qa8xA6tqTh77ptoodyIHLP01h61m0JW5ilVmxsmpjnWhGsx1Ljuy6mz0ktnSQTdSh2zYHXRGEo2BY0ry0LnzpHwa0LYoakIhIjRJyk8H63ScqRatArp2Ca0+UomxSSvDW86wiz+5Sd/OrMlIYSXKgV0W31DEuEuH0+J2Gmg5EfqS0dgI2/6zx9CaWt+NxjtETfLeE84Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y58ctCxcUVb+avZUutRcEhxDqbaeRj6ExPoNXPGXVB4=;
 b=QekQTJhtHI6n6UP1yolf5b2qNVcfEaYVVnEZjXGI0dluyZ2T1I11po9Lwozw5+4fcdfWiynn4yB63kDCrQjKbpo4FesOPolstKuI6sLe9Os5csGA4oP4qGSCuk9UcEBhVsegfI1v/LN/s6xuInYsjbW3Cq6dmnWWddjL1ROH8o8=
Received: from PH7P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::19)
 by IA1PR12MB7616.namprd12.prod.outlook.com (2603:10b6:208:427::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:23 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:510:326:cafe::9c) by PH7P220CA0012.outlook.office365.com
 (2603:10b6:510:326::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:10:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C8.mail.protection.outlook.com (10.167.244.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:08 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:07 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:01 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 36/52] drm/amd/display: Compute the centring offset in signed
 arithmetic
Date: Wed, 9 Dec 2026 14:04:24 -0500
Message-ID: <20261209190716.1867917-37-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|IA1PR12MB7616:EE_
X-MS-Office365-Filtering-Correlation-Id: 9430a12d-419f-4d34-ba3d-08df562812cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|10067099003|261026121527099003|56012099006|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: XBBMOBKLyzfnQnf+uJhMFmLGTjqmEFTt/usGPPJmjPND23I0W7R9pSLZkZV92p8itbRJXRuwO4vIHL+hcbwepV2aedWeIRb+iv4/A6UFuYqKCDwY7g8mC0GD3b3Rgwr1eV+Ooc2/BSxwnCLt2JdAn3iJVZwoKsuiSC7YDARtgWTJ3jyyRjq4pChgAK6d8SYPFHmbraCN2mUkZgGwFOPLW9qXhBlp9REAqjyH5c1sD2d4rGDcTAZR4rqLuMXYWqJU0HZnRPKZNBAbU+4ph3caJPVK6VwmJaAiBtN99FZwBWDC2vbjGhXGfa9b8Ra7PM1rhFMD2kF/k/7iYvAUqN1nGk0LP4UPDRnoeVAxoeFlrtFJ2UdUEqsN/Bxq3lepojtHhJEf+ZBqz4NFpeISMlu4O/13ZajGCiTaScmHmj1G8BX7D8vzROIbqqw4f0Vt8uXeuGYVDB+Qprmf0Ce+m2H3UWm/sbgqE4fg/bYUoZJqcRqyPDMV+VmAU1QpE7CmGWHJPb/MSC0rtx9Fgb6N3KbTAAFUPIwxrD9zUkO0brKFloBOh/sK1vsvItybhzx5T2TPVaZpRufQ0o0ZAg8qP4+s5GYFuWMkhoyzHDvqTdeAD3DfiApssjrge1Elg3qFrJ8k8JDRWpLPRcTcxbhB/n3LTe1BEt5VAM8jJ4uFiBHqXRVAPC5KgU6jnCE+fvgkSOYCR0osKytIUkuMPvX2vAm4SA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bqNcmpKYCh8zQquqiC4H3HMM83/n+XbACBJJNZFuBya5iS2TN/FKX868N896wlQxtpJAAcy/SM5DxNGyimRZ4wiko1uHtR0JUv4h5BGyTf2AI+foVai3IT4SehEbKezOQ4CWBV+cKlXptuReeLSXNg2JcBeVLfHzZhappLMR6CtD0KpQCuO5zCcsqWmJexO7oj19F8IO8GkglVNt1sQ7+nuWrsRzIe1SgcqDBeyr/17r1rmc0Gwx29efwybOuLA83OuTt2g+kuTxCB7zlsg2WSvWEtQSr6zUw9+t4eqZIoFs8HC9cqJAmU8oYa5G2OGF8yZ0DTMJ1UTeq/xkGTq7J76H3fjfnsLN/M19I0/twWTGrRROzRZEWOi7jmr1GQQJ7xUihitixI9jk4e4SHhx21RcK6mlM4ly7Bt1lB00Y2ZUBrLQ1t8qgnObU7lI5gNx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:22.2558 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9430a12d-419f-4d34-ba3d-08df562812cb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7616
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
amdgpu_dm_update_stream_scaling_settings() centres the destination
with (h_addressable - dst.width) / 2. h_addressable is unsigned, so
with centre scaling and a mode larger than the native timing the
difference wraps and dst.x becomes about 2^31 instead of a negative
offset, and adding the underscan border can then overflow int. The same
applies to dst.y.

[how]
Do the subtraction in int, so a mode larger than the timing is cropped
evenly on both sides as centring intends.

Found by CodeQL (CERT-C INT30-C, INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 9f9ec11fcd74..0c99092cd817 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1476,8 +1476,8 @@ void amdgpu_dm_update_stream_scaling_settings(struct drm_device *dev,
 			dst = src;
 		}
 
-		dst.x = (stream->timing.h_addressable - dst.width) / 2;
-		dst.y = (stream->timing.v_addressable - dst.height) / 2;
+		dst.x = ((int)stream->timing.h_addressable - dst.width) / 2;
+		dst.y = ((int)stream->timing.v_addressable - dst.height) / 2;
 
 		if (dm_state->underscan_enable) {
 			dst.x += dm_state->underscan_hborder / 2;
-- 
2.43.0

