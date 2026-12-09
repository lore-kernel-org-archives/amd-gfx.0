Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72522606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=woOiKB/l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10C5211258B;
	Wed,  9 Dec 2026 19:08:58 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2B6C11258B
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JMltGX/CoNBLgwfuzOUZxU0KIQbfzllBvUhm/Yda4VtxFv95xDbYVb3OhYC01ae1b00VnVG2TxwkWwtLr3i/a+z6+bkKQHlXwoE8ZqA0RVstJfuZLfxzGVNWzElEGD5UNsOT1y4uHBVBirhOrp/xPyMWgJluvP40PD8CjoFQrcCt4eo0d7rGKvxDg9L8p2y5HBlZRzw5zxIp0kG4PJwZGAhhRxBtQ4DmqmnvGQv7Xs5DAnQqgc/N4uI+syI7Bcu4UCCb/a9hUMz4SClaudF+we3rA6b1WqT2a26ZenFLDcYQP1rwOnGPOEMc702cco/79R2wyR88/096F5SyKJhsGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m8o74pMn6sWQsyTxJkgqyMM62jnB7OkD9bGf9E7n/Z0=;
 b=OlQzLmJNCfL9P1Gk0g9TtBw+MU3UFJtzIpelIXQHGHb1dmOO4KU6MnnyLRBr17LiP7I0GH6fB3Qe9GyW3C9rPwEfPKxxZ07FM2YNxzfLoS+wJcmVZ7y9/CKTW9Rpkupr/pSuRZ7/wQRI0HSjKV+TRXRreSX+XsW+Or/RDabgMBCe4WvzgTKYcuv1I8EjxsWPqJeYPVtvEAGEsXxvfIB5kmpFs4zWgKvdXsTJLlQXZJurAF4eQHOxZV1Zncjn8kg3yM2VN+pcEV5j/2/XEIBSfxBhALFwHDseGdmr/m/JWez417ubYSCem7c9aTwQzPTazAv716N0zaRdyEskYoL9Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m8o74pMn6sWQsyTxJkgqyMM62jnB7OkD9bGf9E7n/Z0=;
 b=woOiKB/l00AZY69ZiVfOyTU8WyQyDDGlVxd34AlnjljHiei2BUq9AfVqm6ZP3pX7sbqnr1gGwQTUNY64bvLgaZks4HeVxmKVmnNerqyu19owNkln2v4c2EWH0hZm0c7r0KDc3jjczBIW5kDX/ogar1PAnRxDOjlX8gisZF0EIog=
Received: from PH2PEPF0000385E.namprd17.prod.outlook.com (2603:10b6:518:1::6c)
 by CY8PR12MB7097.namprd12.prod.outlook.com (2603:10b6:930:51::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:08:46 +0000
Received: from SJ1PEPF000026C5.namprd04.prod.outlook.com
 (2a01:111:f403:c902::15) by PH2PEPF0000385E.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:08:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C5.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:46 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:43 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:38 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 11/52] drm/amd/display: Offset the DSC fairness vars by link
 in the MST loops
Date: Wed, 9 Dec 2026 14:03:59 -0500
Message-ID: <20261209190716.1867917-12-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C5:EE_|CY8PR12MB7097:EE_
X-MS-Office365-Filtering-Correlation-Id: d46d47cf-789e-40fb-c921-08df5627d98a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|56012099006|10067099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|6133799003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: vLCgdajm4ezwOLKpiZkkuLY2jZuyJ/ywtV7hS15shd7tsNoEsCfcOc8YHjJQGjCjNvQtkoZ1LJapNvaJMvRxXc11hRatM3lKEqfFPxC/wGgI90lOLpZC3VMJrGGrgAT65VK/uV5+d2YAGQwYfJ/n0KvuL07qQjjH/+XE3aBLZVDJSXbI2ghSi3Jli9P9AfHoq8HKTUyhRx2bkxSvneQuc7PU3xyeAj46vT9kIqaUaHonKPfrXQ2SF55WVI/oaBOAH+W5sKkJZNWrligFYx0jDGUIneHarF/uWeuLkBU2Bppl1N24BP9CUM1U758ivP7KbOuaUOpAsJ5fjl4n0+W0B4Wz9PveXqjf0EOT4gk6IiRUPANYuVkyH6y0nOjnC7W4zX1MbHqoFkxVnUbajp7qoAOlcP40TPJcPRffzovG0LtH3RZg9jWPHhpHWcRddXZrftkDi763YIrK2++YNSx8g3vDFxT4rUDgDL8NdKZ9++HEvaCbnnhQWKfW1Egzl2kNTdTX45OM1pcJbce7Dp51aEFk53nZ0VCtrReXEHCyiKxFDXeFom7rqEGsxeJMJ8VrdjGjaA2d0GlBH0K6jttOOwNWvGjK0GHgceIxeKMiAl8Ii2oMzC8hleckdaurQS1qsZ6oT8ZZ5HpS+vfhNxWQPDmKAGGLwiQN4TlLzQY1zDW4j5ZvtKUQThCHlg66ZCNzTNFfQGr/rUQsuPdaKnX55w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(56012099006)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(6133799003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pVwXG2fGEXMxyowUwC+EdlaF+Da3CFMQUKjWfYy9meYm2vKGoeLJif7hsbcBCtOdwbmVzzEpc1uI/klXJN2rrDLerP1raFDeBRJ8bqkmRG2SrNkp6BuWWU5S/OO7yaS7+3fyPUuYJhfw+tvSfAjG4f1LbxwJqnhR3pP0VWo5Dl/JH2xd7W81+na8i335dIjM1p9lIYSwYrgnF8uhNzUHChD1+rPM02veL36FRXQ9NSx+xemhSeKBmjuTFnhZ8oYSY8AVPxkMlUL6MnGXuiWrGflmTUFUZpxmnjdCI3kUt1ReiesjnpxwgWZ8A1dvLI+nri7cgu7T+gKA3eg5DfPPSpvKpd6F1tRrZC0NXkax0YCcZYBZJifeSlxbKb3qFte5nyIIGtx9D1OrIvrNqyx6+BBpsG2Qcz6cE/vbQePCbmhqWCwPHY+xqkA32/HLJN+t
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:46.2305 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d46d47cf-789e-40fb-c921-08df5627d98a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7097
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
compute_mst_dsc_configs_for_link() shares one vars array across MST
links, with each link's streams starting at index k. increase_dsc_bpp()
and try_disable_dsc() read vars[i + k] but update the picked stream
through vars[next_index], without the offset. For any link after the
first, the loops change the PBN, bpp and DSC state of the first link's
streams, which then get payloads computed for another link.

[how]
Index the picked stream as vars[next_index + k], as the rest of both
functions already does.

Found by CodeQL (CERT-C INT32-C and INT31-C).

Fixes: a550bb165b3f ("drm/amd/display: dsc engine not disabled after unplug dsc mst hub")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index b86d4c36c7ac..75c4f73b7ff3 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1101,44 +1101,47 @@ static int increase_dsc_bpp(struct drm_atomic_commit *state,
 			remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
 
 		if (initial_slack[next_index] > fair_pbn_alloc) {
-			vars[next_index].pbn += fair_pbn_alloc;
+			vars[next_index + k].pbn += fair_pbn_alloc;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = bpp_x16_from_pbn(params[next_index], vars[next_index].pbn);
+				vars[next_index + k].bpp_x16 =
+					bpp_x16_from_pbn(params[next_index],
+							 vars[next_index + k].pbn);
 			} else {
-				vars[next_index].pbn -= fair_pbn_alloc;
+				vars[next_index + k].pbn -= fair_pbn_alloc;
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
 		} else {
-			vars[next_index].pbn += initial_slack[next_index];
+			vars[next_index + k].pbn += initial_slack[next_index];
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = params[next_index].bw_range.max_target_bpp_x16;
+				vars[next_index + k].bpp_x16 =
+					params[next_index].bw_range.max_target_bpp_x16;
 			} else {
-				vars[next_index].pbn -= initial_slack[next_index];
+				vars[next_index + k].pbn -= initial_slack[next_index];
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
@@ -1196,31 +1199,32 @@ static int try_disable_dsc(struct drm_atomic_commit *state,
 			break;
 
 		DRM_DEBUG_DRIVER("MST_DSC index #%d, try no compression\n", next_index);
-		var_pbn = vars[next_index].pbn;
-		vars[next_index].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps, fec_overhead_multiplier_x1000);
+		var_pbn = vars[next_index + k].pbn;
+		vars[next_index + k].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps,
+							    fec_overhead_multiplier_x1000);
 		ret = drm_dp_atomic_find_time_slots(state,
 						    params[next_index].port->mgr,
 						    params[next_index].port,
-						    vars[next_index].pbn);
+						    vars[next_index + k].pbn);
 		if (ret < 0) {
 			DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 						__func__, __LINE__, next_index, ret);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			return ret;
 		}
 
 		ret = drm_dp_mst_atomic_check(state);
 		if (ret == 0) {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, greedily disable dsc\n", next_index);
-			vars[next_index].dsc_enabled = false;
-			vars[next_index].bpp_x16 = 0;
+			vars[next_index + k].dsc_enabled = false;
+			vars[next_index + k].bpp_x16 = 0;
 		} else {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, restore optimized pbn value\n", next_index);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0) {
 				DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 							__func__, __LINE__, next_index, ret);
-- 
2.43.0

