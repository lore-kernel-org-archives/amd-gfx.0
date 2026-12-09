Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B7E606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 01:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZdPPxJEU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5037A10E6E2;
	Wed,  9 Dec 2026 01:39:36 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE6DE10E6E2
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 01:39:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N0GiFvkzDP0zhBOYazhdVSR67VZmP+q91GeXgQ+x2ykpND+KNg6flOBzxsYS/4zgl4IeFj3Q7aD1ktr/QbQN0GmJOHu+LXG2O7lgov9DWh2NxgDajv/m7jltHx0STi7ND7k2WbetDeRBp8II79qDwG+ZievrYTJ8VY4DG6uLdqBPQ0PGieWyuGnku5BpoLrWToamuN5XNurRBnzLKwJITNmU0zQpu4bkUL9nRazdy8sQyOuMNMmAXuXzrLk8NTk2VKUnodUA6h1bgHocu9YTYpcHVy9U2AcJBf9IBw8pYSrBK7Sc4bKATFJVwYrzCptrU6K1iDG7PtVaR+KRi1Pgeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ovGHqT0vbiLmH/2oEeCtJhFHUbbquLvh10xeL0o9c5E=;
 b=gtBcXJT1RCvLYfEJv830sXlX2F0/6pZLP8yAJKcarPZ8pn9y9yjHU+BdtKEpo/1XQI+NilRLWhi8ezmTa+bvHEKvjpH3SIa6Lr/me52Vb96U9UfwEmI2cwbZI6IsVeUoO8v0M/0Ri/w0L2SYESAo+Qm5pBvgo6URJVBkHj59sJDroEf9uFx9bJ/lPgFC11JaZ2/jN/HHS+gNX8Iv6Gchh0uX9Ocr9FmKe7/BUvRTwvso6k3dhmPtX+CMpUfTUPDBi8GakkToMOTUf3EZLLWtmCqA+a5XLZrCzldVcYEo2b50oibILTgylk6DuY7Y+vXhw6c1rr2AzFIzeAXMj5zOFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ovGHqT0vbiLmH/2oEeCtJhFHUbbquLvh10xeL0o9c5E=;
 b=ZdPPxJEUT3HH6QgMujln9eBpRhjqIhnD5j0gNgWGy16sUju+T9P7K7uDDO60ZFLkVzbTiX7iBvCW/7DY6pWh7tLLv3TTq1RWIzRiqRLlSm1GZdBrXg0Nw3kg/KP8sIxBiD2n6ICbqhRJQhx2oMeUsQ7DPHSBXH1snb3GWtDgQwA=
Received: from CH2PR16CA0017.namprd16.prod.outlook.com (2603:10b6:610:50::27)
 by IA1PR12MB8240.namprd12.prod.outlook.com (2603:10b6:208:3f2::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:39:20 +0000
Received: from BN2PEPF0000A803.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::3a) by CH2PR16CA0017.outlook.office365.com
 (2603:10b6:610:50::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 01:39:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A803.mail.protection.outlook.com (10.167.245.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 01:39:19 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 19:39:19 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 19:39:19 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 19:39:12 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>, Felix Kuehling <felix.kuehling@amd.com>
Subject: [PATCH v4 1/2] drm/amdkfd: Report the full SDMA firmware version
Date: Wed, 9 Dec 2026 09:38:31 +0800
Message-ID: <20261209013912.3102716-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A803:EE_|IA1PR12MB8240:EE_
X-MS-Office365-Filtering-Correlation-Id: 237669c0-152a-4d3b-277d-08df55953ea0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: YCV+Yfg8hlJtJbWBzZyy/1ISoFUTMCFXXLFryHB7XofnPlFMJXxwYEoiRSCiy3JbC6PxWZQKLP8/qN1Rdub1VOERReTT3vW4rMqtSWa/ry6UfZFOBcTVPuH98pQ74/kpMMKM5tFfCuu4MdQtGv3WX62lloj085t5uuNDFcjl2AkZ1FB4+sUUB64ktxTYWQ6RN3YmXh0bQYNO0H/+yuv/k1wKFsbcLsf+3yvF9XTi/rgMedVq5cL0gHbUUhvHmVDDg67irWdRd7l46NHyJHm16ldaD8XJjlr28zH/dpFohwbn2cYMaWt9RkXXly0127/BwA1RYwUq3plYYwE/DH+WPN8OARBAaKfIfekQZIW3RzERByrqojEfKbFK99OOm4JN1I1tOtXXeCYbaCE/ySKQ/0aOxHvVX+LZCEVdgTyF9TMO/jXym65739zsibM4v2PHzyyF8h/aMQwDwMm2KnfwTexxtt6RiGk/iIc9IEUirPaPLNr+4g5nTdnKFw9u6McRz4gaWRx02Fx5YCUtr/F3bOJRemPgZLsljocL2yIrf9as4Ji/J8dFuSeZu95WiGDF8Nb1k17E0LlUM5IWanIBaEXRRMPRu+hVe9d55WqmniV2BNNFr8uvrxw2ns3CY/hy/wu72A9MNU8tWefiEUyJjX3LFCVq8XsguBxKFZLSB9h/mNIJ9hWnwIIob0cAm5CIpEL607m0lp4OojEpZnHRcQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lPZ3A4uvrbZE1l7PomoEQtv5ehae9ZKNU01wJJul3CPL0rVY3bqGwbm55eOnVaVQWSomPxhTTZwNGXCapIWhXeXoGVZqxAflJ+mCXxNhciW4L7uX755Uj+X29CIOizkjlYh7SudYAG5mVVDJwrmWn1QwWiceWU1YeKxat+oK5b1DWWft6aJeKzzWMfI8ZsXJYs5JAdT0FO5MH5MDSe90KI9roBB/lBXxqvi3ZlGF4I849M+znXjuULhOhLM7E+dF/IOWqKae4XtGyV/FoeWfTraFqHVMlfkQq2RyNFM6CGK7j8lx5iovRpFRXO0y3/X2xXbqL834l9O3u1dZ2nmkVthYRrYxuj0IrmXw7WD3Jvrrh8u4c5fEawkNVl2W5M/oAS9nUvPKd/Dl6G9HhQpHV2vtFkX6pps5paIC1pb31xuF8kDk1BMVYJg1BRm2AUIj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:39:19.8625 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 237669c0-152a-4d3b-277d-08df55953ea0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A803.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8240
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

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Store the full 32-bit value returned by
amdgpu_amdkfd_get_fw_version(). Use the same width for MEC and MEC2,
which KFD reads through the same getter.

v3: Also widen the MEC and MEC2 firmware version fields to 32 bits
v4: Print firmware versions as unsigned in the PCI atomics diagnostic.

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d..22bc4643c8fe 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -802,7 +802,7 @@ bool kgd2kfd_device_init(struct kfd_dev *kfd,
 	    (!kfd->device_info.no_atomic_fw_version ||
 	     kfd->mec_fw_version < kfd->device_info.no_atomic_fw_version)) {
 		dev_info(kfd_device,
-			 "skipped device %x:%x, PCI rejects atomics %d<%d\n",
+			 "skipped device %x:%x, PCI rejects atomics %u<%u\n",
 			 kfd->adev->pdev->vendor, kfd->adev->pdev->device,
 			 kfd->mec_fw_version,
 			 kfd->device_info.no_atomic_fw_version);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..291d7b89ca8e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -354,9 +354,9 @@ struct kfd_dev {
 	bool init_complete;
 
 	/* Firmware versions */
-	uint16_t mec_fw_version;
-	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t mec_fw_version;
+	uint32_t mec2_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;
-- 
2.50.1

