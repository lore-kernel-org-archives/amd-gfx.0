Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695F2606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V6075Q80
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDB6B112ECA;
	Fri,  4 Dec 2026 10:58:20 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010038.outbound.protection.outlook.com
 [52.101.193.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB43A112ECA
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:57:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bm2lcMKW4gYCmKUqmmtMpOGFzrn52ALC/df5ymyCyO/D+fMuU2cNz150vU64Bgw4t0j/auF+JHeiocVEny9dyDaLWxXEyCQmmMKtnqjZXEJ+od/EMx3H++zm+jWX9xAstEkUb2/mUxDAebOIcJ/wLYoagCiJppZBXswGn8Yz9u9SHw1j1PTk7h5QW5yiKhKUJ7OmX/WEtlM/cItv1U+sH31NMj5ckyJK8w/zkEbEnaqWKt1FKRTmQ4zyPrFI7uMrxIHqqG8WKBA3hZgOTXED+tAZpcDq29IPWkBDmsDaNJbguzWc4xaqiDCPJ4FY1qbs7blRQuwKkdiT1CARSS41eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z6iZS1MeDB18p0lwrXqQw/QG6BSig0fITpqMpXAN274=;
 b=XOOtbliBdsywiEKGJ9JE58KpLKJJ0UCo2ebJT2OTt4yv/iZk4Rbz6iDrzcIeFwi7uS+m4EWA9z9X6BnRLLGSqs91Toa88i0we02kZA3rLoN0GiEXswhpoNaQ6yx758nJ2S1j+OX1nYOEMWxkcJGk+nGLavEWf6d/r/KZpQuJZHZekKFx6TSegJF9FQ/c5dcvQJKkJerD2ern+ET3m7GiGBW+OFSha3RfzV5augsc2WVXOl6ePfaIQnXxMMSXNfE1J2cw/Imge1/0+bG/NJ2wXeTpTNkPoNgnyBl59+jH+m08erfR2t9JLMvIcQKJtpqrxYHbQg/pqGznG8SqL8uIMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z6iZS1MeDB18p0lwrXqQw/QG6BSig0fITpqMpXAN274=;
 b=V6075Q80QfYsVDjMuHP+8fv6Yfg6ECKEwqhO9MPPKvdnKY5AbpZrxTPEXHriC9znOXsZekrXKJzQhRFai+E6lECiKdgIXOXb22MOUb5sH91DIP220xEpV9TOh4Qz7C6lt38/DzwXhwAWl4XevupsiAZcm2h4gG02RLClAd5HLew=
Received: from PH8P223CA0015.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::34)
 by MW4PR12MB6705.namprd12.prod.outlook.com (2603:10b6:303:1e3::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:57:47 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:510:2db:cafe::8f) by PH8P223CA0015.outlook.office365.com
 (2603:10b6:510:2db::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:57:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:57:46 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:57:46 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:57:45 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:57:44 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 34/34] drm/amd/sriov: add VF guard event limits
Date: Fri, 4 Dec 2026 18:57:38 +0800
Message-ID: <c4dc67096c91e89349dd1e075471be1df0c81ec7.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|MW4PR12MB6705:EE_
X-MS-Office365-Filtering-Correlation-Id: cdeb7563-5d8c-4785-0d0e-08df51f56e60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 8LeF3nBcnHzMaYlz+Krivq806K0n4eCdvPz8z48/xh6myJQ3AkthHE0KCMCkEB8fLsrAsl9Off8ux/76q5E9vVcq0BlBrJUevxGiYDgxM9PhKRUo6yplrR2KZtHXRbULiqdVSzfCBHaGVAwNs9TNuTHAzTHoy9wLh9UFuDvazpM6gA5GU5MEwKbNU+jbm+e2d7V4KHZ252NpZcOdXdrLSfZ/oH9MqzcWYPDaTOTMYT8rU1faWn1zocKknIZk/ZRL+3EMzNGhq4okiN0NKPeJT45b70mvcj0zhXL2cg5977d6AfrMNe6tjrZKDgNiC05MYpfAeYLxYTu1WCtJG1bdCKdp5Ek7L2RJA3kaEq5XERrEWrigw0VoCNlq1tRD6qs6yKnIceCBwxO3lMxnKX/oz2E7rMKLiMxvw+mNvhcq8Zfh2x6Nh267R6H3vet4Ve14Prv7kc14lSxk0Y9mLaa5CbSfJOmhg5Ja+JpJt1liqh5GWmBzmdxWNoBNlpu7g+DS/t+YpfKk8d8g688z/65LoAybpdl8j7BjNkke1ap9++RSxt/iyfe8sXLDQw5Bqh+WiCZO3EfbDf7Oj7H6wjRl8Ip4buzuzFxaUIt5xd3ol3DbhzOwJR7ZdSZoo8NGok3L5cNm8TRtUkTIPuFFOOKP6bQ0NIiHRuCabjddCD75XEksEaVXmjYZ23F/ukGYz5Dj0rICGwF65xfujgxx+uEs8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qZXbHhhFu2unE72ewtWjQ1TQyTaf5h980CZNFaKns+OMmWBN/xEvJZ6uzOvQ24anEi7OkpoEb2MSoz7AFe/mkyXPBeevgbHssq9u9V1ONAO3D+H3dr6JHJkqiFVkO0EpZa5SL5kcQwj86m94wth40hO1wAUa2Dgvb1ZP3CioHKrqqYpi3dmizgYhoFN9bwWfU7pSs4aHYXV8qBEX+n5D/3hkWrq3PnBc1EC+XzN3MGO8cqkvOc5tG6qTY4wSwI1odaqHgpFyAjRe1Z+SUOA2vlJZJ+oLX9ynXUy9MlFb002jT6HaB2jolWcLGlWdx7EbSiXhpTRHSeJlxylpYIJmwJVk2Y/mfxZvVTHoNvGAlUw8zkcLxpWIUTCDs/ugRMciTBbX9Pwwu9iVFFCFXOyvpBT4YLZlvgLjaUyMv6iCUVmxBB04TARAh+IOFBRqj4Br
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:57:46.9274 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cdeb7563-5d8c-4785-0d0e-08df51f56e60
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6705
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Track repeated VF guard events per VF and reject new scheduler requests
that exceed configured thresholds before they enter the event queue.
Reset guard state on VF teardown.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/Makefile            |   1 +
 drivers/gpu/drm/amd/sriov/sriov_guard.c       | 255 ++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_guard.h       | 100 +++++++
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c     |  21 ++
 drivers/gpu/drm/amd/sriov/sriov_sched.c       |   8 +
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c |  43 +++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |   2 +
 7 files changed, 430 insertions(+)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_guard.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_guard.h

diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index e2b514ce7e66..31cb96c06aad 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -35,6 +35,7 @@ AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
 AMD_SRIOV_FILES += ../sriov/sriov_ffbm.o
 AMD_SRIOV_FILES += ../sriov/sriov_vfmgr.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched.o
+AMD_SRIOV_FILES += ../sriov/sriov_guard.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event_dispatch.o
 AMD_SRIOV_FILES += ../sriov/sriov_sched_event_handlers.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.c b/drivers/gpu/drm/amd/sriov/sriov_guard.c
new file mode 100644
index 000000000000..952941be6a11
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.c
@@ -0,0 +1,255 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include <linux/jiffies.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "sriov_guard.h"
+#include "sriov_sched_event.h"
+
+static void
+sriov_guard_set_event_default_interval(
+	struct sriov_guard_event_state *event,
+	enum sriov_guard_event event_id)
+{
+	switch (event_id) {
+	case SRIOV_GUARD_EVENT_EXCLUSIVE_MOD:
+		event->interval =
+			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_EXCLUSIVE_INTERVAL_MS);
+		break;
+	case SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT:
+		event->interval =
+			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_EXCLUSIVE_TIMEOUT_INTERVAL_MS);
+		break;
+	case SRIOV_GUARD_EVENT_ALL_INT:
+		event->interval =
+			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_INTERRUPT_INTERVAL_MS);
+		break;
+	case SRIOV_GUARD_EVENT_RAS_ERR_COUNT:
+	case SRIOV_GUARD_EVENT_RAS_CPER_DUMP:
+	case SRIOV_GUARD_EVENT_RAS_BAD_PAGES:
+	case SRIOV_GUARD_EVENT_RAS_CHK_CRITI:
+		event->interval =
+			msecs_to_jiffies(SRIOV_GUARD_DEFAULT_RAS_TELEMETRY_INTERVAL_MS);
+		break;
+	default:
+		event->interval = 0;
+		break;
+	}
+}
+
+static void
+sriov_guard_set_event_default_threshold(
+	struct sriov_guard_event_state *event,
+	enum sriov_guard_event event_id)
+{
+	switch (event_id) {
+	case SRIOV_GUARD_EVENT_EXCLUSIVE_MOD:
+		event->threshold =
+			SRIOV_GUARD_DEFAULT_EXCLUSIVE_THRESHOLD;
+		break;
+	case SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT:
+		event->threshold =
+			SRIOV_GUARD_DEFAULT_EXCLUSIVE_TIMEOUT_THRESHOLD;
+		break;
+	case SRIOV_GUARD_EVENT_ALL_INT:
+		event->threshold =
+			SRIOV_GUARD_DEFAULT_INTERRUPT_THRESHOLD;
+		break;
+	case SRIOV_GUARD_EVENT_RAS_ERR_COUNT:
+	case SRIOV_GUARD_EVENT_RAS_CPER_DUMP:
+	case SRIOV_GUARD_EVENT_RAS_BAD_PAGES:
+	case SRIOV_GUARD_EVENT_RAS_CHK_CRITI:
+		event->threshold =
+			SRIOV_GUARD_DEFAULT_RAS_TELEMETRY_THRESHOLD;
+		break;
+	default:
+		event->threshold = 0;
+		break;
+	}
+}
+
+static void
+sriov_guard_set_event_name(struct sriov_guard_event_state *event,
+			   enum sriov_guard_event event_id)
+{
+	static const char * const names[SRIOV_GUARD_EVENT_MAX] = {
+		[SRIOV_GUARD_EVENT_EXCLUSIVE_MOD] = "EXCLUSIVE_MOD",
+		[SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT] =
+			"EXCLUSIVE_TIMEOUT",
+		[SRIOV_GUARD_EVENT_ALL_INT] = "ALL_INT",
+		[SRIOV_GUARD_EVENT_RAS_ERR_COUNT] = "RAS_ERR_COUNT",
+		[SRIOV_GUARD_EVENT_RAS_CPER_DUMP] = "RAS_CPER_DUMP",
+		[SRIOV_GUARD_EVENT_RAS_BAD_PAGES] = "RAS_BAD_PAGES",
+		[SRIOV_GUARD_EVENT_RAS_CHK_CRITI] = "RAS_CHK_CRITI",
+	};
+
+	strscpy(event->name, names[event_id] ?: "UNKNOWN", sizeof(event->name));
+}
+
+void sriov_guard_vf_init(struct sriov_sched_vf *vf)
+{
+	struct sriov_guard_event_state *event;
+	enum sriov_guard_event event_id;
+
+	for (event_id = 0; event_id < SRIOV_GUARD_EVENT_MAX;
+	     event_id++) {
+		event = &vf->guard.event[event_id];
+		sriov_guard_set_event_name(event, event_id);
+		sriov_guard_set_event_default_interval(event, event_id);
+		sriov_guard_set_event_default_threshold(event, event_id);
+		spin_lock_init(&event->lock);
+		event->state = SRIOV_GUARD_EVENT_NORMAL;
+	}
+
+	vf->guard.state = SRIOV_GUARD_ENABLED;
+	sriov_guard_vf_reset(vf);
+}
+
+void sriov_guard_vf_remove(struct sriov_sched_vf *vf)
+{
+	vf->guard.state = SRIOV_GUARD_DISABLED;
+	sriov_guard_vf_reset(vf);
+}
+
+void sriov_guard_vf_reset(struct sriov_sched_vf *vf)
+{
+	struct sriov_guard_event_state *event;
+	enum sriov_guard_event event_id;
+	unsigned long interval;
+	unsigned long flags;
+	u32 threshold;
+
+	vf->guard.ov_event = 0;
+
+	for (event_id = 0; event_id < SRIOV_GUARD_EVENT_MAX;
+	     event_id++) {
+		event = &vf->guard.event[event_id];
+		spin_lock_irqsave(&event->lock, flags);
+		interval = event->interval;
+		threshold = event->threshold;
+		if (!interval)
+			sriov_guard_set_event_default_interval(event, event_id);
+		if (!threshold)
+			sriov_guard_set_event_default_threshold(event,
+								event_id);
+		event->amount = 0;
+		event->active = 0;
+		event->origin_idx = 0;
+		memset(event->record, 0, sizeof(event->record));
+		event->state = SRIOV_GUARD_EVENT_NORMAL;
+		spin_unlock_irqrestore(&event->lock, flags);
+	}
+}
+
+static int
+sriov_guard_delete_expired_event(struct sriov_guard *guard)
+{
+	struct sriov_guard_event_state *event;
+	enum sriov_guard_event event_id;
+	unsigned long flags;
+	u32 idx;
+
+	for (event_id = 0; event_id < SRIOV_GUARD_EVENT_MAX;
+	     event_id++) {
+		event = &guard->event[event_id];
+
+		spin_lock_irqsave(&event->lock, flags);
+		while (event->active > 0) {
+			idx = event->origin_idx;
+			if (time_before(jiffies,
+					event->record[idx] + event->interval))
+				break;
+
+			event->active--;
+			event->state = SRIOV_GUARD_EVENT_NORMAL;
+			event->origin_idx = (idx + 1) % event->threshold;
+		}
+		spin_unlock_irqrestore(&event->lock, flags);
+	}
+
+	return 0;
+}
+
+u32 sriov_guard_is_event_full(struct amdgpu_device *adev,
+			      unsigned int vf_idx,
+			      enum sriov_guard_event event_id)
+{
+	struct sriov_guard *guard;
+
+	if (vf_idx >= adev->sriov->sched.num_vfs ||
+	    event_id >= SRIOV_GUARD_EVENT_MAX)
+		return 0;
+
+	guard = &adev->sriov->sched.vfs[vf_idx].guard;
+	if (guard->state != SRIOV_GUARD_ENABLED)
+		return 0;
+
+	return guard->event[event_id].state;
+}
+
+int sriov_guard_add_active_event(struct amdgpu_device *adev,
+				 unsigned int vf_idx,
+				 enum sriov_guard_event event_id)
+{
+	struct sriov_guard *guard;
+	struct sriov_guard_event_state *event;
+	unsigned long flags;
+	u32 idx;
+
+	if (vf_idx >= adev->sriov->sched.num_vfs ||
+	    event_id >= SRIOV_GUARD_EVENT_MAX)
+		return -EINVAL;
+
+	guard = &adev->sriov->sched.vfs[vf_idx].guard;
+	if (guard->state != SRIOV_GUARD_ENABLED)
+		return -EINVAL;
+
+	sriov_guard_delete_expired_event(guard);
+
+	event = &guard->event[event_id];
+	spin_lock_irqsave(&event->lock, flags);
+
+	if (event->active >= event->threshold) {
+		event->state = SRIOV_GUARD_EVENT_OVERFLOW;
+		guard->ov_event++;
+		spin_unlock_irqrestore(&event->lock, flags);
+		dev_warn(adev->dev,
+			 "SR-IOV guard: VF%u %s overflow threshold=%u\n",
+			 vf_idx, event->name, event->threshold);
+		return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
+	}
+
+	idx = (event->origin_idx + event->active) % event->threshold;
+	event->record[idx] = jiffies;
+	event->active++;
+	event->amount++;
+	event->state = event->active == event->threshold ?
+		SRIOV_GUARD_EVENT_FULL :
+		SRIOV_GUARD_EVENT_NORMAL;
+
+	spin_unlock_irqrestore(&event->lock, flags);
+	return 0;
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.h b/drivers/gpu/drm/amd/sriov/sriov_guard.h
new file mode 100644
index 000000000000..f8c09ceebcff
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.h
@@ -0,0 +1,100 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __SRIOV_GUARD_H__
+#define __SRIOV_GUARD_H__
+
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+struct amdgpu_device;
+struct sriov_sched_vf;
+
+enum sriov_guard_event {
+	SRIOV_GUARD_EVENT_EXCLUSIVE_MOD = 1,
+	SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT = 2,
+	SRIOV_GUARD_EVENT_ALL_INT = 3,
+	SRIOV_GUARD_EVENT_RAS_ERR_COUNT = 4,
+	SRIOV_GUARD_EVENT_RAS_CPER_DUMP = 5,
+	SRIOV_GUARD_EVENT_RAS_BAD_PAGES = 6,
+	SRIOV_GUARD_EVENT_RAS_CHK_CRITI = 8,
+	SRIOV_GUARD_EVENT_MAX,
+
+	SRIOV_GUARD_ALL,
+};
+
+#define SRIOV_GUARD_DISABLED			0
+#define SRIOV_GUARD_ENABLED			1
+#define SRIOV_GUARD_EVENT_NORMAL			0
+#define SRIOV_GUARD_EVENT_FULL			1
+#define SRIOV_GUARD_EVENT_OVERFLOW		2
+#define SRIOV_GUARD_EVENT_OVERFLOW_ERR		(-100)
+
+#define SRIOV_GUARD_MAX_EXCLUSIVE_MOD		10
+#define SRIOV_GUARD_MAX_EXCLUSIVE_TIMEOUT	3
+#define SRIOV_GUARD_MAX_ALL_INT			57
+#define SRIOV_GUARD_MAX_RAS_TELEMETRY		15
+#define SRIOV_GUARD_MAX_RECORDS			\
+	SRIOV_GUARD_MAX_ALL_INT
+
+#define SRIOV_GUARD_DEFAULT_INTERRUPT_INTERVAL_MS		60000
+#define SRIOV_GUARD_DEFAULT_INTERRUPT_THRESHOLD		56
+#define SRIOV_GUARD_DEFAULT_EXCLUSIVE_INTERVAL_MS	60000
+#define SRIOV_GUARD_DEFAULT_EXCLUSIVE_THRESHOLD		9
+#define SRIOV_GUARD_DEFAULT_EXCLUSIVE_TIMEOUT_INTERVAL_MS 500000
+#define SRIOV_GUARD_DEFAULT_EXCLUSIVE_TIMEOUT_THRESHOLD	2
+#define SRIOV_GUARD_DEFAULT_RAS_TELEMETRY_INTERVAL_MS	60000
+#define SRIOV_GUARD_DEFAULT_RAS_TELEMETRY_THRESHOLD	15
+
+struct sriov_guard_event_state {
+	char name[32];
+	/* Protects the counters and event records below. */
+	spinlock_t lock;
+	u32 state;
+	u32 amount;
+	u32 threshold;
+	u32 active;
+	u32 origin_idx;
+	unsigned long interval;
+	unsigned long record[SRIOV_GUARD_MAX_RECORDS];
+};
+
+struct sriov_guard {
+	u32 state;
+	u32 ov_event;
+	struct sriov_guard_event_state
+		event[SRIOV_GUARD_EVENT_MAX];
+};
+
+void sriov_guard_vf_init(struct sriov_sched_vf *vf);
+void sriov_guard_vf_remove(struct sriov_sched_vf *vf);
+void sriov_guard_vf_reset(struct sriov_sched_vf *vf);
+int sriov_guard_add_active_event(struct amdgpu_device *adev,
+				 unsigned int vf_idx,
+				 enum sriov_guard_event event_id);
+u32 sriov_guard_is_event_full(struct amdgpu_device *adev,
+			      unsigned int vf_idx,
+			      enum sriov_guard_event event_id);
+
+#endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
index a218918990b2..612abe1f48a4 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
@@ -25,6 +25,7 @@
 #include "amdgpu.h"
 #include "sriov.h"
 #include "amdgv_sriovmsg.h"
+#include "sriov_guard.h"
 
 #define SRIOV_MAILBOX_DATA_LEN	4
 
@@ -136,6 +137,16 @@ static void sriov_mailbox_handle_vf2pf_valid(struct amdgpu_device *adev,
 	u32 event;
 	int r;
 
+	r = sriov_guard_add_active_event(
+		adev, vf_idx, SRIOV_GUARD_EVENT_ALL_INT);
+	if (r == SRIOV_GUARD_EVENT_OVERFLOW_ERR) {
+		adev->sriov->sched.dropped_event_cnt++;
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u interrupt guard overflow dropped=%llu\n",
+			 vf_idx, adev->sriov->sched.dropped_event_cnt);
+		return;
+	}
+
 	r = sriov_mailbox_receive_msg(adev, vf_idx, &msg_data[0],
 				      &msg_data[1], &msg_data[2],
 				      &msg_data[3]);
@@ -178,6 +189,16 @@ static void sriov_mailbox_handle_pf2vf_ack(struct amdgpu_device *adev,
 {
 	int r;
 
+	r = sriov_guard_add_active_event(
+		adev, vf_idx, SRIOV_GUARD_EVENT_ALL_INT);
+	if (r == SRIOV_GUARD_EVENT_OVERFLOW_ERR) {
+		adev->sriov->sched.dropped_event_cnt++;
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u PF->VF ack guard overflow dropped=%llu\n",
+			 vf_idx, adev->sriov->sched.dropped_event_cnt);
+		return;
+	}
+
 	r = sriov_mailbox_clear_valid_msg(adev, vf_idx);
 	if (r)
 		dev_warn(adev->dev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched.c b/drivers/gpu/drm/amd/sriov/sriov_sched.c
index 1c07c756d7f6..bf8991f4f45d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched.c
@@ -24,6 +24,7 @@
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_guard.h"
 #include "sriov_sched_switch.h"
 
 static void sriov_sched_reset_vf_runtime_state(struct sriov_sched_vf *vf);
@@ -32,6 +33,7 @@ void sriov_sched_init_vf_state(struct amdgpu_device *adev,
 			       struct sriov_sched_vf *vf)
 {
 	sriov_sched_reset_vf_runtime_state(vf);
+	sriov_guard_vf_reset(vf);
 }
 
 static void
@@ -68,6 +70,9 @@ static int sriov_sched_sw_init(struct amdgpu_device *adev)
 	for (i = 0; i < SRIOV_MAX_VF_SLOT; i++)
 		sriov_sched_reset_vf_runtime_state(&sched->vfs[i]);
 
+	for (i = 0; i < sched->num_vfs; i++)
+		sriov_guard_vf_init(&sched->vfs[i]);
+
 	sched->setup_vf_timeslice = true;
 
 	sriov_sched_event_queue_init(adev);
@@ -88,9 +93,12 @@ static int sriov_sched_sw_init(struct amdgpu_device *adev)
 static int sriov_sched_sw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int i;
 
 	sriov_sched_event_queue_process_fini(adev);
 	sriov_sched_event_queue_fini(adev);
+	for (i = 0; i < sched->num_vfs; i++)
+		sriov_guard_vf_remove(&sched->vfs[i]);
 	sched->num_vfs = 0;
 	sched->sw_init = false;
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index f6d73acc9360..2c2522dfa93b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -29,6 +29,7 @@
 #include "amdgpu.h"
 #include "amdgpu_psp.h"
 #include "sriov.h"
+#include "sriov_guard.h"
 #include "sriov_sched_switch.h"
 #include "sriov_sched_event_dispatch.h"
 #include "sriov_sched_event_priv.h"
@@ -53,6 +54,9 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
 	const struct sriov_sched_event_desc *desc;
+	struct sriov_sched_vf *vf;
+	int r;
+
 	if (!sched->hw_init || !sched->wq)
 		return -EINVAL;
 	if (!sriov_sched_vf_idx_valid(sched, vf_idx))
@@ -62,6 +66,43 @@ static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 	if (!desc || desc->priority >= SRIOV_SCHED_EVENT_PRIO_MAX)
 		return -EINVAL;
 
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID) {
+		if (id >= SRIOV_EVENT_REQ_GPU_INIT &&
+		    id <= SRIOV_EVENT_REQ_GPU_INIT_DATA)
+			return -EINVAL;
+		return 0;
+	}
+
+	vf = &sched->vfs[vf_idx];
+
+	switch (id) {
+	case SRIOV_EVENT_REQ_GPU_INIT:
+	case SRIOV_EVENT_REQ_GPU_RESET:
+		r = sriov_guard_add_active_event(
+			adev, vf_idx, SRIOV_GUARD_EVENT_EXCLUSIVE_MOD);
+		if (r == SRIOV_GUARD_EVENT_OVERFLOW_ERR)
+			return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
+		break;
+	case SRIOV_EVENT_REQ_GPU_FINI:
+		r = sriov_guard_add_active_event(
+			adev, vf_idx, SRIOV_GUARD_EVENT_EXCLUSIVE_MOD);
+		if (vf->state != SRIOV_SCHED_VF_ACTIVE &&
+		    r == SRIOV_GUARD_EVENT_OVERFLOW_ERR)
+			return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
+		break;
+	default:
+		break;
+	}
+
+	if (id == SRIOV_EVENT_REQ_GPU_INIT ||
+	    id == SRIOV_EVENT_REQ_GPU_FINI ||
+	    id == SRIOV_EVENT_REQ_GPU_RESET) {
+		if (sriov_guard_is_event_full(
+			    adev, vf_idx,
+			    SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT))
+			return SRIOV_GUARD_EVENT_OVERFLOW_ERR;
+	}
+
 	return 0;
 }
 
@@ -619,6 +660,8 @@ void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 		SRIOV_VF_ACCESS_DOORBELL |
 		SRIOV_VF_ACCESS_MMIO_REG_WRITE);
 
+	sriov_guard_add_active_event(
+		adev, vf_idx, SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT);
 	if (!adev->sriov->nbio_funcs ||
 	    !adev->sriov->nbio_funcs->gpuiov_set_vf_access)
 		sriov_sched_context_save(
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
index 8f274bd2c26b..37a582b2d4e2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.h
@@ -34,6 +34,7 @@
 #include <linux/workqueue.h>
 
 #include "sriov_gpuiov.h"
+#include "sriov_guard.h"
 #include "sriov_mailbox.h"
 #include "sriov_sched_event_data.h"
 #include "sriov_sched_switch.h"
@@ -97,6 +98,7 @@ struct sriov_sched_vf {
 	u32 guest_gpu_init_flags;
 	u32 guest_crit_region_caps;
 	u32 guest_crit_region_version;
+	struct sriov_guard guard;
 };
 
 struct sriov_sched {
-- 
2.34.1

