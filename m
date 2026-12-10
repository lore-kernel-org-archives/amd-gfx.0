Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1571C606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 06:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FFvbTkTk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC95B10E1BF;
	Thu, 10 Dec 2026 06:20:47 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010033.outbound.protection.outlook.com [52.101.61.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E389110E1BF
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 06:20:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DZayrCFuLHFJ+jlyoDaYt26mzc/HbUYRTWTdJy1rqTckE+uYdnzVlpaNlnvETD8rZWpAM9wmEA/gZblvofiqG6kjPir6p4PNCLCn4mn7W1zlSr0y9f6Z/hq9zolBYoZ6fp9SiTOPLTOFFAM1afBc1SQy9j6KO6y4cMQQoZptQcpX2lzVAASXCRtx2wlTxbIJqtKzmxiNuYx8l+yl9zi/na6UDPh01GC8s1nUlwbh6OMdTnVni8F+QqygUdQj06T/KZdTE/ZYu/6Zw/86F4R5aWvmM8oowavaSOqUiPxvoVIVnrk7GFHTv/hzMWkj6lQk6GmlgXftVygoGUkLLR0qZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6iLMXKD6zVyZHjkMOhEqhdkQALkJ7cbipnQeVK4U7Ks=;
 b=qq+u3rYg0U3Ehl4fL5JWpniVWL1IkhC3AtqYFF/n21BSvZjslptv/sCGWA7xLgMZPZj3b9iDIeQueXvaoIQHmIcQDqAT9jWq2ZNpepJmmvmZABDnTq5U0j9Ii9vZHQNApLGrMJwzmHWorkIXM6tYbW2nw+++d6gb7Y8yXxpfu6d7bxwwbKnJZrb2Vn57t9GEjTYcIIbpx7CoECGB9f+fojp1rvTYqi66rK9JKgtQbwogFZGECoSsmqvq0Etqgd72RVmoTlLKJcbJ3aODc6kitgFf/4k0Ue4dUgrdSzK0jfQpRsF2hcMkl6uHtsGHq34grKgTLxz+Uo+qTOwB2aPEwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6iLMXKD6zVyZHjkMOhEqhdkQALkJ7cbipnQeVK4U7Ks=;
 b=FFvbTkTk7qKE/RnNyfZF2jwJa8qHLY0vq557CpHijSTstpdiLW/bcrRFpe23C8crFvBnsz2f3u6X+JJG8vNHqD9Y+f2QfrJWF15+NFARV/vDP32nPLAjYn0vCIdUNe2dLQIadGOVbW17Gb23g4ILWy2lQKaFQKxFDrYLmsXGCoA=
Received: from CYZPR14CA0022.namprd14.prod.outlook.com (2603:10b6:930:8f::19)
 by IA1PR12MB9523.namprd12.prod.outlook.com (2603:10b6:208:595::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 06:20:33 +0000
Received: from CY8PEPF0000005C.namprd21.prod.outlook.com
 (2603:10b6:930:8f:cafe::25) by CYZPR14CA0022.outlook.office365.com
 (2603:10b6:930:8f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 06:20:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF0000005C.mail.protection.outlook.com (10.167.247.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.0 via Frontend Transport; Thu, 10 Dec 2026 06:20:32 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 00:20:32 -0600
Received: from yubiwang-dev-linux.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 10 Dec 2026 00:20:30 -0600
From: YuBiao Wang <YuBiao.Wang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Lijo.Lazar@amd.com>, <Emily.Deng@amd.com>, <Christian.Koenig@amd.com>,
 <Victor.Skvortsov@amd.com>, YuBiao Wang <YuBiao.Wang@amd.com>
Subject: [PATCH] drm/amdgpu: Use the physical XCC instance in
 gmc_v12_1_flush_vm_hub
Date: Thu, 10 Dec 2026 14:20:30 +0800
Message-ID: <20261210062030.3586649-1-YuBiao.Wang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005C:EE_|IA1PR12MB9523:EE_
X-MS-Office365-Filtering-Correlation-Id: 01dd9134-8609-4582-dad5-08df5685b226
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|10067099003|18002099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Y1kp8oIyzSroMYOwKI4khQR2MRYCAmlZV2ns1oykW0b6j6v/Hu3kRTi6m15uxM4ZfGg0iHZ32xtR3gOVxyryyq/2oUXDqWpDIzdunv06cNt6DCItRrhAIjqiC7DQVAAcZuQcjnI8csK2CETk5Q21C2bew7xUnuDw/1Zgy79+RYBTQ9brhmEDnm8hk1QWbHcXxMr2esbeNpo9K2bBIFU+VgMLiOeCRZs923hWmAmN+I3eBJJPbPWJGrihIYAHY3fdTmQBo2TYiCx3OViM2JCPvyyxYiHjYUeGJchSZpkzij8EJTfyYU63aBrs25zYOu8opYNJzX5vN6EpXQk1oN/LJvGV7c2pbT/qNYhfa9hymZw0FsG1jK44+UpxhEehcZaa1QLTLgsdq1SeKUqmFMjO06Q4R7oy3DFbFItoA6QheNGr+v90l34AcHdtGGED97nqezMMmXbzzK+GwHqddseXFu4Zjip/Pmkbot3E8MV2dpi8EJ3o1FzHHNlbFu7ExFS8ossYLnSBjNc4tXwgtZ0JFoHrW+B93mfGiu3a4A/AytQ8zNtrR8p/mEKGMeTrpbW69F4DtNbZ7IWG7ovvTQ+WAyFrBXW6M4y72ZGKpLI+i+QphBRRfLHt1N7XoSYiZUPp+wiH5t7mO2elh+hCiLFWpI1UgxS72emvSLZW0kTkDcgdDwloJYs/Y9VFhSsRYnmTptwEO7+JEVaY/TAFg1sRXw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(10067099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5yooifFRdqj1nF6PqgfJucZbHUwlAkwn3Jnd0CdJK5XfVJ0UvZP3hNhAvY9iWs8hqVAGFQAnYl4qYo+RPy/dlSjQyAZwigwGG5QrXJMwih86LAJT2QdU1SSLi5IvE8zZYQhQYjRLrOQUQZ2mJDhqXuvDHcPJOg1R7vNNxe0diPX+7aYIDUaXgkHsPhAE1empB6rYzH9Wm5c8PdXfECTq53rv1fcPO1z7uxUA3Td3fVViP8sNQhjVQoEybe5xfH+zQ3AANR6vCB5Un8r3BaU7zCnSdUTa6oJ1sBhT6wplucQDakrTSj8Q0cPQe0cUUXAema14FKJF7L8jtvyvVrOmOOFkdZoHHu+ifBRGPH97ckoQwcqbpzQRFMhgl5gMQiI1Yryn9C5vMiTtuE/GqP5uIqAMFKFNyo6tMwdZorFJDkqDqCKxD+2DnOhjs/ZZxlQ6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:20:32.8540 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01dd9134-8609-4582-dad5-08df5685b226
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9523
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

The GFXHUB flush passes the logical hub index as the register access
instance, so on a VF with harvested XCCs the RLCG/VFi path selects the
wrong XCC and rejects harvested ones ("VFi invalid XCC"). Map the hub
index through GET_INST(GC, ...) before using it.

Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
index 507a9c52ccd1..d8ddde97dc9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
@@ -295,7 +295,8 @@ static void gmc_v12_1_flush_vm_hub(struct amdgpu_device *adev, uint32_t vmid,
 	unsigned int i;
 	u32 inst;
 
-	inst = AMDGPU_IS_GFXHUB(vmhub) ? vmhub - AMDGPU_GFXHUB_START : 0;
+	inst = AMDGPU_IS_GFXHUB(vmhub) ?
+	       GET_INST(GC, vmhub - AMDGPU_GFXHUB_START) : 0;
 
 	spin_lock(&adev->gmc.invalidate_lock);
 
-- 
2.34.1

