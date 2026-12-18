Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D3F606A33C
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 23:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=r7GND+qx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF8B1113B56;
	Fri, 18 Dec 2026 23:23:50 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013021.outbound.protection.outlook.com
 [40.93.201.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EA0910F2EF
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 23:23:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yXtskjvoag2MqqTtHb3FArmZKwlGQpp3Nbo/Yv3thTOUcFR1XdNBykLPQMc0JSEVfXqLya3PQry5BmMM30xqdkDh/g/5BvDxA1737bIx2VFhWWeUJRDP4HJgcOEZEqqzbDecoE08cQsNEshyqIUvKCkN8snWKYcYubEZ+wlC3NHxPaOnPCe61N0o7ck+v4JJm3MZkP149Q+SRIgIqvdEpOPnbHRXzQeQ63hyEXXGqNDHOo5d0o4DtsYQ+4BVTdEyHgfTszuGK/4t0CHtjnKGt9Ak1PEtl3n9N1aUjxfO+JY216i00GDE563cj9GvvA4g0tOv2RWhQkQvp9dzZEuxcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FDiUGHq+gZNQnXVCflAM9ww8zoKPNbMWfnDmtzNJnoE=;
 b=HM7JqEWBsQGcWRaes1A00E9k/er45NdEhmMQ/NJmUwRHkcQBYCQ126FfGU32997WwveYYAv9Lgr8ZI/kULNkScIW/Z7MpkJG99EScjHd7H4sIiGSvmpIlsywghgKaJagONlqdAGzpjBq3nV6eWPediBTTyO1/83+b8i3n6h1DOhlpgFvybqGGqs3hUZpqzxMsIGxYvM0JDI0GtQgIdvNP04gh3JGPJV+NMcg6cn7U5yYHnyg86xnT4E0lLtE4EKrzwve4mRq+trm/bddYxX8ndGsE6dYNxcQqb6e9E327r+ZPd2xfq2g8TuGGiL0ATVRwRzzjpW1Bk31mVzVcx1WkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FDiUGHq+gZNQnXVCflAM9ww8zoKPNbMWfnDmtzNJnoE=;
 b=r7GND+qxHjKRJ2atmgT+XJ3P/yIbtsPxh3lqwkpN8ja67v6gi7htZlKqPUHA/2hlN6/5fKWvgs+ovG3swq0TQXTgF0+SDiJ72n8tySShnzQsrM9FA0Zo2ViQfIeMM4oBU5OoCvd1xs2odu6S9nBSlvPJJMiO4OGX5Ut2elkfnh0=
Received: from CY8PR19CA0018.namprd19.prod.outlook.com (2603:10b6:930:44::15)
 by BY5PR12MB4083.namprd12.prod.outlook.com (2603:10b6:a03:20d::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 23:23:37 +0000
Received: from CY5PEPF00000E85.namprd05.prod.outlook.com
 (2603:10b6:930:44:cafe::84) by CY8PR19CA0018.outlook.office365.com
 (2603:10b6:930:44::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 23:23:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E85.mail.protection.outlook.com (10.167.247.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 23:23:37 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 17:23:35 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v16 02/11] drm/amd/pm: add NVE slice helpers for SMU 15.0
Date: Fri, 18 Dec 2026 18:23:12 -0500
Message-ID: <20261218232321.120056-3-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218232321.120056-1-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E85:EE_|BY5PR12MB4083:EE_
X-MS-Office365-Filtering-Correlation-Id: 852112fb-88b9-449a-f26f-08df5d5df186
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|82310400026|36860700016|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 94gj+hR2xoTB7SxM0Q7rPiHthefPLIQVe/PWdM1oJ+lu72A2MVnFz6JlKrRNJYyy8q9dRz/gLQ02miZdgW5Xp3U9RjL7QIj/jkS2sTyUWdTUvjHYObMEigyXmKH2dhSLDoqBYm3RM27O2YCfP1ddlhuLk1zyrR5GqvIdE/FNxAa4afVAVhWEJxORJgYl23FFpzvGMBzcFUBvYjSyh3FivDiqGZzWtZeqjnJAxosLaWZQyYOlzNPosHW02M4MmTAVGjRLcIhiEGUl34Y76KWdgBXNOIN8pMlAhNOHppeB4+z2maQfD85OzIieSgBdYZxqYg4ghNWav05l7oi93qR7P0XzumhThiA6xPLhr4hhPNzdchvuRmrNcnvW6KNsQ0S9mvyf2/VeFKZb3HyxR0NMEGzsmKSdhZdkI9fApU9WtBfw/vzU9Gf1Ow7GFIqLuq03iDjXMXDVj6/sGrR0A/qzeSpLQ5JhEP0D7iyfWvkGNQd9L4tswI0wJYgKR8s9yVfjH3mFStfj40iqRvlAz6CVaPryw9wxDDa4atKAJkAwmiFe7eDjB3l1yjWH9Tt+cCOIqxe9XyOjlTYrThNR+laxm+P+hAaHtFL1U7wDaDFuK7HzwekgVFqYGyNtvhIqTEvyUhnSznCnG24pbUGgQcA4YTwLFAtMzKTqNzlIi9BaUk+TIF89wpIrW1ASv9gCuo+z6XWeHcDcDVSjJ4c/JA9PWQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(82310400026)(36860700016)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mySUxLEErpiVtysJfqOnjOS6qSYR29rRdVp8bBOZOYyZVLPPOLoTdtywWwHCvvmCKWTtrZesBIvp91LAV9aZNaFWyWI5Cep0rU9nxopZ421lFz32FNj0uJGBjuZ48oBKktDUYe9GJKnWKoITEkGV27oduF+Jy6OcuTn42g0q8L2Q3HbzIVhU7JDWZohEoVg0c493H2Oz8yiyYpUK/gcvrSqIH9IYuoVfyGjvehSOimgGX2ftTE/4CSeaLFnA4kXexFk1O5fjtEOnlB8+w0wi7VMftuhRtW+JpisJbCSyrrlerxoE71yvTRDHlYkTJOAc96pRCgpRjhnY090i1+9KLYzLS+vIAK/SGpZfC6OG/z7+gN9K9EEq/xZxthZzjCmy4/PPD41gw9wvydxMYIlizZaO0X1grc06jCMHn/YVnOdgRrVackUg8ByYKHhlPK9C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:23:37.4487 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 852112fb-88b9-449a-f26f-08df5d5df186
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E85.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4083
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SMU 15.0 helpers for the NVE slices: build the NVE clock tables
from the PMFW clock table, send TurnOnNve and TurnOffNve, and set the
soft min and max clock of a slice. An SMU version passes its slice
mapping and its soft limit callbacks to the helpers.

Add the NVE messages, the NVE clock types and the NVE DPM feature to
smu_types.h.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v16:
- new patch: the SMU 15.0 part of the v15 patch 1, from Lijo's review.
  The NVE data (slice map, start clocks, clock tables, soft limits and
  their callbacks) is in smu_15_0_dpm_context; the clock level write
  and the limit reset are helpers that the SMU code calls from its own
  force_clk_levels and set_performance_level; the limit is sent again
  after the turn-on in smu_v15_0_set_nve_slices()
- the helpers take no lock: the callers run under pm.mutex, or in the
  IP block order
v14:
- no mutex for the clock level read; the helpers that need the mutex
  say so, and smu_v15_0_nve_apply_soft_freq() asserts it
v12:
- a slice whose PMFW clock table has a 0 MHz level gets no clock
  levels, and a slice with no levels gets no soft limit, so no
  0 MHz soft limit reaches PMFW
v11:
- a failed clock level write restores the limits from before the write,
  and warns when that also fails
- refuse a 0 MHz level
- drop the user limit, with one warning, when it fails at turn-on
- warn when the unclamp fails at the exit from manual mode
- no NVE clock levels when PMFW has NVE DPM off, so writes fail

 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |  12 +-
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h  |  28 ++
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    | 255 ++++++++++++++++++
 3 files changed, 293 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
index 31b4ef025351..9e3edd8c5862 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
@@ -307,7 +307,11 @@
 	__SMU_DUMMY_MAP(SetSoftMinGl2clk), \
 	__SMU_DUMMY_MAP(GetSystemMetricsVersion), \
 	__SMU_DUMMY_MAP(SetNpmLimit), \
-	__SMU_DUMMY_MAP(PrepareNodeForUnload),
+	__SMU_DUMMY_MAP(PrepareNodeForUnload), \
+	__SMU_DUMMY_MAP(TurnOnNve), \
+	__SMU_DUMMY_MAP(TurnOffNve), \
+	__SMU_DUMMY_MAP(SetSoftMinNve), \
+	__SMU_DUMMY_MAP(SetSoftMaxNve),
 
 #undef __SMU_DUMMY_MAP
 #define __SMU_DUMMY_MAP(type)	SMU_MSG_##type
@@ -336,6 +340,9 @@ enum smu_clk_type {
 	SMU_LCLK,
 	SMU_ISPICLK,
 	SMU_ISPXCLK,
+	SMU_NVECLK1,
+	SMU_NVECLK2,
+	SMU_NVECLK3,
 	SMU_OD_CCLK,
 	SMU_OD_SCLK,
 	SMU_OD_MCLK,
@@ -497,7 +504,8 @@ enum smu_clk_type {
        __SMU_DUMMY_MAP(DS_DXIOCLK),				\
        __SMU_DUMMY_MAP(DS_GL2CLK),				\
        __SMU_DUMMY_MAP(DPM_GL2CLK),				\
-       __SMU_DUMMY_MAP(HROM_EN),
+       __SMU_DUMMY_MAP(HROM_EN),				\
+       __SMU_DUMMY_MAP(DPM_NVE),
 
 #undef __SMU_DUMMY_MAP
 #define __SMU_DUMMY_MAP(feature)	SMU_FEATURE_##feature##_BIT
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
index f443000ba657..1c306ab04b90 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_v15_0.h
@@ -84,6 +84,16 @@ struct smu_15_0_dpm_tables {
 	struct smu_dpm_table        gl2_table;
 };
 
+struct smu_15_0_nve {
+	uint8_t slot[SMU_NVE_MAX_SLICES];	/* logical slice -> PMFW clock index */
+	uint32_t start_mhz[SMU_NVE_MAX_SLICES];
+	struct smu_dpm_table table[SMU_NVE_MAX_SLICES];
+	uint32_t soft_min_mhz[SMU_NVE_MAX_SLICES];	/* 0 = no limit */
+	uint32_t soft_max_mhz[SMU_NVE_MAX_SLICES];	/* 0 = no limit */
+	int (*set_soft_min)(struct smu_context *smu, int slice, uint32_t mhz);
+	int (*set_soft_max)(struct smu_context *smu, int slice, uint32_t mhz);
+};
+
 struct smu_15_0_dpm_context {
 	struct smu_15_0_dpm_tables  dpm_tables;
 	uint32_t                    workload_policy_mask;
@@ -91,6 +101,7 @@ struct smu_15_0_dpm_context {
 	uint64_t                    caps;
 	bool			    node_unload;
 	uint32_t		    board_volt;
+	struct smu_15_0_nve	    nve;
 };
 
 enum smu_15_0_power_state {
@@ -216,5 +227,22 @@ int smu_v15_0_enable_thermal_alert(struct smu_context *smu);
 
 int smu_v15_0_disable_thermal_alert(struct smu_context *smu);
 
+void smu_v15_0_init_nve_slices(struct smu_context *smu,
+			       const uint32_t * const clk[SMU_NVE_MAX_SLICES],
+			       const uint8_t lvl[SMU_NVE_MAX_SLICES],
+			       uint8_t max_lvl,
+			       const uint8_t slot[SMU_NVE_MAX_SLICES]);
+
+int smu_v15_0_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on);
+
+int smu_v15_0_set_nve_soft_min(struct smu_context *smu, int slice, uint32_t mhz);
+int smu_v15_0_set_nve_soft_max(struct smu_context *smu, int slice, uint32_t mhz);
+
+struct smu_dpm_table *smu_v15_0_nve_clk_table(struct smu_context *smu,
+					      enum smu_clk_type clk_type);
+int smu_v15_0_nve_force_clk_levels(struct smu_context *smu,
+				   enum smu_clk_type clk_type, uint32_t mask);
+void smu_v15_0_nve_reset_clk_limits(struct smu_context *smu);
+
 #endif
 #endif
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
index e7a74b732639..8997979d46e5 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
@@ -1508,3 +1508,258 @@ int smu_v15_0_disable_thermal_alert(struct smu_context *smu)
 
 	return amdgpu_irq_put(smu->adev, &smu->irq_source, 0);
 }
+
+static struct smu_15_0_nve *smu_v15_0_nve(struct smu_context *smu)
+{
+	struct smu_15_0_dpm_context *dpm_ctx = smu->smu_dpm.dpm_context;
+
+	return dpm_ctx ? &dpm_ctx->nve : NULL;
+}
+
+/* @clk and @lvl are in PMFW clock order. */
+void smu_v15_0_init_nve_slices(struct smu_context *smu,
+			       const uint32_t * const clk[SMU_NVE_MAX_SLICES],
+			       const uint8_t lvl[SMU_NVE_MAX_SLICES],
+			       uint8_t max_lvl,
+			       const uint8_t slot[SMU_NVE_MAX_SLICES])
+{
+	struct smu_15_0_nve *nve = smu_v15_0_nve(smu);
+	bool nve_dpm = smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT);
+	int i, j;
+
+	if (!nve)
+		return;
+
+	for (i = 0; i < SMU_NVE_MAX_SLICES; i++) {
+		struct smu_dpm_table *table = &nve->table[i];
+		uint8_t s = slot[i];
+
+		nve->slot[i] = s;
+		nve->start_mhz[i] = 0;
+		memset(table, 0, sizeof(*table));
+		if (!lvl[s] || lvl[s] > max_lvl || lvl[s] > SMU_MAX_DPM_LEVELS)
+			continue;
+
+		nve->start_mhz[i] = clk[s][lvl[s] - 1];
+		if (!nve_dpm)
+			continue;
+		table->clk_type = SMU_NVECLK1 + s;
+		table->count = lvl[s];
+		for (j = 0; j < lvl[s]; j++) {
+			/* Do not use a table that has a 0 MHz level. */
+			if (!clk[s][j]) {
+				memset(table, 0, sizeof(*table));
+				break;
+			}
+			table->dpm_levels[j].value = clk[s][j];
+			table->dpm_levels[j].enabled = true;
+		}
+	}
+}
+
+int smu_v15_0_set_nve_soft_min(struct smu_context *smu, int slice, uint32_t mhz)
+{
+	uint32_t clk = smu_v15_0_nve(smu)->slot[slice];
+	int ret;
+
+	if (!smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT))
+		return -EOPNOTSUPP;
+
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMinNve,
+					      (clk << 16) | (mhz & 0xffff), NULL);
+	dev_dbg(smu->adev->dev, "NVE slice %d soft min %u MHz: %d\n", slice, mhz, ret);
+
+	return ret;
+}
+
+int smu_v15_0_set_nve_soft_max(struct smu_context *smu, int slice, uint32_t mhz)
+{
+	uint32_t clk = smu_v15_0_nve(smu)->slot[slice];
+	int ret;
+
+	if (!smu_cmn_feature_is_enabled(smu, SMU_FEATURE_DPM_NVE_BIT))
+		return -EOPNOTSUPP;
+
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_SetSoftMaxNve,
+					      (clk << 16) | (mhz & 0xffff), NULL);
+	dev_dbg(smu->adev->dev, "NVE slice %d soft max %u MHz: %d\n", slice, mhz, ret);
+
+	return ret;
+}
+
+/* Set the min to the lowest level, then the max, then the wanted min. */
+static int smu_v15_0_nve_set_soft_freq(struct smu_context *smu,
+				       struct smu_15_0_nve *nve, int slice,
+				       uint32_t min_mhz, uint32_t max_mhz)
+{
+	uint32_t lowest = nve->table[slice].dpm_levels[0].value;
+	int ret;
+
+	ret = nve->set_soft_min(smu, slice, lowest);
+	if (ret)
+		return ret;
+
+	ret = nve->set_soft_max(smu, slice, max_mhz);
+	if (ret || min_mhz == lowest)
+		return ret;
+
+	return nve->set_soft_min(smu, slice, min_mhz);
+}
+
+/* Send the cached limits of @slice, or its full range when it has none. */
+static int smu_v15_0_nve_apply_soft_freq(struct smu_context *smu,
+					 struct smu_15_0_nve *nve, int slice)
+{
+	struct smu_dpm_table *table = &nve->table[slice];
+
+	if (!table->count)
+		return 0;
+	if (nve->soft_max_mhz[slice])
+		return smu_v15_0_nve_set_soft_freq(smu, nve, slice,
+						   nve->soft_min_mhz[slice],
+						   nve->soft_max_mhz[slice]);
+
+	return smu_v15_0_nve_set_soft_freq(smu, nve, slice,
+					   table->dpm_levels[0].value,
+					   table->dpm_levels[table->count - 1].value);
+}
+
+int smu_v15_0_set_nve_slices(struct smu_context *smu, uint32_t mask, bool on)
+{
+	struct smu_15_0_nve *nve = smu_v15_0_nve(smu);
+	uint32_t pmfw_mask = 0, arg[SMU_NVE_MAX_SLICES] = {};
+	int i, ret;
+
+	if (!nve || !memchr_inv(nve->start_mhz, 0, sizeof(nve->start_mhz)))
+		return -EOPNOTSUPP;
+
+	for (i = 0; i < SMU_NVE_MAX_SLICES; i++) {
+		if (!(mask & BIT(i)))
+			continue;
+		if (on && !nve->start_mhz[i])
+			return -EINVAL;
+		pmfw_mask |= BIT(nve->slot[i]);
+		arg[nve->slot[i]] = nve->start_mhz[i];
+	}
+
+	if (!on) {
+		dev_dbg(smu->adev->dev, "TurnOffNve slices 0x%x PMFW mask 0x%x\n",
+			mask, pmfw_mask);
+		return smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_TurnOffNve,
+						       pmfw_mask, NULL);
+	}
+
+	dev_dbg(smu->adev->dev, "TurnOnNve slices 0x%x PMFW clocks %u/%u/%u MHz\n",
+		mask, arg[0], arg[1], arg[2]);
+	ret = smu_cmn_send_smc_msg_with_params(smu, SMU_MSG_TurnOnNve, arg,
+					       SMU_NVE_MAX_SLICES, NULL, 0);
+	if (ret)
+		return ret;
+
+	/* Send the saved limits again after the turn-on. */
+	for (i = 0; i < SMU_NVE_MAX_SLICES; i++) {
+		if (!(mask & BIT(i)) || !nve->soft_max_mhz[i])
+			continue;
+		if (smu_v15_0_nve_apply_soft_freq(smu, nve, i)) {
+			dev_warn(smu->adev->dev,
+				 "NVE slice %d: user clock limit dropped\n", i);
+			nve->soft_min_mhz[i] = 0;
+			nve->soft_max_mhz[i] = 0;
+			smu->user_dpm_profile.clk_mask[SMU_NVECLK1 + nve->slot[i]] = 0;
+			smu_v15_0_nve_apply_soft_freq(smu, nve, i);
+		}
+	}
+
+	return 0;
+}
+
+static int smu_v15_0_nve_clk_to_slice(const struct smu_15_0_nve *nve,
+				      enum smu_clk_type clk_type)
+{
+	int i;
+
+	if (clk_type < SMU_NVECLK1 || clk_type >= SMU_NVECLK1 + SMU_NVE_MAX_SLICES)
+		return -EINVAL;
+
+	for (i = 0; i < SMU_NVE_MAX_SLICES; i++)
+		if (nve->slot[i] == clk_type - SMU_NVECLK1)
+			return i;
+
+	return -EINVAL;
+}
+
+struct smu_dpm_table *smu_v15_0_nve_clk_table(struct smu_context *smu,
+					      enum smu_clk_type clk_type)
+{
+	struct smu_15_0_nve *nve = smu_v15_0_nve(smu);
+	int slice;
+
+	if (!nve)
+		return NULL;
+
+	slice = smu_v15_0_nve_clk_to_slice(nve, clk_type);
+
+	return slice < 0 ? NULL : &nve->table[slice];
+}
+
+int smu_v15_0_nve_force_clk_levels(struct smu_context *smu,
+				   enum smu_clk_type clk_type, uint32_t mask)
+{
+	struct smu_15_0_nve *nve = smu_v15_0_nve(smu);
+	struct smu_dpm_table *dpm_table;
+	uint32_t min_level = mask ? (ffs(mask) - 1) : 0;
+	uint32_t max_level = mask ? (fls(mask) - 1) : 0;
+	uint32_t min_mhz, max_mhz;
+	int slice, ret;
+
+	if (!nve || !nve->set_soft_min || !nve->set_soft_max)
+		return -EOPNOTSUPP;
+
+	slice = smu_v15_0_nve_clk_to_slice(nve, clk_type);
+	if (slice < 0)
+		return -EINVAL;
+	dpm_table = &nve->table[slice];
+	if (!dpm_table->count)
+		return -EOPNOTSUPP;
+	if (max_level >= dpm_table->count)
+		return -EINVAL;
+
+	min_mhz = dpm_table->dpm_levels[min_level].value;
+	max_mhz = dpm_table->dpm_levels[max_level].value;
+
+	if (smu->nve_slices.on & BIT(slice)) {
+		ret = smu_v15_0_nve_set_soft_freq(smu, nve, slice, min_mhz, max_mhz);
+		if (ret) {
+			/* Back to the limits from before this write. */
+			if (smu_v15_0_nve_apply_soft_freq(smu, nve, slice))
+				dev_warn(smu->adev->dev,
+					 "NVE slice %d: clock limits not restored\n", slice);
+			return ret;
+		}
+	}
+
+	nve->soft_min_mhz[slice] = min_mhz;
+	nve->soft_max_mhz[slice] = max_mhz;
+
+	return 0;
+}
+
+void smu_v15_0_nve_reset_clk_limits(struct smu_context *smu)
+{
+	struct smu_15_0_nve *nve = smu_v15_0_nve(smu);
+	int i;
+
+	if (!nve)
+		return;
+
+	for (i = 0; i < SMU_NVE_MAX_SLICES; i++) {
+		if (!nve->soft_max_mhz[i])
+			continue;
+		nve->soft_min_mhz[i] = 0;
+		nve->soft_max_mhz[i] = 0;
+		if ((smu->nve_slices.on & BIT(i)) &&
+		    smu_v15_0_nve_apply_soft_freq(smu, nve, i))
+			dev_warn(smu->adev->dev,
+				 "NVE slice %d: user clock limit not cleared\n", i);
+	}
+}
-- 
2.55.0.193.g27ea71069a

