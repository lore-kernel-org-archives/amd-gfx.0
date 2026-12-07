Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586C9606A33B
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3/+J9kU7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAF6B10F176;
	Mon,  7 Dec 2026 10:21:23 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011016.outbound.protection.outlook.com
 [40.93.194.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A10D10F176
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:21:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C3DK2w979iSw7bPUjcTjw6s/YJakTp90XRFDMeOxCm4GVG6o+m9kCStVEHF7YGOdtqlBG2PfY4/yS97XfHGybiZmSEY6vIoemr95QAiWMH/LfnDKhghG0AlfNhYEKC7X/LUzJYMkgxl0aBS9zLzppMOCYzoJ3TuTpevAw/NvO0fCLdg6jhqpkMuhseJhFH5frPgHeIooagk74rU928BMNT0f/2KZSiEjPF1kghHgTBpxfCcc3xYYe9t+JUWuE0iOPAmACPTyUeLYzsw2KkV42iSvYOn1dAPcGR5FyUEHF33sVu7Kvsm3DD4w6TtW5LgldnwFz9ZJnhRP/qFYZmRntQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0qDyJFt08cjLGxJ/P04drAp06Ed/SPG4Xq8S3LOumys=;
 b=BhvHvAGuJhnKLvAMeCddJJMO8O3nYiIfeDsqo+fATFWl+gP3QFPlWENaRQgLBkMa+yzn9hwNIu8CmcQ2jPC7L9z69e/QdtyokLWuZDgP9HRSf+Zyquo20aOJ4Fkl/za5ZuZ3QYlK2CfJCIDQaJ3JtM3CmyRz6eLTwK1Ad6eYI/v7pl9kWTC/duXIOkL6zTKlyfj4vdUcgEchbfj206zt6CY2oYCw13XXt551aE3VLApK+MdJMcww9BWaO6qwsLknMsi7WmT7DssgMBTZNp+31qTdizeXRQE4GIbsdzoKtIUrweIrPx3KU6MxEJwxLbMCSIIeEDDtStNaIm2u6GV4tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0qDyJFt08cjLGxJ/P04drAp06Ed/SPG4Xq8S3LOumys=;
 b=3/+J9kU75ndwa/JbsuzP+qcrIy9bmvC8AsLqUxN7BmwtXpIManGSaCV41pWkjoJgZcxWXzbQkJZ6Lk0XZDeor8NxmF+5V9Fb3A8MGDKjGL4LNZaABGBue8FaLeX4Gkyww86rUwpYJEp+sD5yTyWyHEKAepjMM9bQQzDVbKQ4co4=
Received: from DM2PR03CA0010.namprd03.prod.outlook.com (2603:10b6:5:385::39)
 by LV0PR12MB135619.namprd12.prod.outlook.com (2603:10b6:408:3e0::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:21:13 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:5:385:cafe::a9) by DM2PR03CA0010.outlook.office365.com
 (2603:10b6:5:385::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:21:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:21:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:12 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:21:11 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 32/69] drm/amd/sriov: add a
 disable_access_protection debugfs file
Date: Mon, 7 Dec 2026 18:21:05 +0800
Message-ID: <3a7fca677909a994e3c6e6a89dcd3cc3c2b3cde4.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|LV0PR12MB135619:EE_
X-MS-Office365-Filtering-Correlation-Id: c18999ff-a202-44c8-b0ec-08df544bd1dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: zbWEJNzz94ylJoP6pMc1qMUQktda4/1VOaEjC1KwvAqfcZOOOtbS8g7gqJ/u5IC4+QGfMg9Rxst2PqGv6odq+PwHItWrnDggoZCgyGUmfDKxFhI34kOPauGr/ALhVeusttcsOiT7kgJ2PalplUAgrKT8u7o+tnHMu/InDiXTq6+7n5jkCEgTKHu/g3Z7/ayk0ZHIHFYFOt1luWXm9qC5YpebIHtEtkfBAN7Drk3jkqJCMs7IkLe8S6feFby/5B+6yCc4umnzJHGT/k91WtHUSYOR6lzEBzG38iv5MMjoMqt9pIrp0WLxAZK3D9Dy5ZXuLxAD6iIrf9qVQfuoSYqtY67fyFZo0txiVMU02Y/MjdQ4xCnp4UAYk85nWGN+EWohuLbX3FerDF/+/llxI0xDMjH44uwvn6E/wtUJTjZ0IbxnsPEM93wibPKoOc/USMUO9h68uq4R8Lm/mERJiChCmdElUZzs9hp1vbPeThReJpJis1UXy8Vug8zGkTuZJHhML5oz/iynJDosMbSVncituuCCjhGXDhcRTX8DjXVMVpSl2Hn1u/z8Kr9pgTkGEMQCEQVGiWbrw2uOu+sZVljcP1CWumvtofwhWn4oSypOlxiCBT4cBZcKJPV7neeEsNC6KYiv8RSlkeyJjTLy04PUbcJCt7KNDEKxO4jUX9a1JoPlAYh7zw6DlUr4TE9ONXPShdbO+3LGRW3bKDjNabGeTw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JroAwKN71bN7TLijktd2bU+Vs1v9EZMyww+/zYPoFrfcZ5aB3D3GXF2wOfFGR9RHcR3lPwyqUIKKTbVoWJL7vz0Hzl9D0X8zhfmCdS+WWeGNAwjPczUthTvWhCb8ZHm3OUvPluN5zcmT73GhkXFeiyncl6vMAEY0v7hCKaKjTrwbUCK/J8FIHP8w9xXrFOLDVjjorUaf9BV0G3klwe7OW27kq7m6Xb42G6EdR40MbwAWEaoDfYyhDTavQwwwGaqy6XBh4Bc9/d8CATwEUF54bFam+UEYHU2wM2pyNucr6lZHfsqOBvSwxaw8+V8As1MPndGm8IIZr4WPouQW3FUcn/hqS+K1dwEnVjXfUUC5T3jVyAJGgHtlH2cz6aaxnXB4VPE7C9zcIoV0PpmGkxoqA1uKTNjiwsZ/cz8oxC1MNlL91+obKYO3GxnpdVwSo4JJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:12.9594 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c18999ff-a202-44c8-b0ec-08df544bd1dd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB135619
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

A non-zero write leaves framebuffer, doorbell, and register-write
access enabled, and opens those paths for every VF. Later closes of
those paths are ignored until the file is cleared.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h         |  1 +
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 32 +++++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c   |  5 ++++
 3 files changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 8ec5bf05fc09..7b8990f37852 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -153,6 +153,7 @@ struct amdgpu_sriov {
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
 	bool mes_info_dump_enable;
+	bool disable_access_protection;
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index c5646f3a94fd..5c34628d14c3 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -51,6 +51,36 @@ static int sriov_mes_info_dump_enable_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_mes_info_dump_enable_fops, NULL,
 			 sriov_mes_info_dump_enable_set, "%llu\n");
 
+static int sriov_disable_access_protection_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+	unsigned int vf_idx;
+	int r;
+
+	if (!adev->sriov)
+		return -ENODEV;
+
+	adev->sriov->disable_access_protection = val ? true : false;
+	if (adev->sriov->disable_access_protection) {
+		for (vf_idx = 0; vf_idx < adev->sriov->vfmgr.num_vfs;
+		     vf_idx++) {
+			r = sriov_vfmgr_set_vf_access(adev, vf_idx,
+						      SRIOV_VF_ACCESS_ALL,
+						      true);
+			if (r && r != -ENODEV)
+				dev_warn(adev->dev,
+					 "SR-IOV disable_access_protection: VF%u enable failed r=%d\n",
+					 vf_idx, r);
+		}
+	}
+	dev_info(adev->dev, "SR-IOV disable_access_protection %u\n",
+		 adev->sriov->disable_access_protection);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_disable_access_protection_fops, NULL,
+			 sriov_disable_access_protection_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -65,4 +95,6 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	pf = debugfs_create_dir("pf", sriov_dir);
 	debugfs_create_file("mes_info_dump_enable", 0200, pf, adev,
 			    &sriov_mes_info_dump_enable_fops);
+	debugfs_create_file("disable_access_protection", 0200, pf, adev,
+			    &sriov_disable_access_protection_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 2bc793dc2f8e..9056434afd45 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -1177,6 +1177,11 @@ int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
 	if (!vf->valid || !res->pdev)
 		return -ENODEV;
 
+	if (!enable && adev->sriov->disable_access_protection)
+		access_select &= ~SRIOV_VF_ACCESS_ALL;
+	if (!access_select)
+		return 0;
+
 	access_mask = enable ? vf->access_mask | access_select :
 			       vf->access_mask & ~access_select;
 
-- 
2.34.1

