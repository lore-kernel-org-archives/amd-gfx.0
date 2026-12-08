Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38806606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TfXhQkEM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C850710E1CD;
	Tue,  8 Dec 2026 16:24:31 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012041.outbound.protection.outlook.com [52.101.48.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 671C610FCC3
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:24:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qsHvNlcclfFmC2v3sDGpIBm8hvspw7dyAI0n0w5hlP52mzRRaRzVLPwzKfc8zaFCB5/rH15G3eafecuo+FI6lE/xFKIdqCSSnAeEhl5cch6Tk8g/q2p9BoxMIIpCuZZxdijvXXjWWXBe+9lrIiPGEjEOY5FndjKF1pWTrY1/RqmZ+rzCPrZXFf1/oSXRxOprNh+PxTpxJM38Y3ZP9xPxxvdNiFES8Jm22q9zIbP+7FHDPLJ0Y6vvzFqUSVckdB4Qy2jeGo8d0UVLT4nceoc9Z8apgVduDyy5O3COYSEjY+sPa3Tkd4+mHuHabFaf1rsi9+xsmxzZbm6ysIcA1321Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RlIeH/7mpPgZQt3PWbBPKqq2IQI4n4sKO8vJRpOd3I=;
 b=k+m5Hupq61iki5z9vVEcD6TNdft5VNuSojj1RRienUkbYCavmoeTqJw878QkoY4b6/z5jnR66XVSD06JyItoqTBG9yJQhyAignhKAhN/Ary/w7Jgp303isaJCXhmINEamIut+B8ja9lemMWi7BlW/FeC1MOmmsAUwGxogtjO+MiSRlekleaumj5KydAHi54LIUITHKcR4F/1GAran6TrPyicrEdXB/T9HvWotemod5kJlr8xhrKpcPhdYJZ144xqBm9cIaTtU6IcfaImTEKkYtPFRInhkylmhB/8NI24cdJW6Kj8hRWrDT61ewtdLp2J/OHxl9efBefsb3e4D3qYYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RlIeH/7mpPgZQt3PWbBPKqq2IQI4n4sKO8vJRpOd3I=;
 b=TfXhQkEM3MH0jWcmdtGybuSCFsywTncCd6m5XngO2vEkQMVJrR188YWN6k2r1w6K3wvn+Mz857Wju9DstarI0US0PLMiMN9DjACG4a5tVhAlBMlDNCoVEdxgMvaiZQ6fNor9G3zxi9iLrI9un+9BlC9zGHHb3CI3NZwsSBE2PAY=
Received: from MN2PR03CA0010.namprd03.prod.outlook.com (2603:10b6:208:23a::15)
 by DM4PR12MB5772.namprd12.prod.outlook.com (2603:10b6:8:63::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:24:18 +0000
Received: from BN1PEPF00018070.namprd04.prod.outlook.com
 (2603:10b6:208:23a:cafe::10) by MN2PR03CA0010.outlook.office365.com
 (2603:10b6:208:23a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:24:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN1PEPF00018070.mail.protection.outlook.com (10.167.245.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:24:15 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:24:08 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <siwei.he@amd.com>
Subject: [PATCH] drm/amdgpu: add AMDGPU_INFO_CU_BITMAP query for per-XCC CU
 masks
Date: Tue, 8 Dec 2026 11:23:58 -0500
Message-ID: <20261208162358.617181-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018070:EE_|DM4PR12MB5772:EE_
X-MS-Office365-Filtering-Correlation-Id: d9882212-c083-4fd2-5516-08df5547b3c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|10067099003|56012099006|261021135927099003|261026121527099003|261022113327099003|261021133027099003|261022115727099003|261022075727099003|261021130227099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261028144727099003|261022105027099003|261102123227099003|261026135527099003|261026130827099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: F6oKaD58jre1VyZ+8FyJ3G3uZ3EObq1+LBGvgZ9wprrg0r8IxHPdx2fpzHCjgHm7ZBFopOgCQyS8XxAshDIXdddnRzyBduVKCPdUyc+JlFiB+stvzXFeJyp1qMwNVDJxvsSz6OAMj1LmipZAhjGc9TPWsCEhFXvWlOaGpX5VsM7J4+rF4bTNk20/X5u0KMy4WF/AsSMhl4MU28xj9JXB0905PWyWM2/IG3EVM8x4nabcxYAZrIIm3FzalkXVs4IHjWi/H5dDCrjrsGu5FQhPXfQRYEAa069Hqxv7U/5AZ8JojgAEoueXYoCPBhWDoKyqq8Q/jbjz+D22xnTuGhTo6Q8yf/3ZdTc8vxpkSiK8I0Bl93OhsrslITRxzZzZ7sE7nBpfYE4yKB47cD6SweVR3RoxnU93SvVVk4Zkwz7xL1MMbdU8ftnsvypWgTLM20jAwG0kUhSC4kJcZ4EY00Tq8M3HR2XqkrZkWh0DDIVuGTJKrT3aAhRWLdN7hx3W4RveQG/SvGnGRnrjAHxz+ktRQ2DYkpsDHY+Ybq9TUTw0k96CTZ95/n8DD2dVxsiSnapFINvdMEBUWhgolDHojHd+vVZn5lZFbS2fip9b8aDbvaC/ygLcUh73oaVyfjWr3ruFVAzzFFmBaBVnGf0nL3cGXxojgLtMy03aovVpqjecTSw+ntTRJm79vSc3YmjDIvPvBkL3S+lwLCB3sfQdxvI2gw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(10067099003)(56012099006)(261021135927099003)(261026121527099003)(261022113327099003)(261021133027099003)(261022115727099003)(261022075727099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026135527099003)(261026130827099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3+/ymqQKwyMvRwniQqNFp/8dYQVe4dUaLzqu3kKVNge3eTlTHUs/LJcMDXybB3G0DKOWjMCl2Wi3dobgkKCe0usIA6mUrHIy8lppwsQZKi6VuzsUTscOs+UXc/l3aB0W0RG8A6ckTV61cEfvVA+YC0SeXQT3y5YPUuN9w/5FJZxow2YqW+AEQPFq0CvHW/lN1Gc0O8DinHgFojbPQBtfGFG6NSXZaAwAt5VFxtHGyNhNKOA5115h5DtCMU1YYS/72KJYeBSiHoNNr/eGHFifiOylH0FMpdHDfbVdzSNUx4IyY5eTur+H7ohz4F11gh95RrvbQxbFw5/dUkPCExzgKIh/lDsQbknJgIKNef+QVb6lbL/P0oBnK/DR5ZidipffGlYkqZsRomqWBHsLX4lI4sczGb4/CP5/kljB9upIW5a0SdraKagQadBGfN3CAqgo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:24:15.6353 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9882212-c083-4fd2-5516-08df5547b3c1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018070.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5772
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
X-Spam-Status: No, score=-24.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 75 +++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 89 +++++++++++++++++++++++++
 include/uapi/drm/amdgpu_drm.h           | 32 +++++++++
 4 files changed, 198 insertions(+)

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
index 14a72a406d37..9eae736b71a1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1453,6 +1453,95 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 			return -EINVAL;
 		}
 	}
+	case AMDGPU_INFO_CU_BITMAP: {
+		struct drm_amdgpu_info_cu_bitmap *cu_bitmap;
+		u32 num_xcc, num_se, num_sa, nent;
+		bool partitioned = false;
+		size_t sz;
+
+		PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev->dev, pm);
+
+		ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+		if (ret)
+			return ret;
+
+		fpriv = (struct amdgpu_fpriv *)filp->driver_priv;
+
+		/*
+		 * Scope the reply to the partition this fd was opened
+		 * against. xcp_lock serializes the fpriv->xcp_id and num_xcps
+		 * reads against a partition mode switch rebuilding xcp[], and
+		 * against amdgpu_xcp_select_scheds() assigning fpriv->xcp_id
+		 * on a primary node fd.
+		 */
+		if (adev->xcp_mgr) {
+			mutex_lock(&adev->xcp_mgr->xcp_lock);
+			if (adev->xcp_mgr->num_xcps > 0 &&
+			    fpriv->xcp_id != AMDGPU_XCP_NO_PARTITION) {
+				partitioned = true;
+
+				/*
+				 * A mode switch is not blocked on open file
+				 * descriptors, so an fd outlives the partition
+				 * it was opened against. Widening the reply to
+				 * the whole device would break the scoping
+				 * this query promises, so report the partition
+				 * as gone instead.
+				 */
+				if (fpriv->xcp_id >= adev->xcp_mgr->num_xcps) {
+					ret = -ENODEV;
+				} else {
+					xcp = &adev->xcp_mgr->xcp[fpriv->xcp_id];
+					ret = amdgpu_xcp_get_inst_details(xcp,
+									  AMDGPU_XCP_GFX,
+									  &inst_mask);
+				}
+			}
+			mutex_unlock(&adev->xcp_mgr->xcp_lock);
+
+			if (partitioned && ret)
+				return ret;
+		}
+
+		if (!partitioned) {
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

