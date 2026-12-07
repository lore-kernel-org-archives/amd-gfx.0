Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DBB606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aJELo7sA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABB8D10F19B;
	Mon,  7 Dec 2026 10:24:42 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010045.outbound.protection.outlook.com [52.101.85.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE06810F19D
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:24:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ARr+GOiyiOUg3mHVQ2UIQPysq/7ZBxXosyeV23eJo+6u0TJE/RAglp2W6XSpKUkqim4gLD5o49NmzLBW8BOqPignocXV+a5bsJnYkXjXMPbWItyC5t0/qaJZZgO7PNxdflFrjbUPYubEYnoGZegOxGXbXCEBSWX7XVykivI3yQ+mLUy4QDn0LCJbcLC3u8BZN7hI69rzbdPoICjWQnjMVTi8zaXldbFfT9it83fnnwg3PO78R4uB2u8bGKxKml9s3OGhzKb33lyTwS5sZ70N8Zxie9wgDxZy/StXGt/G8AwmhT8lbgE0+JhevLqgFHnu31XyfbutfVONr/O3xzzuYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LYJk+CeSiaWAhncKUMk5NMgHruY0k6Kx3NZVjih20Sc=;
 b=vllYHoENsP/UQwpMvs7GWbMHvD+FYDaiuLdyvJjpyHG9N91JCkkWLA8mMoHuACSwlv0LuadPEDNb/xHdL4uOa9dnmmm0Ks/0qOM3dqqFc++GTvW4KFBYoZK6NwAm4vVAtTzoarzHRrnPWiTUC3upk3l4ZXq3oA29ST7aoVuCbRbVOxqdpp0Wlb4IMeTjupWqHF7REDEf9CgFJD/sDpUHsI7vvPK5p1yeIACM19g/BU5oySBtnnJ1hiJPPt/Tba+rkFHoMsF8abz/5IpcUs+XEwcRskD1rCrmeHoTrUn1087gwDkVI485VTp8Gn9RvJasl7+Gkvo+/3PC7oxiA9jEVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LYJk+CeSiaWAhncKUMk5NMgHruY0k6Kx3NZVjih20Sc=;
 b=aJELo7sAoirsfDq2jyFl1gObV+Bs2jINlU5Hu2RVYJh1VO6CER4d8dtTl7gNHEB9MUqyJALUDMZfQWAPSk3T92FuYW0DruoKazyVRDi2h1KvVmMok/aYYKc9dt1IK/i4bHfNhbOXX6pG1avc9ZF4aHWgyvlnOlvGbjXJgGeMEvE=
Received: from DM6PR02CA0189.namprd02.prod.outlook.com (2603:10b6:5:177::14)
 by DS6PR12MB303132.namprd12.prod.outlook.com (2603:10b6:8:49b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:24:32 +0000
Received: from CY8PEPF0000005B.namprd21.prod.outlook.com
 (2603:10b6:5:177:cafe::29) by DM6PR02CA0189.outlook.office365.com
 (2603:10b6:5:177::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:24:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005B.mail.protection.outlook.com (10.167.247.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:24:31 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:29 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:24:28 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 53/69] drm/amd/sriov: add FFBM WGR
 suspend/resume
Date: Mon, 7 Dec 2026 18:24:27 +0800
Message-ID: <b94779acc1da8e14fe9d8b0512e63022cd280950.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005B:EE_|DS6PR12MB303132:EE_
X-MS-Office365-Filtering-Correlation-Id: 8be062af-de91-4d4c-3134-08df544c485f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: BrdXye3mmAw55d21AuUqVRrlj3ZFHJE0kUrlcZM7+N2eLnJPMvKGCxesJjHkx2PgyACX6AaJlTRvXiPHcLLvDTeaYoHlsomgIgkhZzEwtG/7UfisaEihDiCZZU0s87imKBOnzrcg3x3tW8vPpvzm1BdTHOI9wR1MrxKGnzBAWO0MGxYR4yLukAK4uaqFlCIW1Due74KOV5cdyLw1MLqr35stJJFmeVaslYusXmWKjqeFejdn6wpBp2i3VgWaNrzkT4q1qM+ThRDUtEdnBH6D1LuTE1qAyerbwiN81QKTt3wqBh29sfqO4Knc1im5e6QkXX2hIJIu0Een+9ZfmTipA0fko8s7lz8WOlzg0wrOuWZcKg8wQvV/Nhp+jEzNJjoh12J8d/rOl+GiWBhErHsIhYKfMci1np23wimpI6E5q+qROSquh7hjBSr6i4190xUXU/P6pe2oUvyfVpUMQGvGqLteK8TkPtOzczRrsWInEUVeq3KWFIH8AHcy+dUVU4hYiWqTT2OJ8vgBkwCsqDVW6H2+Bfkp/m5eFPJVK79oWOYYzYCahSEzCNy2yQkjRXjFz3IzhiOT0p8zliHmc08SaPIS8qtn9ZdSUs9P0Jy6up91ehJ+jjW0EGeSgYDkh/trthPsd9UW/B4FhvHDPP3+UtQ0TMiqh4PQtldGHOY03SB5fTLK7du1OFhnwPNGnG8FZ9AeyxWCFsAEQZe54jjCAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /9G+NyN/HDNoNrwfPkdTldZCqoxCv01iJwU7LYLXZc/uV6mV6k4T6z9zBlOOSS9ONaI0qwpORsntwb/OAzRoCw95HBPW/OX/gTPWV3fQcJnmHzX9HCkpZ28UvdVeGUQcIkBdDkUYRfffBkBv18QozOVI/9lcjZMvOJnFw6VjObWD/+79l2TZhVFixTOhQbVC51aR+DJfe0vPGUkqVMkAT30aSQeAydMLOZlZ8LQxlDj3PBQ7/i/2TtdV/h3xUw9cVVMv5KJHtABt2PwuOY2bR8Fepe09DxsxuLfG6tMXaApSQ9NQwEE33aRQPhc8SR57mE4L/sVakNMfiOaD3WWgg/ZAfc28al4ZWOiv1six8MYYiwyrV94oeBHRoTmUakdYqa4QKez/9Sv35DPJ2MiRArn+WvPb5oW2dN+3MOD6VwilMRc7SQZAPN6Q35Ixy43a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:24:31.7456 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8be062af-de91-4d4c-3134-08df544c485f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB303132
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

Replay FFBM through hw_fini and hw_init across whole-GPU reset, and
clear the live map before firmware init runs again.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_ffbm.c | 41 ++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_ffbm.c b/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
index 6cf597deed34..7ed05875afdd 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_ffbm.c
@@ -127,16 +127,15 @@ static int sriov_ffbm_hw_init(struct amdgpu_device *adev)
 
 	mutex_lock(&ffbm->lock);
 	if (!ffbm->sw_init) {
-		r = -EINVAL;
-		goto out_unlock;
+		mutex_unlock(&ffbm->lock);
+		return -EINVAL;
 	}
 
-out_unlock:
+	if (ffbm->vf_mapped)
+		bitmap_zero(ffbm->vf_mapped, ffbm->num_vfs);
+	ffbm->map_count = 0;
 	mutex_unlock(&ffbm->lock);
 
-	if (r)
-		return r;
-
 	if (!adev->psp.iovm_enabled)
 		return 0;
 
@@ -164,6 +163,21 @@ static int sriov_ffbm_hw_init(struct amdgpu_device *adev)
 	return r;
 }
 
+static void sriov_ffbm_unmap_all_vfs(struct amdgpu_device *adev)
+{
+	struct sriov_ffbm *ffbm = &adev->sriov->ffbm;
+	unsigned int i;
+
+	if (!ffbm->vf_mapped)
+		return;
+
+	for (i = 0; i < ffbm->num_vfs; i++) {
+		if (!test_bit(i, ffbm->vf_mapped))
+			continue;
+		sriov_ffbm_unmap_vf(adev, i);
+	}
+}
+
 static int sriov_ffbm_hw_fini(struct amdgpu_device *adev)
 {
 	struct sriov_ffbm *ffbm = &adev->sriov->ffbm;
@@ -171,6 +185,9 @@ static int sriov_ffbm_hw_fini(struct amdgpu_device *adev)
 	if (!ffbm->sw_init)
 		return 0;
 
+	if (sriov_ffbm_ready(adev))
+		sriov_ffbm_unmap_all_vfs(adev);
+
 	mutex_lock(&ffbm->lock);
 	ffbm->resources_ready = false;
 	ffbm->hw_init = false;
@@ -350,10 +367,22 @@ int sriov_ffbm_get_vf_fb_mapping_list(struct amdgpu_device *adev,
 	return sriov_iovm_drv_ffbm_query_vf_mappings(adev, vf_idx, list);
 }
 
+static int sriov_ffbm_suspend(struct amdgpu_device *adev)
+{
+	return sriov_ffbm_hw_fini(adev);
+}
+
+static int sriov_ffbm_resume(struct amdgpu_device *adev)
+{
+	return sriov_ffbm_hw_init(adev);
+}
+
 const struct sriov_init_func sriov_ffbm_func = {
 	.name = "ffbm",
 	.sw_init = sriov_ffbm_sw_init,
 	.sw_fini = sriov_ffbm_sw_fini,
 	.hw_init = sriov_ffbm_hw_init,
 	.hw_fini = sriov_ffbm_hw_fini,
+	.suspend = sriov_ffbm_suspend,
+	.resume = sriov_ffbm_resume,
 };
-- 
2.34.1

