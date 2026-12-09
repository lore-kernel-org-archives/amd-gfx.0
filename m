Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A719D606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S/qW2OFg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CBE01125C0;
	Wed,  9 Dec 2026 19:11:05 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012005.outbound.protection.outlook.com [40.107.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A41BA1125C0
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yyc7HdcKP/zdHjTPAHrxin355QwUlfwi9KWn/ynDIPWZDgD/pmAtHdDCmNG5eEE00u9/2SbzbR7buFPRBcdxLnC30K5tXRrf7s/mSV8XHfQ3jQ3vPkV4x4CkVDAOAcM+zby7oDzbsAVuxCJTg+XX0M5M4j9WPWkTxq7MovT/rRrM2GnB9i/PTR+fB7GbLw+NJiD+1m33PM58vvHbrtx+/+6cWHcWHNnY3cYo+YtN+Z/Cy2YPRd63ZOfpCWRKfgXiZ5dr0GwgxCqOAyAlsGiP9ivEoCacF2A5lPm8rTPSTwB5sa2xJVmY+lPHhiq4qTm+8fzEozqAiRNOsZ7QUlVEXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/z/E9xaLnPcHo+yZDjeat786zxBCjT0v3P/RK6QJ8/I=;
 b=NvyosFS/Ta9HoTxgnx6CiPpUch1toNLgADc0Acdbm/waYVdb8yrb9rO8k7BRMhyKEz+YZKXJb33IqXLqt1R91fwH6dyTtJ1C2Godr8eQHVLy1Y78ByVChaGvTIOWYsY6GM5RLSmYetCfoPtc7OMMiAETceNlHlblXPz5RsBadTNpPPGo0Hc7rXkOkGhX+cactCLtdcbdsGNXPB5wg2KWlZkif9pdQIj0EiBPeBaydl+9NkAS+YngBWhszKzt0MrIo7PTkueHEbduhzK9/qYZgmnZV08h5GBuOPYKC9Bp0dwgLpsWBFD9ZsUjMIv+sZE+1x8l71w5498dbST3TVWqtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/z/E9xaLnPcHo+yZDjeat786zxBCjT0v3P/RK6QJ8/I=;
 b=S/qW2OFgtg44uPjVurghVshFgOajwnX1jPNumq7FiExE00d9JQSvzmikAtNNVIlbOtObT3+qOZiuupE2ZnEfaBzwad81o2imCMRXX5XRsE+gC2C7ms8dFhRDh609RZApkPif0ippR0ID5MRoQtPLukm4ENjR2RmMfolCmk+6fco=
Received: from BY3PR10CA0007.namprd10.prod.outlook.com (2603:10b6:a03:255::12)
 by SJ0PR12MB7005.namprd12.prod.outlook.com (2603:10b6:a03:486::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:54 +0000
Received: from SJ5PEPF000001EB.namprd05.prod.outlook.com
 (2603:10b6:a03:255:cafe::3) by BY3PR10CA0007.outlook.office365.com
 (2603:10b6:a03:255::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 19:10:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EB.mail.protection.outlook.com (10.167.242.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:52 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:47 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:42 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 43/52] drm/amd/display: Compute the max refresh in uHz in 64
 bits
Date: Wed, 9 Dec 2026 14:04:31 -0500
Message-ID: <20261209190716.1867917-44-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EB:EE_|SJ0PR12MB7005:EE_
X-MS-Office365-Filtering-Correlation-Id: 2130f041-0d98-4aa2-f334-08df5628249a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: KthIeIHPeCi90svj2FV9ptztrs76xjjcI7gCeUiD3gaeUoP6JciVga58LgRr7ux8+DniNgwmTMvjFxXUKfn/i3ku9X/GFAjOiRYZ44HnbM6HNdMNZwMuhUlRn+VsraWljBsoSv7sL8zKAwy3hOmka2TL3Cz8QBl9X+OmkccvohIkhflenhM8fmsRIOVWfYY9kApkuHS5I6jDDrbby3sa7YIbOHm0n820t0YHYH7MCjJIC4MW0CBgxFivwCItJH7tEfNgUGuVAisll/IUwfXKTvxx3CvqFUwyC65tqZ4k+pxttyakVnmGP/Q1lhB/4WJ3XMZOnUGKExnXkBPSVTlOq+oshLJp8Hvi4HiBgk1DLAtmz49XpjkTByyntBMIT3KWYAvgdve0jmMJ6eGsW/xZhuL1Hy4oKrhqBMZCPx+Jlf+d5ffoPwoIuQ35wX20BcF4p3L/bqEZbzd/Xw0170TUht5r3O574t3P0f2y/vIBovU6TUKYmUMfNPDNsK8GYEXGq3I7kTiTCXgkT78a57bNkCYg4ogJMf0zVGWAGa2oMJIUaljtEQ4JhkqGrXpR7bKJuXRe5H5C5gZAHi301X5BhADb1bm7g+Y9+oH4WVrTRQRDMHztlxBV+VzvrT4SwhgOny0AqCnCd5n8p21H/7nrbb6psy8jZHLbFn+YzXv37uXvVkkkc5Sq9wTMysF8l+YrdASvemqPugBdzsinVwRQ+w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8XShYA+FXtD/i6mTGyuiaT0vGNnKbMxwR7f9Xf6+YUHv3rYlfncXRXIuQ+tfC1zekES9h87jr/b+TI/rPyFX2+cNPmd8osZViZZYsbo9apY8DhYTB65uFjoSIXA2LyxIiVrmrK/2gzTOUOsqxVzfR2br7OLBt465oljC+L+ClNyo7Ka4yUyzytC81Y6Lo0kt0fKisyQJLk6SD+vfC4l/HCB51cRDjm4MbNaRYwLbD/NqU2nbvLh0zWyaIeIRB1AaZ9/0VtPXWR88iXxnmro1pfk/bUw3BdJA2sb/sF+xXJpkFCZG9wo9ujb/vOvaNG7+/y/qGGT+vNDOwvWAfEzAFP/9B10pD3pmSXfR413CFUpe4XGYhSO58NnH52TJkTK9uFCEaDVIHsRrVgEFW69vkkjiiksumf7BP1RukdP+bw2XO0t6q8mSp31hdqMBTbeR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:52.1809 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2130f041-0d98-4aa2-f334-08df5628249a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7005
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
amdgpu_dm_get_freesync_config_for_crtc() computes max_vfreq * 1000000
in int, which overflows for a max refresh above 2147 Hz. An EDID can
report that, since the AMD VSDB max frame rate field is 12 bits.

[how]
Multiply in u64 and saturate to U32_MAX.

Found by CodeQL (CERT-C INT31-C, INT32-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
index e55c0b08c4b8..4a99ade8b2e7 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
@@ -181,11 +181,14 @@ void amdgpu_dm_get_freesync_config_for_crtc(
 	new_crtc_state->stream->allow_freesync = new_crtc_state->vrr_supported;
 
 	if (new_crtc_state->vrr_supported) {
+		u64 max_uhz;
+
 		new_crtc_state->stream->ignore_msa_timing_param = true;
 		fs_vid_mode = new_crtc_state->freesync_config.state == VRR_STATE_ACTIVE_FIXED;
 
 		config.min_refresh_in_uhz = aconnector->min_vfreq * 1000000;
-		config.max_refresh_in_uhz = aconnector->max_vfreq * 1000000;
+		max_uhz = (u64)aconnector->max_vfreq * 1000000;
+		config.max_refresh_in_uhz = max_uhz > U32_MAX ? U32_MAX : max_uhz;
 		config.vsif_supported = true;
 		config.btr = true;
 
-- 
2.43.0

