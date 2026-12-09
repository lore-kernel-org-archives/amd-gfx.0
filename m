Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFE7606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NIOMuOmd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A46BB1125B6;
	Wed,  9 Dec 2026 19:10:10 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012009.outbound.protection.outlook.com
 [40.93.195.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 612DE1125A2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rAx/JPGp6+bZcFaJswPYq0Q1gO26yIMLzwRvHzTDaVWKUe2GgIMXBl7XQwIPGSMQlFWZl150x/ZQ4y+HzyGAcj7JAMp2LeTY6SXaQ4Ld/ywSmC2XV1DwfJN/M4oKOkpZwiCjn45kdO78EuB36NnyyPpNUvxUR7JSRwxfUa21S1DokJJFZkJqEjSIiRJflVXj62WvGjQ4CguQzk8Ki7y0W9jKUe4Zaoe7o2z9dj8n93Atdewp6a8KYemzNqa7W7pN1IPj570sz/lq9Znq0IlGbb95HcxRC0X0anGUolTuhottxZPeQ0I5UdXE5aKuinRONzwgDZ7ycuFRLi7m8XjLhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nA4Vz2SUNaAJsqnHI/iiTnkiEVcE90d8nIRKurDlaHY=;
 b=RWbdIUX5AYujMF6Za+DhjofU1XOJcYELN7oLPWkw4LLEjNNpFkoUmxIgCvJpSjr1to5limmSvo6LlWgjRgQuJK7uCzuEaqGovPdjyQYmMzE85zJ2/ANJRLqUyX5DNFMk6T2WUKNKl2kHXM5BcqWM6uZJZypa3hifV0qsfdYT2pEFQ4LCaDk9KBgZOhoI604k7k60lnarDvi8BpeZtqLp9P59B0fsbWMTGt3tqIjiPx7e7g2irHO3Aoil7tQ4uVDAjFcs1pcscQdT7PdY1LQ6vRdDhBTQM5FSOYCFxPYib/e/2wAfdx0vPv8zxY403VuFBPLmO0XF3heqqkcs15MqIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nA4Vz2SUNaAJsqnHI/iiTnkiEVcE90d8nIRKurDlaHY=;
 b=NIOMuOmd05lHpY4VAnLeK75mHX7RXyBDQSeP4K1zWEDW6xhNGHZFgE2Yg+V+qv8GGe4/2jO7I7UX3uvFlFcRn9IpPg1YhyCgwwWe7XsJS241eFK9chrYve7VLL31CfPureXN3nnlDCc6peEkxu+M7P+9AWYsM6JBzed9NkonPTc=
Received: from BYAPR05CA0046.namprd05.prod.outlook.com (2603:10b6:a03:c0::41)
 by SA1PR12MB6727.namprd12.prod.outlook.com (2603:10b6:806:256::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:57 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::3b) by BYAPR05CA0046.outlook.office365.com
 (2603:10b6:a03:c0::41) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:56 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:56 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:50 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:44 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 33/52] drm/amd/display: Divide by the full divisor in
 add_fs_modes
Date: Wed, 9 Dec 2026 14:04:21 -0500
Message-ID: <20261209190716.1867917-34-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|SA1PR12MB6727:EE_
X-MS-Office365-Filtering-Correlation-Id: a2599e4a-c0fd-49f0-9043-08df56280379
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261009223027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: +BS14Qt7FQebV4Jv5Z35spGxb/MuhCyrpEvm446KcoVJx+OUcD+mWkAnBtvsTkHMBjYk1Up+Yzhr3PKWkfRL0fBNokKKPkm0XF4P4pdsg63WMcWC5Gx9Tiqt+Hnfc6Jm8ZOf5Av/pbPlY7WSxuST6SYUxBbguuOgsPYxvbdkqUfoZOXEkgm5YxnkTL+ylCXAZVun5/IC1/r40ZRgklwXIGTIcs87WbJZOPfaaalWngq+IIi67GA5Uwp59b0hRvDIo5XcoU0Kep/Iqa5egXYwzFHSHaPHhyCeexovnZ0Ll2IRVwJIipOkTXBxVdOHaCYbN0012UPt2Dg/kmVCMomxRMukMRr1XLeQrxhXME1Hz6o/NXYea/id8BkoQCDGT+bHF65WzFRZNYuKy/DU4XdKBGAPSkA37Ub0rP8Qcb4b6YQt/jMgb2CF59fZTRQfIuyJ58SPntfLULA8wStA5Viyi6HKqp5fp7NHmAeyIWzl2B9HViObEhMuDUXltAIpM5ABrjPXujGGLw2p8WbJeqrqWeEpAAcP/uHggKUMeccY7GKRtNcGKJyuN+ibuEdci+spsIRnanw5C/Eol1FIEhrF0f8eczdcp6BrZF6Q5YH0S0r3LYERFXEF8qHEPWE2fjUATq9lR7nnlU41q+FJbyvIgdcwyuwxIF6a9AYO51uPYbKXXfcHlGpCTaQ9JbsJ7grDXT3bPx/aOjHBSImVCpPDVw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WANWoKQXLh02+g9Fj5PfFxEo/GqTe/YN4qok8UjSyf+javz/nuCQIk8WQFebdww7845FEN+L1+QOWzTmJvHR7hiQ/57tt4KQ6/UWJcGjkDYWmSV+XXTRopdFs4lBTPiYv0MYdYDNWwW0nTKJIi7BXAJsxms6EOfl91KySztDf/XRYVWN2PiNv5lHqVLNrml5B8GMtll9v4IQS+Sj6PxAzQHJHIpNfW7E9taka1GGI5kyEJjB/tangKZtpJMVvV4s7b6pvMU744/He/Mk0wR/pXCeWXG2Ob6Hf1da6DHc1pn1TNTX/eGbQQlL0gdI0jDmH56OPB1dCM0usQmx0NFYBYNmjxAeKGLM6x0YChu4MXEg94jbKE4yRICdELp/cUtUg/71Umk9BR0tqPVIHELh0ox3ZjFrYZ/3HfPtHrpUw8crOIL7hYGWdu6AWDirs9xQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:56.5453 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2599e4a-c0fd-49f0-9043-08df56280379
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6727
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
div_u64() takes a u32 divisor, but den = common_rates[i] * htotal
exceeds U32_MAX once htotal is above 35791 at 120 Hz. The truncated
divisor inflates target_vtotal.

[how]
Use div64_u64(). The result is unchanged whenever den fits in 32 bits.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 203e98af8990..d69b12829ff5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3135,7 +3135,7 @@ STATIC_IFN_KUNIT uint add_fs_modes(struct amdgpu_dm_connector *aconnector)
 
 		num = (unsigned long long)m->clock * 1000 * 1000;
 		den = common_rates[i] * (unsigned long long)m->htotal;
-		target_vtotal = div_u64(num, den);
+		target_vtotal = div64_u64(num, den);
 		if (target_vtotal > U16_MAX)
 			continue;
 		target_vtotal_diff = (int)target_vtotal - m->vtotal;
-- 
2.43.0

