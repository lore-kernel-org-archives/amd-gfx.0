Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10303606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AGUkRxzi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9993410F17F;
	Mon,  7 Dec 2026 10:21:37 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011036.outbound.protection.outlook.com [52.101.52.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC65210F189
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:21:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEH88CCoVe7Tgrps5wykdcnh3AlYdBuj2zeAcTDeZyFNQrG5euDOBwPlXKFu1zDVOmq5h7ug9I4lNpI7aBs88+bz4Sz1lHrmBCxOvb5MayiivrV2VB08AzJ1yaKTz0FP+2zxHPbBJUeuOPnBSbVa0+dB47pp2XYckgjjwS6LJEh44+BZ0r4zCHjpaASuB2BPTVdkfwDOTMLgVbXJt+8dYDtQoIHx7vsbWx6YwflHwhSXyEcorqOBgQvHEsSSukZ8oJmb14Tt4XAeaGc4JAJFIubofqK9jzz0e6/QL/PxZw+75rUPIDUIlCxHIP/hE9VqAOR2letdOyiXNOfBMPBhdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4p64EgKqZGUckNIAtBMZMsyMlBjk0LsTnUmPTAN0Gns=;
 b=lajMPf4cfTpAL8Ib30601otB/blLFiPfZQSRFd9YBN8G1boeM3rmVdnl6F0Pk0NtcyIM2UkH6MwIniuKsSIQsTQ9gvJKHLtCe8G4OlVpFqDZoxYtvrdQwb7H/FbXKyu66/KRkuHI24ih5mgI7UDXCAZSc8QHPjuxUtPV+YnwvZUGFQm2vf1cbpCRB7STPB/Ocrx/B5U2dDQq9EI6T2jDzuqpxNO42WLJmcwfPJBc0SlQpAWHiYa4lG3FqwCeHFnPeWBUDstwuM4hSrbMJv/ek8eJd3Q1ce/+nqlHI1NomOI+FlaMMhrubVtJSDrthEy5/Y8FKnxdbkf+BvOZiAB9dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4p64EgKqZGUckNIAtBMZMsyMlBjk0LsTnUmPTAN0Gns=;
 b=AGUkRxziQeJHSYpAnBkUcbIG6YKHOUqo3kgkl1iRneoc9h1cR7QXzOt2ozSUbbS3NJI61rlSXGGOBjA8NORTips7wryaFy0aWQRMLpGNpprGqA4j70TVrZzHH8H8kyuN7zAerQrgm4rYzzGG3hd98LQgj1MXjye4G4h4bxDY09M=
Received: from CH0PR04CA0056.namprd04.prod.outlook.com (2603:10b6:610:77::31)
 by IA1PR12MB6164.namprd12.prod.outlook.com (2603:10b6:208:3e8::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:21:26 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:610:77:cafe::a1) by CH0PR04CA0056.outlook.office365.com
 (2603:10b6:610:77::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:21:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:21:25 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:24 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:21:23 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 33/69] drm/amd/sriov: add a disable_psp_vf_gate
 debugfs file
Date: Mon, 7 Dec 2026 18:21:17 +0800
Message-ID: <8869aa3109dc23708d186a9cc75c6ca85e9436c2.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|IA1PR12MB6164:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e914ec5-3364-48dc-5b9b-08df544bd981
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: AI7/p+1XgJzHK/1svMMtCD06QX+Bu9vivT4fcEsC3MXn4qqGDHaK5KiVpte9aOakBDG39v4JQxaUO3XpqUHen7LBA8eswqUD7BJmte+1djmN9jipQRQdtJXPTVFr/WfwslktJxPsM9zpnN+sNezQSuO+5iyW9QWAX6UhZV9kDsQuOzWQvYbw9qrrxNGHIpLI/TqS+Doaoa08xNRIWjCnf/VnqYsXnhcgXynUtJiUNnsc2vXkWNSUkEsmrsex7ztA8RFxSZl4UM5jLTxC+Zp/N3RgWC+OQbpL6tgV+9E3retBwSBp/UyHDmOnkmCEU3bBlozbUuSAeaxCqlCVWjVQm9LRZmH5Tmpgcj5IKw2ka/2Pog7+iJ1go+dpNsBs3msG+7WiI+n1yraoM70ezLWIUc6NuFrSH+K7fVbKAhD23ScGWEz3zXXZsmvq5iavT+i/Q+a9T7sl0l8EWYGv0X/ykifUP4UX25dTKxyisJuBv0+h1Uu0gofKUJh3Lj8RTIiuuc3ebyIx+ZigvdlVm0hvSNR0Nst97yIfx23jWI0dkq9kMsY8wyjm+8b30/MiB5FEegKDJnBCzC1IIsH6+XHqJkfRpCFmCh/njf7tdcdbvP0Bh7/ZWSHxh3jkVBy4R17lfIzLtz/5czdQDsBEjV6t/C75b//GPglWwEkZg7L9qNTZXcsI045anGwpblsZDc07t7dt05uFtNYbRC7m78T09Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hIC1rJ7A2lejf9uRnAosFZw3+r4CempgAeuPDesdwxA4xyG5+bnDj9Z/hUU9PRBoaYtjbkUfkz8B8l7bS6KsZbDy5rhNioJ+Pyvg8w6Dn1yLX1gLDGD6Wx/aNeZ6UrOnWVjNS0aWfkek8Hfrr4mNWlG7oQYLTN5H86+xOlSMjwOKP9QM9nV/dg4bMNLA52wE1zROEl6b5roSPLl9w0+JK3cOPci68q6FPQShJ/nGqUPSYcGP5JzZ14bCxzclTtsz/eyoAZmkGQDLijyGBMQL1LROJH3atvnmhdHGkbwplpRguFcYDpKPgA7JLEXnQFSi1CK+nTtlstlY14FB33yFfEdco013ymQZ5YCDjdbooTQ62eC4tAbmgDuiL4doce57ncAdH2eder7Z+LFrrkNeLCn/noAvVMUxlCgBquLMQKWsAEo/S+2QyZa0+9aum629
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:25.8025 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e914ec5-3364-48dc-5b9b-08df544bd981
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6164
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

A non-zero write stops PSP VFGATE so the VF mailbox stays open.
Zero sends VFGATE again.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h            |  1 +
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c    | 33 ++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c |  6 ++++
 3 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 7b8990f37852..3acbf72deac4 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -154,6 +154,7 @@ struct amdgpu_sriov {
 	unsigned int num_init_funcs;
 	bool mes_info_dump_enable;
 	bool disable_access_protection;
+	bool disable_psp_vf_gate;
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 5c34628d14c3..a84332a84b98 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -81,6 +81,37 @@ static int sriov_disable_access_protection_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_disable_access_protection_fops, NULL,
 			 sriov_disable_access_protection_set, "%llu\n");
 
+static int sriov_disable_psp_vf_gate_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+	const struct sriov_psp_funcs *psp;
+	unsigned int vf_idx;
+	bool enable;
+	int r;
+
+	if (!adev->sriov)
+		return -ENODEV;
+
+	adev->sriov->disable_psp_vf_gate = val ? true : false;
+	enable = !adev->sriov->disable_psp_vf_gate;
+	psp = adev->sriov->psp_funcs;
+	if (psp && psp->set_mb_int) {
+		for (vf_idx = 0; vf_idx < adev->num_vfs; vf_idx++) {
+			r = psp->set_mb_int(adev, vf_idx, enable);
+			if (r)
+				dev_warn(adev->dev,
+					 "SR-IOV disable_psp_vf_gate: VF%u r=%d\n",
+					 vf_idx, r);
+		}
+	}
+	dev_info(adev->dev, "SR-IOV disable_psp_vf_gate %u\n",
+		 adev->sriov->disable_psp_vf_gate);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_disable_psp_vf_gate_fops, NULL,
+			 sriov_disable_psp_vf_gate_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -97,4 +128,6 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_mes_info_dump_enable_fops);
 	debugfs_create_file("disable_access_protection", 0200, pf, adev,
 			    &sriov_disable_access_protection_fops);
+	debugfs_create_file("disable_psp_vf_gate", 0200, pf, adev,
+			    &sriov_disable_psp_vf_gate_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
index 12daaba2fbe0..a84bb86a7f72 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
@@ -81,6 +81,12 @@ static int sriov_psp_15_0_3_set_mb_int(struct amdgpu_device *adev,
 		return 0;
 	if (vf_idx >= adev->num_vfs)
 		return -EINVAL;
+	if (enable && adev->sriov && adev->sriov->disable_psp_vf_gate) {
+		dev_info(adev->dev,
+			 "SR-IOV PSP: VF%u VFGATE skipped, mailbox stays open\n",
+			 vf_idx);
+		return 0;
+	}
 
 	cmd = kzalloc_obj(*cmd);
 	if (!cmd)
-- 
2.34.1

