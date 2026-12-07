Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78610606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0jPW67pT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 104B610F18C;
	Mon,  7 Dec 2026 10:22:42 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011038.outbound.protection.outlook.com
 [40.93.194.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C275110F18C
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P7yAcRQ0RWsAXIyh6+Qb4l3Y2gk38F+ScYjyUKlZ7xFbTnuLuRhrMDIIRIr1y1hgLCxvQxFZTo/+h9Seh3B51KVW42cOXuILi88IvFGGcJH4wUHSTuBr/JW7C2/DKN3HLJG7eQ3/Ttv+pQ+XbDDGR7Y0FsLDPxm4uV+saazpvwfp85xH4HaTmJW3NXJThoRV02MJbbQPfUDQrUDMY+bpr/Pgmx2CHZSQ/Xy4Z3w4dylcMahYMb7JT6A0SLPZB4SHMHfB73ECTZSjjPmXtCDzwh5LmbfX87ZHwzRV3DJ8XZHcBkn3qt8z09KnIMsqysbX6ImUdpuP/BBcw3BnstwsvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/9YWMLt1Fe/Vtzcvax3W+SEMV7R0xn0ogtKcSaT6xE=;
 b=GefTi6AVwqAM0GjT3DdFFolif7WTWemzzxeDDdGwvTdn8gHV2xzJ4W8vLjeWSmr2p+GLoHy4ldFiY8WQytfx57LXNQQR/x26PKdCB5OcDenaHO1Q59wg+m8v3CfVvYGR/U8lNGNsaZvnDF/Y5+E045MZAkU4oq6jtj1iHPye5AQyvWgCuveepH/ohtd7HlD6fuipFpBCVcFJk7n+oeUM3vsXzdVP37nSnYaIAzw3W+ybuonsy6X7iDy+xXa2b0OkuL5wRRlSLlDCBFebrtJmMWZGwSvHRLX6pJFJgjjUr29Jz9b0uhVa4bN31Lpirx9KxjUVUrSnjRUjft+3RMFzWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/9YWMLt1Fe/Vtzcvax3W+SEMV7R0xn0ogtKcSaT6xE=;
 b=0jPW67pT1gP1V28Y6KGDq8jDRFD3pr9/6a5LB8INfa2R+QTpGAShWCEP8LRiY5g2tO6llfyiesu1ZHmJCflx37wQ3nlw9IZPwSoBKlit+GoUtfnMK6hQ+xfTN+YMx1wNnIVN0xIF7ONHk4ty7s6o8lExh1FFCORQGbTxFiiLOLI=
Received: from CH2PR18CA0006.namprd18.prod.outlook.com (2603:10b6:610:4f::16)
 by MN2PR12MB4158.namprd12.prod.outlook.com (2603:10b6:208:15f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:28 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:4f:cafe::a3) by CH2PR18CA0006.outlook.office365.com
 (2603:10b6:610:4f::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:22:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Mon, 7 Dec 2026 10:22:27 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:26 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:22:25 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 40/69] drm/amd/sriov: add an ffbm debugfs file
Date: Mon, 7 Dec 2026 18:22:24 +0800
Message-ID: <2a917e51bfcca3f720d545892175d5dddfb1c3eb.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|MN2PR12MB4158:EE_
X-MS-Office365-Filtering-Correlation-Id: 7904a90b-b6a0-4473-854d-08df544bfe59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261022105027099003|261022115727099003|261022113327099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: awTSm+77E1QRDyGIbCjWutsg1bRMJ8LUlGtUkPLo07SsaE+GLZhxSgEYRjTL0IMoD9ZxXnPn5JV/4Co313IkIYAD2FoXWQmOdiUX0WRBeNoihYJDAL1GpEXxwxhuuu9cTKALscNdsRvstEk3MfvKXi+vxbOV+GV4KkBKtS8Nl13/0pBro2VoD9Zy3Sz/ShneTWF0z6izmOo6ELbEOiPRz9gd2zWsx7Ddag4Pre+3Pim4ShilLWJ4H7AmvA84oo11MJzrFWIp+qxQw9ixCnJt9OXFcoBmHFAdwi7NnUlC6hYJ2xZTUlqyng6otNwspV8ZLsCCRkRFNko4haWiJ0d2TYCktZqDHCYIGgjVl3YfhkOP2G9p92C7R2CBxV5bdtPkkGXEgh55XXrNP91rYV1H2tyaAmuebAIzOsLh1n79p3I3D4xMn4z1W/p2yqfnONHbrsDtKRn+KcQ9BsxHZ5pdhrXZ/V9naj/xhFX3LBXo8Dkv0HWc1G+TxQb3Eisrmirsdy5eXTvmQFyCBEsYWxIw0VjKpcNfeO1hzrgAXDJh3tYGTOgy4GqjDF0yRgPUQ4YRIQ7XXefCpmnE0o89qJrLARapbbVwmCyGA6f1SEmnYiNW8Tzz3Rc++wXIftaCshuZoRmdiAxF17CxIIFZmtSvlNpY2+7t+WSsepvMoNgm2/6CvicDd6zPV6xhAW0ZfierZzJtgKga0m+Ce5/zOko8qQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b5eHt0MMLGYLvvrIT5g9Bg70sDbkSvKTP2YFURjCs3GiAYWj/Z6VwQAuZayNKokiA5HJSZOnBT5uwjbgkCQo9Tc81TiPtZVjKp/s+MX96yFG0OBxU0Pi12Rw9+RPuQrUoBUdPj1rw10YyHhjNsNWoaeiwhwIfcACyRa2aZmsUZwSuHsE/M0BdzQKYbr67gBGEBJ39fOo/8Wqgdx4xA6IQNj1CkUtvDyMmSda40q73ndLQ7ok5MCxBCnaxpAp+8ux/4Fha0l87qFTtl03BnKiZ6lHHTxqRrxciCAk/xRGJyCwBYQmLHbDy6TcfAjLpTKmyPp8/IJsgqeipjkJAOOFkwkfFSXpugsGeL9xLdJBIRmDJGfOJEAa9zCV6tcIh46Zvvr2gcCUJ3vNmbAfaspEkZoNQV3w3aLxeJTo5GtDGuotATHBCw6rQ9nzDEvWL63Q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:27.6182 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7904a90b-b6a0-4473-854d-08df544bfe59
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4158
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

Read the SPA map for each VF. Write "map <vf> <size>" or
"unmap <vf>" to change that VF's mapping.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 229 ++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_ffbm.c    |  43 +++-
 drivers/gpu/drm/amd/sriov/sriov_ffbm.h    |   3 +
 drivers/gpu/drm/amd/sriov/sriov_iovm.c    |  13 +-
 drivers/gpu/drm/amd/sriov/sriov_iovm.h    |   2 +
 5 files changed, 281 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 01f1f93e2454..d8c59b734040 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -235,6 +235,234 @@ static const struct file_operations sriov_bp_info_fops = {
 	.llseek = default_llseek,
 };
 
+/* Indexed by the PTEB type PSP returns in an FFBM mapping entry. */
+static const char * const sriov_ffbm_type_names[] = {
+	"INVALID", "PF", "VF", "RESERVED", "BAD PAGE", "NOT ASSIGNED", "TMR",
+};
+
+/*
+ * Print every VF mapping into @buf, or to the kernel log when @buf is NULL.
+ * Returns the length, or -ENOSPC when the mappings do not fit in @size.
+ */
+static int sriov_ffbm_dump(struct amdgpu_device *adev, char *buf, int size)
+{
+	struct sriov_vf_ffbm_map_list *list;
+	struct sriov_ffbm_map_entry *entry;
+	const char *type;
+	unsigned int vf_idx;
+	unsigned int count;
+	unsigned int i;
+	char line[128];
+	int len;
+	int n = 0;
+
+	list = kmalloc_obj(*list);
+	if (!list)
+		return -ENOMEM;
+
+	for (vf_idx = 0; vf_idx < adev->sriov->ffbm.num_vfs; vf_idx++) {
+		if (sriov_ffbm_get_vf_fb_mapping_list(adev, vf_idx, list))
+			continue;
+
+		count = min_t(u32, list->count, SRIOV_FFBM_MAP_ENTRY_MAX_COUNT);
+		for (i = 0; i < count; i++) {
+			entry = &list->entry[i];
+			type = entry->type < ARRAY_SIZE(sriov_ffbm_type_names) ?
+			       sriov_ffbm_type_names[entry->type] : "UNKNOWN";
+			len = scnprintf(line, sizeof(line),
+					"Entry:\n\tphysical: 0x%llx,\n\tgpa:0x%llx,\n\tsize: 0x%llx,\n\tvf:%u,\n\ttype:%s\n",
+					entry->spa, entry->gpa, entry->size,
+					vf_idx, type);
+			if (!buf) {
+				dev_info(adev->dev, "%s", line);
+				continue;
+			}
+			if (n + len >= size) {
+				kfree(list);
+				return -ENOSPC;
+			}
+			memcpy(buf + n, line, len);
+			n += len;
+		}
+	}
+
+	kfree(list);
+	return n;
+}
+
+static ssize_t sriov_ffbm_read(struct file *file, char __user *buf,
+			       size_t count, loff_t *ppos)
+{
+	struct amdgpu_device *adev = file->private_data;
+	char *kbuf;
+	ssize_t len;
+	int n;
+
+	if (!adev || !adev->sriov)
+		return -ENODEV;
+
+	kbuf = kzalloc(PAGE_SIZE, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	if (!sriov_ffbm_ready(adev)) {
+		n = scnprintf(kbuf, PAGE_SIZE, "ffbm not ready\n");
+	} else {
+		n = sriov_ffbm_dump(adev, kbuf, PAGE_SIZE);
+		if (n == -ENOSPC) {
+			sriov_ffbm_dump(adev, NULL, 0);
+			n = scnprintf(kbuf, PAGE_SIZE,
+				      "ffbm page table exceeds 4 KB, see dmesg\n");
+		}
+	}
+	if (n < 0) {
+		kfree(kbuf);
+		return n;
+	}
+
+	dev_info(adev->dev, "SR-IOV ffbm read\n");
+	len = simple_read_from_buffer(buf, count, ppos, kbuf, n);
+	kfree(kbuf);
+	return len;
+}
+
+static char *sriov_ffbm_next_arg(char **p)
+{
+	if (!*p)
+		return NULL;
+
+	*p = skip_spaces(*p);
+	return strsep(p, " ");
+}
+
+static int sriov_ffbm_parse_vf(char **p, unsigned int *vf_idx)
+{
+	char *arg = sriov_ffbm_next_arg(p);
+
+	if (!arg || strncmp(arg, "vf", 2))
+		return -EINVAL;
+
+	return kstrtouint(arg + 2, 10, vf_idx);
+}
+
+static int sriov_ffbm_parse_hex(char **p, u64 *val)
+{
+	char *arg = sriov_ffbm_next_arg(p);
+
+	if (!arg)
+		return -EINVAL;
+
+	return kstrtou64(arg, 16, val);
+}
+
+static int sriov_ffbm_parse_perm(char **p, u32 *permission)
+{
+	char *arg = sriov_ffbm_next_arg(p);
+
+	if (!arg)
+		return -EINVAL;
+
+	if (!strcmp(arg, "r"))
+		*permission = SRIOV_FFBM_PERM_READ;
+	else if (!strcmp(arg, "w"))
+		*permission = SRIOV_FFBM_PERM_WRITE;
+	else if (!strcmp(arg, "rw"))
+		*permission = SRIOV_FFBM_PERM_RW;
+	else
+		return -EINVAL;
+
+	return 0;
+}
+
+static ssize_t sriov_ffbm_write(struct file *file, const char __user *buf,
+				size_t count, loff_t *ppos)
+{
+	struct amdgpu_device *adev = file->private_data;
+	char *cmd;
+	char *p;
+	unsigned int vf_idx;
+	u32 permission;
+	u64 gpa_base;
+	u64 spa_base;
+	u64 size;
+	u64 gpa;
+	u64 spa;
+	char kbuf[128];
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
+	p = strim(kbuf);
+	cmd = sriov_ffbm_next_arg(&p);
+
+	if (!strcmp(cmd, "print")) {
+		if (!sriov_ffbm_ready(adev))
+			return -EINVAL;
+
+		r = sriov_ffbm_dump(adev, NULL, 0);
+		return r < 0 ? r : count;
+	}
+
+	if (!strcmp(cmd, "clear")) {
+		r = sriov_ffbm_parse_vf(&p, &vf_idx);
+		if (r)
+			return r;
+
+		r = sriov_ffbm_unmap_vf(adev, vf_idx);
+		dev_info(adev->dev, "SR-IOV ffbm clear VF%u r=%d\n", vf_idx, r);
+		return r ? r : count;
+	}
+
+	if (strcmp(cmd, "map"))
+		return -EINVAL;
+
+	r = sriov_ffbm_parse_vf(&p, &vf_idx);
+	if (!r)
+		r = sriov_ffbm_parse_hex(&p, &gpa);
+	if (!r)
+		r = sriov_ffbm_parse_hex(&p, &size);
+	if (!r)
+		r = sriov_ffbm_parse_hex(&p, &spa);
+	if (!r)
+		r = sriov_ffbm_parse_perm(&p, &permission);
+	if (r)
+		return r;
+
+	r = sriov_ffbm_map_vf_manual(adev, vf_idx, gpa, size, spa, permission,
+				     &gpa_base, &spa_base);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV ffbm map VF%u gpa=0x%llx size=0x%llx spa=0x%llx failed r=%d\n",
+			 vf_idx, gpa, size, spa, r);
+		return r;
+	}
+
+	if (gpa_base != gpa || spa_base != spa)
+		dev_warn(adev->dev,
+			 "SR-IOV ffbm map VF%u: PSP mapped gpa=0x%llx spa=0x%llx, not gpa=0x%llx spa=0x%llx\n",
+			 vf_idx, gpa_base, spa_base, gpa, spa);
+	else
+		dev_info(adev->dev,
+			 "SR-IOV ffbm map VF%u gpa=0x%llx size=0x%llx spa=0x%llx\n",
+			 vf_idx, gpa, size, spa);
+
+	return count;
+}
+
+static const struct file_operations sriov_ffbm_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = sriov_ffbm_read,
+	.write = sriov_ffbm_write,
+	.llseek = default_llseek,
+};
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -262,4 +490,5 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	debugfs_create_file("bp_mode", 0200, pf, adev, &sriov_bp_mode_fops);
 	debugfs_create_file("bp_go", 0200, pf, adev, &sriov_bp_go_fops);
 	debugfs_create_file("bp_info", 0400, pf, adev, &sriov_bp_info_fops);
+	debugfs_create_file("ffbm", 0600, pf, adev, &sriov_ffbm_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ffbm.c b/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
index dafc66f1a08a..6cf597deed34 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
@@ -212,16 +212,17 @@ int sriov_ffbm_map_pf_reserved(struct amdgpu_device *adev, u64 size)
 
 	r = sriov_iovm_drv_ffbm_map_vf(adev, SRIOV_FFBM_PF_IDX,
 				       size, SRIOV_FFBM_PERM_RW,
-				       ffbm->default_fragment, &gpa_base,
-				       &spa_base);
+				       ffbm->default_fragment, 0, 0, 0,
+				       &gpa_base, &spa_base);
 	if (r)
 		return r;
 
 	return gpa_base ? -EIO : 0;
 }
 
-int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
-		      u64 size, u64 *gpa_base_out, u64 *spa_base_out)
+static int sriov_ffbm_map(struct amdgpu_device *adev, unsigned int vf_idx,
+			  u64 size, u32 permission, u32 flags, u64 gpa,
+			  u64 spa, u64 *gpa_base_out, u64 *spa_base_out)
 {
 	struct sriov_ffbm *ffbm;
 	u64 gpa_base = 0;
@@ -237,10 +238,9 @@ int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
 	if (!sriov_ffbm_map_valid(ffbm, size))
 		return -EINVAL;
 
-	r = sriov_iovm_drv_ffbm_map_vf(adev, vf_idx, size,
-				       SRIOV_FFBM_PERM_RW,
-				       ffbm->default_fragment, &gpa_base,
-				       &spa_base);
+	r = sriov_iovm_drv_ffbm_map_vf(adev, vf_idx, size, permission,
+				       ffbm->default_fragment, flags, gpa, spa,
+				       &gpa_base, &spa_base);
 	if (r) {
 		mutex_lock(&ffbm->lock);
 		ffbm->map_fail_count++;
@@ -261,6 +261,33 @@ int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
 	return 0;
 }
 
+int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
+		      u64 size, u64 *gpa_base_out, u64 *spa_base_out)
+{
+	return sriov_ffbm_map(adev, vf_idx, size, SRIOV_FFBM_PERM_RW, 0, 0, 0,
+			      gpa_base_out, spa_base_out);
+}
+
+int sriov_ffbm_map_vf_manual(struct amdgpu_device *adev, unsigned int vf_idx,
+			     u64 gpa, u64 size, u64 spa, u32 permission,
+			     u64 *gpa_base_out, u64 *spa_base_out)
+{
+	u64 page_size;
+
+	if (!sriov_ffbm_ready(adev))
+		return -EINVAL;
+
+	page_size = sriov_ffbm_page_size(&adev->sriov->ffbm);
+	if (!IS_ALIGNED(gpa, page_size) || !IS_ALIGNED(spa, page_size))
+		return -EINVAL;
+	if (!permission || permission & ~SRIOV_FFBM_PERM_RW)
+		return -EINVAL;
+
+	return sriov_ffbm_map(adev, vf_idx, size, permission,
+			      SRIOV_IOVM_DRV_FFBM_MAP_FLAG_MANUAL, gpa, spa,
+			      gpa_base_out, spa_base_out);
+}
+
 int sriov_ffbm_unmap_vf(struct amdgpu_device *adev, unsigned int vf_idx)
 {
 	struct sriov_ffbm *ffbm;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ffbm.h b/drivers/gpu/drm/amd/sriov/sriov_ffbm.h
index d8164263385e..6d547ab766ae 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_ffbm.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_ffbm.h
@@ -61,6 +61,9 @@ bool sriov_ffbm_ready(struct amdgpu_device *adev);
 int sriov_ffbm_map_pf_reserved(struct amdgpu_device *adev, u64 size);
 int sriov_ffbm_map_vf(struct amdgpu_device *adev, unsigned int vf_idx,
 		      u64 size, u64 *gpa_base, u64 *spa_base);
+int sriov_ffbm_map_vf_manual(struct amdgpu_device *adev, unsigned int vf_idx,
+			     u64 gpa, u64 size, u64 spa, u32 permission,
+			     u64 *gpa_base, u64 *spa_base);
 int sriov_ffbm_unmap_vf(struct amdgpu_device *adev, unsigned int vf_idx);
 u64 sriov_ffbm_gpa_to_spa(struct amdgpu_device *adev, unsigned int vf_idx,
 			  u64 gpa);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.c b/drivers/gpu/drm/amd/sriov/sriov_iovm.c
index ceb77b9b1ee4..73bc80e60937 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_iovm.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.c
@@ -186,7 +186,12 @@ struct sriov_iovm_drv_ffbm_map_vf_command {
 			u32 size_lo;
 			u32 permission;
 			u32 fragment;
-			u32 padding[11];
+			u32 flags;
+			u32 gpa_hi;
+			u32 gpa_lo;
+			u32 spa_hi;
+			u32 spa_lo;
+			u32 padding[6];
 		} v1_0;
 		u32 padding[16];
 	};
@@ -542,6 +547,7 @@ int sriov_iovm_drv_vf_access(struct amdgpu_device *adev, u32 vf_id,
 
 int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
 			       u64 size, u32 permission, u32 fragment,
+			       u32 flags, u64 gpa, u64 spa,
 			       u64 *gpa_base_out, u64 *spa_base_out)
 {
 	struct sriov_iovm_drv_ffbm_map_vf_command cmd = { 0 };
@@ -555,6 +561,11 @@ int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
 	cmd.v1_0.size_lo = lower_32_bits(size);
 	cmd.v1_0.permission = permission;
 	cmd.v1_0.fragment = fragment;
+	cmd.v1_0.flags = flags;
+	cmd.v1_0.gpa_hi = upper_32_bits(gpa);
+	cmd.v1_0.gpa_lo = lower_32_bits(gpa);
+	cmd.v1_0.spa_hi = upper_32_bits(spa);
+	cmd.v1_0.spa_lo = lower_32_bits(spa);
 
 	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_MAP_VF,
 				  &cmd, sizeof(cmd), &psp_resp);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.h b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
index 657eccc3a819..0a2c1c76c330 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_iovm.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
@@ -44,6 +44,7 @@ struct psp_gfx_resp;
 #define SRIOV_IOVM_DRV_CMD_FFBM_CONFIG	0x03000001
 #define SRIOV_IOVM_DRV_CMD_FFBM_INIT	0x03000004
 #define SRIOV_IOVM_DRV_CMD_FFBM_MAP_VF		0x03000005
+#define SRIOV_IOVM_DRV_FFBM_MAP_FLAG_MANUAL	BIT(0)
 #define SRIOV_IOVM_DRV_CMD_FFBM_UNMAP_VF	0x03000006
 #define SRIOV_IOVM_DRV_CMD_FFBM_GPA_TO_SPA	0x03000007
 #define SRIOV_IOVM_DRV_CMD_FFBM_QUERY_VF_MAPPINGS	0x0300000b
@@ -98,6 +99,7 @@ int sriov_iovm_drv_vf_access(struct amdgpu_device *adev, u32 vf_id,
 			     u32 access_mode);
 int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
 			       u64 size, u32 permission, u32 fragment,
+			       u32 flags, u64 gpa, u64 spa,
 			       u64 *gpa_base_out, u64 *spa_base_out);
 int sriov_iovm_drv_ffbm_unmap_vf(struct amdgpu_device *adev, u32 vf_id,
 				 u64 gpa, u64 size, u64 *unmapped_out);
-- 
2.34.1

