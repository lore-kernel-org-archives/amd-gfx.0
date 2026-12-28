Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BE4606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RtPjoE9o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 402E510E6AC;
	Mon, 28 Dec 2026 02:53:33 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011048.outbound.protection.outlook.com [52.101.52.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E6E810E6AC
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlKxqbjzy/g1EZnJy/zKU/qCqTbJRmaMEmBYhcOcUIcsZ3wGZkFD36ATE2zf7glcOG8ELqy8jMrb3xM7gmAskjN73MIpQOmpgkBQdh3VAwjoP8IXnPiMoxgOtrCAnLD4vS8vnwZ8rGF+FcWi5ejpxWOtm9ApPJxJSS5dg+UQqiH71KhrofY4spcylVNJVgR33uU94dBcnlJwsNmD3jxrYxWc4B6vun5gWGStWCQumMC33DYYT8Im44nEPNwCO+2jsq6Kkew8wN1HJZ5jVo42Gla1Qe+ABjUpNhKxa64PHC5pvmszbgj1dkx/43QnXIUjWt/GO11A7MN8Idv9hMBvUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e8mCCWEe30a6kXEi+qYmUhW4VfhXqRG4MVGBPre0sis=;
 b=p0F6Dr+EzlPfgJsZPiChqW1d09RXp7GizuhigfQPNtYg7Yioo2bfFHd6fvNu7I84DRVHZaasaQGvm0mXILOoSBeQ6/VVQlM+QltyMLEudocLUBYsBZIpMPbsDbbS6fvnOCDpaWVFtRJc1lCvz5T60J/HGdvPZwtYo7G1GnT3FI2LbWH3dwmbYuiGvhqbPaAKZLWYRZUG31Jj27QxPfbvxZIONaYF7ABO0iwugSMyobh1IFi+Ey60803+qUKtNXjKWlTNJEEwtWAdxjDfz+D81MxxLyLvD5qLYnLt7HOvjy/HAaTwkoodF8RHkR3gIJaxEzSMXja03TkSNkvJClaFdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e8mCCWEe30a6kXEi+qYmUhW4VfhXqRG4MVGBPre0sis=;
 b=RtPjoE9oISuZ6HUTCR6AOYICF7lk74LP1GhyOmMqq73DW37S0BVq8yfZ2HmWymN0C3DHzhRbEqadxmDy/P3GFR7uH/+rlJxR4mbXLCfPoAKn2kJK5lkievgWQJflYq7MlBsbP2QIavCZSGmPcAwSIorzgPo+47mHpgHIpItWTuQ=
Received: from PH5P220CA0006.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::7)
 by DS0PR12MB6461.namprd12.prod.outlook.com (2603:10b6:8:c7::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:22 +0000
Received: from MW3PEPF00001652.namprd21.prod.outlook.com
 (2603:10b6:510:34a:cafe::6b) by PH5P220CA0006.outlook.office365.com
 (2603:10b6:510:34a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001652.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:21 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:18 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Asad Kamal
 <asad.kamal@amd.com>
Subject: [PATCH 01/38] drm/amd/ras: read MCE bank config MSRs via rdmsr_safe()
Date: Mon, 28 Dec 2026 10:50:59 +0800
Message-ID: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001652:EE_|DS0PR12MB6461:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f2015b0-b933-4f4e-9716-08df648dbbc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|261223233116899003|18002099003|261026121527099003|261026130827099003|10067099003|261021121427099003|261022115727099003|261022105027099003|261021123027099003|261021130227099003|261022075727099003|261022113327099003|261021135927099003|261021133027099003|261009223027099003|261102123227099003|261026135527099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ZQ+UvHYC5ASZkHciqsA0AhpPCW11PdsGygnAhGyM+vmXhbtpiIdwS2Q9yAP4lt9FY4lgW9vTZvXUHISlEEQ67ujrHaXWm0NtoUhuPqzoqspHagL+++d36s7uycirdGNriI/brngdtkqh6DSfzeadVDw7RH/n9k+2CnVuGlKe5+Fg1XH19K/CVULXQh6AVhIbVJNR+EifDff7JQ/oyjgu/5i3nCILIRT+7shIk+8FcS+j7iBmsKZnxxDZqQRjv9K4Z3KST952V6d/LSQofWOC9cUTmEmutD3iP/ozoRHT+4HiGNS+IyvAJnpR9rVXFYZ1dImXn0F+NsymS5Hu/dqP/a4iLcyspTlVxjS2BWc1WWr3v2aQAQT2LPUMGxsc3dGRGOw5/58jL4EOSnH7XavP48cZzny40hJTQfmIc4wrcmDt+l0/mMA7VbBp5WgV9iHK938YXHLTSc6ffWR8AjXxNkyfm114YYIke68REzCZw+MjOWapYGvKusCk+w912vOvRn/2NORYhL0JxAJ1V0UojlOzKGRnmZotTdA/U3cXi0z0H8oa6V9MuwY+GWs5HkYPCUnjDzkowbod6aj1kPkiw+X+mDr5ajSQ/aR5BxoJpfxGApV1+2jXE973kLfiJAMA89h5iiO+G7qjKGI4i9Hxh17vWIU+JsYos2D4gBlwe2tFAy3di7oR0ipQrvdOyZzfNGxPfjXa5BXsD0YaWENgVw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(261223233116899003)(18002099003)(261026121527099003)(261026130827099003)(10067099003)(261021121427099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021130227099003)(261022075727099003)(261022113327099003)(261021135927099003)(261021133027099003)(261009223027099003)(261102123227099003)(261026135527099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hpjP2N3a+lqWxvqjSVVMm0BL5AtHBiFTBDDF3hEYnm8EG+yViTOtRhOLkWO2B7ejRoMH+UUAoeW71NXzexpQY2veL5NRal/swXdyi5RtSZ1OV3biYuPxEDLaC4Erv83qdP0XPXab+yhTydBlx4v0hi5MFqqvPqYj7G4vzUBxw4RcUsQ2k89jjVnaI/LqEt/A9gBijEbbYPlXgeaSUNxVzllXyark8qPHNZPt/LTV0OZJRT+0cn3SFgdl42FZTPtKzKa1QMFa1pzbsRMrhCNwQiRh4YgyQkbPJ2kLQDmVSSxtC1XWEJYCpw2GqK9P1PkfMPYhRq+93C9CXJyBA1QYl3bW0MtMJbh5116yzC2Y6Dt8T7SHhYRx9WYqSOHfZzrTdQ1xQDD5Qs/JDS1UMF+u4NhsopjNdpT/joIYOGrc1v/R1EzUcQcpccoSp7hbogSh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:21.2224 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f2015b0-b933-4f4e-9716-08df648dbbc9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001652.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6461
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

rdmsr_safe_on_cpu() is not available on all supported kernels. Read the
SMCA CTL and CONFIG MSRs with rdmsr_safe() on the target CPU through
smp_call_function_single() instead, and include <asm/msr.h> directly.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Asad Kamal <asad.kamal@amd.com>
---
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c  | 50 ++++++++++++-------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index d72eb8c54227..8760481dcf7c 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -22,7 +22,6 @@
  *
  */
 
-#include <linux/version.h>
 #include "amdgpu.h"
 #include "amdgpu_ras_mgr.h"
 #include "amdgpu_ras_mce.h"
@@ -175,14 +174,22 @@ static int amdgpu_ras_unregister_mce_notifier(struct amdgpu_device *adev)
 	return 0;
 }
 
-/* rdmsrl_safe_on_cpu() was renamed to rdmsrq_safe_on_cpu() in v6.16 */
-static inline int amdgpu_ras_rdmsrq_safe_on_cpu(unsigned int cpu, u32 msr, u64 *val)
+struct ras_mce_bank_config {
+	u32 bank;
+	int ctl_err;
+	int config_err;
+	u32 ctl_lo, ctl_hi;
+	u32 config_lo, config_hi;
+};
+
+static void amdgpu_ras_mce_read_bank_config(void *data)
 {
-#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 16, 0)
-	return rdmsrq_safe_on_cpu(cpu, msr, val);
-#else
-	return rdmsrl_safe_on_cpu(cpu, msr, val);
-#endif
+	struct ras_mce_bank_config *cfg = data;
+
+	cfg->ctl_err = rdmsr_safe(MSR_AMD64_SMCA_MCx_CTL(cfg->bank),
+				  &cfg->ctl_lo, &cfg->ctl_hi);
+	cfg->config_err = rdmsr_safe(MSR_AMD64_SMCA_MCx_CONFIG(cfg->bank),
+				     &cfg->config_lo, &cfg->config_hi);
 }
 
 static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
@@ -201,16 +208,23 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 	if (bank_type == MCE_BANK_TYPE_CPU) {
 #ifdef MCI_CONFIG_FRUTEXT
 		struct mce_hw_err *err;
-		u64 val;
-
-		if (!amdgpu_ras_rdmsrq_safe_on_cpu(m->extcpu,
-				MSR_AMD64_SMCA_MCx_CTL(m->bank), &val))
-			aca_bank->regs[ACA_REG_IDX__CTL] = val;
-		if (!amdgpu_ras_rdmsrq_safe_on_cpu(m->extcpu,
-				MSR_AMD64_SMCA_MCx_CONFIG(m->bank), &val)) {
-			aca_bank->regs[ACA_REG_IDX__CONFG] = val;
+#endif
+		struct ras_mce_bank_config cfg = { .bank = m->bank };
+
+		if (smp_call_function_single(m->extcpu,
+					     amdgpu_ras_mce_read_bank_config,
+					     &cfg, 1))
+			return;
+
+		if (!cfg.ctl_err)
+			aca_bank->regs[ACA_REG_IDX__CTL] =
+				(u64)cfg.ctl_hi << 32 | cfg.ctl_lo;
+		if (!cfg.config_err) {
+			aca_bank->regs[ACA_REG_IDX__CONFG] =
+				(u64)cfg.config_hi << 32 | cfg.config_lo;
+#ifdef MCI_CONFIG_FRUTEXT
 			if ((m->status & MCI_STATUS_SYNDV) &&
-			    (val & MCI_CONFIG_FRUTEXT)) {
+			    (cfg.config_lo & MCI_CONFIG_FRUTEXT)) {
 				err = to_mce_hw_err(m);
 				memcpy(aca_bank->mce_fru_text,
 				       &err->vendor.amd.synd1, 8);
@@ -218,8 +232,8 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 				       &err->vendor.amd.synd2, 8);
 				aca_bank->mce_fru_text_valid = true;
 			}
-		}
 #endif
+		}
 	}
 }
 
-- 
2.43.0

