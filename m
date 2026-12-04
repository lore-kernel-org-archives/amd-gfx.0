Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAC5606A686
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=23HLeTfY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E5B1112EC1;
	Fri,  4 Dec 2026 10:57:08 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012028.outbound.protection.outlook.com [52.101.43.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A40E112EC3
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:57:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mp78icu5Mbs3+slqHwIy/dtgI5bJq9/erRlEaizEQyrUtpJKnNvDjfmIibwMQs/5siE4DsUya2RJ/1GvS/0D1tGerbXifD9O2vjhkIc5lKm6IYJEG7w33//O4LF646lB3/GcEYJ8UJAG0SCgBHG/ePWxoLzwSieuCC6zFTLOKtAPosRYV5HfRMZxRl9Y1Vo2W4M863pGhXwjqqqLeYHOL75MY3URjn+k9vGykgrEHav8AprP17hbp9Jr7JC1jPs5POGzldF9jbWVqZmwEptAFkSlmoPer0jBtViCnhqZ3xcg/GkTIcbXVpECJrsILJgTQR6uQAgkyf27qb3BxhH8AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kxBNVe2tX6s+ij5SAWposkHfDoIVoo/4OlqxwpsZAfM=;
 b=GG4VYtEBNhb5HecQ5oGLIKtUt1i/tTImukH4HINBB5mPum+gx0PZf2xsQa/UPwgsQQcnDEe2Wtd5ZOogX8Xti00w9fOvc6aUYEDmUOEbcxbbKrdWF6tkV0vmpvXD3Rbe5sKyvyJxf++MZcKZo5q+C85ybSOXyGduxzbDzFKN6/RQ9VT/L5E0JgL47ia1rN5FzHD96CLqhvoOwMQQetVRJk8l1SxHfyCTRVLCx5Dyy5WbkiIyO1tRO0lhRdccJzjfN3ZCReHn/AyD9m5WTh+d9ZSFA1OuntkYWC6fjvDbquc4wSBPlAkleSXTawQKPh8LGw+MNlWt9w51jxEek4HkMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kxBNVe2tX6s+ij5SAWposkHfDoIVoo/4OlqxwpsZAfM=;
 b=23HLeTfYG5gK2kQGWTBbXQ6mjJsAia9I6U5a09lVp9i5yD2MD1Q4qlGZ9xmpkfOGiiZcBM7UFoiWGqyqa8HqT3kH0N4ntSZDdGVZozTIq11ERaQ0QZB/g++Wp3JnmaBPrf5bjnSNNUdxAqxKqwuB8te8LmQjjzCjNtr5yQR6u28=
Received: from PH7P220CA0138.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::31)
 by SJ0PR12MB8138.namprd12.prod.outlook.com (2603:10b6:a03:4e0::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:56:57 +0000
Received: from PH4PEPF0000B60A.namprd21.prod.outlook.com
 (2603:10b6:510:327:cafe::85) by PH7P220CA0138.outlook.office365.com
 (2603:10b6:510:327::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:56:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60A.mail.protection.outlook.com (10.167.243.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:56:56 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:55 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:56:54 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 29/34] drm/amd/sriov: export VF boot data to guest FB
Date: Fri, 4 Dec 2026 18:56:53 +0800
Message-ID: <85a9026aace8a9f6d010fc7bd51b1164183c82a8.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60A:EE_|SJ0PR12MB8138:EE_
X-MS-Office365-Filtering-Correlation-Id: 35e4cf9c-d00e-43fa-522d-08df51f55079
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|261102123227099003|261022075727099003|56012099006|261022115727099003|261022105027099003|10067099003|261021130227099003|261022113327099003|261028144727099003|261026135527099003|261021123027099003|261021121427099003|261021135927099003|261026121527099003|261026130827099003|261026140227099003|261021133027099003|261009223027099003|22082099003|11063799006|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: CDdq6mdjYkuM6VEF9iSVqQNxlUh6MU43RV6kbfgSuAVAuuljadvdb3p9iGPqVNc2HfzeYYHV+pLCdk0JcbpNMewhyjJ5XUreRjaOQqXK2YnVRcXMFttgQNt/X+PQZmjxHxOyEvu86W2YdN+e0oLi+/d1boUf0pXCNOmGo/ug3MYee5qeektGxcK5S5SxPjvWv9q3B1UEAOLkc4NIyNoOqikrn1yqTk1LjPypNJvYcJ0q3RO2s1rYNnfgXKyPMKSwPjy+i7L96+HmtJLqw1DN6L5tKYH0rEatiIFOaFzO43P+57/Ddx7aXDNhuQtqWd3hBI/wjTKBX+a5c5UwRtE4GwwBBTxDSQM22rfBG3xh1HYfGTc319WooYTuUQCUjCwd5AuUBdDSFuA5vtgDoU3CR93R37EFBGFZifJYWojpGacWcPwMQ6zVAyZm/w5ocPfFvJQQKxg73GESkUdTBSaiPF5i2tLj664/U4bisPQCD8lzkYabBQOP4DkqbyqF82qgJ5r4AoX0ofDqRDKjd2wqNRxRyJHrsISRTfj1hkMa8oXgGbvnFPTR9ifS23yu6qrSbsq63DJ1rJ0KqvNuI3RePoRB8YYF7nKkBJ+0ZPf9rPOXEPptKTQH0/XuajJaywgcB2oYGUkptIQ/4RpHLJtVEkzCGoiWY7wali5l0kYZEEkwdA6jtiak/DAtAkuuWe6WQL+K0kHPlFkreYSalAL4Vg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(261102123227099003)(261022075727099003)(56012099006)(261022115727099003)(261022105027099003)(10067099003)(261021130227099003)(261022113327099003)(261028144727099003)(261026135527099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026130827099003)(261026140227099003)(261021133027099003)(261009223027099003)(22082099003)(11063799006)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6YXqSQJYpxbgDrTu6YDJ4tliUvG02Omv+dC60MzIpRaFMjyJ9fIQ7Foey9u2vUM2dsDq8xh+ZYCgkzDh/lSN8V15CkhhVYv35xmoI7S+rmkngTzMdrNySweb22SfKt/d1iTPMCcCSEiMa3PoJ4AhQ6kPgUVhCPGeGKqpxrxbrAKX2Gxnc7ddUAly2DbLCOUEfn58fQhyy22Odc/Weyn0ThAPYPQz8a3uOPjoVnXJ492s3/VS74Qp0SPQzfqlU4ns3zjBE0Ru1lrHKUu6/x3mKrPJ9FgsxBlZTnR7sXgKxwret5DLTh173F9PSn/9lxmDlIe2A9nEHvLd6wxU+EFpOXVXFsNWkJVE71w80wnSvsmo0hvvd3nTTpIOfC0EyDhIF4B2YTT92MUwXGVpNwTa0dNP1PhPh/GUpaxgDltYEV3FW1mv3EFZnHn3le3KT6TK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:56.7753 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35e4cf9c-d00e-43fa-522d-08df51f55079
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8138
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Copy PF2VF mailboxes, IP discovery tables and guest VBIOS images into
VF framebuffer backing during init.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |   1 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 500 +++++++++++++++++-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h       |   7 +
 3 files changed, 506 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 99acbd55d7bf..382bf8556ca1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -4086,6 +4086,7 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 		adev->lsdma.funcs = &lsdma_v7_1_funcs;
 		break;
 	case IP_VERSION(8, 0, 0):
+	case IP_VERSION(8, 0, 1):
 		adev->lsdma.funcs = &lsdma_v8_0_funcs;
 		break;
 	default:
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index a3083b383f7b..a49683fe5725 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -30,6 +30,7 @@
 
 #include "atomfirmware.h"
 #include "amdgpu.h"
+#include "amdgpu_lsdma.h"
 #include "sriov_iovm.h"
 #include "sriov.h"
 #include "atom.h"
@@ -38,9 +39,15 @@
 	(AMD_SRIOV_MSG_DATAEXCHANGE_SIZE_KB_V1 << 10)
 #define SRIOV_VFMGR_IP_DISCOVERY_SIZE		SZ_64K
 #define SRIOV_VFMGR_CLEAR_CHUNK_SIZE		SZ_64K
+#define SRIOV_VFMGR_CLEAR_LOOP_CHUNK		SZ_256M
 #define SRIOV_VFMGR_VBIOS_CHECKSUM_OFFSET	0x21
 #define SRIOV_VFMGR_VRAM_USAGE_TABLE_INDEX	11
 
+static int sriov_vfmgr_copy_to_vf_fb_abs(struct amdgpu_device *adev,
+					 unsigned int vf_idx,
+					 u64 offset, const void *buf,
+					 size_t size);
+
 enum sriov_vf_fb_clear_type {
 	SRIOV_VF_FB_INIT = 0,
 	SRIOV_VF_FB_CLEAR_FORCE,
@@ -403,6 +410,104 @@ static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_vfmgr_copy_to_vf_fb_abs(struct amdgpu_device *adev,
+					 unsigned int vf_idx,
+					 u64 offset, const void *buf,
+					 size_t size)
+{
+	struct sriov_vf_resource *res;
+	struct sriov_vf_state *vf;
+	const u8 *src = buf;
+	u64 write_offset;
+	u64 page_size;
+	size_t done = 0;
+
+	if (!buf || vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return -EINVAL;
+	if (offset > vf->fb_size || size > vf->fb_size - offset)
+		return -ERANGE;
+	if (res->res_mapped && res->vf_fb && offset <= res->mapped_fb_size &&
+	    size <= res->mapped_fb_size - offset) {
+		memcpy_toio((u8 __force *)res->vf_fb + offset, buf, size);
+		return 0;
+	}
+
+	if (sriov_ffbm_ready(adev)) {
+		page_size = 1ULL << (adev->sriov->ffbm.default_fragment + 12);
+		while (done < size) {
+			u64 gpa = offset + done;
+			u64 spa = sriov_ffbm_gpa_to_spa(adev, vf_idx, gpa);
+			size_t chunk;
+
+			if (spa == U64_MAX)
+				return -EIO;
+			chunk = min_t(u64, page_size - (gpa & (page_size - 1)),
+				      size - done);
+			amdgpu_device_vram_access(adev, spa, (void *)(src + done),
+						  chunk, true);
+			done += chunk;
+		}
+		return 0;
+	}
+
+	write_offset = vf->fb_offset + offset;
+	amdgpu_device_vram_access(adev, write_offset, (void *)buf, size, true);
+	return 0;
+}
+
+static int sriov_vfmgr_copy_from_vf_fb_abs(struct amdgpu_device *adev,
+					   unsigned int vf_idx,
+					   u64 offset, void *buf,
+					   size_t size)
+{
+	struct sriov_vf_resource *res;
+	struct sriov_vf_state *vf;
+	u8 *dst = buf;
+	u64 read_offset;
+	u64 page_size;
+	size_t done = 0;
+
+	if (!buf || vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return -EINVAL;
+	if (offset > vf->fb_size || size > vf->fb_size - offset)
+		return -ERANGE;
+	if (res->res_mapped && res->vf_fb && offset <= res->mapped_fb_size &&
+	    size <= res->mapped_fb_size - offset) {
+		memcpy_fromio(buf, (u8 __force *)res->vf_fb + offset, size);
+		return 0;
+	}
+
+	if (sriov_ffbm_ready(adev)) {
+		page_size = 1ULL << (adev->sriov->ffbm.default_fragment + 12);
+		while (done < size) {
+			u64 gpa = offset + done;
+			u64 spa = sriov_ffbm_gpa_to_spa(adev, vf_idx, gpa);
+			size_t chunk;
+
+			if (spa == U64_MAX)
+				return -EIO;
+			chunk = min_t(u64, page_size - (gpa & (page_size - 1)),
+				      size - done);
+			amdgpu_device_vram_access(adev, spa, dst + done, chunk,
+						  false);
+			done += chunk;
+		}
+		return 0;
+	}
+
+	read_offset = vf->fb_offset + offset;
+	amdgpu_device_vram_access(adev, read_offset, buf, size, false);
+	return 0;
+}
+
 static void sriov_vfmgr_update_vbios_checksum(u8 *image, size_t image_size)
 {
 	u8 checksum = 0;
@@ -482,6 +587,350 @@ static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int sriov_vfmgr_copy_vbios_to_vf(struct amdgpu_device *adev,
+					unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf;
+	u8 *image;
+	int r;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->vbios_size) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u vbios_size=0, layout not ready\n",
+			vf_idx);
+		return -ENOENT;
+	}
+
+	if (vf->vbios_size < ((u64)sriov_vfmgr_vbios_slot_kb(adev) << 10)) {
+		r = sriov_vfmgr_init_message_layout(adev, vf_idx);
+		if (r)
+			return r;
+	}
+
+	image = kzalloc(vf->vbios_size, GFP_KERNEL);
+	if (!image)
+		return -ENOMEM;
+
+	r = sriov_vfmgr_prepare_guest_vbios(adev, image,
+					    vf->vbios_size);
+	if (r) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u prepare guest vbios failed r=%d (vbios_size=%llu)\n",
+			vf_idx, r, vf->vbios_size);
+		goto out;
+	}
+
+	r = sriov_vfmgr_copy_to_vf_fb_abs(adev, vf_idx,
+					  vf->vbios_offset, image,
+					  adev->bios_size);
+	if (r)
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u copy guest vbios to FB failed r=%d (off=%llu size=%u fb_size=%llu)\n",
+			vf_idx, r, vf->vbios_offset, adev->bios_size,
+			vf->fb_size);
+
+out:
+	kfree(image);
+
+	return r;
+}
+
+static int sriov_vfmgr_copy_ip_data_to_vf(struct amdgpu_device *adev,
+					  unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf = &adev->sriov->vfs[vf_idx];
+	size_t image_size __maybe_unused;
+	u8 *image;
+	int r;
+
+	if (!vf->ip_discovery_size) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u ip_discovery_size=0, layout not ready\n",
+			vf_idx);
+		return -ENOENT;
+	}
+	image = kzalloc(vf->ip_discovery_size, GFP_KERNEL);
+	if (!image)
+		return -ENOMEM;
+	r = sriov_ip_discovery_prepare_vf(adev, vf_idx, vf->fb_offset,
+					  vf->fb_size, image,
+					  vf->ip_discovery_size,
+					  &image_size);
+	if (r) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u ip_discovery prepare failed r=%d (fb_off=%llu fb_size=%llu buf=%llu)\n",
+			vf_idx, r, vf->fb_offset, vf->fb_size,
+			vf->ip_discovery_size);
+		goto out_ip;
+	}
+
+	r = sriov_vfmgr_copy_to_vf_fb_abs(adev, vf_idx,
+					  vf->ip_discovery_offset,
+					  image,
+					  vf->ip_discovery_size);
+	if (r)
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u copy ip_discovery to FB failed r=%d (off=%llu size=%llu)\n",
+			vf_idx, r, vf->ip_discovery_offset,
+			vf->ip_discovery_size);
+
+out_ip:
+	kfree(image);
+	return r;
+}
+
+static int sriov_vfmgr_clear_vf_fb_cpu(struct amdgpu_device *adev,
+				       unsigned int vf_idx, u64 clear_size)
+{
+	struct sriov_vf_state *vf;
+	u8 *clear_buf;
+	u64 offset;
+	int r = 0;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	clear_buf = kzalloc(SRIOV_VFMGR_CLEAR_CHUNK_SIZE, GFP_KERNEL);
+	if (!clear_buf)
+		return -ENOMEM;
+
+	for (offset = 0; offset < clear_size; ) {
+		u64 remain = clear_size - offset;
+		u64 loop_chunk = min_t(u64, remain, SRIOV_VFMGR_CLEAR_LOOP_CHUNK);
+		u64 written = 0;
+
+		while (written < loop_chunk) {
+			size_t write_chunk = min_t(size_t, loop_chunk - written,
+						   SRIOV_VFMGR_CLEAR_CHUNK_SIZE);
+
+			if (sriov_ffbm_ready(adev)) {
+				u64 gpa = offset + written;
+				u64 spa = sriov_ffbm_gpa_to_spa(adev, vf_idx, gpa);
+				u64 page_size = 1ULL <<
+					(adev->sriov->ffbm.default_fragment + 12);
+				size_t done = 0;
+
+				if (spa == U64_MAX) {
+					r = -EIO;
+					goto out_cpu;
+				}
+				while (done < write_chunk) {
+					size_t chunk = min_t(u64,
+							     page_size - ((gpa + done) &
+									  (page_size - 1)),
+							     write_chunk - done);
+
+					amdgpu_device_vram_access(adev, spa + done,
+								  clear_buf, chunk,
+								  true);
+					done += chunk;
+				}
+			} else {
+				amdgpu_device_vram_access(adev,
+							  vf->fb_offset + offset + written,
+							  clear_buf, write_chunk, true);
+			}
+			written += write_chunk;
+		}
+		offset += loop_chunk;
+		cond_resched();
+	}
+
+out_cpu:
+	kfree(clear_buf);
+	return r;
+}
+
+static int sriov_vfmgr_lsdma_fill(struct amdgpu_device *adev,
+				  unsigned int vf_idx, u64 fb_offset,
+				  u64 size)
+{
+	u64 dst;
+
+	if (!size)
+		return 0;
+	if (!adev->lsdma.funcs || !adev->lsdma.funcs->fill_mem)
+		return -EOPNOTSUPP;
+
+	dst = adev->gmc.fb_start + fb_offset;
+	if (amdgpu_lsdma_fill_mem(adev, dst, 0, size))
+		return -EIO;
+
+	dev_info(adev->dev,
+		 "SR-IOV vfmgr: VF%u FB clear via LSDMA dst=0x%llx size=0x%llx off=0x%llx ffbm=%d\n",
+		 vf_idx, dst, size, fb_offset, sriov_ffbm_ready(adev));
+
+	return 0;
+}
+
+static int sriov_vfmgr_clear_vf_fb_lsdma(struct amdgpu_device *adev,
+					 unsigned int vf_idx, u64 clear_size)
+{
+	struct sriov_vf_state *vf = &adev->sriov->vfs[vf_idx];
+	struct sriov_vf_ffbm_map_list *list;
+	unsigned int i;
+	int r;
+
+	if (sriov_ffbm_ready(adev)) {
+		list = kzalloc_obj(*list);
+		if (!list)
+			return -ENOMEM;
+
+		r = sriov_ffbm_get_vf_fb_mapping_list(adev, vf_idx, list);
+		if (r) {
+			dev_warn(adev->dev,
+				 "SR-IOV vfmgr: VF%u FFBM mapping query failed r=%d, skip clear\n",
+				 vf_idx, r);
+			kfree(list);
+			return 0;
+		}
+
+		for (i = 0; i < list->count; i++) {
+			r = sriov_vfmgr_lsdma_fill(adev, vf_idx,
+						   list->entry[i].spa,
+						   list->entry[i].size);
+			if (r) {
+				kfree(list);
+				return r;
+			}
+		}
+		kfree(list);
+		return 0;
+	}
+
+	return sriov_vfmgr_lsdma_fill(adev, vf_idx, vf->fb_offset, clear_size);
+}
+
+static int sriov_vfmgr_clear_vf_fb(struct amdgpu_device *adev,
+				   unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf;
+	u64 clear_size;
+	int r;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return -EINVAL;
+
+	if (vf->ip_discovery_offset &&
+	    vf->ip_discovery_offset < vf->fb_size)
+		clear_size = vf->ip_discovery_offset;
+	else
+		clear_size = vf->fb_size;
+
+	r = sriov_vfmgr_clear_vf_fb_lsdma(adev, vf_idx, clear_size);
+	if (!r)
+		return 0;
+
+	if (r != -EOPNOTSUPP)
+		dev_warn(adev->dev,
+			 "SR-IOV vfmgr: VF%u LSDMA clear failed r=%d, falling back to CPU size=0x%llx\n",
+			 vf_idx, r, clear_size);
+	else
+		dev_warn(adev->dev,
+			 "SR-IOV vfmgr: VF%u LSDMA unavailable (ip_ver=0x%x), falling back to CPU size=0x%llx ffbm=%d\n",
+			 vf_idx, amdgpu_ip_version(adev, LSDMA_HWIP, 0),
+			 clear_size, sriov_ffbm_ready(adev));
+
+	r = sriov_vfmgr_clear_vf_fb_cpu(adev, vf_idx, clear_size);
+	if (!r)
+		dev_info(adev->dev,
+			 "SR-IOV vfmgr: VF%u FB clear via CPU size=0x%llx ffbm=%d fb_off=0x%llx\n",
+			 vf_idx, clear_size, sriov_ffbm_ready(adev),
+			 vf->fb_offset);
+
+	return r;
+}
+
+int sriov_vfmgr_program_guest_mc(struct amdgpu_device *adev,
+				 unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf;
+	int r;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return -EINVAL;
+
+	if (!adev->sriov->psp_funcs ||
+	    !adev->sriov->psp_funcs->program_guest_mc_settings)
+		return -EOPNOTSUPP;
+
+	r = adev->sriov->psp_funcs->program_guest_mc_settings(adev, vf_idx,
+							      vf->fb_size);
+	if (r)
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u program_guest_mc failed r=%d\n",
+			vf_idx, r);
+
+	return r;
+}
+
+int sriov_vfmgr_prepare_guest_fb(struct amdgpu_device *adev,
+				 unsigned int vf_idx)
+{
+	int r;
+
+	r = sriov_vfmgr_clear_vf_fb(adev, vf_idx);
+	if (r)
+		return r;
+
+	return 0;
+}
+
+static int sriov_vfmgr_init_vf_fb(struct amdgpu_device *adev,
+				  unsigned int vf_idx, u8 pattern,
+				  enum sriov_vf_fb_clear_type flag)
+{
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+
+	if (!adev->sriov->vfs[vf_idx].valid)
+		return -EINVAL;
+
+	if (flag == SRIOV_VF_FB_INIT) {
+		int r;
+
+		r = sriov_vfmgr_program_guest_mc(adev, vf_idx);
+		if (r)
+			return r;
+
+		r = sriov_vfmgr_clear_vf_fb(adev, vf_idx);
+		if (r)
+			return r;
+
+		return 0;
+	}
+
+	return sriov_vfmgr_prepare_guest_fb(adev, vf_idx);
+}
+
+int sriov_vfmgr_update_init_data(struct amdgpu_device *adev,
+				 unsigned int vf_idx)
+{
+	int r;
+
+	r = sriov_vfmgr_copy_ip_data_to_vf(adev, vf_idx);
+	if (r) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u update_init_data stopped at ip_discovery r=%d\n",
+			vf_idx, r);
+		return r;
+	}
+
+	r = sriov_vfmgr_copy_vbios_to_vf(adev, vf_idx);
+	if (r)
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: VF%u update_init_data stopped at guest vbios r=%d\n",
+			vf_idx, r);
+
+	return r;
+}
+
 static int sriov_vfmgr_program_fb_layout(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
@@ -525,6 +974,13 @@ static int sriov_vfmgr_program_fb_layout(struct amdgpu_device *adev)
 
 		adev->sriov->vfs[i].ffbm_gpa_base = ffbm_gpa_base;
 		adev->sriov->vfs[i].ffbm_spa_base = ffbm_spa_base;
+
+		r = sriov_vfmgr_init_vf_fb(adev, i, 0x00, SRIOV_VF_FB_INIT);
+		if (r) {
+			if (sriov_ffbm_ready(adev))
+				sriov_ffbm_unmap_vf(adev, i);
+			goto err_unmap_vfs;
+		}
 	}
 
 	return 0;
@@ -542,7 +998,41 @@ int sriov_vfmgr_retrieve_vf2pf_message(struct amdgpu_device *adev,
 				       unsigned int vf_idx,
 				       struct amd_sriov_msg_vf2pf_info *output)
 {
-	return -EOPNOTSUPP;
+	struct sriov_vf_resource *res;
+	struct sriov_vf_state *vf;
+	struct amd_sriov_msg_vf2pf_info *vf2pf;
+	u32 checksum;
+	u32 version;
+	u32 size;
+	int r;
+
+	if (!output || vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return -EINVAL;
+	vf2pf = &res->vf2pf_msg;
+	memset(vf2pf, 0, sizeof(*vf2pf));
+
+	r = sriov_vfmgr_copy_from_vf_fb_abs(adev, vf_idx,
+					    vf->vf2pf_offset, vf2pf,
+					    sizeof(*vf2pf));
+	if (r)
+		return r;
+	version = vf2pf->header.version;
+	size = vf2pf->header.size;
+	if (version != AMD_SRIOV_MSG_FW_VRAM_VF2PF_VER)
+		return -EINVAL;
+	if (size < sizeof(vf2pf->header) || size > sizeof(*vf2pf))
+		return -EINVAL;
+	checksum = vf2pf->checksum;
+	if (amd_sriov_msg_checksum(vf2pf, size, 0, checksum) != checksum)
+		return -EINVAL;
+	memcpy(output, vf2pf, sizeof(*output));
+	vf->vf2pf_valid = true;
+
+	return 0;
 }
 
 int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
@@ -666,7 +1156,13 @@ int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
 		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID];
 	pf2vf->checksum = amd_sriov_msg_checksum(pf2vf, sizeof(*pf2vf), 0, 0);
 
-	return 0;
+	r = sriov_vfmgr_copy_to_vf_fb_abs(adev, vf_idx,
+					  vf->pf2vf_offset, pf2vf,
+					  sizeof(*pf2vf));
+	if (!r)
+		vf->vram_lost = false;
+
+	return r;
 }
 
 static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
index c18820cd7a76..08ec2e461299 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
@@ -65,6 +65,7 @@ struct sriov_vf_state {
 	u32 access_mask;
 	bool valid;
 	bool vf2pf_valid;
+	bool vram_lost;
 };
 
 struct sriov_vf_resource {
@@ -117,6 +118,12 @@ int sriov_vfmgr_retrieve_vf2pf_message(struct amdgpu_device *adev,
 				       struct amd_sriov_msg_vf2pf_info *output);
 int sriov_vfmgr_init_crit_region_caps(struct amdgpu_device *adev,
 				      unsigned int vf_idx);
+int sriov_vfmgr_update_init_data(struct amdgpu_device *adev,
+				 unsigned int vf_idx);
+int sriov_vfmgr_program_guest_mc(struct amdgpu_device *adev,
+				 unsigned int vf_idx);
+int sriov_vfmgr_prepare_guest_fb(struct amdgpu_device *adev,
+				 unsigned int vf_idx);
 int sriov_vfmgr_init_crit_region(struct amdgpu_device *adev,
 				 unsigned int vf_idx);
 
-- 
2.34.1

