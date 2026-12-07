Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63740606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U5iFkimo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE6A310F1B6;
	Mon,  7 Dec 2026 10:27:09 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013056.outbound.protection.outlook.com
 [40.93.201.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3663810F1B6
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:27:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WgT4RAd1UKQrwYyDyqalSSvVfLQ7YS06T9t/mq6Y/lCY4FALbuaSfifUR8pqZ7+B0q6euJt3LvdTAObMDc0Ob7dHFKppMsBOCZwHnmpMQPCvtJEsdKWDQblcttyz99YFAU5nGo7cmRRhm17W3ADOMYtYZiX2L8d37bCSPWhu645luhHySpBFTJ+oqflkCqkZVnMn9/tR4c3qDhSs6VOil7dnBcx6YQqSAkhRKDFpcXjxZbTmCoIbrjbgMd8url0ohbo4R4EWISwGLNoe5GgLJqKzKwqtndCGauflP0zCkgleDcN4wlvULrD/lD2orR+swbHor0OtbJzw6s2LAUcxYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1RTMhFF+D9wFgkTsu4laU+IwQJRUSI2/95uy8MuZHLM=;
 b=mgMTyEj/ROTTo+2ZPML0dR8K6FtP82HiuCldUO+FNACzF2NZ4JFZbrKjIEJ4oI7QQDcj8Fa3lMRI7/aZxW8FlNWPN6V5o15TAZOgp/fYkJs+pTyN2Yj2n8fl9fM9fQlSSCJ6njWgf0/w2CEvnuVbnpL0uE1XiaI1mhXm/IY3ZWKfqr5XpVwUs2AZs8BnpjBIa5mEcoV21lbbN/U7zC0ZB0WPJTY8X9rvKeN9LyIBCBcHXAm5UcZ5Np25kWZ4w/tqzX0u4Bf2AILQMwXx9J9E+wUFM4AfOgdkHfNt89Jh/CIx9k1wb+LDU8U1rAfDglqYQayJ/UrO4MfzmQoQaGkzgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1RTMhFF+D9wFgkTsu4laU+IwQJRUSI2/95uy8MuZHLM=;
 b=U5iFkimoEIe/mOAWZh6FtPuQFYEdxoMPuGD0AUFwjVQIKW/g8mFYuXO+olp357Wa9miH4+X5klybK5v5F9mTzSeBLyn9pFibwh1twJ8mejquMV2UiIztxBrGLC0fxzK39ZZQo0Or2nLg5rauodKOr86b8dNSTzOqZ5wrCoHMe90=
Received: from BN0PR04CA0050.namprd04.prod.outlook.com (2603:10b6:408:e8::25)
 by IA0PPF7646FEBB5.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd3) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 10:26:58 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:e8:cafe::79) by BN0PR04CA0050.outlook.office365.com
 (2603:10b6:408:e8::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:26:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000074.mail.protection.outlook.com (10.167.248.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:26:58 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:57 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:56 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 68/69] drm/amd/sriov: add a guard debugfs file
Date: Mon, 7 Dec 2026 18:26:55 +0800
Message-ID: <e0277fd25c24b77da662f17d5885e61387fa0617.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|IA0PPF7646FEBB5:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a887f94-c9c5-4f54-71e1-08df544c9f9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022075727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: UBBwZ68BUyx4WF2+Mllzi1KJ47xtKmgTt72SVsW+Swqd86qsveVc4zyjNtpm6Z+UJ9KVh5ggDmU2LbxvlcJldt0NQMRLyg3RM/Oyo+EEr0uhL8B8vlO+3BXWw8Uz1UEvMLAIoteqUvwj01WQIabdwpmNtgSMHQBlc76G1kmH8HyiUuzsBuXoGqDsQ4jOnx6bgKPjx/bEyJtJPDey91WWW5grSrhVeazu2IrBONWU295lFa7p0vv8Eh8WiZFPgwnhHiyKF0kDR+vS0RccLY52b+zj8+X6KAiqao1So+F+N+WauIXzrD1V+LI7+Cv0O0avncD/grQw0AGYIID4GwUl1aK1641WF6rxXnFj/F31/62p3tQ77UD80PwxocscM2wVUTICnBrvNZMjHnO+21GYg2CEwvklbH557vRuHYljPlurw092efW2YkAHncHzY6vDzpiuk46sdaIAlosUe/fgXbuOcHmkgrMlCsIzn2Y6pZsbgV5lPTNu8fGGiFYlg7BCbi9pD8B5vjDm4MpM1gG74FrXFtMTa/22k2B26mZBUUD5nrerQIRsomBeKlp9MPja5HAgHY/w6tF3kfRH3rAqfTxCcp9vFc8JSwCPRwRgvsMjTwvZbyW9ODndK1nRAySS6L4RE6BUKb67mZP0gkA2+JIWiRr5UHV3OuQTUPz3yS6maXCkeLNxHDr8rAjWjRI3tcwa3RtX869hcCrt7VGsAQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gv6UiL0DGMi7H+OVZx964Mgb3SkKmwOtKuQhVIm1zxq1MC+cjFMlYfRrRsgoFBlRor1SXAQFIitTQ6pUH1WEEDSXC6+DnVqfxL9m5nB20w5l/qLzKsJV/n8kEapUbUeyt5IoiGt6SlAedQmIE52E0MTHYgBbjh4oHbetUtDpWnLyoN1980YnHLWMmpFj6sLKfeU7mtPEZ/Oy2/IyPEANUkSDzfRvmnysHN9eFKysKLywS5ZzUfaAGqrH5gnSXuIkMQlroNCenTeZJm3GkbJnZCdJI3cWiKh4q5gGDF5mppncXC5rZgXVDQQD9pWuq7UW+6GBsz3pjlkPHVyqJqQXsnErIoMRXw4x7mvEOm6X64Mt1Aj2XDlsS8CB4StZlkXpXbdSpzaS+77SYu835Onx5qaBDeW3bp55Vw97/yJ1b9XN0IndWRPtdaV9lsEasr4v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:58.1671 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a887f94-c9c5-4f54-71e1-08df544c9f9e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF7646FEBB5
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

Write 0 or 1 to disable or enable the sensitive-event guard on every
VF. Write an event name and a threshold, such as "FLR 5", to change
that event's threshold.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 95 +++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_guard.c   | 81 +++++++++++++++----
 drivers/gpu/drm/amd/sriov/sriov_guard.h   |  3 +
 3 files changed, 165 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 9992a49c6deb..054ff4b35689 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -22,9 +22,15 @@
  */
 
 #include <linux/debugfs.h>
+#include <linux/fs.h>
+#include <linux/kernel.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/uaccess.h>
 
 #include "amdgpu.h"
 #include "sriov.h"
+#include "sriov_guard.h"
 
 static int sriov_force_reset_set(void *data, u64 val)
 {
@@ -216,6 +222,94 @@ static int sriov_cmd_timeout_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_cmd_timeout_fops, NULL,
 			 sriov_cmd_timeout_set, "%llu\n");
 
+static ssize_t sriov_guard_read(struct file *file, char __user *buf,
+				size_t count, loff_t *ppos)
+{
+	struct amdgpu_device *adev = file->private_data;
+	struct sriov_guard *guard;
+	enum sriov_guard_event event_id;
+	char *kbuf;
+	ssize_t len;
+	int n = 0;
+
+	if (!adev || !adev->sriov)
+		return -ENODEV;
+
+	kbuf = kzalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	if (!adev->sriov->sched.num_vfs) {
+		n = scnprintf(kbuf, PAGE_SIZE, "enabled=0\n");
+	} else {
+		guard = &adev->sriov->sched.vfs[0].guard;
+		n = scnprintf(kbuf, PAGE_SIZE, "enabled=%u\n",
+			      guard->state == SRIOV_GUARD_ENABLED);
+		for (event_id = 0; event_id < SRIOV_GUARD_EVENT_MAX;
+		     event_id++)
+			n += scnprintf(kbuf + n, PAGE_SIZE - n, "%s=%u\n",
+				       guard->event[event_id].name,
+				       guard->event[event_id].threshold);
+	}
+
+	len = simple_read_from_buffer(buf, count, ppos, kbuf, n);
+	kfree(kbuf);
+	return len;
+}
+
+static ssize_t sriov_guard_write(struct file *file, const char __user *buf,
+				 size_t count, loff_t *ppos)
+{
+	struct amdgpu_device *adev = file->private_data;
+	char kbuf[64];
+	char name[32];
+	unsigned int value;
+	size_t len;
+	int r;
+
+	if (!adev || !adev->sriov)
+		return -ENODEV;
+	if (!count || count >= sizeof(kbuf))
+		return -EINVAL;
+	if (copy_from_user(kbuf, buf, count))
+		return -EFAULT;
+
+	kbuf[count] = '\0';
+	len = count;
+	while (len && (kbuf[len - 1] == '\n' || kbuf[len - 1] == '\r' ||
+		       kbuf[len - 1] == ' '))
+		kbuf[--len] = '\0';
+
+	if (!kstrtouint(kbuf, 10, &value)) {
+		if (value > 1)
+			return -EINVAL;
+		r = sriov_guard_set_enabled(adev, value);
+		if (r)
+			return r;
+		dev_info(adev->dev, "SR-IOV guard %s\n",
+			 value ? "enabled" : "disabled");
+		return count;
+	}
+
+	if (sscanf(kbuf, "%31s %u", name, &value) != 2 || !value)
+		return -EINVAL;
+
+	r = sriov_guard_set_threshold(adev, name, value);
+	if (r)
+		return r;
+
+	dev_info(adev->dev, "SR-IOV guard %s threshold %u\n", name, value);
+	return count;
+}
+
+static const struct file_operations sriov_guard_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = sriov_guard_read,
+	.write = sriov_guard_write,
+	.llseek = default_llseek,
+};
+
 static int sriov_full_access_timeout_ms_set(void *data, u64 val)
 {
 	struct amdgpu_device *adev = data;
@@ -547,6 +641,7 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_force_switch_vf_idx_fops);
 	debugfs_create_file("cmd_timeout", 0200, pf, adev,
 			    &sriov_cmd_timeout_fops);
+	debugfs_create_file("guard", 0600, pf, adev, &sriov_guard_fops);
 	debugfs_create_file("full_access_timeout_ms", 0200, pf, adev,
 			    &sriov_full_access_timeout_ms_fops);
 	debugfs_create_file("bp_mode", 0200, pf, adev, &sriov_bp_mode_fops);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.c b/drivers/gpu/drm/amd/sriov/sriov_guard.c
index 2d6d9e255564..b56561f463f2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_guard.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.c
@@ -23,6 +23,7 @@
  */
 
 #include <linux/jiffies.h>
+#include <linux/string.h>
 
 #include "amdgpu.h"
 #include "sriov.h"
@@ -105,24 +106,25 @@ sriov_guard_set_event_default_threshold(
 	}
 }
 
+static const char * const sriov_guard_event_names[SRIOV_GUARD_EVENT_MAX] = {
+	[SRIOV_GUARD_EVENT_FLR] = "FLR",
+	[SRIOV_GUARD_EVENT_EXCLUSIVE_MOD] = "EXCLUSIVE_MOD",
+	[SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT] = "EXCLUSIVE_TIMEOUT",
+	[SRIOV_GUARD_EVENT_ALL_INT] = "ALL_INT",
+	[SRIOV_GUARD_EVENT_RAS_ERR_COUNT] = "RAS_ERR_COUNT",
+	[SRIOV_GUARD_EVENT_RAS_CPER_DUMP] = "RAS_CPER_DUMP",
+	[SRIOV_GUARD_EVENT_RAS_BAD_PAGES] = "RAS_BAD_PAGES",
+	[SRIOV_GUARD_EVENT_WGR] = "WGR",
+	[SRIOV_GUARD_EVENT_RAS_CHK_CRITI] = "RAS_CHK_CRITI",
+};
+
 static void
 sriov_guard_set_event_name(struct sriov_guard_event_state *event,
 			   enum sriov_guard_event event_id)
 {
-	static const char * const names[SRIOV_GUARD_EVENT_MAX] = {
-		[SRIOV_GUARD_EVENT_FLR] = "FLR",
-		[SRIOV_GUARD_EVENT_EXCLUSIVE_MOD] = "EXCLUSIVE_MOD",
-		[SRIOV_GUARD_EVENT_EXCLUSIVE_TIMEOUT] =
-			"EXCLUSIVE_TIMEOUT",
-		[SRIOV_GUARD_EVENT_ALL_INT] = "ALL_INT",
-		[SRIOV_GUARD_EVENT_RAS_ERR_COUNT] = "RAS_ERR_COUNT",
-		[SRIOV_GUARD_EVENT_RAS_CPER_DUMP] = "RAS_CPER_DUMP",
-		[SRIOV_GUARD_EVENT_RAS_BAD_PAGES] = "RAS_BAD_PAGES",
-		[SRIOV_GUARD_EVENT_WGR] = "WGR",
-		[SRIOV_GUARD_EVENT_RAS_CHK_CRITI] = "RAS_CHK_CRITI",
-	};
-
-	strscpy(event->name, names[event_id] ?: "UNKNOWN", sizeof(event->name));
+	strscpy(event->name,
+		sriov_guard_event_names[event_id] ?: "UNKNOWN",
+		sizeof(event->name));
 }
 
 void sriov_guard_vf_init(struct sriov_sched_vf *vf)
@@ -269,3 +271,54 @@ int sriov_guard_add_active_event(struct amdgpu_device *adev,
 	spin_unlock_irqrestore(&event->lock, flags);
 	return 0;
 }
+
+int sriov_guard_set_enabled(struct amdgpu_device *adev, bool enable)
+{
+	unsigned int vf_idx;
+	u32 state;
+
+	if (!adev || !adev->sriov)
+		return -ENODEV;
+
+	state = enable ? SRIOV_GUARD_ENABLED : SRIOV_GUARD_DISABLED;
+	for (vf_idx = 0; vf_idx < adev->sriov->sched.num_vfs; vf_idx++)
+		adev->sriov->sched.vfs[vf_idx].guard.state = state;
+
+	return 0;
+}
+
+int sriov_guard_set_threshold(struct amdgpu_device *adev, const char *name,
+			      u32 threshold)
+{
+	struct sriov_guard_event_state *event;
+	enum sriov_guard_event event_id;
+	unsigned long flags;
+	unsigned int vf_idx;
+	bool found = false;
+
+	if (!adev || !adev->sriov || !name || !threshold ||
+	    threshold > SRIOV_GUARD_MAX_RECORDS)
+		return -EINVAL;
+
+	for (event_id = 0; event_id < SRIOV_GUARD_EVENT_MAX; event_id++) {
+		if (sriov_guard_event_names[event_id] &&
+		    !strcasecmp(sriov_guard_event_names[event_id], name)) {
+			found = true;
+			break;
+		}
+	}
+	if (!found)
+		return -EINVAL;
+
+	for (vf_idx = 0; vf_idx < adev->sriov->sched.num_vfs; vf_idx++) {
+		event = &adev->sriov->sched.vfs[vf_idx].guard.event[event_id];
+		spin_lock_irqsave(&event->lock, flags);
+		event->threshold = threshold;
+		event->active = 0;
+		event->origin_idx = 0;
+		event->state = SRIOV_GUARD_EVENT_NORMAL;
+		spin_unlock_irqrestore(&event->lock, flags);
+	}
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_guard.h b/drivers/gpu/drm/amd/sriov/sriov_guard.h
index bdfcfeb6da84..304090e13f66 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_guard.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_guard.h
@@ -104,5 +104,8 @@ int sriov_guard_add_active_event(struct amdgpu_device *adev,
 u32 sriov_guard_is_event_full(struct amdgpu_device *adev,
 			      unsigned int vf_idx,
 			      enum sriov_guard_event event_id);
+int sriov_guard_set_enabled(struct amdgpu_device *adev, bool enable);
+int sriov_guard_set_threshold(struct amdgpu_device *adev, const char *name,
+			      u32 threshold);
 
 #endif
-- 
2.34.1

