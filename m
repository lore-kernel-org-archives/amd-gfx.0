Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD533606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LXXcWPYf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49C4911257C;
	Wed,  9 Dec 2026 19:08:31 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012001.outbound.protection.outlook.com [52.101.48.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B903F112576
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OUPNI7TmTyWnDi3385+Q4ixJUwAaHiNpwBdvGoE94lYJHHAfqVpfAE6MgWeR4NY5v++1iFElD7vMlMC8YJDf3+7Jx3RxaNYZo5QBWwdk3won4IFX6kxLX15OxLphE5FYi1Nn7v39X6qC5nnfjEiNRK0Uu1RhbZFtvKBKiDnFNUZMlOcRhNxRCfpjdcw2cXmOgc7FYKmwemUI9YILg3DDoVng4GIJuu81YA36fX/BAN4aKWFyj/5ql5+o9aoVkj/E/bvH6/M6vZ0JZblDcaZA/XY0YvtdGHLgCGOkpBg1RLNkMH1NrYlsRT+Y1zUJBkIKjtxqqXqea85OXViBmmzadw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ax65HXXbisDtolglvNS0gxXw0I4k2CtaFrqfwrkIw6A=;
 b=oVllqzXqFTNEPMW6HIJt7/8QsBte1vW5eOKLJFzpyu1E8etGaBexaxa7oTtW0bMjSAvkeoZxnT3Y93LARqFPE5QxvvAqdnBpEzy7n2KP93mA0tdTdoCxFpjtioCSvENi2H6HSTrK2prubZ5exbZ/i6ZjJq1YFqatut8hV2XA63moc3ZM/MafXmboFbWep4qGuq8JbahVQs16HG2LCJyfmONwhRThgaM2pOIw1uZxizuTCnTOoNrFHG7ea61hGJtUt+k+lhllZTPTee3Y7FXRKi13cxsxGVZ3Y1JBvJBqyx5M+jTkpfh8Vs31f8Orh+/+jpyIUxGlVv2EH5muRNrdKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ax65HXXbisDtolglvNS0gxXw0I4k2CtaFrqfwrkIw6A=;
 b=LXXcWPYfbMEZInyc5mvthpkQipDIyhznDrJ7jAp3ZyQL2BMs5u+bFLQhnjGkEZUKiKeLHoMiR88KmFtry/vKoltLdU6UWCA2oef2tcA9qkC9g06H4f3mlOR3tdoRCsEhcwiUAsr8qRJFhrQscXcF+4kY/7riQG4Tx/XlzZl5VAY=
Received: from MW4PR04CA0328.namprd04.prod.outlook.com (2603:10b6:303:82::33)
 by BL1PR12MB5732.namprd12.prod.outlook.com (2603:10b6:208:387::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:08:20 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::32) by MW4PR04CA0328.outlook.office365.com
 (2603:10b6:303:82::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 19:08:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:08 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:08 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:03 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 05/52] drm/amd/display: skip writeback connectors in
 trigger_hpd_mst_set()
Date: Wed, 9 Dec 2026 14:03:53 -0500
Message-ID: <20261209190716.1867917-6-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|BL1PR12MB5732:EE_
X-MS-Office365-Filtering-Correlation-Id: c8c5ac89-8d7e-43d7-b92c-08df5627c963
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|36860700016|1800799024|82310400026|261022105027099003|261026140227099003|10067099003|261021123027099003|261028144727099003|56012099006|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: F/sAIbVfsLrFxgqS8yShnzQWvj5Y7PCWL9N7XqPQoaOyBff0rDKbiJckqVIwTffBI6VaSqHbubRfdGqIY4E86aK1wsLfkK5gmGTD1Gm0LGdZ5joedGpJg+DxcEs8YFc2O/XTo6d/ETF0hhBeHfIrighQMDDqbHf43sIaWObTRvVMQtB1h6nM/1LSv6AKiZS6cZHDoZzb9Ou9C7hxcQRGY5NZMs7blLVo7xUKIe0BcacUVYJYqcEP3i9BeHRicAALLjHPiQazcLolzkgyp6HggtBbFhTBRYaw6c5MptgDahMLb/bfp5bAFMc3f+qgBm9BIyjFG4A+WMIamW+EQ+kLB7SWX3UoRfVGoUknc9KCPumH01jUYcci9xp8IsEAOb9oi91eDU669IO4VHXRnhDZbznBTSElGRKGOvDLr1144NTZ22c8y6VIuYC6IIVePU7mru7i2VsYMe989yxGGNYtH11UhS45ZNwMtGIlyW8zmqMMp3reohb2m2gDBKKFAYrpjLjpFQOQA0jYd1l8d2iFr5ASFuPKSfiwrzPPmcot+/fInZHxLepML6Ioui+kDTTk2ue9mqHw4ds9UV02nH6TojcZErvv/fnUIGIdkZmt2qJSn49chAtuNn0jXByT/gXCVsd8dfW99ipk7bzDk4tO3RndVL3hm7MjoqtCRMv2+OtEOUGG7yCD79gYzvqy8qXL18OnCq1PdJHCy0xiHILaxg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(261022105027099003)(261026140227099003)(10067099003)(261021123027099003)(261028144727099003)(56012099006)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ivIH1xujYrfG5zzQ46yOQ7V/BVuI1UgI+leypPsP+1Iw0BiRITHjOC4AtuKeiub9a2AbFe32ytKiPpO7p55r0R5FHeN0qeu946Uk1r0Vxvs2P3PtWdIhKF1yOEJBJ30IammKCdcN1ICJ5XHPqca7Be3FzgDp0bbp/0SFpa9vz+Vh4H0rQSCY3f7qcLXCRgmXTLNyAYoe5vyrJccJsojN49UnXMwKH4rxtMHzjSG+NYtY1WicLG9htQLv8vsku+mBIYODx3k+ll4mAKwfUh/T49RjO6UfxlhocYEmV/ALrfM3zSOfwN5Y/lm6R29EwyA2bSQUcaSq1ggnwV9g3VkmEP/vr8ToqtUiEOeehwK2oK2uDNvNbKDXnNc1YLm0E1GQEecH4NekJqUVES+CJxoqRT84HXlAgYdDg4JdN4B6VJMIiijswmRtS4CBb0HYwYl6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:19.1303 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8c5ac89-8d7e-43d7-b92c-08df5627c963
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5732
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
Both connector walks in trigger_hpd_mst_set() pass every connector to
to_amdgpu_dm_connector(), a container_of() with no type check. On DCN
3.0 and later the list also holds the amdgpu_dm_wb_connector, which is
smaller than an amdgpu_dm_connector. For it, dc_link reads back as a
fabricated non-NULL pointer from the embedded drm_encoder, and
mst_root is read from past the end of the object.

[how]
Skip DRM_MODE_CONNECTOR_WRITEBACK in both walks, as the other connector
walks in amdgpu_dm already do, and add the dc_link NULL test that the
val == 1 branch was missing.

Found by CodeQL (CERT-C ARR39-C). The rule reports the container_of()
itself and will keep reporting it.

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c    | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 3769863d4b81..187adcf3d056 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -4368,8 +4368,12 @@ static int trigger_hpd_mst_set(void *data, u64 val)
 	if (val == 1) {
 		drm_connector_list_iter_begin(dev, &iter);
 		drm_for_each_connector_iter(connector, &iter) {
+			if (connector->connector_type == DRM_MODE_CONNECTOR_WRITEBACK)
+				continue;
+
 			aconnector = to_amdgpu_dm_connector(connector);
-			if (aconnector->dc_link->type == dc_connection_mst_branch &&
+			if (aconnector->dc_link &&
+			    aconnector->dc_link->type == dc_connection_mst_branch &&
 			    aconnector->mst_mgr.aux) {
 				mutex_lock(&adev->dm.dc_lock);
 				ret = dc_link_detect(aconnector->dc_link, DETECT_REASON_HPD);
@@ -4386,6 +4390,9 @@ static int trigger_hpd_mst_set(void *data, u64 val)
 	} else if (val == 0) {
 		drm_connector_list_iter_begin(dev, &iter);
 		drm_for_each_connector_iter(connector, &iter) {
+			if (connector->connector_type == DRM_MODE_CONNECTOR_WRITEBACK)
+				continue;
+
 			aconnector = to_amdgpu_dm_connector(connector);
 			if (!aconnector->dc_link)
 				continue;
-- 
2.43.0

