Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673CD606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FIzHc3EW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9A53112591;
	Thu, 17 Dec 2026 06:34:30 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010005.outbound.protection.outlook.com [52.101.61.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE9D41122CE
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RKY7vb53BjW545KahkvAYSHjxpYI3hci4LBiglZSmE+1fjRah26ZJZ0FSCXZE5ij4B9va5awRZ1YgPpoY/MuRmgtBy1r/fi43T/8JtPqxif6EyrVoAMjiwq7DPZNkt5aQmn+vY25gZ9LFpGQYMzFSV/coKpYRQN8NzAKKPMY57tPXlqwk6q8+Kp3twEJIMZolwDlTxYtp37wWN3WR1pJzA3F8afTxyeeF/1wUc7WUAHZMt2E1YUiJE1V9jMyMbC43Zz/yxooSOHEpH5La+g+unVWWmmS0makY6kW109sqnIJY3mXEe2LJoVg3qrHLNogXXlEwHyci/9xS8cdrasBEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z6PGwF7uj6RhPR0SwaLQ6viy+42XKytRNVEdjFx/owI=;
 b=n/QIKqnIhylYe7CmpVkwJcr4fcfVyhpSCdoK4+h9+DwuyfR52df/xIxGOthJjFojrZm+2+Xw+Rg0AJwhw17q+2iq4se1xiGie+CnkbNC8t9e1xsU8kPeMdZA1SpqWvBXzJW7OU9vUzQElha9CROPFyIJvoEvcMyJm463EUuYyEGf0bUC9Pp3J9NNyKjM0Ef4v1nExUsxtVP5I0zuf45sVO/JCZI7HVAxsJpECvcK982GSZwIdU1Yf54LhLgfheomKJLu4sRb/5V0iET01fQoqa1KPbrvRRznrNoVHEdnTz+HLy2ifaCr2Zvq18IOUce3Ry5SFlPfSdpodFXUiXGOHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z6PGwF7uj6RhPR0SwaLQ6viy+42XKytRNVEdjFx/owI=;
 b=FIzHc3EWF7t5n/LUH3qVK+JKIyBEz2AkY3EHQjm/K+yNIItJ9QQXuT3yKPfAaKpijN/6eShnqTYFG3+Msn6XeLe5+TbuWdHG1Tcx+ne7zTMqbuNR2JapcFvYMXIdgMjZOnjV8QKO7YmhOTcTiDibgygxUwUrXBIxz+ggieZ48ww=
Received: from CYXPR03CA0083.namprd03.prod.outlook.com (2603:10b6:930:d3::15)
 by IA4PR12MB156274.namprd12.prod.outlook.com (2603:10b6:207:128::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 06:34:21 +0000
Received: from CY8PEPF0000004F.namprd05.prod.outlook.com
 (2603:10b6:930:d3:cafe::40) by CYXPR03CA0083.outlook.office365.com
 (2603:10b6:930:d3::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY8PEPF0000004F.mail.protection.outlook.com (10.167.247.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:20 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:18 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 22:34:17 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:16 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 05/14] drm/amdgpu/gfx12: save and restore a gfx HQD
Date: Thu, 17 Dec 2026 14:32:55 +0800
Message-ID: <20261217063402.2388301-5-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000004F:EE_|IA4PR12MB156274:EE_
X-MS-Office365-Filtering-Correlation-Id: d7a344ed-e305-4672-30ad-08df5c07c830
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: nm77acKOPBz1rt9NXJp5MWIG+dGSahWIrIXaLGYWU3Qf8pFYZwzaoslK4Fcp3ebE4GDzW2D7ukuZC6p19C4zSV5mf5XVUXhhJMDgeCt5L8a2CpIj+TrN4BF76tCZjy77x79ohPa+ARNQptgiZWtiIfdljEUje3hp7crldZSe9uRsmW0tZdmZXy1na6C4vWP3JNi2Dd/IGK/8OPD1Miu3wCJ8AWU0K8ZO0IlfPsRpTXdJdgUv7P9mc/oo5UR8nHxd6ED1Umy2ttiReaYZqE5JH5L7Xspjg0jMSY69D+J0YCfDtiFHQBzWFPuu7/JMSnc3A6xinjxbA/oh7CgIfszMBbSaPoWEdFvxQJZfEMm3DsKrwcodLNe+DZ0xm/TJdyAOda8nMIkGOG1xZ20F6De40Ag4cOojxpPshaFsYGLMOwTjxif3oWnfkmR3Zj8idQfkA46wJmxt4WnjmXDoIJsG51UTIhMUiHdYWPsNOVhqpOYGgI/HYfOpkoAOw/UZKyp1B4FgduswWWs5FlvjahA1CvqKed+NNmnHcAUGv8eWKALCqffmFj+EGEXKjW7lpbHFJEOeWXY+KXyK0oCfNZh+30UVVmaFgt3g/4w4uR4IFEpFNvDO2XzG1Vd4u728DjouaSdFPI4gkwuoprCDXFENnDF0UOVBECScLLH+pQT2uxeXHa8u9KWlDoqoafzZu0JTAQOuavRGZmj/LIbMU6+hUw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uX3kYtnERaVf4knM3lHVa5fYsDtDYtBZuCSqDfQ6MX4K+4mTkxCmjuOIEOiVvh1UoU14yCLNOHaZgx8yGsAs3a2B0gptwnRpUsIEz9HcQKzPcZDd7Oi1sdp0382LB78Kd7GwssW/olIvNHxIiIdX+0kGNepeiGxZJLlvG3QG4rFcHyzdE9gVNE419W4clhb4bPgD3DXMIh5cbctx2kHHJzuOR68mz+FCsJNgu+fbarPd4Cxnts/Z13UWFtpWl+E2tSOrReC7OedfQnzTgAiMuOBficIkhTJCpMs1V6Sb+TlCep4BIz+bKXgYqB7hT3iLFoKhHv3XOn31hVdesWdWsYYYGk2o2WShThT/65uuSploZQGLI1xXZjXAK8p+AHlHFuYeYNzVP5svaeex+kAgIEWNzWypMCxp2TC9wm+orzwdSTHKHWigWIbpg8GRViai
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:20.2163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d7a344ed-e305-4672-30ad-08df5c07c830
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000004F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB156274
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
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 51bd700c9880..bba1b3493c6e 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -274,6 +274,10 @@ static void gfx_v12_0_set_imu_funcs(struct amdgpu_device *adev);
 static int gfx_v12_0_get_cu_info(struct amdgpu_device *adev,
 				 struct amdgpu_cu_info *cu_info);
 static uint64_t gfx_v12_0_get_gpu_clock_counter(struct amdgpu_device *adev);
+static bool gfx_v12_0_save_hqd(struct amdgpu_device *adev, u32 doorbell_index,
+			       struct amdgpu_gfx_saved_hqd *hqd);
+static void gfx_v12_0_restore_hqd(struct amdgpu_device *adev, void *m,
+				  const struct amdgpu_gfx_saved_hqd *hqd);
 static void gfx_v12_0_select_se_sh(struct amdgpu_device *adev, u32 se_num,
 				   u32 sh_num, u32 instance, int xcc_id);
 static u32 gfx_v12_0_get_wgp_active_bitmap_per_sh(struct amdgpu_device *adev);
@@ -967,6 +971,8 @@ static const struct amdgpu_gfx_funcs gfx_v12_0_gfx_funcs = {
 	.set_perfmon_clk_override = &gfx_v12_0_set_perfmon_clk_override,
 	.get_gfx_shadow_info = &gfx_v12_0_get_gfx_shadow_info,
 	.get_hdp_flush_mask = &amdgpu_gfx_get_hdp_flush_mask,
+	.save_hqd = &gfx_v12_0_save_hqd,
+	.restore_hqd = &gfx_v12_0_restore_hqd,
 };
 
 static int gfx_v12_0_gpu_early_init(struct amdgpu_device *adev)
@@ -3876,6 +3882,59 @@ static int gfx_v12_0_wait_for_idle(struct amdgpu_ip_block *ip_block)
 	return -ETIMEDOUT;
 }
 
+#define GFX12_HPD_QUEUE_STATE_CONNECTED_MIN	3
+#define GFX12_HPD_QUEUE_STATE_CONNECTED_MAX	15
+
+static bool gfx_v12_0_save_hqd(struct amdgpu_device *adev, u32 doorbell_index,
+			       struct amdgpu_gfx_saved_hqd *hqd)
+{
+	u32 me, pipe, queue, status, state;
+
+	memset(hqd, 0, sizeof(*hqd));
+	hqd->doorbell_index = doorbell_index;
+	if (!gfx_v12_0_detect_hung_queue(adev, doorbell_index, &me, &pipe, &queue))
+		return true;
+
+	amdgpu_gfx_off_ctrl(adev, false);
+	mutex_lock(&adev->srbm_mutex);
+	soc24_grbm_select(adev, me, pipe, queue, 0);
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
+		state >= GFX12_HPD_QUEUE_STATE_CONNECTED_MIN &&
+		state <= GFX12_HPD_QUEUE_STATE_CONNECTED_MAX &&
+		REG_GET_FIELD(status, CP_GFX_HPD_STATUS0, MAPPED_QUEUE) == queue;
+out:
+	soc24_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
+	amdgpu_gfx_off_ctrl(adev, true);
+
+	return true;
+}
+
+static void gfx_v12_0_restore_hqd(struct amdgpu_device *adev, void *m,
+				  const struct amdgpu_gfx_saved_hqd *hqd)
+{
+	struct v12_gfx_mqd *mqd = m;
+
+	/* The switched-out queue's PFP preemption state is already in its MQD. */
+	mqd->cp_gfx_hqd_offset = hqd->offset;
+	mqd->cp_gfx_hqd_csmd_rptr = hqd->csmd_rptr;
+	mqd->cp_gfx_hqd_wptr = lower_32_bits(hqd->wptr);
+	mqd->cp_gfx_hqd_wptr_hi = upper_32_bits(hqd->wptr);
+	mqd->cp_gfx_hqd_active = 0;
+}
+
 static uint64_t gfx_v12_0_get_gpu_clock_counter(struct amdgpu_device *adev)
 {
 	uint64_t clock = 0;
-- 
2.50.1

