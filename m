Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0B0606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g7EpZcIO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B416210FCDE;
	Tue,  1 Dec 2026 20:27:05 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012022.outbound.protection.outlook.com [40.107.209.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E09510FCDE
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YMPxSWzPVvClOVCPnU5+f2L2q3hKjfPK+OcEsR4CrMfMW893HHIPplgtrvkIz5Ztz8qmaB84eLGoSIzlDghGSb42MQJj9o1L7u23z1R91OUijY7b+3r/Dc0PUZMsdxaHXnUqGtHqPp+WEdPyyK0jvbI+G6Bao0/QqaDbFG4jEjLJ1iPA4Ig+7M9vWrounJpTndww9rCFL4E6vTzdBrZmeZzIj0931KX9f105hCH4NvX4Dol72WY/BWGbJGK0+daZD2tXjo2/Knt5Oc8zQyXQuq9zLFuA4oB1DsxupeK5zm5wNI/Yd+ri7ePYblfvvTdqEjFxfJ1NG4yOHEHaIMUnIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j8N2d/PBcNJ5w1WWS1wCUfZP4ucaIq0ughfr6V6UtyY=;
 b=Yy7fcJskPQAOvRxbrO53do97bLjM36AfQuNrNEdP/+3wjZSerwoNzxLRx2TTXK6z58R+nQS79SY8jXSYpuPYdeV6yQsAHV0MuBYtXAG8p52h6d51UWQlMb7HWDAoigQ01PWUiiyANZxx9hqlLKpDRJOTQhKfGiAslilDkD9jmrjoQLcMILxNsOq2vAabseq4XUtEKzpEI2/cP6HhPrjCQFT2Zv/FUualSlvlWdGELQCboqP56C2g+sVmagBdfOeRDxjWDWKIzVMuJVUwFvlJI508Faw/KNhDQ/WXimqG0gkfZu/PUBQg+oQOaiWTkqfdUj9lSkN61XgoDGOzZ8/GuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j8N2d/PBcNJ5w1WWS1wCUfZP4ucaIq0ughfr6V6UtyY=;
 b=g7EpZcIOKaExKjkj1iH83fdsuD6P5er1VhNbtl4q7SZyc9ujREZ/S75ibrjx7x8GWOVX56I39Z0gzwkpWntGFyfWJKAFilFp98Hx4VIDakPIMGIxVa16IM4Qh15T3gw+nXjaqXB+QMzLODS2j2ghg3vb8YNPiRgcBv8W4mgeFk8=
Received: from CH0PR04CA0017.namprd04.prod.outlook.com (2603:10b6:610:76::22)
 by SJ1PR12MB6145.namprd12.prod.outlook.com (2603:10b6:a03:45c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:26:52 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::73) by CH0PR04CA0017.outlook.office365.com
 (2603:10b6:610:76::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:26:51 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:34 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Dillon Varone <Dillon.Varone@amd.com>, Austin Zheng
 <austin.zheng@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 20/30] drm/amd/display: Refactor Max VStartup calculations
 for DCN6
Date: Tue, 1 Dec 2026 15:22:54 -0500
Message-ID: <20261201202451.463794-22-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|SJ1PR12MB6145:EE_
X-MS-Office365-Filtering-Correlation-Id: 97dbabb2-e68a-45e7-5ae0-08df4fe96f21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|6133799003|18002099003|22082099003|3023799007|261021133027099003|261021130227099003|10067099003|11063799006|56012099006|5023799004|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261022113327099003|261026121527099003|261026130827099003|261026140227099003|261021135927099003|261009223027099003|261022115727099003|261021123027099003|261026135527099003;
X-Microsoft-Antispam-Message-Info: yWlbPiodWWCg/jVHl99QothQQkpRl7tYHN8EqfikVkoHno/VjNC+R5xlLF7nOeEBmBpv/RtjJ/YHnGVMz97yWZC1hCRxQJzvNY+wwF5COj+999pKNwh0oK4qeKrbq0SF7nHU4Du8AtxZ1paWESL9Fq6Z3A2fQo8l+hiTMHUZh75lNhrh5s1h3eEkVBvujCwCWtP5Zxo8P296tQ3VkTXB5zJDJeeUmG6NhT1YPAUtjGGjrKq8rGg+EEIRkUXhvAtYqmyvz6YjwMC91ci7wUl6cuvJNp3R6rlcUoRBGDYZkYK2PhOlNKzBm38gVeu+oOtd+oiTW8NrTNgr8V072/vTGL2huisoQeUF2hmjUTPY0LSAvi6KGFM7QwJcaZgm+CvwYO7UGuqsA5h2wddBRernZBVvecdZxmlueR4wt6pdrvKBWj4WECa7M2M7MZXdqGRYxApOVuv+1fHl6Cw/7OpkKd0FjtI/KXv170V3ruQ7Dj7t6F5RXCLwsf17vsUwzzwKRLlGMCfIPubL8ObxbgmmGCSIyCa9geKJHAlBxhy1QGVLpPA2wsPySbogQ85KMkB9sC2n4Lxy2Q+hyWdIFhQ2BCvLVbh2JEB3SKQbu9/NnK4wGC6viUKkC3QAwP223iS+bsFYEq9NZqq4sTQpNiHWOWhe/kCnDVGQYmFllmOFalYWbUJpPmcAiQICNFb4TLlK8Bp4STKotA3Dgy73jPsWVQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(6133799003)(18002099003)(22082099003)(3023799007)(261021133027099003)(261021130227099003)(10067099003)(11063799006)(56012099006)(5023799004)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026130827099003)(261026140227099003)(261021135927099003)(261009223027099003)(261022115727099003)(261021123027099003)(261026135527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OhFXdLL/8E3myvto015ePF5cOLFrXmT0wLSOjbKeH/8NxIJDFhuPutWzGmcbgVm9DuJkwNmTIB02hV0V9+76pw85bl9IakG8z8N9BSIS7SYKaK7H+fJUay/lZ9xoHC1076cvK5QbvZx/0q/zpuGo5HGLXgHsEsuApYS6R6XJ1UBsZ3bg3g6twi3HC+jx6yzcX7DYadYktpZ3j5GGQoYXDyMP7K8Zxz+n2DjfTyfbnwOzPf7eALwnaJufDyVGFJaqDCLK9u6QtPVuG8iRoKyuM/i245rTiWd+V3Z4MS8x3ICiXC5/WswmFmV8/Q0uOYz+vVXUIyMJsSNcO6d1QOGf0a4Lmi6GUu6K8e20pPjS7xX1xtWQp5jXi0wV5bikJuWY9w7yWW4vINyMwRyzaBb+gRhRRT8gCCnAEC3voi0mgzv7xjHQO25qf+CHUiA4n8+n
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:51.9571 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97dbabb2-e68a-45e7-5ae0-08df4fe96f21
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6145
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

From: Dillon Varone <Dillon.Varone@amd.com>

[WHY&HOW]
The limitation for alt-channel p-state was being applied incorrectly,
such that VStartup could become "dynamic" based on the variable SVP0 and
SVP1 sizes.  This is not allowed, as VStartup should only depend on
constants and the display timing.

This refactor pins the VStartup to depend on 2x the UCLK P-State
latency, and only if alt-channel P-state is supported for the IP.

Cc: Austin Zheng <austin.zheng@amd.com>
Signed-off-by: Dillon Varone <Dillon.Varone@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs.h |  4 ++--
 .../dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c  | 11 +++++++----
 .../dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.h  |  4 ++--
 .../src/dml2_core/dml2_core_dcn6_funcs_initialize.c   |  3 +++
 .../src/dml2_core/dml2_core_dcn6_funcs_mode_support.c |  5 +++--
 .../dml21/src/dml2_core/dml2_core_shared_types.h      |  1 +
 6 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs.h b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs.h
index 87252b658c16..f0d98bff5674 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs.h
@@ -14,11 +14,11 @@
 struct dml2_core_dcn6_calcs {
 	unsigned int (*calculate_max_vstartup)(
 			bool ptoi_supported,
+			bool alt_channel_supported,
 			unsigned int vblank_nom_default_us,
 			const struct dml2_timing_cfg *timing,
-			enum dml2_uclk_pstate_change_strategy pstate_strategy,
 			double write_back_delay_us,
-			unsigned int svp_lines);
+			double uclk_pstate_latency_us);
 	void (*calculate_alternate_params)(struct dml2_core_calcs_calculate_alternate_params *p);
 	void (*calculate_alternate_svp_lines)(struct dml2_core_calcs_calculate_alternate_svp_lines *p);
 	void (*calculate_flip_schedule)(
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
index 2ee50f8cf2f5..69439ec644e0 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
@@ -10,11 +10,11 @@
 
 unsigned int dcn6_calculate_max_vstartup(
 		bool ptoi_supported,
+		bool alt_channel_supported,
 		unsigned int vblank_nom_default_us,
 		const struct dml2_timing_cfg *timing,
-		enum dml2_uclk_pstate_change_strategy pstate_strategy,
 		double write_back_delay_us,
-		unsigned int svp_lines)
+		double uclk_pstate_latency_us)
 {
 	unsigned int vblank_size = 0;
 	unsigned int max_vstartup_lines = 0;
@@ -31,8 +31,11 @@ unsigned int dcn6_calculate_max_vstartup(
 	else
 		max_vstartup_lines = vblank_size - (unsigned int)math_max2(1.0, math_ceil2(write_back_delay_us / line_time_us, 1.0));
 
-	if (pstate_strategy == dml2_uclk_pstate_change_strategy_force_alternate)
-		max_vstartup_lines = (unsigned int)math_min2(max_vstartup_lines, svp_lines);
+	// alt-channel p-state requires limiting max_vstartup_lines to p-state x2
+	if (alt_channel_supported) {
+		max_vstartup_lines = (unsigned int)math_min2(max_vstartup_lines,
+				math_floor2(uclk_pstate_latency_us * 2.0 / line_time_us, 1.0));
+	}
 
 	max_vstartup_lines = (unsigned int)math_min2(max_vstartup_lines, __DML2_CALCS_MAX_VSTARTUP__);
 
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.h b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.h
index 41be61907e1a..fe4474c9eac7 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.h
@@ -8,11 +8,11 @@
 
 unsigned int dcn6_calculate_max_vstartup(
 	bool ptoi_supported,
+	bool alt_channel_supported,
 	unsigned int vblank_nom_default_us,
 	const struct dml2_timing_cfg *timing,
-	enum dml2_uclk_pstate_change_strategy pstate_strategy,
 	double write_back_delay_us,
-	unsigned int svp_lines);
+	double uclk_pstate_latency_us);
 void dcn6_calculate_alternate_params(struct dml2_core_calcs_calculate_alternate_params *p);
 void dcn6_calculate_alternate_svp_lines(struct dml2_core_calcs_calculate_alternate_svp_lines *p);
 void dcn6_calculate_alternate_lead_lines(struct dml2_core_calcs_calculate_alternate_lead_lines *p);
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c
index f20cee3c46fa..ddef5266785b 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c
@@ -156,6 +156,9 @@ bool dml2_core_dcn6_funcs_initialize(struct dml2_core_initialize_in_out *in_out)
 		patch_ip_params_with_ip_caps(&core->clean_me_up.mode_lib.ip, in_out->ip_caps);
 
 		core->clean_me_up.mode_lib.ip.imall_supported = false;
+
+		if (in_out->project_id == dml2_project_dcn6x_soc_var_a)
+			core->clean_me_up.mode_lib.ip.alt_channel_supported = true;
 	}
 
 	memcpy(&core->clean_me_up.mode_lib.ip_caps, in_out->ip_caps, sizeof(struct dml2_ip_capabilities));
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
index 290557d87b0d..d9b710baf66a 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
@@ -2397,6 +2397,7 @@ void dcn6_ms_calculate_max_vstartup(
 	struct dml2_core_internal_mode_support *outputs = states;
 	const struct dml2_display_cfg *display_cfg = ctx->display_cfg;
 	const struct dml2_core_ip_params *ip = ctx->ip;
+	const struct dml2_utm_soc_bb *soc_bb = ctx->soc_bb;
 	unsigned int k, stream_index;
 	const struct dml2_stream_parameters *stream;
 
@@ -2407,11 +2408,11 @@ void dcn6_ms_calculate_max_vstartup(
 		stream = &display_cfg->stream_descriptors[stream_index];
 		outputs->MaximumVStartup[k] = get_calcs(ctx)->calculate_max_vstartup(
 				ip->ptoi_supported,
+				ip->alt_channel_supported,
 				ip->vblank_nom_default_us,
 				&stream->timing,
-				display_cfg->plane_descriptors[k].overrides.uclk_pstate_change_strategy,
 				inputs->WritebackDelayTime[k],
-				inputs->svp0_dst_lines[stream_index] + inputs->svp1_dst_lines[stream_index]);
+				soc_bb->power_management_parameters.dram_clk_change_blackout_us);
 		outputs->MaxVStartupLines[k] = outputs->MaximumVStartup[k];
 	}
 	DML_LOG_VERBOSE("DML::%s: k=%u, MaximumVStartup = %u\n", __func__, k, outputs->MaximumVStartup[k]);
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_shared_types.h b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_shared_types.h
index dbc59c308762..567849453e3a 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_shared_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_shared_types.h
@@ -73,6 +73,7 @@ struct dml2_core_ip_params {
 	unsigned int max_num_dp2p0_streams;
 	bool dcc_supported;
 	bool ptoi_supported;
+	bool alt_channel_supported;
 	double writeback_max_hscl_ratio;
 	double writeback_max_vscl_ratio;
 	double writeback_min_hscl_ratio;
-- 
2.56.1

