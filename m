Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883B8606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x0v3IHuy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21047112A3A;
	Thu, 17 Dec 2026 06:34:49 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012005.outbound.protection.outlook.com [52.101.48.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B385B112A94
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kuobl1MAQeLFVnKR1Dmz51QPexVFcZK/DPDOqrq75H8dV8FzlzQ825/6hOlmc9ZgaEctSbdGK+c5oV3jXeswL9UxrdXuRWUDEeiUSna7/CtxXwao0qzxybFvNwXq5pFuUYl9mnsrLaQ4aZ5TBihhXyPiaqUerr8ncQLCyn03lbnO9KCOJ1dV6NPRFbXtmSN4h5IQPagCJIOo+QhIoNsE0PMSzJpFusSH9Buz8XJZParoINdG5WNGkkYEQdcfuQAaMXNBggHbv70C4Ukt5xjxiAiF092wXy0O2thZwTwWqodpQgzV60gcop70pzPCxL74z8kfxFp6Zes5XxSTwdq7wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EsVCbH1eSiHo0WvtAWiJx9vtGoA2IgjoFcMGK83J4go=;
 b=wlG0tM592ALhNBHLvpSR8cD4fKIp64bQ/GjR81i/os3s/wxgxOk19UAkP08bz9SD4DmXNCjhLsKIu+ICkFxLKFm9+eirY53yMj7UbSJ1QpxWlBpVoX8TBSbm2T1wSOCgIPLdMd1aaNMpU6CMYfbcavHjrR5B+woW9rWBfsm0JIe/JtsaN7bn/a6BJFDSx8+4u73F2n9AuCoP2/kmZUhs3OlRdd1PwUTCyfIXLWlO44Upi2zDgJXQ5kFpRdxVeYC6loOZD0+AQDUJzUKtKRiOaZe3IHPcyvxvaANV5mRl9vQ3nD5G7SN2ZikQh0iFubJ7B/dajw9Dp7IcITSgzbYHzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EsVCbH1eSiHo0WvtAWiJx9vtGoA2IgjoFcMGK83J4go=;
 b=x0v3IHuyUrwKd//GnK3CZx5V/ezPOPslXSIaLGsuonK/SRHWGajAt8GCM/4zogKN/rriwym14I42p2GOf1WipziOsLTv57wmnpkC00Pu+ec3qMntJ9X7+lJa3R6rTX9KadPe4J/aZ+cIN+ytogIkAgyS0MWlDVeY/L+U2oYmKI4=
Received: from DS1PR04CA0012.namprd04.prod.outlook.com (2603:10b6:8:44f::7) by
 DSSPR12MB999237.namprd12.prod.outlook.com (2603:10b6:8:377::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 17 Dec 2026 06:34:37 +0000
Received: from DS2PEPF00006E25.namprd05.prod.outlook.com
 (2603:10b6:8:44f:cafe::5f) by DS1PR04CA0012.outlook.office365.com
 (2603:10b6:8:44f::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E25.mail.protection.outlook.com (10.167.23.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:37 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 22:34:35 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:33 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 13/14] drm/amdgpu/gfx11: enable the gfx engine soft reset
Date: Thu, 17 Dec 2026 14:33:03 +0800
Message-ID: <20261217063402.2388301-13-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E25:EE_|DSSPR12MB999237:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d31ec45-9667-4ca4-fe54-08df5c07d284
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|11063799006|56012099006|22082099003|18002099003|10067099003|261009223027099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: yopCUzt7cTAe5+a25ol6dmvtw5QILAajWEzf+pe4IN8LabcYBejxeQxtJ5vYiIrEkhbuXFPQ1qJ6k3eU0/24kuH/LSBCK4dqSKw3q2yNg3AWqmH7loHenzAoVBXw/ZctHdStXHZdxAqrCOFhsUaJu+XNR1qq/itYKLWgCBpQBZIrEsKfr5eOLJWbPf6xi3t2SBgcVGmyJOZSH1sbUbF943mP3CrKKdbYycG81kNu6N0h50kXaweWjoKpOMK5UkdyTYpFaEp/kOZw/NyxAOV+tqsVti++DgA7Dp5C4JAuB3Di73uP3/DkcUILhpi2YyeMKYjmQ1lxEEnBM71rDiMQJe5ibZlAgcy0SCjSFahOK0ekV+VxD9gkmUSHbXHQM0kuQ/UCLRQVSmb2UUMdQogLwkf4WYnmAcUXL1K3YRTVmtfGvHrZ0GJ2Tppb2T3N6kL9SmC9xdwpvEvs7Z2DNaJ4MtSEmq3BwqwUr3vkhcI6nW9w/8iEUjMvRlwAsReS8MXiF77fVA5NMKnXfHVYNb77mrGpc3aR3krMZFy+ESxbW5LZpzapBTJF4/WRCRvay41fqITc+cSrC77TpZTj9CJNbsdXxaMUxe2dscYP22jxfB4z7bCDYysWX9xzKAYvZLZl4g3M3UDrrLUEvhyb86tX9kkoc+SC5pp5pxSDPP/XcdpNAF4CSFnXSVciRFfxt7+Nk7skVmeCgpE3z1DGtZftKg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261009223027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YapwQn0GHPYvdNcjvDWBbJwgMiOeHjiOuQOCyQrQxMXNnKylQy1yI57GwKkSqgGdqvpHH575afVyD/hRW10kre/4FCbr8X2bAFIMQXozRdG1OM4iI4v6I91+bKaKMR51amSkkEZEI3PPHlGuQtyA73QkTsLlP6HfIgjcMnp2NfIRzvq0R6kVaL6gWl9y/2vowd6ZRgIN0TfOQpQSogD7YF8WjnRN+gQiLzqDinAEyv+P/m9v+uPSNpAf4z/IrZwcPXDxM62MzrhXMV9Bk60SZetBjn5IPMhSJnwRNXloVAO78zxV+bA/LHJKu0HNVcgGO6PDLQ0+UavLiOw+lkZjEpwfI7tZ8LFsqGswlYMpI8GXxuzie1Pnh/jiyyJ5spHWNCJeyUodc/FWI6NfNg++b/rUVCwDLDBkhnCcV4fJr+3q5EKZfTsVOfIkL4Jn9s+J
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:37.5890 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d31ec45-9667-4ca4-fe54-08df5c07d284
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E25.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR12MB999237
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow a failed kernel GFX ring reset to fall back to an engine reset
on non-VF devices with MES. Compute work continued across the reset on
Strix Halo and Krackan. On Navi31, compute stalled. On Phoenix, PFP
did not go idle.

v4: Allow F32 firmware and drop the async GFX ring check (Timur).
v6: Limit support to GC 11.5.1 and 11.5.3 with kernel GFX queues.
    In user-queue-only mode, MES needs HQD 0 after clear-state setup.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index f52fe1ff1d12..44dfe366a1e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1961,6 +1961,13 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	/* Only on the GC versions it was verified on */
+	if ((amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(11, 5, 1) ||
+	     amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(11, 5, 3)) &&
+	    !amdgpu_sriov_vf(adev) && adev->enable_mes && !adev->gfx.disable_kq &&
+	    !adev->debug_disable_ip_block_soft_reset)
+		adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET;
+
 	if (!adev->enable_mes_kiq) {
 		r = amdgpu_gfx_kiq_init(adev, GFX11_MEC_HPD_SIZE, 0);
 		if (r) {
-- 
2.50.1

