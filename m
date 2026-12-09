Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7AF606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C8zLm7ch
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C76BD11269D;
	Wed,  9 Dec 2026 20:46:10 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013062.outbound.protection.outlook.com
 [40.107.201.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17F6911268A;
 Wed,  9 Dec 2026 20:45:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DbqrpAhQ0JyVyPSVjafwgBzYEIuJdSdTR7QYXPK1Dth8MOnlm2NE+PMUygUmZGvoRne2vnVT+0QJBofj2lDHfqb05T9vUVHbcvH9vxSlD9QMVcfDCGkEFuyJgHaRd3f0g1P6lE3VUNuYrmmUirlxwp5i0tSa82byW21R7Rs/lQVxmYAdD9M2G2wfSwKSGUAjNWFq9QWt/D06tENJ0yl1gXtvyYiyk517AgCKI12QjWtHUPMGdTIrEnxs+6MXQtv66cGNiY5G//IwlwxGbcKiQGmgxDcSDzl8EHnnmRqm2EcnE15o8TPONbx3bDturo+Df2gFCur3F1lanwmPHcfXXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=az9kH1RheWAp6cA5Ii0r9E6P8Zm/kB4aIpgsOEWCIeA=;
 b=VXSXlhDi5gdgslrqLZ9bubIx1Q4hJGrE/lTlRktbW5bB4iIBZmGFp1fG/Gk5h4cl9iWBxg3CpZRKQ0tkVk1dNqm9B4EGFZgWbu2pwWnfkMhN+uSECB14RCPjSFCZUnRyaJsa4lYdyikzbxU3jFZ4lWhj39b+QaMGNhnNM8WWKQTKE7V4+R8ZIVhcvt/DLIuOk2KfdVx6441HQtRzKxuFETmxFi2HHU7ZhTmneyVW1OXD30IKqJl71V8yvADw6JXw1hARPs0g0JS9WJ7kGhV7VsHyHBavwPRH0zPQktZlMYx7TIx1B2OcHiIVAtl47isT/mVX8MnjQ9sZ3eW01YSl/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=az9kH1RheWAp6cA5Ii0r9E6P8Zm/kB4aIpgsOEWCIeA=;
 b=C8zLm7chn+ab5iMV9824CqmjykIUo8T3JkQr8TiNKj8/4W1BU1v8OsSI0ZFItxMiUuOmCz7y7YDyrxMqMXDTvjJ4/MB8MRlHUNva43Z1mOTww6PzZkpZW3tdNOLTAK81UtzPw2eQkmgkGgbF9VQ6dNQU/5/5PNCyB0bqTrC8Z/Y=
Received: from SJ0PR03CA0377.namprd03.prod.outlook.com (2603:10b6:a03:3a1::22)
 by CH2PR12MB9459.namprd12.prod.outlook.com (2603:10b6:610:27d::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:45:52 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::77) by SJ0PR03CA0377.outlook.office365.com
 (2603:10b6:a03:3a1::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:45:51 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:51 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:45 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:45:20 -0600
Subject: [PATCH v2 5/6] drm/radeon: report the GPU type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-amd-staging-drm-next-v2-5-8d301401c16b@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|CH2PR12MB9459:EE_
X-MS-Office365-Filtering-Correlation-Id: cc496ca9-1fe5-4a6c-24a5-08df56356973
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261102123227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: QObKjLCAaxui78Pywu1MmECNxdUJCXXK/Ja1uDMi3/k2mqLVitWO2GiQD1ZN3Z7o4zvqyfzSss85IoNE9y7KDZhmxW+03SB946ftA3jOmP1riqERfo8SthgeQRacMgUSbHgQC4/xM/j/bmUfuOamQvbH35fS+g8xyPhTk2etO5BJNrsklaQANIXfaztmMLb7Pexl89pVEodUf4EwdOmZlaVzKW8z6MOUVsneW1olXrzDcv7keqhesYhfy7qLbu2UfbrzHl3EZ6hEeotU4QkwNUx2d5AlNPsYQKZdrOyjWt7zQ8Wdjrfe+YYd4bL3G9sPLC8ZSZvFTrW/jC0lgAEF4a6EtzYIZy1cb/d7Fhn2QrQtHmjZ9gifTdw6GCuw1mbiQalBfQTJjb2aJ8fjkBgnNmL04U85cLkPl3/gCy6KtoYRd/Cubl6XsXZWGbh7ai9/LoNknlk/YQVg+ZBOgX128Fh9Z9mpRFElKQ5F4nAK8uXFfzXF7Nfx+8lxlzAJ9QrMgqEFPgc90aBUpDmEtFK1rKOR7c2Kh6fZYutRJv48CB28ivVnpLFr4uHiPULmB/JC/vGvQuKJ7f54rI/EnFcEoMkj8q3XBMdccj/L6upqWE8EikcG0blspiAbptvhEwHIfG1vCH2zgtbIoDrafTVNIN8zK129mAaJ6tesa30q6ht52Ii5qfDaj3vvkAAvwp5iQIVpGTGbwrqE2Z66rZ2mSRSnZT0vz63te0ciw5y72YPR+5nu5dIHHy2Jg5nLueMZ
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CxrnuBjUXqRyOjb7BBKuWnGB1GsJoeg/HE4eCZQzEVp3FnIkmP93JcvhROgCF45cYjwbVz1nL4B8ifIz2lj3Y/ZF/U2ERfNnVF047G3Em4KV4TiM0OiLDWGNWsDsKNXL1ZZMPRvAWvvRbnyrEYmj+KlKLJElJ72TxGAcNZyZGTjK/Trf6HMKncYciKVet2D63kvwjSJ4soNMGjTm69nBZpouf66PBHL6J2zrHryVlyqT5L8XZaxgmyG8RZ9W1Qozbx4zwOh3/uopWb8fbyXFxv9JdtTHlvk6CEJWqiS2wKlmwsN+KB6F2iTgnuKLlAZBEojVYvM2ObeS8MFjwQFu69EGY2cS4XKpoxDHXBGmV3VEbw1s9OEdg4/MIRV4Rx85l3R7J8zvPJZVv8SicncMX3FT8Lmo4T4FLanpnmLupN20gsXvGvG1SLr+dzu+lKF9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:51.1182 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc496ca9-1fe5-4a6c-24a5-08df56356973
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9459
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
reports whether the device is discrete or an IGP/APU.  The type comes
from the RADEON_IS_IGP flag.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index 53d06053dec8a..c28ece170faaa 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -347,6 +347,11 @@ static int radeon_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err;
 
+	if (rdev->flags & RADEON_IS_IGP)
+		ddev->gpu_type = DRM_GPU_INTEGRATED;
+	else
+		ddev->gpu_type = DRM_GPU_DISCRETE;
+
 	ret = drm_dev_register(ddev, flags);
 	if (ret)
 		goto err;

-- 
2.43.0

