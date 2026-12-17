Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F56606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wN53h0uT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE6E81128C5;
	Thu, 17 Dec 2026 06:34:37 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8907C112789
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x5VRVTWclBulRlEHAx+Nrpeup8FQPy92y1GdHbQ/SROmto5q7aXM5phhnL51ujYhlpJcbOVt4vALrLr+aRu4Nb9oobXqQJndaaIlIaoBZ3VBPuq5H6AIA5siCQv1PptfMjC4qiShloCaMgoqm6wcob7mtPDInMvegkweJpsy7R4kFY1J/c3m+ttT0XFnqbIrhtHXyGBMJhaAdzJn2UtkpgQWKJg3zZUPKzMm8M2Erw2mAfTCLjHOvFrHrK9xWTwjdtkV6evFL2CQOSdnQ4+rfJqk61kY/RWcVhz1eXN22LPczKgSsolymSef0/14VEvg1RQB3GESBFZ18ibYvWgRWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WA4h3O6Zeio3GyB3PKM1uOs4re4mciDF9qAR4uO139w=;
 b=qe3rK6OvDwPungiYhMxc8ut3VzHsP8G34TCFmOBEQwwC0aavePHfTUpGI0fVVy3WJEibv/30EoOOja0p5KWSTH03yPfOx08iiT8ifZlgRU94jboFDE4a9zDKy9DdwCPZoLMBAZDUYwmBRKYjkBSj4CjcbCe90LiQAXMyk2Mus/vJ9F0HHcyMg8TW6ELorU4OeO5h8l9ytLrS6ErsJ9A2dPXGsqUXLWWNdUHpXRQHRq85/PqDiYfJfU6JwAMj//1C3Zr8lcWpwfsbCz8m5ibBMvUbEpxadbBAgXSrO9PY/TzthE/cYvReADPMzrdR63XcVGkYIus1GOQjanq1OdDgYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WA4h3O6Zeio3GyB3PKM1uOs4re4mciDF9qAR4uO139w=;
 b=wN53h0uTwON6s/Hg3l82K0JE0VN2gv/nPyFQsktZsCVUNe+iVCvoUBDAPEOsG1cDXTTsmHW5Pjk5vkQT9JoDHN1CcpRXq5YAynzcemBvuYzBmR6o5R9ehgzMKh/ezGNpECu4NsU2QhGRkf32dFJBAj/ogM5TMAoatAX6eCzhcdI=
Received: from CH8P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::33)
 by DS4PR12MB9634.namprd12.prod.outlook.com (2603:10b6:8:280::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 17 Dec
 2026 06:34:25 +0000
Received: from DS2PEPF00006E20.namprd05.prod.outlook.com
 (2603:10b6:610:25c:cafe::8b) by CH8P221CA0022.outlook.office365.com
 (2603:10b6:610:25c::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E20.mail.protection.outlook.com (10.167.23.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:24 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:20 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 22:34:20 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:18 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 06/14] drm/amdgpu/gfx11: save and restore a gfx HQD
Date: Thu, 17 Dec 2026 14:32:56 +0800
Message-ID: <20261217063402.2388301-6-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E20:EE_|DS4PR12MB9634:EE_
X-MS-Office365-Filtering-Correlation-Id: d6fc9d61-feee-47d8-bf3f-08df5c07ca9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|376014|23010399003|36860700016|10067099003|3023799007|6133799003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: lSC5CpVgBnPPctLsSxv7w95ZEbWCdjxzlI7wFqbtcmum5fTr8vxU1HlkWYdFbQMpn9aeuchamTxOyEA2I3d5+JK80bnW+WFUCeysU0bjGQu+RI+3lrCRjVeBE5swIL+fytnWMuehafFtFE6LXtVGSQ848rJ6bPmJGAkgxMIr5LlWu/QV0DLWVDUEfUkF4m0o+b0XnGegdpLSA3XlD6f4sqW4lcGkjGp9R0xeuUQsp6HHrdl3lG7SnQJT9ufAQAyl1HP6PQ4w0s4n1dy40csAMO2O31XlORjRLOGLXgif1B7bFMzTjhaarKUC0qd4EnOxuITzWF2t9j14RHpyJfh2UgZy6d1jaxOCeZLo/X3CKz7qJGtfLcy3vF5yqxTurMRBFWesmvm4QcdSL6plMYb8Ak5xUhIDOrOijh/XrwfrAuYlpgIiWtHt1ZXo+P3YQ+P+e/P1bEK9QsGkMoasexiKXaJG367nCXuzCoyK0Ov5oSZ+tGsb9QVRl7KcHhnimqGtmWS2KMq0WHZjZCWbjVqZwEleaULVD/gfkXL1d4QB47o7bohv6FxhOAgfBM74n06u/19faC73SgXQVbcOMYwAtNhnhpSBNnuKU82kujG2EhBJMsRyb4OFoso12zTBCw/fj/Flo8qTHSM9K80Y98yqE/Bd8WOvKy/h5w6MNwdksptx2E/0layTwpIqmRqL4PVPUKAZN6KMGB//pCYzgDqlww==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(376014)(23010399003)(36860700016)(10067099003)(3023799007)(6133799003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nfBCAc90b97tk4bQ9Ej03nxAf8+N4Qh0XuQu/6eCWcvIHTWIuHWYfTA6xL3E0+VLNATMCMaTbdVHtZCQK3aLapgbtrFXAynKFfUvWs1iD3WS9IpNzNC+ppRs4gBPFKE8fe5OTcuMiOBR6L7/6TbvXv+eyqtQsDLM0cKLbw+pbLx8H1BsMqaiHT3ox6G4vl+AVYhqRGOHVYPUcjxm8sP06v9zsKDj2GT6cZPHz73AHu9OGK0gpjxs+NKwTl5jpcZxUIlJMkTfvG2h9JQkbznQ1JryQIiWW6cTkywQcV1hs+1sRLnLzspFMOsny/jLtMWBjHl5LHNFzYFyA2Ukx9kMK8eOfqqVW4QnuxlC36hw5HZ0k77gYPbjR/nWSVmjJF/H3WSK3dN1qnX80OGybnsR01K0M7x4XVxpDtXybT9iGtY8xIz+zDQwWLNL/YWjMQhy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:24.3059 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d6fc9d61-feee-47d8-bf3f-08df5c07ca9c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E20.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9634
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save the ring pointers and record whether the queue is connected to
its pipe. For a switched-out queue, write the saved pointers back to
the MQD. The PFP has already saved its IB preemption state there.

v4: Rename to save_hqd()/restore_hqd() (Timur).
v7: Drop the path that restarted connected queues at the write pointer.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 85a69a08ccb3..8d86f6cc64bc 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -382,6 +382,10 @@ static void gfx_v11_0_update_spm_vmid(struct amdgpu_device *adev, int xcc_id,
 				      struct amdgpu_ring *ring,
 				      unsigned int vmid);
 static void gfx_v11_0_userq_priv_fault_work(struct work_struct *work);
+static bool gfx_v11_0_save_hqd(struct amdgpu_device *adev, u32 doorbell_index,
+			       struct amdgpu_gfx_saved_hqd *hqd);
+static void gfx_v11_0_restore_hqd(struct amdgpu_device *adev, void *m,
+				  const struct amdgpu_gfx_saved_hqd *hqd);
 static void gfx_v11_0_update_perf_clk(struct amdgpu_device *adev,
 				      bool enable);
 static bool gfx_v11_0_set_perfmon_clk_override(struct amdgpu_device *adev,
@@ -1171,6 +1175,8 @@ static const struct amdgpu_gfx_funcs gfx_v11_0_gfx_funcs = {
 	.get_gfx_shadow_info = &gfx_v11_0_get_gfx_shadow_info,
 	.get_hdp_flush_mask = &amdgpu_gfx_get_hdp_flush_mask,
 	.detect_hung_queue = &gfx_v11_0_detect_hung_queue,
+	.save_hqd = &gfx_v11_0_save_hqd,
+	.restore_hqd = &gfx_v11_0_restore_hqd,
 };
 
 static int gfx_v11_0_gpu_early_init(struct amdgpu_device *adev)
@@ -6810,6 +6816,59 @@ static void gfx_v11_0_emit_mem_sync(struct amdgpu_ring *ring)
 	amdgpu_ring_write(ring, gcr_cntl); /* GCR_CNTL */
 }
 
+#define GFX11_HPD_QUEUE_STATE_CONNECTED_MIN	3
+#define GFX11_HPD_QUEUE_STATE_CONNECTED_MAX	15
+
+static bool gfx_v11_0_save_hqd(struct amdgpu_device *adev, u32 doorbell_index,
+			       struct amdgpu_gfx_saved_hqd *hqd)
+{
+	u32 me, pipe, queue, status, state;
+
+	memset(hqd, 0, sizeof(*hqd));
+	hqd->doorbell_index = doorbell_index;
+	if (!gfx_v11_0_detect_hung_queue(adev, doorbell_index, &me, &pipe, &queue))
+		return true;
+
+	amdgpu_gfx_off_ctrl(adev, false);
+	mutex_lock(&adev->srbm_mutex);
+	soc21_grbm_select(adev, me, pipe, queue, 0);
+	hqd->on_hqd = RREG32_SOC15(GC, 0, regCP_GFX_HQD_ACTIVE) &
+		      CP_GFX_HQD_ACTIVE__ACTIVE_MASK;
+	if (!hqd->on_hqd)
+		goto out;
+	hqd->mqd_addr = RREG32_SOC15(GC, 0, regCP_GFX_MQD_BASE_ADDR) |
+			(u64)RREG32_SOC15(GC, 0, regCP_GFX_MQD_BASE_ADDR_HI) << 32;
+	hqd->offset = RREG32_SOC15(GC, 0, regCP_GFX_HQD_OFFSET);
+	hqd->csmd_rptr = RREG32_SOC15(GC, 0, regCP_GFX_HQD_CSMD_RPTR);
+	hqd->wptr = RREG32_SOC15(GC, 0, regCP_GFX_HQD_WPTR) |
+		    (u64)RREG32_SOC15(GC, 0, regCP_GFX_HQD_WPTR_HI) << 32;
+	status = RREG32_SOC15(GC, 0, regCP_GFX_HPD_STATUS0);
+	state = REG_GET_FIELD(status, CP_GFX_HPD_STATUS0, QUEUE_STATE);
+	hqd->connected =
+		state >= GFX11_HPD_QUEUE_STATE_CONNECTED_MIN &&
+		state <= GFX11_HPD_QUEUE_STATE_CONNECTED_MAX &&
+		REG_GET_FIELD(status, CP_GFX_HPD_STATUS0, MAPPED_QUEUE) == queue;
+out:
+	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
+	amdgpu_gfx_off_ctrl(adev, true);
+
+	return true;
+}
+
+static void gfx_v11_0_restore_hqd(struct amdgpu_device *adev, void *m,
+				  const struct amdgpu_gfx_saved_hqd *hqd)
+{
+	struct v11_gfx_mqd *mqd = m;
+
+	/* The switched-out queue's PFP preemption state is already in its MQD. */
+	mqd->cp_gfx_hqd_offset = hqd->offset;
+	mqd->cp_gfx_hqd_csmd_rptr = hqd->csmd_rptr;
+	mqd->cp_gfx_hqd_wptr = lower_32_bits(hqd->wptr);
+	mqd->cp_gfx_hqd_wptr_hi = upper_32_bits(hqd->wptr);
+	mqd->cp_gfx_hqd_active = 0;
+}
+
 static int gfx_v11_0_reset_kgq(struct amdgpu_ring *ring,
 			       unsigned int vmid,
 			       struct amdgpu_fence *timedout_fence)
-- 
2.50.1

