Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5009606A333
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N/rg20H8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C7E410F4B8;
	Mon,  7 Dec 2026 16:49:05 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013044.outbound.protection.outlook.com
 [40.93.201.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A60CE10F4BC
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:48:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywc/Gr9Nq1qNYlbJXj1MXreFCBBv+tn+ilSwxNlVVgIrHLLfe2replrok3PPF1ot91IbuPWsSFBdE0aLHqt16jBpBWSRnnYn4o0dnlvzn1D4nvrhXos89FCGv8RjZaKXogzGBk72e0SGOxRXQD2q41O+R2Ezjo3Zgtw47iTrMivk1QiIGgYAdxkoATem1CXrny0NetIx4u4XCmJmfJUDm5L4L4XV+j8188/XzozYoo5I+RGJ/vtFyKg0p4zezeUGmm/Z6XrTNJ8ewRVWksypffToDIzZVK0wWPFJxyNTlHtGdXZSoJb/vQPQD6fvxrRJ0Q1M4+juoJYnIzZS3wYquw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BD6QqR60+tT1xsG0wu+ipIf5Ih1Mmr6S4PifM8NU+zM=;
 b=d9YfwB/tX3iE654obOZJ+ea2smMcX8aqE2oxz+W09D6wGI8uDEyRImUcDxvYpLMCQPYxmhTOVlinIRzbWjf8HLUW5JGRY831mcvgZT+2UhXBIbMirnhwIZHW3CUMjWcW1OjjrJu8eEAAtVQVcHFuCJVmiX0UFVlCvZ23vhmwlS0H9KwzxSLV9zIqrHVkT0y9omqCFeXHETBRAOQRGoFOFV17ANpw8NF/aaCPd9Z2zZhgP4ZzxT7ZiDauvvXTOeDnO1wD81gFqpdBbhqOn2Ta9ZixvrI/EyL/T0+iLlpRF4aRIxqDRnboB/LKlv3ukX8jeC+MxXnkq2/74juw/kCvfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BD6QqR60+tT1xsG0wu+ipIf5Ih1Mmr6S4PifM8NU+zM=;
 b=N/rg20H89ioYoP5QUaNNVaueVSXbGZX22rLphb3z6wze5WS6BVVHwt1rkIps12PdRo4Usr5YBEVESLbCNlY7Tbw0eJyIpw0LAkC6qwEg+lkZXrn5UB78+++WfHS7f8ab7+WpdOz2IDRoFKBCBbMR8YOJsF7P/TXFnqlyG9MHTNA=
Received: from SJ0PR03CA0089.namprd03.prod.outlook.com (2603:10b6:a03:331::34)
 by BY5PR12MB4305.namprd12.prod.outlook.com (2603:10b6:a03:213::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:46:31 +0000
Received: from MW1PEPF00018893.namprd03.prod.outlook.com
 (2603:10b6:a03:331:cafe::a4) by SJ0PR03CA0089.outlook.office365.com
 (2603:10b6:a03:331::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:46:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW1PEPF00018893.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 16:46:30 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:46:27 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <siwei.he@amd.com>
Subject: [PATCH] drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC CU
 masks
Date: Mon, 7 Dec 2026 11:46:16 -0500
Message-ID: <20261207164616.342131-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018893:EE_|BY5PR12MB4305:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f5e85c6-9879-47c9-434d-08df5481a527
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|56012099006|261028144727099003|261026135527099003|261102123227099003|261026140227099003|261021133027099003|261021123027099003|261021130227099003|261026121527099003|261021135927099003|261021121427099003|261026130827099003|261022075727099003|261022113327099003|261022105027099003|261022115727099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: YaGDzeWNKh/VIB9WR/L7wxcKSOYH3axOJaiyHuLfQn12NNxkQXtxeuo3B+BRhshBTSWS91ZBpCsOwhg5HX8zpB9jKgVLR3YDwt+43AtDxWzW1XQPVud2kIfHcNYZ62SXbYkVjxeo00jM5mKC3AB/xxJZ9+XQ6wgwRBP19djm98wvbsSXwwaohoboqbW5EZCQ7JYJSuSxrdPXOPK0GNsY3sy7kTLebAKNM0+lkQDCLYpp6VJUjUcb3pEOLoOI0viSHt/FIlfZFIg+njz7TE+m86RdjSBOkrEH8nO2a2NUF/QkxHr0dEoTswThTnK3bW1oGgbfKl6V4hNyPOaGoNEDJVszwrhUEwafZHPf8IxfiaRm9xYbPKAKU1fxvsYQPSHp7ma5eebSdWcjqfdwGfdGS1T9RQlrlh5JUw4RNKdwaJDQSJjQXFjjeH9xMPuCjn46dNkDPU0uslroK12NQ15JvncHQDy4RhrjEQtZad4PiUEW0XAHYIgZXtWLAVq5/+qZdh8T2PodSnwNyIagCtImpcAAQ3mNwL2twCkEY4TYixPDgdpl1mPnbHnVboTaTdTHbcFoBEvJJgmVK7X8vJyC+uQEPFXPD1N9wOsGhl4rPPzmPRxx9NUpx66F/YxphNaOeLJ4T54iM7bY2aBCODDjXP+LRIpVAXo8s0CoO+hnfnGj281dld659G5UvyWx0uiOrkQplqGXVn+v/+jFzMJJaQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261102123227099003)(261026140227099003)(261021133027099003)(261021123027099003)(261021130227099003)(261026121527099003)(261021135927099003)(261021121427099003)(261026130827099003)(261022075727099003)(261022113327099003)(261022105027099003)(261022115727099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kgqLGtualYRPLJ1l8MajPA3ZgZYnmalqRhQ4+2n17tJrjlqji+bYw4xvqr8dec4entsQRbkNpOdJCscWbs9xucLRo1OmfhkOtBZsvMCt7mBDqhZK2l8p1V0fCPwDnXhwpFgtK55BOsEh+gKSPHrLqEW9rAQHYrHtxTTOHvT4R69kbPYdK+Hui5drQpgfBeBJfsN4i8RrFlmY11N+WnS+WEr2W3FVjTuR3n5eajhGUGKGrGgxUrka1nEeT3lMv6V6LYZdS7V0KKxUB+wDsrSGsDNMi5pt2/32SgUweU4CJrB4P3h2mgtJPWsiTv6SjtExYIT4VXgYbmqN6h3txk8aGGVNGzKr1mLhb44Wm4Hp+4myNAa1U3E1hf5OYKAmv1b7s9f2NRbqW8hLyovsszL+8M7E87Tk2mFNHf6i/v0TiueHPj7EZQSJbld8UIhpE0kK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:46:30.6864 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f5e85c6-9879-47c9-434d-08df5481a527
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF00018893.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4305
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMDGPU_INFO_DEV_INFO cannot describe the active CU layout of a multi-XCC
part. Its cu_bitmap[4][4] holds 16 u32 and the handler memcpy()s GC
instance 0 alone, so a device with several XCCs reports one XCC's corner
of the topology The 4x4 shape also forces the IP backends to fold shader
engines 4..7 into shader array columns with ASIC-specific packing, which
userspace cannot invert without knowing the GC version. Being a fixed field
mid-struct in a frozen ABI, it cannot be widened in place.

Add AMDGPU_INFO_CU_BITMAP, returning struct drm_amdgpu_info_cu_bitmap:
a header carrying num_xcc, num_se, num_sa and xcc_mask, followed by a
flexible array of num_xcc * num_se * num_sa active CU masks in un-folded
[xcc][se][sa] order, indexed bitmap[(xcc * num_se + se) * num_sa + sa].

Userspace for this can be found at:
https://github.com/ROCm/rocm-systems/pull/14570

Signed-off-by: Siwei He <siwei.he@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 75 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 64 +++++++++++++++++++++
 include/uapi/drm/amdgpu_drm.h           | 32 +++++++++++
 4 files changed, 173 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 0ae6e990c310..cbff4a608a2d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2050,6 +2050,81 @@ static ssize_t amdgpu_gfx_get_gfx_reset_mask(struct device *dev,
 	return amdgpu_show_reset_mask(buf, adev->gfx.gfx_supported_reset);
 }
 
+/**
+ * amdgpu_gfx_get_cu_bitmap - un-fold the active CU bitmap for a set of XCCs
+ *
+ * @adev: amdgpu_device pointer
+ * @inst_mask: mask of logical GC (XCC) instances to report
+ * @out: destination, filled in [xcc][se][sa] row-major order
+ * @max_entries: capacity of @out, in u32 entries
+ *
+ * XCCs are written in ascending set-bit order of @inst_mask, densely packed,
+ * so entry (xcc * num_se + se) * num_sa + sa holds shader array @sa of
+ * shader engine @se on the @xcc'th set bit of @inst_mask.
+ *
+ * Returns the number of XCCs written, or a negative error code.
+ */
+int amdgpu_gfx_get_cu_bitmap(struct amdgpu_device *adev, u32 inst_mask,
+			     u32 *out, u32 max_entries)
+{
+	struct amdgpu_gfx_config *config = &adev->gfx.config;
+	u32 gc_version = amdgpu_ip_version(adev, GC_HWIP, 0);
+	u32 num_se, num_sa, sh_mul, se, sa, n = 0;
+	int xcc;
+
+	if (!inst_mask)
+		return -ENODEV;
+
+	/* cu_info.bitmap[] only has AMDGPU_MAX_GC_INSTANCES slots */
+	if (inst_mask & ~GENMASK(AMDGPU_MAX_GC_INSTANCES - 1, 0)) {
+		dev_warn_once(adev->dev,
+			      "CU bitmap: XCC mask %#x exceeds %u slots\n",
+			      inst_mask, AMDGPU_MAX_GC_INSTANCES);
+		return -EOPNOTSUPP;
+	}
+
+	num_se = config->max_shader_engines;
+	num_sa = config->max_sh_per_se;
+	if (!num_se || !num_sa)
+		return -ENODEV;
+
+	if (hweight32(inst_mask) * num_se * num_sa > max_entries)
+		return -EINVAL;
+
+	/* gfx11/gfx12_0 fold SE4-7 into shader array columns 2 and 3 */
+	sh_mul = (gc_version >= IP_VERSION(11, 0, 0) &&
+		  gc_version < IP_VERSION(13, 0, 0)) ? 2 : 1;
+
+	/*
+	 * cu_info.bitmap[] stores a [4][4] tile per XCC, and the IP backend
+	 * packed (se, sa) into it with the fold above. The row index se % 4 is
+	 * in range by construction; the column must both stay inside the tile
+	 * and not alias another shader engine's slot. Shader engines 4 apart
+	 * share a row and are separated by sh_mul columns, so num_sa > sh_mul
+	 * overlaps them. A topology failing either test lost data when the
+	 * backend wrote the tile, and un-folding cannot recover it -- fail
+	 * rather than report some other slot's mask as this shader array's.
+	 */
+	if ((num_se > 4 && num_sa > sh_mul) ||
+	    (num_sa - 1) + ((num_se - 1) / 4) * sh_mul > 3) {
+		dev_warn_once(adev->dev,
+			      "unsupported CU bitmap topology %u SE x %u SA\n",
+			      num_se, num_sa);
+		return -EOPNOTSUPP;
+	}
+
+	for_each_inst(xcc, inst_mask) {
+		for (se = 0; se < num_se; se++)
+			for (sa = 0; sa < num_sa; sa++)
+				out[(n * num_se + se) * num_sa + sa] =
+					adev->gfx.cu_info.bitmap[xcc]
+						[se % 4][sa + (se / 4) * sh_mul];
+		n++;
+	}
+
+	return n;
+}
+
 static ssize_t amdgpu_gfx_get_compute_reset_mask(struct device *dev,
 						struct device_attribute *attr,
 						char *buf)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index 5939e1fb3b24..bd2617dd4c56 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -663,6 +663,8 @@ int amdgpu_gfx_poison_consumption_handler(struct amdgpu_device *adev,
 bool amdgpu_gfx_is_master_xcc(struct amdgpu_device *adev, int xcc_id);
 int amdgpu_gfx_sysfs_init(struct amdgpu_device *adev);
 void amdgpu_gfx_sysfs_fini(struct amdgpu_device *adev);
+int amdgpu_gfx_get_cu_bitmap(struct amdgpu_device *adev, u32 inst_mask,
+			     u32 *out, u32 max_entries);
 int amdgpu_gfx_reset_mes_compute(struct amdgpu_device *adev,
 				 struct amdgpu_ring *ring,
 				 struct amdgpu_fence *guilty_fence,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 14a72a406d37..484545488565 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1453,6 +1453,70 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 			return -EINVAL;
 		}
 	}
+	case AMDGPU_INFO_CU_BITMAP: {
+		struct drm_amdgpu_info_cu_bitmap *cu_bitmap;
+		u32 num_xcc, num_se, num_sa, nent;
+		size_t sz;
+
+		fpriv = (struct amdgpu_fpriv *)filp->driver_priv;
+
+		/* scope the reply to the partition this fd was opened against */
+		if (adev->xcp_mgr && adev->xcp_mgr->num_xcps > 0 &&
+		    fpriv->xcp_id != AMDGPU_XCP_NO_PARTITION) {
+			/*
+			 * A mode switch is not blocked on open file
+			 * descriptors, so an fd outlives the partition it was
+			 * opened against. Widening the reply to the whole
+			 * device would break the scoping this query promises,
+			 * so report the partition as gone instead.
+			 */
+			if (fpriv->xcp_id >= adev->xcp_mgr->num_xcps)
+				return -ENODEV;
+
+			xcp = &adev->xcp_mgr->xcp[fpriv->xcp_id];
+			ret = amdgpu_xcp_get_inst_details(xcp, AMDGPU_XCP_GFX,
+							  &inst_mask);
+			if (ret)
+				return ret;
+		} else {
+			/*
+			 * Unpartitioned, or an fd on the primary node: the
+			 * whole device. inst_mask is a logical mask.
+			 */
+			inst_mask = adev->gfx.xcc_mask ?
+				GENMASK(NUM_XCC(adev->gfx.xcc_mask) - 1, 0) : 1;
+		}
+
+		num_xcc = hweight32(inst_mask);
+		num_se = adev->gfx.config.max_shader_engines;
+		num_sa = adev->gfx.config.max_sh_per_se;
+		if (!num_xcc || !num_se || !num_sa)
+			return -ENODEV;
+
+		nent = num_xcc * num_se * num_sa;
+		sz = struct_size(cu_bitmap, bitmap, nent);
+
+		cu_bitmap = kzalloc(sz, GFP_KERNEL);
+		if (!cu_bitmap)
+			return -ENOMEM;
+
+		ret = amdgpu_gfx_get_cu_bitmap(adev, inst_mask,
+					       cu_bitmap->bitmap, nent);
+		if (ret < 0) {
+			kfree(cu_bitmap);
+			return ret;
+		}
+
+		cu_bitmap->num_xcc = ret;
+		cu_bitmap->num_se = num_se;
+		cu_bitmap->num_sa = num_sa;
+		cu_bitmap->xcc_mask = inst_mask;
+
+		ret = copy_to_user(out, cu_bitmap, min_t(size_t, size, sz)) ?
+			      -EFAULT : 0;
+		kfree(cu_bitmap);
+		return ret;
+	}
 	default:
 		DRM_DEBUG_KMS("Invalid request %d\n", info->query);
 		return -EINVAL;
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 29009f6aabde..b726dc511491 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -1289,6 +1289,8 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
 #define AMDGPU_INFO_GPUVM_FAULT			0x23
 /* query FW object size and alignment */
 #define AMDGPU_INFO_UQ_FW_AREAS			0x24
+/* query the full per-XCC active CU bitmap */
+#define AMDGPU_INFO_CU_BITMAP			0x25
 
 #define AMDGPU_INFO_MMR_SE_INDEX_SHIFT	0
 #define AMDGPU_INFO_MMR_SE_INDEX_MASK	0xff
@@ -1363,6 +1365,36 @@ struct drm_amdgpu_info {
 	};
 };
 
+/*
+ * Reply to AMDGPU_INFO_CU_BITMAP.
+ *
+ * Reports every XCC visible to the file descriptor in
+ * un-folded [xcc][se][sa] order.
+ *
+ * On a partitioned device the reply covers only the XCCs belonging to the
+ * partition the file descriptor was opened against.
+ *
+ * The reply is variable length and carries no fixed topology limits. Query it
+ * twice: first with return_size = sizeof(struct drm_amdgpu_info_cu_bitmap) to
+ * read the counts, then with return_size large enough for the trailing array.
+ */
+struct drm_amdgpu_info_cu_bitmap {
+	/** number of XCC slices described by bitmap[] */
+	__u32 num_xcc;
+	/** number of shader engines per XCC */
+	__u32 num_se;
+	/** number of shader arrays per shader engine */
+	__u32 num_sa;
+	/** mask of logical XCC instances this reply describes */
+	__u32 xcc_mask;
+	/**
+	 * active CU mask per shader array, num_xcc * num_se * num_sa entries
+	 * in [xcc][se][sa] row-major order. Index as
+	 * bitmap[(xcc * num_se + se) * num_sa + sa].
+	 */
+	__u32 bitmap[];
+};
+
 struct drm_amdgpu_info_gds {
 	/** GDS GFX partition size */
 	__u32 gds_gfx_partition_size;
-- 
2.43.0

