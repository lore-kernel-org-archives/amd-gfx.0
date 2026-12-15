Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F975606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i3zRxZh7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D31D21122B9;
	Tue, 15 Dec 2026 21:16:34 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012039.outbound.protection.outlook.com [52.101.48.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18F1F1122B9
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:16:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Asmm0ZWwKr1LnNMaDP9o+qy1CTxV5RhzGRJqGqwRqHb5MVNLur9HTWaxjan3QocQRR3+YSNORgVETBTipnmHEVuz8YOiActjqMM4wxYdF7+t8t6zdqE630/3+aeWHPRwhABvRvepitjiEXEHmllcCSIOsZjwhiXatDkXxyY3A4ohhAavL6yv96uJuNkwJpxNCWQYbDEbfOGWcj3m+FF3yv3NHOo0BkR0Jelp1Wmi05SI9bhxJakec+U/Oq3NLcD7Ma01ZR1hrIqUFRyuqkWzGeZzYmbCyaJivQqTZEfyzbt7rUInoifZGH88d1PENskISIPCyukqNHQhcKMWtbl/Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEVtwGyLmimyumBqmcfJFMRjXJPvEQy4xCaKSe4rk/w=;
 b=JxCzB9NZnfxHiMb9U1lk0c5znUfXC6xnNNcdWf/mObjm7Juyk8dnzHO+UK3qad6WY5kOczklK0YChWLcKWEMloRhrbPpsC7HX+JLkbiHaG3TD2MmqQ2uD9M4Q3KZeQBd9lfvWn3OBjHSC0RPQEGNVqcdYt+YMeSKW7HXaeXi7HADhW4txuh+tLBmt2CdDjjJGRKwM9krXc5du4j8J7A0G+b8welP71+3hEgcok7KDwl47FUdrlFK3agZt2uW17Ld8u6dE2hZgr3SxYCY/kDm4HdEFWAtFgJK7mUiQeI2Pv0mTC5tuCsmy/Q5DynRkrgcr/v/ZuZjQ0vzjWTPM+jkEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VEVtwGyLmimyumBqmcfJFMRjXJPvEQy4xCaKSe4rk/w=;
 b=i3zRxZh7ajJ08W9xYFUeylfzxEjicmrus2sLV+HzYSI1y2LlrPTE2DoBG39RHpyKt9ck1fhfdMbUYs2AbD7D45VUzDL16mHn/giE4UbgofQtmKMGoco7EH+tZWjDMC2wsTci3pQIvzx1nFB14ovHZ5e2ceT+7TYsmRWuPEOnKCk=
Received: from CH5PR02CA0002.namprd02.prod.outlook.com (2603:10b6:610:1ed::14)
 by IA1PR12MB6188.namprd12.prod.outlook.com (2603:10b6:208:3e4::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Tue, 15 Dec
 2026 21:16:22 +0000
Received: from CH01EPF000BE946.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::7e) by CH5PR02CA0002.outlook.office365.com
 (2603:10b6:610:1ed::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:16:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE946.mail.protection.outlook.com (10.167.244.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:16:21 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:16:20 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Austin Zheng <Austin.Zheng@amd.com>, Dillon Varone
 <dillon.varone@amd.com>
Subject: [PATCH 06/29] drm/amd/display: Update Reporting Of P-state Support
 For Mandatory P-states
Date: Tue, 15 Dec 2026 16:14:59 -0500
Message-ID: <6da969af029672fb2b8fedd3c9edcb95c68bffe3.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE946:EE_|IA1PR12MB6188:EE_
X-MS-Office365-Filtering-Correlation-Id: eda923ee-aecb-4420-4806-08df5af0ab12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|18002099003|22082099003|10067099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: tPZlhbVTzsudgl2a+tURSDKKiM8rl9A5a7mj3X7ijKqagkQKtgDUMvbQGQYsT8Wvz535aEj7f45weLyomSQFq4xCzfDQNyUBl8jqBD4u9muvodbLvbrElKqV5P0mg9V5ZefvtnwyUQD+5hfD7pqaopUp+VHJvl3voTkyiKODNvm9ttGdvYI8+YzUKFkUj77JmlJws2XOjrTdj12eJytIVMLHxZC57IlfV8OZRi+dghtpiJpIjAK6obflCQpJijNj6HLa0w8scIRsMGgJfx8I51B2xHrQUazBF2JJ4fM2fPjgC7eA+YTcDTTDnTkjf1LscsQanYDpupJ08EM/84pRVILmH5vyyhUaUrgNe3KsKsHhITNDJyzUpjtutz50gqGA9lZD5XOGzdvj0YccHTbUFeHKzU6EGP8zsI29cT1DGrm+PAv45yikNXsSBinfBKOu0i41/nNSEY1AhFcGq/qXX2fDQ9Ask7XU2eti+9RjlUt5g47NkD1VNYYJsgocV5PQVkDhl+wYO6zHvaLawXgVcYKCuxdb6PYNQlLQnSMhn7GrcLfI5IhbYZR7rOi2buPAC65xCcAOC3uONj/PBwlnKhQQ/eR++SzveWoWN5/faRUvmtzETICqS9RtVJ1XjAUJhPCngp3z+pVCnJkv8pVVg385IfO7WMBuZRRawqOF/uSp0/Hu1GoBgIV4eu6GNx+y9BQldWe+iTYGkW6B4nVW6Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wKQ2p4DEsh51qka36bN9L+jeHw5P5PuywU4+y5IpOiyF3znFZAckZx60SCLst/WgU8JtFrz1JjFMJRr8zRGG+QlrghLPQvziub1aamHFGnbPI8zx8AvqZxHR4IEnMOHc6QcClMnYKGQatM4OezaaT/zpchltBAI/H17DyTmwPX62Qgd6BjiCDstSkXa7h01dqNalV7T/eHVTuiakfaHcCl6BU6asyKkG9taDSbgqk7mP2PrUFgCXiwcqO11+doX0G67jkRNVIAS2N47JqobdSPONSl5W/p/Y9XW9hUAvxnYhFIt075md2x33D6bCo/I57zDzY4aGrM3SJWoBU2b/TcJZk7YKgTtYfe4cHPZqnanGSpSMRR6+U/ciWKPavxZATcJmxhDGGof/u2J7LUAxYGi75f2f9nl9Qqv4aXXsDUY6RViZZ8D8I71Icv/gHEtF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:16:21.8103 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eda923ee-aecb-4420-4806-08df5af0ab12
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE946.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6188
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

From: Austin Zheng <Austin.Zheng@amd.com>

[Why/How]
FCLK/PPT/Temp_read pstate optimizer (i.e. mandatory pstate optimizer)
should properly report the which pstate is supported.
In the case of UCLK, the optimizer's check will ensure UCLK pstate is
supported with vactive.

Cc: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Austin Zheng <Austin.Zheng@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c | 46 +++++++++++++++----
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c
index 2d62460c69e9..df8546089118 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c
@@ -402,6 +402,42 @@ static bool dcn6_is_pstate_schedulable(
 	return schedulable;
 }
 
+// Mark pstate type as supported and return true if worksheet was modified. (i.e. support was changed from false -> true)
+static bool dml2_pmo_dcn6_stage_optimizer_fclk_ppt_temp_read_pstate_mark_pstate_type_supported(struct dml2_optimization_worksheet *worksheet)
+{
+	bool modified = false;
+
+	for (unsigned int i = 0; i < worksheet->fclk_ppt_temp_read_pstate.num_pstate_types; i++) {
+		enum dml2_pstate_type pstate_type = worksheet->fclk_ppt_temp_read_pstate.pstate_type_list[i];
+
+		switch (pstate_type) {
+		case dml2_pstate_type_fclk:
+			modified |= !worksheet->cur.config.fclk_pstate_support;
+			worksheet->cur.config.fclk_pstate_support = true;
+			break;
+		case dml2_pstate_type_ppt:
+		case dml2_pstate_type_temp_read:
+		case dml2_pstate_type_dummy_pstate: //dummy pstate should be treated similarly to temp_read
+			modified |= !worksheet->cur.config.ppt_temp_read_support;
+			worksheet->cur.config.ppt_temp_read_support = true;
+			break;
+		case dml2_pstate_type_uclk:
+			modified |= !worksheet->cur.config.uclk_pstate_support;
+			worksheet->cur.config.uclk_pstate_support = true;
+			worksheet->cur.unvalidated_change.bits.uclk_pstate_method = true;
+			for (unsigned int plane_index = 0; plane_index < worksheet->orig_dispcfg->num_planes; plane_index++) {
+				worksheet->cur.config.uclk_pstate_switch_modes[plane_index] = dml2_pstate_method_vactive;
+			}
+			break;
+		case dml2_pstate_type_count:
+		default:
+			// unhandled cases should not update worksheet
+			break;
+		}
+	}
+	return modified;
+}
+
 static bool dcn6_update_worksheet_for_pstate_admissibility(struct dml2_optimization_worksheet *worksheet,
 		struct dml2_stage_optimizer_fclk_ppt_temp_read_pstate_optimize_locals *l,
 		enum dml2_pstate_type pstate_type)
@@ -538,14 +574,6 @@ static bool dcn6_update_worksheet_for_pstate_admissibility(struct dml2_optimizat
 		}
 	}
 
-	if (!worksheet->cur.config.fclk_pstate_support
-			|| !worksheet->cur.config.ppt_temp_read_support) {
-		worksheet->cur.config.fclk_pstate_support = true;
-		worksheet->cur.config.ppt_temp_read_support = true;
-		worksheet->cur.unvalidated_change.bits.uclk_pstate_method = true;
-		unvalidated_changes = true;
-	}
-
 	return unvalidated_changes;
 }
 
@@ -1855,6 +1883,8 @@ static bool dml2_pmo_dcn6_stage_optimizer_fclk_ppt_temp_read_pstate_optimize_nex
 		}
 	}
 
+	modified |= dml2_pmo_dcn6_stage_optimizer_fclk_ppt_temp_read_pstate_mark_pstate_type_supported(worksheet);
+
 	worksheet->fclk_ppt_temp_read_pstate.index++;
 
 exit:
-- 
2.53.0

