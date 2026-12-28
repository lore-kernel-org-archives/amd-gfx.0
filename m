Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CD0606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WfMP8DvC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C861210EAA7;
	Mon, 28 Dec 2026 02:53:46 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011068.outbound.protection.outlook.com [40.107.208.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DFBB10E942
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:53:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UZkrWVSbVfdcnOCA1i7JlS2FnH8Kwqo+uUpJh/ABCLQHfaZaDZc1zWy4Lp/HLFlMSWkuzvAEejix7fMyOPWbbGFVzanAsiP1k+0EX+YB5448I7UcKm6wSqgb9iZi/u5pL0ngIpUmt/CWJwuT/RvBqhYvqLepcRrrJTiqKT+VfnNIwUaX515R25H/Wg1m9SSOrHA4qzZzXKW9r9MuM2ONpbHNQ6P+QXsOdIXtC7MoEJopYzdWvHiOPOb4Z3zwd+M2LFHuub8SNMjdpWpmvaeaT12/BDeyIa0/92s2L/3Uc7B4u1z2J5QZi3WQhzNlh5gn8FtSq5tj95pszD01oKdAgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qIOZdN8G3r1C1+XfzezP+uB7SGko+XfgmC+XWLAdofI=;
 b=uu50fv70v+A66ks2zslM2rtusaWtoO1woMUpDB0tvLfQSo1f7VKIat3hZ5dv+FF4qKENJ6wNVI6F1LKvTn4ml5yFBj0806g5mXjDU0symH7LbHZEz3mXqnx/uPcLDDe0sLQzOLhp5pLjWhS2SUw41ksrQ2wdt+1WIIjDH/dR8jCuhXy8dbUpUFHaDweqHNiZ5b3v0+W2xFqPCt3vp0Jma8Q/KzQ24p5n5y7LNnktkBwwUF+FgCBnxPnUPyBn/pHBOWV3PBozDMrcEW4+ab0+cHnvO+BZ6mwaV0Vo6NwThNvzKViOR5rbxzdFuhBrKe8kqTsWRAT1FD1eV3vUc917kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qIOZdN8G3r1C1+XfzezP+uB7SGko+XfgmC+XWLAdofI=;
 b=WfMP8DvCmMMDpoEn6fw/VaC/N1GjcgiF7rGhrfaW8ZBwM6Y2pedzt4aU0P2J6Ver5a16vL3IS126lqtF/Z2JpGjz3VZWOjRwi4O/O6mJlkPpOG36pWPt2El22uBcC63jysTWqiFsk3rd/OIs2EZqpTeBSy6C7oOZ5/WnXJ/S7p4=
Received: from PH7PR17CA0015.namprd17.prod.outlook.com (2603:10b6:510:324::26)
 by SJ2PR12MB8689.namprd12.prod.outlook.com (2603:10b6:a03:53d::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:32 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:510:324:cafe::40) by PH7PR17CA0015.outlook.office365.com
 (2603:10b6:510:324::26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:31 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:29 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 06/38] drm/amd/ras: add CPER v5.0 helpers for soc v1_0 records
Date: Mon, 28 Dec 2026 10:51:04 +0800
Message-ID: <20261228025136.2488454-6-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|SJ2PR12MB8689:EE_
X-MS-Office365-Filtering-Correlation-Id: 59b2e04a-b446-4039-beb0-08df648dc216
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|3023799007|18002099003|22082099003|261021123027099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: TbwKtvKdb6pRHhQHX6jHeE4vTc2AX6xk2A+SWZps3MM9BDywSimOWurXz4C3KPQCStdSE1Dp8WR0C5CuUKeAPLmf93ZMvSHpxImTGNtT2BaJwzxPaQN77eu7JxOcGRA98LZWRFCV7eKIqD3LyaXA2+aK87E2NZXf+EGHAbvKPLvI59kavQ0SMLSH6b/KVmR8Bm9LUUcYKUqvY5qmedQJpneb8+ZDhcmhygA4QcC8yTrxAgAs/sHG9wnH6sk/RtxBYdKVHt0swxTpQACIkpjp8pb1UQCJR+bNZlQg+drikaRT0gkKxyjiFybagP1JbpdE9JkPvhbrsrX4JgTNTFDpxH3mz9sbEHw/FcnsM8sZ6HkdU0z1hCoKXpzSjdf0uXos0E7A6hLZOWJ97t+n/QH8rKkx7zGxDPSYVQ7ZnHAouM1BLUF5VNNb5Pqsvv2eIrJL1EQBAXkeRyc3vbQEw32ivw4Q+hLXJ8aaXohvMTmZfSl9EF4IOlFccp/jHRn7a4YUhBe5Ckpq0e/rPHDppmCtDkMg87sa1+ZGciGPotJ6YcE7w97wpFClB2Oq4B/8hiQm4OaB6DfAioXGvjM3lVkHxQJJq/2w09Pjyfv/1+jYwz1qiDmyu24eR66CXu4P4xII1aWgTP7Gu1gqIIyB4nmt0ID0RGVRvXUaNeIlbbrCtXaM1i7lACsSm40YX21bUYmatZdoSgN7F6Dj+xSYdylDNw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261021123027099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NCoAJ4Ej4sd1as5NYSTs/rpl7uoz+Hn0JsYeZre6Zy5c6JMf0TZpJSKJ5kGS2kksMO4jEj4cZ7UZ/jI8/a9kbpWHPVBNu7m/a4ZV9PosRRyUepUf/l7mX5PBxQ6pIF3rFjtxF17Lj4FNHhErjzlXntp80RmLt8entwmoIzm0amNoj0XsXV1G6IPyQOC/pqhCEwv4kZZh3C5WhAaSpjgDNOS5csY3rgYgS6jiGyM1O2qbHowAiJ6X+LsjTlJMe19XW4VF48uiIXS+DQSybTgumwJHwn3yqHMo2uQu+aQMYplZvuZjnA1Dl+8qmMopsSXt6H2unHueTXv53dSWGgQ4Jgb9LoluLpg6qR1+XgE8txV7vzPguUw5Kzjuo+aVIxXBayK7aU5KWoPahNLfk+ztzo5LLEckwTuhYdOyvyU5YV6XUf29et37J7u0R0sZ0FeY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:31.7965 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59b2e04a-b446-4039-beb0-08df648dc216
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8689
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

Add ras_cper_v5_0.c with per-version hooks selected on ACA v5. It sets
the section revision, names the FRU text SKT<n>, places the latent error
flag at section descriptor bit 5, and keeps the BOOT notification type
for fatal boot status records. Other ACA versions are unchanged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/Makefile        |  1 +
 drivers/gpu/drm/amd/ras/core/ras_cper.c      | 60 +++++++++++++++----
 drivers/gpu/drm/amd/ras/core/ras_cper.h      |  8 +++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 63 ++++++++++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h | 31 ++++++++++
 5 files changed, 151 insertions(+), 12 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
 create mode 100644 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h

diff --git a/drivers/gpu/drm/amd/ras/core/Makefile b/drivers/gpu/drm/amd/ras/core/Makefile
index 4ecde525cc90..8b2ef6fa283c 100644
--- a/drivers/gpu/drm/amd/ras/core/Makefile
+++ b/drivers/gpu/drm/amd/ras/core/Makefile
@@ -43,6 +43,7 @@ RAS_CORE_FILES = core.o \
 			log_ring.o \
 			ras_bert.o \
 			ras_cper.o \
+			ras_cper_v5_0.o \
 			ras_psp.o \
 			ras_psp_v13_0.o \
 			ras_psp_v15_0.o \
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index ab9495059242..e6ed02ce842d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -25,6 +25,7 @@
 #include "core_status.h"
 #include "log_ring.h"
 #include "ras_cper.h"
+#include "ras_cper_v5_0.h"
 #define ns_to_seconds(ns)   div_u64(ns, NSEC_PER_SEC)
 
 static const struct ras_cper_guid processor_section_type =
@@ -35,6 +36,22 @@ static const struct ras_cper_guid platform_memory_section_type =
 static int ras_cper_get_profile(struct ras_core_context *ras_core,
 		enum ras_log_event event, struct ras_cper_profile **profile);
 
+static const struct ras_cper_ip_func *
+ras_cper_get_ip_func(struct ras_core_context *ras_core)
+{
+	u32 aca_ip_version = 0;
+
+	if (ras_core_get_ip_version(ras_core, RAS_UNIT_ID_ACA, &aca_ip_version))
+		return NULL;
+
+	switch (aca_ip_version) {
+	case IP_VERSION(5, 0, 0):
+		return &ras_cper_func_v5_0;
+	default:
+		return NULL;
+	}
+}
+
 static void cper_get_timestamp(struct ras_core_context *ras_core,
 		struct ras_cper_timestamp *timestamp, uint64_t utc_second_timestamp)
 {
@@ -55,6 +72,7 @@ static void fill_section_hdr(struct ras_core_context *ras_core,
 		struct cper_section_hdr *hdr, struct ras_cper_guid notify_type,
 		enum ras_cper_severity sev, struct ras_log_info *log)
 {
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
 	struct device_system_info dev_info = {0};
 	char record_id[32];
 
@@ -82,24 +100,35 @@ static void fill_section_hdr(struct ras_core_context *ras_core,
 	/* pmfw version should be part of creator_id according to CPER spec */
 	snprintf(hdr->creator_id, 16, "%s", CPER_CREATOR_ID__AMDGPU);
 
-	hdr->notify_type = log->event == RAS_LOG_EVENT_BOOT &&
-		sev == RAS_CPER_SEV_FATAL_UE ? CPER_NOTIFY__MCE : notify_type;
+	hdr->notify_type = notify_type;
+	if (log->event == RAS_LOG_EVENT_BOOT && sev == RAS_CPER_SEV_FATAL_UE &&
+	    !(ip_func && ip_func->boot_notify_kept &&
+	      ip_func->boot_notify_kept(log)))
+		hdr->notify_type = CPER_NOTIFY__MCE;
+}
+
+static void cper_desc_set_latent(struct ras_core_context *ras_core,
+		struct cper_section_desc *descriptor, bool latent)
+{
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
+
+	if (ip_func && ip_func->set_latent_err)
+		ip_func->set_latent_err(descriptor, latent);
+	else
+		descriptor->flag_bits.latent_err = latent;
 }
 
 static int fill_section_descriptor(struct ras_core_context *ras_core,
 		struct cper_section_desc *descriptor, enum ras_cper_severity sev,
 		struct ras_cper_guid sec_type, uint32_t sec_offset, uint32_t sec_len)
 {
+	const struct ras_cper_ip_func *ip_func = ras_core->ras_cper.ip_func;
 	struct device_system_info dev_info = {0};
-	u32 aca_ip_version = 0;
 
 	descriptor->revision_minor		= CPER_SEC__MINOR_REV_1;
 	descriptor->revision_major		= CPER_SEC__MAJOR_REV_22;
-	if (!ras_core_get_ip_version(ras_core, RAS_UNIT_ID_ACA, &aca_ip_version) &&
-	    aca_ip_version == IP_VERSION(5, 0, 0))
-		descriptor->revision_major =
-			!memcmp(sec_type.b, processor_section_type.b, sizeof(sec_type)) ?
-			CPER_SEC__MAJOR_REV_31 : CPER_SEC__MAJOR_REV_32;
+	if (ip_func && ip_func->get_sec_rev_major)
+		descriptor->revision_major = ip_func->get_sec_rev_major(&sec_type);
 	descriptor->sec_offset		= sec_offset;
 	descriptor->sec_length		= sec_len;
 	descriptor->valid_bits.fru_text = 1;
@@ -109,13 +138,18 @@ static int fill_section_descriptor(struct ras_core_context *ras_core,
 
 	ras_core_get_device_system_info(ras_core, &dev_info);
 
-	snprintf(descriptor->fru_text, 20, "OAM%d", dev_info.socket_id);
+	if (ip_func && ip_func->fill_fru_text)
+		ip_func->fill_fru_text(descriptor->fru_text,
+				       sizeof(descriptor->fru_text),
+				       dev_info.socket_id);
+	else
+		snprintf(descriptor->fru_text, 20, "OAM%d", dev_info.socket_id);
 
 	if (sev == RAS_CPER_SEV_RMA)
 		descriptor->flag_bits.exceed_err_threshold = 1;
 
 	if (sev == RAS_CPER_SEV_NON_FATAL_UE)
-		descriptor->flag_bits.latent_err = 1;
+		cper_desc_set_latent(ras_core, descriptor, true);
 
 	return 0;
 }
@@ -514,8 +548,8 @@ static int cper_generate_runtime_processor_records(struct ras_core_context *ras_
 			memset(record.descriptor.fru_text, 0,
 			       sizeof(record.descriptor.fru_text));
 		}
-		record.descriptor.flag_bits.latent_err =
-			!!(status & CPER_MCA_STATUS_DEFERRED);
+		cper_desc_set_latent(ras_core, &record.descriptor,
+				     status & CPER_MCA_STATUS_DEFERRED);
 		fill_section_processor(&record.processor, &batch_logs[i]);
 		memcpy(buffer + (i * sizeof(record)), &record, sizeof(record));
 	}
@@ -833,6 +867,7 @@ int ras_cper_sw_init(struct ras_core_context *ras_core)
 
 	cper->profiles = profiles;
 	cper->nr_profiles = nr_profiles;
+	cper->ip_func = ras_cper_get_ip_func(ras_core);
 	mutex_init(&cper->profile_mutex);
 
 	for (i = 0; i < ARRAY_SIZE(ras_event_profile_maps); i++) {
@@ -864,6 +899,7 @@ int ras_cper_sw_fini(struct ras_core_context *ras_core)
 	kfree(cper->profiles);
 	cper->profiles = NULL;
 	cper->nr_profiles = 0;
+	cper->ip_func = NULL;
 	mutex_destroy(&cper->profile_mutex);
 
 	return 0;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/ras/core/ras_cper.h
index 00245c4fa5d2..2a8eec656aab 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -411,10 +411,18 @@ struct ras_event_profile_map {
 	struct ras_cper_profile *profile;
 };
 
+struct ras_cper_ip_func {
+	u8 (*get_sec_rev_major)(const struct ras_cper_guid *sec_type);
+	void (*fill_fru_text)(char *fru_text, size_t len, u32 socket_id);
+	void (*set_latent_err)(struct cper_section_desc *descriptor, bool latent);
+	bool (*boot_notify_kept)(const struct ras_log_info *log);
+};
+
 struct ras_cper {
 	struct ras_cper_profile *profiles;
 	uint32_t nr_profiles;
 	struct mutex profile_mutex;
+	const struct ras_cper_ip_func *ip_func;
 };
 
 #define RAS_HDR_LEN				(sizeof(struct cper_section_hdr))
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
new file mode 100644
index 000000000000..ddb30a086014
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -0,0 +1,63 @@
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
+#include "ras.h"
+#include "ras_cper_v5_0.h"
+
+#define CPER_V5_0_SEC_FLAG_LATENT_ERR	BIT(5)
+
+static const struct ras_cper_guid processor_section_type =
+	PROC_ERR__SECTION_TYPE;
+
+static u8 cper_v5_0_get_sec_rev_major(const struct ras_cper_guid *sec_type)
+{
+	return !memcmp(sec_type->b, processor_section_type.b, sizeof(sec_type->b)) ?
+		CPER_SEC__MAJOR_REV_31 : CPER_SEC__MAJOR_REV_32;
+}
+
+static void cper_v5_0_fill_fru_text(char *fru_text, size_t len, u32 socket_id)
+{
+	memset(fru_text, 0, len);
+	snprintf(fru_text, len, "SKT%u", socket_id);
+}
+
+static void cper_v5_0_set_latent_err(struct cper_section_desc *descriptor,
+		bool latent)
+{
+	if (latent)
+		descriptor->flag_mask |= CPER_V5_0_SEC_FLAG_LATENT_ERR;
+	else
+		descriptor->flag_mask &= ~CPER_V5_0_SEC_FLAG_LATENT_ERR;
+}
+
+static bool cper_v5_0_boot_notify_kept(const struct ras_log_info *log)
+{
+	return log->body.boot_err_ctx.reg_ctx_type == CPER_CTX_TYPE__BOOT;
+}
+
+const struct ras_cper_ip_func ras_cper_func_v5_0 = {
+	.get_sec_rev_major = cper_v5_0_get_sec_rev_major,
+	.fill_fru_text = cper_v5_0_fill_fru_text,
+	.set_latent_err = cper_v5_0_set_latent_err,
+	.boot_notify_kept = cper_v5_0_boot_notify_kept,
+};
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
new file mode 100644
index 000000000000..10574903d15a
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.h
@@ -0,0 +1,31 @@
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
+#ifndef __RAS_CPER_V5_0_H__
+#define __RAS_CPER_V5_0_H__
+#include "ras_cper.h"
+
+extern const struct ras_cper_ip_func ras_cper_func_v5_0;
+
+#endif
-- 
2.43.0

