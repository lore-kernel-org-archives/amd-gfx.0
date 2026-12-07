Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B65606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qb7r55zZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09BDE10F149;
	Mon,  7 Dec 2026 10:18:04 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010023.outbound.protection.outlook.com [52.101.61.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C359310F149
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:17:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jc29EaRP4zOjRdwMvuqaNIlDPdPS1LWBEds834kw1uRCDQDqQe+bmD4/PL4rzPbyVtuoojrnvafKq/bYaygq1rN2eLnogq+q11CbZj3amD4WwucCwtq7eY0qgeSZMyohyRfkoau1/vtd+85MZ7tz7oX4GXH7R/icmW3ar+IRCnHoT7rxjV95SFgPlMndBzEJlbqc+r+nXc0f8f8xTBW8v4Q97UxIra94hmIA+QA+miZHGNW84/Ng45qPX0bDkKsrjJAFMbbb842ucgxzHGBmLm66HNEy5A+niSXPb7hSH2Pam9d8Zccxf3jTazhTOy26SZVc76gkn8wkU9/HhC0zbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CjeW6I7qzM7WAEuDE7MwJh2fnQVsFoRbSd1P7TS1rNM=;
 b=FlZ6MPhDAGtk7Frq06I0ryOcyvD2FwjsFD6dQ6BI3NsuKh8ktRt838k9Qgam966Y2nT1tDHC2P15z9BB5g5czXHBNmaOyBiuF+WvfoMBZpu8iqlT6b29NlZ4/7W0wa02jlBd9RBHeLhX0HJONDcnUM0PSyCnMNAfYkR9tpgBtvBloEGBkBKhDM/uVFfIlYBmyukvwcOBN6w2e24/hN33IM479Boyb31hOuVTVEseynRnBH+58Ia0zZQmi3QS5vnJteKI7Em5klH6JGmvNEG+VJsciOTwap4j6O+tQgn5aZ+zOoOktk8eZjgCZ+GzuL7H2TFoXfq3E9TZXcmWUbiAhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CjeW6I7qzM7WAEuDE7MwJh2fnQVsFoRbSd1P7TS1rNM=;
 b=Qb7r55zZc0X9NrJ2WydZHmxzIpD7aiovxDnWJMZY51hiCgp+ktLx968N1AwJAVnRqkYCwbMd7DB8V/ouwKODmagt3KRlkMmkfmnaFJj4hCbIouVRMl2ofkPnL1Nahf9s53pLtjZVv9L7+3IBTQc7U1rMPpOUNnH5oLVZoKgZdR0=
Received: from PH7PR13CA0023.namprd13.prod.outlook.com (2603:10b6:510:174::23)
 by DM6PR12MB4481.namprd12.prod.outlook.com (2603:10b6:5:2af::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:17:55 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:510:174:cafe::87) by PH7PR13CA0023.outlook.office365.com
 (2603:10b6:510:174::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:17:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH5PEPF0000002F.mail.protection.outlook.com (10.167.243.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:17:54 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:53 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:17:52 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 12/69] drm/amd/sriov: correct VPE idle work
Date: Mon, 7 Dec 2026 18:17:46 +0800
Message-ID: <317e093df697ed627a597320f704b3e6733d0bfc.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|DM6PR12MB4481:EE_
X-MS-Office365-Filtering-Correlation-Id: eab608fa-87dd-4b89-4bbf-08df544b5b90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|261102123227099003|10067099003|56012099006|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261009221227099003|261009223327099003|261009221727099003|261009220027099003|261028144727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: v1TGRJjsb+3HHQlZ03f99YQueQ+0QZDpK67a+TSRqFfuEHHpqkALSeDSQ4irzTTPJUsAzyvc3yr3XfjFPfrHqGNXu6wVgcTk51AFWVqk1cmBj4gvKGPwPxEGUss7MoL/ZMQPk09B3w5G9KhZZB/OUYWWiEGH3UqXFu21buFMAE3eoOw8qADxxhtbBd7vQ2TKkJkTG2M8N4crp+l1zGqMW/dcMVYxzB9fv5KE67MTgNKLbnA4lX2NDDvJ/mFDeTAA1A+8DXHw7iVQ1uZzkm99WcGd2JL7EiqMPx6P1k8d+U6jpYwRtykJiQSnKRpS7tlBJFObkgrlfVZRM8bEgnhH+Uj6AB+w2n+q31Rgglt1NxGbivLzh+bVU2ZkBu4Y+VPjTi27OtsQzOG2o8jQFlMdjNpMXuS1B0Z900tv6P4ZYCQnBCSfKJ6AFrNSIPXsVf1L1vdrCics5R1/Efnpg7eqEpC0l1TS7JTkdbWTTgIkJpr4pwqulgtiVOA35e+dfZeKw3VeDO7VVJdvLajnUeVZM7o4322/DC/pU1Ib+XXMDXN5SpvhDTrEyy3GmSR1XMczxet/EMzjQYD+/kS2v4Dc+pku32f1teZEskhz3DsVa5xJJVmAeRnVJSrPnkgsqpjfLhFsD3ZDqPlaAICx15BNPnK2sKj9XOTyEnwCeT9MHuDpyMC1qmBziDZuWabdqxKO13vo6GygvTyjEQ3wRFIRqA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009221727099003)(261009220027099003)(261028144727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GKtjvLIPE8Aj1G2/ET4tMLbYnvYx7B3RPYC5GzP6YynBO9LMr2X5v/xJrfb68QBNiUOMR3KIxlx+kGwz6plIlEymQb2kChbO7leIRVIHmY7KLZJAddrxjCoD+GC3rml4w01I+L9GoE6acCMhj/n9n7klmoFOWitxiiBtD4pQYcUSnBjO+xuow7p+TsZJEPX7uzEfqd6Q/jE3vKIbh/azZk3vDVhvndUSVrarStyTcsTaAG3kyLLDR70BvviHYfp5/IhyjCPdH43zp23/+G5BHLcJztpGfznKobhvoUztD8bJ40KWO6u795k1ADi32fSAm1Rckb6J8tg4okdsRAYWV5NfgLbfwv27iO/sGI4Bu+k5KBllvrHk7yQ+GwldFATXQqmphjD2heEEip7nYaXypzUdo2RFBv3Gb6Tr8aaDTdj6NG52uqnawoFBDShBxE0v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:17:54.4144 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eab608fa-87dd-4b89-4bbf-08df544b5b90
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4481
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

On unload, VPE's idle work can still run after shutdown starts. It
reads the ring and may powergate VPE, then queues itself again. Skip
the handler once adev->shutdown is set, and cancel the work in sw_fini
before the ring and firmware are freed.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
index f6adbc1906fd..ad663c9accbc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
@@ -358,6 +358,9 @@ static void vpe_idle_work_handler(struct work_struct *work)
 		container_of(work, struct amdgpu_device, vpe.idle_work.work);
 	unsigned int fences = 0;
 
+	if (adev->shutdown)
+		return;
+
 	fences += amdgpu_fence_count_emitted(&adev->vpe.ring);
 	if (fences)
 		goto reschedule;
@@ -369,7 +372,8 @@ static void vpe_idle_work_handler(struct work_struct *work)
 	return;
 
 reschedule:
-	schedule_delayed_work(&adev->vpe.idle_work, VPE_IDLE_TIMEOUT);
+	if (!adev->shutdown)
+		schedule_delayed_work(&adev->vpe.idle_work, VPE_IDLE_TIMEOUT);
 }
 
 static int vpe_common_init(struct amdgpu_vpe *vpe)
@@ -431,6 +435,8 @@ static int vpe_sw_fini(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_device *adev = ip_block->adev;
 	struct amdgpu_vpe *vpe = &adev->vpe;
 
+	cancel_delayed_work_sync(&adev->vpe.idle_work);
+
 	release_firmware(vpe->fw);
 	vpe->fw = NULL;
 
-- 
2.34.1

