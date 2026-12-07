Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232D1606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LMQOSRYp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B917210F430;
	Mon,  7 Dec 2026 16:09:17 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010059.outbound.protection.outlook.com [52.101.61.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 729B610F430
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:09:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OdsLaousvBnJklq+jr/VLeU/++MJYbN80bUtOKYmG4VSK0qLd1F3zPDEQYIJfgcffrn4omjxFAHdPN+WG1QU08NRWZXqcPD7XJultCLI0w5c/aEwq1P1aJqLxxM5jx4dwqDOlPlyGhTI/zqfROLEotm5DSGCkPalJi0UOYfCCrSBxn4Q/sDDAaaHm/F2c4FGd6Z6dH9mk0p9cuafomhG/K2DcOVhNFT174uRJ4q/qVMuKaUCVWtlqU0RY6IdAjVn9vw/oA2RFMLp7Ol3twTZ/AT/OoeOG1SeMkcQgikUZ8lhpWABrTyQ5xqcOqnaWA6D22Lxxqxj+/pr5Zbj/x97QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=exxBvDUogBTIcTly2clzlTdF8WPTU/Rng4Cxivb5TOE=;
 b=DEHRlC9r5EwX5wxapJPyavQ5gi3JzMGLZnL6TDtwZABwuKu0n8hyYB1a40lJBYF+mmW65NGGT+Sbm0PZI9Bm3rh4LyoF9uYKUt3CRCA1JgFPWSMIvelOUDp/ft1Ip8C5v6NRPrRiN7iqgr4EbulUGLVhFVN+Jc7wU9aCZX5dToFsLeCTCqZw/aju+wA6HmySx0t+F++fzD9vfbLR9PWdRIL93AgLSvh7oGQRD3MFkimxZJvzGfEWSrWILBmqvJTF55DvvlN8ViUgagrAApW34zV6sacrN9FsEXZktAuH32CbB0xcvgDm5orW6bBIz6iNctYkYfhhEjNFQbW4Vax/Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=exxBvDUogBTIcTly2clzlTdF8WPTU/Rng4Cxivb5TOE=;
 b=LMQOSRYpTPdO4hQQuwvjn5EMZhqtD7jyZMUk4qF/D19SaW5jjLYKbd0IMUTkwqBGIF2Fd8LIprf6Rzh/+KTWWP2ixFPas9VgXmJ+vnFGhj4Z7UrjIAhuPfIri63C+EtQ2+LCBTpQ0H7OfBk9zgwP86ooHHopvfrKZWFcQKL665I=
Received: from DS1PR07CA0027.namprd07.prod.outlook.com (2603:10b6:8:44d::15)
 by CHXPR12MB999244.namprd12.prod.outlook.com (2603:10b6:610:2fc::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:09:01 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:8:44d:cafe::3d) by DS1PR07CA0027.outlook.office365.com
 (2603:10b6:8:44d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:09:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 16:09:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:58 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:58 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 10:08:57 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH v2 1/4] drm/amdgpu: restore state when runtime suspend fails
Date: Mon, 7 Dec 2026 11:08:49 -0500
Message-ID: <20261207160852.4074298-2-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207160852.4074298-1-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
 <20261207160852.4074298-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|CHXPR12MB999244:EE_
X-MS-Office365-Filtering-Correlation-Id: 94fd7546-a02c-472d-9fce-08df547c67fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: XtsH7URgNsqGdDsiho+MWiwJSprLAAUuvHOfeGmp6zYpRNhoa8U4f6vRW5XalHvja+8iTWe+akHkE1DP8B/oaI0WKlNKODwz9u6KxpnhrjMzMO4cZPb3hfptyeYO+thv8w4WH781jvKx3h8am9fVBemFnwPVmJm4wDiqnB3LRAGH7ZateXpjmdAlYqtgk+MZLraZHy9GrvyUsC/4r5uwbhCObV6ARUb22scZdX0B4VtJZqg9y6FiNvmghQaUJLsMx0yFz4e7qtneKdq57oNa6bjKMQZ4yud8pqODh/0zuswzVFZcjeM6dB+1GUAAH3CChGFrX8PJ6y3mPGCmy+Y7XPWRy91iRi0IRa8d+oGJcsTYXuDRrjjNoEaMxAS/242VC6I36vqD0wJyDZKHa935MY0et/l1YndvNRJQ2uD97PMhPJ+4IzeFgs12wkp5KUIQxFQZnH65WZEYk/EvHrHudx2+YHkm3WZZQCN2ztw5DA0E8Sc7acNlBZC0sdDA3ksHkEuwT5jrJU+nGeAedoKQLHKVXj7LOxmCnjQcSl1oF+V9A1w8q/3bVlXx9Uhl7KOuAQTfPgUT8vkz8M6/pMMhSB/84pajWujXu17RFJ5c/XagI6M6QFZP1vSDt5b8Z5aQuZM/6s93XGVdk0PYjKMFGYWF/iYu1+ji8r4E8XfkPeQ/zqsfYArtU5QaYeonUisyVXPdfwjXoZCEAqo76d98aQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nA3FzO5eZNW5lgikUUS/GDs3ZrMISNfaydEOHpw54xeyfdo58B8jnK/jmlXhFm3eNnNAagpHBT6HdV4+C4ZbM2/Fi8+gIgtrVkm5LbjoLG3/+euJ9MWJZIf1XIT1D013RmPEk2SgVUfslvt8OeKd8WcpkJ4Qzx2KRQGLcUQyN7RRJTRiqZ9/eyFDYoNzg+EfpFPGnl9amTr5CSULiSIlykGgnXVKgnEQu5WxARoijS/3uXxDV2qHQuWOdyc2qRVjeMATcdNEL4FcQoYEPpFdg9+z76GGNvHAEl6sdUNJ5vhcMREM3MP7DXmHMFG98sVOi2gfP65Dk+nsMq+XSdRNI6aTEawAiZ5V3eyzLUvDW0pzYqQ+/URDPjTLPez1r/M6P5g1M3N5RoO/lw4Twh41bfP9iDOm3rH9Rue7dJAHCq1k5DEijP1uB+9lUC3ozwgO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:09:00.6435 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94fd7546-a02c-472d-9fce-08df547c67fc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR12MB999244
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

amdgpu_pmops_runtime_suspend() sets in_runpm, on BOCO mp1_state and on
PX switch_power_state before it calls amdgpu_device_prepare() and
amdgpu_device_suspend(). When prepare fails it returns without undoing
any of them. When suspend fails it undoes in_runpm and mp1_state but
leaves switch_power_state at DRM_SWITCH_POWER_CHANGING.

The device stays active in both cases. With in_runpm left set, later
checks of in_runpm, including the ones made during system suspend and
resume, take the runtime PM path. The next patch relies on in_runpm to
tell a system resume from a runtime resume. With switch_power_state
left at DRM_SWITCH_POWER_CHANGING, drm_open_helper() rejects every open
of the device with -EINVAL.

Handle both failures the same way and restore all three.

v2: also restore switch_power_state on PX (sashiko-bot)

Fixes: 5095d5418193 ("drm/amd: Evict resources during PM ops prepare() callback")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 2a8614269984..c6490476cdc5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2917,11 +2917,12 @@ static int amdgpu_pmops_runtime_suspend(struct device *dev)
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 
 	ret = amdgpu_device_prepare(drm_dev);
-	if (ret)
-		return ret;
-	ret = amdgpu_device_suspend(drm_dev, false);
+	if (!ret)
+		ret = amdgpu_device_suspend(drm_dev, false);
 	if (ret) {
 		adev->in_runpm = false;
+		if (adev->pm.rpm_mode == AMDGPU_RUNPM_PX)
+			drm_dev->switch_power_state = DRM_SWITCH_POWER_ON;
 		if (adev->pm.rpm_mode == AMDGPU_RUNPM_BOCO)
 			adev->mp1_state = PP_MP1_STATE_NONE;
 		return ret;
-- 
2.56.1

