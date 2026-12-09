Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B7A606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OAU1j8C/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ACA51125C7;
	Wed,  9 Dec 2026 19:11:13 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010024.outbound.protection.outlook.com [52.101.201.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C44D1125C6
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eg25TZjcuKzeCINRGDze0EdHKIwqPs1YM2Wh2aDtU4CMbTPU1VV6S/BU8BvFu4mNhHYFl1wWdzqwaWoY+TYNbe6R6h018HgIgveJJEoYvd4YtTrB547sHr9ndPlyhsY2AMS0KoJXsStwn3kcwHUXXRNHjSqPDILrSGo//Wah7iIRWvBIQHboXPUnlDWf4YBuHjn9XEXGCCmCSV39lwb83I1nFpSDIDNxfghPEx+4aDx+H75Rrldijbd5OM05qPW9/wOnAMAf1Gh3mGezSYz0QRNd3Zq5MxENZdb5VUbIKsGTZDXM6ghFOUONlTLXcLov1OIDrEbjR5ZXZazhy/nWQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h/nFXfXlQ1N4aA2+HLxcyaaaIUVD2ePCq5VMiFdDAs8=;
 b=I/4PGREHCSLrq4QN9bIetdCAoTQSWtySmpg8+btGxdvCScNnliWvfpC3Z7WwUp+kXHLiDhr8/iriVAzu/ZRu0mhkjjVjdVI8wRJY7vXEef1Qtrn4B0iq/G1rhIWgatCRmGhLrvckOFm73NyPzJV96LUO69bwJjwCOx8YMdShToEzuMaUjvU2rTLVjZ0TxAXp9RQvoZcedIQKA3erVO7mp/CoBw3xgkR/QhVjv7FxQAI0lVLTIFog+uFj1pyEw/usHLnMFVR3V/BSaNd5T3q22K6RmLrEv6UWqVtraxn7TtYNATGCgojv+fXn4nxYXjUGRwabr6msr9d92jSPetA1Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h/nFXfXlQ1N4aA2+HLxcyaaaIUVD2ePCq5VMiFdDAs8=;
 b=OAU1j8C/yzE0BiU8GX9SMDaSZ0Y+B/XllZxni+I2dPu0AbGiY9HgqLdwKMjCrmPXhHERgl+oXsxMKaojAw4WYYzC9O8pcBjnOWbhn1dAacxqQiJfYkYUWh8opNGVUbQveq1ygZtLa2/DXQmqmXCSS/U+dn0+Pv1dkyTZmlYeLo4=
Received: from BYAPR05CA0049.namprd05.prod.outlook.com (2603:10b6:a03:c0::26)
 by PH7PR12MB7966.namprd12.prod.outlook.com (2603:10b6:510:274::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:11:04 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::58) by BYAPR05CA0049.outlook.office365.com
 (2603:10b6:a03:c0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:11:04 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:03 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:54 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:53 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Alvin Lee <alvin.lee2@amd.com>
Subject: [PATCH 45/52] drm/amd/display: Force disable DCN6 DPP cursor on plane
 reset
Date: Wed, 9 Dec 2026 14:04:33 -0500
Message-ID: <20261209190716.1867917-46-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|PH7PR12MB7966:EE_
X-MS-Office365-Filtering-Correlation-Id: 239186a8-11f3-414c-a25f-08df56282b9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 8ORMSqEXQB+J1SlqQ2VL4G4jghs4KDUYH5Z+zED05BHQRUE2ffY208h5ZgSobYu2oHSk+kiq05GHT4X2cObTV10WFgf9hebyTe3sURXiyrYJuYScANGqmGyY+l4xf47D7av1QJgJcBHoah9nQI+IQGwJ6MtLEIKHAzHQTo8re1smteyISG5snndlWWrvEXl4wJd/oNX9PYm7Fm36mSRY0WnlhHuqiKTuu1QbPRwK6hAGGXrt9VylbBlgGH7COXXPd0Cx2g3iKZAjcSHdO80mdl3gWo5CIv2qVE1pZv3ufYu4JFbHK+IIWAT7ObIwzYHEV8YOoEzsOWzBtqAUzVDq/B+5s6s1xwpb7ZQz31z0BckHX62oj/Od5nxL5EpMW4pxGGcl8AL4PgLLrvlY2n1yxLB0J3tML3e1fctc+U8g9em0WmAUBSbaVkQ8RSd6Ct3tRWisH3pQP4RsAZx8vp+wgQzfwFnO3hlHIB36ahAo3wsniG4Uhlq8aaq3+Z/dVpsSja24PKu0QF23TqFbx8o1p8FwQipw2M4Ht4ymIvLsbZS9oilsUyO+sboZxPmoD/HPTFcM4k/xlhnAM7qkpJHT2c1AkmGMiUXg1bsZr0KwZoV2qNQ9DYC28QdHdvFNJbJQIHx5U/xqW+kRiTAr0kMiwJCOFZhD2Zvqgo0uPS69gim9uRCjqGsUKwDnb88/piRPBXIBvRXyGpTwFiJ51gvMqA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UTJBSgIRywoSl+wAqNoyhYxFLTSLeV2cPe3dfUXJot2Bw/lk6YBIM3AEQkRjEX2jlBpZTklEZSP1T79/9DpbXcsukj3Ms6P+xD51V6dDpjJDY30LjsoyBl+nUPWIab51/Sy7YXP2OFnKWe00K6KbDzQaczqa4+l/V4vlUSEgYuEyPWqMrRmQmTiGfSVM4bNGc7PQd9SZJt+h0lNUxYOotz5/yvG4oUIQQs/4zOEj9kEH0w/FVTd0v99XBieNoe2bJiQxEIVKL/nAbl2CpaI+28GaJWoqHKjBvuEdk740bDTEHRyJCF1Yfua76k2heGKb1E+Yv1SKHEhIdU3T4MdNinM9KKIWte6bfgZLr+WVxIHg8HQFdZ0c1KwosfgyxJES4JPSkD3h7zsCVxMoMBbCWTldddjAuyKzIidQxVz+00dDbU9mBBz7oY9iyC7HWPCT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:03.8902 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 239186a8-11f3-414c-a25f-08df56282b9e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7966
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

From: Ivan Lipski <ivan.lipski@amd.com>

[Why]
On DCN6 CUR0_ENABLE survives while dpp_reset() zeroes the cursor cache.
The next cursor disable then sees no change and is skipped, leaving the
cursor on.

[How]
Clear CUR0_ENABLE in dcn6_dpp_reset() so HW matches the cache.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c b/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c
index 210e6658ac61..c867cc29ded8 100644
--- a/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c
+++ b/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c
@@ -331,6 +331,9 @@ void dcn6_dpp_reset(struct dpp *dpp_base)
 		}
 	}
 
+	/* DPP is not powergated, so force disable cursor */
+	REG_UPDATE(CURSOR0_CONTROL, CUR0_ENABLE, 0);
+
 	dpp_reset(dpp_base);
 }
 
-- 
2.43.0

