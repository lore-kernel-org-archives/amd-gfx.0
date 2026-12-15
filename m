Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF68606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G/xBVVao
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 645B81122F5;
	Tue, 15 Dec 2026 21:22:49 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012009.outbound.protection.outlook.com
 [40.93.195.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 979351122F5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:22:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bfyMvxsYK653MBq5gzs2SfRc+Qv/5osX3WxFPBOz5IWVM4uHdK40x5shQgAvuHJr3exVScBe/OIUhPYaAZh4aKyUt2Z/NEC0IDFaxK/Gm2B7UQoMkMMdqwS0w6J47qa3KhFIL9aYNWR2xWUfw616x3XYH/pHLDKrrYE/KxOk+CbK4tuwD0Y7RrYjipAuk9TfSA/PQQtXT8/bfZi2aoCnhsTDVEFa+y3QLFDKJ8+NqqlHpPi4aAXOeBDfIo46pQWLzAo5lqj51isUbBW2Eod7HR9QPbHxojy1gd0s5JvgcHaQ1962a9PYOEh1NWYC5nTx5mGZ77M4zLwYJQ0tVqvRBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rCFFCnAKRMzUrTgplS7D1bnbVwLvt5NeINAPeWjMYvo=;
 b=klSY/hWU26Y+xXBXib4U7AwmfkNeMtWJ5rn2ECWrtn4nZ73aTeqJomJWYoNB6Yi1MfdSKKWuerrumSZmMUs6UEhJ9pM/JBEPVjVDwXLzuEbRXrPu4wtyuZVFpKaxlbx9wgcalhyroJyvhNbo8mwao/krxmmYTenneoUUKRah2eF3jt8B9ysDehpUhHXwxJNOAREOB1m0NEBxTJM4kT0VWFzx7F2O218wYhMWmKqjiTtaU5/Peye+ZhdYQAM4IqruCNTdup5IMrDha0956TIyLDK7tEnxwnriz2c7UMYxXnOco5zUhCUrXoivTnTnJJhFTR+MhRJ7oCyEnxI60Ik0xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rCFFCnAKRMzUrTgplS7D1bnbVwLvt5NeINAPeWjMYvo=;
 b=G/xBVVao6fVyvNGAeBnEjPGpJU/zGvC9Mo2IIxoXKpAESTrOCwaO/8SpSuVk2KcR9MGOSBokhNowjmawS/5AYfGd9EkQdpXKKiBlOEsP/mUBdZJV4P3Ne83fvuxcvbtfs1qhfZcwMh0T0JjK5mEFTNxYVrgTkjG6H6CXr+mLqw0=
Received: from SJ0PR05CA0173.namprd05.prod.outlook.com (2603:10b6:a03:339::28)
 by CH3PR12MB8971.namprd12.prod.outlook.com (2603:10b6:610:177::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:22:32 +0000
Received: from SJ1PEPF000037A7.namprd04.prod.outlook.com
 (2603:10b6:a03:339:cafe::1d) by SJ0PR05CA0173.outlook.office365.com
 (2603:10b6:a03:339::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Tue, 15
 Dec 2026 21:22:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037A7.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:22:31 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:22:30 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Wenjing Liu <wenjing.liu@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 27/29] drm/amd/display: Disallow P-state during urgent probes
Date: Tue, 15 Dec 2026 16:15:20 -0500
Message-ID: <501a99fb308ca20092ecc5ec1a9a791fe7cf4fb1.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A7:EE_|CH3PR12MB8971:EE_
X-MS-Office365-Filtering-Correlation-Id: afeb49cd-d2de-4ebf-ef3c-08df5af1876b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|30052699003|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: FCGz7XKZJDTTyD46OMl7Z2Tu/0a3c2g1Iw5i0S/HGyggDzfx0h6F7VkBIu4BMS6NHsTMc3IyvjYcTeLsG5S5fYYIc3Xi9/eoliw5lziLKIL4eH02eDdCuMZS7GBPBL1T2B7iYlpg5uufhqKuHUJUiKs9lepoTHH/t9ZCX6y3hLA5yZDMbZL73mbS9/JHX2d7+7ouEJbwea8o0zIEJomBps30fytSR3Ue88Dq7Psz0gh6SwQicinlfH1WWrSAltxgjz21mLgTWb9RMHmwgjcF/hN+BTyrKdmlw9IzM8R13ABy6OrjP9F5Aw4LIcbP16KZlJq6dTiuzSY5U3r93C4QEV/jAu2LQwXi/FXQ35Zaf+SKmUWBxKZc7A0OWQCQ9WFW6NC7Mr8GV2GQQFuiOnGMO2D3ibQ013XTmwvI82rMfHBFnb69et8mYkYgRB8USbKjLTrGjBkIj248yb1e4gL5D5vQc+msyZL8VR6UkG2jGIRBPn47vKeCqk2bKGlF7+zATfHOeoot80vRvxDTAUdi1sPSRosQzhn4gcFLGk6/D4B2TXmZRi8VTCmixPSDuHcoW0CLREW+d1ijLJjR8tUHlX7uQjoSZ8Sgj1EXPkSQow+I7TAy6H5i9i44YVF18ouzQ6DyfKzvmqlxafpzC89/pZA6NZrIHHNq5EQpZWszjRP1X9EgpocYUhmsOSsnjcx2pB65RnbJIjNnF0FBF4jRuA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(30052699003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zyKNSD5+ENDVT+Mz7FYYK0VV39ldkeM4UqU3AoBOt85ieqzBDZTfLaCkKt4Lk5yupAwsc7G7ALHNYBPyg1kmvuXac1VzpvWVsUIuTGbN2pUYCcwIRH7mfb8k9gZrsJt7qDSobcsbNY0gz/jEuA+OBGlswTkFqrmwJbHQgdWiJ0m9FTfM7ZcqVOvMr77lEKKNyZZzx3tnYNuA9EuHgPCjFmrlW3XAKCig8tOdqd4JdhA8wumyAcxkzYHOcs7Q63oLHhHfbA1uybPMm3bt9mff8BfmKSmiTYIlRpnbF+P8hq9YBVvA7vBH8beBAekTp3T/dd4WAlFnZ35vzqF8PXV92QuLOxtGqunRXzfr//gvcmfaXmIapNpVwKHMnhBlalncToJFjVsypzxGzKShLryf2umnDkrJh1V1RuZSHTIXsr0b5w4S/9gn/JKlknGWiu1o
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:22:31.4247 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: afeb49cd-d2de-4ebf-ef3c-08df5af1876b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8971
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,URG_BIZ,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wenjing Liu <wenjing.liu@amd.com>

[Why]
A P-state change inside an urgent counter measurement skews the
result.

[How]
Allow the probe scope flag that forces the P-state allow off for the
urgent assertion and request probes, as a one-shot measurement. The
force is added before the counter starts and released after the
result is read.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/core/dc_resource.c       | 1 +
 drivers/gpu/drm/amd/display/dc/dc_probe.h               | 4 ++--
 drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c | 9 +++++++++
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index ebe527c3121d..08a3f423a064 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -4721,6 +4721,7 @@ enum dc_status resource_validate_probe_set(struct dc *dc,
 		case DC_PROBE_URGENT_REQUEST_COUNT:
 			supports_polling = true;
 			supports_window = true;
+			supports_disallow_pstate = true;
 			break;
 		default:
 			return DC_NOT_SUPPORTED;
diff --git a/drivers/gpu/drm/amd/display/dc/dc_probe.h b/drivers/gpu/drm/amd/display/dc/dc_probe.h
index 739d2e7be93b..96a561573015 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_probe.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_probe.h
@@ -85,8 +85,8 @@ enum dc_probe_scope_type {
  *   already left when the counter is armed is missed, and its status is not
  *   valid, so a window needs to be longer than the arm latency.
  * @disallow_pstate: disallow P-state while a one-shot probe measures. The memory
- *   bandwidth and latency probes support it, on an ASIC whose hubbub can force
- *   the P-state change control.
+ *   bandwidth, latency and urgent probes support it, on an ASIC whose hubbub can
+ *   force the P-state change control. Polling does not.
  *
  * The lines and the target state select what is measured:
  *
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
index 79a075183ab1..afa60d10ff98 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
@@ -1114,12 +1114,14 @@ static void dcn60_build_hubbub_window_sequence(
 
 		status->valid = true;
 		hwss_add_hubbub_perfmon_reset(seq_state, hubbub);
+		dcn60_add_probe_pstate_allow(dc, probe, seq_state, false);
 		hwss_add_tg_wait_for_position(seq_state, ref_tg, start_line, 0, NULL);
 		hwss_add_hubbub_perfmon_start_urgent_request_count(seq_state, hubbub);
 		hwss_add_tg_wait_for_position(seq_state, ref_tg, end_line, start_line,
 				&status->valid);
 		hwss_add_hubbub_perfmon_get_urgent_request_count(seq_state, hubbub,
 				&status->u.urgent_request_count);
+		dcn60_add_probe_pstate_allow(dc, probe, seq_state, true);
 		return;
 	}
 
@@ -1131,6 +1133,8 @@ static void dcn60_build_hubbub_window_sequence(
 	assertion->outstanding.raw = 0;
 	status->valid = true;
 
+	/* The reset follows the wait here, so the force goes first to have taken effect when the counter starts. */
+	dcn60_add_probe_pstate_allow(dc, probe, seq_state, false);
 	hwss_add_tg_wait_for_position(seq_state, ref_tg, start_line, 0, NULL);
 	hwss_add_hubbub_perfmon_reset(seq_state, hubbub);
 	hwss_add_hubbub_perfmon_start_urgent_assertion_count(seq_state, hubbub);
@@ -1142,6 +1146,7 @@ static void dcn60_build_hubbub_window_sequence(
 	if (ref_hubp)
 		hwss_add_hubp_get_outstanding_req(seq_state, ref_hubp,
 				&assertion->outstanding.raw);
+	dcn60_add_probe_pstate_allow(dc, probe, seq_state, true);
 }
 
 /**
@@ -1309,6 +1314,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 			return;
 
 		hwss_add_hubbub_perfmon_reset(&seq_state, hubbub);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, false);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VACTIVE);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_start_urgent_assertion_count(&seq_state, hubbub);
@@ -1316,6 +1322,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_get_urgent_assertion_count(&seq_state, hubbub,
 				refclk_mhz, &status->u.urgent_assertion.count, NULL);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, true);
 		return;
 
 	case DC_PROBE_URGENT_REQUEST_COUNT:
@@ -1324,6 +1331,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 			return;
 
 		hwss_add_hubbub_perfmon_reset(&seq_state, hubbub);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, false);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VACTIVE);
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_start_urgent_request_count(&seq_state, hubbub);
@@ -1331,6 +1339,7 @@ static void dcn60_build_hubbub_perfmon_sequence(
 		hwss_add_tg_wait_for_state(&seq_state, ref_tg, CRTC_STATE_VBLANK);
 		hwss_add_hubbub_perfmon_get_urgent_request_count(&seq_state, hubbub,
 				&status->u.urgent_request_count);
+		dcn60_add_probe_pstate_allow(dc, probe, &seq_state, true);
 		return;
 
 	case DC_PROBE_PREFETCH_DATA_SIZE:
-- 
2.53.0

