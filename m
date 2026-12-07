Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745BA606A322
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=288Q5h8Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 104B510F17D;
	Mon,  7 Dec 2026 10:21:55 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012045.outbound.protection.outlook.com
 [40.107.200.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CA1510F185
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:21:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OYrUM3ah631Xd/Aeb4rYGbgCpovvttoslHHnHotBgnLGw7HfQu4py12rT2nrGHuQHPIJrUcnDZ6PTciiiu6YEcF0sAd6dFkGi3/xKnZnF3r+ePbN9UaHrRFG87i95sc6HcfdD++jYKKjtTaj+MfNwLvP7bSvEfwwT4VtLVNcxl0ghpJnOCfyOCqtRh8ASGOr9ngBU3fSFcwqRoSe6X16guBYJHfiRb0oIhUmHndJokzEP6cmTMdhFx8b4hZLnea3g3NH/mVuZfeZagVAeKtermpw2kZyHkeLW59sq89IWW24ifCTSyPpQeLZCM8/eazewSsLyZ4Z0QVzR7jQxkDfsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fTZ96vBbQt+QetzOt9rGQpuUosnuUKvhmNon7K2pC/w=;
 b=qz687PJeh5OJcQVvx1SuZea9b2amK0C4DS9Rl2UT0sQzNtnin714JrTEUbccOe6vuF8DsQTaWV+huo5rPfRtPaXGzugu0E9c8jTLKk+zAwhf/cCjtzonw94WkbMPKoaubqWUEfk6sdBFeTe4KvtSuBblInPY04wHWB+rkyD6BnfPze22ViO6rE490e3o5TY/8SRjsI9GCeO1PAHLzHq+R5KS5fR3NA5OtcVsOm0Rv2piETYeA70eLO+uxv8TwVwAvNfHCu3/7yVcV1LuCWALKzYGwIFLFIHe2PXL9/+OVp6AOBkoBXfd3wMX4XQXimrdnaqbQVeTEK3DXdLjRbm/ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTZ96vBbQt+QetzOt9rGQpuUosnuUKvhmNon7K2pC/w=;
 b=288Q5h8YnJ10yLUMVBxuwty2Pt/9U56bXJnekodAIB/27G6ae5Y3U0OCvdA9vA9MLLc+0VKXCBTlxamcHnqk6/VH563b9rDVXW993IXKEg7bDIvW1Oq4KBOGN9JwYOlw9VDSI6vjTdzqJWgql44ZDCmNNrAtj6QYOqRS9/n64aA=
Received: from DM6P244CA0003.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::29) by
 CY3PR12MB9677.namprd12.prod.outlook.com (2603:10b6:930:101::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:21:45 +0000
Received: from DS1PEPF0005344D.namprd04.prod.outlook.com
 (2603:10b6:5:174:cafe::a5) by DM6P244CA0003.outlook.office365.com
 (2603:10b6:5:174::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Mon, 7
 Dec 2026 10:21:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344D.mail.protection.outlook.com (10.167.23.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:21:45 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:44 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:21:43 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 35/69] drm/amd/sriov: add a cmd_timeout debugfs
 file
Date: Mon, 7 Dec 2026 18:21:42 +0800
Message-ID: <f6e9f3e6af965e0da8de04f353df8a241333e773.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344D:EE_|CY3PR12MB9677:EE_
X-MS-Office365-Filtering-Correlation-Id: d24e78e5-3b1d-4aa3-54f9-08df544be50c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: aAjsST84tYWQbW7eeiydTa+A0o6DFbiJjQ5ZMFMT6It5PFCeEfpQD+Pkut6Txzxm0BylRJVLUfNp4e/AR8br8Bh/3jTNwqfCc0dPjifWF+qeCW9/7/hN89nQyuHLa5xZcgX3/mLGp7M99Jv5bk0Ik9QUdoEqsh6wazXWBpxWJCy4xQHoyuh0weT0EgBoy3MV2Y+K5jwjIgmJPeq7+QMFTxPFS0t37KXClc/guYx7tqKE+FqMj5Go/K1f2ETqX5d1q75DLxMRvT1kig9ZmtQurFolupcJ54zelyLPl4wD1KZuQIrehbVXXW5jfLH55zF8jzfR85KxRLV0/iDpOHkvHBvjUoFlLgrlAGXCL4BGP6plyDu6alUzSrXfwycLakEIKnWvOOHbcbnW8DadarzOVyZ43UEMJjMQSU8oMVWP/BXvMKl25aV5hEDHi/kmbBWDCscwfVo7OrQGIFvxWVF3QDNOH0rqrW3bdCBb4yh00e6vnHS4dRpjxClmZVnCklJH+1RBr7xEInJNHbR/imwR5gDU6djcglNP9mw2CHqlhmT81MIqnzEftTNDU+4eLtoshIE+akrm1om2dvLmCwGjyl8VqolBiq6JCXGj/DaRPQjIj2r8jP1VH9MmqUk6E+rsMn2LyUBxLXQSWBz+sqCzPCY5GupkmdSX6mAU1y9PFVLYBQYgRave0ljjNVtELyvqcPkIF4hg9/mjvqHwPHyMuA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SzE6mt+WQsUPwRQpTKJ4ibZrX/riPoXI9eCcKyIZ9Q6FwGu0pBtEv2b3sGnjbg8droliGhcnc2PKVGiWk0gfrBMDgR1od89c5qsRYNQbUo+AFR/HcGe6xAuAaYA6ay0Gd4x///TAiMKeTR9zedgwiiqj0AomXOE/5u+yAKODk7To3LqwjeVHQccMAJJEZqkO4H38fhVGm5oHW9n1BJXMtd6aSeoTF67J0xxTxMD8vchEiCICefOsFqZGaTUBJ9rvm2JjtSWTU9Ai6iT6JHGA75eEx6cN/5eN9Fiby5Rg6EOT5py3gPPMnsPjK6xqp3SuB3WWIn4I/XV4Ba+Lz/YWr9lgUpSKGUi89dT4+XfeGwloniIyglydDrixaeJ4IK4bezLyfMpTRZtfpaPvOwZIUO9M1/+XaYAjFYrLG5YcxrKE8atRlUoFWfI+CVVj3MBC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:45.1226 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d24e78e5-3b1d-4aa3-54f9-08df544be50c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9677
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

The write is the GPUIOV command timeout in milliseconds. The wait
uses that value, from 1 ms up to one hour.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 21 +++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h  |  1 +
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 0c79b437e4e5..0d519bc254c1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -140,6 +140,25 @@ static int sriov_force_switch_vf_idx_set(void *data, u64 val)
 
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_force_switch_vf_idx_fops, NULL,
 			 sriov_force_switch_vf_idx_set, "%llu\n");
+
+static int sriov_cmd_timeout_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+
+	if (!adev->sriov)
+		return -ENODEV;
+	if (!val || val > SRIOV_GPUIOV_CMD_TIMEOUT_MS_MAX)
+		return -EINVAL;
+
+	adev->sriov->gpuiov.cmd_timeout_us = val * 1000;
+	dev_info(adev->dev,
+		 "SR-IOV GPUIOV command timeout set to %llu ms\n", val);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_cmd_timeout_fops, NULL,
+			 sriov_cmd_timeout_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -160,4 +179,6 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_disable_psp_vf_gate_fops);
 	debugfs_create_file("force_switch_vf_idx", 0200, pf, adev,
 			    &sriov_force_switch_vf_idx_fops);
+	debugfs_create_file("cmd_timeout", 0200, pf, adev,
+			    &sriov_cmd_timeout_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
index 055f4b61b24e..7148d57abec4 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
@@ -45,6 +45,7 @@ struct pci_dev;
 #define SRIOV_MAX_VF_NUM		SRIOV_GPUIOV_PF_FUNC_ID
 #define SRIOV_MAX_VF_SLOT		(SRIOV_MAX_VF_NUM + 1)
 #define SRIOV_GPUIOV_INVALID_FUNC_ID	U32_MAX
+#define SRIOV_GPUIOV_CMD_TIMEOUT_MS_MAX	3600000
 
 #define SRIOV_GPUIOV_CMD_IDLE_GPU		0x01
 #define SRIOV_GPUIOV_CMD_SAVE_GPU_STATE		0x02
-- 
2.34.1

