Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB549606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zx/cI7Rj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7567210ECE1;
	Mon, 28 Dec 2026 02:54:37 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013022.outbound.protection.outlook.com
 [40.107.201.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B062510EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=raYR9IkFm3nzi05VkyTOjWIz4Y+UPNWytLAn9H1t2uM8bkSnfBPLlwptmducHW3pvJ0ZHNWib7jHOaZokcCuSJLnMgNgLc61aaV0Idn21ssiVsjiTDBqLhu5JZKfw5fmru1jt1pbYf7HWq8889LDwq3zbP/zrT/4PtAHkid9Oi5pdyX0IDELcLS9zJHnYAXxu7ZUiLER5TyIoZC1z3KWMETH1C57FrZ1Ox7vp7Y5KvGzNI1PB0xJxys1bqi/VllqV2Kr6jv/7WOGEt6Fu80r4KE077OLJ83VLpelPj/IZ3aBdHqx+fx3erKlAUBXpg3mCgAnEGovKHkGOsWjaPCIMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OsJ00z5flkJ1wXZ8aBbH09rnjiLumOpsGTgl16jgdII=;
 b=X7pvYqhG6b55oXaq/yPSPeXTgFaYsEK1gjG55IoIf2cyXOIhWB/IUJ12Yft/5lUXcqoNW2R4L+zROR3tRda47G5PBNBizewZ7Gy9E9Z/BNbhdF8S280wPQ4Q/tNMWCi4GUuDMXZ2ZUIA95c91VC5bpNhkbZU9pK+ekamBZCaFZOE83LjNkH6rwcxGaCs8HxvyyhGsdi+Xm6/nbCxQaR6ypCPRgtfetvywM8Pco01e67oKMbkqXfdj7SUDMhTmUnvB7WJVWCi8/laEXvKvm3y/baRT+kcmkWoDsSodbd/5/WyqwI+GLm41NrZ9fQnIiD6S1GHbFZcsRY1DcDd+Ikpow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OsJ00z5flkJ1wXZ8aBbH09rnjiLumOpsGTgl16jgdII=;
 b=zx/cI7RjumSxWnPgx0XzJqrszFnAN/YbYv15EKDtoJhZ5cSlfj8VgEx+xrJ3qmPK6nzwQysIje90HbKn3ide6g/wIyudaWuRlAiOtFD11+jkKTGX9fUcwpqA8pdDTrSvfsEYzsimKvo9LjjYgLZtJGDnCBCsWw52RfM34rrkmdQ=
Received: from BY1P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::14)
 by DS5PPF23E22D637.namprd12.prod.outlook.com (2603:10b6:f:fc00::647)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:20 +0000
Received: from MW3PEPF00001655.namprd21.prod.outlook.com
 (2603:10b6:a03:59d:cafe::3d) by BY1P220CA0001.outlook.office365.com
 (2603:10b6:a03:59d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:20 +0000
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
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:19 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:16 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 28/38] drm/amd/ras: reject error injection on RMA devices
Date: Mon, 28 Dec 2026 10:51:26 +0800
Message-ID: <20261228025136.2488454-28-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001655:EE_|DS5PPF23E22D637:EE_
X-MS-Office365-Filtering-Correlation-Id: a2b0dddd-b648-4fd4-e639-08df648ddea3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: gTckd/qAVAfaSYm+62eOvGUUXbFRevYVOb3JPP9PTbMR4l/CQyUAH+YpBV633xnEQohMb/qXyoab3dHTyb1wKgPy+V8A3UqtADvniM+DBRJENFmg2BoJxJDvCiBuaIdbnkdela6zxKy1Kq13rFg86cw0FsCQxFBIhm8CW4BNFf+gya+KH05ETKfxmgPMA2G0TIW2IncPlXqoc5UPh38EKx8gGe/wLpacdv3bbKqX3ebFRAHCeJT/gsG+dfkMU6NYnwTe7kzoD1yUYCR36ctyY0qOByQcgww3kEN51dnmcP1a4/+7w72ULBxw7ZVM4uQSh3wuNe2QxND++NtG7bNuOeWnqD+aPq30KglrYQOCS9LB/+nmw/6ZrHgyGK1SILZJY5GlJZOB/SgFeOnXzeToPYfJGN8GBkIqGiCU1M3aVcrvwplkMEbVZQ5Pn+YI9/u5FGNCm9Lo5Y/DrgIgdkL7SxsPDBp0A33dRa/xWUTZGd2ZG1CtmIX+WYSh+sbXetyjAH13wLWRMAomFLM8Ymqae01RgHlNK/BqYPym2rlBd3jj2muXM89oMklQdXRdrETs1dFi0diyfNAdmciky+7/RqujZ7zjnxtmodEV79fGKll1PnEraGo1K4wH1iZRHejmLkRPZrQ3jz2vXt8vnaOm7aNoMNcw8E0ulaKHdXUXTiftYmni+80fPJYuwiyiU0sg6FrW/K3Wz/BthXmEqb4eBQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: unYMrv7mhe4dxiP/4VN0dS41+jQF13gwuE6dV0MZvoWt9+0Of35FDgLgK9T6rxR1t3MJwu9eNxRKmp9U5V330hfnlH0DhNz4PY7C+qdKzV/gRepRj6WGDjtOIwmoG80tsJTuG7YUHQ9UeyHQMDa1p9MCE/8AYdtDdHiocw+YM/gjVvdo9PA+ug2Q4QVQ9J/uudLRARclo3kKlLNLZYYvN43ppmanhPcgjWZakT8c0ciHjiRRP++U6Ul5lxtbTq/Gx/aQWiESv4bN83V4xL22J8olyMNLxSgcf+FwvQp1l4mxzBua5/IwofWu1lbK1GGOqvfsL9QE1roVoUrRdLFuNxcYa6t7eOtunx1CfeP2JiM96lkWtYsGAy8ROvnl00Mi23pO/GQJig+gehsLTlYgRz+ypDem1S3t2Eo3RjOZIrIMOKYsF9eH0+Dyrv8I8CJ7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:19.7615 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a2b0dddd-b648-4fd4-e639-08df648ddea3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001655.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF23E22D637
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

Once a device is RMA its RAS handling no longer runs, so a new error
cannot be processed or recovered and leaves the device hung. Refuse
error injection on such a device.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
index 49a17b60bf80..fd9bddc87fca 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
@@ -118,6 +118,11 @@ static int amdgpu_ras_inject_error(struct ras_core_context *ras_core,
 		(struct ras_cmd_inject_error_req *)cmd->input_buff_raw;
 	int ret = RAS_CMD__ERROR_GENERIC;
 
+	if (amdgpu_ras_is_rma(adev)) {
+		RAS_DEV_WARN(adev, "RAS WARN: device is RMA, error injection is not allowed\n");
+		return RAS_CMD__ERROR_ACCESS_DENIED;
+	}
+
 	if (req->block_id == RAS_BLOCK_ID__UMC) {
 		/*
 		 * Only address-based UMC injections carry an explicit injection
-- 
2.43.0

