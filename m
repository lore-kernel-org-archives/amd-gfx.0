Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08132606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ovV11pcV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0E85113965;
	Fri, 18 Dec 2026 18:25:38 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012000.outbound.protection.outlook.com [52.101.53.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA09411396C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:25:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GweVUXW+kPeUGKznZ+kr/c7MSmZf0HZJYtMHFJ10hBLjYh3O9Xpb0iMBP97RK7hLZ09tC3Fav40L8CmkbJqXY5zlHVU/2RjiAz9HqxKyqkkuH77CnaiN9Ic6r7jPOHkLqKc2YPNqD1PfAnFVD6cTBuKoBjpZM8k4/vh/7beDX+CXOpwczAOIR6kZdK+rLW6NVN5zLO/aDa6LjP+/fDfNicfnpXL+5F7Ujv/v6Hz988v/Jc3b4LJdQk4O3cnUlc7RXSvMxcVQNyL+d0KkGwtiWoVjfwlfX1J4/3fxsnHGw1m93yN1DKPCn1XWj0OkCgtRiZqM6sFlKA28bqL55bLIZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7N6pGywCRRCgcBiGdXYWTYX5lMlw7Ab7+FJDFVtfVmo=;
 b=DieFHI9zZHx2bIlFAPsJwQc1hjibzLzDKZ+6tsQsH8nmpe2RAUVQ1UkGXAdofyEr+96g/q3gPMaY47KVvJWlAU0MHkj5gdxKtPUF28iJuAMdt63WSHGbwepiQYqs+3gc528ZcvpuGur+YwJdcIzbfICb3QKQQjjsc5hXFdzaQGAKbPs0sUVlO77kT9HgSILFPsrvmOQRjGW8cfbUHhE/s0vgVStwR9TdfitNzcn816iszoowrAB4NkbnkUaey4w9BmOkmxRb/5vq2fFZAuW2iBbueTMrTVWd7Zxbg87DApRzlgC+Wl1ROq90j1gkVLvbfubfhfueWQeVMJefsFAy/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7N6pGywCRRCgcBiGdXYWTYX5lMlw7Ab7+FJDFVtfVmo=;
 b=ovV11pcV1ak/8iV4uE2C4P+Jv/V8nAdTwH3ybtexahiUPW5rU6iK+sG06UBQoCZv1cmJHbN6907uB6FsQDugOLdRnYbmLV0x2/1uQ/G48JbLyw5sBUIpytzZ3DfvJhczUE81+vDI1IWaYixYkoRO8wT5fHr25VFP4nxg1FT4G+o=
Received: from DS1P220CA0026.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:44c::17) by
 CY8PR12MB7683.namprd12.prod.outlook.com (2603:10b6:930:86::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.10; Fri, 18 Dec 2026 18:25:26 +0000
Received: from DM3PEPF000265BB.namprd04.prod.outlook.com
 (2603:10b6:8:44c:cafe::87) by DS1P220CA0026.outlook.office365.com
 (2603:10b6:8:44c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:25:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BB.mail.protection.outlook.com (10.167.23.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:25:26 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:25:25 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:25:25 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:25:25 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: ZhenGuo Yin <zhenguo.yin@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/4] drm/amdgpu: re-init VPE after VF FLR
Date: Fri, 18 Dec 2026 13:25:16 -0500
Message-ID: <20261218182518.1351640-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182518.1351640-1-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BB:EE_|CY8PR12MB7683:EE_
X-MS-Office365-Filtering-Correlation-Id: b7b5abcd-3750-4e2f-4ab6-08df5d34498b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: X7NRBxlF/Mdkmm+dDZaGenegxWuCZV6PYUWqL+PaQ2MW7W3pQYe+tHhb6tWMH4kYbj0j4cFnM32/f9HKFrRKGgMzkG928t81DMMuoeSsQNwyyly+eyEn5ECYrAW8NK7UpgL1EhDlc0hsLnkzYzkjvONWuKrzUjog/N8NIvG5ARNUwmSxAJlnDYyDfH6HfRHeaYP1fc+mIei8CLbNDSA1KQGAL2mYOgS0vaneiK4CJSHht6JBe6wOc2yMzAEsQL+mz7krxjZQetLTjH45khuWkcK3NvA79WZtDFVmXcpMr3b/f42WO5CHXkoJySX0dNAofRLZ+YjpNR9c8W/hVYPPHuosITCe1/ctVBbeq3avMNGb5UV/L80gz3ymAxSNQitqUiPzxnc0xOv5hLsVGvU/8jfuNw1BmXoolZ+qpfU5dMlhagtOJZ6wu8L3E7j/WgLPpZPfe1wF48Baz770oHKvV6gD4xP9SP8I/q1uYOfwAAkUTnIx1P/qrobi5syEQMvSscJqLQNzVsiGYmBUkQjxXfTeGPOgGNMJRoJBOfPdp1H2mUueYtKuT2lHm0eGU6c/e4lSQJbugTVfNTKdaD3vf8Cx8N63zM6LYZSaZgqN4EO1HhKs4UR39njJMsILBEsowUjsHcgRatNlzg7TuTZulRpLPmQfNLKd5QlXOIhyAzwEMMGxAu7Fct4/dWwvRelzpJrJk0C4eX/Bt980+RW4iw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: M8D63YYC0iXZ9A5GYryEI/8amNnPOCCSVwyYROsiR7TR843Miag2P7Xrj7smqF6JaEba7Dt9IxQGTJUdGIufl6dd7QlLacxolTwtxVyhVFq9Xm90N6qMZ3OdodLSFIEKBjwdSelMdcHuwCjlUBwZngVPqVlvcWdJRUWwfvEUhQ/Gg5cfx76EySnz1CzH8pHRE3i0p+5aphapETKkbcRIg9bKnezTqxCZwXjiCg0d/j85NtuQvpPM8MzeYti/dJZQ6Ac1uGtizydqg5YC/75CVgXELqkvhmDmbsjmuS21ROb4W//FQtw1bf4iszRPQ+oOMgT2E2Pm3dovSDr9i4IEvPmyavTV6TpVj23hu1r5c07lw0Pwxe+Z954ZDI8GG97ha7legi1zNrGG1bgcgjZ+jjbGzPJucKvYGQU2YpXzfUK1V5Hk/HmuB6ji8ni+n9FV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:25:26.2696 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b7b5abcd-3750-4e2f-4ab6-08df5d34498b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7683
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: ZhenGuo Yin <zhenguo.yin@amd.com>

amdgpu_device_ip_reinit_late_sriov() does not include VPE, so VPE is not
re-initialized after a VF FLR. The following IB test times out on the vpe
ring, the reset is retried with a second VF FLR, and VPE stays disabled
until the driver is reloaded.

Add VPE to the late re-init order.

Signed-off-by: ZhenGuo Yin <zhenguo.yin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764a..e727f60375d34 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3354,7 +3354,8 @@ static int amdgpu_device_ip_reinit_late_sriov(struct amdgpu_device *adev)
 		AMD_IP_BLOCK_TYPE_UVD,
 		AMD_IP_BLOCK_TYPE_VCE,
 		AMD_IP_BLOCK_TYPE_VCN,
-		AMD_IP_BLOCK_TYPE_JPEG
+		AMD_IP_BLOCK_TYPE_JPEG,
+		AMD_IP_BLOCK_TYPE_VPE
 	};
 
 	for (i = 0; i < ARRAY_SIZE(ip_order); i++) {
-- 
2.56.1

