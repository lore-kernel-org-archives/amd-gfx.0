Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5EA606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 20:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lGxae3Vc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7AD810F8C8;
	Tue, 29 Dec 2026 20:34:13 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011008.outbound.protection.outlook.com [52.101.62.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B94FA10F8C8;
 Tue, 29 Dec 2026 20:34:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E31XGWZN3TRt2QCFrRZ5xkCDgCePdsWqreYt1+yGu5nfTn+Ap8RFj5a5endC7WPq3PyXFlj/T6PZjO+UwkjzXSDMSJAxsOsibZ1clYf/UcbUOfRfEbf0kmfFGnQQp6vdth33qO6xLV5EeHb0a7ACzgVZlE+qzap3Cnuuen+zZrv9aJ485GSrBMW7zMCA60QOtLpvPe8DaGGppHtSy9II/usCaemOqlQ2kWK4zuHiJBQdkqoV5SuZ82xq7rcq+pMkpT/SPsPfKIBhFs5BilbuSCSP2FYiKiPKc2N3icYKHXlmbmXTVAKslPxmQxMWQ6Ky/IfVFujfxn2FeUNWr2ZocA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dCbMY4FM9U9W6N6sxWERhWBjh1ZlWQARlwlGDsGAGEE=;
 b=klSpGL7tSRR1t3Bq/rBgL5xvk9cjsUdBx/ayJiWAMTMFCUKS8+YNcqauOytNF4Oh9TP9Mzq9ViWgMRcTS4pz5CFymqBz75ugL06PfeKMvWLHFOQ7tC6T3XOufwYB4XXRwc0paxWBADYRvpmjQG2ZSyqVW8w1LyNqiBiabXPADw2k1gUcB/QD5efsTjsn3OCIUVzoGJplcmNnVfCrlhZa24ugm7nqueoFQeg417b0jNUb/mPuVIOGHDNhzzE2nuu08Jk9xOcXb5TmUuaADCG8D1DO7oAJ0OTygMMabsE3H1x9EjPJTvc+8XKlq+ZUCBN8pEVFDv8TSa9oUlBnN0rPlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCbMY4FM9U9W6N6sxWERhWBjh1ZlWQARlwlGDsGAGEE=;
 b=lGxae3Vc+qhR95wGpTvEpccTRyN9uRt6mIqIXI8hCXLZl0gbskZhXlBFDIe1SrO6VzLu8DABIdWLkCBpGAw4f4sI497KeZVhOjM4P3A+WoR9v8zzIR1+PZt6Ykaz/i1jvSRHlJluRzvpHl6CwIsf+TCI5l9zRa/vMHrZ1p/NHD0=
Received: from BYAPR05CA0035.namprd05.prod.outlook.com (2603:10b6:a03:74::49)
 by CH3PR12MB8355.namprd12.prod.outlook.com (2603:10b6:610:131::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 20:33:52 +0000
Received: from PH1PEPF00062F2D.namprd03.prod.outlook.com
 (2603:10b6:a03:74:cafe::53) by BYAPR05CA0035.outlook.office365.com
 (2603:10b6:a03:74::49) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 20:33:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F2D.mail.protection.outlook.com (10.167.243.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 20:33:51 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 14:33:51 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 12:33:50 -0800
Received: from flamewok (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Tue, 29 Dec 2026 14:33:50 -0600
From: <sunpeng.li@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: <amd-gfx@lists.freedesktop.org>, Harry Wentland <harry.wentland@amd.com>, 
 Alex Hung <alex.hung@amd.com>, Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, Leo Li <sunpeng.li@amd.com>
Subject: [PATCH i-g-t 2/3] lib/igt_gt: support amdgpu in igt_force_gpu_reset()
Date: Tue, 29 Dec 2026 15:33:34 -0500
Message-ID: <20261229203335.58356-3-sunpeng.li@amd.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229203335.58356-1-sunpeng.li@amd.com>
References: <20261229203335.58356-1-sunpeng.li@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2D:EE_|CH3PR12MB8355:EE_
X-MS-Office365-Filtering-Correlation-Id: 46dbe6b0-8661-4080-9aae-08df65eb0cf6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: oi/b8rWuQD5heHVKRuxrVA6sLYrt+ziJFd8oXQFCsv2sO7wWeA9xiK6RTsnRNJYjU7cNkEeHmQ5tbVcFeieoWhbNhlkugPIsVFecjcUlmtnasJLig+NFgJe3vTFKPZPnTO16I8cMKxsTdWf81y1nJQCksAYQUw5lx1dsCshTsvGl9XR6zTXf++HKv/9ZNtPwd6JRecHcisgtmmRguuZ8S6zQEhSBEYxklEHGtOvFac5J8Kvb9W2fCDdNoDKOjiHAPef5r4DIsa+nBgopxD7KokSB1ljCFqwxW/i1f2SMWYWnVqH86rcUHwzWtPwT6rf/bTXzqiWfyr9euqFUdcBZ8zqjtdHYev5zHqR30FCxbpWhWe/Vp1iHyvqjlgQQBK+uZfR55ibJJWYC3lETSCExRZgN2el4hu7gVINTMS7DCr//qHvNaLOeUwiM8KwxaLEDpr1DBk5gGXuPnV9QTeRwECD36mVyiTBIuuxV++hs0q/aZ15ejGHtuV78YTxpprTIsvlHqThSN7EiXS7cYcUfmUFxyfQsPl1Kg22ZX7UiU7ovYxUb2AJvztDjWEH9q58SGtna+yx6+6AC2bh9KeF3ELuv+uE28cimOzm5uQWiDSft6HcoUqV8n9y2vTpvAub3+JY2+lpLSuMrPq2Fz0RbgAMBUDNiFwMU211tilwLNE41213rgasA+3KmDG4bxyby4dIbsCG7qiiuElWRCrJW7A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DBBCE8j+cLxPSyM+G+r+LttwWLIrx8S8k9rcbsH/zVLwndUBim+Azc1uB/bcCHALGWzDB5Xip3UpiuRSwFKTgxRQLYsw/gdLhfn25TkoKm+TcIzgu31s6oePXHpFmS/HhpxV7MA5ymyFX5LVQbKEBGe+5wuAkCeWWJ5CXBfvAEbgqhbbVASMBRMiGg4WvblPpkKgFg2pXPixP8lKzS2nPZ/LPEw0BSSjtiHQNEOAWxGWhbfCqaHspyafyT2vHbYGbsR3gNOAPJyOSHVbq+lLfVFjcqXmDP34QPUU2iv04Q+z6Qr7vpti84eKobZ1l7pSeZuPmuArSzNfhxZr2p/xMZtj5QKafhfAAkjKC8caEq5Dy8JFdRsA4EEaNTHwpV44XxccxuX+UJgANkbeX8oTWx6VBlvtFkb+zR5tneaLoFffNo/6loExn0Ri7sfTtTKE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:33:51.7987 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 46dbe6b0-8661-4080-9aae-08df65eb0cf6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8355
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leo Li <sunpeng.li@amd.com>

Call igt_amd_gpu_recover() for amdgpu devices.

Signed-off-by: Leo Li <sunpeng.li@amd.com>
---
 lib/igt_gt.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/igt_gt.c b/lib/igt_gt.c
index d8cccb800..9107dd2a1 100644
--- a/lib/igt_gt.c
+++ b/lib/igt_gt.c
@@ -35,6 +35,7 @@
 #include "drmtest.h"
 #include "i915/gem.h"
 #include "i915/gem_engine_topology.h"
+#include "igt_amd.h"
 #include "igt_aux.h"
 #include "igt_core.h"
 #include "igt_gt.h"
@@ -413,6 +414,9 @@ void igt_post_hang_ring(int fd, igt_hang_t arg)
  * recover from situations where the hangcheck didn't trigger and/or the gpu is
  * stuck, either because the test manually disabled gpu resets or because the
  * test hit an hangcheck bug
+ *
+ * On amdgpu, this uses the amdgpu_gpu_recover debugfs interface instead, and
+ * returns once the reset is done. See igt_amd_gpu_recover().
  */
 void igt_force_gpu_reset(int drm_fd)
 {
@@ -420,6 +424,11 @@ void igt_force_gpu_reset(int drm_fd)
 
 	igt_debug("Triggering GPU reset\n");
 
+	if (is_amdgpu_device(drm_fd)) {
+		igt_amd_gpu_recover(drm_fd);
+		return;
+	}
+
 	if (is_xe_device(drm_fd))
 		xe_force_gt_reset_all(drm_fd);
 
-- 
2.98.0

