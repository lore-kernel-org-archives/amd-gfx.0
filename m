Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277CD606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NDDlAIan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8C9510EA95;
	Mon, 28 Dec 2026 02:53:44 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010049.outbound.protection.outlook.com [52.101.201.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F28710EA3D
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q+8IuMMUj9d6+KdG18TkFPz3khTpoFtMYgdRV8Cc52l7AqCSv8Qd8M1yKBWRax++UlO9r3ZAfrZEsmzPSnSqFOn4J1EGDdtg5ECmMj+gylzjYAatxhjWdbwNLOYX4Czi2XoUGBXZsKEuywfLimZfHQBZrSTDjYUd5UndUBtoExe4LBw2vjsWquejmNPG1kQj//7Ba+LChsAX40b1kByipUIWpabJu6QraC2LkVaK3IqNZWZg66kmtu7BcGqUS7IS0PM6H2VtBjU9E+yEGKJX/s6NX7zKO3LvlzlJx7abxJGi5OOJwumRorooY35SkIo5LsiRK9oC6cZtRGrMvKCkoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g4Zw5/SQhPBvMSm2KvdFo0Hb/7oUgUkEUcAosgIv0Cg=;
 b=M5fRbonvQrcKSxZhWBL595NfaLtKHjH9RjD7+f48oPU4v1/CePHjkNwMB/XqhIzVYRijn1/SrK4f06iJLbEg5XP+10lHdZoYBxgMepjlZQ/syZzKzWta74POFraOYT16YQa77IwPtxTjYjcNYCBj6K9navu91j1HHz9bodbEF9Jk0jhES/bwBOBHrIF/MH1axU4GPtGXYIAHWErkx0d2VQ+uYanI8t2lBWBuIsb9dDXNFKutWqh8WSW3rjjJ+/qPrp5srKuoCn3FSlc3qkP4wH4LsM0kn7AAcdNPniXmw0D18s9PcYb7Jl2j/gqDa6coQSDlR+hZ7uVuBf3AL4cOvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g4Zw5/SQhPBvMSm2KvdFo0Hb/7oUgUkEUcAosgIv0Cg=;
 b=NDDlAIan/iGSjWfgq8kFG+j5SBvdt+Spo7cS+NwJzHsUP/bEcFNuuAWulDd1YVww1rvVpAOmgzvYbeoZktOpZo4vK/zm8qMjr/ZtExAAI16QOuAx5wtwEmMa+weeqvwbkFyZJvEQYroUrcxWon3SOiIC0mg79HP6D+s3PRHblLE=
Received: from PH0PR07CA0069.namprd07.prod.outlook.com (2603:10b6:510:f::14)
 by SJ5PPFABE38415D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::99e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:30 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:f:cafe::ad) by PH0PR07CA0069.outlook.office365.com
 (2603:10b6:510:f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:29 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:26 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 05/38] drm/amd/ras: capture SYND1/SYND2 and GPU bank config
 for MCE CPERs
Date: Mon, 28 Dec 2026 10:51:03 +0800
Message-ID: <20261228025136.2488454-5-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|SJ5PPFABE38415D:EE_
X-MS-Office365-Filtering-Correlation-Id: 433c247e-bd1b-43c4-384d-08df648dc0c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261022113327099003|261026130827099003|261026121527099003|261022115727099003|261028144727099003|261026135527099003|261026140227099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261022105027099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: BNgrZvEBc4JPHcfzWgQ12hSVR1MpiRplF+BCJ3FC+/0xbb9KEE9Pybd8xs0acquNYheIx6IiVFZt4/Z/w22XKIYIWQVE8tVurHYoS8zt4zA9XUcnzWhb9WEnSI7LzMo9LKKcnpyV+jVaX2kSJ8VSRQHRmhKRadtqESZSvBzlEzWCznEU+aoyEYQZojQrKoCr0L0d21VXWd6U8b/SDbjI7UH8hc5wXPoyJCcdHAGL0/y5eWdnfwYTpARnvJ3RsdvAs6b8PUMqD2D8hRtliab0H8Ouazh8jgJcsf/5ubpESmsiRDRbkUnbR4rj9R/YtEZm2ucyW0PpwpIntlYCQ6rl9XiY5+pUHvIOsohPE6tai5sGpDN5UssfBqQ7YlL36fRKXo4DVimvFyDeDKydM7R/QUSPRTCsb+WM11QsE+UlNIpYE6NKbUopGJgVBv+bUBSOqkarCpmuM/JppuZgBlLve0s1K+0mK1N+EGK49ew3G3MQvs/pSJrjtm/oQf9XYyWF5Rt8ZSjn04PH94XAMKNAuW8L1mMR9fhzKgOIQWsIi/zX1jzhl1YDjDyfX/aAdxydI26Q+gcwjuUsMhZrk95ndcz0ZFLurx8DXNq35gzqohXDWPJJHA1iMHIBZMI/3ufxn/rTp96vXSexwDOzQK9aHHwPZzxLts2IKtYiAgkRZa3c9EhDqx/1nCgZiw4y7En1P1LoBlbMHRobYqsm47aZfw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022113327099003)(261026130827099003)(261026121527099003)(261022115727099003)(261028144727099003)(261026135527099003)(261026140227099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4Drtiicj83Vh6JNBKe231MF1kKmNcDWLS2nsflj4MaIar1n8anRS71ZJe1OGkS4VJHRbkPnfIE39zLuNtoFk65BMmzcdUn5GeUNwIH8pXNg3bqGiUpenxYJ7z1LDt7LgbiPx3oJleytSV8JsIKQqMzxtOuw/DAZLwdI3CHLQX/r4SPUZi0czmGuJzONSTiwB9RdN7s8ecbunFzSk+1CviposbQNbkGITstL6BI1wl0g4+eqfA/EzQ0XgwA73Gh+EIPHrwkbr02PCSesRGgcSSIil3qNBShzRKMdNWytBIH+qXFp7lHyA33Ab8O0Lnzi9gEPPC4Fu2o9tnHq+7xwFXOhJ1tZrxTxvIcNWgwC177joIwKIaUTR+OetuchG4A1faPr40LMLdK04wIcZWuqPEJ8yQVp0sDziZ213VHrcYgKHbdH61/d87hbOqM6YIIl/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:29.5633 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 433c247e-bd1b-43c4-384d-08df648dc0c2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFABE38415D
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

Record SYND1 and SYND2 from the kernel MCE record on kernels that
provide them, and keep them in the logged bank so they reach the CPER
register dump.

Read CTL and CONFIG for GPU banks as well, after the bank is matched to
this device, so the logged bank carries the bank configuration.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca.h            |  2 +
 drivers/gpu/drm/amd/ras/core/log_ring.h       |  2 +-
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  | 88 +++++++++++--------
 3 files changed, 53 insertions(+), 39 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca.h b/drivers/gpu/drm/amd/ras/core/aca.h
index a2d64c4f20c1..ba54b47d4b0b 100644
--- a/drivers/gpu/drm/amd/ras/core/aca.h
+++ b/drivers/gpu/drm/amd/ras/core/aca.h
@@ -44,6 +44,8 @@ enum ras_aca_reg_idx {
 	ACA_REG_IDX__DESTAT		= 8,
 	ACA_REG_IDX__DEADDR		= 9,
 	ACA_REG_IDX__CTL_MASK	= 10,
+	ACA_REG_IDX__SYND1		= 14,
+	ACA_REG_IDX__SYND2		= 15,
 	ACA_REG_MAX_COUNT		= 16,
 };
 
diff --git a/drivers/gpu/drm/amd/ras/core/log_ring.h b/drivers/gpu/drm/amd/ras/core/log_ring.h
index 9dca61bd8afc..484774ff2499 100644
--- a/drivers/gpu/drm/amd/ras/core/log_ring.h
+++ b/drivers/gpu/drm/amd/ras/core/log_ring.h
@@ -49,7 +49,7 @@ struct ras_aca_reg {
 };
 
 struct ras_cpu_mce {
-	u64 regs[ACA_REG_MAX_COUNT - 1];
+	u64 regs[ACA_REG_MAX_COUNT];
 	u64 cpuid[6];
 	u32 apic_id;
 	u16 bank;
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 8760481dcf7c..0ccca3f3e260 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -174,6 +174,31 @@ static int amdgpu_ras_unregister_mce_notifier(struct amdgpu_device *adev)
 	return 0;
 }
 
+static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
+	enum mce_bank_type bank_type, struct mce *m, struct aca_bank_reg *aca_bank)
+{
+#ifdef MCI_CONFIG_FRUTEXT
+	struct mce_hw_err *err = to_mce_hw_err(m);
+#endif
+
+	aca_bank->timestamp = m->time;
+	aca_bank->bank_type = bank_type;
+	aca_bank->ecc_type = RAS_ERR_TYPE__MCE;
+	aca_bank->apic_id = m->apicid;
+	aca_bank->bank = m->bank;
+	aca_bank->regs[ACA_REG_IDX__STATUS] = m->status;
+	aca_bank->regs[ACA_REG_IDX__ADDR] = m->addr;
+	aca_bank->regs[ACA_REG_IDX__MISC0] = m->misc;
+	aca_bank->regs[ACA_REG_IDX__IPID] = m->ipid;
+	aca_bank->regs[ACA_REG_IDX__SYND] = m->synd;
+#ifdef MCI_CONFIG_FRUTEXT
+	if (m->status & MCI_STATUS_SYNDV) {
+		aca_bank->regs[ACA_REG_IDX__SYND1] = err->vendor.amd.synd1;
+		aca_bank->regs[ACA_REG_IDX__SYND2] = err->vendor.amd.synd2;
+	}
+#endif
+}
+
 struct ras_mce_bank_config {
 	u32 bank;
 	int ctl_err;
@@ -192,49 +217,34 @@ static void amdgpu_ras_mce_read_bank_config(void *data)
 				     &cfg->config_lo, &cfg->config_hi);
 }
 
-static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
-	enum mce_bank_type bank_type, struct mce *m, struct aca_bank_reg *aca_bank)
+static void __fill_mce_bank_config(struct mce *m, struct aca_bank_reg *aca_bank)
 {
-	aca_bank->timestamp = m->time;
-	aca_bank->bank_type = bank_type;
-	aca_bank->ecc_type = RAS_ERR_TYPE__MCE;
-	aca_bank->apic_id = m->apicid;
-	aca_bank->bank = m->bank;
-	aca_bank->regs[ACA_REG_IDX__STATUS] = m->status;
-	aca_bank->regs[ACA_REG_IDX__ADDR] = m->addr;
-	aca_bank->regs[ACA_REG_IDX__MISC0] = m->misc;
-	aca_bank->regs[ACA_REG_IDX__IPID] = m->ipid;
-	aca_bank->regs[ACA_REG_IDX__SYND] = m->synd;
-	if (bank_type == MCE_BANK_TYPE_CPU) {
 #ifdef MCI_CONFIG_FRUTEXT
-		struct mce_hw_err *err;
+	struct mce_hw_err *err = to_mce_hw_err(m);
 #endif
-		struct ras_mce_bank_config cfg = { .bank = m->bank };
-
-		if (smp_call_function_single(m->extcpu,
-					     amdgpu_ras_mce_read_bank_config,
-					     &cfg, 1))
-			return;
-
-		if (!cfg.ctl_err)
-			aca_bank->regs[ACA_REG_IDX__CTL] =
-				(u64)cfg.ctl_hi << 32 | cfg.ctl_lo;
-		if (!cfg.config_err) {
-			aca_bank->regs[ACA_REG_IDX__CONFG] =
-				(u64)cfg.config_hi << 32 | cfg.config_lo;
+	struct ras_mce_bank_config cfg = { .bank = m->bank };
+
+	if (smp_call_function_single(m->extcpu, amdgpu_ras_mce_read_bank_config,
+				     &cfg, 1))
+		return;
+
+	if (!cfg.ctl_err)
+		aca_bank->regs[ACA_REG_IDX__CTL] = (u64)cfg.ctl_hi << 32 | cfg.ctl_lo;
+
+	if (cfg.config_err)
+		return;
+
+	aca_bank->regs[ACA_REG_IDX__CONFG] = (u64)cfg.config_hi << 32 | cfg.config_lo;
 #ifdef MCI_CONFIG_FRUTEXT
-			if ((m->status & MCI_STATUS_SYNDV) &&
-			    (cfg.config_lo & MCI_CONFIG_FRUTEXT)) {
-				err = to_mce_hw_err(m);
-				memcpy(aca_bank->mce_fru_text,
-				       &err->vendor.amd.synd1, 8);
-				memcpy(aca_bank->mce_fru_text + 8,
-				       &err->vendor.amd.synd2, 8);
-				aca_bank->mce_fru_text_valid = true;
-			}
-#endif
-		}
+	if (aca_bank->bank_type == MCE_BANK_TYPE_CPU &&
+	    (m->status & MCI_STATUS_SYNDV) &&
+	    (cfg.config_lo & MCI_CONFIG_FRUTEXT) &&
+	    (err->vendor.amd.synd1 & 0xff)) {
+		memcpy(aca_bank->mce_fru_text, &err->vendor.amd.synd1, 8);
+		memcpy(aca_bank->mce_fru_text + 8, &err->vendor.amd.synd2, 8);
+		aca_bank->mce_fru_text_valid = true;
 	}
+#endif
 }
 
 static int amdgpu_ras_mce_notifier_v1(struct amdgpu_device *adev,
@@ -317,6 +327,8 @@ static int amdgpu_ras_mce_notifier_v5(struct amdgpu_device *adev,
 			return 0;
 	}
 
+	__fill_mce_bank_config(m, &aca_bank);
+
 	if (bank_type == MCE_BANK_TYPE_CPU && m->extcpu < nr_cpu_ids &&
 	    !smp_call_function_single(m->extcpu, amdgpu_ras_mce_read_cpuid,
 				      aca_bank.mce_cpuid, 1))
-- 
2.43.0

