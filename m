Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4619F606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u9qlODZG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE75910EAA3;
	Mon, 28 Dec 2026 02:53:46 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011027.outbound.protection.outlook.com [52.101.57.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2857910E963
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JtlcUoxvYIVMZNOKgmAMUftr1WGHKIT5mWErre+qO5Up4jMCHx9un6APpFE7nRGv1AIdVgeYuiMT7MRyZhSGGs0wHDmFAzGYws425TqCRaRgCe4ETLE1G0yqT1pV1WiVAKo8iv7wci7sUXfpP2sECu9ouZjjFomVTlGyPEFBoCGJvGCJ5dIHkPukXy5d2KHKwbVCzMuyjvj6cIZKlPuI+5rDY0QvSdJUiYX5QbWyNEfaR6sJosZeJW7bFvsbeE2qoZ6KTeoKp9tJsM0YiOjCfmGeGf6A7Rh//yG+EIlYcd4L8h/vKQzG8ryOOGRNdL+uDuG7DFeuPDAhrpNYcqHWhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nLc8iiwsyXyf5Wg/CEDInxeD4vO0B5DgjuFtBT9LX0Y=;
 b=OcMwQccPSNyMHdgLpT6bGyi8e4aSEDa93yvihhTrB+KrP/FOrIPJ54PEsfW5Pl6jh5+FxGdXAfs8TWarisGhgpuheKsAU4jNC1yDzxVEM7Bn90Fct9qwZBcNZXqU+Q3FjSQ+TQmR1ezhcBP1q8ASVgtDjGG4I7mJ4av4Y0llPN4jXc8MqELAjajzoNV7oqlbn2SCEPETeDvWLy85fsGaId3al5D6V3S17oz1kFXzT5FHRpbxfc9V8sLFaluhwb9bE46UT1q+IYtw/5R/4VhUR9Y/0UoABr5ruBvgd9NByUkCqCQM1rjTQl2CCOaisSLNoHRTXG1Y1HLFpOkrymLUbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nLc8iiwsyXyf5Wg/CEDInxeD4vO0B5DgjuFtBT9LX0Y=;
 b=u9qlODZGqL0dpLRui6jIoq3VEJ+1TgEPR7RGB+6pDL/qFHN6i+v3Xf+mhP9wBPXSyYOzjA2Wtc2wrccj2FjdmY39zyC9fEBjPA2Mo2Oojx/YXqqypy5YNy3PNaaxJa1kNVCDMrql++KrULa32nq+YzQizD+TG2Fy+DNWo8+PYvE=
Received: from SJ0PR05CA0040.namprd05.prod.outlook.com (2603:10b6:a03:33f::15)
 by SN7PR12MB6931.namprd12.prod.outlook.com (2603:10b6:806:261::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 02:53:36 +0000
Received: from MW3PEPF00001653.namprd21.prod.outlook.com
 (2603:10b6:a03:33f:cafe::68) by SJ0PR05CA0040.outlook.office365.com
 (2603:10b6:a03:33f::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001653.mail.protection.outlook.com (10.167.249.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:36 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:33 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 08/38] drm/amd/ras: classify ACA v5 banks by MCA_STATUS for
 CPER
Date: Mon, 28 Dec 2026 10:51:06 +0800
Message-ID: <20261228025136.2488454-8-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001653:EE_|SN7PR12MB6931:EE_
X-MS-Office365-Filtering-Correlation-Id: b8fa377a-46be-43f3-a504-08df648dc4be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 1ogCwWXx3+x5fOA7l1slvZ+xMbz5kzUSbnxTKuIN98UTTV946aJCb7aAtNCenupck8flvV4bWs12o7savgDrXMVTWKQ5G1wAnyUKP2Lbe5nOZvtBjV4pobIwZL0o19A785qzt3vwOrZe2Xnaq4zL7EU9jkHJqpZnCxWryUZaLVdxcbJntuQvY0CwCk5/3BLBc1xgcbhDWPzoC6xYJjZo/Tfv6/l2IP5QHDV1xnNJ+o9CjFdOrsJ/xQXCTLZz/vlMIticueMBD5OeXd9ikCEKxdDmWrFSskIsH6+l2q2Dv0jZ+4Ah9OZy6R1YHJyPbWAAzi4xX20xryRU9zaQCNgCGOr3JkgfdLvVA3dZaghIp6aNNn/WSfjRIjTsq7dd3uIiSzO+ApiqrpaML69hrSdB8pZJSGOfusLfN13QsuQrhLZ6KLiQtGyUseTWJT9WA03/VkoW8S0BEqunPuExu5z5vHC2EjhabPIGOzMe9jKl9b0LTLbKF1A1xkB6SfJVxkP6TYs9qrqsIzG6ULhXuAGn/lslsQ60su7z4n+d6GrbC5Wk8awvO3iGbQVXzfe3C+SUbw3aTSSoa/YXOY4JLdNbEWwFafkzhbOlmn+OwAawoGwCz2N1ESl6IFWU6ujpyKAJ/xJ4WUX/aebd3cS6iFZJkICHH7mm10KzdXN+NXWmgSisz6D32XA5fm1VjkAGQpD/OR8Tp5owJlavWzkKL3wI2w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zj+JzHoZarFplrFb9GNa1uKXO5Fr8zmBxEadOMxFyAe2rVWBK2QHsC1zidfCbYWWCZXQAAfdrogS52xmXjEFDn21VaqVO8QXDXPDFPFb0rv7IUJ93gGMQPYZ7tUC8NXFErPtE5ovQMAx8+OXeFf/5zR2fI8h/4rxS8Ys80riv6TTxb4ynjE2/Fh4scTo1eHUn9PVfvkR/D96hZQlUSofpJIVtQU8KFVu/3rwj1VO8XCq/kYeAGr0DVvxc/wusHYX9YHOdDNyEqgmRK+iHCJoqfsgtP6iASFFKvipHd/qrx//9GX4HrLivhrYQ5sDIDZFGUk/93EXSK66FqhosfvIB+o6B3VvQhn/IpmdU5C2GOdIP3qUpQdK8uot7Ty6lChLtUFRqouvyD02es9ZN6tZuqJ0lMvovB+P1ACnEdGW9nnJxvZ3wgRjWyH7/pODHpvn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:36.3054 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b8fa377a-46be-43f3-a504-08df648dc4be
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001653.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6931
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

The soc v1_0 RAS specification treats only uncorrected errors with PCC
set as fatal. Uncorrected errors without PCC and deferred errors are
reported as non-fatal, and everything else as corrected. Derive the
log event from MCA_STATUS on ACA v5 for both polled and MCE banks.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.c           | 14 ++++++++------
 drivers/gpu/drm/amd/ras/core/ras_cper.c      | 16 ++++++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper.h      |  3 +++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 15 +++++++++++++++
 4 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras/core/aca.c
index cfd687dd0217..d4c945f9ee78 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.c
+++ b/drivers/gpu/drm/amd/ras/core/aca.c
@@ -149,12 +149,14 @@ static void aca_log_bank_data(struct ras_core_context *ras_core,
 	if (batch && bank->timestamp)
 		batch->timestamp = bank->timestamp;
 
-	if (bank_ecc->ue_count)
-		event = RAS_LOG_EVENT_UE;
-	else if (bank_ecc->de_count)
-		event = RAS_LOG_EVENT_DE;
-	else
-		event = RAS_LOG_EVENT_CE;
+	if (!ras_cper_get_bank_event(ras_core, bank->regs, &event)) {
+		if (bank_ecc->ue_count)
+			event = RAS_LOG_EVENT_UE;
+		else if (bank_ecc->de_count)
+			event = RAS_LOG_EVENT_DE;
+		else
+			event = RAS_LOG_EVENT_CE;
+	}
 
 	ras_log_ring_add_log_event(ras_core,
 		event, bank->regs, sizeof(bank->regs), batch);
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 8c73128fdce2..f8419400dfc0 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -262,6 +262,18 @@ u64 ras_cper_ms_check_info(u64 status)
 	return check_info;
 }
 
+bool ras_cper_get_bank_event(struct ras_core_context *ras_core,
+			     const u64 *bank_regs, enum ras_log_event *event)
+{
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
+
+	if (!ip_func || !ip_func->get_bank_event)
+		return false;
+
+	*event = ip_func->get_bank_event(bank_regs);
+	return true;
+}
+
 static void fill_processor_error_info(struct cper_processor_error_info *error_info,
 		u64 status)
 {
@@ -689,10 +701,14 @@ static enum ras_log_event cper_mce_parse_err_type(struct ras_core_context *ras_c
 						  struct aca_bank_reg *bank)
 {
 	struct aca_bank_ecc bank_err = {0};
+	enum ras_log_event event;
 
 	if (ras_aca_parse_bank(ras_core, bank, &bank_err))
 		return RAS_LOG_EVENT_NONE;
 
+	if (ras_cper_get_bank_event(ras_core, bank->regs, &event))
+		return event;
+
 	if (bank_err.ue_count)
 		return RAS_LOG_EVENT_UE;
 
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index a21713c14724..fa5ab0f594c8 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -417,6 +417,7 @@ struct ras_cper_ip_func {
 	void (*set_latent_err)(struct cper_section_desc *descriptor, bool latent);
 	bool (*boot_notify_kept)(const struct ras_log_info *log);
 	void (*init_profile)(struct ras_cper_profile *profile);
+	enum ras_log_event (*get_bank_event)(const u64 *bank_regs);
 };
 
 struct ras_cper {
@@ -453,4 +454,6 @@ int ras_cper_register_profile(struct ras_core_context *ras_core,
 int ras_cper_unregister_profile(struct ras_core_context *ras_core,
 	enum ras_log_event event);
 u64 ras_cper_ms_check_info(u64 status);
+bool ras_cper_get_bank_event(struct ras_core_context *ras_core,
+			     const u64 *bank_regs, enum ras_log_event *event);
 #endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index 960cdff3b783..2a4bcdbad470 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -136,10 +136,25 @@ static void cper_v5_0_init_profile(struct ras_cper_profile *profile)
 		cper_v5_0_fill_boot_section : cper_v5_0_fill_section;
 }
 
+static enum ras_log_event cper_v5_0_get_bank_event(const u64 *bank_regs)
+{
+	u64 status = bank_regs[ACA_REG_IDX__STATUS];
+
+	if ((status & CPER_MCA_STATUS_UNCORRECTED) &&
+	    (status & CPER_MCA_STATUS_PCC))
+		return RAS_LOG_EVENT_UE;
+
+	if (status & (CPER_MCA_STATUS_UNCORRECTED | CPER_MCA_STATUS_DEFERRED))
+		return RAS_LOG_EVENT_DE;
+
+	return RAS_LOG_EVENT_CE;
+}
+
 const struct ras_cper_ip_func ras_cper_func_v5_0 = {
 	.get_sec_rev_major = cper_v5_0_get_sec_rev_major,
 	.fill_fru_text = cper_v5_0_fill_fru_text,
 	.set_latent_err = cper_v5_0_set_latent_err,
 	.boot_notify_kept = cper_v5_0_boot_notify_kept,
 	.init_profile = cper_v5_0_init_profile,
+	.get_bank_event = cper_v5_0_get_bank_event,
 };
-- 
2.43.0

