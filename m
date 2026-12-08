Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEE1606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 22:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JnCguKXS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BA3F10E581;
	Tue,  8 Dec 2026 22:08:40 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011059.outbound.protection.outlook.com [52.101.52.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD24210E581
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 22:08:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HRPNxkljChJQNLdcV9nV7olzxOdWC3bGEB6Q3HjZJK+VxVLj4TadJ01r5Hk/LYLwNccfL1+96ffIwRZVC1f65aFAY3NqNl0awZnonFHXBiYHcVWS+6ALeIKOAV9hUrNIX1E6jtWzcqcEL6czhRPM32/xZ3Bck/XndWT6A+FQDpxUJiiDmJqkhFfv3bQG4Z1RA4+McTrufrQaLOKoRogkNo5huU5IuY2PLuc1tO8fETASKdj70Nc5PMTcYaImVy2eJ1aSBpL6tne4HS+tAPfqnJ7hfr2DA+WBsaNDiDcHZW0T5SEV9285gKsRMCF2yQy2Q54NWHSQB8EyxfAGMtNnxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S1ieXl0yZI/AJhNLjvwMT5AfsyrCash/MJopSqISOD0=;
 b=D0EK9kfKF8ajgOHcSp9F75huHqVh0kqmfh99Yoj0esnggzNqn6RJKp5JS/3jdlqOkolaGfsfAFTZ3I7Epb+m7NpsRuTKcJxRkxSn+Q5H4HxMyATVawBLMKjwwzyqu7iP9uhCvyPcwISaIOH1ZOmuJFcV0/Wyes1Vzxdw/AlWbpQfzz3ZrMo3VlT7ske8dAHXvHOD9bnPcBsLLhBVcqCwLXDvzwJ7qXkcNxC0OQgrm3BSo9IUDDIJY4iU+ATON49657zc//os6X/7YL+w/1DbA6IzJQKirYkouio7yXdTEDP8+QfXSig4gh3VoYFLDqCyVeiNH5FVsEgDLoWXkLKdiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S1ieXl0yZI/AJhNLjvwMT5AfsyrCash/MJopSqISOD0=;
 b=JnCguKXSnId0Fo63zY2BqVb3jpg0hobtrboctiUmpsxPcA23d2fMDvBQFKD02IDiEhiwmJDdB/PK/7LYkQzKEMitcCScsh0OXBZ1QhVweePSf/FDjaqlA6TwlmUJLQ1u2Vhsz/EAHVkTI6eFCOp2xgCovxXHAhtdOVQp09dU3Zk=
Received: from SJ0PR05CA0074.namprd05.prod.outlook.com (2603:10b6:a03:332::19)
 by PH7PR12MB7967.namprd12.prod.outlook.com (2603:10b6:510:273::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 22:08:29 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:a03:332:cafe::8f) by SJ0PR05CA0074.outlook.office365.com
 (2603:10b6:a03:332::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.4 via Frontend Transport; Tue, 8
 Dec 2026 22:08:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 22:08:28 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 16:08:28 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Tue, 8 Dec 2026 16:08:09 -0600
Subject: [PATCH] drm/amdgpu: add an apu sysfs file
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
X-B4-Tracking: v=1; b=H4sIAMh/GGsC/yXMTQrCMBBA4auUWTuQn5qKVxEXMRnjFBolEyVQe
 vdGXX6L91YQKkwC52GFQh8WfuYOfRggPHxOhBy7wSjjtFEn9EtEqT5xThjLgplaRaf00VtnwzR
 a6Omr0J3bb3u5/i3v20yhfl+wbTtAQqS/eAAAAA==
X-Change-ID: 20261208-amd-staging-drm-next-6015a363c743
To: <amd-gfx@lists.freedesktop.org>
CC: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, "Mario
 Limonciello" <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|PH7PR12MB7967:EE_
X-MS-Office365-Filtering-Correlation-Id: d86e389a-7df4-409b-ba6a-08df5577c9f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|10067099003|56012099006|261021121427099003|261009223027099003|261026121527099003|261102123227099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 06sngQRmeQujs8o8147K0w7gKOvwkDzYqm0KJb5EhF4ZeKiqv5Az4WqwGKmLyw2CodldFeFOh2/fVr1h+xzpSxBfQT9S2yvbcXcUX4FEVDVpfbLFWnhGJ0rn1fO2ViHodQ69r1Ked97D+xhucnxM4fnoCgt6JDSbClSSUwV57iL0rx/bSwg9Kq02lahgyv04lTuvHcZDhPDBdQKdot1urakxuxaq1sdrftBPQ4/hLDUt2hxwkUZO8Nb0pyTlQHO3kqaksqVPGEXHNIl3C7Q4x/tIB2vSc5XNgJDQ8fPNZhV4eb/95lBMekFRKcFflFSGKe8eJuaXqYep8WMfguQCOclAbbpO7DHykhA/n/NP3MwXo0KN18W0UHkz/HotPzrEWPvH1bJrQh+BjD4L9U4zBXkSb3qv8SRcioE6DDAs+r885KZyG70Q1Ev5tDCKWfaAbxrTda1Kj0gCXUQtNezQM5uRjes+CnPwIvyRajujm0y9OOXSYq4TpBxyD96yu4o+6KasUEYystVMO2R5zMBgGBymMkBcveE+ECT9U0nsvDGpYJckRyThhI8DD3Rvyd2rb0OKfAcpuhPIJX9g0fOz4b/k58VJimWs8fKkfoKr+2sxZhPoVBG7kapJWJybXeVnNkZv0jmSyEGRip36h53kHM50gFPPqvJpLxTBRjJyrdDlc4WyBJqxWufW8gusmdCfPf+p9Gq71TA9Y5MJgpeyUw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: c26KGuqMmTdaMh+zy6w9DQGQ5lWcsauUe+0xffU3DaDnPRhMYevWJjW+1DPEJwAjMZMTdp1IRB53J/ZrCwlgex4Ab4P9ptaiOiBqnWxRR3KU4//QUtUNMBi1l6MW9RmoM/cdEdOGbLTFkOi4QsmBs+O9/2ck2YwzsVzmKQ0z4IJo6NY2QQFsLMbLp9Eq+3NJSoE36ukPGFWQZXNTQ5MahR+gVWuDtdXP/eorHFvFfJy8lw5UKgus+zR/0YIL0Shn1EJNeZbzBQEDeYKIYbDLE6zb2qxJwkyyPoZ4WY9bRIKHH8Adza0iZe+mL42k8s+Hq0zvYQFobRhFnjb7ebLWjzK9JrSg/OnUqAEaH2emgTsYc+D34SRKfWqcL6bNjkCtewmlPJD0E3tT7iOMseGg1hwXBVqGsUCYTCDgmI4KLRzPI7dZGsgv8bqFmllvdXLv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 22:08:28.6599 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d86e389a-7df4-409b-ba6a-08df5577c9f5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7967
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Scripting software currently has no direct way to tell whether an amdgpu
device is an APU or a dGPU, and has to infer it from heuristics such as
the presence of other sysfs files or PCI IDs.  Lower level software
could use an IOCTL.

Add a read-only apu file that reports 1 for an APU and 0 for a discrete
GPU, and document it in the amdgpu driver-misc documentation.

Suggested-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 Documentation/gpu/amdgpu/driver-misc.rst   |  6 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 26 ++++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    |  1 +
 4 files changed, 34 insertions(+)

diff --git a/Documentation/gpu/amdgpu/driver-misc.rst b/Documentation/gpu/amdgpu/driver-misc.rst
index e1a964c3add2a..b5648d96635f9 100644
--- a/Documentation/gpu/amdgpu/driver-misc.rst
+++ b/Documentation/gpu/amdgpu/driver-misc.rst
@@ -50,6 +50,12 @@ board_info
 .. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
    :doc: board_info
 
+apu
+---
+
+.. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+   :doc: apu
+
 GPU Memory Usage Information
 ============================
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa63a0b..5c0cae9fa86d0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1357,6 +1357,7 @@ int amdgpu_in_reset(struct amdgpu_device *adev);
 extern const struct attribute_group amdgpu_vram_mgr_attr_group;
 extern const struct attribute_group amdgpu_gtt_mgr_attr_group;
 extern const struct attribute_group amdgpu_flash_attr_group;
+extern const struct attribute_group amdgpu_asic_type_attrs_group;
 
 void amdgpu_set_init_level(struct amdgpu_device *adev,
 			   enum amdgpu_init_lvl_id lvl);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea265f7..e7a9dded71c39 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -372,6 +372,23 @@ static ssize_t amdgpu_device_get_board_info(struct device *dev,
 
 static DEVICE_ATTR(board_info, 0444, amdgpu_device_get_board_info, NULL);
 
+/**
+ * DOC: apu
+ *
+ * This is a read-only file that indicates whether the GPU is an APU
+ * (integrated GPU sharing system memory) or a discrete GPU. It returns
+ * 1 for an APU and 0 for a discrete GPU.
+ */
+static ssize_t apu_show(struct device *dev,
+			   struct device_attribute *attr, char *buf)
+{
+	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct amdgpu_device *adev = drm_to_adev(ddev);
+
+	return sysfs_emit(buf, "%d\n", !!(adev->flags & AMD_IS_APU));
+}
+static DEVICE_ATTR_RO(apu);
+
 static struct attribute *amdgpu_board_attrs[] = {
 	&dev_attr_board_info.attr,
 	NULL,
@@ -395,6 +412,15 @@ static const struct attribute_group amdgpu_board_attrs_group = {
 	.is_visible = amdgpu_board_attrs_is_visible
 };
 
+static struct attribute *amdgpu_asic_type_attrs[] = {
+	&dev_attr_apu.attr,
+	NULL,
+};
+
+const struct attribute_group amdgpu_asic_type_attrs_group = {
+	.attrs = amdgpu_asic_type_attrs,
+};
+
 /**
  * DOC: uma/carveout_options
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 60d1c194d8cff..df602b9bbdea8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3272,6 +3272,7 @@ static const struct attribute_group *amdgpu_sysfs_groups[] = {
 	&amdgpu_vram_mgr_attr_group,
 	&amdgpu_gtt_mgr_attr_group,
 	&amdgpu_flash_attr_group,
+	&amdgpu_asic_type_attrs_group,
 	NULL,
 };
 

---
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
change-id: 20261208-amd-staging-drm-next-6015a363c743

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

