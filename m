Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7042E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q5dNHL62
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D05B10FCF5;
	Tue,  8 Dec 2026 16:29:34 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011060.outbound.protection.outlook.com [52.101.52.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B788D10FCEC
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:29:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lnjmpii31oJOejcZ3S/tvVMMdi9GgHptGj2U2wQd6AI92abr3preL3FuIj51oJPFnEzQXgQZQGteKd5Jo01oq+H5KOokuxvVWgN0UMXXSUCrvhqWifyCmBRFHi/9PQEvluxfbZttW8kk2YWh7EnKlIf5Mrz3gHwYanNu6jLZY800Cp9QaglCR9JhoJp22lGdypFWRiDOPLeoRW1pzKZgkqVJY3gB8JpqwXc6FzB2lMNkIipg6s5JGg23yhVpZRbNF3xTa8wC5gUWnjDml/z74aYshJxcCR94DTryVVl8YXMh0iT/B18/GjCfeOBRDxRX9lBcflmJsvqbDhhGZZview==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8gN6gdn4mtddKb29gZZ1s9Rx8sCSrSFWqqSo8AUspuQ=;
 b=RfTuoDGKSBL+BuldNN0Mi3P8QlABHBbc9Gt9+Xfx82rt/Knzl8KAeG56Jt6wTIxIHFhWYMCi2EnQBJwN65WfupDq6ktlNDjKMWWVIRZXUujaY4RgwipY3vlqIqBeAw3J6gkpFqAt3bNloqSnUaTSJWHGKL/IZeU2e6x1/Tib/UAEClnPzfKnrTEi7L/KbHK3F2Qsi4X/DZj7sgU1RwWMnxpJlM0kbFK6GBXlv7xUM3oUCQ+xAKDutCSGNH7pYmI3/UJy4mnpcO52l5jfs/EYf1sl0mWTowNryiPlEBGfaNSDs0lRgHud7fjjuvxzvi7DY1CNJRjKNvQUrDMrLug6VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8gN6gdn4mtddKb29gZZ1s9Rx8sCSrSFWqqSo8AUspuQ=;
 b=q5dNHL62tYF7eu90Ytz+6/DnwgNtONunISyO5N3Rs4Sng4rdnsF/XDNwJpcZpossut5r41kdZP1XMhzUTvxd4DbqqTmDwkG8LeXSbRP1F68x/l1+JyFp10HfRK4gQ86b1FYyhfdhnOJDTMp4ih024h9pBZ7SrLy1rlJKAeC7204=
Received: from BN9PR03CA0970.namprd03.prod.outlook.com (2603:10b6:408:109::15)
 by MW3PR12MB4396.namprd12.prod.outlook.com (2603:10b6:303:59::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:29:24 +0000
Received: from BN7PEPF000000A4.namprd05.prod.outlook.com
 (2603:10b6:408:109:cafe::26) by BN9PR03CA0970.outlook.office365.com
 (2603:10b6:408:109::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:29:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A4.mail.protection.outlook.com (10.167.245.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:29:23 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:23 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 10:29:22 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Subject: [PATCH 1/5] drm/amdgpu: skip vm inv for kiq ring
Date: Wed, 9 Dec 2026 00:29:17 +0800
Message-ID: <20261208162921.1228495-1-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A4:EE_|MW3PR12MB4396:EE_
X-MS-Office365-Filtering-Correlation-Id: 01ef0e48-c388-45d3-c967-08df55486b56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 8Fe8cWkDg5ys54qMIXP5iLNEJeLmX2AV+ikgcgIn8PCobwaNNOJLt2z96LMa0k1W+mg4T8p0hI0s/xe+JR2zYS/fqfS39qntBg18jO8miNCPxl84q/ImhcZLUrk1KMIHPSG/ASJH1jDBz+B6gaXUmofAb/eli2cDxs/8QvPfagHYuFQQSsdF0agEg+zICaXrGN6i7bhAii1lDqbkwWekalJS9XpD7QlZ/q6/Bud85Jdh204cFpYm9/kDxbs5yJOQuLLZOPHz+gOY5yQOl3ombpj/gxFb0iPwvlm0yRuh5OXXK6ot7PhA5QR7zJFR807+orE9Mh8j89zHcQjLFlOx2G5Z38DXjMHE1zDTv346zQqPDGlu0tGuKhuzUzsDfAf7K1Z13uIp9pMJiKnwo86ec3WDUxobcvitidEHRJ1g2V/KBPHzA1BGDRduTL1gcP2Mwr659xZUZqOnmsRKJUzoauQjF0Y8jpw3MVZnUOBOLIXOAHlP/XUY6BYbBoXe+7sD4fhMn3kTykzMty2pDk3JzJoTzpgJNYQcUJplc9UUssKrktzQiG8EjVUtQIQYAkyMCHSuK7AKttSOnRVGzj2jyFwmQFVmbmottlXS+ZaTReL3sWkOK6mLsQRVmYsHfKGHrcJwVhOabv3r95P/DR77ucHaw4ha/1OHLNVJSh4XpRuK/PQDLM/yhoPSadYwO5yuIT8OWtQbvJSsYl9plbWF0w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: btB4uQK1mkmyocrqbsk/fWyj44xVTBEJOCt+86Ee5MgM6dBqHd8JCt+8egCzbhA8ULDJw38e56RMi7GN3ldNfA1pPlKfWnWGS9KFGTzpuUg4z//Ym2GN3IMAGh+Yf+wlXwnSujCnfqdXo1kdls4app3TJKRDRhOw2cUXlDtys16ecwzLIDyBXd5mV/XVW6ZRCmRXCQs5ggO0eYj4ydfgM52Pq8HNpQLTWurhSUBaIhlx+FOvSBQMxMviJEJ8rWpWiykNDZEGJCq8tE0FjBCqaHnDUtLERFvRgWzSZ9mpnLQ7ofcW1n89Jv0B8+py0Ee56zk/7GGIzmxIWCbXbAxXCx2j1to+hjpJbGomZZFMbxB1ZfgvhcIDvBSWtjMlzvwXrJzpE36ojFWt8NDY3+A8RjSV/tejqnDiLN2vKfzHmkCNqhqK7TXx2E6nW7kmQpGV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:29:23.6320 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01ef0e48-c388-45d3-c967-08df55486b56
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4396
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip vm inv for kiq ring

V2: Skip KIQ rings by ring type rather than by address, so the per-XCC KIQ rings
on multi-XCC devices are skipped as well.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index a82b9fb0102e0..11dc0aec093f2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -669,7 +669,8 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 		if (ring == &adev->mes.ring[0] ||
 		    ring == &adev->mes.ring[1] ||
 		    ring == &adev->umsch_mm.ring ||
-		    ring == &adev->cper.ring_buf)
+		    ring == &adev->cper.ring_buf ||
+		    ring->funcs->type == AMDGPU_RING_TYPE_KIQ)
 			continue;
 
 		/* Skip if the ring is a shared ring */
-- 
2.43.0

