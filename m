Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA250606A684
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E55+IELM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43EBD10F588;
	Mon,  7 Dec 2026 18:13:37 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013013.outbound.protection.outlook.com
 [40.93.196.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CA7A10F588
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:13:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C23PGtMQ1chDttSLPMUyaipiQe7btvt2grc6lly8SP3IROLOo4WZHYHGG3QNWUBMVxYZZfyspvGRb7/gnq2hdMByY+mhbwCnV/pXIQ20ekDt+SYICjwotp1WuG2cGJeeZPCo+e5cdqM/Up7DnU1QjnnNNg3W+8llLDPbDIKo/QNn7n8Be+IVhcqLn1p2eBD3BVwsiXGCm+lNaVC+t1kvyRVkIpWpFA05WhhAN2a1ZpGUu18v7NLEJoG+jfQsKP2+kCf5zAimd9LiN5nl+Gk81v+3e+X5Xa0lxur0mAKLTwLmnQZzbirWHRUXrbj6gU/IlXSyU3hgKFlCNuJdL9hidA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=exxBvDUogBTIcTly2clzlTdF8WPTU/Rng4Cxivb5TOE=;
 b=fMG6erOqjtqrKXRt1C0wNl6rd54nGH7wv8STdHriw9S4KXSumujF7443uBxiQuCEv/igRukXSfOVhal7h2AVvTkcKjE88dxOITlMQBbnzdzf3mYBMRQrIgLUi6EZ76lMVR33q/B3LDopSENAG6pq8mfi+isqNLpBczt6V1AgIs/xuYxooJfXA0on3tmjMM32bkNGClOnbeBWqz0ws+n3bTOdTghDRMj2VslQ3Ir3aOizS/27cjKJ/tsJiHyxxTMqQmgym6yDFfkfE+M7hhF0KAqI0QKj7kXsv9g6GdjSrd30x6UqHExC1+ftZNv/jyhuiWKugyMJIUWd5OuqSXKeqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=exxBvDUogBTIcTly2clzlTdF8WPTU/Rng4Cxivb5TOE=;
 b=E55+IELME3JUmu5ykKr5m1rlpWugENt/UhgmpxuINd0+fNMRrSCYe9a0zqPLH/0F4JXNwi7DZZqB5GuTGxErkp0xLiPJBxA98Qoy8rPcMI4M2B0GTjlsAqQ9sxXmZdknH1/3ute1PuYRX5sc6Hr2iOvwx5xDs5Wf/2LboddRhkg=
Received: from CY5PR15CA0042.namprd15.prod.outlook.com (2603:10b6:930:1b::26)
 by DS7PR12MB6312.namprd12.prod.outlook.com (2603:10b6:8:93::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 18:13:27 +0000
Received: from CY8PEPF0000005D.namprd21.prod.outlook.com
 (2603:10b6:930:1b:cafe::52) by CY5PR15CA0042.outlook.office365.com
 (2603:10b6:930:1b::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:13:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005D.mail.protection.outlook.com (10.167.247.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:13:26 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:25 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:25 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:13:25 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v3 1/4] drm/amdgpu: restore state when runtime suspend fails
Date: Mon, 7 Dec 2026 13:13:16 -0500
Message-ID: <20261207181319.4089368-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207181319.4089368-1-James.Zhu@amd.com>
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005D:EE_|DS7PR12MB6312:EE_
X-MS-Office365-Filtering-Correlation-Id: ca10b0c4-3fe8-4448-b558-08df548dc9da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: lTAT1pvVYNt4jCAdS0Je+iGU0EILY4RIbNIojGim+KK4cr3A/Edx7SnGKbAumbrQdAEhcthvcbRdQDXLsCtq74DalStVKG9vLaqsH8+vRnXiqGJusw70LNCZHf+C5/TBQ0nqVw9tsJrdQ8PECWU6+3MQkHF4ZBnINLC8LMnci5GKwFP77heHJXq44R7SY4WmZLPgP4FppRdPrf1AvBY/mNijqu9xbDZ6C2Bl5WpAdwk+EP4ul3fEWF8mlp7An0AgDKYbvLMNNxF1MMW7/BhrB9IrT4P5912MhMylKD6MfCJRaosWaVAhfxjbB5TUyn4pAMTIHF6hoQ/sC8ZTM6y9D53N+DwBFevzKRrp7J4si7YsvqVacq9jtt8Ewt6kbe2poPyDSm88Olz7Oo2UmcfsqbK57GPJqtN4RO4L0Xl4RU9dA0Mx3X1g7iYHOvjsX+hhBNZClupzin+zc5xuv3A2UBFSE7DsebP8TtMQWChnkeJJBIUnkyxkO/nCoMndWvtrQ9FJoN7lzuzUdfrtzWvMtoFJsMZpuwASpbnMP7Wi2Xtkvsi9d6HzBJPLT6uT4EENYXr15e2OIndKnf/bMWMWcbNVfu7Q455yURIy0OdfZ2vGi6t2ACddbpYFrsrR7wq44c3CmgF2aYX1RywKwC4uxs2uRRUCqKutdRB8vp0HJ2TVdtlUrlJEIgDiYO4JOsAaGJXC8/NP65KlhVtIaBrQmw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jCVETYq2SjnKC722In3aoOvU+dRmAJlj8u4P8QKG7V42GPJcrPOdgQZKWRXeYB1K0m3uMupeYyWFtisR27QjspdP0lCjEo8pe39EljQHa3erlFjhLgkUHmZwu8R7E0TuETdTTOOVqhVv4MD/QnEVpe51jKMxpm+cYzZjm8OsVbyNtgq9oLAWifozIprwqfGu/tKL/qVilQmqQYvrtsUt4xgd+GC3FhG+e/2rUAVgabf170AN7k9WTTL+6wwUCexuicxH7KRt6lrlkzZny0RQ3ArX+stxJlqku46Q1w2zayYTxLfzE2hmAp22r/lrxNPSXYWus287y1YBGnsRgflI4Zio7wHW9HKiso84mI75ON5vl+4knZaU8sAmAxWDVMWzhk5SucEzETGm1kXEKnkCV2qTxj4/7zGOdLjQT3Lr66OcUEEAgMGzSCYAsu7JkT8T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:13:26.2694 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ca10b0c4-3fe8-4448-b558-08df548dc9da
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6312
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

amdgpu_pmops_runtime_suspend() sets in_runpm, on BOCO mp1_state and on
PX switch_power_state before it calls amdgpu_device_prepare() and
amdgpu_device_suspend(). When prepare fails it returns without undoing
any of them. When suspend fails it undoes in_runpm and mp1_state but
leaves switch_power_state at DRM_SWITCH_POWER_CHANGING.

The device stays active in both cases. With in_runpm left set, later
checks of in_runpm, including the ones made during system suspend and
resume, take the runtime PM path. The next patch relies on in_runpm to
tell a system resume from a runtime resume. With switch_power_state
left at DRM_SWITCH_POWER_CHANGING, drm_open_helper() rejects every open
of the device with -EINVAL.

Handle both failures the same way and restore all three.

v2: also restore switch_power_state on PX (sashiko-bot)

Fixes: 5095d5418193 ("drm/amd: Evict resources during PM ops prepare() callback")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 2a8614269984..c6490476cdc5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2917,11 +2917,12 @@ static int amdgpu_pmops_runtime_suspend(struct device *dev)
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 
 	ret = amdgpu_device_prepare(drm_dev);
-	if (ret)
-		return ret;
-	ret = amdgpu_device_suspend(drm_dev, false);
+	if (!ret)
+		ret = amdgpu_device_suspend(drm_dev, false);
 	if (ret) {
 		adev->in_runpm = false;
+		if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
+			drm_dev->switch_power_state = DRM_SWITCH_POWER_ON;
 		if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO)
 			adev->mp1_state = PP_MP1_STATE_NONE;
 		return ret;
-- 
2.56.1

