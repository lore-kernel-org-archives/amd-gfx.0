Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3201C606A336
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N/bDGu0U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0FF110FC2D;
	Tue,  1 Dec 2026 19:03:44 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012009.outbound.protection.outlook.com
 [40.93.195.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DB9110FC23
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JmmUadGMfDNNgxSBLf9nIeLSxRBYZXzHe2SLP8EobGqj12gEsoVW8rwrzqlZKvrJJpguI+wDPvtS5VMuUKm1mQT/HrH6Es4O8iOoelIbsUI3kZyOiqHeNyiFI2myoXyePAbeOh6WXl65Qe6FZjA1sQMJSSyhw2apoQc0m6RtkL7zLnMYb+O+7N/APDnPj6vaZfumfA29SOv9dZQnhK1B0xgQVMn59YMD7nA0PNKw6g7hMz1qTMFZLSOvVZJ82xAubXLaDW84gS1GEy1xAZho1BrMqpRTNK1u+tNlt1Gdwrpg6X9mwtBlwQ4WkFVEdaF1DP8m9MzkGd8VJtCi28KHYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p5y220q3jiqAHFxucucPTj1gs0HsUqQUr6svQKcmGmg=;
 b=Jo2X9RPkI+/DJiZQLNhjaFlv3ZgL2ErEIvEyDLI8Wt9GsayEP7QisnYxMFRFncztuIvf+rqCGkxmaywYCZcaO9hJ8QPOE5ykUAyEcDjkDwsQDZ4UI014TGj9TDbRs/oF0sJMJ4qiTkzeS5H80HScvbYVznwvNPDqSueO5hUkIvFF21y4nY/Zah6pSyIJAu88cOs5Z21ZWtxWHyst3+VAHpMKXIGqMWmngJMAQP52po/UvQ7DFHA/Mr9zLgrVowoEwo1wnUl1C25oKGYYwaG4NFTETnecS6Zg0NmaIRHd5Z51kpJcSX+sxAfWOJ4gq8vMsBibSME52uOO9l6EsrPAEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p5y220q3jiqAHFxucucPTj1gs0HsUqQUr6svQKcmGmg=;
 b=N/bDGu0U0wGqY6ES7XZsAl8leWGfbcB5ouZyVMkP8qzYC/zpQnLOr0i+eJFARZhNPfaf1RsAIZSE59ocSSavCfqTpj6+kgt4FFLNOCpOMIV1qCPTQzyqCa3vFuCJ5kh0U4AC32XEzYuMRhjIX2LPSLswLaPF5mFGsJem9lr84Og=
Received: from DM6PR06CA0096.namprd06.prod.outlook.com (2603:10b6:5:336::29)
 by IA4PR12MB9834.namprd12.prod.outlook.com (2603:10b6:208:5d3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 19:03:36 +0000
Received: from DM3PEPF000265AE.namprd02.prod.outlook.com
 (2603:10b6:5:336:cafe::24) by DM6PR06CA0096.outlook.office365.com
 (2603:10b6:5:336::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 19:03:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265AE.mail.protection.outlook.com (10.167.23.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 19:03:35 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:22 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tomasz Siemek <tomasz.siemek@amd.com>, Jun Lei
 <jun.lei@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 19/30] drm/amd/display: Add a per-ASIC default for the DC2
 selection
Date: Tue, 1 Dec 2026 13:57:55 -0500
Message-ID: <20261201190245.360906-20-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AE:EE_|IA4PR12MB9834:EE_
X-MS-Office365-Filtering-Correlation-Id: fbc599fe-f699-4ec0-f347-08df4fddcd29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|260925021311599003|56012099006|11063799006|260925021911599003|260925022911599003|261022105027099003|10067099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|6133799003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: jyQPv6sZxLV+Baczw4AOkn/eL80jpuB2o9Cs0xeM8r6frd45KkoWwSQMIcLkz7waU21G/xElf2XkjkGHJKDZPl3dEsj8K9NcB/Nejz+LVOnpv1BhGbqg0m0wvmzcC++qFetBzN0PDdE4WsYfFpbDnI0odu6JLRMlqCZguQrivML1PPdb26hHprEapL+hy8PrgP5sLPDIrILXynkc993y3iMO8OVHgsV5gaNXNWEL6qV9p+eQLe5AYtjyg+HR+LIlIQpS3wSxgKKTuhKcmEGq7Ugv446I753D15MACHpuX+dZDXeBnB9Gm6sXPYaaPZMhhdCX7FneaXQ3WiPJMT71kdDUtx6GUWiCiuwMlrqbFZwBw+rFmnIIzBU9pJEtPJJvhCVAvxsSc0GPsZ/dwUOZF9pnon9TpvyPo3o371aNTcsBmFR3wYKItWGBu5pUqmNj0EbNHCMjggRLU/utv9tk4QHLJdAV6wEywxip5UaFG7j6jQhn//FA+3v54Gho5ZM9eJWPr+yh+1hpXvOvNopz/0yStHIB9/uJnvzzsz5HE/Nk7Q/w8JzF7mF5weQ2CoOxl4y6Eg/Qlbzcl6Ynw+unG6At9yJHSe+IlB2vXyYIWSpqm0FOn6StZ/xDMW1bl5nfxLg8WAX+0gXK5E3MOQxHmcQ5u/aCRjKxkNX3hPilzqV42ydUK1ql4cCEYPzlc0BDoBf+n20ubmDZZ9criYZnzw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(260925021311599003)(56012099006)(11063799006)(260925021911599003)(260925022911599003)(261022105027099003)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QpYvPY4oBE9Cgz1Pvf9snWksvZrIKHu7BDs8WrGpzegt2TuKTQmrt91AnBhrQ/EDTEv9CA24NnErr7j6kR684xgeutReXwHoI+a7tHF8pL1VrBCz7EP8y9m7WLLr/7zHgyJH4haH/a2KQRJvQ2HLcIM3kUFypwIiTPdc6UqSFLzEP7XpLSRVPeLXj2dAYT8gX7Ksd2bmUMB6PDbWytPUfAjaKNosdTGdWEa6Sqhfrg52y2A5dSwop7bToX8jJAlFU0gWDkZF+bzdodsdwZp7Wx8GtMksHqPhsHVE14hGPzf7xr1+XUy40zU7JmcnyyedVHlw9FUuNrXrJZMsGKIAxkMRl/Rqiclruuk2EqevQyh2kKSmTzIKcD4rsUZiSwfXD5dDmjRUVbhHO1KbbXWf+fZhb7BQxTclxhflPz20c92ygayyyCqFWl6uFohJ81h1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:35.7949 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fbc599fe-f699-4ec0-f347-08df4fddcd29
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265AE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9834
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

From: Tomasz Siemek <tomasz.siemek@amd.com>

[Why]
The DC2 selection comes only from dc_init_data, so an ASIC cannot
default to the DC2 path. The DC2 hardware init and the DC2 commit
also cannot be selected separately.

[How]
- Add DC2_SELECTION_DEFAULT as the zero value of enum dc2_selection.
  api_shim_construct resolves DEFAULT per ASIC; all ASICs resolve to
  LEGACY, so zeroed dc_init_data keeps the current behavior.
- Add enum dc2_commit_method and struct dc2::commit_method. An
  explicit CORE2 selection keeps the DM's init method and uses the
  CORE2 commit, as before.
- Dispatch api_shim_commit_state_hw and api_shim_update_state_* on
  commit_method; hardware init and release stay on the selection.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tomasz Siemek <tomasz.siemek@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../amd/display/dc/dc_api_dispatch/api_shim.c | 30 +++++++++++++++----
 .../amd/display/dc/dc_api_dispatch/api_shim.h |  1 +
 .../amd/display/dc/inc/dc_core_interface.h    | 14 +++++++--
 3 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.c b/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.c
index ec3b14ba8509..253722f35c30 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.c
@@ -10,11 +10,29 @@
 #include "core2/dc_core2.h"
 #include "inc/dc_core_interface.h"
 
+static void api_shim_construct_per_asic(struct dc *dc)
+{
+	switch (dc->ctx->dce_version) {
+	default:
+		break;
+	}
+}
+
 void api_shim_construct(struct dc *dc, const struct dc_init_data *init_params)
 {
-	/* DM override today; ASIC allow-list later. Owned only by this shim. */
-	TO_DC2(dc)->selection = init_params->dc2_selection;
-	TO_DC2(dc)->init_method = init_params->dc2_init_method;
+	switch (init_params->dc2_selection) {
+	case DC2_SELECTION_DEFAULT:
+		api_shim_construct_per_asic(dc);
+		break;
+	case DC2_SELECTION_CORE2:
+		TO_DC2(dc)->selection = DC2_SELECTION_CORE2;
+		TO_DC2(dc)->init_method = init_params->dc2_init_method;
+		TO_DC2(dc)->commit_method = DC2_COMMIT_METHOD_CORE2;
+		break;
+	case DC2_SELECTION_LEGACY:
+	default:
+		break;
+	}
 }
 
 void dc_hardware_init(struct dc *dc)
@@ -35,7 +53,7 @@ void dc_hardware_release(struct dc *dc)
 
 enum dc_status api_shim_commit_state_hw(struct dc *dc, struct dc_state *context)
 {
-	if (TO_DC2(dc)->selection == DC2_SELECTION_CORE2)
+	if (TO_DC2(dc)->commit_method == DC2_COMMIT_METHOD_CORE2)
 		return core2_funcs()->commit_state_hw(dc, context);
 	return legacy_commit_state_hw(dc, context);
 }
@@ -43,7 +61,7 @@ enum dc_status api_shim_commit_state_hw(struct dc *dc, struct dc_state *context)
 bool api_shim_update_state_supported(
 		const struct dc_update_scratch_space *scratch)
 {
-	if (TO_DC2(scratch->dc)->selection == DC2_SELECTION_CORE2)
+	if (TO_DC2(scratch->dc)->commit_method == DC2_COMMIT_METHOD_CORE2)
 		return core2_funcs()->update_state_supported(scratch);
 	return true;
 }
@@ -51,7 +69,7 @@ bool api_shim_update_state_supported(
 void api_shim_update_state_execute(
 		const struct dc_update_scratch_space *scratch)
 {
-	if (TO_DC2(scratch->dc)->selection == DC2_SELECTION_CORE2)
+	if (TO_DC2(scratch->dc)->commit_method == DC2_COMMIT_METHOD_CORE2)
 		core2_funcs()->update_state_execute(scratch);
 	else
 		legacy_update_state_execute(scratch);
diff --git a/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.h b/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.h
index 3a3ef5e90b96..1fd8a259dce0 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_api_dispatch/api_shim.h
@@ -16,6 +16,7 @@ struct dc2 {
 	struct dc dc;
 	enum dc2_selection selection;
 	enum dc2_init_method init_method;
+	enum dc2_commit_method commit_method;
 	/* Resolved by hardware init; later builds take it as dmub_abi. */
 	struct dmub_abi dmub_abi;
 	bool dmub_abi_resolved;
diff --git a/drivers/gpu/drm/amd/display/dc/inc/dc_core_interface.h b/drivers/gpu/drm/amd/display/dc/inc/dc_core_interface.h
index 0a4094121058..105d69af0496 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/dc_core_interface.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/dc_core_interface.h
@@ -13,11 +13,13 @@ struct dc_state;
 struct dc_update_scratch_space;
 
 /*
- * Construction-time Core implementation selection. Zero is LEGACY so existing
- * callers that leave dc uninitialized keep production behavior.
+ * Construction-time Core implementation selection. Zero is DEFAULT, which lets
+ * the ASIC choose; ASICs without a Core2 default resolve to LEGACY, so callers
+ * that leave dc_init_data zeroed keep production behavior.
  */
 enum dc2_selection {
-	DC2_SELECTION_LEGACY = 0,
+	DC2_SELECTION_DEFAULT = 0,
+	DC2_SELECTION_LEGACY,
 	DC2_SELECTION_CORE2,
 };
 
@@ -27,6 +29,12 @@ enum dc2_init_method {
 	DC2_INIT_METHOD_WRAPPED,
 };
 
+/* Temporary: picks the commit_state_hw flow for bring-up testing. */
+enum dc2_commit_method {
+	DC2_COMMIT_METHOD_LEGACY = 0,
+	DC2_COMMIT_METHOD_CORE2,
+};
+
 enum dc2_hw_ownership {
 	DC2_HW_OWNERSHIP_RELEASED = 0,
 	DC2_HW_OWNERSHIP_OWNED,
-- 
2.56.1

