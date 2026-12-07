Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FCE606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jOIlBd0Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F34D510F197;
	Mon,  7 Dec 2026 10:23:39 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013063.outbound.protection.outlook.com
 [40.107.201.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA37410F191
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZyIZVDrfahP254uRelb2uMV2CMfuBdBW0oqRBvK0dPufbphd1QpLsRk8B0fEBW1fmnu3hPEyfCK1+u5Hfs1uo1RlexMypckqUaNZ6/o2FV9r9dz1VTOwfeg9A/K2l467Zl09JKWS1sc5wKBPEGDxZi03b0IT8+beXyCBXubCOEcdk/xjaGuS8ZyGW/zJmDOf0O4nPSmwt6w9R9oZB2yJfkYZQzRcJUYgponQvP/CpAaNXWqDqgLLYuT3po9ZqWo31HuqUmdQKkmEt/DBJ9SzdLE5zHgAPp5ccGq1Z4gXQ1/wMJ8crF+yjfQ+YNn3CtZOHlqDFK4I/AWqi5LxUgWZ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MdzILn0zRhM+9pci4dSYgoLIMIY77TgLZYFzXTQTqlY=;
 b=vr+DidkWs6vff26nDlsoDxW2cXZAh89wGyD8a4g+2yOyWOPXNkeSxOtzRmSnbrQVkGnWfUIGS0Th2kq4PQNRgsBc3AORU3nJ9184fuVGMqxUxG0NPei+cEQYSQTXVyAZ3JSSgDgaARvNb/0gvSvDnCUN8hFWRSSp0XFXYtszQtYhxuLtYweB/gq4DTQxIe/ofY9ynH8jkCmQHljnOuccYWVuZf4bdoy9TgTmv8bkg/nG12OtzVtPSBZBSoqupx7qBhbXPFOYKtKvOXJrAGW3oB9foPivpm3Rl9auIrT0A/IfSv4AzSZ8kAK1l1iZpLpj/fV2wCOHiUOC/ArtpFOE9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MdzILn0zRhM+9pci4dSYgoLIMIY77TgLZYFzXTQTqlY=;
 b=jOIlBd0YvldkO2AvzIq/xU5Goxe5pJE+hPZTM0PwHexEY7ITjDlL/wXh3/4OzaXFZym46m8GrB1mG8vk8vHrrKoXgCdDx9NTPTSueU9KgRvBMLaVGRhqA8FeOb3euk1izAkoa47pS2HZ5OlrPz/S9UwJGWfWFXEUY4+WJ2oFxdU=
Received: from DS1PR05CA0020.namprd05.prod.outlook.com (2603:10b6:8:23f::7) by
 SA3PR12MB7783.namprd12.prod.outlook.com (2603:10b6:806:314::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 10:23:29 +0000
Received: from CH7PEPF00000017.namprd21.prod.outlook.com
 (2603:10b6:8:23f:cafe::42) by DS1PR05CA0020.outlook.office365.com
 (2603:10b6:8:23f::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon, 7
 Dec 2026 10:23:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000017.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:23:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:29 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:23:28 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:23:27 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 47/69] drm/amd/sriov: read NBIF mailbox
 transmit state
Date: Mon, 7 Dec 2026 18:23:27 +0800
Message-ID: <80219c885865b3e8da0b3d738344bc9798e765a9.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000017:EE_|SA3PR12MB7783:EE_
X-MS-Office365-Filtering-Correlation-Id: cda812cb-24b1-4325-8ad0-08df544c2354
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|22082099003|18002099003|10067099003|261021121427099003|11063799006|261026140227099003|261028144727099003|261009223027099003|261102123227099003|56012099006|261022105027099003;
X-Microsoft-Antispam-Message-Info: 4t1nB3Murb65KdPaX9kCHkJWo+SHV90NRk+bB/gvWFNdd/8Kx2MZNrx5q9Z+oEYhZXePxL3/i78Vw8NVyu2Qjw8niMYmJTxAfkpOJMZ2YffYW8HLwc4Cjvi7PqfX1ynXzJlqjG4RplBGOKVJb/s6n2TmZW8WjQdFydgc+V8QgWraqL7Wyc9CUOE8skSpJZ+d5L6v7sGsL3omp06+LUR/q8x5238bVLLPWJBhDnriLK31JLDwGWNGxEGZ0repaLFtWCJW3+/uhZocXQdFo4j0agIKTaBeYG02JyCsiTtCdHhz4hiJ6bVYTRE+7qsXOB3KlRnExoU10iOjM9fqGgbuCn4ocs8UMpr235VhnvGFLTXhwZXsVYSNwJkW184+QeeeZ9uzDhswvVMac5dRvJNvGItEOnJTF917bozgLb1O8BcRSnZiLVbBCtLUqb8R0uDrXMmLhYp+LAN3x1l47Tq8t+mrt7ZyYiMNRKjfSYJIBqHvrDjJhwzbJ4VH3L4qgPFoitLlKVHapi9fx0gpmlLJdUQPo6h1JxkjXOR7HP/5eKbtCFOhbvTlD0yRGTOO+SK30Qk5x2FbplJPO4VUg+ooSTwhadErX2DIqFrGVCE9wWsWuMTttgMNpPZLk3XUt/jLjm0E5iGyf6MpkmAAn7mJ0LyKKJ8IqKK8bb2j3LMHBHt5N/caDU/iYwq5cU+euWMuVfaazQSN3r8nL5GB59wO1A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(11063799006)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(56012099006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: q8jstPE4IfQLH60QLbfVqtDh1xPK8W1j/zRhJk4nCURo8moSlCp6mKGoJ0EzY1mSUVbVDnHdRIXTp/YV6cTNqOomCvlL9FjV4+tAx54b2tXFma3V61ItDAlaSG5g2rdMfC8k6oPNs0fX5aSa+ybCSi4GieSjx7a5UCWCgeNVPsfz2/Eb8QaNPocGG+yIk7l4Qhg8GD22nw/QpiNLRx0zAu5hg60QOvXaRMS+av1LCO1rAax7Ca/v9U3DDAiMYe0SZs3vKttOOOwnJgkwYEyREBlUzCGKAE4NkW5gJc+1WxBgKAf9lMdTDwM9m0W0GM4c+a693X9vufnDHU3x/q5fVU0ex/SX5KY6V3KCqpN8AgGE5UA/TFz+mczRWFva9+DSl1J+I8Uc5/JqbaaYLRVRayeU7CCG1yNHK+Xs2/We82J5KIRHgfHygqRkOCMIda0E
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:23:29.6344 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cda812cb-24b1-4325-8ad0-08df544c2354
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000017.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7783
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

Whole-GPU reset saves the PF transmit buffer and ACK before the reset.
Add the NBIF 7.10.0 read of that mailbox state.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h            |  3 +++
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c | 21 ++++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 6735ea58071b..ef3ede12a7c6 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -99,6 +99,9 @@ struct sriov_nbio_funcs {
 			       int offset, u32 *msg_data);
 	int (*mailbox_trn_msg)(struct amdgpu_device *adev, unsigned int vf_idx,
 			       int offset, u32 msg_data);
+	int (*mailbox_read_trn_state)(struct amdgpu_device *adev,
+				      unsigned int vf_idx, u32 trn[4],
+				      bool *acked);
 	int (*mailbox_trn_msg_valid)(struct amdgpu_device *adev,
 				     unsigned int vf_idx, bool valid);
 	int (*mailbox_ack_msg)(struct amdgpu_device *adev, unsigned int vf_idx);
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index 9c832050f086..cc035059f649 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -280,6 +280,26 @@ static int sriov_nbif_v7_10_mailbox_trn_msg(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int sriov_nbif_v7_10_mailbox_read_trn_state(struct amdgpu_device *adev,
+						   unsigned int vf_idx,
+						   u32 trn[4], bool *acked)
+{
+	u32 tmp;
+	int i;
+
+	if (!trn || !acked || vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_CONTROL));
+	*acked = !!(tmp & BIF_BX_PF0_MAILBOX_CONTROL__RCV_MSG_ACK_MASK);
+	for (i = 0; i < NBIF_V7_10_0_MAILBOX_DATA_LEN; i++)
+		trn[i] = RREG32(SOC15_REG_OFFSET(NBIO, 0,
+						 regBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0) +
+				i);
+
+	return 0;
+}
+
 static int sriov_nbif_v7_10_mailbox_trn_msg_valid(struct amdgpu_device *adev,
 						  unsigned int vf_idx,
 						  bool valid)
@@ -395,6 +415,7 @@ const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
 	.mailbox_update_index = sriov_nbif_v7_10_mailbox_update_index,
 	.mailbox_rcv_msg = sriov_nbif_v7_10_mailbox_rcv_msg,
 	.mailbox_trn_msg = sriov_nbif_v7_10_mailbox_trn_msg,
+	.mailbox_read_trn_state = sriov_nbif_v7_10_mailbox_read_trn_state,
 	.mailbox_trn_msg_valid = sriov_nbif_v7_10_mailbox_trn_msg_valid,
 	.mailbox_ack_msg = sriov_nbif_v7_10_mailbox_ack_msg,
 	.mailbox_reset = sriov_nbif_v7_10_mailbox_reset,
-- 
2.34.1

