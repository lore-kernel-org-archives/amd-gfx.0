Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B46606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y1Pse7Cc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F242C11267B;
	Wed,  9 Dec 2026 20:45:57 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010033.outbound.protection.outlook.com [52.101.61.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8B3110EC78;
 Wed,  9 Dec 2026 20:45:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FZhGE78E/RfwU6jS74y2LHXyIDS6aztUfWxN0eWKZPgKaH1fOsHUm4yKXEwh9ArM08ub0JJWZwTpbxOCGSIyVR3ESA177LaZ6woG4F4X+BPDHVNaVFna181q+BGJ6rHm4LQn+gBLWx9Z3fIsUJf3jEKPsWv7nabw9Y52c7ahr3qQ7eMnMfboq2ks2G6Z5gekrZL+u4oqIPic9xuy/JscgP2qeZsMq7KYqSqY0+VHxQBE18kA/ocK5bHSlN6F+0d+YB7k/FNydVSoFMLOuhuwzwh1cZkIcuZHysHzPvNYHJ7nE0Y7wySgkT05GkBYbxsk7zXhkN0J81eib37Qjb0vmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V88WkfbQNCsr4tH22x/7HIVWQFTtZ2Mp4oD0ihqphjk=;
 b=cXywtRPaNLQzLpDfSNF1yiisxofVitHjjT7EtFbO5o4jJ0g+Ja3s3vXS0T/lgxFs5PeD/PJxT0X6qIBwLENESIRXS3pqG+kOdmjXQ9zyHB3jA4Rmy0Kdnu7b5O40IEBjDilN1V5LNQEwCze49LSfRl6GnFNZyyAfjycPOnpNsQdfFePeVc+sFAHjXVzBhzR8ZHtHmZ1fa7mT7Dy95VPnc8D1sqMg6xhcQ++PUsuvumc+Xd3dww95h/Bt4OuSpiJG4xN5s8+aKe+ABt9f1V7qW2ajnOKjM/PE9tux5WT+UIhF7oplhU5waOVPQatBAikXaTrzPbzm+q/2zJy3Bl+j8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V88WkfbQNCsr4tH22x/7HIVWQFTtZ2Mp4oD0ihqphjk=;
 b=y1Pse7CcyNQHPhARn7swFCjn1U/79yyMSDTL6FFI4OLLNC42fYZL7COURi5nwUUip2HxPmrWqPuFLKdx77WA/06vfkrS3mZjX9VU2Laub/5khfcUnAEdbcwgxelT0dkpASUHj1QRy6hteCIPVztn1ZcGzrguMxslD2yNS9+XEVI=
Received: from SJ0PR03CA0377.namprd03.prod.outlook.com (2603:10b6:a03:3a1::22)
 by SA0PR12MB7463.namprd12.prod.outlook.com (2603:10b6:806:24b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:45:43 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::1e) by SJ0PR03CA0377.outlook.office365.com
 (2603:10b6:a03:3a1::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:45:43 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:43 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:41 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:45:16 -0600
Subject: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|SA0PR12MB7463:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ad215eb-7e45-4053-addb-08df563564b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|7416014|11063799006|5023799004|261009223027099003|6133799003|921020|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: LUndyM+pAAfdOjSYoHqBdsZijVWiMKtcpfxDzvNz03i9AOKjiqQRP+XmArHe16bmExE6+bQe/UZqPzvd1TmL1jTv4knj6yLjEyvSs8tNK6IhOuDX9S6iKUyPDxm1lmAO1krpogWDshh+I1qsqz7ULOoP9DkyTrfabgp+YLeeY3Vj0nwYthWggO0HarH6U/NNFgdcNKeZHnH7I8z02OgumYao2tEUSgatJ6TXTd0uSPAygPu5VcBrqO3KD/bGO0wosAhW9FY/PlZqT2T2z6uQPrU+Dud8fFvM1PsZvPU/ZJwO8GbRCMadnqVe+sVOejsKW1baC+Ex12Zpdn4ts/MptXeOxrpbrtvTSD83p9/UtUW76Q6a5m0QHHz4+kBowHdKtraOepmD4au7vGL0yvyYNqrb3d9Rze4F927h+PPsZ97u/GWwwD71MDsFj8xDsyVWUrPVlRILqjsNTrHDEBMMYBjGJuWgOjP/Jvy5sRfdcQeCZK+2TYaMlZmfkaz9XFuLNrfrP/O98t2d4F4sO+TVKjr8hl1g3MwzBqdntWdSRqL9Lcwsdzwyj3Nyjt4yMXY6xlPF8GMsrSkfuvF+KCToF7x1DRjCq2Y8q+LUt6MbFEp1fA993RgVrdmx9My7dWubLysJh0kfvGmlIqOOepD4qCeKnh0uXlzdC1YmrFrriANCBrifoDLFWWxVNyGNRKsd5y2asvTghomNaH4I5iZV/WqE14TQE/UrP88Ol7vXxQbxBnwNTFSEv9pknPAj0BfW
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(7416014)(11063799006)(5023799004)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zboUtPqmsJoX5Cr52fNQnMz7idu3qG1PmMDmufTfwfhil3AfFtv64nXyUWg369PTayplI5ggmlLHqguaJQtsmBcR42UiAjbArUvHlZRJIthhTyuQJ8jHi+CX20pKsbOBVeNj9YYA6svB6/VYtQU930wjbl6VYXUShJxUvwPRujmH7ziENMKA7Y2BabLxz68aSd7pPTqWVnEZABMi8xLT2g5EkzroQmFpYFaxo7vXbAvdZrXlNPs+jRZ8NTNWoAkTGHKrpqRaxBBLIRIXN5GSAGDMXSKxSG/A9qdR0LVL/9CyJpmHRRHEm9sKfyN6P/jsT/4EARyUdoxSycBV+4inAFQyEm88qFuzKhYgfDs3vEfacjZ6o6Z5nAeTC7lFNFum6053lIIPwXWl4bI1CTgUVeAVTz9OxeMCwQdWWsUqhd0amXPLWqvHl/2XDUSCj8hh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:43.1452 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ad215eb-7e45-4053-addb-08df563564b2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7463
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
discrete or an integrated GPU.  A sysfs file can be read directly by
scripts and udev rules, while an IOCTL needs a program to open the
device and issue it.

Add a gpu_type enum to struct drm_device that drivers can set before
registering the device, and expose it as a read-only gpu_type file on
the card and render nodes.  It reads "integrated" or "discrete".

The file is only present when a driver sets the type, so a driver that
has not been converted does not report a wrong answer.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
 drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++++++++++++++++++
 include/drm/drm_device.h                  | 25 ++++++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-drm b/Documentation/ABI/testing/sysfs-class-drm
index d23fed5e29a74..fc28b32357293 100644
--- a/Documentation/ABI/testing/sysfs-class-drm
+++ b/Documentation/ABI/testing/sysfs-class-drm
@@ -6,3 +6,12 @@ Description:
 		used to display the boot sequence.  If a display connected to
 		the device was used to display the boot sequence the file will
 		be present and contain "1".
+
+What:		/sys/class/drm/.../gpu_type
+Date:		December 2026
+Contact:	Linux DRI developers <dri-devel@vger.kernel.org>
+Description:
+		This file indicates whether the device is an integrated or a
+		discrete GPU.  It contains "integrated" or "discrete".  The
+		file is not present if the driver does not report the GPU
+		type.
diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
index 7b16d32b6ff65..5307c251981ba 100644
--- a/drivers/gpu/drm/drm_sysfs.c
+++ b/drivers/gpu/drm/drm_sysfs.c
@@ -543,8 +543,46 @@ static const struct attribute_group display_attr_group = {
 	.is_visible = boot_display_visible,
 };
 
+static ssize_t gpu_type_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct drm_minor *minor = dev_get_drvdata(dev);
+
+	switch (minor->dev->gpu_type) {
+	case DRM_GPU_INTEGRATED:
+		return sysfs_emit(buf, "integrated\n");
+	case DRM_GPU_DISCRETE:
+		return sysfs_emit(buf, "discrete\n");
+	default:
+		return -ENODEV;
+	}
+}
+static DEVICE_ATTR_RO(gpu_type);
+
+static struct attribute *gpu_type_attrs[] = {
+	&dev_attr_gpu_type.attr,
+	NULL
+};
+
+static umode_t gpu_type_visible(struct kobject *kobj, struct attribute *a,
+				int n)
+{
+	struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
+
+	if (minor->dev->gpu_type == DRM_GPU_UNKNOWN)
+		return 0;
+
+	return a->mode;
+}
+
+static const struct attribute_group gpu_type_attr_group = {
+	.attrs = gpu_type_attrs,
+	.is_visible = gpu_type_visible,
+};
+
 static const struct attribute_group *card_dev_groups[] = {
 	&display_attr_group,
+	&gpu_type_attr_group,
 	NULL
 };
 
diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
index 75f030d027ee4..bae2acfd51d4f 100644
--- a/include/drm/drm_device.h
+++ b/include/drm/drm_device.h
@@ -67,6 +67,21 @@ enum switch_power_state {
 	DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
 };
 
+/**
+ * enum drm_gpu_type - kind of GPU a &drm_device drives
+ */
+enum drm_gpu_type {
+	/** @DRM_GPU_UNKNOWN: The driver does not report the GPU type. */
+	DRM_GPU_UNKNOWN = 0,
+	/**
+	 * @DRM_GPU_INTEGRATED: An integrated GPU, for example an APU or SoC
+	 * GPU sharing system memory.
+	 */
+	DRM_GPU_INTEGRATED,
+	/** @DRM_GPU_DISCRETE: A discrete GPU. */
+	DRM_GPU_DISCRETE,
+};
+
 /**
  * struct drm_device - DRM device structure
  *
@@ -105,6 +120,16 @@ struct drm_device {
 	 */
 	struct device *dma_dev;
 
+	/**
+	 * @gpu_type:
+	 *
+	 * Whether the device is a discrete or an integrated GPU. Drivers that
+	 * know should set this before calling drm_dev_register(). It is
+	 * exposed to userspace through the "gpu_type" sysfs attribute, which
+	 * is hidden while this is %DRM_GPU_UNKNOWN.
+	 */
+	enum drm_gpu_type gpu_type;
+
 	/**
 	 * @managed:
 	 *

-- 
2.43.0

