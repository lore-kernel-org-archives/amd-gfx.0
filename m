Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7856606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jla1ZZt5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43C7310F1C0;
	Mon,  7 Dec 2026 10:27:22 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013036.outbound.protection.outlook.com
 [40.93.196.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBDC410F1C0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:27:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gj6BrZtqNWK62KzEk2OjrMS8VJbZUWX8YbZp7epgoR58rgAbiOav3cEQ/JDnBpEjNgxg5Jx/+qfK79GfjxF8AZ7SYAhrhiTjGWO9IaAB3VNeP75PBj8eCY2z5sZjZfxXqghXN+AFfjpNMTzCqlNW9PX7dCqlKsfuOtfYdtu59rPUNeNUHhon5WN9ejzLQUFHNo1o9bZSyxui9/rIjpTF+Nt4jxk1SdkJ0aHz50g3GEfjZWVJfmExIBBmAy4kcvUe+fASLzUSQClgf2NkmE0g4VMNXR+JtDWaeEAOcxdjJXNu2rQpXizOb8+Ne1FBCrhqVo/2rwq9/mRdoCHekGmwXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fUf0fHOMTSAsC+btNiH14a2WkgFA4DKtv1F9C+u4adk=;
 b=X95Be2ztxLfOf8O7DGOm+rlLUzSkYPGVRADTZiTBse+X/NUcIU99oXI4bQ0Z/pzYFWoMsPUZTm4fcpVRRr5HRvMjSmYF1gzyTQe4KDEkqpl0hKUs2/GV4DZpdLkQWNBrhUSu0mQwbpyJ6X92+Yav1AsAoI/TfTzgnw5EsTKSZEB1vQQlJSso6LGE2dWlj3+dMX+TtJ46IsTpQZ/gqRPlpmkhPkpB0NmphQEP3gyzHu7cMrNllcqvBn1l5C0btHRIawpx2CHA4FWwrugp4k6Kr4GbhwKPdsoXQC0tauUayUf1cB4+bBWopkuZFVjpell2Aa18P+RzfJjrtZeU9gj6zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fUf0fHOMTSAsC+btNiH14a2WkgFA4DKtv1F9C+u4adk=;
 b=jla1ZZt5MYTanzpkW42Yukx8Qn/ev9em/Oo6EMC8bRBDk4pZfJgu1l7ZQRClc0OwpvcUpNlNEuHejpthYH8DWRX2hc6vPUvzL+qUSD5WhByQaLuGzLj2qZMXgpYGTwm8b66rBlXcjHWUytD2UN9tINJsGkoaF/n/jAo5UuJTY0E=
Received: from PH8PR22CA0002.namprd22.prod.outlook.com (2603:10b6:510:2d1::26)
 by SJ0PR12MB6926.namprd12.prod.outlook.com (2603:10b6:a03:485::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:27:10 +0000
Received: from CY8PEPF00000059.namprd21.prod.outlook.com
 (2603:10b6:510:2d1:cafe::7a) by PH8PR22CA0002.outlook.office365.com
 (2603:10b6:510:2d1::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:27:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF00000059.mail.protection.outlook.com (10.167.247.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 7 Dec 2026 10:27:10 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:27:09 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:27:08 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 69/69] drm/amd/sriov: add an fw_load_errors
 debugfs file
Date: Mon, 7 Dec 2026 18:27:03 +0800
Message-ID: <da6f2e0f08a960243dab9d3798ca6f286aaa5abf.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000059:EE_|SJ0PR12MB6926:EE_
X-MS-Office365-Filtering-Correlation-Id: d26f8df9-e0b4-4eec-0ac0-08df544ca6e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ooFaE6/OWm+x0JBKUNpzSf0wFC6KavW1LO8Huzh1qu5ds1lA4d3zyRGwznPHv/TLwAqI6KAIy1Z1Tfe6iV1OssnVxgsW+wBRdnvnOki1Ae9MOrDKWLVklmXHroKuVhvTB3fJDC538+oABp8VHO37V2cgGBp2C5Xz6xl3/JPUgz7hvdnM/wf2Wmt1Ob1os0pl6ssoq0WXkcaUiL67afuHD/NxM3m3nF/OuxFT4Lv5sJUjA/CPB5HikY0i+Ayn8Bsvq7Bze5D+W8O9qhyNLJrHUR7G4kjISQEAKAlXQPqhCWjO5R4U6aBHUI5zbfAiYub17pxrD3t+OfW9gM7U+g32N5kB6jsrwE0RlZuE9YckPngDE8L4nhfS8gG/4JNgkmOtYQNGc+MRfhxxzG5XsO3OS+WFfSsu4QaypjIOradNKfc/U1AghRm8WgFSiCQqRZKPw8w0pyD4xyCVluj7TP++k3dCWBIooSdBsWCbm/j4cWEFlwnvLUWHNoA7uLiQWY3/6vGfAXeTRLsnyvQ1bH7tpXdtKb12lPCkvW+W3Rn7DRuvsN0V4LcjhPELTvPVTC9zf0ju1A4J+J2uKjrmchD/QxnJEyyUkHZFMM7pPWlzU4ZTN5Wc+tI2ULrwWYJap4wG39BGneqBYe6Kjww4D18gWnNQSPooqrmxUPTcgSkhOLhrcsRpgOyeP53JN5xBzQcUUEtDJVwhmLo0806u8Psgqg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NUhHbTDnvhjX5knegnR5H7OBsttXKIpw1ddfPVmJ/7TshdKtDSoEbq7ODPp+YAt/aCg95SWHDfH0SmveBjT16H+cRNZy/WX2dPeVjfTUc6aenPlLJ0Ld+eDG1Mgjr3Xf3B16bwvKXJ25k3UXJBRkBF8oaCvoMXc9lc9nOOaq5XWC8114T9AcmtoHZ6Uo2jpPPh7otgA2S2BJVOBN8wNjMWxJDXiwAC24iWZRcv9mZTgF5sGxfuLcX9Q2c44Ml1GipHxPK2MOYL4gXRcWUeFqUgdmEDLnBdlGVWosvKVRcZG9wqhKEfGBVpr4FIvFaXlEtliVTpRhACI67D1WtZK5rsa3YJkbNEUxCXIS1G2F5OP1s4ym0iHw/O5uoHv+FCK8N7kPD/tPs5airf281bUfi0wbqFuYCHW1OF+qizVXZPkh5C6m2v8TKW1DIhivR2aC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:27:10.3124 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d26f8df9-e0b4-4eec-0ac0-08df544ca6e2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000059.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6926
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

PSP command failures are stored in one ring of 10 entries on this PF.
Reading the file prints the ring.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c             | 30 +++++++++
 drivers/gpu/drm/amd/sriov/sriov.h             | 18 ++++++
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c     | 55 +++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 61 +++++++++++++------
 4 files changed, 144 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 001e9b7873ff..fa4026bc9846 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -27,6 +27,7 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/sizes.h>
+#include <linux/timekeeping.h>
 
 #include "amdgpu.h"
 #include "amdgpu_virt.h"
@@ -126,6 +127,34 @@ void sriov_host_parse_numvfs(struct amdgpu_device *adev)
 	kfree(params);
 }
 
+void sriov_fw_load_error_record(struct amdgpu_device *adev,
+				unsigned int vf_idx, u32 fw_id, u16 status)
+{
+	struct sriov_fw_load_error *entry;
+	unsigned long flags;
+	unsigned int idx;
+
+	if (!adev || !adev->sriov)
+		return;
+
+	spin_lock_irqsave(&adev->sriov->fw_load_error_lock, flags);
+	idx = adev->sriov->fw_load_error_head;
+	entry = &adev->sriov->fw_load_error[idx];
+	entry->timestamp = ktime_get_real_seconds();
+	entry->vf_idx = vf_idx;
+	entry->fw_id = fw_id;
+	entry->status = status;
+	adev->sriov->fw_load_error_head =
+		(idx + 1) % SRIOV_FW_LOAD_ERROR_RING_SIZE;
+	if (adev->sriov->fw_load_error_count < SRIOV_FW_LOAD_ERROR_RING_SIZE)
+		adev->sriov->fw_load_error_count++;
+	spin_unlock_irqrestore(&adev->sriov->fw_load_error_lock, flags);
+
+	dev_warn(adev->dev,
+		 "SR-IOV fw load error: VF%u fw_id=%u status=%u\n",
+		 vf_idx, fw_id, status);
+}
+
 void sriov_init_func_add(struct amdgpu_device *adev,
 			 const struct sriov_init_func *func)
 {
@@ -232,6 +261,7 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	sriov->flags = SRIOV_FLAG_DISABLE_SELF_SWITCH;
 	sriov->wgr_trigger_vf_idx = ~0U;
 	sriov->force_switch_vf_idx = ~0U;
+	spin_lock_init(&sriov->fw_load_error_lock);
 	adev->sriov = sriov;
 
 	r = sriov_set_gfx_funcs(adev);
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index f7d35e1f0ba7..55e870fb9e18 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -27,6 +27,7 @@
 
 #include <linux/bits.h>
 #include <linux/sizes.h>
+#include <linux/spinlock.h>
 #include <linux/types.h>
 
 #include "sriov_gpuiov.h"
@@ -141,6 +142,8 @@ struct sriov_psp_funcs {
 #define SRIOV_BP_MODE_PF	1
 #define SRIOV_BP_MODE_CMD	2
 
+#define SRIOV_FW_LOAD_ERROR_RING_SIZE	10
+
 #define SRIOV_FLAG_DISABLE_SELF_SWITCH		BIT_ULL(5)
 #define SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF	BIT_ULL(12)
 #define SRIOV_FLAG_IH_REG_PSP_EN		BIT_ULL(19)
@@ -148,6 +151,13 @@ struct sriov_psp_funcs {
 #define SRIOV_FLAG_MMHUB_REG_RLC_EN		BIT_ULL(21)
 #define SRIOV_FLAG_L1_TLB_CNTL_REG_PSP_EN	BIT_ULL(47)
 
+struct sriov_fw_load_error {
+	u64 timestamp;
+	unsigned int vf_idx;
+	u32 fw_id;
+	u16 status;
+};
+
 struct amdgpu_sriov {
 	struct amdgpu_device *adev;
 	const struct sriov_gfx_funcs *gfx_funcs;
@@ -186,6 +196,12 @@ struct amdgpu_sriov {
 	u32 bp_ws_cmd;
 	u32 bp_hw_sched_id;
 	unsigned int bp_vf_idx;
+	/* Protects the fw_load_error ring. */
+	spinlock_t fw_load_error_lock;
+	unsigned int fw_load_error_head;
+	unsigned int fw_load_error_count;
+	struct sriov_fw_load_error
+		fw_load_error[SRIOV_FW_LOAD_ERROR_RING_SIZE];
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
@@ -203,6 +219,8 @@ void sriov_init_func_add(struct amdgpu_device *adev,
 int sriov_host_enable_vf_10bit_tag(struct amdgpu_device *adev);
 int sriov_host_enable_vfs(struct amdgpu_device *adev);
 void sriov_host_disable_vfs(struct amdgpu_device *adev);
+void sriov_fw_load_error_record(struct amdgpu_device *adev,
+				unsigned int vf_idx, u32 fw_id, u16 status);
 int sriov_vfmgr_wgr_post(struct amdgpu_device *adev);
 int sriov_vfmgr_vf_flr_pre(struct amdgpu_device *adev,
 			   struct sriov_vf_flr_context *ctx);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 054ff4b35689..ef8217065ee1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -614,6 +614,59 @@ static const struct file_operations sriov_ffbm_fops = {
 	.llseek = default_llseek,
 };
 
+static ssize_t sriov_fw_load_errors_read(struct file *file, char __user *buf,
+					 size_t count, loff_t *ppos)
+{
+	struct amdgpu_device *adev = file->private_data;
+	struct amdgpu_sriov *sriov;
+	unsigned long flags;
+	unsigned int stored;
+	unsigned int head;
+	unsigned int start;
+	unsigned int i;
+	unsigned int idx;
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
+	sriov = adev->sriov;
+	spin_lock_irqsave(&sriov->fw_load_error_lock, flags);
+	stored = sriov->fw_load_error_count;
+	head = sriov->fw_load_error_head;
+	n = scnprintf(kbuf, PAGE_SIZE, "count=%u\n", stored);
+	start = stored < SRIOV_FW_LOAD_ERROR_RING_SIZE ? 0 : head;
+	for (i = 0; i < stored && n < PAGE_SIZE - 1; i++) {
+		idx = (start + i) % SRIOV_FW_LOAD_ERROR_RING_SIZE;
+		n += scnprintf(kbuf + n, PAGE_SIZE - n,
+			       "%llu %u %u %u\n",
+			       (unsigned long long)
+			       sriov->fw_load_error[idx].timestamp,
+			       sriov->fw_load_error[idx].vf_idx,
+			       sriov->fw_load_error[idx].fw_id,
+			       sriov->fw_load_error[idx].status);
+	}
+	spin_unlock_irqrestore(&sriov->fw_load_error_lock, flags);
+
+	dev_info(adev->dev, "SR-IOV fw_load_errors count=%u\n", stored);
+	len = simple_read_from_buffer(buf, count, ppos, kbuf, n);
+	kfree(kbuf);
+	return len;
+}
+
+static const struct file_operations sriov_fw_load_errors_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = sriov_fw_load_errors_read,
+	.llseek = default_llseek,
+};
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -648,4 +701,6 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	debugfs_create_file("bp_go", 0200, pf, adev, &sriov_bp_go_fops);
 	debugfs_create_file("bp_info", 0400, pf, adev, &sriov_bp_info_fops);
 	debugfs_create_file("ffbm", 0600, pf, adev, &sriov_ffbm_fops);
+	debugfs_create_file("fw_load_errors", 0400, pf, adev,
+			    &sriov_fw_load_errors_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index bbda03697b28..0759bc963bfa 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -746,6 +746,41 @@ sriov_sched_clear_full_access(struct amdgpu_device *adev, unsigned int vf_idx)
 	sriov_sched_queue_timeout_check(adev);
 }
 
+static void sriov_sched_record_psp_mb_error(struct amdgpu_device *adev,
+					    unsigned int vf_idx)
+{
+	u32 mb_status;
+	u32 fw_id;
+	u16 status;
+	int mb_r;
+	bool mb_enabled;
+
+	if (!adev->sriov || !adev->sriov->psp_funcs ||
+	    !adev->sriov->psp_funcs->get_mb_int_status)
+		return;
+	if (vf_idx >= adev->num_vfs || vf_idx == SRIOV_GPUIOV_PF_FUNC_ID)
+		return;
+
+	mb_enabled = false;
+	mb_status = 0;
+	mb_r = adev->sriov->psp_funcs->get_mb_int_status(adev, vf_idx,
+							 &mb_enabled,
+							 &mb_status);
+	if (mb_r) {
+		dev_warn(adev->dev,
+			 "SR-IOV sched: VF%u PSP mailbox status read failed r=%d\n",
+			 vf_idx, mb_r);
+		return;
+	}
+
+	status = mb_status & SRIOV_MBSTATUS_ERRSTATUS_MASK;
+	if (!status)
+		return;
+
+	fw_id = (mb_status & SRIOV_MBSTATUS_ERR_FWTYPE_MASK) >> 8;
+	sriov_fw_load_error_record(adev, vf_idx, fw_id, status);
+}
+
 void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 					  unsigned int vf_idx)
 {
@@ -775,6 +810,8 @@ void sriov_sched_exit_full_access_timeout(struct amdgpu_device *adev,
 	sriov_sched_toggle_rlcg_vf_interface(adev, vf_idx, false);
 
 	r = sriov_reset_vf(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	if (!r)
+		sriov_sched_record_psp_mb_error(adev, vf_idx);
 	sriov_sched_clear_full_access(adev, vf_idx);
 	sched->full_access_timeout_cnt++;
 	if (r)
@@ -1143,26 +1180,8 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 		need_vf_flr = true;
 	}
 
-	if (adev->sriov->psp_funcs &&
-	    adev->sriov->psp_funcs->get_mb_int_status) {
-		bool mb_enabled;
-		u32 mb_status;
-		int mb_r;
-
-		mb_r = adev->sriov->psp_funcs->get_mb_int_status(
-			adev, event->idx_vf, &mb_enabled, &mb_status);
-		if (mb_r) {
-			dev_warn(adev->dev,
-				 "SR-IOV sched: VF%u PSP mailbox status read failed r=%d\n",
-				 event->idx_vf, mb_r);
-		} else if (mb_status & SRIOV_MBSTATUS_ERRSTATUS_MASK) {
-			dev_warn(adev->dev,
-				 "SR-IOV sched: VF%u PSP mailbox error status=0x%x enabled=%d\n",
-				 event->idx_vf,
-				 mb_status & SRIOV_MBSTATUS_ERRSTATUS_MASK,
-				 mb_enabled);
-		}
-	}
+	if (!need_vf_flr)
+		sriov_sched_record_psp_mb_error(adev, event->idx_vf);
 
 	cleanup_r = sriov_sched_psp_set_mb_int(adev, event->idx_vf, false);
 	if (cleanup_r && !r)
@@ -1198,6 +1217,8 @@ int sriov_sched_exit_full_access(struct amdgpu_device *adev,
 	if (need_vf_flr) {
 		cleanup_r = sriov_reset_vf(
 			adev, event->idx_vf, SRIOV_GPUIOV_BLOCK_ALL);
+		if (!cleanup_r)
+			sriov_sched_record_psp_mb_error(adev, event->idx_vf);
 		if (cleanup_r && !r)
 			r = cleanup_r;
 	}
-- 
2.34.1

