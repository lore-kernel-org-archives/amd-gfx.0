Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B0C606A333
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=buWdEPd+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3E5810EAFC;
	Mon, 21 Dec 2026 06:49:59 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012037.outbound.protection.outlook.com [52.101.53.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB07310E9CD
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=diG31YOGRRj7ZGGp4fHuPEsi/JgFys5huqbDFJH5KneWS91OZP36DgJZiX59mdGuGYSkB/p1qRDF/z+TlDxS3q0EUNwsBIF5ogEsWxbRJBBCJd+40XOida+HDkuXqYuOzSP2PpASKvwbFx34K0hb7E8zH2iDbv3VIzDtwkaPqkyVFtHyjX8wBS59vRYR1/TNHyN0KUmMBAQs+Nu5ggRx9iRI95BFvnlW7tClLSEfd2nYJ1GbawN5tOx/a6I9lKY7q9RxOLO4QKbm/y1p5fA9tvVh40yqXSw4CrHe4LNy0f5FHDBVMeaX4yyxWT2FkNJfUa/Bdi+UPF4nviYxlsJmWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VmSbtkNeXIWAgZX8wL92Uygm/jqm7j8hGqe9ydWjWis=;
 b=EXj0584AbNYEbIvUC6RwmSmSHHIPazFY55WdJLoYJ2rTiZ+GrHMsdDh1RDgqzstnClQLMjnK3lJn6BpcWek5ZFEcc+qamVxqcOXLWM9JpF9kCb4w3YiXIKxQsD9QqufPsBp6q35ixoWf1j5vIy90n4dM/SZGDudchEqh61IAZ60u+veL97LJZMz0sW2+sA1TJUB6o+qGvTshRcVTRjdmA1+RyB0nNSrH0hUnvoxC1ISSc9xPdrnKPZx72oz3NVPPeEAsaYHxB0VEqfxWr5fMlqX0O5BiXDJl7BxfiXjIHC0tOCv2gUUbF/XynsesIMQValPFZroadd4/d/5TrAHIZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VmSbtkNeXIWAgZX8wL92Uygm/jqm7j8hGqe9ydWjWis=;
 b=buWdEPd+j35BHca2/xRwf64IQCZehkW2p5lGBCjPZl6XOR8vZfbA7Qrs6MTgyvJR2g1d/GXs20sfznP/BoG4vSfma13AJFAP8wSY9zdckYtvddABxCSZw1876z3LtyTOF9DDOaJAuOh2W7V2AyXHXYVBBsGgVEM/4c5KmhKu+Bg=
Received: from DS7PR03CA0220.namprd03.prod.outlook.com (2603:10b6:5:3ba::15)
 by IA1PR12MB8495.namprd12.prod.outlook.com (2603:10b6:208:44d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:46 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com
 (2603:10b6:5:3ba:cafe::45) by DS7PR03CA0220.outlook.office365.com
 (2603:10b6:5:3ba::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:49:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:46 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:42 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, Xiang Liu <xiang.liu@amd.com>,
 Asad Kamal <asad.kamal@amd.com>
Subject: [PATCH 27/30] drm/amd/ras: read MCE bank config MSRs via rdmsr_safe()
Date: Mon, 21 Dec 2026 14:47:59 +0800
Message-ID: <20261221064803.1501415-27-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|IA1PR12MB8495:EE_
X-MS-Office365-Filtering-Correlation-Id: dc32f403-2f82-4630-ef9a-08df5f2e99b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261026135527099003|261026130827099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: uzovKw/wowjyIjO/rzA0LE0iWUUzAInW7Cq0opUOzreb5EpprSNuBvxVoE7pcLMhgZvWkNy17de4psP1DLuZeZ38vp650YpPw4PM5m/ctZS/KDSibvr2XCNPsZ6f+SJCZpdMy28hlKPlW8ig6NxL/zEMvfrnKWxOQMRkteecJgxdYZiAgBx/pQHTAt+oFKk9fq3GDE/m771bPmUDIdcrPaNO1MPJFjgw+AcUDedi/xm3O8ioSPqmyuu0yqxNgcwgO/ikkLX7SUpkbVY6ExZbTXGo93wZBwsSkKM4I6kHjfj4hQUT2mFqwP9IOwij6xA4fNckZZNO5dy9aJoYNbtqyr+YMODZQIgo/9GekuVKc1sgQi0R0sR44pR+wYDN5OeOM9XpwR3whv/4tYljQpAc3MoC5d5WzPGptgKUcHGIVy+1AxiZYQlvjAEejnPBBZBwHzFC1q6IG1h4q8joym9w2pUDAWRoglADx3B6twwsdFlh8Ns5xcWaChFVsB/vhxM8bka2VTvw+TdkJWHIx568aepa7+6MNlwYzM3wr0SmbWztO13YWVWWLzKtiaZ2aUf72v+sLkAZkeTDYpMmnkPhycI7iaf3MYPYkbpo89WSROvvYaQaKxZHoZti83OlSkJ4ORc7Y8ht9SOLGzICIEZLMBHZlVRjStVdIH89/6XhsUoUXWJ9w6cz7GoHWbF+MTOn
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261026135527099003)(261026130827099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xbvqgRiNYY3wM3ZJvy+rfkHezIll4JSV1TsiGzDC1snkJVVz0b4Ym7ROOP2z45mahf3UbmSzxvLRab5tb5Z2FYo6ttqjFFDsp6L/4arp+Z+lEsZN5Xc0LusV3KG6RCcqxcpG8eA1C5g+Kg7m2tEvMZSKB1M54LyaBInVA96pySAmEZVrlJNxrSk6EZqzqdQnY1ZK5h9Manqp9Gp1qztQxx5hSrXMXlKAbPiTh3xEttmJ2iuFpXfxgzcxs49BPsRQSsm5pA2fCiCdvl/leRB/roAAJwQ1szA7qakfNGGs2AbO1OjbgmPSfqpKXIm9MIkVq2tzinU5HaruyIv97LV2tBiedoqJg7GogBlhQvVzQ7wCiCsqcCF7bxoaeUO+uVb07V3hybynUIODIzVBeYLHrM73seDZYn0rOG41PCTwHRuU49JsCSCCa7KSHgzK4Guf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:46.0999 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc32f403-2f82-4630-ef9a-08df5f2e99b4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8495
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

rdmsr_safe_on_cpu() is not available on all supported kernels. Read the
SMCA CTL and CONFIG MSRs with rdmsr_safe() on the target CPU through
smp_call_function_single() instead, and include <asm/msr.h> directly.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Asad Kamal <asad.kamal@amd.com>
---
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  | 39 ++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 1e5c508557c6..8760481dcf7c 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -28,6 +28,7 @@
 
 #ifdef CONFIG_X86_MCE_AMD
 #include <asm/mce.h>
+#include <asm/msr.h>
 #include <linux/processor.h>
 #if __has_include("asm/cpuid/api.h")
 #include <asm/cpuid/api.h>
@@ -173,6 +174,24 @@ static int amdgpu_ras_unregister_mce_notifier(struct amdgpu_device *adev)
 	return 0;
 }
 
+struct ras_mce_bank_config {
+	u32 bank;
+	int ctl_err;
+	int config_err;
+	u32 ctl_lo, ctl_hi;
+	u32 config_lo, config_hi;
+};
+
+static void amdgpu_ras_mce_read_bank_config(void *data)
+{
+	struct ras_mce_bank_config *cfg = data;
+
+	cfg->ctl_err = rdmsr_safe(MSR_AMD64_SMCA_MCx_CTL(cfg->bank),
+				  &cfg->ctl_lo, &cfg->ctl_hi);
+	cfg->config_err = rdmsr_safe(MSR_AMD64_SMCA_MCx_CONFIG(cfg->bank),
+				     &cfg->config_lo, &cfg->config_hi);
+}
+
 static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 	enum mce_bank_type bank_type, struct mce *m, struct aca_bank_reg *aca_bank)
 {
@@ -190,20 +209,22 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 #ifdef MCI_CONFIG_FRUTEXT
 		struct mce_hw_err *err;
 #endif
-		u32 ctl_lo, ctl_hi;
-		u32 config_lo, config_hi;
+		struct ras_mce_bank_config cfg = { .bank = m->bank };
+
+		if (smp_call_function_single(m->extcpu,
+					     amdgpu_ras_mce_read_bank_config,
+					     &cfg, 1))
+			return;
 
-		if (!rdmsr_safe_on_cpu(m->extcpu, MSR_AMD64_SMCA_MCx_CTL(m->bank),
-				&ctl_lo, &ctl_hi))
+		if (!cfg.ctl_err)
 			aca_bank->regs[ACA_REG_IDX__CTL] =
-				(u64)ctl_hi << 32 | ctl_lo;
-		if (!rdmsr_safe_on_cpu(m->extcpu, MSR_AMD64_SMCA_MCx_CONFIG(m->bank),
-				&config_lo, &config_hi)) {
+				(u64)cfg.ctl_hi << 32 | cfg.ctl_lo;
+		if (!cfg.config_err) {
 			aca_bank->regs[ACA_REG_IDX__CONFG] =
-				(u64)config_hi << 32 | config_lo;
+				(u64)cfg.config_hi << 32 | cfg.config_lo;
 #ifdef MCI_CONFIG_FRUTEXT
 			if ((m->status & MCI_STATUS_SYNDV) &&
-			    (config_lo & MCI_CONFIG_FRUTEXT)) {
+			    (cfg.config_lo & MCI_CONFIG_FRUTEXT)) {
 				err = to_mce_hw_err(m);
 				memcpy(aca_bank->mce_fru_text,
 				       &err->vendor.amd.synd1, 8);
-- 
2.43.0

