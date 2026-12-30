Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DDA606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 03:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ueO6YvRh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DEE810E284;
	Wed, 30 Dec 2026 03:31:13 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012042.outbound.protection.outlook.com [52.101.53.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CA4210E284
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 03:31:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nXUGoToxKJ5HRfBqBIfr6xAiMBLysbkkKJRi8dtY+OPehpsZH0H7SWyxLiLSH2s13vkdFRzXliGai2X9g3b2UtQh9rr4QL52oVTf+Fyzzw1yOWvQPexEXuBeUKmzaZ6sOr34vV3srbnpAdDOtO5HwvuCkjIJCDhlFF7L8L8RaXzI/JzVQfWFo1o3vl8+RdtS52i5XDKYzf4gKg+j10i/YGVTVQ5U2x9U6+mp8Z5K7QJuy2HbAd/zYVoaNyzi5ROFqdRy/1MhNPBL8E3MKlfOWZ8E+YalrciWwDVHA91N6ovPBYkKGVAne0ScR7q8cbsIaMB9zgs17WUh0d3EUlcZsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TAanPr1LyzASTFEYFkpkEdUYDTzkEan8sEoXqlkmYyc=;
 b=J74k/KarVVDk8+bAno9ldBR27zFErk0PJS4c3TJuI2tU11AWew+Y9KUQ5Boon5bQbr+zO/1gA7y8pwgY6i2MOB8WsPSf9cXutaKQIVbkRveq6fS0kKZSQJvIF2iMM5d2yoGIFjtehF7iljL34pXnU8kkGpVam6SWSsqRdfy+tgZRlblj28iY05Budl16i1YEVECrVSIOalf5ykWI9kB9gDBCd/frSCaZYpXJ1v5QtGPKk+XOb/eRuRAhGOo53Fa7h2vK0LJve5ZguaTpfVK2tuIWXP1c1byTS5dEiBHB8V3YqhjDWOfR2c1Nhz/I2zOAwujHyXW1mFZUwehaYY5v1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TAanPr1LyzASTFEYFkpkEdUYDTzkEan8sEoXqlkmYyc=;
 b=ueO6YvRhegPSzw3LfMFFNrLfPk7BBqFNK2KOBgj8CfFSmYa6HxUVFRpikQu9yZr/8Fd9sE72GRdvSLvspv6q8VSQj8RTVuK+r6XriAoNWuJwVkgNolJWr99k7vuyXnb6eO0rYzLPtqdJEHvQApm/l6ki2Ssm3cI/heVnMnfgIPk=
Received: from BLAPR03CA0076.namprd03.prod.outlook.com (2603:10b6:208:329::21)
 by LV0PR12MB507217.namprd12.prod.outlook.com (2603:10b6:408:3b7::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 03:31:02 +0000
Received: from MN7PEPF00000150.namprd04.prod.outlook.com
 (2603:10b6:208:329:cafe::a3) by BLAPR03CA0076.outlook.office365.com
 (2603:10b6:208:329::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 30 Dec 2026 03:31:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN7PEPF00000150.mail.protection.outlook.com (10.167.254.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 03:31:02 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 21:31:00 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Lijo.Lazar@amd.com>
CC: <Sunil.Khatri@amd.com>, <jie1zhan@amd.com>, <Vitaly.Prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>
Subject: [PATCH 1/5] drm/amdgpu: Unmap user mappings before locking the reset
 domain
Date: Wed, 30 Dec 2026 11:30:34 +0800
Message-ID: <20261230033038.1916165-1-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000150:EE_|LV0PR12MB507217:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b1e1cd5-2f54-4b08-63c5-08df6625546a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|18002099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: XZu14KvivIoHdkbzOEUSqOWsY1/bmwqjWQjppILqiqnzp049y61XS1x5r/7ITfRkT7flaIbSHiW5qYTGGKjUbtXrStm3AXAI5kSBsRFroXkCQq3GzoKoknib2N1YlZvHC0K5nf6KrYMD+lGrY8gN2cLc+3S5c3p6+0yGxIeeBp83vor3dzQFudC8jG37/StY9ftNb2ba2rr8L9Qq0rX3teaXSieGc1joAPhZY0r9MdVown3ImG0AOOoF2h8z/L13g06zrum3QTqu/JYMhQVmQd6U49UkmkftLtmHhD/XiAU4kLZsUk/aSeSrEt+5mBSvaComCwcQXZuiWERbDOXcay7u3G4ou8Rd2SSTitJFj/xTIriOjnHQQQG4m4UseL7/pfZUv4EWNt34Qg5XtQ3x+Hs0BsRymLCna5IbpNBOieM3m6V79n77wAhPkmh2xnj70RUcAbtv2t3xcmaxP7O5z93Da9qU8dVl8nBZ7bI2KL4MRNyLDZmNigXf38877Brj9gwl1xT1kEPDjtj8S0d7t4xjsfRy6e12Ic8MzbNAxfYbHA8nNIeW6+phyuWn52XhlbOonHx8lBPtRFlxYqkWTcqHeVpy8Gbl5TXzO6trJyTcX7IywQnwzvNhf2+74KIjCb7mj66pxgDTcaW6tGPmscZ/hAJ/mXzBqPasvcFTDZXXH6D0yovvi0cVRcXoPq0KHuIqAe8nrI98kuzcbiJOcw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bRjhjaXU1tDn6iZcxgMwZm8QKzurR5upEuUJHfHr42cNm0/1vtrIriM+E/fTIW9iJ1zhy4XRnbaVtbSI1XO1uRvYLSSqMyLOr2BKu38miu9e9CU42Ghl6uMixEzg7kullIXD8WVQUP0UP8ssnsTE63TaxL+vg2AAQMIh59T69km3VRsNRs2Y6H4mi/6XdEATbhhvIyU+fCXw/zBcIPcw+6BkcLVXfsE5us49ug7lMuf6Fy3wYJyam81H+Hn8SlFU94FpXsBGiDfZ5J9BQpxOVSxGqg0JTfK+9o70XcdzUh6p0wpHEPxMPEjMiQbtxzB4pUyQa6wrPkvaFLR/QU8u4Nwx6AehcczoTT26HokVAs3NscVfW1N/V+MP8e+kl0IHIyZXbdi1P62g44bwBgqdFtGFHPi8q9ap93asOWmtuEbRHMmmVk3YKfaHESRsgpek
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:31:02.5529 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b1e1cd5-2f54-4b08-63c5-08df6625546a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000150.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB507217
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GPU recovery takes i_mmap_rwsem while holding the reset domain
semaphore for write. MMU notifier callbacks under i_mmap_rwsem can
wait for an eviction fence, and USERQ eviction needs the reset domain
semaphore for read to unmap queues before signaling that fence.

Unmap both DRM and KFD mappings before acquiring the semaphore to
break the cycle. Keep the hardware reset serialized with USERQ
operations.

Fixes: 70cadefcc616 ("drm/amdgpu: unmap all user mappings of framebuffer and doorbell before mode1 reset")
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764..61ee216845a5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5925,15 +5925,17 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	/* Cannot be called after locking reset domain */
 	amdgpu_ras_pre_reset(adev, &device_list);
 
-	/* We need to lock reset domain only once both for XGMI and single device */
-	amdgpu_device_recovery_get_reset_lock(adev, &device_list);
-
-	/* unmap all the mappings of doorbell and framebuffer to prevent user space from
-	 * accessing them
+	/*
+	 * Revoke framebuffer and doorbell mappings before taking the reset
+	 * domain semaphore. Unmapping takes i_mmap_rwsem, and MMU notifier
+	 * callbacks can wait for USERQ eviction which needs the semaphore.
 	 */
 	unmap_mapping_range(adev->ddev.anon_inode->i_mapping, 0, 0, 1);
 	amdgpu_amdkfd_clear_kfd_mapping(adev);
 
+	/* We need to lock reset domain only once both for XGMI and single device */
+	amdgpu_device_recovery_get_reset_lock(adev, &device_list);
+
 	amdgpu_device_halt_activities(adev, job, reset_context, &device_list,
 				      hive, need_emergency_restart);
 	if (need_emergency_restart) {
-- 
2.34.1

