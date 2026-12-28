Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09588606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c51JVfwm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9434910ECEC;
	Mon, 28 Dec 2026 02:54:37 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013008.outbound.protection.outlook.com
 [40.93.201.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F02510ECC5
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X3wGhWRysNsm9ANKa4zjs6pOuQxBW6IH9G3Q241PMh1iBWW91JuBtX3ZsclsssuDml/8Kdrbom9BgBlY8a43ZBEkDzF7rBntpPEe8J0IPLkYhooB6wMQTXP6yz3xgx199hLwqbfZt6+NpeWE1VLyd+j2XQXlHIUYwtqK6FXA+7CsfwWji27MUjAVIEpbOBPe1JAjTB0rgTzQR7BkmJqHNre323SdU+MUCPphwJwlgINpzqrLckvl6l9Sj/zNI39QV3/od4f5Ye4IYymjQr13KHk++CscWaulI5QjgnXH2UolhMP1jLlQvMjmm5SbLMsFZ2ZDkdtgEtl2dbJ1cJuAaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/FVdUqYF7eMC0A/MqV7wVArKCjCP9h4ubhLtSKop+sg=;
 b=RM+Slw9Csqdt7YwQuCAxK8HQnSWJ3TS/wAVCG63w03BDL3umKIoErBsY7LGGWZa2LPEZlllDdhZ7+a7iLAxpi01pbj4/TeGUgUJMqOOiszPoZFnPEqN+eWsxG+IuwHu9+l2R25K1ctt2vkcEZ1//LojzRo0WPn5pv5mwmBFLqBvbUVXc/UiZ6hBcuhuVGzggJ1WDmeF1HReRS/Fjf28XSUGCUPYjV1qMROQvaC2uJj1Lf9D73ySKb2oZajLYlECWPWvdSAJ6m88zF/tNq9MnYUE0ur0jsOVcu/00tLx3GTK3dd6902UzsTh2XuccGfVS13kkbUj5Wk5c8VXSd2S+gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/FVdUqYF7eMC0A/MqV7wVArKCjCP9h4ubhLtSKop+sg=;
 b=c51JVfwmR3xQW0I6tiD4FbiZnUwXM6s7+7kMuAY/AzJ6oj0lqDacPk6sJOGFxi+cVrAFAqnW9sCRpNKD3unzt/ua4aeGr3wboZvwZbwj5tMdzSoGDHt5sSyIs2pev93x2rOdLxRTWC/bG0s667IMJqYtlQYhokfVutjt/zCJ8bQ=
Received: from BY1P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::8)
 by DS0PR12MB7771.namprd12.prod.outlook.com (2603:10b6:8:138::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:21 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::53) by BY1P220CA0012.outlook.office365.com
 (2603:10b6:a03:59d::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001655.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:21 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:18 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 29/38] drm/amd/ras: demote RAS early init failure message to
 debug
Date: Mon, 28 Dec 2026 10:51:27 +0800
Message-ID: <20261228025136.2488454-29-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|DS0PR12MB7771:EE_
X-MS-Office365-Filtering-Correlation-Id: 407d60d6-ab91-4340-1093-08df648ddf65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: V8ytnNVoqDldT2/9HP/4Fg2MLQ+nbOBt1peDJgYQswBqmMj/1DfdweAdhjD1I5OD1B5Z/DZxvpSb7C5BqkOzrcfQD4V3nR+7Gm2PP93E3SAjPcv3ve52IUtJHarxKWBxbKvueWjf48w0uPmztm5EeK4rBYFwU7LYaX74Ks0Ja+zMG0Im50QB3p9B86JxPhDh+sXsNztBS1RKq71lKyLmk4WgjEAqCOlw6EaXO36KBi92zoMAKIZYJBkHvrHFtaLFvZZE4QsJ7Ui//RhAxx84qdmfbL0FAehLQJIn0U7pp7dIFY1+wfUOPrx+igX5dOMDPBzMUJRUd5zRGNlHkzBaCKWF4M63rAW+pSZRryrCi+6cCMutuaPpHgOLjew51GePnl2icrW+TqVt0vZuBkgecNHl/gTZsmBo5m7YtjFpN4VF7BMTaHDbmTfK7Hq1dyI9OimIy0jiDTlKOBNePj5Xy5UbH3mVAe/PjUXOQcjIaL8aRz4jQj4e294Pk0wzvp+umMjrZZjSB5Og9nSs8Ll0D4lV71xtb9Fv2klIQAy/zxfKj+uwXweqKNsbG1DCdZJNtAnrz6AhpBSzWznt1IBdOa2Uw0Rj8u9R9RiK77IrBkt4yP6GNjdalNqsvmuXT7BG7j6s28GpanRkyt5fHBR75LYWmMa94+lSnwirTixgLL2SZ9OvKozUxd+Z7PJ2eGNaycX+FjzmFjI3mN+sg6efWA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iVrWoLwfV5NM6dlHM4ZdOEB7NmmOBAKrxKEyLImRvFCMDyr6AqtameIsumORmKJ9RABOOzT+geE2KuV79biI+2aNa+x61P7JbU3pJbSJpZazIdvdWXBZnnVXk4IiWp7sAgt7xvtnNl6m4w3sUmRi2An9FGWw3hi+m05hv4eFUDbmr2llNE7ijtFgGAxCoETmyMb2LdJOukRO+XGti1r9ieNYR56L1TailocOw+UYtOWKqR+4zEhGPF/QHUd3xUG6jL62OE2HdtYoe27ORE8KjHXceIo8K9KUEqQ1YCP0b5FSztaIvFxBkrd8UQ3ybVvDdwng0pzg0q8bFGczZdNfvdEASYI1aSreYgo+uvNGegn6QS3SbYhUbT3dfQ+nXrQu5aaayPcz04rbG2DARCdbfeu0PzLTDWAfpbWzhy4NBZNrlWnCF/bfq3FtkqLTkOq0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:21.0148 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 407d60d6-ab91-4340-1093-08df648ddf65
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7771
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

The EEPROM early init service can fail on configurations where it is
not expected to succeed, and the warning only adds noise to the kernel
log. Print it at debug level instead.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 8737045a1b61..bd206cb09c0a 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -928,7 +928,7 @@ int amdgpu_ras_mgr_early_init_service(struct amdgpu_device *adev)
 
 	ret = ras_core_eeprom_early_init_service(ras_mgr->ras_core);
 	if (ret && (ret != -EOPNOTSUPP))
-		RAS_DEV_WARN(adev, "RAS early init service failure! ret:%d\n", ret);
+		RAS_DEV_DBG(adev, "RAS early init service failure! ret:%d\n", ret);
 
 	return ret;
 }
-- 
2.43.0

