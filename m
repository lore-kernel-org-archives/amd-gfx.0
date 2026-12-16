Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C3D606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Kq1UfmI/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75F18112501;
	Wed, 16 Dec 2026 08:14:53 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011028.outbound.protection.outlook.com
 [40.93.194.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BB9F1124FE
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oeYKRivDEpY2+9U9e3NpCnz9ARW5CEC/Fkz4VymHNqSgzGXYDk+RSCbMo3RYhspYpoU8Fd4q7rJAkWMncdbrc3fTKIu+roLvZaEWeZ5juSLXUeCUfK0WJXLXgTNlgXnm6o08Ee47D6lDfI2FY5u6OggGghEP0C55+xDKlC5HYxrcQLVPHiyAHvtrCr1I9q0t48ZxrWxgC6D97i+0iBjrxxh+J/ER32aWCdalmi3FyaTio2GEb0JbCDTu7nJSS5Gu5gxZxLUU+JXmK+tlOMVL0O2D12wVCThfk4DV0bGhfFFnkjlkfXuJyquUfoOn+HfnL9zdkML3IBFXSv3mpEUNnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UihbWigvU5fCMuR/fEOeifPsY69cblxPu+YLpyANXFA=;
 b=MDs43D+l0pYHnsuirQ+yv+L7F1IsALhmCXgfblOI2mVghuY7yEt4Jue9n4pbwFEwEDF5EldJOpToCXa8HCgWAWYkrJ8EKqKriCS92EQJe5kMHQE4EWZj0t84ak+JseAMKlf+zPEzeKiKBPll1X2lPhJFvpSoknrk/G9Ae6Zy08iiUeTzLKOTVgqeUKF4LYtUZIfvf1lzwDF8LIUxiV/ivFolXGyCMvR2HJmTUEsO0d25dVrkHjKn4olbC5Pu3I+RwoDZDboTvszDZRNCLHIplPHatdbhBf8YlgJvcBuL5pIiMIrJ1qPvJbKf6pNuR3TLpTAddFt3DaZAmELbTsiqow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UihbWigvU5fCMuR/fEOeifPsY69cblxPu+YLpyANXFA=;
 b=Kq1UfmI/ONUztROoCKjcziwtrn4XH3sWh8qfPsVLDC1uwS2Jx3Slsx4L2TJumm+6KspaPAAsGFOwG+NK6IxBdibQ13dIv/1zHD00wYENld2kueNib/cKYCspJTRyn5IEMQbSGGm3uaWnMihsovwurXr08mj5lmGWM6zAxsQO4CA=
Received: from CH2PR18CA0028.namprd18.prod.outlook.com (2603:10b6:610:4f::38)
 by DS4PR12MB077728.namprd12.prod.outlook.com (2603:10b6:8:506::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 08:14:39 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:4f:cafe::9c) by CH2PR18CA0028.outlook.office365.com
 (2603:10b6:610:4f::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:39 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:38 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 00:14:38 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:36 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 13/14] drm/amdgpu/gfx12: enable the gfx engine soft reset
Date: Wed, 16 Dec 2026 16:13:25 +0800
Message-ID: <20261216081405.1981029-13-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|DS4PR12MB077728:EE_
X-MS-Office365-Filtering-Correlation-Id: d168e3ef-973f-4293-1d07-08df5b4ca159
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: nqYpYxhxEeaTiHb9Lvr4yBwJIsuJ+/5Tt7ZAyl6zcbuTsf6kLs2vZ/AJhFrOI3bye57tU0kKqUPEyz7TeW5uPEMG2MVY3dmR5j5z2tx7VcOg47j9D+P/sZrn9K0PW5WmiQOmDYWng1jNFfTEFIy9oPB+7JnP6yyc+RKgzgHOnpdclZ6MjwjXmquTZe7t4rXHki9RiUtO5hYW5VrwlodyKzP63W+Y4U/vAEzYVVIDEJDPBSbt/h7vQPLe5FUsVr2x+OQzSJC8tCq/c3xGZIQZjPeHb7zCIW9pbAf2eMukAwBdzsAbplg1+GYiznwYDu15uqTi6bfWS1GgMHllmLoV35R71i/UACZ8A3Ah821KDii0RdmfordjyiJOvSjJRa+scPxysExH24Ny/Js47D5XwDZqo1dRMVX/NiQXk3OiEwvWnq5LoJpjfHLQ0/AJfllzkaU20N73pxT8qbshQ0+ZwKqUrAbktlKl0qg1kXTNVSJ4Bj+WkaZ8WJNbMpe3Wt6+wtBrdOLu6mWA65Q2EPWSy4uDa8L516SwRyshmBekSa5G7lPG2mfaCknLUquUiIP7z7i4VMuKXAdW6K5Jk6VWDL2+ro9pGm5EKv0OEuc3SOrS5gaGN2OITnJrG0eHYUv+b6mTmZBWa1n1EG0+mfmjooHkeroirvrAchUcBR7tJ4TDQdssRIIa4B1hE1FmC4jmuWssEBfgcJbdx/Be79cZyA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2FBZS/ewfOhFWr8JlwcvsPEdfm2wFLvTpSqSRCt+5QvR19xnXBSP1EluBBDiqErSu+hhxGX9ot4R50B+o3sCAomZdZnSAP2bkF5yy2UDAVnFZy+b4rVT6hC1T7GDcX3Q+cd9w1ExO8QOPbPYG1sJGCiKh+YmTVoZsnUbH1O/JYPih76qvkhHkCBZ9nUETiPfN/D1HNdxBXy39gYisCzjkb8VHV7cW+wzrV2Z1fcNJsS8PwD8EWL59a99ez5KpemQJlWX963c9BlqqdSpx1y70QuLEXILwd1sGLAR9ukLBprbvKqehqR9K60FPQKWZx7MoZgo336rktaTXt6cHDicEm+Hwdwq8wyq+wC67eSKwi9SxY1k/iHrY+z0FHsgBen7sjRv0Sk1YlcPRaGhmLQdWLC4MlbCLaFFVkwurHVcCD65mKIrCtQpjPrmyu0PopcT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:39.1705 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d168e3ef-973f-4293-1d07-08df5b4ca159
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB077728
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET for the gfx rings with MES,
which the reset uses to map the kernel gfx queue again. Not on SR-IOV
VFs.

A failed kernel gfx ring reset can then fall back to a gfx engine soft
reset before a full reset.

v4: The soft_reset_engine() callback is set by the patch that adds it.
    No async gfx ring check: they are always used now.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 9bee6575bda8..3ebf385ef2c5 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -1601,6 +1601,10 @@ static int gfx_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	if (!amdgpu_sriov_vf(adev) && adev->enable_mes &&
+	    !adev->debug_disable_ip_block_soft_reset)
+		adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET;
+
 	if (!adev->enable_mes_kiq) {
 		r = amdgpu_gfx_kiq_init(adev, GFX12_MEC_HPD_SIZE, 0);
 		if (r) {
-- 
2.50.1

