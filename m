Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30ED606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P/CpvUwB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71EC110FCEF;
	Tue,  1 Dec 2026 20:27:09 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1C8010FCDD
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BvMJik8jSt/YFcbjNMf/XaY59HNlC2xK1ul1Ww9QgBtbYQQNSbwwhxuJKbyOBpkGzfFpKA9aNIPbk8qcweyWoq4ysDNCzHx7QHyAlUkrR2lszM5nvgAA6L/fQ0Uu+VCZRHdL/QRxqb8o+MjrPsCCuputzLCdWUkOMZnqgv9jN0tIne/xNs4Q56n7x80crkCvqiorF1bGVmcpua65k+ukOOb+Sg8Q0GXpV21LVseyN+aJj69W/TvwmEBmg8OnhYr/NQBcWrjWmR04Sj2tiVvRcIsXSUscGSmjxSBso1pZtdouLGr/rhRCzYE2J/FywzLr7tZD+G/SkxIrny7RK7y1LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p5y220q3jiqAHFxucucPTj1gs0HsUqQUr6svQKcmGmg=;
 b=J6/+8ST3t9LYVVjeX3L4gc2M0RcqB2agA6kvXH7Kp7UpvIC/PRysXKfxd+HuwFXvPSRcNz++QsMSbXIO7y3kAhR5J0Y0KxYgCRN2pKqX0RqgjaBh+t8uH5h3M2XPulkj8UinU3TVjDDKTUmGLNVGSd/1DA9zMJ2VwQkgwqt2aMLlYtODL8RhMfsVjWJtuOVIskWMUbVrFNbpBS6BbRxS+yRdWq5TjbwpzQ8WmkeycD22SFELvd44E3grQCl+lW1GYt8jFm+VsuT96or4EXmS8yvDi9pADd+SasGnJ6ECOk9hKUehqit+gFWTAUWgWaKDOFqDqH/nO1SM743lKNY0Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p5y220q3jiqAHFxucucPTj1gs0HsUqQUr6svQKcmGmg=;
 b=P/CpvUwBv2lJ+Glr7g8mY24jnAB77IgcqETIZ7B8F4QV1teu2a2mfU77FI7icSf89vXP8MEE+Q5eiYt1geu/+QfWOMYoOnFlFSta71y97V9Ey0a8U7Ug+Tw4CSriXqKeAXvVBIq0uacJkvYz/J0gknl2G4nLfiJCxVOGs30iM1w=
Received: from CH0PR04CA0020.namprd04.prod.outlook.com (2603:10b6:610:76::25)
 by LV2PR12MB5918.namprd12.prod.outlook.com (2603:10b6:408:174::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:26:51 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:76:cafe::6) by CH0PR04CA0020.outlook.office365.com
 (2603:10b6:610:76::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 20:26:51 +0000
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
 <Chen-Yu.Chen@amd.com>, Tomasz Siemek <tomasz.siemek@amd.com>, Jun Lei
 <jun.lei@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 19/30] drm/amd/display: Add a per-ASIC default for the DC2
 selection
Date: Tue, 1 Dec 2026 15:22:53 -0500
Message-ID: <20261201202451.463794-21-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|LV2PR12MB5918:EE_
X-MS-Office365-Filtering-Correlation-Id: b980eae0-4264-49a6-8ed3-08df4fe96ed1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|6133799003|22082099003|18002099003|3023799007|261009223027099003|260925022911599003|56012099006|11063799006|10067099003|260925021911599003|260925021311599003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: jFnSWA+LWN1kU86ZVF3VkfPN6Ow/gqDU6/7riPTB88RWjukDOR01oWxE9AHdaw6CHdqPZ3RI0mDzTwnWHHBcco49Lm7puYucsofG6wmm2cVn+VcZZCYli8GkfFbZoWb/e2YthHEHDnM6gM6im5DhqlnrE0JMA70qKO/Q1dXf05o90AX67xIJGx8zjhzxzvm/kuRaT2tpfumLHjSRITa4TVIrInnSyOQjAfHvPVDhPnCJualjNbNa++9GB11YC9XPTho3ysDt3Hxgn/0RO7EJp5dPOgf1NYyXXm+qP9dZ9RBdt+eCIaF72YouM0A9V1PFPrvU36EhX5HndCwQSuVxq7jR9BGqaVj/iwZuRPN9/INGYmdwTvIdizoUfWhwaXUdhJIhEsJKMDv11TRP+drVOaa/Qs4IxEHpSgEsWVM5AErzuzxZgodRn6Qq+VUGBo+/PEJ0OJ8oZHkmcpeF4rrXj/WFTP6Rg89bQyrPwHJFAuqR2q/w8chYMIJNFMwNmhiE4GSI/58ItKDmuUQmjgnq8ttd5XswGKLFg2G3+enNO/niBqpCtsOtaXvK3sNeyVU01uP1nV7d407ADUL/ySF4ghxD6PjIpa9W975QWuXFUAY3ynkLVbmpTjhFIhKJwBiA8XQ1BykAVztscL23HeRfSmM7kVozEmbaGLypMDGk+wSMgB304T3T9JHnu1BkqQSRNn/mE0jrPHXkufxDgIeodQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(6133799003)(22082099003)(18002099003)(3023799007)(261009223027099003)(260925022911599003)(56012099006)(11063799006)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qYAduTvCoJx0j2tKtSse20vblOZhzhmCuPX3RNomu8YiQ/6+CK+pXrbpoJCB5PR+ioo2PcsIixNOVmgpiU7krrB7CEElC+5KYL7J/DOVvsOWbWH58NG6cL23Yxj4z8JwtR0sxO8Hdisn8vhHujcEUkCTSSk/DLRMDWHkw1lnW/RZtxuC+jnvsHXGsxYGKrZeNdSsg1oYBuaHUA6JhpoaCbJKjGpIOQ52z2bCQ/G+7UgSRFqFjsDpt2GDoS06csf8jOoJr78oJgraEPqg7dW3ZoUKlnklP+z2isSXwwE2zG4uRzFxpZO/53rdVJ0Wlii37eA75eUlgn/i3Dtf68XD9BOiIuJGo7tqjyLQNXG7Tu1CcbUBtTXREv1T+T2ZNXJ2owMQQCvMenHoNmuSZbGcmMC1oE+Cx8dTSeTQz5I1TsSVEeTF1rfxbrWWIGF4/CDl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:51.4342 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b980eae0-4264-49a6-8ed3-08df4fe96ed1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5918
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

