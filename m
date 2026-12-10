Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F81F606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YPHmd5rq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E60BB112E02;
	Thu, 10 Dec 2026 19:36:08 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010047.outbound.protection.outlook.com [52.101.56.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7D34112DFA;
 Thu, 10 Dec 2026 19:36:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NFysgln4jzPBzsjwzq2FF6Z9WwvJZvV6CB0SoJrJFKUx5NbMBJVqK1YlyA59bpSksq71+597xpqsY1qNCyt8Bj1glOcmiaER9SzXn1KhrskS+jTwN+snPsIsHnLh6ywGvDqrYoit3DufkLcGLkv38n6bUapRCcJYLxbBhNzs5qg635AxOSVznpIR6USjggcpJrRD/EnO/4aXV40jlakGYjJVRpZFDG27ZWJZyFzotnnnR9aN/65sviQQU6+pMAVnxE4WSG1lNVm1TL7oQQzCLgmVck7T8JzW2HBGPzptt3E9xzJh/qk2D6g3WOznVi8dXoxzm6yXJSpgUgfRWm1w1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yq/IE+vZ79jQIZ7jrpXbWUZNu6cEmJw88d4KlVe0H/A=;
 b=Vv2i8efIOfnF00T3gmUekK+uoNWgWbeZY5Ty2q2+dtT2fQY8P9Q2FKzbDaswqOo9otypl1ZGUf0bfgvvT8/lAXgVUOePgAhpmCflEyWD7Kk36Y0UIFxXza0hkL+IIScYqrodIJxdsCs20v7F33WnzV5Asyy+MqzzP8HjkpWiWj6Nwkp9fxQ8w7JtBMybBUUwLcQDUoaZMsyRjZjVTL3cyVIWaNdUyO2s2Glh2g5p61NcHH8La6j+syN1OxFY2Gji/stVIyXYiHaH9uqiaHUVrqtScbbr2oU8fIXkHwePul/0hgPqQ8ecRwZW80OUAMcnAHnQFPXRLeYrXiTPCfmNrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yq/IE+vZ79jQIZ7jrpXbWUZNu6cEmJw88d4KlVe0H/A=;
 b=YPHmd5rqaad1so3PEr9hsT07r42ObMsBjEqbIZpjwW3aWmFK9kbJ2MYzwvwUYA1M7GpjRjf6B+KOwESYxK6J3NP5xRp3jE1KzerCm9FKMwIlyu9SITpBeY4Scz9ltgzXxFaUNBi6PX1cHnSxU7ayOqG/t0zUmSTVzbJNyKT1LLA=
Received: from BN0PR02CA0060.namprd02.prod.outlook.com (2603:10b6:408:e5::35)
 by CH4PR12MB093331.namprd12.prod.outlook.com (2603:10b6:610:507::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:35:56 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:408:e5:cafe::52) by BN0PR02CA0060.outlook.office365.com
 (2603:10b6:408:e5::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:35:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:35:56 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:54 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:43 -0600
Subject: [PATCH v3 2/7] drm/amdgpu: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-amd-staging-drm-next-v3-2-455f9141ea0b@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, Min Ma <mamin506@gmail.com>, Lizhi Hou
 <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|CH4PR12MB093331:EE_
X-MS-Office365-Filtering-Correlation-Id: 695e090e-7639-4f2d-25bd-08df56f4cf99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|7416014|36860700016|1800799024|11063799006|22082099003|18002099003|921020|10067099003|261102123227099003|261026140227099003|261022105027099003|56012099006|261028144727099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Sqe/5Ap9g1KNmIE3xvl26p9boaMd/t0NUzF1MTzX4bU5xVxrK5RiUfxElps/LLrzOjcjNi7fVNr4i4d5xZ836fzhcjpoKxcDfi4eSvF+S6/cUT8sWNnik1sSkcpS6ZOlSlZEdJo5mV+RY6Ldc7TrHwwy2Fl3buxTggIUCnftoRi3R9e+mhGrM9LkSnZLRgssza2zrbtXRYKDmIsURaMHhHg9Ibk9ikS4ve0xpHYwweFaSc/2Xd+UEGoVs6xiR76R24fqsq2+eXJiDqe2Vyf6Iy8g5EtenA3xfZC7EeV+niQrr2y4qi+ZwxA1h4QslNl7Z+FO0tlLwcgkGdCLrTXnmXBiZeSvyTmWVkeHuytCq5jptOstw0H5MS+f0qGoxb5P30DHpjD5eOJGfaHDrtMygkodK31+uxfry3CDyiErg1zPvW6Jvr/r6lqU2ME8vc/px7L5b6cKRMjJaZ968v97RY2+js6FrmwExC09RT3VLAdIS/TtTLhhKCdJUqICb9pphEFu/7YLcnHkYsyIVa9P5i+dByPXuwaS8X412C3h/+PJ+hQoP8Zv9iKBCO3iyttT3yKkJjwqmWWioyodyx/JIoaJ/8cFeXk8aX2U4nK7ctJshNrc+9hn1UGUfhK/8YIGRYeQKbHncUU4uz5XdtJSeJ9hbqVk/JsXbHlZweOEp1+78I49kGKNw23MT7O42zeFnMemAEc+a3wqXF+Xv+6vdVmSnpv5q3QCvGIQX3Y5yzjZFlD2P5Y7m7ue/eSEkbs+
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(7416014)(36860700016)(1800799024)(11063799006)(22082099003)(18002099003)(921020)(10067099003)(261102123227099003)(261026140227099003)(261022105027099003)(56012099006)(261028144727099003)(261009223027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nhIRsNzGGcjeZHfvE34pXC6IccKDlcGDDcKnm6lLqcVcyJf6X1MuoOQhYIqE8zxbn0dTIxe80yLEKLnAuA4vwsbZIq2KNIixIsQYEtrklFC42Cdth38lQjQ+d/gfXGZX7D2Aq4XNAc2NDlQgdt2qh8UWgV5b5599tfqPR8MPw98x3vAJldmpszHpDvAdP4nkR9kuRk1TcrBoTro+usUx0wFxVa4zeX/qW4V73mBuFWKlKEZPingiLcSXE+e5LwFcUEgX+LmV1fXZ2qcp1u58J6tLyrKpSA38MDEWkmWsWFxiDfuYrbkAaMb/7xP/0/GYsLeYfqVFXuTiASma/T9U7KTgxWlx/9pWpXeuy0H/9DO/At9q14/gpafOk/0tMpsZRybeFUs3EWAvSKPJbYyj/NKeLjZSCBrQstGriM60XqmSguzKoFqYDaka6hIpbPG9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:35:56.4369 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 695e090e-7639-4f2d-25bd-08df56f4cf99
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB093331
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

Report whether the device is an APU or a discrete GPU through the generic
dev_type sysfs attribute, using drm_dev_set_dev_type().  The type comes
from the AMD_IS_APU flag.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>

---
v3: renamed to dev_type and use drm_dev_set_dev_type().
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 3e5634de077f1..38473eec18e50 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2498,6 +2498,10 @@ static int amdgpu_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci;
 
+	drm_dev_set_dev_type(ddev, (adev->flags & AMD_IS_APU) ?
+				     DRM_DEV_TYPE_INTEGRATED :
+				     DRM_DEV_TYPE_DISCRETE);
+
 retry_init:
 	ret = drm_dev_register(ddev, flags);
 	if (ret == -EAGAIN && ++retry <= 3) {

-- 
2.43.0

