Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D79606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aOrHhdn/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F2AC10FBF0;
	Tue,  1 Dec 2026 19:03:22 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012071.outbound.protection.outlook.com [52.101.48.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FB5710E9DC
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nTdJWhige7MpXjT7ruI++zdzjr2lFfPLh7H07iKiac6vFAPOkKurgyv5RuuWS8qq86vBiQAb+KUDjxlH+lmyhhdYTmTlXC+yujq5SDTsraLkGzZN1u2fZ1iotJciKcFzI1algBiUFoyv3hc3k/AL62ZMeZS5KhZeJpV+4i1sECf1+y62O+YaulOUr50UOqN9h0L7HJqfD9lVcKGlkiTdtnDaU/1ldqts+uCQGtPfSa7BKtb7hopHu7631zBrG0JH8BBepQUg6/VujUFAVUTd5p54tkF+m9Qw0RHWuD4Nf7IKJ83nuZnZF7vjW+zc3AMz1UIISg3lxOJ0sOy5W19rpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SRCHxDyXkozad6PqNnPFW5+xotDO2VHNjRZZJnPhMOI=;
 b=vEj6+RoPUYdF+BJhEmq+CWKFxm02QbRF5wc2GZC0TMcNHR7o9WgsgzrnjQxM3utSbrlYieTXlg3gXosyLKdLXMIvov5B6ngJ6FGMKC/CwU0SbhTsK+z+Dgqo0u3wEZ5409M33K8yTafMncea3YHAnGu+enLSiuhgWwjDo14uET4DYmUTPxtaHuznjC1uA06mUtUbm7KpxAHTzt57wnO0iZxuC1XslmLXapcRk6Ri7cnnPM4OYQZxisDOlR1g9ue3GTT8b4ue96lXG0zhVPDDJS62qtr2UW5flpoWqc/WxBLGLx5aTZSopwB2u+rdrhU/MGqjfyNc1t5ahlcydbLl1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SRCHxDyXkozad6PqNnPFW5+xotDO2VHNjRZZJnPhMOI=;
 b=aOrHhdn/T9gTUGcIYwkxfI1fiu3MXcWrI9OKiNxjeuzkiTpoIBxnB1FBDurxtnm71YU0EQk4evYqRrQ70WDkjEB5ySfBlie5yXNg7plBl2x8di2qpzF7Hj2QeDSWA2BM+zEIMPxLX+2YYlRbQnGD9A5gmQkUaTtMY5kSeGTSX7w=
Received: from DS7P220CA0082.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::16) by
 DSAPR12MB024644.namprd12.prod.outlook.com (2603:10b6:8:51b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:03:14 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::89) by DS7P220CA0082.outlook.office365.com
 (2603:10b6:8:259::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B2.mail.protection.outlook.com (10.167.23.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 19:03:13 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:10 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Piotr Maziarz <piotr.maziarz@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 02/30] drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS
 operations
Date: Tue, 1 Dec 2026 13:57:38 -0500
Message-ID: <20261201190245.360906-3-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190245.360906-1-george.zhang@amd.com>
References: <20261201190245.360906-1-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|DSAPR12MB024644:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c81a86c-501e-4e89-f1b3-08df4fddbfe9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: yv1ArUATlgl2vvF6UIGL2UpUgiSDYWYBRvlCPIjYnMoJEB8lCCqEdkDvUDk3bnR3hg81g2NiXCFFm2/yFSG69s1jHMlG6plxAkfrQ/j56AKcrFQ0rmket2DeZ/Me6jPl/VreXXz2Z20TEBP4BO2Pl5XayaKKBhx8BPa50IbDVyTbvjrhF9MoQcdQC1mATHMEBKkjpgR/kLk//mTlfxAKsyHgrXbRqqCu38sVVRyn7Fn2oUvJmxWowJ/CJGh3TMIc/ISUZcrKOvWIzmKCcHQR/yJsfWn5vDeAoljMwmbYpsx+BTqvMGE/Wq54+zVvJGImExLRgsEpzXksR/S5gfrErjvYM+jUwOz0NgLKE8w2olRAVlZWb1tUO+7dmf3hf5a4joiFg31+Vzz8YB0GZtJC3eCeRCbWuGWZMhILzds8xG846VakOW0IigIt6zwnHHE7qSLXZ7+sOI7O8gB/gLQs072uRzTD+iPURamZi0tpHXU/1jsVr/J7S/iaOwFqMC1vCnz5HF5VSgvPjV4ZrDb5rUBnvdyIOBBXlQBPtyWzo9oJS21hFOaA+06K2+/8Dk0nAg8Nut4idu71gzxJpMlozTUYaH1gwQWg0pMHNOXLxxL6i+qaDC/5Wl3pYvQs5Dk6RWHS4qKwy957czPJEpf/g9PtS5oQs5y7ZepzhTykDXsn7SNpv3vQ7+b6vM2V+TpNqHgbaCh9YnQ0CsCaFSP70A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1RI3zZO2QbGa9trOQ4Uqprq5Z6D6/wHuEgp4C2RNhHzmTJ125KEnpKAFGH89o3rz6jv6IeJyRcnON1n2Xm8FUARR91sQA+ccH4Mx5uELx2n8SrOeTZM1CVuGpJjrWBijKK2mTI5Q91uw8gOHrfVLPhCONWgYbTd3/ZWkKel3s+EZRyxvMeYkYngLJUZymsIH3pPpxyMfWBaAFJ+i3RCyr4UGCRc/KGg6SR3Zj5Ppb5fDBFmcYneB2VvX847mcNHYIzkXocj1DDHQaykpzD/3XzjFj0VyVSqqQ4+bHMt/f6ulaVAbm9DkjYiztQCudVMlASXYayA94Fby0skr1cpXtaFgWelbw3BFNu344+XGuQ0Ps/YnMSFHV8vqUNOhfXHLG9yAbeG5Pt23ncuc1qC+ySyD7o/8EvR3jOd49Xfh85kucx/vX1zjqIoUEQNK9t1i
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:13.5299 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c81a86c-501e-4e89-f1b3-08df4fddbfe9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR12MB024644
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

From: Piotr Maziarz <piotr.maziarz@amd.com>

[WHY]
HWSS_CURSOR_LOCK carried dc and pipe_ctx, and its executor called
dc->hwss.cursor_lock(), which decided at run time between the VUPDATE
keepout delay, the DMUB inbox1 lock and the MPC cursor lock, against
the BLS contract.

[HOW]
Add hwss.build_cursor_lock_sequence, implemented by
dcn10_build_cursor_lock_sequence() and bound wherever dcn10_cursor_lock
is. It captures the VUPDATE window, stream timing and lock targets when
the sequence is built. hwss_add_cursor_lock() turns that into
TG_DELAY_CURSOR_UNTIL_VUPDATE (lock only), then DMUB_HW_LOCK_MGR_CMD or
MPC_CURSOR_LOCK. Without the builder (DCE), it emits the pipe control
lock that DCE binds as cursor_lock. dcn10_cursor_lock() runs the same
executors, and the fast sequence uses hwss_add_cursor_lock() instead of
hand-built steps. HWSS_CURSOR_LOCK is removed.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Piotr Maziarz <piotr.maziarz@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 180 +++++++++++++-----
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   | 118 ++++--------
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |   2 +
 .../amd/display/dc/hwss/dcn10/dcn10_init.c    |   1 +
 .../amd/display/dc/hwss/dcn20/dcn20_init.c    |   1 +
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |   1 +
 .../amd/display/dc/hwss/dcn21/dcn21_init.c    |   1 +
 .../amd/display/dc/hwss/dcn30/dcn30_init.c    |   1 +
 .../amd/display/dc/hwss/dcn301/dcn301_init.c  |   1 +
 .../amd/display/dc/hwss/dcn31/dcn31_init.c    |   1 +
 .../amd/display/dc/hwss/dcn314/dcn314_init.c  |   1 +
 .../amd/display/dc/hwss/dcn32/dcn32_init.c    |   1 +
 .../amd/display/dc/hwss/dcn35/dcn35_init.c    |   1 +
 .../amd/display/dc/hwss/dcn351/dcn351_init.c  |   1 +
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |   1 +
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   1 +
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |   1 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  56 +++++-
 18 files changed, 236 insertions(+), 134 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 0cd17e0a4b9f..583dcd8c8e2f 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1387,20 +1387,10 @@ void hwss_build_fast_sequence(struct dc *dc,
 				if (enable_cursor_offload && dc->hwss.begin_cursor_offload_update) {
 					hwss_add_begin_cursor_offload_update(&seq_state, dc, current_pipe);
 				} else {
-					block_sequence[*num_steps].params.cursor_lock_params.dc = dc;
-					block_sequence[*num_steps].params.cursor_lock_params.pipe_ctx = current_pipe;
-					block_sequence[*num_steps].params.cursor_lock_params.lock = true;
-					block_sequence[*num_steps].func = HWSS_CURSOR_LOCK;
-					(*num_steps)++;
-
-					if (current_pipe->next_odm_pipe) {
-						block_sequence[*num_steps].params.cursor_lock_params.dc = dc;
-						block_sequence[*num_steps].params.cursor_lock_params.pipe_ctx =
-							current_pipe->next_odm_pipe;
-						block_sequence[*num_steps].params.cursor_lock_params.lock = true;
-						block_sequence[*num_steps].func = HWSS_CURSOR_LOCK;
-						(*num_steps)++;
-					}
+					hwss_add_cursor_lock(&seq_state, dc, current_pipe, true);
+					if (current_pipe->next_odm_pipe)
+						hwss_add_cursor_lock(&seq_state, dc,
+								current_pipe->next_odm_pipe, true);
 				}
 			}
 
@@ -1435,20 +1425,10 @@ void hwss_build_fast_sequence(struct dc *dc,
 			if (enable_cursor_offload && dc->hwss.commit_cursor_offload_update) {
 				hwss_add_commit_cursor_offload_update(&seq_state, dc, cursor_pipe_to_program);
 			} else {
-				block_sequence[*num_steps].params.cursor_lock_params.dc = dc;
-				block_sequence[*num_steps].params.cursor_lock_params.pipe_ctx = cursor_pipe_to_program;
-				block_sequence[*num_steps].params.cursor_lock_params.lock = false;
-				block_sequence[*num_steps].func = HWSS_CURSOR_LOCK;
-				(*num_steps)++;
-
-				if (cursor_pipe_to_program->next_odm_pipe) {
-					block_sequence[*num_steps].params.cursor_lock_params.dc = dc;
-					block_sequence[*num_steps].params.cursor_lock_params.pipe_ctx =
-						cursor_pipe_to_program->next_odm_pipe;
-					block_sequence[*num_steps].params.cursor_lock_params.lock = false;
-					block_sequence[*num_steps].func = HWSS_CURSOR_LOCK;
-					(*num_steps)++;
-				}
+				hwss_add_cursor_lock(&seq_state, dc, cursor_pipe_to_program, false);
+				if (cursor_pipe_to_program->next_odm_pipe)
+					hwss_add_cursor_lock(&seq_state, dc,
+							cursor_pipe_to_program->next_odm_pipe, false);
 			}
 		}
 	}
@@ -1477,11 +1457,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 				if (enable_cursor_offload && dc->hwss.begin_cursor_offload_update) {
 					hwss_add_begin_cursor_offload_update(&seq_state, dc, current_pipe);
 				} else {
-					block_sequence[*num_steps].params.cursor_lock_params.dc = dc;
-					block_sequence[*num_steps].params.cursor_lock_params.pipe_ctx = current_pipe;
-					block_sequence[*num_steps].params.cursor_lock_params.lock = true;
-					block_sequence[*num_steps].func = HWSS_CURSOR_LOCK;
-					(*num_steps)++;
+					hwss_add_cursor_lock(&seq_state, dc, current_pipe, true);
 				}
 			}
 
@@ -1510,11 +1486,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 			if (enable_cursor_offload && dc->hwss.commit_cursor_offload_update) {
 				hwss_add_commit_cursor_offload_update(&seq_state, dc, cursor_pipe_to_program);
 			} else {
-				block_sequence[*num_steps].params.cursor_lock_params.dc = dc;
-				block_sequence[*num_steps].params.cursor_lock_params.pipe_ctx = cursor_pipe_to_program;
-				block_sequence[*num_steps].params.cursor_lock_params.lock = false;
-				block_sequence[*num_steps].func = HWSS_CURSOR_LOCK;
-				(*num_steps)++;
+				hwss_add_cursor_lock(&seq_state, dc, cursor_pipe_to_program, false);
 			}
 		}
 	}
@@ -2152,9 +2124,6 @@ void hwss_execute_sequence(struct dc *dc,
 		case HUBP_MEM_PROGRAM_VIEWPORT:
 			hwss_hubp_mem_program_viewport(params);
 			break;
-		case HWSS_CURSOR_LOCK:
-			hwss_cursor_lock(params);
-			break;
 		case HWSS_BEGIN_CURSOR_OFFLOAD_UPDATE:
 			hwss_begin_cursor_offload_update(dc, params);
 			break;
@@ -2266,6 +2235,15 @@ void hwss_execute_sequence(struct dc *dc,
 		case DMUB_FAMS2_UPDATE_CONFIG:
 			hwss_dmub_fams2_update_config(params);
 			break;
+		case TG_DELAY_CURSOR_UNTIL_VUPDATE:
+			hwss_tg_delay_cursor_until_vupdate(params);
+			break;
+		case MPC_CURSOR_LOCK:
+			hwss_mpc_cursor_lock(params);
+			break;
+		case DMUB_HW_LOCK_MGR_CMD:
+			hwss_dmub_hw_lock_mgr_cmd(params);
+			break;
 		default:
 			ASSERT(false);
 			break;
@@ -4554,14 +4532,72 @@ void hwss_hubp_mem_program_viewport(union block_sequence_params *params)
 		hubp->funcs->mem_program_viewport(hubp, viewport, viewport_c);
 }
 
-void hwss_cursor_lock(union block_sequence_params *params)
+/**
+ * hwss_tg_delay_cursor_until_vupdate() - Delay cursor update if too close to VUPDATE.
+ *
+ * Software keepout workaround to prevent cursor update locking from stalling
+ * out cursor updates indefinitely or from old values from being retained in
+ * the case where the viewport changes in the same frame as the cursor.
+ *
+ * The idea is to calculate the remaining time from VPOS to VUPDATE. If it's
+ * too close to VUPDATE, then stall out until VUPDATE finishes.
+ *
+ * TODO: Optimize cursor programming to be once per frame before VUPDATE
+ *       to avoid the need for this workaround.
+ *
+ * @params: TG, stream timing and VUPDATE window captured when building
+ */
+void hwss_tg_delay_cursor_until_vupdate(union block_sequence_params *params)
 {
-	struct dc *dc = params->cursor_lock_params.dc;
-	struct pipe_ctx *pipe_ctx = params->cursor_lock_params.pipe_ctx;
-	bool lock = params->cursor_lock_params.lock;
+	const struct tg_delay_cursor_until_vupdate_params *p =
+			&params->tg_delay_cursor_until_vupdate_params;
+	struct crtc_position position;
+	uint32_t vupdate_end = p->vupdate_end;
+	unsigned int lines_to_vupdate, us_to_vupdate, vpos;
+	unsigned int us_per_line, us_vupdate;
+
+	p->tg->funcs->get_position(p->tg, &position);
+	vpos = position.vertical_count;
 
-	if (dc && dc->hwss.cursor_lock)
-		dc->hwss.cursor_lock(dc, pipe_ctx, lock);
+	if (vpos <= p->vupdate_start) {
+		/* VPOS is in VACTIVE or back porch. */
+		lines_to_vupdate = p->vupdate_start - vpos;
+	} else {
+		lines_to_vupdate = p->v_total - vpos + p->vupdate_start;
+	}
+
+	/* Calculate time until VUPDATE in microseconds. */
+	us_per_line = p->h_total * 10000u / p->pix_clk_100hz;
+	us_to_vupdate = lines_to_vupdate * us_per_line;
+
+	/* Stall out until the cursor update completes. */
+	if (vupdate_end < p->vupdate_start)
+		vupdate_end += p->v_total;
+
+	/* Position is in the range of vupdate start and end*/
+	if (lines_to_vupdate > p->v_total - vupdate_end + p->vupdate_start)
+		us_to_vupdate = 0;
+
+	/* 70 us is a conservative estimate of cursor update time*/
+	if (us_to_vupdate > 70)
+		return;
+
+	us_vupdate = (vupdate_end - p->vupdate_start + 1) * us_per_line;
+	udelay(us_to_vupdate + us_vupdate);
+}
+
+void hwss_mpc_cursor_lock(union block_sequence_params *params)
+{
+	struct mpc_cursor_lock_params *p = &params->mpc_cursor_lock_params;
+
+	p->mpc->funcs->cursor_lock(p->mpc, p->opp_inst, p->lock);
+}
+
+void hwss_dmub_hw_lock_mgr_cmd(union block_sequence_params *params)
+{
+	struct dmub_hw_lock_mgr_cmd_params *p = &params->dmub_hw_lock_mgr_cmd_params;
+
+	dmub_hw_lock_mgr_cmd(p->dmub_srv, p->lock, &p->hw_locks, &p->inst_flags);
 }
 
 void hwss_begin_cursor_offload_update(struct dc *dc, union block_sequence_params *params)
@@ -6389,15 +6425,57 @@ void hwss_add_cursor_lock(struct block_sequence_state *seq_state,
 		struct pipe_ctx *pipe_ctx,
 		bool lock)
 {
+	struct cursor_lock_sequence_params params = { 0 };
+
 	/* cursor lock is per MPCC tree, so only need to lock one pipe per stream */
 	if (!pipe_ctx || pipe_ctx->top_pipe)
 		return;
 
+	if (!dc->hwss.build_cursor_lock_sequence) {
+		/* DCE binds cursor_lock to hwss_pipe_control_lock. */
+		if (dc->hwss.cursor_lock)
+			hwss_add_optc_pipe_control_lock(seq_state, dc, pipe_ctx, lock);
+		return;
+	}
+
+	if (!dc->hwss.build_cursor_lock_sequence(dc, pipe_ctx, lock, &params))
+		return;
+
+	if (params.delay_until_vupdate)
+		hwss_add_tg_delay_cursor_until_vupdate(seq_state, &params.delay);
+
+	if (params.use_dmub_inbox1)
+		hwss_add_dmub_hw_lock_mgr_cmd(seq_state, &params.dmub_lock);
+	else
+		hwss_add_mpc_cursor_lock(seq_state, &params.mpc_lock);
+}
+
+void hwss_add_tg_delay_cursor_until_vupdate(struct block_sequence_state *seq_state,
+		const struct tg_delay_cursor_until_vupdate_params *params)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
+		seq_state->steps[*seq_state->num_steps].func = TG_DELAY_CURSOR_UNTIL_VUPDATE;
+		seq_state->steps[*seq_state->num_steps].params.tg_delay_cursor_until_vupdate_params = *params;
+		(*seq_state->num_steps)++;
+	}
+}
+
+void hwss_add_mpc_cursor_lock(struct block_sequence_state *seq_state,
+		const struct mpc_cursor_lock_params *params)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
+		seq_state->steps[*seq_state->num_steps].func = MPC_CURSOR_LOCK;
+		seq_state->steps[*seq_state->num_steps].params.mpc_cursor_lock_params = *params;
+		(*seq_state->num_steps)++;
+	}
+}
+
+void hwss_add_dmub_hw_lock_mgr_cmd(struct block_sequence_state *seq_state,
+		const struct dmub_hw_lock_mgr_cmd_params *params)
+{
 	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = HWSS_CURSOR_LOCK;
-		seq_state->steps[*seq_state->num_steps].params.cursor_lock_params.dc = dc;
-		seq_state->steps[*seq_state->num_steps].params.cursor_lock_params.pipe_ctx = pipe_ctx;
-		seq_state->steps[*seq_state->num_steps].params.cursor_lock_params.lock = lock;
+		seq_state->steps[*seq_state->num_steps].func = DMUB_HW_LOCK_MGR_CMD;
+		seq_state->steps[*seq_state->num_steps].params.dmub_hw_lock_mgr_cmd_params = *params;
 		(*seq_state->num_steps)++;
 	}
 }
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index 08fff8d42cbd..5ce73286f8f2 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -2251,96 +2251,60 @@ void dcn10_tg_lock(struct tg_lock_params *params)
 		hws->funcs.verify_allow_pstate_change_high(params->dc);
 }
 
-/**
- * delay_cursor_until_vupdate() - Delay cursor update if too close to VUPDATE.
- *
- * Software keepout workaround to prevent cursor update locking from stalling
- * out cursor updates indefinitely or from old values from being retained in
- * the case where the viewport changes in the same frame as the cursor.
- *
- * The idea is to calculate the remaining time from VPOS to VUPDATE. If it's
- * too close to VUPDATE, then stall out until VUPDATE finishes.
- *
- * TODO: Optimize cursor programming to be once per frame before VUPDATE
- *       to avoid the need for this workaround.
- *
- * @dc: Current DC state
- * @pipe_ctx: Pipe_ctx pointer for delayed cursor update
- *
- * Return: void
- */
-static void delay_cursor_until_vupdate(struct dc *dc, struct pipe_ctx *pipe_ctx)
+bool dcn10_build_cursor_lock_sequence(struct dc *dc, struct pipe_ctx *pipe, bool lock,
+		struct cursor_lock_sequence_params *params)
 {
-	struct dc_stream_state *stream = pipe_ctx->stream;
-	struct crtc_position position;
-	uint32_t vupdate_start, vupdate_end;
-	unsigned int lines_to_vupdate, us_to_vupdate, vpos;
-	unsigned int us_per_line, us_vupdate;
-
-	if (!dc->hwss.calc_vupdate_position || !dc->hwss.get_position)
-		return;
-
-	if (!pipe_ctx->stream_res.stream_enc || !pipe_ctx->stream_res.tg)
-		return;
-
-	dc->hwss.calc_vupdate_position(dc, pipe_ctx, &vupdate_start,
-				       &vupdate_end);
+	/* cursor lock is per MPCC tree, so only need to lock one pipe per stream */
+	if (!pipe || pipe->top_pipe)
+		return false;
 
-	dc->hwss.get_position(&pipe_ctx, 1, &position);
-	vpos = position.vertical_count;
+	/* Prevent cursor lock from stalling out cursor updates. */
+	if (lock && dc->hwss.calc_vupdate_position && dc->hwss.get_position &&
+			pipe->stream_res.stream_enc && pipe->stream_res.tg) {
+		params->delay_until_vupdate = true;
+		params->delay.tg = pipe->stream_res.tg;
+		params->delay.h_total = pipe->stream->timing.h_total;
+		params->delay.v_total = pipe->stream->timing.v_total;
+		params->delay.pix_clk_100hz = pipe->stream->timing.pix_clk_100hz;
+		dc->hwss.calc_vupdate_position(dc, pipe, &params->delay.vupdate_start,
+				&params->delay.vupdate_end);
+	}
 
-	if (vpos <= vupdate_start) {
-		/* VPOS is in VACTIVE or back porch. */
-		lines_to_vupdate = vupdate_start - vpos;
+	if (pipe->stream && should_use_dmub_inbox1_lock(dc, pipe->stream->link)) {
+		params->use_dmub_inbox1 = true;
+		params->dmub_lock.dmub_srv = dc->ctx->dmub_srv;
+		params->dmub_lock.lock = lock;
+		params->dmub_lock.hw_locks.bits.lock_cursor = 1;
+		params->dmub_lock.inst_flags.opp_inst = (uint8_t)pipe->stream_res.opp->inst;
 	} else {
-		lines_to_vupdate = stream->timing.v_total - vpos + vupdate_start;
+		params->mpc_lock.mpc = dc->res_pool->mpc;
+		params->mpc_lock.opp_inst = pipe->stream_res.opp->inst;
+		params->mpc_lock.lock = lock;
 	}
 
-	/* Calculate time until VUPDATE in microseconds. */
-	us_per_line =
-		stream->timing.h_total * 10000u / stream->timing.pix_clk_100hz;
-	us_to_vupdate = lines_to_vupdate * us_per_line;
-
-	/* Stall out until the cursor update completes. */
-	if (vupdate_end < vupdate_start)
-		vupdate_end += stream->timing.v_total;
-
-	/* Position is in the range of vupdate start and end*/
-	if (lines_to_vupdate > stream->timing.v_total - vupdate_end + vupdate_start)
-		us_to_vupdate = 0;
-
-	/* 70 us is a conservative estimate of cursor update time*/
-	if (us_to_vupdate > 70)
-		return;
-
-	us_vupdate = (vupdate_end - vupdate_start + 1) * us_per_line;
-	udelay(us_to_vupdate + us_vupdate);
+	return true;
 }
 
 void dcn10_cursor_lock(struct dc *dc, struct pipe_ctx *pipe, bool lock)
 {
-	/* cursor lock is per MPCC tree, so only need to lock one pipe per stream */
-	if (!pipe || pipe->top_pipe)
-		return;
-
-	/* Prevent cursor lock from stalling out cursor updates. */
-	if (lock)
-		delay_cursor_until_vupdate(dc, pipe);
+	struct cursor_lock_sequence_params sequence = { 0 };
+	union block_sequence_params params;
 
-	if (pipe->stream && should_use_dmub_inbox1_lock(dc, pipe->stream->link)) {
-		union dmub_hw_lock_flags hw_locks = { 0 };
-		struct dmub_hw_lock_inst_flags inst_flags = { 0 };
+	if (!dcn10_build_cursor_lock_sequence(dc, pipe, lock, &sequence))
+		return;
 
-		hw_locks.bits.lock_cursor = 1;
-		inst_flags.opp_inst = (uint8_t)pipe->stream_res.opp->inst;
+	if (sequence.delay_until_vupdate) {
+		params.tg_delay_cursor_until_vupdate_params = sequence.delay;
+		hwss_tg_delay_cursor_until_vupdate(&params);
+	}
 
-		dmub_hw_lock_mgr_cmd(dc->ctx->dmub_srv,
-					lock,
-					&hw_locks,
-					&inst_flags);
-	} else
-		dc->res_pool->mpc->funcs->cursor_lock(dc->res_pool->mpc,
-				pipe->stream_res.opp->inst, lock);
+	if (sequence.use_dmub_inbox1) {
+		params.dmub_hw_lock_mgr_cmd_params = sequence.dmub_lock;
+		hwss_dmub_hw_lock_mgr_cmd(&params);
+	} else {
+		params.mpc_cursor_lock_params = sequence.mpc_lock;
+		hwss_mpc_cursor_lock(&params);
+	}
 }
 
 static bool wait_for_reset_trigger_to_occur(
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
index c62a32115e11..e62d7b38166a 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
@@ -58,6 +58,8 @@ void dcn10_set_wait_for_update_needed_for_pipe(
 	struct dc *dc,
 	struct pipe_ctx *pipe_ctx);
 void dcn10_tg_lock(struct tg_lock_params *params);
+bool dcn10_build_cursor_lock_sequence(struct dc *dc, struct pipe_ctx *pipe, bool lock,
+		struct cursor_lock_sequence_params *params);
 void dcn10_cursor_lock(struct dc *dc, struct pipe_ctx *pipe, bool lock);
 void dcn10_blank_pixel_data(
 		struct dc *dc,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
index bc3ac96de688..58cca5facdec 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
@@ -57,6 +57,7 @@ static const struct hw_sequencer_funcs dcn10_funcs = {
 	.disable_audio_stream = dce110_disable_audio_stream,
 	.disable_plane = dcn10_disable_plane,
 	.build_pipe_control_lock_sequence = dce_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn10_tg_lock,
 	.cursor_lock = dcn10_cursor_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
index 789bde439192..660ffe71060b 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
@@ -58,6 +58,7 @@ static const struct hw_sequencer_funcs dcn20_funcs = {
 	.disable_audio_stream = dce110_disable_audio_stream,
 	.disable_plane = dcn20_disable_plane,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
index 33c22d9bbd2e..f8bf32dba39e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
@@ -58,6 +58,7 @@ static const struct hw_sequencer_funcs dcn201_funcs = {
 	.disable_audio_stream = dce110_disable_audio_stream,
 	.disable_plane = dcn10_disable_plane,
 	.build_pipe_control_lock_sequence = dce_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn201_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
index 39bf0e51ec7c..85947c59c249 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
@@ -58,6 +58,7 @@ static const struct hw_sequencer_funcs dcn21_funcs = {
 	.disable_audio_stream = dce110_disable_audio_stream,
 	.disable_plane = dcn20_disable_plane,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
index ce42b8216f3b..2e3937750a29 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
@@ -59,6 +59,7 @@ static const struct hw_sequencer_funcs dcn30_funcs = {
 	.disable_plane = dcn20_disable_plane,
 	.disable_pixel_data = dcn20_disable_pixel_data,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
index 5ed4305e4663..11109c29782f 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
@@ -60,6 +60,7 @@ static const struct hw_sequencer_funcs dcn301_funcs = {
 	.disable_audio_stream = dce110_disable_audio_stream,
 	.disable_plane = dcn20_disable_plane,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
index c7055312cc3d..55c61abc0ef8 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
@@ -62,6 +62,7 @@ static const struct hw_sequencer_funcs dcn31_funcs = {
 	.disable_plane = dcn20_disable_plane,
 	.disable_pixel_data = dcn20_disable_pixel_data,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
index 69b020e2c4b2..ff2a4c1a6050 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
@@ -64,6 +64,7 @@ static const struct hw_sequencer_funcs dcn314_funcs = {
 	.disable_plane = dcn20_disable_plane,
 	.disable_pixel_data = dcn20_disable_pixel_data,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
index b755df909871..aea2875d8fb7 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
@@ -62,6 +62,7 @@ static const struct hw_sequencer_funcs dcn32_funcs = {
 	.disable_plane = dcn20_disable_plane,
 	.disable_pixel_data = dcn20_disable_pixel_data,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn32_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
index 2119a8e000e9..8795b1a3e6c5 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
@@ -66,6 +66,7 @@ static const struct hw_sequencer_funcs dcn35_funcs = {
 	.disable_plane = dcn35_disable_plane,
 	.disable_pixel_data = dcn20_disable_pixel_data,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
index 0e148c6e5c50..29bd9de00d4e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
@@ -65,6 +65,7 @@ static const struct hw_sequencer_funcs dcn351_funcs = {
 	.disable_plane = dcn35_disable_plane,
 	.disable_pixel_data = dcn20_disable_pixel_data,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
index 09737dddce3e..53d6fab1f400 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
@@ -42,6 +42,7 @@ static const struct hw_sequencer_funcs dcn401_funcs = {
 	.disable_plane = dcn20_disable_plane,
 	.disable_plane_sequence = dcn401_disable_plane_sequence,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn401_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
index 00fcb2559247..1894a4f57a75 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
@@ -44,6 +44,7 @@ static const struct hw_sequencer_funcs dcn42_funcs = {
 	.disable_audio_stream = dce110_disable_audio_stream,
 	.disable_plane = dcn35_disable_plane,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn401_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
index d5c8dcc86a9f..649c8ea5150c 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
@@ -44,6 +44,7 @@ static const struct hw_sequencer_funcs dcn60_funcs = {
 	.disable_plane = dcn20_disable_plane,
 	.disable_plane_sequence = dcn401_disable_plane_sequence,
 	.build_pipe_control_lock_sequence = dcn20_build_pipe_control_lock_sequence,
+	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn401_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index da795c6501f5..dac709188891 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1154,10 +1154,34 @@ struct hubp_mem_program_viewport_params {
 	const struct rect *viewport_c;
 };
 
-struct cursor_lock_params {
-	struct dc *dc;
-	struct pipe_ctx *pipe_ctx;
+struct tg_delay_cursor_until_vupdate_params {
+	struct timing_generator *tg;
+	uint32_t h_total;
+	uint32_t v_total;
+	uint32_t pix_clk_100hz;
+	uint32_t vupdate_start;
+	uint32_t vupdate_end;
+};
+
+struct mpc_cursor_lock_params {
+	struct mpc *mpc;
+	int opp_inst;
+	bool lock;
+};
+
+struct dmub_hw_lock_mgr_cmd_params {
+	struct dc_dmub_srv *dmub_srv;
 	bool lock;
+	union dmub_hw_lock_flags hw_locks;
+	struct dmub_hw_lock_inst_flags inst_flags;
+};
+
+struct cursor_lock_sequence_params {
+	bool delay_until_vupdate;
+	struct tg_delay_cursor_until_vupdate_params delay;
+	bool use_dmub_inbox1;
+	struct dmub_hw_lock_mgr_cmd_params dmub_lock;
+	struct mpc_cursor_lock_params mpc_lock;
 };
 
 struct setup_periodic_interrupt_params {
@@ -1536,7 +1560,9 @@ union block_sequence_params {
 	struct dpp_set_scaler_params dpp_set_scaler_params;
 	struct hubp_mem_program_viewport_params hubp_mem_program_viewport_params;
 	struct abort_cursor_offload_update_params abort_cursor_offload_update_params;
-	struct cursor_lock_params cursor_lock_params;
+	struct tg_delay_cursor_until_vupdate_params tg_delay_cursor_until_vupdate_params;
+	struct mpc_cursor_lock_params mpc_cursor_lock_params;
+	struct dmub_hw_lock_mgr_cmd_params dmub_hw_lock_mgr_cmd_params;
 	struct setup_periodic_interrupt_params setup_periodic_interrupt_params;
 	struct send_cursor_info_to_dmu_params send_cursor_info_to_dmu_params;
 	struct set_cursor_attribute_params set_cursor_attribute_params;
@@ -1774,7 +1800,6 @@ enum block_sequence_func {
 	DPP_SET_SCALER,
 	HUBP_MEM_PROGRAM_VIEWPORT,
 	ABORT_CURSOR_OFFLOAD_UPDATE,
-	HWSS_CURSOR_LOCK,
 	HWSS_BEGIN_CURSOR_OFFLOAD_UPDATE,
 	HWSS_COMMIT_CURSOR_OFFLOAD_UPDATE,
 	HWSS_UPDATE_CURSOR_OFFLOAD_PIPE,
@@ -1903,6 +1928,9 @@ enum block_sequence_func {
 	PMFW_SEND_MESSAGE_AND_WAIT,
 	DMUB_SEND_DMCUB_CMD2,
 	PANEL_CNTL_STORE_BACKLIGHT_LEVEL,
+	TG_DELAY_CURSOR_UNTIL_VUPDATE,
+	MPC_CURSOR_LOCK,
+	DMUB_HW_LOCK_MGR_CMD,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
@@ -1973,6 +2001,9 @@ struct hw_sequencer_funcs {
 	bool (*build_pipe_control_lock_sequence)(struct dc *dc,
 			struct pipe_ctx *pipe, bool lock,
 			struct pipe_control_lock_params *params);
+	bool (*build_cursor_lock_sequence)(struct dc *dc,
+			struct pipe_ctx *pipe, bool lock,
+			struct cursor_lock_sequence_params *params);
 	void (*tg_lock)(struct tg_lock_params *params);
 	void (*interdependent_update_lock)(struct dc *dc,
 			struct dc_state *context, bool lock);
@@ -2682,7 +2713,11 @@ void hwss_hubp_set_blank(union block_sequence_params *params);
 
 void hwss_phantom_hubp_post_enable(union block_sequence_params *params);
 
-void hwss_cursor_lock(union block_sequence_params *params);
+void hwss_tg_delay_cursor_until_vupdate(union block_sequence_params *params);
+
+void hwss_mpc_cursor_lock(union block_sequence_params *params);
+
+void hwss_dmub_hw_lock_mgr_cmd(union block_sequence_params *params);
 
 void hwss_begin_cursor_offload_update(struct dc *dc, union block_sequence_params *params);
 
@@ -3238,6 +3273,15 @@ void hwss_add_cursor_lock(struct block_sequence_state *seq_state,
 		struct pipe_ctx *pipe_ctx,
 		bool lock);
 
+void hwss_add_tg_delay_cursor_until_vupdate(struct block_sequence_state *seq_state,
+		const struct tg_delay_cursor_until_vupdate_params *params);
+
+void hwss_add_mpc_cursor_lock(struct block_sequence_state *seq_state,
+		const struct mpc_cursor_lock_params *params);
+
+void hwss_add_dmub_hw_lock_mgr_cmd(struct block_sequence_state *seq_state,
+		const struct dmub_hw_lock_mgr_cmd_params *params);
+
 void hwss_add_send_update_cursor_info_to_dmu(struct block_sequence_state *seq_state,
 		struct pipe_ctx *pipe_ctx);
 
-- 
2.56.1

