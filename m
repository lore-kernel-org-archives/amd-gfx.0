Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C163606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OyK5ue/e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0891110F191;
	Mon,  7 Dec 2026 10:23:57 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011034.outbound.protection.outlook.com [52.101.57.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFB0D10F191
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M7NzsAHFRh6TpAJRG3e/Tr3qUr0yMJwzSJQp3XNZW70/VhfNtp85lgYSMNTJFjYSvyk/3aQnYwetvWCSdsO8vvFTi9ajHkzVsl0sPaLfJBPAzo2Lcmyc6JH+UfeeOerLev4iv2pgzS8qmGX1Cn0QEupqeMpPzpCRIdDp8F+xSww+hxEn3H4mWi0HxR+LsEU2/zSXi+y8q8I2nJcsuKerv9oaxZrJwVGvPYisVleV4IPzl2EJaV3lV4l8X2Y/1MVpx2NaQdSaT/t+FTAo+knZllReuAerXYUDmvSgaKiL5DEv/5kJi6zGOHK5U5UFDBXk80rwzcQKck6V6K4byT9y8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QQ97Aq27RZdAx5E4AnVhscq398ISahhLp96/AQdU//M=;
 b=BnvPq0ehxc7tkmnAOLu1XSB1FtZ8aq6G2xDfsS+icvnfbkxnITtNl/c5AqcxFye8NAaak2oP9y2zvWljAcvI/rpR4mAy7+3sF4uso4oVtT4DMenCL2+TTZm/USr5kn6JsxjC+Y+fiz4FSbETQZln0uwfs9+QJm6+YMbNaHI5Vb6QLfvO3lx55tS68e7bZ8BjLokOewhEW0cxd9IJRbSH/TWrbKMIr9uJNw8/1lmhTSUxor96g2T5TGGXAj7CVB9l+Xiow7CnzCxiyPLU/DzBOJ3kaGdgJ/aklWPumjeBY+ZI2eIoHH0n+9o3yT+C6BajPYGjVTXG5B+tI2Z/jlpdAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QQ97Aq27RZdAx5E4AnVhscq398ISahhLp96/AQdU//M=;
 b=OyK5ue/eeQShfDR+oy5pNcznPJ/KZXQphkiWs5JYZZFGi+N34A5mEcVzoJs1a6Sd++9Gc1x1Ck8T8o/pJj28aCk7RQ0Dr0RNvlwRYwGJWD3Ut9pL2/tsTq9PVZ8txtWPCLGbm6F7zUtTZkkMh6ymVF1DmBO7IFJVGqYlmM+ams0=
Received: from DS1PR05CA0023.namprd05.prod.outlook.com (2603:10b6:8:23f::9) by
 PH7PR12MB7819.namprd12.prod.outlook.com (2603:10b6:510:27f::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:23:42 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:8:23f:cafe::22) by DS1PR05CA0023.outlook.office365.com
 (2603:10b6:8:23f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon, 7
 Dec 2026 10:23:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:23:41 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:41 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:23:40 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 48/69] drm/amd/sriov: use REG_SET_FIELD for
 NBIF strap bits
Date: Mon, 7 Dec 2026 18:23:34 +0800
Message-ID: <f905eda6547c55e77e9c965d3df64db63d83ca85.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|PH7PR12MB7819:EE_
X-MS-Office365-Filtering-Correlation-Id: 44dfc2dd-6f6f-4f4e-5c0f-08df544c2ab2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 8F4SW7giCeSbOcjC7oRbD1K8ZX2F0HiIiN7015gbPsiff1MLHpzRlLUIlnhisN0wEPywEzZboiV8wCKArEOwsmNPMZ7uzjrAIjdO+EvgUgw1U0Y03YOi80n1kw8MOtYyD264K1auwWkoF44GRZa+jmOw//XF9EJHyuC94tVk8SQoDYvALFDEpXxoSlUodVcC9ZB4/dRKKYXZBeqxXb3qFZGqvVEP395KvYRO2I5iozLKMHMEhBfeQ5eI2/gk1HyNUToCj4lN/ZJEDfPKCVxaXZrdvrNpkoY1wobX35kvUgmePVSlomfcdO6+nU/S0ZGX2MIFvfq6AQ4w+sGpUygVBBFeuvPyqEage4EeNHnAY2S2bt1g96Rh98OFd5DOkxFM6nSkd1DfHt1w+B+OtpTKA5XKoQVUgRJ8mwHViSAmvxpTHjh0PdCex9xlUSyqpIos3jdOhzkvy2afeFX6ANh0sHc1iUPTPFuexuKl9Il8eujwxwOWXhhq0SHZSNWuUq72lloacvUftGVm6gvRrg5Jde4icNDxrS8cUVIbnUgXbb8IxhxxC+sGncSQyjtANBNeqqYFWfltc7IO4BmO3wjTQyzzh9Z2Rm4Gju6Ctvb4Ps+q8G6GeoGF4unfs79vIRh9yA5oTFI6Bq0Qm4LDNnb2WlJNsDy7rkvcRibESX0zXT7mDG3bElf3GfYLb6G8kdrDJB5h+qY95GRiFOseQctLMw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VFkjfa5DzxWiI0nz4WZTJKUgc5bxr/JuYFsovqOSUwzLdHWp/n7T8gWlNoP14zho5Hiwlk81GN+3Gwvc39lPQ7SSVz1xPQR4G5CJoEyA9+nSw0qchiSKtO0Ar4hcE0Ib+FTK2K1aL4MgOCKKsaRkXrT8luPJ3b7Y30+i2vNDW5FW9nkY06WHqzCnT5iX21oAjvM/Tx5gEjQdnEUr5wcQ7we5FWLG7/efaKII1eRF/x5CteLeCYCL3oTVwcfzWhq+2LhKUWAbWFZBjrDqWlnxEJ3p1o3XoIZP4oSL1cKUrMP1sBBAzVO4eYmub83qnJ6IliKSA8OXKCNaS89ZJPo1RAyQ/D111Rw0F6tq22NhacvE//3RhVaj5SQbczDsImsk3uc6QDQrDnv1jYXDXzCQtpRY1X0aSgRVCl6xb9TCL+8jU83DIacw+1sWPv/wv0k5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:23:41.9917 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44dfc2dd-6f6f-4f4e-5c0f-08df544c2ab2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7819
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ROM BAR chicken bit and the VF FLR strap were updated with raw masks.
Use REG_SET_FIELD so the field width stays with the register definition.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index cc035059f649..f4e236a61daf 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -122,7 +122,8 @@ sriov_nbif_v7_10_enable_vf_access_mmio_over_512k(struct amdgpu_device *adev)
 
 	val = RREG32(SOC15_REG_OFFSET(NBIO, 0,
 				      regRCC_STRAP0_RCC_DEV0_EPF0_STRAP9));
-	val |= RCC_STRAP0_RCC_DEV0_EPF0_STRAP9__STRAP_NBIF_ROM_BAR_DIS_CHICKEN_DEV0_F0_MASK;
+	val = REG_SET_FIELD(val, RCC_STRAP0_RCC_DEV0_EPF0_STRAP9,
+			    STRAP_NBIF_ROM_BAR_DIS_CHICKEN_DEV0_F0, 1);
 	WREG32(SOC15_REG_OFFSET(NBIO, 0,
 				regRCC_STRAP0_RCC_DEV0_EPF0_STRAP9), val);
 }
@@ -156,7 +157,8 @@ static void sriov_nbif_v7_10_disable_vf_flr(struct amdgpu_device *adev)
 
 	val = RREG32(SOC15_REG_OFFSET(NBIO, 0,
 				      regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4));
-	val &= ~RCC_STRAP0_RCC_DEV0_EPF0_STRAP4__STRAP_FLR_EN_DEV0_F0_MASK;
+	val = REG_SET_FIELD(val, RCC_STRAP0_RCC_DEV0_EPF0_STRAP4,
+			    STRAP_FLR_EN_DEV0_F0, 0);
 	WREG32(SOC15_REG_OFFSET(NBIO, 0,
 				regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4), val);
 }
-- 
2.34.1

