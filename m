Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED831606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ap+oioK2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85D2C10F188;
	Mon,  7 Dec 2026 10:22:30 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010003.outbound.protection.outlook.com
 [40.93.198.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB70110F188
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FkFID+b3wwMSOLgrHDIggMH/SBh4mVzkSNilVVJ6hbQbQdxl9JVEw89DLW40edPwkl70wphxqp/+uU5FK7pdP1iqvgRjBFoWyLkdj64+3snti4+Hsr0aJD8qDqgZQwzx9DURiJ9OGMXu/Ng+bffb9O1mnDoXCwbABXyxjBWbA4pWzkFPAR+NwODRe/v7P6LPNmdq2OwnjJkoy3hRiwu9UEm9w1nITh5i1FipIrhceQI3eKfu/zbImlbAgkM7/1CbXyGMxBh/JBXkVki2m4Deblc+wsaI8JrvuECkv4ykaXb2cb1kHMiUGtFXGdtVPFkoanC2sPr10kEQ2ZnpTGwKlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uYOAYWAkArybA5h3ZXgUFWj5R7n4sNibqFSo09tiboE=;
 b=oPrrQXKvz5x8jsMwDMTLROuwQnXG48k6HcFb2UZvVfImIadViLTLhUqCZlW5b7sFWH9S+8W0cY3Ap47h7D9ExSot56awMV39GUo8K0kYcXz/ZxbdU7//Xx7rqVuXFaQgA1CeTxzUmaGRIecEwanOH7jz3OUy9s0CIJ5pUAymCpeKTxeR7xNPXPuTx3fsk9Tz2LJkj91X80tHO79l9z1+KBzIlDmA778d20jpaKF3iocTlWZ6VGhbDZkW3G1UBPGC+2uAX27EJpM46mPHKpaGSGj+51LihGkpHJlrX5v9vk1/DwD3xn84mut5t3MFLoUSTXYtL+DSwpRzaMUrfYnAFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uYOAYWAkArybA5h3ZXgUFWj5R7n4sNibqFSo09tiboE=;
 b=Ap+oioK2zfioxx1JaslzAtyGciySN4tI9BKBsXyIvN+s8qgR/pd9h4sdETCTn5/UIrZnlUoBt1fz4o0OTcIW1iyLhk7TxhKK4p0PRtuRPzV67QB8p/8xSOeasL5Xw2kwAjfYOqzKhHJyPeQVOeBboFaADlgIDAGrp/sr2zbhNp8=
Received: from DS2PEPF00004554.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::516) by LV9PR12MB9830.namprd12.prod.outlook.com
 (2603:10b6:408:2ec::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:20 +0000
Received: from DS1PEPF0005344F.namprd04.prod.outlook.com
 (2603:10b6:f:fc00::2f7) by DS2PEPF00004554.outlook.office365.com
 (2603:10b6:f:fc00::516) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Mon, 7
 Dec 2026 10:22:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344F.mail.protection.outlook.com (10.167.23.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:22:19 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:19 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:22:18 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 39/69] drm/amd/sriov: add a bp_info debugfs file
Date: Mon, 7 Dec 2026 18:22:17 +0800
Message-ID: <721f59ca823f8a10cb5909a1acc828abbb822982.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344F:EE_|LV9PR12MB9830:EE_
X-MS-Office365-Filtering-Correlation-Id: 17f60fe4-8932-4182-8af2-08df544bf9ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: o6vlhIQmcXqtuqYfGPkke6mgG15XTCcDiu59TMeRZVeQHr8G3lF2HszEIPvYkGDVTZVdOvtmxUYJm6ezfTuAMWxw5BK1GW8CilpvrS/A5Wd8Bban2YJsiE0qJkgxAjiHZN1IajehIjfa9vE/o7tne7ySpg8VkinA/6elgG9a/ZOowJHn/N8evBSYq55txy1iRO6//fuT8tl/1Z6fGenIrIg8IWkEdCBpvILgI6TlQolCwVAYJ1srlVTbWmH2tCvg//t8Ve+4D4eoRpBy6yidpjDJmEbMLu/X8FHXziNYb4Y28ZFhNiVPXuJnokHaaE6q1NueBoJGmYPBMPNii3SsonTPO+/LhDmngjiJ6vPDE3HZ9ZcR8nNJ0cb/YBq2aigPoOSRDnn1gpl1Sk0OOHVQj2+IQlWAj7FTNGwmPNOd8/VFcd/gfzypKLLA1g9iby3khK4mN6/uqIy0zEJ/9V9xqgbLU91eGpM0I/KnG85DgxVfpjQBCmKQzgsrZ3t4lKE63X8xipqNP20hvHeK/PFLO02FX324rbnPstXUbq3vHF+PHaW5adkfIBtkpdAFOOwtJUgQXUV4yBPjCkBnR3/xfgEsUPxIdzp0Egu9npENk26dB8EKT14lD6oYgQ7x2vMEbB0tXb3A91TBvy1E4yxGRWPeXkUdPg2LLOMd+SNZS3DUvf65HeVsOrGk8kE0K30ef8B81VD4y8jaq2/vXaPRhQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KXIGBQXNhtEPM2dCzcRNErmb7hNscej/SluWHBwNQZDph+VYh7z1N5S2TmG+vkj9e4IGU/U9+3nTM3sMljeY2SiQNvmm8/A1HybO0cm9es05rQO70mpp+p87TcAlqCY8IhJb5vQa2WpTByV1hB5Ogl3XCHsi8292dXWM5J+gYVV0F5f6o0dxI8RBwzO0TuZLbDXtYSjMI2UICB8BhNzberbHt9c6IKTUmwWOMto7+61VWywwF2PbpVCPr/bSITgQKTB+jlzK05mFhFbLzSsVaKU0C9AYf1PSxH6jIyI+M82oAtn5HwfbMHkRYVO6Wgqs6YLhJGShZQ+oGpaPzr1vSVM6KhPpotnSuewtGqwNzr5oOmCqz5WZ5xDylvYdZIaesbCYa68ACoU/UWNkjGegYXzWSfCVGfCikZkbna8mZ7GAzHa5xSIoimHRxlRXmibt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:19.8296 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17f60fe4-8932-4182-8af2-08df544bf9ba
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9830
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

The read reports in_bp, ws_cmd, hw_sched_id, and vf_idx for the
breakpoint currently held.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 28 +++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index c80371fa637d..01f1f93e2454 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -208,6 +208,33 @@ static int sriov_bp_go_set(void *data, u64 val)
 
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_bp_go_fops, NULL, sriov_bp_go_set, "%llu\n");
 
+static ssize_t sriov_bp_info_read(struct file *file, char __user *buf,
+				  size_t count, loff_t *ppos)
+{
+	struct amdgpu_device *adev = file->private_data;
+	char kbuf[128];
+	int n;
+
+	if (!adev || !adev->sriov)
+		return -ENODEV;
+
+	n = scnprintf(kbuf, sizeof(kbuf),
+		      "in_bp=%u ws_cmd=%u hw_sched_id=%u vf_idx=%u\n",
+		      READ_ONCE(adev->sriov->bp_in),
+		      adev->sriov->bp_ws_cmd,
+		      adev->sriov->bp_hw_sched_id,
+		      adev->sriov->bp_vf_idx);
+	dev_info(adev->dev, "SR-IOV bp_info %s", kbuf);
+	return simple_read_from_buffer(buf, count, ppos, kbuf, n);
+}
+
+static const struct file_operations sriov_bp_info_fops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = sriov_bp_info_read,
+	.llseek = default_llseek,
+};
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -234,4 +261,5 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_full_access_timeout_ms_fops);
 	debugfs_create_file("bp_mode", 0200, pf, adev, &sriov_bp_mode_fops);
 	debugfs_create_file("bp_go", 0200, pf, adev, &sriov_bp_go_fops);
+	debugfs_create_file("bp_info", 0400, pf, adev, &sriov_bp_info_fops);
 }
-- 
2.34.1

