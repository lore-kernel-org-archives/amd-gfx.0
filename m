Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB85606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Fs1x+jNi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0840C1125B5;
	Wed,  9 Dec 2026 19:10:02 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013005.outbound.protection.outlook.com
 [40.93.201.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED4CB1125A1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dXd4polRaGoU+FoFSpNvM4CFpxQN05KWnQikorxDEh5JqgIDJNY5SOR0/ikJNo3WcD5wwFv/XIoZU2zMjsaO/RvBRAu/we2mtG8CGc633gT4kc8x3L8bfFuYCJHnFSzbNvLWboscHqgTXW7AIerTxrhDVbEmIGimF2sGYEPrz2r3XJ1UfUtdQbAUeWGwDFlZ1ZovWCN0J9mPkSgD2hkT4caQ6ijDZvU0NisH04BR9gwbUMVTBulV57RUYD1QO9XDXDaWl/JZ5HaM0U5kTD9qH2/8yov9zWMFQ7MLALAB8A7QJi+bJ0QX5ziEgzevbUzNftzLXtA+uUQ+FyDD288ifA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ikbq1j+/F1wv4+cpRFfTRytQW/0SlxNpKntph07CU7k=;
 b=r94zzthWs+iM8lUal5rBZErtg0D5ifQBq6R68JEcVNNoetD+3QdUgm5oE5h6xaYgqBA3z3EN9U/2JnZOYj+e07yNvzRuTLE75A87ZRbIReD8uT5C33TtfBHTjyZMjXV9vpZJ95gdHenFaIreFB55ZZBhzdwC8jH3CxV3wVm4bMzhwSmb9RirWc7NhkqQ2G+RnHHHk93QAEssw5L9d79OMBC+/kMLsV4x2gMzyX4jXB+K5xN3s0HBsMZdYsRn/wZmwZTAw9dhNaMTMcjVxHhTJyJIwTpuDHXKU/ob2vxS9lFglImNUqZy1M9WnN1OGX6HYbeIcrsQ8iJOnw6QLQsv1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ikbq1j+/F1wv4+cpRFfTRytQW/0SlxNpKntph07CU7k=;
 b=Fs1x+jNifCOeG7F1Ev0aauz7WTbj212x2KC2FTILsZ00BxVqzEK8cM+e+o17gMksVd//siMieHfcKHxVXs9v4mLhCec8LWuFqZB3rO++n7OerMSi6+j4+nq+niLN7KKGwWk4ZKzESJlji2Xe2Dyi24PgsLsg8WrnO5uaKq3/1EU=
Received: from BYAPR05CA0064.namprd05.prod.outlook.com (2603:10b6:a03:c0::47)
 by BL1PR12MB5875.namprd12.prod.outlook.com (2603:10b6:208:397::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:51 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::47) by BYAPR05CA0064.outlook.office365.com
 (2603:10b6:a03:c0::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:09:51 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:50 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:44 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:38 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 32/52] drm/amd/display: Take the bandwidth as u32 in
 kbps_to_peak_pbn
Date: Wed, 9 Dec 2026 14:04:20 -0500
Message-ID: <20261209190716.1867917-33-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|BL1PR12MB5875:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e03945f-28a1-4f32-b572-08df56280025
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: HimO3IpImaBaXLfeWWWGMFWENpSzSuJNsQmcvleu9NoHjqunApmLsvgnp+yqYef/vkuRl0vt9oSJM9XqDl7xwc4aXqoQZlRbYNrwzhVKNyRSOQlqtaoS3Pzwe0Cw7WsACBBViX14BL1VW2neP+s6KuP2dHjFj6kxs0I4504E9Uj8smRouTDde054DYECfMlm4mC8Gv5gdlsD2wdnhcEr7aEpyRc3SXdI9e5ALZshP+ke3CW/LfG71iWQ3vkNnLYDnAUTiWg9KszWE7OtU+uIGKa3b7LpqH1KlNqDPyjqtUkpOCcicF5j/d+01MPVy2QR+t6nHx2WjjnHDTFOmJCTGCoDTMoHyMH222hknV92idpS5pZ9/+KfoPPo0oncC5zOdNe72rgyhA55nZtOxpay0XIPOQoBMY0dJPXjsJ7B9pffbYkWGc27n1JLvvQGYLx1rfL6SL/AP8s2zVN/oxfwepQaSYuwGjc/1AqMvo7cf2Q+3gyHqg/5Y/jfhCT8pYQnuCJLqTG3JNLEvGAjSU7Fp/0EUAEQtUxjYOQX6deL73krDvOM/yPDZ0h2nDt+/Z6JJweMS7NaYZfSBfFX6chX1AQul2cFkJEHDoDkHVf50Gh0iQm0JwfyHcJZfD3vtAihTD9DKCH/mXceGppJzSRjy9mDzyi0lPImx8yOVseOyioeNl7m6jxvC5w+WPBc+a6wlcmW03pa54tCIzr8IB3TOA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gV/2HU8xsI3axTt06OBIeGq8/8UCnJhfE0hwsgz/A7jW6gUYOtovfcQyPUQUgtAuz6fTteY3IaMY17DbjjDkMEkfPWk6myruyKIkS6CDp/Hdns1CxeaZzza1z9HKJRqoR7+ZRrvKPwTCSkR5DrUCbZNYFRNudzJGlI5b9v0v/aOX4DrrOpg9TAUGOIg22O0wIRfwF5qJGBpRvZThuef+esNUIEsztWYokbutmuotbip1ULkrZoURIVtIVorp0JDFyyB6zP6g/A/VSoADojc88B9LOq8ngIh70ujXJvizeQyWeYxLK8Ws2M5U4NtsWR2RQAvamFzd1LGCmtYRLTVskkt1jt12VyggoKwRHMS2jYJ2ME+B4R/ZUQSU2BgZY4iq6oIzv1TVPsTulMAH21qOZfXVlNNaO6MPct3ZYtXLjfOzpaHT0uu26wD+Z8A4xeHy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:50.9946 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e03945f-28a1-4f32-b572-08df56280025
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5875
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
kbps_to_peak_pbn() takes an int, but every caller passes a uint32_t
field of dc_dsc_bw_range. A value above INT_MAX would turn negative and
sign-extend into a huge u64 before the multiplications.

[how]
Take uint32_t, and multiply in one expression. The product is then
bounded by the types (U32_MAX * 1006 * U16_MAX < 2^64), and the result
is unchanged for every value up to INT_MAX.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 75dde02dcc06..84d913b29211 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -954,12 +954,10 @@ static uint16_t get_fec_overhead_multiplier(struct dc_link *dc_link)
 	return fec_overhead_multiplier_x1000;
 }
 
-static int kbps_to_peak_pbn(int kbps, uint16_t fec_overhead_multiplier_x1000)
+static int kbps_to_peak_pbn(uint32_t kbps, uint16_t fec_overhead_multiplier_x1000)
 {
-	u64 peak_kbps = kbps;
+	u64 peak_kbps = (u64)kbps * 1006 * fec_overhead_multiplier_x1000;
 
-	peak_kbps *= 1006;
-	peak_kbps *= fec_overhead_multiplier_x1000;
 	peak_kbps = div_u64(peak_kbps, 1000 * 1000);
 	return (int) DIV64_U64_ROUND_UP(peak_kbps * 64, (54 * 8 * 1000));
 }
-- 
2.43.0

