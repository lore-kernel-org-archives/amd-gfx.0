Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D0F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ejanJ0SY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08BE91122CB;
	Tue, 15 Dec 2026 21:20:00 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011061.outbound.protection.outlook.com [40.107.208.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0699D1122CB
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:19:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2VZNGNIgeylLNXTJHN/QDafxNER7/Vv75Xr7Lfriv8kJOXtMjpa3/8CMQniE01Z0ugRG8p6UotLpxSX/3xpQpph5X6A/EOU1EwsFfUJv7qe+8wDE9lEXub4Z14oPYLziU4uzPRZvLAbq6E8SEqbVj6VY93GutjdtqHJo0Dp9ZarXZ3DtKWPib/sjqb8nd8tnLxzudJ44HP3olbELYisUPkzVUfDqVvAdTGggXxTOlDdT5d/LEYdvxi/sG4Sbpz1WFAEpU/6b5oOsbSlZdNH5O7ZxixYqh9PHJ3YyNtLUfOZBSGiMbtonoCfkw8uqp+KxZFbTEZ3HvwSBkkKM59OYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lSNMSfGB8/b8yg8Q8xOerjOAcR3JM08iXWEy13HaQKE=;
 b=Pkd9EL5p+CRuCpZA7bA38mcZPP5o6WnXxxOrqalN9u/JrleIbKlLLeg3TJjSAs4Y/2Li+l8KDHeqhg5ZlgqWkxUIpZdF/QPA9aBZHs6Lgi7i7+xPaPrLjzIEYmywGvd19dXk7LSz5OsXfNeuwFVzxrEUm6W4yBZlYh4hoLcar/hjdNFL/smpD7oX6EJh6Zx0cg53erysuDIbYv4XTtfY7YZsdqnv2sc49lG1a6kqlpptSC2wwjp/65seqNXgbaPV9NWr9RrNgCJuOOS022xvFCedON+CBzvbPhT+A1YJjXnaFq8fKQMjp89nJU4Xb6u2eV3UjKAw6V3mvR+MZBApfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lSNMSfGB8/b8yg8Q8xOerjOAcR3JM08iXWEy13HaQKE=;
 b=ejanJ0SY/7yJKyNwIlvD3Niakc3CtBb/t1rKOGgx5/3VINsQVXdhCRgjtNBSSk9XuciFQnrgQ0qPGWRGYkTypE9+Kt0P7ZKCGdE/V7YzVSjaYlQBXRlXnRf0YLArLUwGi/9VZPyw5+X/mCvV1evZAeFe7so8WUktw527O59hlgA=
Received: from DSZP220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:5:281::17) by
 SACPR12MB803698.namprd12.prod.outlook.com (2603:10b6:806:544::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:19:49 +0000
Received: from MWH0EPF000DD310.namprd05.prod.outlook.com
 (2603:10b6:5:281:cafe::16) by DSZP220CA0017.outlook.office365.com
 (2603:10b6:5:281::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:19:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD310.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:19:48 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:19:47 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 17/29] drm/amd/display: Rename
 DM_ISM_EVENT_BEGIN/END_CURSOR_UPDATE
Date: Tue, 15 Dec 2026 16:15:10 -0500
Message-ID: <e661041ab0a3396f0265037856665097dca74a5e.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD310:EE_|SACPR12MB803698:EE_
X-MS-Office365-Filtering-Correlation-Id: 8abd2d1e-8f36-4887-44e7-08df5af12688
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|11063799006|261022105027099003|6133799003;
X-Microsoft-Antispam-Message-Info: HklBGNIkOH4akHx4Okh7fsheA6LxsxScCQ+Uu1NGIsNau2GxeKVJtRvp11DwXz+PNKDrmOdb0vqnur/czFBqnrFaiYk88xEcpkwmT+8eql3U8q9S/2DJq3ylzjCxM9v1y1VM9qislmNLwf+bAMZmfN/pQCRauUrv1vFQqa0SATL1RULV6+im/ekFfQPRJt2OFP6UFFV17M/MZrPP0F3O5RrpoE3/DWkHeTXEdrRyRPg43Dynb6gYpuh0QmZUSx1Xav4kWfoBR2XKZVlvCwOm1sw9uELyMIsdFwN8ykdGAE/WNt0AJK19930gl/F1sbVA1X2BAR7VijgDLRLzFvvjAr4t1vlpENE+uZzQApnY/u425EOESOHEaAP5p2x4mwud6ur18R1k154QZPcOiftL8gIvOEDHAI6AvtE6UzC4SILHRsdEmddEAu+bfBFa9seLY8RJnkPLA2L32uV1M4ZnateyHHDDpbVFYOz2hMUdhFvtbetYEl5wrokEFhnL/VYkJ17UayrLiM1NyOJE25OnsSnZzaz31G9lA1UKV1JyGpx49MjQV6cZMu2dOUSGXWjoZBDfM8KnAq83g+AL0Wn4TI28ugSbKyqqDJ1WzKEh0KSlSpjWkurKxuXNRzdduWBqtbNZb78xYQYlcqemJicGUclarTkwuHCwPNA/R2G2Xts8fCkcZbWWCY6nCq9yCgWJ1d/n9vtBOWqE1Ynff8BoXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(11063799006)(261022105027099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OMY17OTP3icaUG0k2L2Gf2ByTXS1Ga8N4WXD2g1HUBjEwi7cY4ilxIPihM4mMqPvZE2VKMHayoFMZypqGmVB/TwMKPOhM6pletTnk08tt9OBc+waNwADAfFjssquV7//RQbbOsetFrbT9J6AIrSY0PR/mg8tOnoZswbh5AgBk6O9Se7WOUlOCyQteuCKLfZCxbl+zFbER0CKRuMNuCjfXqVcYrqFfgUl9eNr524WWSgkb0U+TQ2PnYY55om8hDyDyiE00eIAW5rmsRXsCDVqAQWmGZqpEXgaKRxG5UDt16WhiaHmJiaTSFdDRhIAXaLpoTCIvOuWNIaKSgjqCO1SX6vJvrsz2QnhWM5QQcTB9SF6RTZ7FC8h7YKpKVZUZNngKnuvDsWrh08TdqaBzMddOzYBQsgc17lJoZv1KecYrvyLMo+80tRLrJSlNsGsNNLO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:19:48.8565 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8abd2d1e-8f36-4887-44e7-08df5af12688
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD310.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB803698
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

From: George Zhang <george.zhang@amd.com>

Rename the enums DM_ISM_EVENT_BEGIN_CURSOR_UPDATE and
DM_ISM_EVENT_END_CURSOR_UPDATE to DM_ISM_EVENT_BEGIN_UPDATE and
DM_ISM_EVENT_END_UPDATE respectively. These events can be used for
things other than cursor updates, so renaming them will reduce confusion.

Cc: Leo Li <sunpeng.li@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c | 16 +++++------
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h | 16 +++++++++--
 .../amd/display/amdgpu_dm/amdgpu_dm_plane.c   |  8 +++---
 .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      | 28 +++++++++----------
 4 files changed, 40 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
index 593f370d38ac..2bdd1b78e3ea 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
@@ -55,7 +55,7 @@ bool dm_ism_next_state(enum amdgpu_dm_ism_state current_state,
 		*next_state = DM_ISM_STATE_HYSTERESIS_WAITING;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_FULL_POWER_RUNNING,
-			 DM_ISM_EVENT_BEGIN_CURSOR_UPDATE):
+			 DM_ISM_EVENT_BEGIN_UPDATE):
 		*next_state = DM_ISM_STATE_FULL_POWER_BUSY;
 		break;
 
@@ -64,7 +64,7 @@ bool dm_ism_next_state(enum amdgpu_dm_ism_state current_state,
 		*next_state = DM_ISM_STATE_HYSTERESIS_BUSY;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_FULL_POWER_BUSY,
-			 DM_ISM_EVENT_END_CURSOR_UPDATE):
+			 DM_ISM_EVENT_END_UPDATE):
 		*next_state = DM_ISM_STATE_FULL_POWER_RUNNING;
 		break;
 
@@ -73,7 +73,7 @@ bool dm_ism_next_state(enum amdgpu_dm_ism_state current_state,
 		*next_state = DM_ISM_STATE_TIMER_ABORTED;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_HYSTERESIS_WAITING,
-			 DM_ISM_EVENT_BEGIN_CURSOR_UPDATE):
+			 DM_ISM_EVENT_BEGIN_UPDATE):
 		*next_state = DM_ISM_STATE_HYSTERESIS_BUSY;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_HYSTERESIS_WAITING,
@@ -90,7 +90,7 @@ bool dm_ism_next_state(enum amdgpu_dm_ism_state current_state,
 		*next_state = DM_ISM_STATE_FULL_POWER_BUSY;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_HYSTERESIS_BUSY,
-			 DM_ISM_EVENT_END_CURSOR_UPDATE):
+			 DM_ISM_EVENT_END_UPDATE):
 		*next_state = DM_ISM_STATE_HYSTERESIS_WAITING;
 		break;
 
@@ -99,7 +99,7 @@ bool dm_ism_next_state(enum amdgpu_dm_ism_state current_state,
 		*next_state = DM_ISM_STATE_FULL_POWER_RUNNING;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_OPTIMIZED_IDLE,
-			 DM_ISM_EVENT_BEGIN_CURSOR_UPDATE):
+			 DM_ISM_EVENT_BEGIN_UPDATE):
 		*next_state = DM_ISM_STATE_HYSTERESIS_BUSY;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_OPTIMIZED_IDLE,
@@ -114,7 +114,7 @@ bool dm_ism_next_state(enum amdgpu_dm_ism_state current_state,
 		*next_state = DM_ISM_STATE_FULL_POWER_RUNNING;
 		break;
 	case STATE_EVENT(DM_ISM_STATE_OPTIMIZED_IDLE_SSO,
-			 DM_ISM_EVENT_BEGIN_CURSOR_UPDATE):
+			 DM_ISM_EVENT_BEGIN_UPDATE):
 		*next_state = DM_ISM_STATE_HYSTERESIS_BUSY;
 		break;
 
@@ -470,8 +470,8 @@ static char *dm_ism_events_str[DM_ISM_NUM_EVENTS] = {
 	[DM_ISM_EVENT_IMMEDIATE] = "IMMEDIATE",
 	[DM_ISM_EVENT_ENTER_IDLE_REQUESTED] = "ENTER_IDLE_REQUESTED",
 	[DM_ISM_EVENT_EXIT_IDLE_REQUESTED] = "EXIT_IDLE_REQUESTED",
-	[DM_ISM_EVENT_BEGIN_CURSOR_UPDATE] = "BEGIN_CURSOR_UPDATE",
-	[DM_ISM_EVENT_END_CURSOR_UPDATE] = "END_CURSOR_UPDATE",
+	[DM_ISM_EVENT_BEGIN_UPDATE] = "BEGIN_UPDATE",
+	[DM_ISM_EVENT_END_UPDATE] = "END_UPDATE",
 	[DM_ISM_EVENT_TIMER_ELAPSED] = "TIMER_ELAPSED",
 	[DM_ISM_EVENT_SSO_TIMER_ELAPSED] = "SSO_TIMER_ELAPSED",
 };
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h
index 893e062bb281..3cf488b16caa 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.h
@@ -45,12 +45,24 @@ enum amdgpu_dm_ism_state {
 	DM_ISM_NUM_STATES,
 };
 
+/**
+ * enum amdgpu_dm_ism_event - Events that trigger state transitions
+ *
+ * @DM_ISM_EVENT_IMMEDIATE: Synthetic event generated internally when delay is 0.
+ * @DM_ISM_EVENT_ENTER_IDLE_REQUESTED: Request to enter idle state
+ * @DM_ISM_EVENT_EXIT_IDLE_REQUESTED: Request to exit idle state
+ * @DM_ISM_EVENT_BEGIN_UPDATE: Begin DC update. Must be paired with @DM_ISM_EVENT_END_UPDATE under the same &dc_lock
+ * @DM_ISM_EVENT_END_UPDATE: End DC update. Must be paired with @DM_ISM_EVENT_BEGIN_UPDATE under the same &dc_lock
+ * @DM_ISM_EVENT_TIMER_ELAPSED: Timer elapsed event. Should only be used by the delayed work handler.
+ * @DM_ISM_EVENT_SSO_TIMER_ELAPSED: SSO timer elapsed event. Should only be used by the delayed work handler.
+ * @DM_ISM_NUM_EVENTS: Number of events
+ */
 enum amdgpu_dm_ism_event {
 	DM_ISM_EVENT_IMMEDIATE,
 	DM_ISM_EVENT_ENTER_IDLE_REQUESTED,
 	DM_ISM_EVENT_EXIT_IDLE_REQUESTED,
-	DM_ISM_EVENT_BEGIN_CURSOR_UPDATE,
-	DM_ISM_EVENT_END_CURSOR_UPDATE,
+	DM_ISM_EVENT_BEGIN_UPDATE,
+	DM_ISM_EVENT_END_UPDATE,
 	DM_ISM_EVENT_TIMER_ELAPSED,
 	DM_ISM_EVENT_SSO_TIMER_ELAPSED,
 	DM_ISM_NUM_EVENTS,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index db07b6d9110c..53d5502fbd23 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -1667,14 +1667,14 @@ void amdgpu_dm_plane_handle_cursor_update(struct drm_plane *plane,
 			mutex_lock(&adev->dm.dc_lock);
 			amdgpu_dm_ism_commit_event(
 				&amdgpu_crtc->ism,
-				DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+				DM_ISM_EVENT_BEGIN_UPDATE);
 
 			dc_stream_program_cursor_position(crtc_state->stream,
 						      &position);
 
 			amdgpu_dm_ism_commit_event(
 				&amdgpu_crtc->ism,
-				DM_ISM_EVENT_END_CURSOR_UPDATE);
+				DM_ISM_EVENT_END_UPDATE);
 			mutex_unlock(&adev->dm.dc_lock);
 		}
 		return;
@@ -1706,7 +1706,7 @@ void amdgpu_dm_plane_handle_cursor_update(struct drm_plane *plane,
 		mutex_lock(&adev->dm.dc_lock);
 		amdgpu_dm_ism_commit_event(
 			&amdgpu_crtc->ism,
-			DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+			DM_ISM_EVENT_BEGIN_UPDATE);
 
 		if (!dc_stream_program_cursor_attributes(crtc_state->stream,
 							 &attributes))
@@ -1718,7 +1718,7 @@ void amdgpu_dm_plane_handle_cursor_update(struct drm_plane *plane,
 
 		amdgpu_dm_ism_commit_event(
 			&amdgpu_crtc->ism,
-			DM_ISM_EVENT_END_CURSOR_UPDATE);
+			DM_ISM_EVENT_END_UPDATE);
 		mutex_unlock(&adev->dm.dc_lock);
 	}
 }
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
index 6c511298265a..9a6e7d436b65 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
@@ -46,7 +46,7 @@ static void dm_test_ism_next_state_running_begin_cursor(struct kunit *test)
 	bool ok;
 
 	ok = dm_ism_next_state(DM_ISM_STATE_FULL_POWER_RUNNING,
-			       DM_ISM_EVENT_BEGIN_CURSOR_UPDATE, &next);
+			       DM_ISM_EVENT_BEGIN_UPDATE, &next);
 	KUNIT_EXPECT_TRUE(test, ok);
 	KUNIT_EXPECT_EQ(test, (int)next, (int)DM_ISM_STATE_FULL_POWER_BUSY);
 }
@@ -82,7 +82,7 @@ static void dm_test_ism_next_state_busy_end_cursor(struct kunit *test)
 	bool ok;
 
 	ok = dm_ism_next_state(DM_ISM_STATE_FULL_POWER_BUSY,
-			       DM_ISM_EVENT_END_CURSOR_UPDATE, &next);
+			       DM_ISM_EVENT_END_UPDATE, &next);
 	KUNIT_EXPECT_TRUE(test, ok);
 	KUNIT_EXPECT_EQ(test, (int)next, (int)DM_ISM_STATE_FULL_POWER_RUNNING);
 }
@@ -106,7 +106,7 @@ static void dm_test_ism_next_state_hyst_wait_begin_cursor(struct kunit *test)
 	bool ok;
 
 	ok = dm_ism_next_state(DM_ISM_STATE_HYSTERESIS_WAITING,
-			       DM_ISM_EVENT_BEGIN_CURSOR_UPDATE, &next);
+			       DM_ISM_EVENT_BEGIN_UPDATE, &next);
 	KUNIT_EXPECT_TRUE(test, ok);
 	KUNIT_EXPECT_EQ(test, (int)next, (int)DM_ISM_STATE_HYSTERESIS_BUSY);
 }
@@ -152,7 +152,7 @@ static void dm_test_ism_next_state_hyst_busy_end_cursor(struct kunit *test)
 	bool ok;
 
 	ok = dm_ism_next_state(DM_ISM_STATE_HYSTERESIS_BUSY,
-			       DM_ISM_EVENT_END_CURSOR_UPDATE, &next);
+			       DM_ISM_EVENT_END_UPDATE, &next);
 	KUNIT_EXPECT_TRUE(test, ok);
 	KUNIT_EXPECT_EQ(test, (int)next, (int)DM_ISM_STATE_HYSTERESIS_WAITING);
 }
@@ -176,7 +176,7 @@ static void dm_test_ism_next_state_opt_idle_begin_cursor(struct kunit *test)
 	bool ok;
 
 	ok = dm_ism_next_state(DM_ISM_STATE_OPTIMIZED_IDLE,
-			       DM_ISM_EVENT_BEGIN_CURSOR_UPDATE, &next);
+			       DM_ISM_EVENT_BEGIN_UPDATE, &next);
 	KUNIT_EXPECT_TRUE(test, ok);
 	KUNIT_EXPECT_EQ(test, (int)next, (int)DM_ISM_STATE_HYSTERESIS_BUSY);
 }
@@ -222,7 +222,7 @@ static void dm_test_ism_next_state_opt_idle_sso_cursor(struct kunit *test)
 	bool ok;
 
 	ok = dm_ism_next_state(DM_ISM_STATE_OPTIMIZED_IDLE_SSO,
-			       DM_ISM_EVENT_BEGIN_CURSOR_UPDATE, &next);
+			       DM_ISM_EVENT_BEGIN_UPDATE, &next);
 	KUNIT_EXPECT_TRUE(test, ok);
 	KUNIT_EXPECT_EQ(test, (int)next, (int)DM_ISM_STATE_HYSTERESIS_BUSY);
 }
@@ -918,7 +918,7 @@ static void dm_test_ism_commit_event_no_state(struct kunit *test)
 
 	guard(mutex)(&adev->dm.dc_lock);
 	amdgpu_dm_ism_commit_event(&acrtc->ism,
-				   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+				   DM_ISM_EVENT_BEGIN_UPDATE);
 
 	KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 			(int)DM_ISM_STATE_FULL_POWER_RUNNING);
@@ -950,12 +950,12 @@ static void dm_test_ism_commit_event_cursor_transition(struct kunit *test)
 
 	guard(mutex)(&adev->dm.dc_lock);
 	amdgpu_dm_ism_commit_event(&acrtc->ism,
-				   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+				   DM_ISM_EVENT_BEGIN_UPDATE);
 	KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 			(int)DM_ISM_STATE_FULL_POWER_BUSY);
 
 	amdgpu_dm_ism_commit_event(&acrtc->ism,
-				   DM_ISM_EVENT_END_CURSOR_UPDATE);
+				   DM_ISM_EVENT_END_UPDATE);
 	KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 			(int)DM_ISM_STATE_FULL_POWER_RUNNING);
 
@@ -1123,7 +1123,7 @@ static void dm_test_ism_dispatch_hysteresis_schedule_and_cancel(struct kunit *te
 
 		/* Cursor update cancels the pending worker (prev-state arm). */
 		amdgpu_dm_ism_commit_event(&acrtc->ism,
-					   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+					   DM_ISM_EVENT_BEGIN_UPDATE);
 		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 				(int)DM_ISM_STATE_HYSTERESIS_BUSY);
 	}
@@ -1420,7 +1420,7 @@ static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct kunit *test)
 		adev->dm.dc->idle_optimizations_allowed = true;
 
 		amdgpu_dm_ism_commit_event(&acrtc->ism,
-					   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+					   DM_ISM_EVENT_BEGIN_UPDATE);
 		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 				(int)DM_ISM_STATE_HYSTERESIS_BUSY);
 		KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
@@ -1428,7 +1428,7 @@ static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct kunit *test)
 		KUNIT_EXPECT_FALSE(test, adev->dm.dc->idle_optimizations_allowed);
 
 		amdgpu_dm_ism_commit_event(&acrtc->ism,
-					   DM_ISM_EVENT_END_CURSOR_UPDATE);
+					   DM_ISM_EVENT_END_UPDATE);
 		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 				(int)DM_ISM_STATE_HYSTERESIS_WAITING);
 		KUNIT_EXPECT_TRUE(test, delayed_work_pending(&acrtc->ism.delayed_work));
@@ -1468,11 +1468,11 @@ static void dm_test_ism_cursor_in_full_power_leaves_idle(struct kunit *test)
 
 	scoped_guard(mutex, &adev->dm.dc_lock) {
 		amdgpu_dm_ism_commit_event(&acrtc->ism,
-					   DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
+					   DM_ISM_EVENT_BEGIN_UPDATE);
 		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 				(int)DM_ISM_STATE_FULL_POWER_BUSY);
 		amdgpu_dm_ism_commit_event(&acrtc->ism,
-					   DM_ISM_EVENT_END_CURSOR_UPDATE);
+					   DM_ISM_EVENT_END_UPDATE);
 		KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
 				(int)DM_ISM_STATE_FULL_POWER_RUNNING);
 
-- 
2.53.0

