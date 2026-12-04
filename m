Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD35606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 21:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=18TMe9sr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEF3110E1BB;
	Fri,  4 Dec 2026 21:08:08 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012019.outbound.protection.outlook.com [40.107.209.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B79E810E1BB
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 21:08:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y0yhELzM2w/MKZpkp9/uyqGTeszn3dLKYfe1MxS9u2UDloQn9IfaXXDld0zO+nhiwo4rDjEfvap5cLGwK3NWSkqDhVCjL9CVf2jo1LjSKyH7FHxmB9/5NtYs47vDfj9biEig4Eo/OTjFVy9YmQVFnQ7C/mWgJXXRb/Q/l9eJQq3E7JWqQpppIJUmmLxUhoKMRSiQ1NKLscJ57hCBy7ztBUEmXGlGWi0NVTrfb1teG9aczv5SMh4W1vkSLD6KK8IgQNV5wUpwDKgE2ilmAJxIzKdlmFtHtuQV6I3RAkrVb6X1UWfPDowvQKYyDkL3SjWyQvE4vqrDFprQMkGGkCJtdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PEYJwHV3Mid4yZIgZqF6QZdCmig+WwMnP9+qgv5fE2M=;
 b=EypRA2+7xZicy9eTcpBiq2sPTKz3oSD7BFp/cqZssO9zg7F+JCUaTp6qTNeWGZHdmANiVZC5OwFdasRFMMPKNhuykJOWlgI4tDVh98X2txBVOtbm8Rls0JWma0xfosfktWVj06WE5lrUjffCxGaK5JAv1wXtLevWnfCji5hTUDLTaiA8NY0ZvvpKWVF99mb9s4KtNkwAsamk3ukH7mpMTRv26JWRwU6M0aKu9V5f9Vkt58TjvR2hqEEj59AwPTrETwQrSmq46625a4O9b3vJEsZO7uE74telNQ5OH9SsErZFAeUJBwFZjlW2MkN6n9ORcnKsdBU7wDVyfgM7wuX4Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PEYJwHV3Mid4yZIgZqF6QZdCmig+WwMnP9+qgv5fE2M=;
 b=18TMe9sr+NA/cCJNd5Qcv+b5BndBQNXDZTXugnKYyDAaSCQsO2GgeII8h0MKxb/PAvlZPjXbOpY/k/fRTnpKTN35LPVM2m3wwYFyfxbuMPLEuMhts1Djv431jj5scyoSiGxRVXjF20yCdhwsuhRqmBorm3ZqIC7azSYbTi+LAIM=
Received: from BYAPR02CA0008.namprd02.prod.outlook.com (2603:10b6:a03:54::37)
 by IA1PR12MB6162.namprd12.prod.outlook.com (2603:10b6:208:3ea::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 21:07:56 +0000
Received: from MWH0EPF000C618A.namprd02.prod.outlook.com
 (2603:10b6:a03:54:cafe::9b) by BYAPR02CA0008.outlook.office365.com
 (2603:10b6:a03:54::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 21:07:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C618A.mail.protection.outlook.com (10.167.249.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 21:07:56 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 15:07:55 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Fri, 4 Dec 2026 15:07:46 -0600
Subject: [PATCH] drm/amdgpu: run prepare-phase eviction for hibernation on APUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-amdgpu-apu-s4-prepare-v1-1-1658fb81d9c9@amd.com>
X-B4-Tracking: v=1; b=H4sIAKErE2sC/yWMwQqDQAxEf0VyNrC7bAv2V8RD1FQjaJdNFUH8d
 9MKM4c3MO8A5Sys8CoOyLyJymcx8GUB3UjLwCi9MQQXnj64iDT3Q1qRrBoxZU6UGavogoX8gwj
 sa/tb9r+3bm7WtZ24+/5kcJ4X0Gjtt3kAAAA=
X-Change-ID: 20261204-amdgpu-apu-s4-prepare-9402402a15aa
To: Alex Deucher <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618A:EE_|IA1PR12MB6162:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ded78e9-b1df-4b51-35b9-08df524aab12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|260925021311599003|260925021911599003|261022115727099003|260925022911599003|261026140227099003|261102123227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|56012099006|261028144727099003|10067099003|261009221227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: ozndfpmJC/LDdiquIkF4dCZ5n5EBkBaGcL3LJ+/YK/RioVOx+ZsrrVMvLHgrBV5Up3kt2rs4KCi36bIYt5qw0yPfSkafJaKjSPpIodhy+9ZEfZuhuLG28QdeH7M0wElyqeNsrglQRTET7qf7NQxENieScJgASxi3KT53nT0in0/QDgFVUBeKc5h9IejQ03eoQYFyyu78u/9Sp0c/puUwRcG/Mh6hSPUlCOz7VVUden30DEf+0KhJzr6VuCS5Mft0z+GMEvwtjQ3owO2xULxoQ0hpV0ACCWdyf5D9642BxL3yS5gFM9Nqrpu4k9ubyCVT1rg53sJcKwCkSZ1GHS58kY1A1gMsY73yIDKO3J0R2p/PgA9OLS1B/48VOfIr1/btwxjvMRWSsH/MCawPggWIq9h+ecXmTmk88ZG2wPNzmki69NRaS/QbB/zn2yMuqWjS+aFc3ckWIWXyh8Lu9VddQr5/YyPGJhFUq3qMDJ7li2UJqSCVkI+v34/d2bMaKRdCk1p80bNSaTV8PgtTCZmQ+DuiPmj5U3vL3l884s5dMUYp+LIBwNj1Zhor4Ejj7iasfj1pSAWBW/kTUt8+0qVsiCiH5+vMNvBt3pq8xwMHKEsSTOqeQ/2LnCqpBzMwlDPLyunk0o/ClAU2DFqM22dTCQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(260925021311599003)(260925021911599003)(261022115727099003)(260925022911599003)(261026140227099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(56012099006)(261028144727099003)(10067099003)(261009221227099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ooe0+aa17SOBaQNh2vojdfO0rmD4QbCIyyUwO4f+uYZA5MlxBRt9SJ+vrJp84V7wQVt1ckWLAo2MHPi7Kgg7QOLIJyn39ESBnEN4MAhoUScvN7XqeUqiHC+Jlo/sfKrcxVpApzMb8Z63zk3hGcFKsM3RWpfzyiDj+efxPP+KJP1AL+P1mxN4FxFqALH6P/gxQZzmvlp081tPrwdf9BuaoqoKo8uxN7vWza/5+zoAtUowR7qlyU80MqsBNMoeBLP6astUeq0iFvzqdY0cSVUmzbcjee+kduqYd88b/zO9FRGzQzdG7PRfSsoGcHnYVgfIH8d58A1jMyijKSnJgk98vVgm03N0bc8J3YiVaCECfvi1P1KTiUANm7TgP0rm43Cj9sRSsUIigUtcnR7fSLfOe0Sd6d99j/kBoYIIv5K7e3L0UDghXpRNirOLHGgcKrL+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:07:56.0328 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ded78e9-b1df-4b51-35b9-08df524aab12
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C618A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6162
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_pmops_prepare() returns early when neither s0ix nor s3 is
active.  On an APU both helpers test pm_suspend_target_state, which is
only set by suspend_devices_and_enter() and so is PM_SUSPEND_ON
throughout hibernation_snapshot().  As a result amdgpu_device_prepare()
is skipped for hibernation on APUs, and with it the VRAM eviction and
ttm_device_prepare_hibernation() that the PM notifier sets in_s4 up for.

The eviction instead happens from amdgpu_pmops_freeze(), after
hibernate_preallocate_memory() has already sized the image and after
pm_restrict_gfp_mask() has made it impossible to swap anything out.
Everything evicted into shmem/TTM pools at that point lands in the
image unaccounted for, and under memory pressure snapshot creation
fails:

  PM: hibernation: Not enough free memory for image creation
  PM: hibernation: Error -12 creating image

Discrete GPUs are unaffected as amdgpu_acpi_is_s3_active() is
unconditionally true for them.

Don't take the early return when adev->in_s4 is set, so the eviction
runs in the prepare phase, before the image is preallocated.

Fixes: 06f2dcc241e7 ("drm/amdgpu: fix pm notifier handling"),
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4711
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 9c14008720063..60d1c194d8cff 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2636,9 +2636,11 @@ static int amdgpu_pmops_prepare(struct device *dev)
 		return 1;
 
 	/* if we will not support s3 or s2i for the device
-	 *  then skip suspend
+	 *  then skip suspend, but not for hibernation: resources need to be
+	 *  evicted here, before the hibernation image is sized.
 	 */
-	if (!amdgpu_acpi_is_s0ix_active(adev) &&
+	if (!adev->in_s4 &&
+	    !amdgpu_acpi_is_s0ix_active(adev) &&
 	    !amdgpu_acpi_is_s3_active(adev))
 		return 1;
 

---
base-commit: a64568f32390f7480e31d3a303167f9b5cba9151
change-id: 20261204-amdgpu-apu-s4-prepare-9402402a15aa

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

