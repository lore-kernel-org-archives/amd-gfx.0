Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01412606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eTBy6oqb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA5DB112E10;
	Thu, 10 Dec 2026 19:36:10 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013032.outbound.protection.outlook.com
 [40.93.196.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B79F5112B77;
 Thu, 10 Dec 2026 19:35:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sib/b2E61AgDcNqzmcDPdON9xl50SqBMMbErT0YsnHrThh2CCErVxlUwcrnhAIpuUkWcqwmFWoP4Z2VCD6pQ7EUtUnyj8q7qTui4cnBLKIq5oDY1EpGfvKOMGJDghBIs8400Ln153GfOv+uUEHC8uqHd5CjgpoCmd7lrQlTex9/ulOdw14jRfEdA2buKs8qUvN+YdVQbGddd0uMGMRgnuVPpgWVuO2Wrf9Am+SUSGFeSY8FoKUeSh5GQ7uA05Dn4U1ObPnmu4DkO3r+SuJ5kURAEtvuEcrgb42CmkbFBsDI7aXkMhbnuUTWO5jZFjOGOXNdLLZ0GK5oq3t2rFiijMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mx+KG3BISd1L6RaDVJpmQIq80hQtftWBlJz5s/Dz2ZM=;
 b=IuLuSyjNiYAi9zG0EYYXYqCEqcqtPZw3/ee7c0Y+vS7wJAhgOtp3/4sQatgxts9dmo0azfcxW7na1Mvn9YzLr5Z8RFSHZxBcMi+aLykmP+Is7HwN+GcraTIJzCs9S0AfrDEHbqwMAE9A1D7Boqai748UJEhfSmZzeOd4AG96Fip3cki4B1GYule/U1qf5zVkF3v+yBhQ74u15L/Mx5nbLC/22xOy0dkcqr9Wh/O9znJB5PAaVgbgUxYB4ifgJDmshvh8JxzQRLmCE1SRFWZif6Xeu5BYRhUgamo63+++XQWpL/sUhXVv90FhjEtxDb6v6fYIsNPnNn6J1z7sRoDeOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mx+KG3BISd1L6RaDVJpmQIq80hQtftWBlJz5s/Dz2ZM=;
 b=eTBy6oqbWLqoybFyahBXnRXPFEse6bsyBHDd9MV76tbTr8uXUAdrx3/C3E/dgd7HXb9Qf8DQqyo8uUmMReIOl82ao0Suv5ZR0OYAHED2mdP5cbbxjKmPXt5C6WXI6FfcGGNsgzjs9Vpv4mrjDhq4ntaM3aisktJ58J+51tsfXiA=
Received: from BN0PR02CA0052.namprd02.prod.outlook.com (2603:10b6:408:e5::27)
 by PH7PR12MB6977.namprd12.prod.outlook.com (2603:10b6:510:1b7::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 19:35:54 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:408:e5:cafe::9a) by BN0PR02CA0052.outlook.office365.com
 (2603:10b6:408:e5::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 19:35:54 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:35:53 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:52 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
Date: Thu, 10 Dec 2026 13:35:41 -0600
Message-ID: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAA3/GmsC/4WNyw6CMBQFf8V07TW9LRZw5X8YF30BNaGYthIM4
 d8tuNCNcTnJnDkziTY4G8lpN5NgRxfd4DPw/Y7oTvrWgjOZCaNMIKMVyN5ATLJ1vgUTevB2SiA
 oHiUXXJcFJ3l6D7Zx05a9XN8cH+pmdVpbq9G5mIbw3H5HXL0/FyMCghZ1U0plVIH8nLWDHnqyH
 ozsO1H/SDCgUBlOsaCoUahPYlmWF5Es7z4LAQAA
X-Change-ID: 20261208-amd-staging-drm-next-6015a363c743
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|PH7PR12MB6977:EE_
X-MS-Office365-Filtering-Correlation-Id: 811dd5f2-6d80-4a0a-e974-08df56f4ce1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|7416014|376014|11063799006|56012099006|6133799003|13003099007|921020|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261009221227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 4ACsOEcD4vcMZRxJM/wewP/i6se1uVCnZWuC6qTbzUsWQcOi+lr8VS//8M6caNWwoSkbtCo8vb4OwrP54JxOmunqQZDeObCFvruOOlUWvEvS+NWbCsbdppxtMrvbebUYG6HZY/GOIWFZYJJOcFLWm98TtoIlQpqBQjRKlPvkpmoJAiVRac18I1W9OkSwUj8oHccx3rFNX1ItCYGUE+cJXPA95GiVzCWzoCY367RdXnlcCB/CX34DOAsvHsbdLi0Jy+Z8CA+VkiOW9FgaXRKDeg9bVRL/7KApncx4V4kX0ereVuWOn5Vka2xCNEe7350HdbXvOejMxAI36Ppjhn3BbUzqbWcr/wtEthUIwifkGMAD7XpFdg73PkAEiFOQL7va6Z07MnG2OUMnXOHao5qn4KZtbProXVbsvAxmShjpEeEV6xESej7Nrit+b7Z2f8knjCmmagcloAigGMVvX/lB8njAi+BgmviLdV9MBC25nnYN+/6zE4CarcZgVW+FmkZTSoGS7QIyfn7CoZU+Yn7HQVukII+29P4MsmYILMwYY5iB9qmn/7aJFMzCV7PkJedflX8Nk+E5ES4FeVeQRcYBFm0SXV1+A/Bg0vGVk7DC+tdkhReCDk8UZwXryk7hHNKC8N10U9hb3WV04Gz7JhRsqf4igAYjPtFuF3HVlMzO9zwK+i6PLE7YokXtFRJm0TcjaTeiy1mKkVoTo/AXQX3m3g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(6133799003)(13003099007)(921020)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261009221227099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Cf4ngYggf8rZ3s/m2Nd95OpmrH2eu9hlSHi6U0egZrv7s491DpkviVwCUiaB/V/x8y9FTkoIPgIWEYbLjlb6Iw/bN4kmOr/duoKESRSOwlDDH38wX4K1kbFM/Ztq/AdzQqgz2DF8KIN5KGVAaNFAr9JzHhfjeKFtnYdeyw5eAuaCYNVdeKVW9A8fPV6ODtaN5YZdv971hbK8Z/4Ed7e/piOSEpdoNIRQpSkUE5p0yFVt08aKenIkPJH7twaNszygyG4ax2v/UibWBcUQ5SG2HFuKX6IsrTydrix52qPnxQLGX4rczWt3vq2jKzkRIFdAjoz7Wit4XElXI6ROEhtHCL9a3ycivyylelg5b+PEkpwxy4H3NpgBrH/aU8u5cvGi6ar+myz5R/QRYqr/rizlZEJBYQQvhMf8qrmrrBm3lc9Hwlrvr6uSFRGeBG68uq19
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:35:53.9636 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 811dd5f2-6d80-4a0a-e974-08df56f4ce1f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6977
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

Userspace has no generic way to tell whether a DRM device is a
discrete or an integrated one.  This series adds a dev_type file on
the card, render and accel nodes that reads "integrated" or "discrete",
and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.

The file is not present for drivers that don't set the type.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
Changes in v3:
- Rename gpu_type to dev_type and expose it on accel nodes as well as
  card and render nodes (Lijo Lazar, Joonas Lahtinen).
- Keep "integrated" and "discrete" as the values so that non-GPU
  accelerators can use them.
- Add drm_dev_set_dev_type() and use it in every driver (Matthew Brost,
  Jani Nikula).
- Add amdxdna as the first accel user.
- Add Christian König's Reviewed-by (amdgpu, radeon) and Acked-by
  (the rest).
- Link to v2: https://patch.msgid.link/20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com

Changes in v2:
- Replace the amdgpu-only apu file with a generic gpu_type file in the
  DRM core, as suggested by Alex.
- Report "integrated" or "discrete" from an enum, and hide the file
  when the driver does not set it.
- Convert i915, xe, radeon and nouveau as well as amdgpu.
- Link to v1: https://patch.msgid.link/20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com

To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
To: Matthew Brost <matthew.brost@intel.com>
To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Min Ma <mamin506@gmail.com>
To: Lizhi Hou <lizhi.hou@amd.com>
To: Oded Gabbay <ogabbay@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org

---
Mario Limonciello (7):
      drm/sysfs: add a dev_type attribute
      drm/amdgpu: report the device type
      drm/i915: report the device type
      drm/xe: report the device type
      drm/radeon: report the device type
      drm/nouveau: report the device type
      accel/amdxdna: report the device type

 Documentation/ABI/testing/sysfs-class-drm | 10 +++++++
 drivers/accel/amdxdna/amdxdna_pci_drv.c   |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |  4 +++
 drivers/gpu/drm/drm_sysfs.c               | 44 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/i915/i915_driver.c        |  3 +++
 drivers/gpu/drm/nouveau/nouveau_drm.c     | 10 +++++++
 drivers/gpu/drm/radeon/radeon_drv.c       |  4 +++
 drivers/gpu/drm/xe/xe_device.c            |  3 +++
 include/drm/drm_device.h                  | 40 ++++++++++++++++++++++++++++
 9 files changed, 120 insertions(+)
---
base-commit: d2764084563d4523cf4d21ba1655656baba67e73
change-id: 20261208-amd-staging-drm-next-6015a363c743

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

