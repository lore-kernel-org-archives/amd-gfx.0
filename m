Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156F3606A32E
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uUOFYo51
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A193610E3A1;
	Wed, 16 Dec 2026 14:55:30 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011007.outbound.protection.outlook.com
 [40.93.194.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DE9D10E3A1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 14:55:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hDfRWEd44NaJ0KJGI1ZER7FqJNEP/rVoyN6KZcUYBoo5EQp1OzS6ONBL5WwX8haryn6R2unrU2gk4uNX2U2sP86foJV0TqDtIjyZKsNXZ4SQaNoZsf+RYBYlqTNIMoH4hR/p/Unvo+61TZtzwddN3dlom/fL0CXVcBCH6XW8w3qGS7d8gJIDp2+JYcIHdMh4S/5PYa5Mo+2S015brB7nEEKruSxMYjQpspteWFypkfqWzzTZm/p2SU5qtpN/SSwZb8EhlOh2Ncn7wyMT6zzA0B9ZIv87Vw1rsGp3q3bPGS5toWshqJo+OoeFqBLHXcrNNeNwPDUyM07Tm6LvMVEEag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/HZnGEToYlA45XJq7CZcrQWu0rINV2bdS4eaRibP0jU=;
 b=ET1cF71CWjBrn8i12BmoVM02owvNnLvQ2VzHBefkoI3GgWqMVRVvPoQyz3GyP09rBX3sZDjX4vBKrRtrrXKvNvul5J7mhXLwHM5/WuvmvKifccVxIU/reJ0mjb0jlL37HGE81ZQ/qEhEoqoYPNYdfYPMzSoAvLs7PZLhvEWBvmi8HT93fLD0fevYTT3hjXYLSFUjsslclClDKzwLdcNDCS2z1X1dQsamW3KA0IrT6brgqP8Igo54YY3wXFCqA5IbrFxhzl4ifnl6IdVdAOzVSF0G8AwKY4hKGhLwlkd2J5cIGPF5a/QY8B4g5wh8VIZ/RnKxjWZV9FUr6LereR3A8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/HZnGEToYlA45XJq7CZcrQWu0rINV2bdS4eaRibP0jU=;
 b=uUOFYo51Gp9wy/hcNIR7XYyuJvT23nF8pcAcnbKb+EeNghD03mnFX9+/T7yFzak5DoVTqb1ze3uPMRQF01noBpmRQiUht8PMQsGdcstc3GIGjAvbsHACxlbOGod8wx1KmfGdvB2zNdM5oXX/mOSKzG9UvIiXF1a+FLy7LkK3hLQ=
Received: from BY1P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::16)
 by CYXPR12MB9387.namprd12.prod.outlook.com (2603:10b6:930:e6::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 14:55:20 +0000
Received: from MWH0EPF000DD310.namprd05.prod.outlook.com
 (2603:10b6:a03:59d:cafe::6b) by BY1P220CA0008.outlook.office365.com
 (2603:10b6:a03:59d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 14:55:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD310.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 14:55:19 +0000
Received: from mlse-blrlinux-ll.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 08:55:16 -0600
From: Lijo Lazar <lijo.lazar@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Alexander.Deucher@amd.com>,
 <Asad.Kamal@amd.com>, <kevinyang.wang@amd.com>
Subject: [PATCH] drm/amd/pm: Drop OD_MCLK reporting on aldebaran
Date: Wed, 16 Dec 2026 20:24:54 +0530
Message-ID: <20261216145454.1745759-1-lijo.lazar@amd.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD310:EE_|CYXPR12MB9387:EE_
X-MS-Office365-Filtering-Correlation-Id: 6df7e1ef-1629-446c-23c3-08df5b849a8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|56012099006|11063799006|6133799003|261009223027099003|3023799007|18002099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: bPe0gTz4vDcaO7PWPHPNghdl9j/reNKpAJX8sTtoWs0tsHM5aersN9ZCuHSqO1le0+A6uvzdtq3mR6wpJKUi/KlBBOVU6rTVVh982rxPvAC/Szz8VutEto5tL2ADvbarK/Ro48wxqDIIwjk0tin5qqzrluev1NLELvdQc0Im7ws4Y12StC4xXJJDDkUsEDQzKY4QVZhmkuIwt/F/emN2/MwX80WEce81xMEpaRhHzrfSNEFlgkuyQQCJUKaVEICMsmWP7LAykjOHOkSFnFhQT37uhJX1fQLfSANn2Au6qjkdBC245NNe2bAqkUfYn3E7ugoEhpu6lVgZB+ticJyvd3kRzdzMYv7AYb6jLpIFdGZ/75g9fjxZH6SKZAyklhpsgoXQYyYkNCRvrNNPnkHphtCPNgKft2dwuum4+9xJ5teo57n2/YVOkuYyPkY4h1h0JN9Xj8lPqgEVjlgqaRFMlKVVhuM0JG5G+nc7jHOeMJmq/jzECigQ5347TarYRYpfW3f3SjazwtrwEtFO64IRopRv4P3evgIUgKBOuMLdpdYojlJuVyibhlrsxrRvB7AKWRv5HACsjCj26iBa42lyoN6PAJsfxspgASKZ3yoohsGFTBh7c5VYXXdhfdo6ZzdDwE2fn//qAex8WobAW7To6reMooR1rQLbpR5W4S6JmjF4ezHr9oI/1bC7m0i0DKgIr6RCUDtHaCS+HEBJuFHjFA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9i/mIX1SGFoensx9wGK4mR4cvNoaJSAKWrm1Mx1OhmxGnCoMUEhWSYYFoCk4GjlqtvVjZCakC2l8ZAP+gGdDSe2Nw3HcZAOD70GflAPkS0XPtZGN3lQCZoedOSeGnPB2aArowrCclJJdbiTnglzc+z/ffUBg6Am2dGKo7Q0z5lhTN0B5eL4jEYmYqv1VwZDAXz6rKb9Q5TWTlbIfrp/Q2TK3/XeOVxJkpxFaHfmWauNHUQvYIuWMa1lHmigcLV3ThJ0fIdPbsQhGS87IZFHIDxP4kR9H+JpkMArpnYE4DVo6exNCTf0+e/qJXsUXzH2aKehAj9LGeko6xfoZiDClZHxlbgQLQwgah0exuB7+OgU5xNk3Hfe55tAz9+ZUDS8QAZzKHmeoo7gpHy9IevRUigi8+Nw155A/ESKx2JFIX8SaijCyhf4l+MB15J/6M07m
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:55:19.5437 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6df7e1ef-1629-446c-23c3-08df5b849a8b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD310.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9387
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

MCLK cannot be overridden/manually controlled on aldebaran. Stop
printing it in pp_od_clk_voltage.

Fixes: 8de7948da75c ("drm/amd/pm: Update uclk/sclk limit report format")
Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c
index 1b1ffe19d002..eb6722fa8a52 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/aldebaran_ppt.c
@@ -816,13 +816,6 @@ static int aldebaran_emit_clk_levels(struct smu_context *smu,
 					 pstate_table->gfxclk_pstate.curr.min,
 					 pstate_table->gfxclk_pstate.curr.max);
 		return 0;
-	case SMU_OD_MCLK:
-		*offset += sysfs_emit_at(buf, *offset, "%s:\n", "OD_MCLK");
-		*offset += sysfs_emit_at(buf, *offset, "0: %uMhz\n1: %uMhz\n",
-					 pstate_table->uclk_pstate.curr.min,
-					 pstate_table->uclk_pstate.curr.max);
-		return 0;
-
 	case SMU_SCLK:
 		single_dpm_table = &(dpm_context->dpm_tables.gfx_table);
 		break;
-- 
2.49.0

