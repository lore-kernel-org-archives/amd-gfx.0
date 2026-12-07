Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FCF606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bMCMYLJ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D50810E452;
	Mon,  7 Dec 2026 10:22:11 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010004.outbound.protection.outlook.com [52.101.56.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06E8F10E452
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lori2ELkU5ccB6id7idbJZkfZzMeGk+hTPFHxSXkISJ8s2uKIBcBm6iKSYodaKhahL+dp5x68CppeUkPpKITMbs1F7I2lQCIOhpWotPso0JMmS5d1RQoQbMjVfpqYkmndDf7VIYv2etzz90F1vF/eUZMU5+pp7jS2eNIno0ZsqqpsY3oygBg8ZPynZAGKLaj3TwD1mxwussIBSBMCoL+bsyIkk/zHGdMwIKcLL7/H5DTCuNfbWqhlOtxr2Hzr3fb3EAxNtBVt2KiZhHDZbenDPOEy3aojZXgyZYDYnTFnss71P2aCpGOS3SA6UgstGqccOV5dyQxnZ1PanOOoY/GCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X3kLnTYAoXUi2KIGiZ9yfAe0VpMbrcZSS9kZh2JOA90=;
 b=xVdcXV8EL1pcDAuhNyJBIeIXEhEgeN47ZXY+CnQvFqzy+mkohtN7hbvFJYeAl37gRG/OOQxu99GvWj04va3cq993hPoAr+OWAwGymk6AszI1SaFJ4vNK8MM1UH44fbQhTQFWfgnyVMR3EnQEMviXlatPyQe0wZ2ag57PRrNbNCirdIX/3H+B7LddrRe8cehtSs8YKwLSWbXHV88vrvzFDg4sKm+3H/L2n2H3zQsnWgjv0P2lhIlIqiBgEZ/TgQL7gxwazluItsxVJ3JamIL9yit+X3MtQjzrCWLTP7t+TqhKCESPIWTa25kiXcMsRQR6zPZfHR5RKgDI4n8RnHV9Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X3kLnTYAoXUi2KIGiZ9yfAe0VpMbrcZSS9kZh2JOA90=;
 b=bMCMYLJ/rVRMnzZMaBI7JSHr8YxAfng8WViFOCoGlMhL0OacXUZEi5OhoBfOVnb9QXT9p9viamPv6JCyzITOcP2lUFuJ16tTTU4DPiUtCacIG5m6q1r7htWfFS01qm4Bz2Lc6RLgXbYVldlOtN6HvZUweWsau5MRTVdjIjsMx50=
Received: from DS7PR03CA0250.namprd03.prod.outlook.com (2603:10b6:5:3b3::15)
 by SN7PR12MB7370.namprd12.prod.outlook.com (2603:10b6:806:299::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:00 +0000
Received: from DS1PEPF00053451.namprd04.prod.outlook.com
 (2603:10b6:5:3b3:cafe::7d) by DS7PR03CA0250.outlook.office365.com
 (2603:10b6:5:3b3::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:22:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF00053451.mail.protection.outlook.com (10.167.23.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:22:00 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:59 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:59 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:21:58 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 37/69] drm/amd/sriov: add a bp_mode debugfs file
Date: Mon, 7 Dec 2026 18:21:57 +0800
Message-ID: <b2ee3d7864880546ae31772f5e16126126353939.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053451:EE_|SN7PR12MB7370:EE_
X-MS-Office365-Filtering-Correlation-Id: 3be2881d-b94b-438b-30c7-08df544bee01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: mZ9NIiyML6yeWuWzt54W9pPpiTbjKx6Hn8RGJmxvN3AWRjsHeC2PlcrcH+n5rW/aEQA6Neh9cTz3Xz2eST9jQkmV+D+3NfUV+vqSBwtMdI+DK8ycRff6okDH0QSWVkx9fHxOVb9jLdfPlzLu0SmpF8ELGKOhdHpvugfCDqMvjJkAwDMP6Hz/qMZkhEuBt47AY34dQPJjp+YJ57KIM0ADPTqoj/axOZrADo4jJtJ+e0l51MAQGebPZsiw+6dVeHh2VqFsMXC5pNzi4FXLoguZZc98wZK5JPAUYBGubpj62EQQ2LfJCo/X2vjUOp6+y//aa5hvLt952ToRc9/269CSfX5dIe74hJjZTeFGNTwZQ1QUTpZeJqMR1uRZ60GkhtwCBzwfPc5E1spViiIJW/QeQLoUisOTKcYKt1ZKpOL+7WR13CM0jTYrIDiSep+lMkxgk7jKjHKPWRiXvxy9Er9715qnF5WcEDyBIfi2wsE2M6pchws7D40SjwNyhP6YpnQymOONI/a5pn/EIu2dwm8tFRrA5T0YwjEEN/kd0QI1iZ7NZ57v0vLcl06SjWpImCNqYiof2UGBVKirgk34mcVE8lA2E4gTChIsc8aRdPNQviyr54ocblmOTPH3G3qcvoEdHcyQpMGNfkOaM6hmgn2g1GILGxYTVpZ3u5zoFiEByBixvdkeq57QFNyW6000uwAD5TrFm1Xi7jeCFLyeVbukgg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Nh+4YyN44s3dT2NGnXi2+kzJyhbR6mS29yiDYPxtwvj0xa5V/+t862rw91LgVnr1Ryxu458Kkb4fBssLmAZMmo9p7zWwV72v27A2NqI+ocODNJKGKW/Vr8StVGYQ4TPPBkCv3Yw3Fd3tKaPQ+0kmzUq/gQ5XpcSZF0b+RVZyeU0AblNmNAmwD6haJnwxUqh6G8s9NdvatYIYkvVQxB1Jhh/BBHojKWV7EnGzVIfspkbEFlguC3eOSH08by2+40RnbWtVNuZUr/3cf8qKPC9toFreqzIv1xCDgm8knNK50mUl55LpQUfojqUn1qQkcy9gRolgnTeIeUickaRvRXlmwTsJh2znoiGltcoIXyOON01QyIi//ZKSr9QGuaEXzTky46mHbisa7DjFGOZ5p1iUXQg/oZgK5UBATizdMDUGQTd8o4M4TVjesZ2Y0sf6+W4k
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:00.1485 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3be2881d-b94b-438b-30c7-08df544bee01
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053451.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7370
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

0 turns breakpoints off. 1 stops GFX WorldSwitch at the first PF run.
2 stops after every GPUIOV command until bp_go or mode 0.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h         | 11 +++++
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 19 +++++++++
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c  | 52 +++++++++++++++++++++++
 3 files changed, 82 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 91f8d60f78de..68493be7bd8f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -124,6 +124,10 @@ struct sriov_psp_funcs {
 #define SRIOV_PF_FB_SIZE_DEFAULT	SZ_512M
 #define SRIOV_FULL_ACCESS_TIMEOUT_MS_MAX	500000
 
+#define SRIOV_BP_MODE_OFF	0
+#define SRIOV_BP_MODE_PF	1
+#define SRIOV_BP_MODE_CMD	2
+
 #define SRIOV_FLAG_DISABLE_SELF_SWITCH		BIT_ULL(5)
 #define SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF	BIT_ULL(12)
 #define SRIOV_FLAG_IH_REG_PSP_EN		BIT_ULL(19)
@@ -158,6 +162,13 @@ struct amdgpu_sriov {
 	bool disable_psp_vf_gate;
 	unsigned int force_switch_vf_idx;
 	u32 full_access_timeout_ms;
+	int bp_mode;
+	bool bp_go;
+	bool bp_hit_pf;
+	bool bp_in;
+	u32 bp_ws_cmd;
+	u32 bp_hw_sched_id;
+	unsigned int bp_vf_idx;
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index ccad2b824d7b..1d8631947d97 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -176,6 +176,24 @@ static int sriov_full_access_timeout_ms_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_full_access_timeout_ms_fops, NULL,
 			 sriov_full_access_timeout_ms_set, "%llu\n");
 
+static int sriov_bp_mode_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+
+	if (!adev->sriov)
+		return -ENODEV;
+	if (val > SRIOV_BP_MODE_CMD)
+		return -EINVAL;
+
+	WRITE_ONCE(adev->sriov->bp_mode, (int)val);
+	adev->sriov->bp_hit_pf = false;
+	WRITE_ONCE(adev->sriov->bp_go, val ? false : true);
+	dev_info(adev->dev, "SR-IOV bp_mode %llu\n", val);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_bp_mode_fops, NULL, sriov_bp_mode_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -200,4 +218,5 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_cmd_timeout_fops);
 	debugfs_create_file("full_access_timeout_ms", 0200, pf, adev,
 			    &sriov_full_access_timeout_ms_fops);
+	debugfs_create_file("bp_mode", 0200, pf, adev, &sriov_bp_mode_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
index dd0ce0b4f176..f7bdc5647ab4 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
@@ -597,6 +597,56 @@ static int sriov_gpuiov_cmd_locked(struct amdgpu_device *adev,
 	return 0;
 }
 
+static void sriov_gpuiov_bp_after_cmd(struct amdgpu_device *adev,
+				      u32 hw_sched_mask, unsigned int vf_idx,
+				      u32 cmd)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+	unsigned int hw_sched_id;
+	u32 mask;
+	bool gfx;
+
+	if (!sriov || !sriov->bp_mode)
+		return;
+
+	hw_sched_id = 0;
+	gfx = false;
+	mask = hw_sched_mask;
+	while (mask) {
+		if ((mask & 1) &&
+		    sriov_is_hw_sched_type_gfx(adev, hw_sched_id)) {
+			gfx = true;
+			break;
+		}
+		mask >>= 1;
+		hw_sched_id++;
+	}
+	if (!gfx)
+		hw_sched_id = __ffs(hw_sched_mask);
+
+	if (sriov->bp_mode == SRIOV_BP_MODE_PF) {
+		if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID || !gfx ||
+		    cmd != SRIOV_GPUIOV_CMD_RUN_GPU || sriov->bp_hit_pf)
+			return;
+		sriov->bp_hit_pf = true;
+	} else if (sriov->bp_mode != SRIOV_BP_MODE_CMD) {
+		return;
+	}
+
+	sriov->bp_ws_cmd = cmd;
+	sriov->bp_hw_sched_id = hw_sched_id;
+	sriov->bp_vf_idx = vf_idx;
+	WRITE_ONCE(sriov->bp_go, false);
+	WRITE_ONCE(sriov->bp_in, true);
+	dev_warn(adev->dev,
+		 "SR-IOV: entered breakpoint mode=%d cmd=%u hw_sched=%u vf=%u. Write bp_go to release.\n",
+		 sriov->bp_mode, cmd, hw_sched_id, vf_idx);
+	while (READ_ONCE(sriov->bp_mode) && !READ_ONCE(sriov->bp_go))
+		msleep(200);
+	WRITE_ONCE(sriov->bp_in, false);
+	dev_info(adev->dev, "SR-IOV: released breakpoint\n");
+}
+
 int sriov_gpuiov_cmd_vf(struct amdgpu_device *adev,
 			u32 hw_sched_mask, unsigned int vf_idx,
 			u32 cmd)
@@ -616,6 +666,8 @@ int sriov_gpuiov_cmd_vf(struct amdgpu_device *adev,
 		adev, hw_sched_mask, vf_idx,
 		sriov_gpuiov_invalid_idx_vf(gpuiov), cmd);
 	mutex_unlock(&gpuiov->lock);
+	if (!r)
+		sriov_gpuiov_bp_after_cmd(adev, hw_sched_mask, vf_idx, cmd);
 
 	return r;
 }
-- 
2.34.1

