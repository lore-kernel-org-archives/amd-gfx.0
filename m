Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA60606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=41cmzzZ4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7D4110E539;
	Tue, 15 Dec 2026 15:28:36 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011011.outbound.protection.outlook.com
 [40.93.194.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DCC110E539
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:28:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rnRgQaOfZApQpRl2Dc5LT35xKpDZUXH32xN9E48KPQ+U9AvZk2REX1EiWXJ+DKzpgTnqEP5dd3dksSimIM8bf/vZO0VlCL08K+/pnkXWAe2LI47uWlLSSI+W23zNyv22iGTCND+W+y6U1V/XUDNVnKAXhKfFWNLChM6NBSlrr1+jpqmrCq5+/+ioqX92nT/leN6CygTrx3Uq1nSwHA4G1tgUYjQN0mP3i73jRRimBDQgG0iG3rPen0yNBG1qx0iTKr0Ili37/eFC2NLCusKJPFgvvd1poxU8AHrGPny4vgwA6aDRDrRx5ZnMSlKtLQp9nWkTZO11NYQIUuBHwdePMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hl0f52H60LGL+R7SIIVi5GW489exOHwc3aGl4aJ98ps=;
 b=C4wnrkIoZG9Izr/yoKym8NNzU7E7tkp0WxBRR2UxaiMlyeno8x4Y89Dm0HPXI2K+t8vZpsGFnUOZLCZpSdf3mO+2gBkr+3CfORwpr6uD/TlEe0b1IIAwzMPMTRNuea7vHJ5gEkK09e5Ab2s2epMoCmPIyedZ5cyCjYRzdzYj0xJF0AH3x+yLg7FEPTaHJkAGl3FkKU51JTmhmDtDOVywmVQW0RHt34ArGgC1IGNVJrcrXXCoXTWCugcCGaGn87D1onb6F/sjx7TjbFrv1/zQMXiNjclkhcVFbiG1i76Xroy9KHF2+8Mfmm0/yneGYgXyZtnRcaso7Ds2x6D9urH8HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hl0f52H60LGL+R7SIIVi5GW489exOHwc3aGl4aJ98ps=;
 b=41cmzzZ4t765EPRpdiYSiJKToQt5eQPKci0kgd4ul/1NZGNY25VMy7CcciKehOTZWpa2GOUNlu5AGs5NbZNlnRR/C96UjnacNLxHp2XizEJr0xc52mchU1bCvw9D/F58ISIL5ylBTas5xVf2DnJOGnDDXwBGp3kWuMdIkp2bpjA=
Received: from BL1P223CA0034.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:5b6::16)
 by SN7PR12MB7978.namprd12.prod.outlook.com (2603:10b6:806:34b::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 15:28:21 +0000
Received: from BN2PEPF0000A894.namprd04.prod.outlook.com
 (2603:10b6:208:5b6:cafe::7f) by BL1P223CA0034.outlook.office365.com
 (2603:10b6:208:5b6::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:28:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A894.mail.protection.outlook.com (10.167.248.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:28:21 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 09:28:20 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <mario.limonciello@amd.com>,
 <Maharshii.Patel@amd.com>, <christian.koenig@amd.com>, Abishek Naathan
 <anaathan@amd.com>
Subject: [RFC PATCH 1/3] drm/amdgpu: re-allow DF cstates after runtime PM
 resume
Date: Tue, 15 Dec 2026 10:27:47 -0500
Message-ID: <20261215152749.1342-2-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261215152749.1342-1-anaathan@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A894:EE_|SN7PR12MB7978:EE_
X-MS-Office365-Filtering-Correlation-Id: 252b84aa-6b40-4f53-f925-08df5ac00d3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: i3F5MwiKHKyUvae4bFDnNNlLQaQK1lViGE0vtaB4jO459cYrbsq4JNezXV20TVixFZ5Qfh/uyOcMahVQK2atYfbc3iRndN6QCcXmtdpq5sQBm+B7Fxi5YtWcoE6rIDJSly2RevcDliPm8DtowIO/kcn7ixrcn0yzytY7WMrjqwXS8bb4KoiWPzmSmKPaomr+sHVKP+250CW5pLFK70zUoC1wTtRekILRf3yo2JzQyUr6owYAsR+r0/BYQCWiPY2vHMbna6bvsAFA8tgPdJK9d6V4zRDHFQ38uc4n9M/JIovCexeGIKqInlPBtmGrpcH42dXr9+AOTEpkq6/pi5ABdVsWx6F1wG2Aw8Uaq9M9p6yEIT2LxKfdLHx+FVpoWMyqLhS6RRZRiLxS94Twh8LgSlzei7Q3mnVwvS78rsIJ3AuIonv3nrkJYC7hgdAT+Mj1KLYo4QOPrz8ibLOUKSP0br9PrOtSLKixVXlAP7Chzgxwj1zRH1UG5sH6CLYTh2XlI5IF2WTdl+F2x+NwdqhTkE3OY3x84tMs3OZfaeBBYpVH5VuarR//WK1rwThx2XGAfN23eIeWAGJ1e9eD+EMK+lxdjUP7CdYXUG3GGYWoC94MxrlOcLQkjs90lgmsNRz25jZusVdDsZZ9IFTRKyIpziIu2PVKwM7ihk4v/O14od/8ojaAlihliTrZTTPm1dOqmU4heUJIMJtURMSTx1ylkw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Kf55f2NMSGW+J1bljdoaOtOg/LNp107pI/MLgP61DSc9FDzlyLbgkZqUFAXW/zs8ZGIf1MSfF2LJPhDLALMj12PiiTn85chLiovpo0EoEQ6eNa6Wv9OyQYQ8R9YZ3O6VBvPpGueMzKOXesaf9KC5FpRFVccklFPc6swivwV9rShhBKg+gb7PmQWpH5Ci6WGnJe+i6Wqzm8TPx07krrmUcBd5UeTjIw4PwBdIyVZJfVtbRKtAZMjxbuyr0IzFZXNGDfTHVwbzPo9rDmI2mzXQmVX2kD64S/+SqvgVTJLC3PYvmZ2QvCZIdoZfKxmtNoPkTPXVXGkFTOXhWwBSYxTr1Tqq+//cDFq+Dutrf78EzLeZWpC7fkvW1CN8CyMtU056JuxKvmINOLAhI+zua2OeGxQWxRdubLsMjwyppBehaknFiANfJ+rpS66ReYsbd2bs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:28:21.1932 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 252b84aa-6b40-4f53-f925-08df5ac00d3e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A894.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7978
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When amdgpu_device_ip_suspend_phase1() is called, it disallows DF
cstates and only allows them again on its error path. After S3 or a
reset the SMU is reloaded, which clears it, but with runtime PM in
BACO/BAMACO the SMU stays alive and keeps DF cstates disallowed after
every runtime resume. On an RX 9070 (SMU 14.0.2) this costs approx 6W at
idle (8W before a single runtime BACO cycle, 14W after) with all
clocks unchanged, and it stays that way until the next reboot.

Allow DF cstates again once the IPs are resumed from runtime PM.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Abishek Naathan <anaathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea2..d30f1d8a4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4846,6 +4846,13 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 		goto exit;
 	}
 
+	/*
+	 * amdgpu_device_ip_suspend_phase1() disallowed DF cstates. A reset or
+	 * SMU reload clears that, but BACO keeps the SMU alive.
+	 */
+	if (adev->in_runpm)
+		amdgpu_dpm_set_df_cstate(adev, DF_CSTATE_ALLOW);
+
 	if (amdgpu_device_has_vkms_modeset(adev)) {
 		r = drm_mode_config_helper_resume(dev);
 		if (r)
-- 
2.43.0

