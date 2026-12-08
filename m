Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC18606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 05:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kXQRqXBh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0646310E6C1;
	Tue,  8 Dec 2026 05:04:36 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010059.outbound.protection.outlook.com [52.101.56.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D762F10E6C1
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 05:04:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlP5EHQkvB5/pRi08Yo6CoGtHJMWhadCJFiHWCENTeYYzRgK/pZjxvdouSIf4argRZAkq1lEneik2fzrVG+4MF3T0YlCfpu3ugTcOOtkFoJLCudEsJIJ+8gYAFVuYPkQpVoDpFUqeDwKGTyxP5n6tDIQbNcWRwQNN/6mHZBLBGA7xEVT9Lvm2oBQ5Rbr3GAfmHSfFq1VANg2vymXo5t6pEp1HSH2yrzkAg+wu/n/SqsUvFBxMV+5qLxf8P83M+0VGVeEbASF9vGvPC/OpdnDhg8Np0uKieyt+SUY9Zw/lQU05blVJ7wfmf/gJP8uumdP88xulEhABfvu4A8Jh9CdBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rkiqDSrgjLHolXZNOhWwHQSngoF8R0hd2rDapjOWG6w=;
 b=nie2+D49fbWz7dbR6ZQNMFo7cqzeP/RrwhBqhFIBva4/5CtrBId9Y402QiWZRfF/l1oVvVJqxN0CcS8Q0X0auXB1jvd7PIOj9cTxrzruCuubROepNfrEN1BfU0NE9y96PuzKiT6bLwaoKaMX2QZOkhPy44mMjfE/BaTcEZytM00n0H9Kk8DHsp8mb3GkEFIfloVGv1QHRpm0Vq4kPqKt4ioli39wEGDGbYT+OfKrIpSB78m+F46LNgb88735Xw1wetN7KK5ZCcNK+Wmmpsk3I/Au1g6vZx2tubjrPUyZ4LzqO8RG4cDMcHWzgyKcZvIl/IZjVPBKNsZVomu1hrc0Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rkiqDSrgjLHolXZNOhWwHQSngoF8R0hd2rDapjOWG6w=;
 b=kXQRqXBh7YhfoTMkXK/MBkXKaVqqgD8/1qnDmuRWw7JPr5x/7rwMKPvR1NWqmWBl/ppa0akg58XcHdfGoH6p7LxYDfQAE6E7XsRLiQVShZMIcaQNeNLhGnMgLWNpjgPe7I+wW0s30xDbN7BLS3IJcUzCLZ+G8VuzH48Yz9Abbgw=
Received: from CH8P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::33)
 by DM4PR12MB6010.namprd12.prod.outlook.com (2603:10b6:8:6a::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 05:04:25 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:610:25c:cafe::5) by CH8P221CA0022.outlook.office365.com
 (2603:10b6:610:25c::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 05:04:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:04:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 23:04:24 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 23:04:24 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 23:04:23 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH v2 1/2] drm/amdkfd: Report the full SDMA firmware version
Date: Tue, 8 Dec 2026 13:03:45 +0800
Message-ID: <20261208050422.2297455-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|DM4PR12MB6010:EE_
X-MS-Office365-Filtering-Correlation-Id: a3e40985-2e65-4031-d5bb-08df54e8baa9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: I6BKB6hCerRpdG4z0cMwVXWSzTmFvsB+kw7yE7tWT0KJpTREwezA9aNGZyOyroVFPCXirtiZY4hah/YXGnEPlT7Ej9HLt3WdMD8qmESTTiU+1zzXGgdxh22MeHoKdayegXnL/obOjsVvCrx4b7fHzT+I7VJE1ik6smX9OCUqV8jbp2OQNlZCDa3JNZMyPBXkzciYaD2MLWVip01Cl2xx16r4jxll8+448AEes6L/bLH3llut4pA9tQWkum4oyJYEDIEz8STRGmxlB9S1Al0HyIDUlmUYTzjXbSMcU9qifI8/nkV3VEs5st23W7vw3g9k3TBbl+Zi6WCFlbCKDxIYiyb4Uh7BYetTbxBplckAhlTfhruVyTfe5T8wZwRSkwpTGyuPfwKkUFzQAVWfDU6CYBjJCnGIa/QzdtU2EtG7S3VyNFBvHEtBk9trQVaAdKVPRq3dq79tuO5zLlt6ntQGBPOZrvl/sulRohPGq/CZ823TxXl8KoEyamNWsD0BcWnns3KZwHY3AWZSJCYuUswZiF7EairBfwPGlBZDRjYliSKP/P3hi6oF5eS+oYkKW44z4VquMpriMltMhR9HQwEKLCRaNPml/j9YzIiPpQt15HWAOZdosmCtArf77xvuoUPIqW7A/dUzqSairGhu7U5KvELfRa6na2YLlaCIgSs7/nhwDtIKHcJY33r96vcCaF4Hh97uzwaThZcw70aPJz+puw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fVBuboVqUhISqveW7Xqu9KbG+Hndi6y7jcE5E3YgdRP8KPSa7hQVN09nYxfh5Q6XCYtpv6ZTGKSbDIpNvtTnMovDy2oy9JV8ByabnTQyG/TZhUq0+ZUqYpe4qqgqlkTt36+J+I5Pp7AumVx2//QJ8nBakayPxYCwOU6ey/gmD15c8rxxAlRor7cIXBWbG30AimSRms8WyegWTS87hQpC44uUYZikp/RBjq6J8NoL7LRV+Mr4mfGg/jzQODt5Mj5Rj56nBrlC3s02MjuxAU+i+y9kXM99ssyTlo5L8mzm6uPOlYz/fAg6os7MVgCFM70a7nWOz14uN3MD6RqcZm8qr/REQ0H4niX7I8UBpeFPEoFcI0Bm3FJQjufRvjnVWDb+Ls7gRLGl9Rs0M36iBLSMtoaH+LUZqDbUI6Ah55TQtKWMjqkupN/+pg0B18yGQpuI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:04:25.0037 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3e40985-2e65-4031-d5bb-08df54e8baa9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6010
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

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Widen sdma_fw_version to 32 bits.

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..df6e31185b6d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -356,7 +356,7 @@ struct kfd_dev {
 	/* Firmware versions */
 	uint16_t mec_fw_version;
 	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;
-- 
2.50.1

