Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12C2606A339
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 06:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VzyAGAIc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E10D10E14E;
	Fri, 25 Dec 2026 06:56:43 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012008.outbound.protection.outlook.com [52.101.48.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 798FE10E14E
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 06:56:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a/6kFqKiiuTZbQYqiGismarPDgs5wntEFsRakdQkSqqQsNCQ3MD7z2TYnA7df7hNB1dEoAYovmEiTXBYvIlLBSXbh1xeNm+cFtEG07teF1gvz9J7Qbx2XF08rtziD5If1S45WNzCCBPk8YkAKQbnCjT3IsH20Zal5JpwZvIzShZDKKo1PjFQuwXspF7oTJ1wdlvdvz0toxtwVvTbRgvacL+Y622gDWBZAaUzneifNKci7eg2p3LYqL2mVpMo8hQX2dUrMDuh0KOCg5EWUvbW1XMyt0gc0+xSoOSnt/DQvmkeRoWQ4LaXkEOHdFv7tG0067o54HRt0amcM15PS0RXkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tXzio8LfujYrOIHoL4wjp2waKfM55IbTcbl3+wPyRVE=;
 b=qRpuhMLJ06tef/7TTmFixOeWyczzrOBhc89ypvstAr+0RlBeT1W/nwc2zH7py338g+dp5fTougs2Y+plrmkOLvzqxfLyTZl/PPCWJsylGinOg7Sy3lGAANLyZ51lZz1ebzG30xa6usSPoVMhnFY8Njvn2Ykkfz+y4FuAbSN1SYAVJmSRTXUl5u8Q7mEIKuPDKZOh1tHZIJPECv3zTYQq2fnDt3qosZL+KR4ecobtqY7WpCknMiJL7CusZtJa79SaNrdCs996fuKRTIiQuyfjX8gskiYAyK/UVLDhKb2AQXAqF63JnuJem6YtmQMHAxGrKa+vkF9aSUOm01V1ZEgtaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tXzio8LfujYrOIHoL4wjp2waKfM55IbTcbl3+wPyRVE=;
 b=VzyAGAIcQCTxs+f00I/L8v5c0J2rxLkW+TwpI9EL7FC6FY55pqEpI8hP8CaDI88+sAWXC0cUbW4lvN6HUdUc0wBLniAjTNJh/kmg4B8XX9D7XPvnQz2/7Gr4pGdPPokmfDXRPBSw4DADwVDhmT97uMOeVO7W52IW7zOWjVNkxzg=
Received: from PH7P221CA0011.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:32a::25)
 by CH3PR12MB8188.namprd12.prod.outlook.com (2603:10b6:610:120::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 06:56:31 +0000
Received: from MW3PEPF00001653.namprd21.prod.outlook.com
 (2603:10b6:510:32a:cafe::28) by PH7P221CA0011.outlook.office365.com
 (2603:10b6:510:32a::25) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend
 Transport; Fri, 25 Dec 2026 06:56:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001653.mail.protection.outlook.com (10.167.249.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Fri, 25 Dec 2026 06:56:30 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:56:29 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 22:56:29 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:56:22 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, <Huazeng.Li@amd.com>
Subject: [PATCH 1/2] drm/amdgpu: realign the MES and KIQ ring fences after IP
 suspend on reset
Date: Fri, 25 Dec 2026 14:56:16 +0800
Message-ID: <20261225065622.1849549-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001653:EE_|CH3PR12MB8188:EE_
X-MS-Office365-Filtering-Correlation-Id: 733205f0-09e9-45f5-9c30-08df6254346e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|376014|261223233116899003|1800799024|56012099006|11063799006|6133799003|18002099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: W4moe7y91wZIUSANFpKDm8WfY/119SZ3uah3WcD9OttKZUXWSEH5dAGk7qiCLA/qikyQG6iKqo/OY+qq4F8DAeAEMjITAK8Y4J+0hJbBPCQTu4fbclsqRcqabMzeWbILO5jlpzEGrdovDlgZWIJCxdaMdO8ysTVAbRUmn6Pmcx5QFMAxlhdk1M6GtS63jsUvUi+pBYEYZN7Q95B0YFrISiVdEn88lRUWUBZNAf5PC56t44d6Az0q/NSE6vob8FfNEUrlQNJ8l9ERWKeEpjVB1kwIDZbabUenDPYxv0GygeBYpGvgkqK7CiDjpqcU6FAn66gJRH630895g/gDrOdSExp0myTpd3j3TYxN19lLYVrw9FbGUEDduSMaUKH+8ah/SQQiegFqWvAt3Xk3xG7CT9Y21pfE1jrhGqlfFVk8Spp6c7CVPf4xaTmw5C+Nc0XeOX3btzRCWHTKZfk5yM1YqZ8EzT7IuUwT28w6oiwe9hflRpn6zGx2zmfMAnXOIu4v/FtP8ZQwLY5r6MvifzOdhVM4pyzJa2gVhdy5mAxuNZZLMM8cPfQFLnFEGz56gm8K66b+lFGYj2jo7rTPThQq+bIyF38QoAycGjN9hVvPxIdtuEnAH/Nt3slrCPkXarEAoFkI9+B7pFVaG2FJs5q4U3+xpMJ0RZD/UUp6k8bDVKYFY9avqPa/w4EPgHQCZR6WmFNh0T1B8/pTeHjI751Uhw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(376014)(261223233116899003)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ckdArjyxYraqzd6Km11075cxJ9v+nWzFWEPpgdK9uW4aRMy7YrNOFArjQ44ZIPEOXOmp3ILvvE9NEBVUh9kG9CXHAJUhOfn1k3hoI9sx2vNK898M7bQXZX4Yg9xb2QSeOUQ2/Juys1OKFx+q9BI1XzIZ1GiwdwyGWmcMZDSDyw5We4HNVtHAGKqTOqfvo5XRIcls1RZFkAMXE5m1/Ks8+CxrSRRUqKB2Mev7pX4zQEP57acvVpETaEqNX+CTDKBZ360a3Sz2A6/x3zh467QMwgsMuE7dN+uhYjDmCwEVnNkt5qTMqooivGHNOP5xBf+8/d2TVSBgIcuSH1/ZxsjN1OxaUrz4PtQsbbWvY5vRp7j0Egh4itnjGojBPi2sCOoTucuBQ16ktCG6VfnIDyWYeL2ZMI+AnVKJk/Me/cqR94HyYlZuX8RwCl0ndgpTiEH7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:56:30.5008 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 733205f0-09e9-45f5-9c30-08df6254346e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001653.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8188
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MES/KIQ polling fences are force completed before
amdgpu_device_ip_suspend(). If MES is hung, the packets sent during the
suspend (KCQ/KGQ unmap, shader debugger flush, ...) time out and leak
fence seqs again. After 15 leaks the MES ring reports "ring buffer is
full", and since the hw fence value lives in wb memory it survives the
MODE1 reset, so the resume fails:

  amdgpu: MES ring buffer is full.
  amdgpu: resume of IP block <gfx_v11_0> failed -110

Realign the MES and KIQ fences again after the suspend, without the
sched.ready check (suspend cleared it), using a helper shared with the
existing realignment.

Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Huazeng.Li@amd.com
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 63 ++++++++++++++--------
 1 file changed, 40 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764..cfb3e5f42861 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5169,6 +5169,34 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
 	return ret;
 }
 
+/*
+ * Realign the polling fences of the MES and KIQ rings (one per XCC) with
+ * their sync_seq. Their hw fence value lives in wb memory and survives the
+ * ASIC reset, so seqs leaked by timed out packets would make the first
+ * post-reset submission poll forever on a stale seq.
+ */
+static void amdgpu_device_realign_polling_fences(struct amdgpu_device *adev,
+						 struct dma_fence *fence,
+						 bool need_ready)
+{
+	struct amdgpu_ring *ring;
+	int i;
+
+	for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
+		ring = &adev->mes.ring[i];
+		if (ring->fence_drv.initialized &&
+		    (!need_ready || ring->sched.ready))
+			amdgpu_fence_driver_force_completion(ring, fence);
+	}
+
+	for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
+		ring = &adev->gfx.kiq[i].ring;
+		if (ring->fence_drv.initialized &&
+		    (!need_ready || ring->sched.ready))
+			amdgpu_fence_driver_force_completion(ring, fence);
+	}
+}
+
 int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 				 struct amdgpu_reset_context *reset_context)
 {
@@ -5202,29 +5230,10 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 	}
 
 	/*
-	 * MES scheduler rings have no drm scheduler, so they are missed by the
-	 * loop above. Realign their polling fence too (one per XCC), otherwise the
-	 * first post-reset submission polls forever on a stale seq. sched.ready is
-	 * only set while the driver owns the ring.
+	 * MES and KIQ rings have no drm scheduler, so they are missed by the
+	 * loop above. sched.ready is only set while the driver owns the ring.
 	 */
-	for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
-		struct amdgpu_ring *mes_ring = &adev->mes.ring[i];
-
-		if (mes_ring->fence_drv.initialized && mes_ring->sched.ready)
-			amdgpu_fence_driver_force_completion(mes_ring, fence);
-	}
-
-	/*
-	 * KIQ rings are polling-fence/no_scheduler like MES, so realign their
-	 * fence too (one ring per XCC), otherwise the first post-reset KIQ
-	 * submission polls forever on a stale seq.
-	 */
-	for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
-		struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[i].ring;
-
-		if (kiq_ring->fence_drv.initialized && kiq_ring->sched.ready)
-			amdgpu_fence_driver_force_completion(kiq_ring, fence);
-	}
+	amdgpu_device_realign_polling_fences(adev, fence, true);
 
 	amdgpu_fence_driver_isr_toggle(adev, false);
 
@@ -5249,8 +5258,16 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 			dev_info(tmp_adev->dev, "Dumping IP State Completed\n");
 		}
 
-		if (need_full_reset)
+		if (need_full_reset) {
 			r = amdgpu_device_ip_suspend(adev);
+
+			/*
+			 * If MES is hung, every packet sent while suspending
+			 * times out and leaks a fence seq after the realignment above.
+			 * Realign the MES and KIQ polling fences again.
+			 */
+			amdgpu_device_realign_polling_fences(adev, NULL, false);
+		}
 		if (need_full_reset)
 			set_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
 		else
-- 
2.50.1

