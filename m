Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07820606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qim7QeIG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97B7510F15F;
	Mon,  7 Dec 2026 10:17:15 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012003.outbound.protection.outlook.com [52.101.43.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA6CD10F135
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:17:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JYfvLKMxur/ELvFtbyNeVmKmBlL+K3XYrxYniYREAvg0nWs30Yio/Pyou2h2uiMmj0TLpZ4b+c/44ZERVjNg/3xQhb0yE95kOUTh4vwzjVk6eT56wW3m4i25g4kJu6iRz8wBYi2GtB2frlv6s4JVMwhcdrqWjmMByHDbi5XKVZ/zTlx0nbhUiDNRzZr9kH2+OsyhCs4BR15ayALH+SecoLCDfwiu73DeqVDyukrPyHbz2C5+arK2ph88sukWb5/W0Yr17xPHOkTOBIrk3V9jIcpllrwS+VF55n+ph02FCROttzvvO6usviDZ3iIpe3v4+Z5ADbN0b3IbkNJwrBXpbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zoNdOBT/M46AmDmRaofcOp/wJT7zQE5V951Hhizjw5k=;
 b=q/sjTIpT+Zbau4fHi0WDU2eAnABNGu2vWDAQYGIKMm+VNkuLJMFvqQn3Rvixqu9OADNDKM4br6jozV02tzy1qsd11v7DtAHY2PlcVZeeWM+2Wqz/lviFIrNiWnFb73jvpzB/imM6q3rs/L/bAIGBTDIvaSqEt9lfJXJC+L1cdZCVN61ydYh2fFU6k7XoNMpg2CFVIDFZPWVNzPX6WorDUrWFqWXnjvoC+VfIljMc5KXQMUlmX5DXQNOogg3k0hyO0LZT2kNoG4wU9ZJ6+MYWmVFiepglPMiAXwW39jcBYvDaAY6bwkJza9lN0siG2h32U32ppH078VOzrclM+kOFIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zoNdOBT/M46AmDmRaofcOp/wJT7zQE5V951Hhizjw5k=;
 b=qim7QeIGtwxWfL9ZSSiYYK4e/H4Q8wXpMb8ExoJqp2ywz6aCy1B8kSGQoKgwEDvReaEJHByfIIrTnXw8JeACNSRdQyqexdpBbIQLU1WSUgrba721Hm+QS7qNtZKaH6Tgfz5aEMChz6Xy3mboSiqBSKXY6yWYDlGLoV2Jxgzrd30=
Received: from BL0PR01CA0077.prod.exchangelabs.com (2603:10b6:208:25::41) by
 PH7PR12MB7353.namprd12.prod.outlook.com (2603:10b6:510:20c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:17:05 +0000
Received: from MN1PEPF00079401.namprd05.prod.outlook.com
 (2603:10b6:208:25:cafe::48) by BL0PR01CA0077.outlook.office365.com
 (2603:10b6:208:25::41) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:17:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF00079401.mail.protection.outlook.com (10.167.249.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:17:04 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:03 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:17:03 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 08/69] drm/amd/sriov: cache the VF IP discovery
 copy
Date: Mon, 7 Dec 2026 18:16:57 +0800
Message-ID: <e862fa37eda7d301ff017f20782a2b3fef2cbfdc.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF00079401:EE_|PH7PR12MB7353:EE_
X-MS-Office365-Filtering-Correlation-Id: 26138066-8bc7-44e3-bfdf-08df544b3db8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022113327099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026130827099003|261102123227099003|261021121427099003|261026135527099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 5WkZVT+UdPnkqs7x7FkUyIlIcmTW7sy45/w6ZzXE/UYLPObShETnVu13QBSDlUXM6BTig2cbl2oyt63wKdwFEk3QqspwdNE49DYSQ5n73R1x5yMSY6F2BI4wCEKvM2UCPTZ/UNtlfBOmmPVyS3333Qud5enATVtU1XuUzbCVUP2OHqOLAjid/XvMk1/6uXuHpt94ypKuRcO4/zYF3qQz+uNYLIaPrESXXlIKf57SBX2z8UtJZnnR/MolznOJ3I/JJA+m7o3mT+0Keup44gxd9Hl14PWNDS8eHVNGjaeMEh7nB2Ts1t8xrb1FMnOuHTbcm5oKKKhnsD7SU/QZJbKlkmcRBlvzkWBURuheRBqZyFNLG8gVxlTpwRQuJN3C5ZacSA1li3MV0+ecdw6gyQdkCZZqCSaTY3GHKt9T/nV0AavuxGnPLCoJKkWzqlzky30/1+MK50tsOeAsqVaPwsBOffUkwlkEZS1a4zrXQO1gqxiHMl59sRK7cGtYaFo4/d2GbSc3Io3bue5ro/3kYDKR3E2cg6M78Y680RJvXkjNMxQxBB3O3JWbPJw5kOJ91H6zySsTwm7BL3npmzkMpSrUQylywTaDv2flFKNizhD8SAmpVf+ZN5Dq28zIbdOUWLX6hms/STq+1wdYGxt390jYtdMmWB8kA27kRxgKr8UJlT5cU11PepZKYC3He0cGP3oUWDQQ6MmkNzOR3kKhIAP8KA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022113327099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026130827099003)(261102123227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5/LGN6I11lfaKMWjhz3qpqI7HnqFWm+C0rQE/pSjFuyqMVO5oykFv6DEcpqttJZDS8yIeic8Pk16DAAL61MdeFEbMXaeBLD8Hm6d9cSuF3ApbzhL3H3WMB/H/pqYNxMpqMR/Sd75L0vsXwv9lA9Ntn2ofaaHVtKe5sVKugNSBIWVxDWcva9JvKE22OifJPzQPEEqib4HvYOp8m9jxLGKLuwUAS4OQ3pT7sHwoT+tyAqAoCp80UHti1LQYkrEH+Fi65dXjxoi05AMDM4hze9aTX9Jw3qK++KJ9goLN4kDvN/an2HNt9gfI4BMCzA+rBixNB/QqiAzNXO2Av/KKZy7z04SU13phH3XmVZJEtQnb2JTtyIlZ0pj1winAsKN6W8yXOoJiNQE76dapqam1YH0L7GGXgfEr/2wqAKTya6Z/dVNAHx7FsYEq6hniLyGaYQC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:17:04.4270 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26138066-8bc7-44e3-bfdf-08df544b3db8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF00079401.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7353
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

The trimmed discovery image is the same for every VF. Build it once
during early init and copy it out when a VF is prepared. NPS is still
patched per VF.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c             |   6 ++
 drivers/gpu/drm/amd/sriov/sriov.h             |   3 +
 .../gpu/drm/amd/sriov/sriov_ip_discovery.c    | 100 ++++++++++++++++--
 .../gpu/drm/amd/sriov/sriov_ip_discovery.h    |   2 +
 4 files changed, 105 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 320521cdd5f8..f5da485cb58d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -167,6 +167,10 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		goto err_fini;
 
+	r = sriov_ip_discovery_cache_vf_copy(adev);
+	if (r)
+		goto err_fini;
+
 	r = sriov_set_init_funcs(adev);
 	if (r)
 		goto err_fini;
@@ -174,6 +178,7 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	return 0;
 
 err_fini:
+	sriov_ip_discovery_cache_fini(adev);
 	kfree(sriov);
 	adev->sriov = NULL;
 	return r;
@@ -186,6 +191,7 @@ static int sriov_fini(struct amdgpu_device *adev)
 	if (!sriov)
 		return 0;
 
+	sriov_ip_discovery_cache_fini(adev);
 	kfree(sriov);
 	adev->sriov = NULL;
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 05ed3e9d5209..02dd536af76b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -137,6 +137,9 @@ struct amdgpu_sriov {
 	const struct sriov_gmc_funcs *gmc_funcs;
 	const struct sriov_psp_funcs *psp_funcs;
 	const struct sriov_ip_discovery_funcs *ip_discovery_funcs;
+	u8 *vf_ip_discovery;
+	size_t vf_ip_discovery_size;
+	size_t vf_ip_discovery_image;
 	u64 flags;
 	struct sriov_gpuiov gpuiov;
 	struct sriov_mailbox mailbox;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
index 5ea0bb831635..2cd9e90f13f7 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
@@ -506,12 +506,61 @@ sriov_ip_discovery_patch_nps(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int sriov_ip_discovery_build_vf_copy(struct amdgpu_device *adev,
+					    u8 *buf, size_t buf_size, size_t *image_size);
+
 static int
 sriov_ip_discovery_prepare_host_vf(struct amdgpu_device *adev,
 				   unsigned int vf_idx,
 				   u64 vf_fb_offset, u64 vf_fb_size,
 				   u8 *buf, size_t buf_size,
 				   size_t *image_size)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+	struct sriov_ip_discovery_copy vf_copy = { 0 };
+	int r;
+
+	if (!sriov || !buf || !image_size)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs)
+		return -ERANGE;
+
+	r = sriov_ip_discovery_cache_vf_copy(adev);
+	if (r)
+		return r;
+	if (sriov->vf_ip_discovery_size > buf_size)
+		return -ERANGE;
+
+	memset(buf, 0, buf_size);
+	memcpy(buf, sriov->vf_ip_discovery, sriov->vf_ip_discovery_size);
+
+	vf_copy.data = buf;
+	vf_copy.size = buf_size;
+	r = sriov_ip_discovery_map(&vf_copy);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_patch_nps(adev, &vf_copy,
+					 vf_fb_offset, vf_fb_size);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_update_table_checksums(&vf_copy);
+	if (r)
+		return r;
+
+	r = sriov_ip_discovery_update_binary_checksum(&vf_copy);
+	if (r)
+		return r;
+
+	*image_size = sriov->vf_ip_discovery_image;
+
+	return 0;
+}
+
+static int
+sriov_ip_discovery_build_vf_copy(struct amdgpu_device *adev, u8 *buf,
+				 size_t buf_size, size_t *image_size)
 {
 	struct sriov_ip_discovery_copy pf_copy = { 0 };
 	struct sriov_ip_discovery_copy vf_copy = { 0 };
@@ -530,7 +579,7 @@ sriov_ip_discovery_prepare_host_vf(struct amdgpu_device *adev,
 
 	if (!adev->discovery.bin || !adev->discovery.size || !buf || !image_size)
 		return -EINVAL;
-	if (vf_idx >= adev->num_vfs || adev->discovery.size > buf_size)
+	if (adev->discovery.size > buf_size)
 		return -ERANGE;
 
 	pf_copy.data = adev->discovery.bin;
@@ -586,11 +635,6 @@ sriov_ip_discovery_prepare_host_vf(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
-	r = sriov_ip_discovery_patch_nps(adev, &vf_copy,
-					 vf_fb_offset, vf_fb_size);
-	if (r)
-		return r;
-
 	r = sriov_ip_discovery_update_table_checksums(&vf_copy);
 	if (r)
 		return r;
@@ -604,6 +648,50 @@ sriov_ip_discovery_prepare_host_vf(struct amdgpu_device *adev,
 	return 0;
 }
 
+int sriov_ip_discovery_cache_vf_copy(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+	size_t image_size = 0;
+	u8 *buf;
+	int r;
+
+	if (!sriov)
+		return -EINVAL;
+	if (sriov->vf_ip_discovery)
+		return 0;
+	if (!adev->discovery.bin || !adev->discovery.size)
+		return -ENOENT;
+
+	buf = kzalloc(adev->discovery.size, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	r = sriov_ip_discovery_build_vf_copy(adev, buf, adev->discovery.size,
+					     &image_size);
+	if (r) {
+		kfree(buf);
+		return r;
+	}
+
+	sriov->vf_ip_discovery = buf;
+	sriov->vf_ip_discovery_size = adev->discovery.size;
+	sriov->vf_ip_discovery_image = image_size;
+	return 0;
+}
+
+void sriov_ip_discovery_cache_fini(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (!sriov)
+		return;
+
+	kfree(sriov->vf_ip_discovery);
+	sriov->vf_ip_discovery = NULL;
+	sriov->vf_ip_discovery_size = 0;
+	sriov->vf_ip_discovery_image = 0;
+}
+
 const struct sriov_ip_discovery_funcs
 sriov_ip_discovery_funcs = {
 	.prepare_vf = sriov_ip_discovery_prepare_host_vf,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h
index f31e745ce4a4..afccc29c44f8 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h
@@ -43,5 +43,7 @@ int sriov_ip_discovery_prepare_vf(struct amdgpu_device *adev,
 				  u64 vf_fb_offset, u64 vf_fb_size,
 				  u8 *buf, size_t buf_size,
 				  size_t *image_size);
+int sriov_ip_discovery_cache_vf_copy(struct amdgpu_device *adev);
+void sriov_ip_discovery_cache_fini(struct amdgpu_device *adev);
 
 #endif
-- 
2.34.1

