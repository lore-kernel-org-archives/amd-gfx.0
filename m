Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902BC606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y4Rt1lJq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F24A010F2D6;
	Thu, 31 Dec 2026 07:15:21 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010047.outbound.protection.outlook.com [52.101.201.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FFC910F2C5
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ocdpOM2PCc6fzhNQQnL0Oxwb90TMng+O88mcw6JK1dbQcLDiU1mndpkSwR7wBtcCpxmZBP0q1JSNuv9iZmSm/So7LWpmyUZnKIJHzS4RsHMfKJpv+8o7/VX4gZZO6+CwPtXDibaQahIlMZsPKeD/VxvKTtzS1SRERDtSiIoRlzUEg7A5JyGSdZ0Wkj4O6TbFEVTn811bPWuTFNHarBNWLBG3SniBodLoF390LMCi+G00dTqtDyg7/752OZQNYMCYGH1T8QY5iBEpmQPwlA8WqK2NS2tncr2GhLqfnnJ6xdDGcKECJueBQYzNka8PJarPzA4kTgcRhXcZgb2E2J4idQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DQGUi/JsBpxH2y2fVrntvZkU6Q7H8TUnRNjxlKeaUf0=;
 b=vMTp3Y6XWSbEzgOVXQEIpkX3wffkNMHJuL+s0JDmaHAzeZ4oQfXDV4Asp7AvpCttBeQytWjB2FLz0oIwjiLyYQvb10QrRBZtJmF2RM3FxP1ucxE6VJOvr4llgKs/veLNSBLPuB37fkmAZeAUX/+ga1Z+dTyDpt/P0BiEHKQAMbu9LxNd9Bh24giBdXmt75mOagUH49ovVgznRJk0QrfK8ofFGXUXQKAyQwfOzodYkEFK7WFdBHqddmgmI2/4RunU85X+1c2NqMSoZ0yLkGo9VcvG3Hx12VQ9fgRDpIjkdzjd+dbiEkpcce+RAg08Aqs3Fx2vIN3Ole2E5bPNVRgTQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DQGUi/JsBpxH2y2fVrntvZkU6Q7H8TUnRNjxlKeaUf0=;
 b=Y4Rt1lJqo6888cRaV6xZgkWu5U1UXcWYrYKcfWCocI6ZygEfa0XeIRq1gx8I0qwaPNg7z5LjhZ2AWYiAv95I1+zuuSbjtJlFNWHXKMVa0kLd1C/0cBzl2Y+Wr42OgWOHp4Hs4JUo3kCKSNDtAAyIvVLImTvM8jJb2sZjGt4g7T8=
Received: from PH8P220CA0020.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::12)
 by PH0PR12MB999087.namprd12.prod.outlook.com (2603:10b6:510:38f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:15:06 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::10) by PH8P220CA0020.outlook.office365.com
 (2603:10b6:510:345::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:15:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:15:05 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:15:00 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 44/46] drm/amd/ras: check RMA status before retiring bad pages
Date: Thu, 31 Dec 2026 15:11:20 +0800
Message-ID: <20261231071122.3105806-44-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|PH0PR12MB999087:EE_
X-MS-Office365-Filtering-Correlation-Id: ae4453b4-add6-4c8c-c594-08df670dcbbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|23010399003|36860700016|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0xwqIYhtfWpEs0v/lAlJtqlq5hjPcS32tK4bmYzXNMvtgqUM5SCUnf7MMZ4cdqhZzCqNyKizP2tUIJgdgKEKiiyihudjIggU07NevbU/QSs7jEArBKADd8nK6hl7IX2fJsKAYCaJsty5ozZ0pzPsToqsSgZp/DsSZ49VcWTYLlrYAqemqp1ivnrMNRXottLx3ggUzYMlY6xEDK/ZCO00FQhkgQkdPsBJAgk5TZlM+FhalZyBwMFnKjWZ86LvaUiYJ5MIM9hOG/lDAtk56Qeccmwz7IApdAZNagxDhxxUxV1eh1A5w2tOUuNwcXDOM2i1NzI4dLtW0Ewp//fwbI4d6LL1dHA6aqTnqy5T9Mzh0zHhwntOlPJw1bzO4lj6Mvk7KJQvHKd4M1XLqWynRDyXk8CpW+w/kd77sGTvQvzmcX7szJ4FgaBT7EDjcABYgzN3cOVVO6QvExc0MAt/4GhkzXjbJPqVqVXKUPepWEhGgBYqsSk/ZKtRvaiN1DgDdk9aBTs2JRcnTYgWsF1GvaA6kYoizx7QRX1uew+1cRFEo+XofD/17yrBHkQt7NHK80oWrkBNhEgKd8OOloYtB4W7eg3dTwpyQXVFs39+PMFXpwhgUUL8oIxfVz4dWuj3rWNhd4y241N6GiYp04i9Jb3Mh5MQnH0QnYziQGxM+poOj2tEB1XKYKsLngC0v6weNE+uYb0nbbotXU3ZKGp2YEaoWQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(23010399003)(36860700016)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fT8Rcv8lklaL3IeYvri+PUjosCBeEjao23Abd25DLtctHLLW854+Ipq+rSwTHxyhEOaV+lY7xbQvtaJSkrKszqnQFto7JS7NKDUh0GKlwzQAORKFGIlHkF7KxObYtFYsRvrieYOIVQq0e/P/+D9MY0rHYqbpV/TR1mFhxzp0vkSQQYEZ870cZ828w0Hbl/ewA2MEesno/QL7BAa2Brq1CUFilTVorN1ESla5NB3EVd7SR707LWa9onqTyC1YqfFLeUOhiY+dFsHNIR1VMpxjpihsuWmisjuBXNETmCQ+a0h92z3DkP98wfiKhUMUS6101BVStI9fjmm16fnwraWNoJdMcItdjEZ7Zb9Qo07zRtAX4zOie1Vmux8HJ7JUoaRdm9QJbqpp3LyXR5LxhGkPqbhslJs8byqrO9WveFOvXs6LIy2k41oLWJHnGw3XXnnA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:15:05.9753 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae4453b4-add6-4c8c-c594-08df670dcbbf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999087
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

Bad pages were retired before the RMA status was checked: on probe of
an RMA device all saved pages were dumped and reserved right before
the driver load got rejected, and at runtime the driver could retire
and append records while PMFW is erasing the EEPROM of an RMA device.

Check the RMA status first and skip the retirement once the device is
RMA, and latch is_rma on the early init path since the driver load
rejection depends on it.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>

Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/core.c        | 12 ++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_process.c | 12 ++++++++----
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ras/core/core.c
index aa0e51dc1dd3..7fc711065a43 100644
--- a/drivers/gpu/drm/amd/ras/core/core.c
+++ b/drivers/gpu/drm/amd/ras/core/core.c
@@ -296,6 +296,18 @@ static int ras_core_eeprom_recovery(struct ras_core_context *ras_core)
 	if (!ras_core_retire_page_supported(ras_core))
 		return 0;
 
+	/* Retiring pages is pointless on an RMA device, the driver load
+	 * is rejected or the gpu work is stopped anyway.
+	 */
+	if (ras_eeprom_mgr_get_gpu_op_status(ras_core) == RAS_GPU_OP_STATUS_RMA &&
+	    ras_core->config->mp1_ip_version == IP_VERSION(15, 0, 8)) {
+		/* Other RMA checks only look at is_rma, keep them consistent. */
+		ras_core->is_rma = true;
+		RAS_DEV_ERR(ras_core->dev,
+			"Device is RMA, skip bad page retirement!\n");
+		return -EPERM;
+	}
+
 	count = ras_eeprom_mgr_get_record_count(ras_core);
 	if (count <= 0)
 		return count;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index 430f3bbd8ea6..f4fcf747edb9 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -187,10 +187,6 @@ int ras_process_handle_ras_event(struct ras_core_context *ras_core)
 	ras_aca_clear_fatal_flag(ras_core);
 	ras_umc_log_pending_bad_bank(ras_core);
 
-	if (ras_core_retire_page_supported(ras_core) &&
-	    ras_eeprom_mgr_fw_record_enabled(ras_core))
-		ras_umc_dump_fw_records(ras_core);
-
 	if (ras_core_gpu_is_rma(ras_core) ||
 	    ras_eeprom_mgr_get_gpu_op_status(ras_core) == RAS_GPU_OP_STATUS_RMA) {
 		struct ras_reset_info rma_reset = {
@@ -209,6 +205,14 @@ int ras_process_handle_ras_event(struct ras_core_context *ras_core)
 		return -ERESTART;
 	}
 
+	/* Retire pages only after the RMA check, there is no point in
+	 * retiring pages on a device whose gpu work is about to stop, and
+	 * PMFW may be erasing the EEPROM of an RMA device at the same time.
+	 */
+	if (ras_core_retire_page_supported(ras_core) &&
+	    ras_eeprom_mgr_fw_record_enabled(ras_core))
+		ras_umc_dump_fw_records(ras_core);
+
 	do {
 		umc_event_count = atomic_read(&ras_proc->umc_interrupt_count);
 		ret = ras_process_umc_event(ras_core, umc_event_count);
-- 
2.43.0

