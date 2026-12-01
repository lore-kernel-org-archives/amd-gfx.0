Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE2E606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ttcDjGgk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4319C10FCC9;
	Tue,  1 Dec 2026 20:26:33 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013028.outbound.protection.outlook.com
 [40.93.201.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 573C410FCC9
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XS/rLABcxo2Ex97rTaqZMDHIM44koe0EZruUAmeFhcwkOlESTBp2wtkL34kR98uVTJBUQSpz7K325/a7PDF0wPEIgAUluOY9kevAU4/3MaL8fC6p76I5whQezAZBjhU9z2W2W9WpoIIAcJey/hJjFEDF8gXdpJ65Ieya/lj1cW+jY2J0FNOTabVaWcN/FTCccVeOrW+9ONwMdnE5t+79h9CePQJdkU6BGO42pWkBnwyt0hkwUBZo4vX3RybB66wxhpqjvB4oKvJkkggRksFb4ftieqeXzmFNCs0I5IPLV72TVgifW4YqWa5h9GhorjjNhppQz1vtv+kA2tRskYWaSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O73DzoH0MkdXFTCis1Pj0X1sDGApeUN+Do9Phb0l25Y=;
 b=F8Va8G0Y98Fhfo9YKeNW37omiZah3d5exuYFp1rDC/AM9b3IzAhhonvOokgOD8bNKFNAW2J+PKPX0yoaVFgsLjKw8lfoBIbRqK3GW7yEIpPQG+r1n0VPSU7/lcs/kF8mEyp01Fa8YhKcKr4SFKShjfMem62XhD7YMjiq3CMaNTbpv4JcANFBNYCKflimEVa+aVkQ+fBMuloESQYNv0fxN2kfm75DSzNZONJcqYrvKThcxY1vlH3IBZ3puBSWgdcegkP7nO5xJ6idSHlQX9SRwZAxkGzDq+3F9Omoia35sCnbE1HtINGxMD/J28ClQ+USqbHONZt3KXJn6aSJouTjuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O73DzoH0MkdXFTCis1Pj0X1sDGApeUN+Do9Phb0l25Y=;
 b=ttcDjGgkXozw8mDU2r9Im4fe2V06wqKBG2b39SrSm6JWg/Dc1dmqscYmmKYJNj91fUUjflfGluwsGXlasi0XXchfTicxa5PRAxWcwtGO3ndjQ6SV5kGDh7frT+NhSGR0Rxxj5xBPBsI4knZzg1qjRCK8rVrHyb5Zz4MKGkoptew=
Received: from DS1PR06CA0028.namprd06.prod.outlook.com (2603:10b6:8:23e::8) by
 DS7PR12MB5958.namprd12.prod.outlook.com (2603:10b6:8:7d::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 20:26:21 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::38) by DS1PR06CA0028.outlook.office365.com
 (2603:10b6:8:23e::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:21 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:20 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, James Lin <pinglei.lin@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 01/30] drm/amd/display: cast clamped rate conversion
Date: Tue, 1 Dec 2026 15:22:35 -0500
Message-ID: <20261201202451.463794-3-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|DS7PR12MB5958:EE_
X-MS-Office365-Filtering-Correlation-Id: 93977332-ad52-4536-0223-08df4fe95cab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: FxFdqh1iXxeZt04Jh1pbx4Mz3gtoSzF8Q2icFvYCglWIuFghNRq7MTUBu52Uols9KHRy0N/fhcVjRfIYOzAeEJPXHrNV+k6l0xwsKR6aws1kvUt2SJrxDeVQLvZWj6xR6BA53LirFqz1IG4lYHooSjElkFUVBhht04Kd0Npn8SJ8ipcFs+I6pZ5P7BWpWYpdlg9EquX0aeTHFdqAC05nGsf9jVSlEWz9Ba0t18SYmSoD0Sgsj9WEpiVjImf/ISynck96RVSUqRHE625NCpRpi/3sPkV/k7dz95z4/QYmOeDxU8FPxfxHucdFTKpGRuYVluCxzpiA1batP4Yycb/0ehYqpc5wUAPNpLqpSZCKq2UE9N2O7hVatgC26SotYfCuvGuXdBFPOMgHXxWD81lkZMAgFR7BTt3iGSvPUkIN32ATxBcCCFpu7XMhkIWP6J/t6WlqpZoWL/u3jOoj6thzTHnmcV/rIhcTiO+Ra6Js6Bbp/OaxRtTU/oqh8ldSG4nrn1k1+1Nhy238DOAG0XdJ+SbJW8eddRuafR9s9OOoq9V24+CJ2R90ScKQSYtrxdQk5c4L4dg1FCi/zbeIsOH5JBv2CtsEoq3fRXTaPjVuUYaRALzha7Pbf0SrEt9vyGkdJdxlPsKWfjJ766dX0+EhYSORxGMw2DZ3jVKK3nWMGFM=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EKqnE6TPvD2PFipsRuOUjikzKf32MjyNiMV5bHAa3lZzOndy3wFgPqBoKWezCUh3oH473CFhisNA8gHYmB6qejU4oZT12xckUgAV70WYpuZlDOdC7voIJ3PcijCOnvxT+3Zmo9u4SKO3xTsqdBXAYx8EmPFVShda311xf8jBIJPNUz2SfyZHkaXUTCL8M28MVpixZJ+4w3SfQCtO3B3iqLocBoAKKp0Fz0qnVHv/Tt5bdLY/ntpwHxW132hR9EkiBWCZ2lbJO0T4F2qvx/4jr8MCMtgkccqk3MLS1h/VnO9emfg+ZO1k5FZGCk+xdpLuu+4rbIhxpRi3s7Lqq1B02n2lVy3v/hX4LUuJAl92mTyyVnYi1N/uWZHPju8Zzi+AKs2eZaLVPuXDnkhtKJjYVfyQ4PkhYQRckFttcDUnw5GHx7pu3g75q7WXb1w33yBy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:21.0021 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93977332-ad52-4536-0223-08df4fe95cab
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5958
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

From: James Lin <pinglei.lin@amd.com>

[Why]
vrr_refresh_hz_u8() returns an unsigned char, but the clamped
refresh rate is calculated as an unsigned int. The implicit
narrowing conversion can trigger compiler warnings.

[How]
Cast the result to unsigned char after clamping it to 255.
The cast makes the conversion explicit without changing the
value encoded in the FreeSync infopacket.

Cc: Wayne Lin <wayne.lin@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/modules/freesync/freesync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
index 21165855cb92..e918a186cf67 100644
--- a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
+++ b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
@@ -574,7 +574,7 @@ static bool vrr_settings_require_update(struct core_freesync *core_freesync,
 /* v1/v2 packets hold each rate in one byte; saturate instead of wrapping. */
 static unsigned char vrr_refresh_hz_u8(unsigned int refresh_in_uhz)
 {
-	return min((refresh_in_uhz + 500000) / 1000000, 255U);
+	return (unsigned char)min((refresh_in_uhz + 500000) / 1000000, 255U);
 }
 
 static void build_vrr_infopacket_data_v1(const struct mod_vrr_params *vrr,
-- 
2.56.1

