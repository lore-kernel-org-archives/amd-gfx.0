Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C36606A337
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kEIuoo21
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 168FB10F16D;
	Mon,  7 Dec 2026 10:19:09 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012056.outbound.protection.outlook.com [52.101.53.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29B3210F160
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iiY7gl8iVbmo9eTtOeqavETZ8gbqXUf/KSt4/pMsC6s6FraB6gINh8u8A66jxwndluPWGpFDMKPG6mzpYLwuPUGgJlRqsq3YCX2Y0rVoTnzNmKLcS3t6fxQ96uX7sN+/vWh254G88iDa6yrXiH1yHdx1qyKiKdFnsRiidMEQX/mWAi0MzHe87dzeCKJs80WKA7Gl73PS5otpNtuFmUvONMaGSqlxGzhrCwwncFCGo0F3VyanSbqLL6CQPbtxG8XB3QU4qLS9CNiAOtdB51A4IG6ic2xFtRgW9cFFDbROyz1bGFDP0MHYLhP9Mf3HlhWAlLFj2gGwlPHnGEpH3Gh6Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X8zCwn+CxN0QkmQcTVj9JUjq/EYrhN96kLpFuFC15Zs=;
 b=sywwdCDRUdO2WXB8U4/lMeNKYB7NQdc8fSHK1IIoo58e2atj63Ye7KnvA2XdqYwxtAcQSHrabE0lMUXb4ZjZS5wpFMIoLvKi9yzInhnz+/6DMCRamThVe7y3VUU3LZ7XGY5jaXaIzosaXE4vOoExOGiDmQfRyE2JBTiIUBOZ9wvWjRPvAIl4E4wiHa8pxoaqkQA1Uwi53kTMK01R9a51nHM0IjMQm6xnY7dvQufL5GoO0r2QH5ZUTX+7H/0PMsr1p17MZ6Z22RtD10u5dxF5jRQS8WCAiuBWGnsaDI8uHWEOKrKTtlZGsZc7ZW2A1adbCclAc/vm77MP3lGu3dcxVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X8zCwn+CxN0QkmQcTVj9JUjq/EYrhN96kLpFuFC15Zs=;
 b=kEIuoo21cnLPVMUmJAevYCEKMCwpGpIf/y0JYPuztCb7NFWTZWH5MrqoZ2/pj+ufXz4m2HnAMN0dJFZ53R9fJAxaxOFJzvcUPUbHcKbxO82VoGGOqkuDFki+avyEhrz+Y2jVqsibo+MhgzPxyntnDyjr2m19NoMRbVPV8V4nhI4=
Received: from SJ0PR03CA0020.namprd03.prod.outlook.com (2603:10b6:a03:33a::25)
 by SN7PR12MB7811.namprd12.prod.outlook.com (2603:10b6:806:34f::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:59 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:a03:33a:cafe::4b) by SJ0PR03CA0020.outlook.office365.com
 (2603:10b6:a03:33a::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Mon, 7
 Dec 2026 10:18:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:18:59 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:58 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:18:57 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 18/69] drm/amd/sriov: log scheduler events with
 dev_dbg
Date: Mon, 7 Dec 2026 18:18:51 +0800
Message-ID: <17f02ab0a816bfb4bfbe93ec49fcf058290a8ddc.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|SN7PR12MB7811:EE_
X-MS-Office365-Filtering-Correlation-Id: 849c98ea-4e4f-4f0a-c82c-08df544b8229
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261021123027099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: rHrD8q/E1h5Rkxc5mj2NQCmsevLTXkmW4hzisV91eP3RzkwlPsqmhjK1MQA+WsERXSgBeZX4WZJ45/KFxH+rzJ4kIxauiyxMnY7OQJSsjUfIbQM+YO0vGfxsNLBwBLFwTsPWuC4RHr5d2q5ka61fRP7MVUdd7HI4NMUw9qnTJOX4XC69eTXknNecrPycVGCJ07lk4Pw39xN43+q7qg0F4EZ37lQZwlNcZZCUAtpqG6aHlPnDmrGZW7JBL/7GSLV+C9yTvhxpSdJT6p3TZ4CltbiSk7yVJFtklITxf3p1qLvjHVxZ7GRPjokIf6Fcaid07MrNvXg2inPX1FNVF7qO83ce+tQMYaZlBKzy78j+ghPqQRKJ9CMdc9Rot04PXO2Vut1Wp6f+SQsiDaH8FLlj0mW9irGPCV9TPt62y6099knElEGZxGHsxVYF2YNDhAMKrN8saeLzz0HhHHfSFy11Uelr8TQa9HoMDBaK18CpK9v+P+LCGi0AFn5ECj1oJT3ife3CCRVTcTCimuHKcYinkZl0BLV6K2NXVD6fDhB2Zs4tjUk6x0lMyji8WawicNAKgR96U8ZPHAGfMGv2oLBlQ5m+ZgKt+um9G/MPGatWL81vIBDpzUhlrTAEDL9kACxZa2RB0aYUuu+9cLfAjX24RQbjzsTetxx4xqRK0JatbKQw9L3tdRW+gGAO3nJUFZmP
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vgJS6GTnWwq1wlMHJH1mVBlNvo727Publ1QVCtSeeDsZim+g6byWfTXhLVLtkk2BAgxjxU7TWquI+GJ5N2ZvLlQVLNhbSA7cKFkDGdr+p+jJM/sUiMjg4ONxOnB+dr16va5mIYv+uyebKDRbEt3MdZJb7yRPe2ih93iC1KN/s8swppSKSIAcv7PhaHGPwbd48MdyPFiiyBrSIqga1gKX27qy6kYI9AGksCk+ZnUl/FjwXK4KObALccygUNBi+sSzbunMOuTMaR358I8hxzG//ZiMltWgZqW27P+NY7/pZIX5Zs0IvUEhGHumJYAI8ud2k36L2XF8aMxPaqjMJfA/k4E8iuJ3PPTPX0sOOW5UAh0plVFCEi8jzU2N9ll0nWYQVHe9H8afEJHeu7cuFy+RQMOVgaN0c6kO2ozIjNRKld7cJ3uiB0KLjtW5yM5o00ka
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:18:59.1750 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 849c98ea-4e4f-4f0a-c82c-08df544b8229
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7811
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

Record each scheduler event and its result in one debug line when the
event runs. dev_dbg stays quiet unless dynamic debug is enabled.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 810ce1121916..63f3e32471f2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -1148,6 +1148,7 @@ sriov_sched_process_one_event(struct amdgpu_device *adev,
 	const struct sriov_sched_event_desc *desc;
 	sriov_sched_event_process_fn fn;
 	bool in_fa;
+	int stop;
 
 	if (!event || !sriov_sched_vf_idx_valid(sched, event->idx_vf))
 		return -EINVAL;
@@ -1167,7 +1168,10 @@ sriov_sched_process_one_event(struct amdgpu_device *adev,
 	in_fa = sriov_sched_any_share_engine_vf_in_full_access(sched,
 							       event->idx_vf);
 
-	return fn(adev, event, in_fa);
+	stop = fn(adev, event, in_fa);
+	dev_dbg(adev->dev, "SR-IOV event %s vf=%u ret=%d\n",
+		desc->name, event->idx_vf, stop);
+	return stop;
 }
 
 static void sriov_sched_process_event(struct amdgpu_device *adev)
-- 
2.34.1

