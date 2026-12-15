Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8487F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lyu3Vwto
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DFCC1122C1;
	Tue, 15 Dec 2026 21:18:29 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012011.outbound.protection.outlook.com [52.101.53.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 402341122C1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:18:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HRGbtiyL+7tJ9BHwO7vOJv//33ysHIvh5UINUcFy0tQMOUCgi/wV8ZdlGPyyh2iKZL2dix9cho+MUhSkxtaNhyFe1Jda6q67NIEnEebI7DzvaO/FsmLLUVQRp9PRRuq/lodyHm3vRPURZSEfTRYT6MvRrSD86VFkrcudh4nJd1fkUqYZ3P42KYwt9z73+m0Wb43HZ90II8TigHziJKJd5dEyKmfJc5ta2BT2E/s/Vz5ZS7nGYn/NZISU6N0lBoEKIXB4HWUQWjcmgm4fKVk6VF3AsOQnwxIQYNG8odikW/F4A3BxzwN6/oj3FS2w68qbeAr3uUOgr0qCwtYBc0xSEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ROdMthHaA8t0QLVOS7PIMPg0SQWZ9SU6jZZglMQopFI=;
 b=L7STntd+/KPfIVUT4FtnRtn0xbI6sblMEUg4QtgH8bh9Q+C4yOpco8vT9spcLoilOsF/tesbwezAz/8md64NNbI0XnXBYyunJ0OFdASqCh30WU+NXYlaKDutVodGQqvPCG2AruWX/bm3J5aFyPftXJAZEXxZVLv1+AhkYkxraFR40RfvDbfBgNd3rIR2oU1wi/jbuyz6/MILIRA6iihs2ijeKH1HF32RG65TmIncrq+VubK9pf9Qe35ejLVnY/ZObv2Set5F6Nwj80Sjj15zUmoYosFuKJdo8ZLHX49BOca5mao1ZcJsFZzHT/WEJ9OEiVXyflaCVjJ48ExvyKUNLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ROdMthHaA8t0QLVOS7PIMPg0SQWZ9SU6jZZglMQopFI=;
 b=lyu3VwtotBH6CVVecO5Rkl6mYThMGo1ic9vTU30BUSBkJT7jMQzgExdc9TltvEu7DcgTvChZagaP9fMIiNLLpn0e0aL6PislBjIJ34T9iZlU1c34IEtmlyOmf7OenkvFWXF/0vgUVDI58H5AsXuksJJUwNd8tiC78QYZjGxhvec=
Received: from MW4PR03CA0258.namprd03.prod.outlook.com (2603:10b6:303:b4::23)
 by SJ0PR12MB5611.namprd12.prod.outlook.com (2603:10b6:a03:426::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:18:14 +0000
Received: from MWH0EPF000DD30D.namprd05.prod.outlook.com
 (2603:10b6:303:b4:cafe::49) by MW4PR03CA0258.outlook.office365.com
 (2603:10b6:303:b4::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:18:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30D.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:18:13 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:18:12 -0600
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
Subject: [PATCH 12/29] drm/amd/display: Remove unused P-state force opcode
Date: Tue, 15 Dec 2026 16:15:05 -0500
Message-ID: <217b4c5d20c50177ad5a0be17a5c40afa6932700.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30D:EE_|SJ0PR12MB5611:EE_
X-MS-Office365-Filtering-Correlation-Id: 609acbf1-30ec-4ddd-5726-08df5af0edfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: RSaAthrA6XGdmbPmtPunJuEtdh5dTWEkDsA6PnRJpmzhGdAhAe0pv53nAF3FiNUZf/QKPsi66Vv/8/0kHLtsWQGcGoou+qesI41JKP63p1gffWqsVOaPhxtNUX/mZn1yy0IaH1LSaKn2JNFolrsJKqvODSUg73KGpnZ8Ld0Da+8hOLUMo79zdoxTJSEbbRent5kvNREHPy3TdYEOnpZe0xhJtqyQ3Jyct0a0f4Qa8sfW+Ir3vwMgTABGJ8mb6x/QB8pAg/bwKs7MqS3IBYDFc3rwkWdezzFfmg8IVgHfs+Xb5sOCHnoNe2fXxivU/GbKYI1BLDiPLB0h1XPQ09TKT6zL2UFViJ/Ix05qAf/AAT+jtsoEJy1XHNb69ewa89DiBsfuLIRS6Qq1+TnqG8WD42F4XMtObsJEX5JfsvuGfJVrmw4vuEctjOadifIyOmgi/Vd62t6uK1c7PJ9UAXiqeqI8UpfNITHxSTZi9H1epAHShY5DL/JsUNl2IXduttn9dTOb4IfoQ5Pc2Gj8jIqKaMRtzQ/RNaYWByo8xSDOeZtlhCB9CtMHuZKuAta/84GHQXmWstk/frtsd5XFe8VBzuK52v23MLyomHmMYC3UNMBdFfB+Puivdh8sVBm8dwHcdfd5EEvtWed0/1b25KAlkMNvWGVzMQoeMnSdJlyomoE+qSK69HHe7SlVOaTKi1wR/OiXH1NBPTp6RbGBK8TSjA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /K+xKxWLTVj2o3ebs7tT1HmqA1xfVZcjRPyUtwVeyzyFRMIFy6+SMoankxLaCAb9GArZ9ihptuybb4JhIxc5X9T5mXegmw8a3o05cD8bY+tDn6XqaUJJ4nRvOQPZ1C+Nkd5ICV4PgPB5MKwB5P0QHcIKtpl9fNem9xcPnSIqa0GRa+z9grUugte3o18iO1MvK75ziNOhoPknkOa9E36rc90wyJHVxBxwSmN4brFXnQh/Hg76X6QjW4FUCVfLkmWju+9MMSgjftTt/0Ne+ko707+/9n6vD1Hj7QjDPmeYhxKRGoXTQT8w4p/cu38RM0X9wYvxgc7GGe4XlBRcO+r6FOlx6TuKqvh9uuuqbqSBrQV3l4MlCS3ph88yU0onw7NbzNMC0kEy3PORhvqkG+rT6//HHDg+7OWUNKtuaUBx+CD1umsZBcJD+vIyTS4+ahvW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:18:13.9826 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 609acbf1-30ec-4ddd-5726-08df5af0edfc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB5611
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
The block sequence operation is not emitted by production paths.

[How]
Remove the unused operation and its associated sequence plumbing.
Drop the inactive DCN401 hook call while preserving the direct
DCN32/DCN321 implementation.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Rafal Ostrowski <rafal.ostrowski@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 29 -------------------
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |  9 ------
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 13 ---------
 3 files changed, 51 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 5c48bee3caac..60e0d327610e 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1287,10 +1287,6 @@ void hwss_build_post_unlock_full_sequence(struct dc *dc,
 		}
 	}
 
-	/* Update force pstate if hwseq is available */
-	if (hwseq && hwseq->funcs.update_force_pstate)
-		hwss_add_update_force_pstate(&seq_state, dc, context);
-
 	/* Program MALL pipe configuration */
 	if (hwseq && hwseq->funcs.program_mall_pipe_config_sequence)
 		hwseq->funcs.program_mall_pipe_config_sequence(dc, context, &seq_state);
@@ -1972,9 +1968,6 @@ void hwss_execute_sequence(struct dc *dc,
 		case TG_WAIT_DOUBLE_BUFFER_PENDING:
 			hwss_tg_wait_double_buffer_pending(params);
 			break;
-		case UPDATE_FORCE_PSTATE:
-			hwss_update_force_pstate(params);
-			break;
 		case HUBBUB_APPLY_DEDCN21_147_WA:
 			hwss_hubbub_apply_dedcn21_147_wa(params);
 			break;
@@ -4005,16 +3998,6 @@ void hwss_tg_wait_double_buffer_pending(union block_sequence_params *params)
 	}
 }
 
-void hwss_update_force_pstate(union block_sequence_params *params)
-{
-	struct dc *dc = params->update_force_pstate_params.dc;
-	struct dc_state *context = params->update_force_pstate_params.context;
-	struct dce_hwseq *hwseq = dc->hwseq;
-
-	if (hwseq->funcs.update_force_pstate)
-		hwseq->funcs.update_force_pstate(dc, context);
-}
-
 void hwss_hubbub_apply_dedcn21_147_wa(union block_sequence_params *params)
 {
 	struct hubbub *hubbub = params->hubbub_apply_dedcn21_147_wa_params.hubbub;
@@ -6600,18 +6583,6 @@ void hwss_add_phantom_hubp_post_enable(struct block_sequence_state *seq_state,
 	}
 }
 
-void hwss_add_update_force_pstate(struct block_sequence_state *seq_state,
-		struct dc *dc,
-		struct dc_state *context)
-{
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = UPDATE_FORCE_PSTATE;
-		seq_state->steps[*seq_state->num_steps].params.update_force_pstate_params.dc = dc;
-		seq_state->steps[*seq_state->num_steps].params.update_force_pstate_params.context = context;
-		(*seq_state->num_steps)++;
-	}
-}
-
 void hwss_add_hubbub_apply_dedcn21_147_wa(struct block_sequence_state *seq_state,
 		struct hubbub *hubbub)
 {
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index ef01541027a5..817bd25db1bb 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -2893,15 +2893,6 @@ void dcn401_post_unlock_program_front_end(
 	if (!hwseq)
 		return;
 
-	/* P-State support transitions:
-	 * Natural -> FPO:      P-State disabled in prepare, force disallow anytime is safe
-	 * FPO -> Natural:      Unforce anytime after FW disable is safe (P-State will assert naturally)
-	 * Unsupported -> FPO:  P-State enabled in optimize, force disallow anytime is safe
-	 * FPO -> Unsupported:  P-State disabled in prepare, unforce disallow anytime is safe
-	 * FPO <-> SubVP:       Force disallow is maintained on the FPO / SubVP pipes
-	 */
-	if (hwseq->funcs.update_force_pstate)
-		dc->hwseq->funcs.update_force_pstate(dc, context);
 	/* Only program the MALL registers after all the main and phantom pipes
 	 * are done programming.
 	 */
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 53a8cc2f4fe6..569504ffba67 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -944,11 +944,6 @@ struct tg_wait_double_buffer_pending_params {
 	unsigned int polling_interval_us;
 };
 
-struct update_force_pstate_params {
-	struct dc *dc;
-	struct dc_state *context;
-};
-
 struct hubbub_apply_dedcn21_147_wa_params {
 	struct hubbub *hubbub;
 };
@@ -1594,7 +1589,6 @@ union block_sequence_params {
 	struct tg_enable_crtc_params tg_enable_crtc_params;
 	struct hubp_wait_flip_pending_params hubp_wait_flip_pending_params;
 	struct tg_wait_double_buffer_pending_params tg_wait_double_buffer_pending_params;
-	struct update_force_pstate_params update_force_pstate_params;
 	struct hubbub_apply_dedcn21_147_wa_params hubbub_apply_dedcn21_147_wa_params;
 	struct mpc_set_dwb_mux_params mpc_set_dwb_mux_params;
 	struct mpc_disable_dwb_mux_params mpc_disable_dwb_mux_params;
@@ -1860,7 +1854,6 @@ enum block_sequence_func {
 	TG_SET_GSL_SOURCE_SELECT,
 	HUBP_WAIT_FLIP_PENDING,
 	TG_WAIT_DOUBLE_BUFFER_PENDING,
-	UPDATE_FORCE_PSTATE,
 	HUBBUB_APPLY_DEDCN21_147_WA,
 	MPC_SET_DWB_MUX,
 	MPC_DISABLE_DWB_MUX,
@@ -2691,8 +2684,6 @@ void hwss_hubp_wait_flip_pending(struct hubp *hubp,
 
 void hwss_tg_wait_double_buffer_pending(union block_sequence_params *params);
 
-void hwss_update_force_pstate(union block_sequence_params *params);
-
 void hwss_hubbub_apply_dedcn21_147_wa(union block_sequence_params *params);
 
 void hwss_mpc_set_dwb_mux(union block_sequence_params *params);
@@ -3394,10 +3385,6 @@ void hwss_add_program_output_csc(struct block_sequence_state *seq_state,
 void hwss_add_phantom_hubp_post_enable(struct block_sequence_state *seq_state,
 		struct hubp *hubp);
 
-void hwss_add_update_force_pstate(struct block_sequence_state *seq_state,
-		struct dc *dc,
-		struct dc_state *context);
-
 void hwss_add_hubbub_apply_dedcn21_147_wa(struct block_sequence_state *seq_state,
 		struct hubbub *hubbub);
 
-- 
2.53.0

