Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB95606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 06:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IvmTjg5D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88B3710E244;
	Mon, 30 Nov 2026 06:27:14 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011060.outbound.protection.outlook.com [52.101.62.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1AAB10E244
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 06:27:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oDYHn4LUX5S8ord5kpnUKOID4At1aEKgCT4fts0y5zniurdLU+ROgDpOvwo1JJN0pOVOgNCqFq1tOy7OeZWp7NOZB5S1qZDT+aZVFk+g/Hkxyx+nFCSxmXYrAXXuH1WmizQW++EzEkFTyltIxI/a7PWm0GdnRvhvOYeaZRDhwjQ5evws7ZpaN5XzgTK+50Af4DV7NGEhqQcPnkNcbNLUBg417KK55j+FndkFBnumfEUSDlZu9ELJHu5Ey38lWWcjQ1duQgA2GAE56XbONeT+XxRNo5Z6SOLK/Skb5IGABUWVknoYB9DhIBUg5faDdKpiiXDCdmt5PSzwQ9NIDAGyGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NPvDt8on+Avp2HhRDGrdPuOm0Dzd172wVrokfEqn7ak=;
 b=s0TzRL0oNYbucQSmazFd2/4upQ00D/uSIJRH1/Hw+JC1PhQcCTPcxe1hBPJmcSoXn6p/UUcwtXXWJeKlB1WS6D/QQLCxH6sANlYyRwrECrYpPHDGDdNftonOP41sZ9Fc5hHALpUjdz7yYVZxmhl4pBX6EvWEzHZuDcGriT6yieCHpY9MJugxxNsV7D8dPsGpZn/ccyXVWC7sJxfwSgjvii+Hxticnz3cSaRkXsaBC52S3RNx6+eXImyEoigCIb0pEyZyDb0mmS599E/IAOsUzhb7LPbyU4X8Xi+jy7dgjuL+IhG1ZmYgyXhMbQo6lvm7fG5RZpL4X2HmHfiJ4tQU6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NPvDt8on+Avp2HhRDGrdPuOm0Dzd172wVrokfEqn7ak=;
 b=IvmTjg5DfqfQxUC+uvreBgHT101jqzRIB6TYetB302vWD2xEr8GXFQs+a0Z6J7p9jepaQXHR3u8xdA7aJupogcPCIYtbZAZbh/m3u0QwkkpDBgkJU3Qnmf8zkHP1mNc7Q8iLAxjD28GwZbVlhncdWkQ7o9EdJsHL/ag5y3fgHW8=
Received: from BN0PR04CA0132.namprd04.prod.outlook.com (2603:10b6:408:ed::17)
 by DM4PR12MB5842.namprd12.prod.outlook.com (2603:10b6:8:65::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:26:08 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:408:ed:cafe::1a) by BN0PR04CA0132.outlook.office365.com
 (2603:10b6:408:ed::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:26:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:26:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 00:26:06 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 00:26:06 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 00:26:05 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Sunil Khatri <sunil.khatri@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH V2 1/2] drm/amdgpu: reject userptr BOs as userqueue write
 pointers
Date: Mon, 30 Nov 2026 14:25:37 +0800
Message-ID: <20261130062604.1921479-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|DM4PR12MB5842:EE_
X-MS-Office365-Filtering-Correlation-Id: 5344c0b9-230d-41fe-b11d-08df4eaad12c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: FUHuMFUcUtGfCrrqcgpUptQKDIxC0vikKt/fip5XLe9qUUHuL2izG9zq/0xR1cfdOPpYnqelZl+/c+i1o72xIB1bH0SgVTiL+wxeLT6KWR62+4YS6Akxe5G73oEfR9NYLkmyrZ10++8ohf0uFjlviMMx9MXI9zPEbOfALiLaMlC3NEFVTELKG/2NUOSPgUbeZrD55BRsSdrQLaynmZQlJ/aFsz8YIgJNsnyATybVQ4g324NqePk7jQRZUzXYQTZQ844X7kF16+XNv9ce5ODYj2wplhnJE7yqF2RfQXsh+4xViTsPXGnNm6FhwMXqxPuq8tXCr+YpiePZOc7btD5JdhCuLcaJmG6h/Il8nqGTvCAUPL4fBgwNMV7kvpJZMSxf7fokxyUVJ6jlakpz+UyyRSTwtrDQnF3Pgu14+fPQU61O5UyDUY8oXndw48lVO38T4NkQ/SEOi+JPJHS8585fI2Ozci2LKLT/bidZHRyJ20nG9DjL2djgtGMJvVlOv9kvG2woe9Bckcw7BindmZv3Ive9nEcWLdItlIirX6OoUezCXoLs1m+aBcmNgZtfSoWW1uQHQ79Iit8iboDZx0M1NP/EoFmZphKDnZfswyqxMTy/FnE+Bq14/Qmss40+K6cw9DOQYHTm1iQqQTHc5Xe4HmXU+W24IsYrqAxUH/T+DlHyeP5gQQs2SQ39GxhjiNADI3pD1wfAKwEIEKwahnkgrA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8LUiVOqAblL1cWcPukubt+A0g8qQFKUGxFPn5jBda7oovYZPOsw4Pw8rxoy/Y8hkK76MqQgjr8+gKA0fdlIENdaRWHr3w1h23H48JI32QHkooXWhrcXlc/s9/mC9LyAemXKj2enlZyW+1+yi1de66TZa0+6/WrbfyNRQag+aW649vIvOjCiR+5P3BVT7NvfLUjOdcod8GIEIYIL5/4oF+BLfg1adBGEVo1SlBNM/lq8leg8SvP0kTEm3uf5DS8RZ06AABDG1lkvUFfOKBlpd8u254OU8H3WG29QWMLfi8xANiyAJ8nGFlL+oBnRNyl5cwKqLZcTS//+BLAjWgdev+cAa99x7tF+OiRye37uu9UE7BmIctEw74XCNSMDqq6reod/OWv4O2y9PeUao76hvG0aX5hOpjAyzL5CjziC4P9XZggKiWCPaG0u1epOWFMLb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:26:07.0238 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5344c0b9-230d-41fe-b11d-08df4eaad12c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5842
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userptr BOs may not have their pages populated. Reject them before
validating the WPTR BO during queue creation and before CPU mapping it
in USERQ_SIGNAL. The latter also covers remapping the WPTR VA after
queue creation.

Fixes: 7264bc10c7c6 ("drm/amdgpu: dont pin wptr bo instead use eviction fence")
Fixes: a292fdecd728 ("drm/amdgpu: Implement userqueue signal/wait IOCTL")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c | 6 ++++++
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c      | 4 +++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index dd976a50e053..78d33884a1b3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -402,6 +402,12 @@ static int amdgpu_userq_fence_read_wptr(struct amdgpu_device *adev,
 	}
 
 	bo = mapping->bo_va->base.bo;
+	/* Userptr pages may not be populated when reading the WPTR. */
+	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm)) {
+		ret = -EINVAL;
+		goto lock_error;
+	}
+
 	ret = amdgpu_bo_kmap(bo, (void **)&ptr);
 	if (ret) {
 		DRM_ERROR("Failed mapping the userqueue wptr bo");
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 7abb9d95ef59..3d4bc3a902a3 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -73,7 +73,9 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 	}
 
 	wptr_obj->obj = amdgpu_bo_ref(wptr_mapping->bo_va->base.bo);
-	if (wptr_obj->obj->tbo.base.size > PAGE_SIZE) {
+	/* Userptr pages cannot be obtained by ttm_bo_validate(). */
+	if (wptr_obj->obj->tbo.base.size > PAGE_SIZE ||
+	    amdgpu_ttm_tt_is_userptr(wptr_obj->obj->tbo.ttm)) {
 		ret = -EINVAL;
 		goto fail_map;
 	}
-- 
2.50.1

