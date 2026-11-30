Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084C6606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=s59dMK+t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E10E10EDA4;
	Mon, 30 Nov 2026 13:32:04 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013052.outbound.protection.outlook.com
 [40.107.201.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B50010EDA4
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PJj5GAmRhwsdQ2gLR+rUzsYN9NHQntCnjBPijwI6wLrv6NlR05hfV+qgk/ekQzLrZeogdt9seyDFkeKHsGlNF2XBVO+IuGXPYYxw90XNWpIg+wjs5BcRbiglbizZYdaraY+5/ui3ZmSJmMphC5pPPcLh9mqwhc0QcqkMJZaj4/Ew6SRMVwrOVR33A0tnD39b2fUARPfOjqiC0pJbqkH+pC17PEcJK0OhZn1wXTy1Re/ua1l03d5lq0zVKDAfxh3BgVlkFemghA7R3SrwP3GY7y2Roy2Ty3/1Y4PncRDRw5a/cq0iCDXVqSQ0fgqW/7H8MqvGRYr5C6vIot1lKuqt3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M8++1N6Z3mfyckoFCXUzCrHnuUrUEalT+YQNgYUn/CA=;
 b=EIq2qlQ5pPGtovm5SfwZ/XKsiMJJy7eqDEGKNc/Dcg+enMaXhpebQCN6Mo+tU3AnPGJKNdYnv5czJb0L6BvXhgEJcWeHCEcgwcTMYtiYQiOIpsBcdWGpFM2ICbClwU7/UAC8fRFfsq7YiX3+z3munjVWs0n/IwiGFfNKhh390u2ivsfiaypYLWvXODm+6hkMiLUJrLRPkNIc/8B8KHYE8/XLd1Y25Byw0vrLVUXFcFv13IZiuqaTaw1OfGRk4UoRtnP6rB4po94irVEMrLvD3hx7ZtYLxw9VAn32z2mSPxQZSC2Zzkg2aeWAQfh1ZKGJIBpQTQj4eqyVEKBal4QnXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M8++1N6Z3mfyckoFCXUzCrHnuUrUEalT+YQNgYUn/CA=;
 b=s59dMK+tk5TXQmj0OwXHWfLRdsFUUOkNh74XbipTr/2L0ni24a/Tu3wpKByRX3gT5PMO6FltTuPeQkAmPI5bsnxT5lKggovVXPQKR4VMQfqgta++Z2KKucxtcnGa9eTPpalunEtLUVQ39zOH+IjG2tWIaIdSzyqxd0oeiQ2R5Wo=
Received: from BY5PR16CA0027.namprd16.prod.outlook.com (2603:10b6:a03:1a0::49)
 by DS0PR12MB7970.namprd12.prod.outlook.com (2603:10b6:8:149::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:45 +0000
Received: from SJ5PEPF00000205.namprd05.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::22) by BY5PR16CA0027.outlook.office365.com
 (2603:10b6:a03:1a0::49) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000205.mail.protection.outlook.com (10.167.244.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:44 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:44 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 27/28] drm/amdgpu: add stochastic PC sampling
Date: Mon, 30 Nov 2026 08:31:16 -0500
Message-ID: <20261130133117.3281156-28-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000205:EE_|DS0PR12MB7970:EE_
X-MS-Office365-Filtering-Correlation-Id: 4776aaf1-50c2-4d8b-c755-08df4ee646f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009221227099003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: J6eNOjB0edP8oPyLO8taqs4dXHPMw5TF7H4A0nipL5wHV57/3jadCWvRIiRkrMy34BpHe78ZhyFfj/zoJsb9mHKFoWeWh7rByndJ7/sZJuHwjLBCHeeS44AaCzStuciVgilGJvLGePeJdyyn8O6bgVMdDObR5dB8uSjoUaXokq9S7wafbcIbIoS23Yuo1x5Z/wKz/Z6rjfB/h8x558sGdSxhfDJANcbZyBvgS0R/nJi83vXMVWm/Z0LMr87Bzb8CIfz7zAjmpIp2FHPp1a6bHsr4FfSo79w05gZ00/1dunSyxgpJpgus7D4rXVkf1sXN+xhg8WnhtgyAJmmQPgAYCTFZiMJXxnA7MBGJpvKY1sxV5uGyuTIouNBqKCYtPZnXrhRRJhmEw4X0p7IxN61ZF7CSUUA4CNOC6JiHZmE9L/3aM3DZvjbmqWNKmBKGvWuRBl3Z6yRPquiPyesRO1PFQ4713U85GIw27HSpNoreSnJuYPFRoQkH7kSuV2OppsaHiscf6Qo7Zf5al80SScQBmZrDWkm9DfyPureZL+H51iMUeilYu6mmcOR1NvbfhyprQ2qKIuHqVeXW3Az8J+jQWke54+mfEavj8EFc+nCed0elhxEjqeEbj4xLdAyjl06qqWxTx5IfWRY9kPYhuaGdfkTt7O4Q0xUKSIT7/7iDpsOI2eR7NwUoPvNWTFSfsrgeIz8pWZvLJTnW3eRw2E/fjQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6G4qGNhRFF19dTB2jTL460gMZMsxkbbGIMlq6xFjH2T9vEgNYTC/tkuONIAcdMToacaAunR5byaJ9GOMnStL4BiOEX3n03Vj+jVYv2ZM064JDAq1vC16dFHn8+qQv2sMlpBMdqA4y5FslG9ofAFHreoOH3ap4uDfuUj5f+G3DIAfpdX0hSqYPhUE3EIwBVIhlTWMWkQ3GLA4FDZwGzVKfzNL09AckC8l1zhR9m0PR8wZAVULUz/VvubAwfQw+tYr1nA3sdmdDXQ03k/zeooiW+7pgNO2i3csLDoHU+iFrTgiO6Whxv2diaDJVLN5BIMi/6tonnMBTaRoqIbB8kYJsBBlBpz7+Oa9/4+eg5VrI/lRIgdjpNn62pv26ujTlPjNFuvfTotLFSEbknjwx4bnsTRLRhEC8wXCTAEKiK1nTYlCe+5vARbQcJ3olmWS2F3R
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:44.8630 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4776aaf1-50c2-4d8b-c755-08df4ee646f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000205.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7970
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the stochastic method to PC sampling. GC 12.1.0 provides
setup_stoch_sampling: add its format to the table, an interval in clock
cycles that is a power of 2 from 256 to 2^20.

There is no kernel thread: the first session that is started starts
the hardware on the GFX instances of the XCP, the last one that is
stopped stops it. The flag AMDGPU_TRAP_FLAG_PCS_STOCHASTIC of a file is
handled as the host trap flag is.

Stopping accesses the hardware:
- STOP waits for a GPU reset with amdgpu_profiler_hw_lock() and fails
  with -EINTR if the wait is killed;
- a session that is stopped while the device is suspended or gone
  leaves the hardware marked as started for the hw_fini that follows;
- hw_fini stops the hardware on suspend, on device removal and after
  the soft reset of an IP block. After an ASIC reset and a surprise
  removal it only clears the mark.

The PC sampling revision becomes 1.2.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c   | 216 +++++++++++++++++-
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h   |  12 +
 2 files changed, 220 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
index aec566ff16bc..1da469a811f5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
@@ -44,9 +44,10 @@
  *
  * 1.0 - Initial revision
  * 1.1 - Support gfx12_0_0, gfx12_0_1 and gfx12_1_0 Host Trap PC sampling
+ * 1.2 - Support gfx12_1_0 Stochastic PC sampling
  */
 #define AMDGPU_IOCTL_PCS_MAJOR_VERSION	1
-#define AMDGPU_IOCTL_PCS_MINOR_VERSION	1
+#define AMDGPU_IOCTL_PCS_MINOR_VERSION	2
 
 /* A sampling session, created by AMDGPU_PCS_OP_CREATE */
 struct amdgpu_pcs_session {
@@ -71,10 +72,19 @@ static const struct drm_amdgpu_pcs_sample_info amdgpu_pcs_hosttrap_12_0_0 = {
 	.type = AMDGPU_PCS_TYPE_TIME_US,
 };
 
+static const struct drm_amdgpu_pcs_sample_info amdgpu_pcs_stoch_cycles_12_1_0 = {
+	.interval_min = 256,
+	.interval_max = 1ULL << 20,
+	.flags = AMDGPU_PCS_FLAG_POWER_OF_2,
+	.method = AMDGPU_PCS_METHOD_STOCHASTIC,
+	.type = AMDGPU_PCS_TYPE_CLOCK_CYCLES,
+};
+
 static const struct amdgpu_pcs_format amdgpu_pcs_formats[] = {
 	{ IP_VERSION(12, 0, 0), &amdgpu_pcs_hosttrap_12_0_0 },
 	{ IP_VERSION(12, 0, 1), &amdgpu_pcs_hosttrap_12_0_0 },
 	{ IP_VERSION(12, 1, 0), &amdgpu_pcs_hosttrap_12_0_0 },
+	{ IP_VERSION(12, 1, 0), &amdgpu_pcs_stoch_cycles_12_1_0 },
 };
 
 /* PC sampling is not supported on the A0 revision of GC 12.1.0 */
@@ -103,6 +113,8 @@ static bool amdgpu_pcs_format_supported(struct amdgpu_device *adev,
 		return funcs && funcs->trigger_host_trap &&
 		       adev->enable_uni_mes &&
 		       adev->mes.funcs && adev->mes.funcs->send_host_trap;
+	case AMDGPU_PCS_METHOD_STOCHASTIC:
+		return funcs && funcs->setup_stoch_sampling;
 	default:
 		return false;
 	}
@@ -156,6 +168,8 @@ amdgpu_pcs_method_state(struct amdgpu_pcs_mgr *pcs_mgr, u32 method)
 	switch (method) {
 	case AMDGPU_PCS_METHOD_HOSTTRAP:
 		return &pcs_mgr->hosttrap.base;
+	case AMDGPU_PCS_METHOD_STOCHASTIC:
+		return &pcs_mgr->stoch.base;
 	default:
 		return NULL;
 	}
@@ -163,6 +177,7 @@ amdgpu_pcs_method_state(struct amdgpu_pcs_mgr *pcs_mgr, u32 method)
 
 /* The sampling methods, in the order QUERY reports the formats in use */
 static const u32 amdgpu_pcs_methods[] = {
+	AMDGPU_PCS_METHOD_STOCHASTIC,
 	AMDGPU_PCS_METHOD_HOSTTRAP,
 };
 
@@ -403,6 +418,9 @@ static int amdgpu_pcs_set_trap_flag(struct amdgpu_device *adev,
 	case AMDGPU_PCS_METHOD_HOSTTRAP:
 		mask = AMDGPU_TRAP_FLAG_PCS_HOSTTRAP;
 		break;
+	case AMDGPU_PCS_METHOD_STOCHASTIC:
+		mask = AMDGPU_TRAP_FLAG_PCS_STOCHASTIC;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -606,12 +624,135 @@ static void amdgpu_pcs_hosttrap_stop_session(struct amdgpu_profiler_xcp_mgr *pro
 		amdgpu_pcs_hosttrap_stop(prof_xcp_mgr);
 }
 
+/*
+ * Start or stop stochastic sampling on the GFX instances that are sampled,
+ * with the hardware accessible. A start returns the error of the first
+ * instance that fails; a stop tries every instance and returns 0.
+ */
+static int amdgpu_pcs_stoch_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				  bool enable)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	const struct drm_amdgpu_pcs_sample_info *info = &pcs_mgr->stoch.base.info;
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	int inst, ret;
+
+	lockdep_assert_held(&pcs_mgr->lock);
+
+	for_each_inst(inst, pcs_mgr->stoch.base.inst_mask) {
+		ret = adev->gfx.pcs_funcs->setup_stoch_sampling(adev, enable,
+								info->type,
+								info->interval,
+								inst);
+		if (!ret)
+			continue;
+		if (enable)
+			return ret;
+
+		dev_dbg(adev->dev,
+			"Failed to stop stochastic PC sampling on GFX instance %d of xcp %u, ret=%d\n",
+			inst, prof_xcp_mgr->xcp_id, ret);
+	}
+
+	return 0;
+}
+
+/*
+ * Clear the mark of the stochastic sampling hardware, if it is set, and drop
+ * its runtime PM reference. The hardware is stopped if @hw_accessible is
+ * true. Called with the lock held.
+ */
+static void amdgpu_pcs_stoch_hw_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				     bool hw_accessible)
+{
+	struct amdgpu_pcs_stoch *stoch = &prof_xcp_mgr->pcs_mgr.stoch;
+	struct device *dev = adev_to_drm(prof_xcp_mgr->adev)->dev;
+
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	if (!stoch->started)
+		return;
+
+	if (hw_accessible)
+		amdgpu_pcs_stoch_setup(prof_xcp_mgr, false);
+	stoch->started = false;
+
+	/* Asynchronous: this is also called on the suspend path */
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+}
+
+/*
+ * Start a stochastic session; the first one starts the hardware and sets
+ * *@keep_pm_ref. Called with the lock held and the hardware accessible.
+ */
+static int amdgpu_pcs_stoch_start_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+					  struct amdgpu_pcs_session *session,
+					  u32 inst_mask, bool *keep_pm_ref)
+{
+	struct amdgpu_pcs_stoch *stoch = &prof_xcp_mgr->pcs_mgr.stoch;
+	int ret;
+
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	/*
+	 * Also if the mark is still set, after a stop without hardware
+	 * access: the format may have changed since.
+	 */
+	if (!stoch->base.active_count) {
+		/* What is still marked as started keeps its instances */
+		if (!stoch->started)
+			stoch->base.inst_mask = inst_mask;
+
+		ret = amdgpu_pcs_stoch_setup(prof_xcp_mgr, true);
+		if (ret) {
+			/* Clear a mark left from before, or stop what was started */
+			if (stoch->started)
+				amdgpu_pcs_stoch_hw_stop(prof_xcp_mgr, true);
+			else
+				amdgpu_pcs_stoch_setup(prof_xcp_mgr, false);
+			return ret;
+		}
+
+		if (!stoch->started) {
+			stoch->started = true;
+			*keep_pm_ref = true;
+		}
+	}
+
+	session->started = true;
+	stoch->base.active_count++;
+
+	return 0;
+}
+
+/*
+ * Stop a stochastic session that is started; the last one stops the
+ * hardware. Without @hw_accessible the hardware stays marked as started for
+ * the hw_fini that follows. Called with the lock held.
+ */
+static void amdgpu_pcs_stoch_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+					  struct amdgpu_pcs_session *session,
+					  bool hw_accessible)
+{
+	struct amdgpu_pcs_stoch *stoch = &prof_xcp_mgr->pcs_mgr.stoch;
+
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	session->started = false;
+
+	if (!--stoch->base.active_count && hw_accessible)
+		amdgpu_pcs_stoch_hw_stop(prof_xcp_mgr, true);
+}
+
 /*
  * Stop a session that is started; the last one of its method stops the
- * sampling. Called with the lock held.
+ * sampling. Called with the lock held. @hw_accessible only matters to
+ * stochastic sampling.
  */
 static void amdgpu_pcs_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
-				    struct amdgpu_pcs_session *session)
+				    struct amdgpu_pcs_session *session,
+				    bool hw_accessible)
 {
 	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
 
@@ -619,6 +760,10 @@ static void amdgpu_pcs_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr
 	case AMDGPU_PCS_METHOD_HOSTTRAP:
 		amdgpu_pcs_hosttrap_stop_session(prof_xcp_mgr, session);
 		break;
+	case AMDGPU_PCS_METHOD_STOCHASTIC:
+		amdgpu_pcs_stoch_stop_session(prof_xcp_mgr, session,
+					      hw_accessible);
+		break;
 	default:
 		WARN_ON_ONCE(1);
 		break;
@@ -720,6 +865,10 @@ static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 						  inst_mask, &thread,
 						  &keep_pm_ref);
 		break;
+	case AMDGPU_PCS_METHOD_STOCHASTIC:
+		ret = amdgpu_pcs_stoch_start_session(prof_xcp_mgr, session,
+						     inst_mask, &keep_pm_ref);
+		break;
 	default:
 		ret = -EINVAL;
 		break;
@@ -764,6 +913,7 @@ static int amdgpu_pcs_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
 	struct amdgpu_device *adev = prof_xcp_mgr->adev;
 	struct amdgpu_pcs_session *session;
+	bool hw_accessible = false;
 	bool clear_flag = false;
 	u32 method = 0;
 	int ret;
@@ -778,13 +928,36 @@ static int amdgpu_pcs_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 
 	mutex_lock(&pcs_mgr->lock);
 	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
+	if (session)
+		method = session->method;
+	mutex_unlock(&pcs_mgr->lock);
 	if (!session) {
 		ret = -EINVAL;
-	} else {
-		method = session->method;
+		goto out_op;
+	}
+
+	/*
+	 * Stopping the last stochastic session stops the hardware: wait for
+	 * a GPU reset, which is only possible before the lock is taken.
+	 */
+	if (method == AMDGPU_PCS_METHOD_STOCHASTIC) {
+		ret = amdgpu_profiler_hw_lock(adev);
+		if (ret < 0)
+			goto out_op;
 
+		hw_accessible = ret;
+		ret = 0;
+	}
+
+	mutex_lock(&pcs_mgr->lock);
+	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
+	if (!session || session->method != method) {
+		/* destroyed, or destroyed and created again, in the meantime */
+		ret = -EINVAL;
+	} else {
 		if (session->started)
-			amdgpu_pcs_stop_session(prof_xcp_mgr, session);
+			amdgpu_pcs_stop_session(prof_xcp_mgr, session,
+						hw_accessible);
 		else
 			ret = -EALREADY;
 
@@ -796,6 +969,9 @@ static int amdgpu_pcs_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 	}
 	mutex_unlock(&pcs_mgr->lock);
 
+	if (hw_accessible)
+		amdgpu_profiler_hw_unlock(adev);
+
 	if (!clear_flag)
 		goto out_op;
 
@@ -880,6 +1056,7 @@ static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 	xa_init_flags(&pcs_mgr->sessions, XA_FLAGS_ALLOC1 | XA_FLAGS_ACCOUNT);
 	pcs_mgr->next_trace_id = 0;
 	memset(&pcs_mgr->hosttrap, 0, sizeof(pcs_mgr->hosttrap));
+	memset(&pcs_mgr->stoch, 0, sizeof(pcs_mgr->stoch));
 
 	return 0;
 }
@@ -887,13 +1064,15 @@ static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 /*
  * Stop the sampling for all the sessions on the XCP; they stay created and
  * the files keep their PC sampling flag, see amdgpu_pcs_set_trap_flag().
- * Returns true if a session was started.
+ * Returns true if a session was started. The stochastic sampling hardware
+ * is only stopped if @hw_accessible is true.
  */
 static bool amdgpu_pcs_hw_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 			       bool hw_accessible)
 {
 	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
 	struct amdgpu_pcs_hosttrap *hosttrap = &pcs_mgr->hosttrap;
+	struct amdgpu_pcs_stoch *stoch = &pcs_mgr->stoch;
 	struct amdgpu_pcs_session *session;
 	unsigned long trace_id;
 	bool stopped = false;
@@ -909,6 +1088,22 @@ static bool amdgpu_pcs_hw_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 		hosttrap->base.active_count = 0;
 		amdgpu_pcs_hosttrap_stop(prof_xcp_mgr);
 	}
+
+	/*
+	 * The mark can be set without a started session, see
+	 * amdgpu_pcs_stoch_stop_session()
+	 */
+	if (stoch->started || stoch->base.active_count) {
+		if (stoch->base.active_count)
+			stopped = true;
+
+		xa_for_each(&pcs_mgr->sessions, trace_id, session)
+			if (session->method == AMDGPU_PCS_METHOD_STOCHASTIC)
+				session->started = false;
+
+		stoch->base.active_count = 0;
+		amdgpu_pcs_stoch_hw_stop(prof_xcp_mgr, hw_accessible);
+	}
 	mutex_unlock(&pcs_mgr->lock);
 
 	return stopped;
@@ -925,6 +1120,8 @@ static void amdgpu_pcs_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 		kthread_stop(pcs_mgr->hosttrap.thread);
 		pm_runtime_put_noidle(adev_to_drm(prof_xcp_mgr->adev)->dev);
 	}
+	if (pcs_mgr->stoch.started)
+		pm_runtime_put_noidle(adev_to_drm(prof_xcp_mgr->adev)->dev);
 
 	/* file_release has destroyed the sessions: only guards against a leak */
 	xa_for_each(&pcs_mgr->sessions, trace_id, session)
@@ -938,6 +1135,8 @@ static void amdgpu_pcs_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 /*
  * Stop and destroy the sessions @filp still has. Its PC sampling flag and
  * queues are left alone: the GPUVM and the queues go away right after.
+ * Without @hw_accessible the stochastic sampling hardware is left to the
+ * hw_fini that follows.
  */
 static void amdgpu_pcs_file_release(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 				    struct drm_file *filp, bool hw_accessible)
@@ -952,7 +1151,8 @@ static void amdgpu_pcs_file_release(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr
 			continue;
 
 		if (session->started)
-			amdgpu_pcs_stop_session(prof_xcp_mgr, session);
+			amdgpu_pcs_stop_session(prof_xcp_mgr, session,
+						hw_accessible);
 		amdgpu_pcs_remove_session(pcs_mgr, trace_id, session);
 		kfree(session);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
index 8ac54f213349..84b4b36868f0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
@@ -61,6 +61,17 @@ struct amdgpu_pcs_hosttrap {
 	u64 interval_us;
 };
 
+/* Stochastic sampling on an XCP: the hardware traps the running waves */
+struct amdgpu_pcs_stoch {
+	struct amdgpu_pcs_method_state base;
+	/*
+	 * The hardware is started and a runtime PM reference is held. A last
+	 * session that is stopped without hardware access leaves this set
+	 * for the hw_fini that follows.
+	 */
+	bool started;
+};
+
 /* The PC sampling state of one XCP */
 struct amdgpu_pcs_mgr {
 	/* protects the PC sampling state of the XCP */
@@ -80,6 +91,7 @@ struct amdgpu_pcs_mgr {
 	/* where the search for the next free trace_id starts */
 	u32 next_trace_id;
 	struct amdgpu_pcs_hosttrap hosttrap;
+	struct amdgpu_pcs_stoch stoch;
 };
 
 extern const struct amdgpu_profiler_funcs amdgpu_pcs_profiler_funcs;
-- 
2.56.1

