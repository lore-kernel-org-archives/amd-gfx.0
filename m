Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6620B606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YuuRJbWc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 057B41125BE;
	Wed,  9 Dec 2026 19:11:02 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010066.outbound.protection.outlook.com [52.101.85.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0F8F1125B8
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BgEqHX/gXCkB0QKmERP+JpCCLkjo6SJfbGnGi8cOfSZcJ73i7FzV74YyMQ/dAyrcKMSP1UB8TkTCS+fVmZKiUROLWteyX8klOmjcfcTvfkdTKDsHnAyhYDrei0RaHWgQ2WZ6fius3l+4RtUE9M/BM5eanmGAolZz76ZK2U0pTWQdrayxRsPRfqDJrnfE4UXrCEux9Ra6TgurY30aN31nYcem+Q5EDLeQLM9liUGp/kq+3nm3f8W1rrdBXCh4lOXXN+kzXNW9jfDKwDycQih235HhLBPT9hWc4xLky37Ar0CpCmLDuOiwi2k8ZCpL+WedwYtrG4aSYVSa5bgAtQCXLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/EihvvKjhmv+2UwudxMhqdcrh8BtCZm6XmQPnM9XPCM=;
 b=v+SztsYa4DvQw0Hs0gLtd5cLL9h9OH1Q9ES7Dg8rch4SgtHfYaqsuZaWSYUooJ0qGS1WSQAWddLyENHN3P36qaut8TZpKBkoxz/8c+J2yIqeFXFtipvoAOagSH5xN6aZVwqXqd25vq828okOwUHEVLOyP8itvOFCAGTB/QkafM03bWRWFzSDja8y7HB2Xmt371mhI1JSVVt25e/clZ2Jr4oimU9wmvbO/WetrmUs6JVZqbJVkCvZQ0KXdb3pcOl/G4WJUwrRm/E8UIElbusJwKpqOKgs9olpWxSCw/GN6s8S74eEqItXEaxfHma7uANHpEuy0RPilOuRkdj0SxLEAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/EihvvKjhmv+2UwudxMhqdcrh8BtCZm6XmQPnM9XPCM=;
 b=YuuRJbWcr960Gzws6spSOBMDlVTOHHY6V9BLS63VfX5Q7YAYcegu1wRKxLyeI3/zJ7IfCmxfTTLU8IPM6/c7O9PJQNjHvPyfiKRRscCuZAU+GxbNwN9IJ5/iwjClp+9c0OvsNx05Vu6GEkBZ5t84s3mWky2MJjiG/DU896Knk7Y=
Received: from PH8PR15CA0018.namprd15.prod.outlook.com (2603:10b6:510:2d2::11)
 by SJ1PR12MB6073.namprd12.prod.outlook.com (2603:10b6:a03:488::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:46 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:510:2d2:cafe::4d) by PH8PR15CA0018.outlook.office365.com
 (2603:10b6:510:2d2::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:10:45 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:45 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:36 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:36 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:30 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 41/52] drm/amd/display: Use simple_read_from_buffer() in
 debugfs read handlers
Date: Wed, 9 Dec 2026 14:04:29 -0500
Message-ID: <20261209190716.1867917-42-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|SJ1PR12MB6073:EE_
X-MS-Office365-Filtering-Correlation-Id: 943a2dbf-a759-4aa2-a43f-08df562820ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261021123027099003|261021121427099003|261009223027099003|18002099003|261102123227099003|22082099003|261026140227099003|261022105027099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: s+M3gYk8Z71eAxpBmbzSTCxu81L/DiD3+TLE1qT2+WIp4oXmZz5GTlD2WrFYJG4O5qAjmsiKaiwK+t1xLlowlfXtPMnkHjziexH1HK+9+cK8BHRnE+y8pDM0UIFZc7UY8wc61RrRwA2Zq+wDe5neUQ1dJmBHuKb1Wxgrl0b+0bwOPrpQ18ewi9sVaOnlUAmXohS/hKFTQ9EBHEe558YpjgqsDYDeM+pMCVXOQ+wYsl/OXaHtELzOiFB/PSWTTxNk51BF7ZoHuks4EmuPJB2oN2axg7hmf7ivrs4ofxLLp920AOjr2eLO7BknAkEC2uA1/V51Y36XXf2EhpHJsUXHRvpfDG3grC5a9R7TLaF/W3aUNa85jtSl5aGMjEF2gm6Zz9R8IcGghhuWV+jmtJ8kJXS3OfZ2YyDYOYdxWmyWaFmnRSj6xfo+/v39DBuz9gPw+riGnYu1FUoYdEYL09fY2+Lq6jOVzLRsah+cOanpCIkaFjYdWEefj0dAKRGt7sKVy1M7B4OkVAG+SB0UfKdCNwNgWprjrIjQwsDR11x9zklj1u4oRzpJ+Zh84CHFM3/kH4bv5LFt1x6u5kv0Tm7LsES/ZDylajzgp+5kMWBeIRPjDw0zGku5t5I2JHUP5SVcqWjQc2aR/2PcspVYGb9uz+1SRESvH2NbL1IBiJElJdTpyteZTh8gGP40tw4PSbkjEDyxfaDqWvR4k8nMbVOFjA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(261102123227099003)(22082099003)(261026140227099003)(261022105027099003)(56012099006)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: swVlEKApQI2HzoNbPO26EC78fG6ENAjdJkfstaLk7e7U71h4hzLkBE4SAjyjeYIrbVnZgGY9XtephEVanqo1AjuZTXqtZ61MEhsdFQ77JYsteXqIvna6Kt+8pighES5kuBKlPBh2vO49COC8SEweycoz8bP5CLzIRQ/cwe5PsY33o66NHepV6wvzWhhSfG0P2YLm3IJST1fwMTGipVzKzwrJw/xKfe+u7kGecpH2tqWzXQlvG/9D74x9K2cZMHDkTADRTxmxeIkZi8uBco80Ol0plW55puyMvCN7PjBdQGOtmPxIxQZM47U43OBkaSoySyAmZOxwTZVCLvbCpkmDgkLysHTTOPvZYKOyIZInKaMq5w3uVF6WM8PVqngDAbNxT0YTC5KpcoULUFaYjWRlu1/68yNh2XJ2vSyOwI+KFY0R8cMB4mDnIK4ObpofGv43
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:45.5099 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 943a2dbf-a759-4aa2-a43f-08df562820ad
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6073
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
Several debugfs read handlers copy rd_buf + result one byte at a time,
where result restarts at 0 on every call while *pos advances. A read
that resumes at a nonzero offset returns the start of the buffer again.

[how]
Replace the put_user() loops with simple_read_from_buffer(), which
copies from *pos. The alignment checks and the readable length are
unchanged.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 244 +++---------------
 1 file changed, 39 insertions(+), 205 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index e8611229e412..58eb418bdf32 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -195,8 +195,7 @@ static ssize_t dp_link_settings_read(struct file *f, char __user *buf,
 	char *rd_buf = NULL;
 	char *rd_buf_ptr = NULL;
 	const uint32_t rd_buf_size = 100;
-	uint32_t result = 0;
-	int r;
+	ssize_t ret;
 
 	if (*pos & 3 || size & 3)
 		return -EINVAL;
@@ -231,24 +230,9 @@ static ssize_t dp_link_settings_read(struct file *f, char __user *buf,
 			link->preferred_link_setting.link_rate,
 			link->preferred_link_setting.link_spread);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 static ssize_t dp_link_settings_write(struct file *f, const char __user *buf,
@@ -536,8 +520,7 @@ static ssize_t dp_phy_settings_read(struct file *f, char __user *buf,
 	struct dc_link *link = connector->dc_link;
 	char *rd_buf = NULL;
 	const uint32_t rd_buf_size = 20;
-	uint32_t result = 0;
-	int r;
+	ssize_t ret;
 
 	if (*pos & 3 || size & 3)
 		return -EINVAL;
@@ -551,24 +534,9 @@ static ssize_t dp_phy_settings_read(struct file *f, char __user *buf,
 			link->cur_lane_setting[0].PRE_EMPHASIS,
 			link->cur_lane_setting[0].POST_CURSOR2);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user((*(rd_buf + result)), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 static int dp_lttpr_status_show(struct seq_file *m, void *unused)
@@ -1590,8 +1558,8 @@ static ssize_t dp_dsc_clock_en_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 10;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 10;
+	ssize_t ret;
+	int i, str_len = 10;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -1615,24 +1583,9 @@ static ssize_t dp_dsc_clock_en_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_clock_en);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 /* function: write force DSC on the connector
@@ -1776,8 +1729,8 @@ static ssize_t dp_dsc_slice_width_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -1801,24 +1754,9 @@ static ssize_t dp_dsc_slice_width_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_slice_width);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 /* function: write DSC slice width parameter
@@ -1960,8 +1898,8 @@ static ssize_t dp_dsc_slice_height_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -1985,24 +1923,9 @@ static ssize_t dp_dsc_slice_height_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_slice_height);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 /* function: write DSC slice height parameter
@@ -2140,8 +2063,8 @@ static ssize_t dp_dsc_bits_per_pixel_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -2165,24 +2088,9 @@ static ssize_t dp_dsc_bits_per_pixel_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_bits_per_pixel);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 /* function: write DSC target rate in bits per pixel
@@ -2315,8 +2223,8 @@ static ssize_t dp_dsc_pic_width_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -2340,24 +2248,9 @@ static ssize_t dp_dsc_pic_width_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_pic_width);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 static ssize_t dp_dsc_pic_height_read(struct file *f, char __user *buf,
@@ -2369,8 +2262,8 @@ static ssize_t dp_dsc_pic_height_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -2394,24 +2287,9 @@ static ssize_t dp_dsc_pic_height_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_pic_height);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 /* function: read DSC chunk size parameter on the connector
@@ -2438,8 +2316,8 @@ static ssize_t dp_dsc_chunk_size_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -2463,24 +2341,9 @@ static ssize_t dp_dsc_chunk_size_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_chunk_size);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 /* function: read DSC slice bpg offset on the connector
@@ -2507,8 +2370,8 @@ static ssize_t dp_dsc_slice_bpg_offset_read(struct file *f, char __user *buf,
 	struct dcn_dsc_state dsc_state = {0};
 	const uint32_t rd_buf_size = 100;
 	struct pipe_ctx *pipe_ctx;
-	ssize_t result = 0;
-	int i, r, str_len = 30;
+	ssize_t ret;
+	int i, str_len = 30;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -2532,24 +2395,9 @@ static ssize_t dp_dsc_slice_bpg_offset_read(struct file *f, char __user *buf,
 		"%d\n",
 		dsc_state.dsc_slice_bpg_offset);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			kfree(rd_buf);
-			return r; /* r = -EFAULT */
-		}
-
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
-
+	ret = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 	kfree(rd_buf);
-	return result;
+	return ret;
 }
 
 
@@ -2572,7 +2420,6 @@ static ssize_t dp_max_bpc_read(struct file *f, char __user *buf,
 	char *rd_buf = NULL;
 	char *rd_buf_ptr = NULL;
 	const uint32_t rd_buf_size = 10;
-	int r;
 
 	rd_buf = kcalloc(rd_buf_size, sizeof(char), GFP_KERNEL);
 
@@ -2592,20 +2439,7 @@ static ssize_t dp_max_bpc_read(struct file *f, char __user *buf,
 		"%u\n",
 		state->base.max_requested_bpc);
 
-	while (size) {
-		if (*pos >= rd_buf_size)
-			break;
-
-		r = put_user(*(rd_buf + result), buf);
-		if (r) {
-			result = r; /* r = -EFAULT */
-			goto unlock;
-		}
-		buf += 1;
-		size -= 1;
-		*pos += 1;
-		result += 1;
-	}
+	result = simple_read_from_buffer(buf, size, pos, rd_buf, rd_buf_size);
 unlock:
 	drm_modeset_unlock(&dev->mode_config.connection_mutex);
 	mutex_unlock(&dev->mode_config.mutex);
-- 
2.43.0

