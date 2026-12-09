Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0BF606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PkFDMbdJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 589F31126A5;
	Wed,  9 Dec 2026 20:46:05 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2606A10EC87;
 Wed,  9 Dec 2026 20:45:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pgMwmoqtfRmKLnEjtUTCvuBbjZl5p6wX67V168tNcWXWJNZ7n3BUYDzJoB1WaRM2pdHuELvktnhXkEHoMQkMO9MMsf3BZi0TT2KO+GU+dUCASIu+0GcZV9C0Uh1A06OKSsa/cBEzPlQ87uMdVpivNEPhOOAKo1zILL3beLYo9l7iTdE1FVIyesOUSjy6BBxKNoHGKL2es8Qn9IHS0xzvZCDny4HfOITNqFUQnqo3+D6ZUh9AfV81ZQFgtXusY/hFx9NlUcB31Gw8/ZEGx3xbU9d778hf1m5+/Lp1Jkz6GIPSQEDPumVCQAq5bp3L96XY7g60Srteqy0+RZsnMpvOBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1PeY9PzNHJr2GkUAHeneCyr5rlHI/KCGIQHqEVdcjU=;
 b=Fc84ERnB6+uYjR5yIOtWSSO6qUCZCpPKxbXwSWfbQj8fpAPo+SCC0jWnTlPGVBZkTKenhi3O/ode15vZEXP2LTma8hd9RkZXBIE8mUy5FDOIU3Gk/rTH2EP+3Uo4Y/clu6ISxL5MoqFrNKGR8CPzAhHm7DDSmCe+irIQxOcQen0nZOXtDAr5RRAsWBsgqDXHur+ybfLuwLNWa86/B2MGGZLj2ooOPgZY09gf5pf0bSOpYA7mKeEv9wN9ZZlH83XZQ5qGru7MVJij4rhthX6EPyCvEU4+0qJ+EgxE1oO4apisvBroArcl1CTN9LhI/pReyKnP1u7T+rrqHunlt1j2Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u1PeY9PzNHJr2GkUAHeneCyr5rlHI/KCGIQHqEVdcjU=;
 b=PkFDMbdJqloCmGhFElVNJZUFcbIvWZH60Ygp/1puBzx/rs8eH4knEJJX8LIzt1ee6jOcKRHFlmxqR0b++D97MzdrDgRBFVq0nQ4yvZIAZCTa63Z08CRDUePh3h9WQBqzJloOsiccNGBtz6lYyPShC/zC/TvUj479SV6yEyQjnhA=
Received: from SJ0PR03CA0382.namprd03.prod.outlook.com (2603:10b6:a03:3a1::27)
 by CH1PPF2C6B99E0C.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::609) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 20:45:44 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::1b) by SJ0PR03CA0382.outlook.office365.com
 (2603:10b6:a03:3a1::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:45:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:44 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:42 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:45:17 -0600
Subject: [PATCH v2 2/6] drm/amdgpu: report the GPU type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-amd-staging-drm-next-v2-2-8d301401c16b@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|CH1PPF2C6B99E0C:EE_
X-MS-Office365-Filtering-Correlation-Id: 0aa701a4-fc14-4f8e-d781-08df56356543
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|7416014|82310400026|376014|22082099003|921020|18002099003|261026140227099003|261028144727099003|261022105027099003|10067099003|261009223027099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: WggRsCMhmmOakx/HLYOZIY/h81ReMkF3vneXySt/BfO4u+EbkTYZWwtEqiR5pyXgn00SVhkY3/rnDjYojEwk74bbEIqwUCJJP5HQXrpvCsLP8wYxq+3OfTVsdr3yzaptDzUeQsVVWF6QoS/UB5vJbRq2hcavFn3GdcFfyHJJCrr/2TwdS4XgQBAp5u8ZvsNNonVjifIR0CeLWkts/qOcNP5FnyJI5XJItxnxhp5BhpPV4cCtvXLHQ7xnc32nmEMLXAb4QP/fkaDETc+++GXBtoB3x3Rx6Z3TauybHcIx1Z8UTbDimPJ2i0GOUIpU9maYhv57xxhQ0Zyqz8Qn0jnHrDykecyKmUqHgws6Yo0msFjfKU0ogOOWdqxTpMdCKu10Ma5VOMGKpQpw1hcZq9t9WPQdj/S/+4PmQ73u3sWcu842T1H7b/gkTI3vrzdfZnUqIOz0QRexE56jyqXR2htUs7SLsBM0vN00MHjBmk2fFxoaUFC4bOD3Dy8qh/tCcrISePVluLToS6r22JaDQadvj/LhAecwV5XiRq7n+AGA8hoDMaUCW1JnoEtOjqrDWqEn5LR0mXlR3GcPEoDtbBJoiiaj5cYnRGUJwTcT/9hQ+wdve54wg1EjPkgxLPhB+1zQVLm6hhnVZWV8zhhQVmFt8518phe3Y59jJ6Px7v/oWZEHe74npdRAO6h1bQMtfowsrVOjPDTvu4cXO/1u+rP+092IqlbZSj3VAum3Snr9A5gaUu2KKTFvXhjlE5Q8RG9N
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(82310400026)(376014)(22082099003)(921020)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ewIdmvbbjQ7PVrjZGzmXEcu09bRBoEJQu2bPRhXMR0ZwRxyPLte4Br5+UzemZMbitsp8FZnuchBQCpC0B8uYsIfq+eUGnuYFlPG9vk3/KpEQLl1zdUkhWXwc/UbdRcMu0xRvccF85R1TH4tykAWoK3irh72RnCF3F1jf2rQM0u7htI1obPnt9YdvmjNSgQqvshhAAeuCMmZOcixS4N3BCgivehMHJe0Ey9OcJRew3Bm1sKscfE5DGscL+5AccIagxErUdIDAIJJ0ZOtiEsejenI/r/8wljZuJ+bg1qubjBTmEQpbYlR+FNOhH6PD8491qiCfCyicdHepXsQU+UAN/UjMz0TG29Uz+pJxqYSyPWLps+lks8R9g79Uy8AbC4YM3JGC+m3Ct6dj1hJLuLLNZED7Acfv+x3LBz8n8qyDcWlwbDuGse9DWbkcvdPJHCB6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:44.0971 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aa701a4-fc14-4f8e-d781-08df56356543
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF2C6B99E0C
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
reports whether the device is an APU or a discrete GPU.  The type comes
from the AMD_IS_APU flag.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 3e5634de077f1..c0b2afcb5b1ba 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2498,6 +2498,11 @@ static int amdgpu_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci;
 
+	if (adev->flags & AMD_IS_APU)
+		ddev->gpu_type = DRM_GPU_INTEGRATED;
+	else
+		ddev->gpu_type = DRM_GPU_DISCRETE;
+
 retry_init:
 	ret = drm_dev_register(ddev, flags);
 	if (ret == -EAGAIN && ++retry <= 3) {

-- 
2.43.0

