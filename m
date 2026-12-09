Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB38606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UG8DfaDN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89C751125B9;
	Wed,  9 Dec 2026 19:10:37 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31AC21125B9
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X/OG9OpEuQCGt2heEXrSvsq+hqnRmTOXWpdd/kXVhadoybJVLdAxCF1+krjhGIsCCl4rcr+ck6EbkgZm/ujw+N9WWHsw8JTfhHl4OIl9hwR2YR4LpoBo/f3fuzEf6m8ZmrbILZyE4u4zmU6k2eoWLxg5fgDRKWYZ/TcoD3d7IN8oRnAB6h38MEfhK/CNOeGUXzoMkS5s6N9eQ4NL14qKxXM6LUC0vnRdCn16SQoO9SqCcPbBH1tycSIvB0OxReE4DLiG7I98dOuZHGGeOUDxAdIYTOfonUgwoIiQ4o7hEyifSAtVkkui1Igkn1E5TPATD++EeZnNVPwXmE6WnIJj7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SxxThTrF+hLmytE4BDAY8H88uhU+zRz0AniAiKe5cLA=;
 b=DI9j8yJaV5M//XhtzS4oiOtQOvxmE0oAhRAmKWSUoZLMcc3LiQy8enfGoamn5dO/zcI9RHcMEYHyKWel7HHjSV1hZmN/R4NkSJdC3p9D7hXIo8D4mFEsVTVTCAJ2x+EpUewLpz6Xz23mKfm3okNbONAKW0fipN2QN3KfbsvGB7dP5hUpNUh+rJ+i39gtYxl2BgcRFpSP52d+DhVxwBNh3qQk6k2tb3OBL+9mgq+054vD5BQ7pnDRUgHi5N1WnEDiP33lwVnw2OuzWT4FTj9xsut/seV4hL1u5vxuODAm8CluPA5pFW7xl0l3yyDoqxR4yEyOZr/F3BrdXDTys6DUtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SxxThTrF+hLmytE4BDAY8H88uhU+zRz0AniAiKe5cLA=;
 b=UG8DfaDN5+dDOj4M2HoeiKPKFRx8yIKrsGGWLnJxaw5R2g6NMN52TcrRlw5v8l2SOgCxR2GGaifW7QuUbIbFBwg9RTYF/6oM0TbwORLdlgTEwQaAwalh/jQ/z6VXeflnaBf8G8sqLwo1uUBlCasYgs6J7cijzZQH9z585iEEigQ=
Received: from BY3PR10CA0025.namprd10.prod.outlook.com (2603:10b6:a03:255::30)
 by BL1PR12MB5780.namprd12.prod.outlook.com (2603:10b6:208:393::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:26 +0000
Received: from SJ5PEPF000001EB.namprd05.prod.outlook.com
 (2603:10b6:a03:255:cafe::52) by BY3PR10CA0025.outlook.office365.com
 (2603:10b6:a03:255::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 19:10:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EB.mail.protection.outlook.com (10.167.242.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:23 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:13 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:07 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 37/52] drm/amd/display: Keep the HDMI VRR max refresh within
 the u16 range
Date: Wed, 9 Dec 2026 14:04:25 -0500
Message-ID: <20261209190716.1867917-38-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EB:EE_|BL1PR12MB5780:EE_
X-MS-Office365-Filtering-Correlation-Id: e452d1cc-d2c4-4d60-af50-08df5628137b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: +OhyCWuJHvpLA5JZRsrUp3WFIuE3+JXo6eDGjrGcUKTGWrFS2YhE22CpGtfFbzrHM3NXonEojecq8wJxFLPSZd6xhCbSRcYmzrtgoubCVe/pNVwlnE1q29N787vfaUzSzoQURQ25K5qhfLFWWZpuhtCstRXDs7YLipSYsFey3w+msJAz2CmkTcCCZnGFXUSEG3RNmkMbRPEftCIo0MLvlvMnkGlG7bzipBJt4ambfNhekVSfsWWgKm0gYpH07n5d16WE9qpeAZNpnVGVleWDG1TsWRK/aILs0CL+xaKmGEQNGSDc8Mbd+rohDC8Ox/hUcfLA5g6RQiEYrbTSZymBIAgsctIJ6pV6+biPZ/L6wj6op4LG3sBHDq9Q12kAizlzu1/cjlNg6DXAvuBRbrvNJk13rwcefO/xbaQ6IWHC9ZxxVvxaC9UBHAzan7+6zSKW1PUW2pDXlfnPt+yl1uw0AEjXDmz5WDNC9ft14NS8UwK4TSDDY+8r45u2v7VoVSgYW82QixReboeHJVelsAwfrNXowmNQwbAgL3oGoncptvexufLeQNNlPsilGo8bOJo1Ji0De9ubsRC9VniopHgfPlS6t9UkV7Z+AtzjvzW4yaPRnbPrhgQZ4rKgGFqbtu3zYF5QBmaDObPYzWZMY5sH0hXFl8xHnwntKuc60zwW5xoat+I8jk/qgB68Cp0cligYp2A8uWuojlEd8BusyuiEng==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /cPUib0Z6l1luM7EHUW9dty9waGAUuZ3J30CLZEgOep+Ug9wQMsS7ddFbDFRW+FIfCKRizD55rfQY6UL6krFVkH5GmJ+JZaEy12pqplFztDSs3DRJ9s0P5ZriTLmPJjKnZf4wsvapI602+7QVg8ACkcv4XVBtyes/ZH6N6Ur+SmYb0F3HyMHnqc+c621UQDhTDsyJNng4bS5KnKdcYmxrKjV3AE7oZuM9Au8syNpMGWzj02nj1gwGAP3HARlUdtfqw7btgeWleOcU0tVqCTBw164kQVV9MPAk2OSwgYvTqMBgqI2/75j7kRTLKerOKziHfJsnjVcd0PZWR76AQu+UtZ7p7qvCVAekI9XCLrAxtpwSsbrH1SJcNgcdMM4AKYm407bQmArzk2tswcdyy6wQN79pgiHxvwuq2egP9k39Cgw8qUOTcDFcekz1jlv7Kkp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:23.4134 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e452d1cc-d2c4-4d60-af50-08df5628137b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5780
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
When the HF-VSDB gives no VRR max and the EDID no monitor range,
amdgpu_dm_update_freesync_caps() falls back to drm_mode_vrefresh() of
the base refresh rate mode, an int truncated from an unbounded u64
quotient. A crafted EDID or DisplayID timing can make it negative or
larger than 65535, which overflows max_vfreq - min_vfreq and is
truncated when stored in the u16 monitor_range.max_vfreq.

[how]
Compute the max refresh in a local, accept the fallback only in
1..U16_MAX, and use the local for the stores and the range check.
Compute the range check in add_freesync_modes() in 64 bits.

Found by CodeQL (CERT-C INT31-C, INT32-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 0c99092cd817..b23014a68f46 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3202,7 +3202,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_connector_add_freesync_modes(struct drm_connecto
 	    amdgpu_dm_connector->dc_sink->edid_caps.analog)
 		return;
 
-	if (amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
+	if ((s64)amdgpu_dm_connector->max_vfreq - amdgpu_dm_connector->min_vfreq > 10)
 		amdgpu_dm_connector->num_modes +=
 			add_fs_modes(amdgpu_dm_connector);
 }
@@ -4043,8 +4043,10 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 				       connector->display_info.monitor_range.max_vfreq);
 
 			if (vrr_cap->supported && vrr_cap->vrr_min > 0) {
+				int max_vfreq;
+
 				amdgpu_dm_connector->min_vfreq = vrr_cap->vrr_min;
-				amdgpu_dm_connector->max_vfreq = vrr_cap->vrr_max ?
+				max_vfreq = vrr_cap->vrr_max ?
 					vrr_cap->vrr_max :
 					connector->display_info.monitor_range.max_vfreq;
 
@@ -4056,23 +4058,22 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 				 * timing) so a valid VRR range is still reported to
 				 * userspace.
 				 */
-				if (!amdgpu_dm_connector->max_vfreq) {
+				if (!max_vfreq) {
 					struct drm_display_mode *brr_mode =
 						amdgpu_dm_get_highest_refresh_rate_mode(amdgpu_dm_connector, true);
+					int brr = brr_mode ? drm_mode_vrefresh(brr_mode) : 0;
 
-					if (brr_mode)
-						amdgpu_dm_connector->max_vfreq =
-							drm_mode_vrefresh(brr_mode);
+					if (brr > 0 && brr <= U16_MAX)
+						max_vfreq = brr;
 				}
+				amdgpu_dm_connector->max_vfreq = max_vfreq;
 
-				if (amdgpu_dm_connector->max_vfreq -
-				    amdgpu_dm_connector->min_vfreq > 10)
+				if (max_vfreq - vrr_cap->vrr_min > 10)
 					freesync_capable = true;
 
 				connector->display_info.monitor_range.min_vfreq =
 					amdgpu_dm_connector->min_vfreq;
-				connector->display_info.monitor_range.max_vfreq =
-					amdgpu_dm_connector->max_vfreq;
+				connector->display_info.monitor_range.max_vfreq = max_vfreq;
 			}
 		}
 	}
-- 
2.43.0

