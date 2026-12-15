Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6131606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kXpURF8o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58F431122DF;
	Tue, 15 Dec 2026 21:22:03 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011002.outbound.protection.outlook.com
 [40.93.194.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E5411122E9
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fYvSvgMz91UKfdI8/kd7tUSE+EEf2VIrC/FxK+AXRICAaVvE1sESy+YHOiDkxEZdSJG2wR5n10BcYz48acXSdvi/L637qbId/PWDZ8mRGJjlA1OlG/KtzGAqOsDnaa36Larvv6pUEE9E9fQtmBQQZSqCT/g0c3JcNfFKIYeuu/hEa9FFB0pPsd0dqazNKmwlT1phqf+fx8kO4dh3OJYRyJj+POG+aNgZ707+ex64AMRmzflguVcqoEADl+AIV0m47POiL8ZHS873o2zAfyd21l9n0YRzVDqbAoZvqP7H+0niXqUiYon1fQ7BnXVbMhRMcR3ip7NrWmT7nhOrT6byfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CkL4bf2GBcGmT4z3vC/cFEi8pipWfC/HtJ9ylXeq928=;
 b=NTyUu5A33B5C7I6YXlY/V8zxepaMd1y+9PBRE+0kMqFCImMi29gsXzItv30XkDvvaBlrgMmi3RscMwco/GKvj6oQxFoxkfVwndCUrsQHlkonGGvcwv1/ZFAfYzxI2/V1rG9/r/SHuwXewAdJ1q1P+9Dzp5+zQgpqDeQ31a6/WmwJvPh+mjk5XeyPzmsf2NctTefsT3cu7cX/EEgohNgYWh5gl9TQlrpgI4qRsp/3yGNhHM9LNZFfKXAOoZNjXPSNqB8IKPt5gJFMBwUkbQxpqQH1/IMDSPeySPK0YUxfxuanW1t190QJyQIQMRNPhonELc6uukXWl4AXGrJdF2F6eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CkL4bf2GBcGmT4z3vC/cFEi8pipWfC/HtJ9ylXeq928=;
 b=kXpURF8o1DQxPrsxadM6+3YEjoClSyubqdWs4kVdRpj5FGwzpnucs3hy14S3OXrcxQs8XTG+qg31bUh7xGQ/IakUhktN+860SEdOAxE3yG/pjTEZDaib3lMdxfcIuh/47tRdcf2bO8JXoQt1vum/q5TwDWIIYST2y7g34ey3EiE=
Received: from CY5PR15CA0173.namprd15.prod.outlook.com (2603:10b6:930:81::18)
 by DS4PR12MB9609.namprd12.prod.outlook.com (2603:10b6:8:278::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:21:46 +0000
Received: from MWH0EPF000DD30F.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::5c) by CY5PR15CA0173.outlook.office365.com
 (2603:10b6:930:81::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:21:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30F.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:21:45 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:21:43 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Rafal Ostrowski <rafal.ostrowski@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 24/29] drm/amd/display: Refactor TG_LOCK HWSS opcode
Date: Tue, 15 Dec 2026 16:15:17 -0500
Message-ID: <0f01d3618842b92282ebc54fc9b6ee7506354a65.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30F:EE_|DS4PR12MB9609:EE_
X-MS-Office365-Filtering-Correlation-Id: b31d313c-bac7-441f-828b-08df5af16c05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|22082099003|261021121427099003|10067099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: ENAIvkBtbZcV3QnmgNfYlZCkv3P0Dt4vRp6B5GmXAYXWtUsy339xikPw4ZL/d54Q8Xcw4xR9GvNAf1lmDc54MdXdfTnL/TntlFSJ/UHWYmmjjwYOcwmi1ZPonltriDjaiQRAYFsjj3xnhm5Amkn5mUzz9XuqXblV8V7WcakerL0IlwL2ZiMsy8UFgnOTA8Jp9E8irPPQ2z2bNEfc/emFIJuXQGC04FPyumvity6HdE0RvS9dhWriZjMlg8EOEKZoK0TIA0n8Y0FOAmj7iZMle/cLKLZ+gTb8CK7q8yl+Eq4tgwL+9Wibfrp8M4kmxyi6Zd8W9ydbV7WRAw7E7I2npU8badZwHl2GyAI0M1ngvqGXAAkx59FTz6eH9h2fYZMRu0XT8aK9uJQMlSqMLjmSnetQl19UIO7NYcNUHh/gMzsidIuhai0JSJA73hassy+OZwbw6CKB2/oa89YYjwP5YmMqDb96keHzjM99eTvNHJm7AK4dzDvwu3dDyIHRPeEpAPX3RrXZD0JdT5sYh18YDCQzO7aGdRf54rAq5vBc3AorxDHP3B7Xmf8EyM/Kwi15LkBWeUOGskrxLARS4fSfw+6S1Q16JCr0TS9ID/DA8fRVH//58rQK57gPP5A+0EJ6ZIVBf15E92Pepfw09m64QhweoCCNJk7QYuYcK73/CFEzz2Q98MFInhvvEGD5adSM+ecMGGmtD4GKIEXSCMkXrA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /9SeMwywAhDZsL038TFUQmgfLHVtv3ti+dMh0kcPTeUk9DoQHqDVbsvbF9/hGEeoRCcuD6sSBWIvK93Ibvq4kOYH7f0S8GRwoskdKpGIAg34w5PwQP+XYa7/C8GJZIVa+pO59U8pyaocQDzW71/Tcq52Zv/gFnu1ZBfHgvpMkedAv+y4bW7qIpF1HiI4uJsMlrmipKnaZeeOFFhHYexLTCT7bbW7GhL9IWeThUf6BMCix5hFMMjiKbXS1kbU3LHGivxBB/6tuLC8lHtOWZLPv0tsh90pwTi9dJS+6XQusFIQXx/wtRHZ804A+ezHoUWuYpwTCU4vupA0AS2SweTKt8B1uSwVSM9IOCUsH28fTlZEkhTVlJGKwgkykXBdmh2c+Bs87i336bFxMhFHYDd11B0q6K4ukbncR6/mV2NPvX2kJEkCvCbTr/u8ubfv59wD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:21:45.5048 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b31d313c-bac7-441f-828b-08df5af16c05
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9609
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rafal Ostrowski <rafal.ostrowski@amd.com>

[Why]
TG_LOCK carried dc and a DMUB inbox1 policy flag, and its executor
chose between a timing generator lock and a DMUB command.

[How]
- Move the DMUB lock choice to the pipe control lock builder.
- Pass the timing generator, hardware sequencer and lock flags in
  TG_LOCK parameters instead of dc or pipe_ctx.
- Resolve the HWSS lock hook from dc at execution time and pass the
  TG_LOCK parameters without storing a callback in the BLS step.
- Retain direct TG lock and unlock calls in DC2 and reject triple-buffer
  locks during preflight.
- Preserve the immediate-path HWSS hook and p-state sanity checks.
- Add the 3DLUT workaround unlock adder and validate its dependencies
  and those of the DMUB lock command adder.
- Update the pipe control lock builders and HWSS lock hooks.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Rafal Ostrowski <rafal.ostrowski@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../dc/bls_builder/dcn401_builder_internal.c  |  2 +-
 .../display/dc/bls_executor/bls_executor.c    |  5 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 81 +++++++++++++++----
 .../drm/amd/display/dc/hwss/dce/dce_hwseq.c   | 15 ++--
 .../drm/amd/display/dc/hwss/dce/dce_hwseq.h   |  4 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   | 12 +--
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |  2 +-
 .../amd/display/dc/hwss/dcn10/dcn10_init.c    |  2 +-
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   | 41 +++++-----
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.h   |  2 +-
 .../amd/display/dc/hwss/dcn201/dcn201_hwseq.c | 12 +--
 .../amd/display/dc/hwss/dcn201/dcn201_hwseq.h |  2 +-
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |  2 +-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 38 +++++----
 14 files changed, 141 insertions(+), 79 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
index c6016d0ea07a..74a4dfbc94a1 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
@@ -1005,8 +1005,8 @@ static void dcn401_add_step(struct block_sequence_state *sequence,
 				m->bios_set_scratch_critical_state.state;
 		break;
 	case TG_LOCK:
-		p->tg_lock_params.dc = dc;
 		p->tg_lock_params.tg = pipe->stream_res.tg;
+		p->tg_lock_params.hwseq = dc->hwseq;
 		p->tg_lock_params.lock = m->tg_lock.lock;
 		break;
 	case TG_ENABLE_CRTC:
diff --git a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
index fcf8e6ab5184..7355db93f8a7 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
@@ -347,9 +347,8 @@ static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 	case TG_LOCK: {
 		const struct tg_lock_params *p = &step->params.tg_lock_params;
 
-		/* DMUB inbox1 and triple-buffer locks are not leaf calls. */
-		return p->tg && p->tg->funcs && !p->use_dmub_inbox1 &&
-				!p->triplebuffer_flips &&
+		/* Triple-buffer locks are not leaf calls. */
+		return p->hwseq && p->tg && p->tg->funcs && !p->triplebuffer_flips &&
 				(p->lock ? p->tg->funcs->lock : p->tg->funcs->unlock);
 	}
 	case TG_ENABLE_CRTC:
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index c2b889afd952..442d98ee3089 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -2291,20 +2291,21 @@ void hwss_add_optc_pipe_control_lock(struct block_sequence_state *seq_state,
 			params.gsl_source_select.group_idx, params.gsl_source_select.gsl_ready_signal);
 	}
 
-	if (params.tg_3dlut_wa_unlock) {
-		if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-			seq_state->steps[*seq_state->num_steps].params.tg_3dlut_wa_unlock_params =
-					params.tg_3dlut_wa_unlock_params;
-			seq_state->steps[*seq_state->num_steps].func = TG_3DLUT_WA_UNLOCK;
-			(*seq_state->num_steps)++;
-		}
-	} else {
-		if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-			seq_state->steps[*seq_state->num_steps].params.tg_lock_params = params.tg_lock;
-			seq_state->steps[*seq_state->num_steps].func = TG_LOCK;
-			(*seq_state->num_steps)++;
-		}
-	}
+	if (params.tg_3dlut_wa_unlock)
+		hwss_add_tg_3dlut_wa_unlock(seq_state, &params.tg_3dlut_wa_unlock_params);
+	else if (params.use_dmub_inbox1)
+		hwss_add_dmub_hw_lock_mgr_cmd(seq_state, &params.dmub_lock);
+	else
+		hwss_add_tg_lock(seq_state, &params.tg_lock);
+}
+
+/* Older DCNs require dc for p-state sanity checks around the TG lock. */
+static void hwss_tg_lock(struct dc *dc, const struct tg_lock_params *params)
+{
+	if (dc->hwss.tg_lock)
+		dc->hwss.tg_lock(params);
+	else if (dc->hwss.tg_lock_dc)
+		dc->hwss.tg_lock_dc(dc, params);
 }
 
 void hwss_pipe_control_lock(struct dc *dc,
@@ -2342,8 +2343,14 @@ void hwss_pipe_control_lock(struct dc *dc,
 		return;
 	}
 
-	if (dc->hwss.tg_lock)
-		dc->hwss.tg_lock(&params.tg_lock);
+	if (params.use_dmub_inbox1) {
+		dmub_hw_lock_mgr_cmd(params.dmub_lock.dmub_srv, params.dmub_lock.lock,
+				&params.dmub_lock.hw_locks,
+				&params.dmub_lock.inst_flags);
+		return;
+	}
+
+	hwss_tg_lock(dc, &params.tg_lock);
 }
 
 /*
@@ -6767,9 +6774,51 @@ void hwss_add_tg_get_cursor_update_pending(struct block_sequence_state *seq_stat
 	}
 }
 
+void hwss_add_tg_3dlut_wa_unlock(struct block_sequence_state *seq_state,
+		const struct tg_3dlut_wa_unlock_params *params)
+{
+	if (!seq_state || !seq_state->steps || !seq_state->num_steps ||
+			!params || !params->tg || !params->tg->funcs ||
+			!params->tg->funcs->unlock ||
+			(params->hubp && !params->hubp->funcs)) {
+		ASSERT(false);
+		return;
+	}
+
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
+		seq_state->steps[*seq_state->num_steps].params.tg_3dlut_wa_unlock_params = *params;
+		seq_state->steps[*seq_state->num_steps].func = TG_3DLUT_WA_UNLOCK;
+		(*seq_state->num_steps)++;
+	}
+}
+
+bool hwss_add_tg_lock(struct block_sequence_state *seq_state,
+		const struct tg_lock_params *params)
+{
+	if (!params->hwseq || !params->tg || !params->tg->funcs)
+		return false;
+
+	if (*seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return false;
+
+	seq_state->steps[*seq_state->num_steps].func = TG_LOCK;
+	seq_state->steps[*seq_state->num_steps].params.tg_lock_params = *params;
+	(*seq_state->num_steps)++;
+
+	return true;
+}
+
 void hwss_add_dmub_hw_lock_mgr_cmd(struct block_sequence_state *seq_state,
 		const struct dmub_hw_lock_mgr_cmd_params *params)
 {
+	if (!seq_state || !seq_state->steps || !seq_state->num_steps ||
+			!params || !params->dmub_srv || !params->dmub_srv->ctx ||
+			!params->dmub_srv->ctx->dmub_srv ||
+			!params->dmub_srv->ctx->dmub_srv->dmub) {
+		ASSERT(false);
+		return;
+	}
+
 	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
 		seq_state->steps[*seq_state->num_steps].func = DMUB_HW_LOCK_MGR_CMD;
 		seq_state->steps[*seq_state->num_steps].params.dmub_hw_lock_mgr_cmd_params = *params;
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.c
index 9b8d4d1a2cbe..b6b25b2c0517 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.c
@@ -53,24 +53,25 @@ bool dce_build_pipe_control_lock_sequence(struct dc *dc,
 		return false;
 
 	params->lock = lock;
-	params->tg_lock.dc = dc;
 	params->tg_lock.tg = pipe->stream_res.tg;
+	params->tg_lock.hwseq = dc->hwseq;
 	params->tg_lock.lock = lock;
 	params->tg_lock.triplebuffer_flips = pipe->plane_state &&
 			pipe->plane_state->triplebuffer_flips;
 	return true;
 }
 
-void dce_tg_lock(struct tg_lock_params *params)
+void dce_tg_lock(const struct tg_lock_params *params)
 {
+	struct dce_hwseq *hws = params->hwseq;
+	struct timing_generator *tg = params->tg;
 	uint32_t lock_val = params->lock ? 1 : 0;
 	uint32_t dcp_grph, scl, blnd, update_lock_mode, val;
-	struct dce_hwseq *hws = params->dc->hwseq;
-	unsigned int tg_inst = params->tg->inst;
+	unsigned int tg_inst = tg->inst;
 
 	/* Not lock pipe when blank */
-	if (params->lock && params->tg->funcs->is_blanked &&
-			params->tg->funcs->is_blanked(params->tg))
+	if (params->lock && tg->funcs->is_blanked &&
+			tg->funcs->is_blanked(tg))
 		return;
 
 	val = REG_GET_4(BLND_V_UPDATE_LOCK[tg_inst],
@@ -103,7 +104,7 @@ void dce_tg_lock(struct tg_lock_params *params)
 }
 
 #if defined(CONFIG_DRM_AMD_DC_SI)
-void dce60_tg_lock(struct tg_lock_params *params)
+void dce60_tg_lock(const struct tg_lock_params *params)
 {
 	(void)params;
 	/* DCE6 has no BLND_V_UPDATE_LOCK register */
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.h
index 0b9b41862611..e1c03563ca7a 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.h
@@ -1303,13 +1303,13 @@ void dce_enable_fe_clock(struct dce_hwseq *hwss,
 bool dce_build_pipe_control_lock_sequence(struct dc *dc,
 		struct pipe_ctx *pipe, bool lock,
 		struct pipe_control_lock_params *params);
-void dce_tg_lock(struct tg_lock_params *params);
+void dce_tg_lock(const struct tg_lock_params *params);
 
 void dce_set_blender_mode(struct dce_hwseq *hws,
 	unsigned int blnd_inst, enum blnd_mode mode);
 
 #if defined(CONFIG_DRM_AMD_DC_SI)
-void dce60_tg_lock(struct tg_lock_params *params);
+void dce60_tg_lock(const struct tg_lock_params *params);
 #endif
 
 void dce_clock_gating_power_up(struct dce_hwseq *hws,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index b7e2fcfcdc76..ae8e9f17acd2 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -2239,20 +2239,20 @@ bool dcn10_set_output_transfer_func(struct set_output_transfer_func_params *para
 	return true;
 }
 
-void dcn10_tg_lock(struct tg_lock_params *params)
+void dcn10_tg_lock(struct dc *dc, const struct tg_lock_params *params)
 {
-	struct dce_hwseq *hws = params->dc->hwseq;
+	struct dce_hwseq *hws = dc->hwseq;
 
-	if (params->dc->debug.sanity_checks)
-		hws->funcs.verify_allow_pstate_change_high(params->dc);
+	if (dc->debug.sanity_checks)
+		hws->funcs.verify_allow_pstate_change_high(dc);
 
 	if (params->lock)
 		params->tg->funcs->lock(params->tg);
 	else
 		params->tg->funcs->unlock(params->tg);
 
-	if (params->dc->debug.sanity_checks)
-		hws->funcs.verify_allow_pstate_change_high(params->dc);
+	if (dc->debug.sanity_checks)
+		hws->funcs.verify_allow_pstate_change_high(dc);
 }
 
 bool dcn10_build_cursor_lock_sequence(struct dc *dc, struct pipe_ctx *pipe, bool lock,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
index 2ce7f1454d3e..9ab1076d5d56 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
@@ -57,7 +57,7 @@ void dcn10_wait_for_pipe_update_if_needed(
 void dcn10_set_wait_for_update_needed_for_pipe(
 	struct dc *dc,
 	struct pipe_ctx *pipe_ctx);
-void dcn10_tg_lock(struct tg_lock_params *params);
+void dcn10_tg_lock(struct dc *dc, const struct tg_lock_params *params);
 bool dcn10_build_cursor_lock_sequence(struct dc *dc, struct pipe_ctx *pipe, bool lock,
 		struct cursor_lock_sequence_params *params);
 void dcn10_cursor_lock(struct dc *dc, struct pipe_ctx *pipe, bool lock);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
index 3738a614d95e..5c9058c4d475 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
@@ -57,7 +57,7 @@ static const struct hw_sequencer_funcs dcn10_funcs = {
 	.disable_plane = dcn10_disable_plane,
 	.build_pipe_control_lock_sequence = dce_build_pipe_control_lock_sequence,
 	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
-	.tg_lock = dcn10_tg_lock,
+	.tg_lock_dc = dcn10_tg_lock,
 	.cursor_lock = dcn10_cursor_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.prepare_bandwidth = dcn10_prepare_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
index 28fea63bc9eb..7547b4ac5a6c 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
@@ -1436,13 +1436,23 @@ bool dcn20_build_pipe_control_lock_sequence(
 		return false;
 
 	params->lock = lock;
-	params->tg_lock.dc = dc;
 	params->tg_lock.lock = lock;
 	params->tg_lock.tg = pipe->stream_res.tg;
-	params->tg_lock.use_dmub_inbox1 = pipe->stream &&
-			should_use_dmub_inbox1_lock(dc, pipe->stream->link);
+	params->tg_lock.hwseq = dc->hwseq;
 	params->tg_lock.triplebuffer_flips = pipe->plane_state &&
 			pipe->plane_state->triplebuffer_flips;
+	params->use_dmub_inbox1 = pipe->stream &&
+			should_use_dmub_inbox1_lock(dc, pipe->stream->link);
+
+	if (params->use_dmub_inbox1) {
+		params->dmub_lock.dmub_srv = dc->ctx->dmub_srv;
+		params->dmub_lock.lock = lock;
+		params->dmub_lock.hw_locks.bits.lock_pipe = 1;
+		params->dmub_lock.hw_locks.bits.triple_buffer_lock =
+				params->tg_lock.triplebuffer_flips;
+		params->dmub_lock.inst_flags.otg_inst =
+				(uint8_t)params->tg_lock.tg->inst;
+	}
 
 	if (pipe->plane_state != NULL)
 		flip_immediate = pipe->plane_state->flip_immediate;
@@ -1493,7 +1503,7 @@ bool dcn20_build_pipe_control_lock_sequence(
 				&params->gsl, &params->gsl_source_select);
 	}
 
-	if (!lock && !params->tg_lock.use_dmub_inbox1 &&
+	if (!lock && !params->use_dmub_inbox1 &&
 			!params->tg_lock.triplebuffer_flips &&
 			dc->hwseq->funcs.perform_3dlut_wa_unlock) {
 		const struct pipe_ctx *otg_master_pipe = resource_get_otg_master(pipe);
@@ -1513,27 +1523,20 @@ bool dcn20_build_pipe_control_lock_sequence(
 	return true;
 }
 
-void dcn20_tg_lock(struct tg_lock_params *params)
+void dcn20_tg_lock(const struct tg_lock_params *params)
 {
-	if (params->use_dmub_inbox1) {
-		union dmub_hw_lock_flags hw_locks = { 0 };
-		struct dmub_hw_lock_inst_flags inst_flags = { 0 };
-
-		hw_locks.bits.lock_pipe = 1;
-		inst_flags.otg_inst = (uint8_t)params->tg->inst;
-		hw_locks.bits.triple_buffer_lock = params->triplebuffer_flips;
-		dmub_hw_lock_mgr_cmd(params->dc->ctx->dmub_srv, params->lock,
-				&hw_locks, &inst_flags);
-	} else if (params->triplebuffer_flips) {
+	struct timing_generator *tg = params->tg;
+
+	if (params->triplebuffer_flips) {
 		if (params->lock)
-			params->tg->funcs->triplebuffer_lock(params->tg);
+			tg->funcs->triplebuffer_lock(tg);
 		else
-			params->tg->funcs->triplebuffer_unlock(params->tg);
+			tg->funcs->triplebuffer_unlock(tg);
 	} else {
 		if (params->lock)
-			params->tg->funcs->lock(params->tg);
+			tg->funcs->lock(tg);
 		else
-			params->tg->funcs->unlock(params->tg);
+			tg->funcs->unlock(tg);
 	}
 }
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.h
index 30ac1f009531..88d0b2032f5d 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.h
@@ -73,7 +73,7 @@ void dcn20_build_gsl_group_as_lock(
 		bool enable,
 		struct tg_set_gsl_params *gsl_params,
 		struct tg_set_gsl_source_select_params *gsl_source_select_params);
-void dcn20_tg_lock(struct tg_lock_params *params);
+void dcn20_tg_lock(const struct tg_lock_params *params);
 void dcn20_prepare_bandwidth(
 		struct dc *dc,
 		struct dc_state *context);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c
index 878748d6adde..8fd4d82f369c 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c
@@ -543,12 +543,12 @@ void dcn201_update_mpcc(struct dc *dc, struct pipe_ctx *pipe_ctx)
 	hubp->mpcc_id = mpcc_id;
 }
 
-void dcn201_tg_lock(struct tg_lock_params *params)
+void dcn201_tg_lock(struct dc *dc, const struct tg_lock_params *params)
 {
-	struct dce_hwseq *hws = params->dc->hwseq;
+	struct dce_hwseq *hws = dc->hwseq;
 
-	if (params->dc->debug.sanity_checks)
-		hws->funcs.verify_allow_pstate_change_high(params->dc);
+	if (dc->debug.sanity_checks)
+		hws->funcs.verify_allow_pstate_change_high(dc);
 
 	if (params->triplebuffer_flips) {
 		if (params->lock)
@@ -562,8 +562,8 @@ void dcn201_tg_lock(struct tg_lock_params *params)
 			params->tg->funcs->unlock(params->tg);
 	}
 
-	if (params->dc->debug.sanity_checks)
-		hws->funcs.verify_allow_pstate_change_high(params->dc);
+	if (dc->debug.sanity_checks)
+		hws->funcs.verify_allow_pstate_change_high(dc);
 }
 
 void dcn201_set_cursor_attribute(struct pipe_ctx *pipe_ctx)
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h
index d19ef9fcba90..af311e6dfc76 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h
@@ -40,7 +40,7 @@ void dcn201_update_mpcc(struct dc *dc, struct pipe_ctx *pipe_ctx);
 void dcn201_set_cursor_attribute(struct pipe_ctx *pipe_ctx);
 void dcn201_prepare_cursor_attributes(const struct pipe_ctx *pipe_ctx,
 		struct dc_cursor_attributes *attributes);
-void dcn201_tg_lock(struct tg_lock_params *params);
+void dcn201_tg_lock(struct dc *dc, const struct tg_lock_params *params);
 void dcn201_init_blank(
 		struct dc *dc,
 		struct timing_generator *tg);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
index e4e827971bd9..dfefe395f026 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
@@ -58,7 +58,7 @@ static const struct hw_sequencer_funcs dcn201_funcs = {
 	.disable_plane = dcn10_disable_plane,
 	.build_pipe_control_lock_sequence = dce_build_pipe_control_lock_sequence,
 	.build_cursor_lock_sequence = dcn10_build_cursor_lock_sequence,
-	.tg_lock = dcn201_tg_lock,
+	.tg_lock_dc = dcn201_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
 	.prepare_bandwidth = dcn20_prepare_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index dab8f0e09b3a..a236268fd09b 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -72,10 +72,9 @@ struct dmub_srv_hw_params;
 struct audio_output;
 
 struct tg_lock_params {
-	struct dc *dc;
 	struct timing_generator *tg;
+	struct dce_hwseq *hwseq;
 	bool lock;
-	bool use_dmub_inbox1;
 	bool triplebuffer_flips;
 };
 
@@ -802,17 +801,6 @@ struct tg_set_gsl_source_select_params {
 	uint32_t gsl_ready_signal;
 };
 
-struct pipe_control_lock_params {
-	bool lock;
-	struct hubp *hubps_to_wait_for_flip[MAX_PIPES];
-	bool gsl_lock;
-	struct tg_set_gsl_params gsl;
-	struct tg_set_gsl_source_select_params gsl_source_select;
-	struct tg_lock_params tg_lock;
-	bool tg_3dlut_wa_unlock;
-	struct tg_3dlut_wa_unlock_params tg_3dlut_wa_unlock_params;
-};
-
 struct tg_setup_vertical_interrupt2_params {
 	struct timing_generator *tg;
 	int start_line;
@@ -1264,6 +1252,20 @@ struct dmub_hw_lock_mgr_cmd_params {
 	struct dmub_hw_lock_inst_flags inst_flags;
 };
 
+struct pipe_control_lock_params {
+	bool lock;
+	struct hubp *hubps_to_wait_for_flip[MAX_PIPES];
+	bool gsl_lock;
+	struct tg_set_gsl_params gsl;
+	struct tg_set_gsl_source_select_params gsl_source_select;
+	/* The pipe lock is a DMUB inbox1 command when set, else a TG lock. */
+	bool use_dmub_inbox1;
+	struct dmub_hw_lock_mgr_cmd_params dmub_lock;
+	struct tg_lock_params tg_lock;
+	bool tg_3dlut_wa_unlock;
+	struct tg_3dlut_wa_unlock_params tg_3dlut_wa_unlock_params;
+};
+
 struct cursor_lock_sequence_params {
 	bool delay_until_vupdate;
 	struct tg_delay_cursor_until_vupdate_params delay;
@@ -2142,7 +2144,9 @@ struct hw_sequencer_funcs {
 	bool (*build_cursor_lock_sequence)(struct dc *dc,
 			struct pipe_ctx *pipe, bool lock,
 			struct cursor_lock_sequence_params *params);
-	void (*tg_lock)(struct tg_lock_params *params);
+	void (*tg_lock)(const struct tg_lock_params *params);
+	/* Older DCNs require dc for p-state sanity checks around the TG lock. */
+	void (*tg_lock_dc)(struct dc *dc, const struct tg_lock_params *params);
 	void (*interdependent_update_lock)(struct dc *dc,
 			struct dc_state *context, bool lock);
 	void (*set_flip_control_gsl)(struct pipe_ctx *pipe_ctx,
@@ -3129,6 +3133,12 @@ void hwss_add_dwbc_enable(struct block_sequence_state *seq_state,
 void hwss_add_dwbc_disable(struct block_sequence_state *seq_state,
 		struct dwbc *dwb);
 
+void hwss_add_tg_3dlut_wa_unlock(struct block_sequence_state *seq_state,
+		const struct tg_3dlut_wa_unlock_params *params);
+
+bool hwss_add_tg_lock(struct block_sequence_state *seq_state,
+		const struct tg_lock_params *params);
+
 void hwss_add_tg_set_gsl(struct block_sequence_state *seq_state,
 		struct timing_generator *tg,
 		struct gsl_params gsl);
-- 
2.53.0

