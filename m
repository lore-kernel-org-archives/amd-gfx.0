Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8891606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aCFX7kFq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B22310F2AD;
	Thu, 31 Dec 2026 07:14:49 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011068.outbound.protection.outlook.com [52.101.52.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D333910F2A1
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfMeg96PgCwhOsIqPleye2k+BmaF8KL3/de7hxInmgqqLx7oBotS48llb5bzEjJe++vZuo142sZNThoKrROUw98IGE/Tj+XYcbAyjjmONp51+ij5v/mCEB+sUOpJlKb7laWZCQl3ZMpaf7NE6nXoLHjtronXaK6tRZ+akUG/fbvubLrRhAybvRuISua+Uhw+WTCCL1OxByCU+BrYWuBZM+bQ3/nobxxQy0gYVJcA0oRLr8OMEcv8fqd1BBYOPRg83tF8WylSJu5ykPo9a2IeaI6xG1hWsC09MiukHuQZ95NhxXHCQ9Dbfj2wIOjYJxgTmCT5CQXv11/PZOdtQXYBlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7O94BY1lyhhnUTtsJ/8ESVPrO4sG2VsbHkJWGlGAZsU=;
 b=SB5I3LTCJNSRjy/D9xDDEKXzWIs+oBiUSA95atVy5ZFdHvMeGr8nfiOP2LeRVC3VXy11Cs3ki+EITDeu1Li3A/A38JBRVOh2gTRQTwpyigPWZSmXB258+DD63iWWiahpd+R7ZQhEvIJm9findU9B7CrDCC39QQGU7tfVfXVPpfrZ5sqxi2TtbZmDQ3dznnfIbBNHUeylZfFeVIqXzh+mvhFD2vKeywzMDX4BRDnCOzKJr8H9rrIGI0ucyZcQZtPi/bzffG5r187z3ObNvoggUJ4F5PxEc2gxot9XfX3s0EmFq5/KWJqCLRl8GADMkSQCHwLVRmmb/GP4NF7huF1Ryg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7O94BY1lyhhnUTtsJ/8ESVPrO4sG2VsbHkJWGlGAZsU=;
 b=aCFX7kFqa9oBYgz9EI3Jsq00PuG/1zjj/yV+/izcW9CkpGKPvfR6krwoj9PQFHVRYSu5pgJ0oGuTy/6UGKXUI37epDCCGS0s3AQQvV0F8F3mJLPzO0lx9Lid39/VzSZbCknv6zkXhPn48edmmnEbXamwJuDLvg9+x7ycoZUWoxc=
Received: from PH8PR02CA0049.namprd02.prod.outlook.com (2603:10b6:510:2da::25)
 by SA3PR12MB7924.namprd12.prod.outlook.com (2603:10b6:806:313::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 31 Dec
 2026 07:14:22 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::33) by PH8PR02CA0049.outlook.office365.com
 (2603:10b6:510:2da::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:21 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:19 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 24/46] drm/amd/ras: hold RAS events until the device finishes
 init
Date: Thu, 31 Dec 2026 15:11:00 +0800
Message-ID: <20261231071122.3105806-24-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|SA3PR12MB7924:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cf7a82e-c70a-4db0-31a2-08df670db166
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|82310400026|261223233116899003|36860700016|261022105027099003|22082099003|18002099003|261028144727099003|10067099003|261009223027099003|261021121427099003|261026140227099003|261009221227099003|261026121527099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: mZiH1wa8bV0vGbOAq7uvreDZBK6owbC2Gcnj/BSvoj5mXW0KrynOzZMn2ehQ+9By2k+HM28HG3BGnUK4pZOdTyKdqUP4Q385pjxq//Latv6QS8PXBChQGd4o4DWW5Po6S5cJaQxAD2KkkiGLyU0FIAFfsq/NQSK9pSgdO46bl3FlBdOGNFMrO7X8wet/+tubesD6MxQTE9mv7dmMRQ1xdZY23RQl574MY4BL/WWvQWeMtnsk4grb4t0kWEz2HBAeetDL4WWVUPN/OZnWJG5CE6vZMcIF+hFuFokX8wPpfdKBcW9OaKZ6DeaNw0ySv8dpd6WvbpIWMNzvw6G/iTCMHDgXoEVGIaxZpIxh+aVeQHZ+dPn19coIgi1h4LIER/RCATO5KAcOAx9eynftdVo8V4Aql/QVKQYA8Xp0IE+8dsQaknbFz+zV6aUcE0zg7I3laLd310/z9S0Qt61NdMScoc8tj8PNY9J3G294/hDcr6A5rDts20v7XcxPGfSxwjbY8Q9CeNiBJeiWOnkskDbDV3SoDSf1NMSFYK2xN5Ye5bI9OEalg5ttr9qLp6ZVUXozxdA5jxDDXw3IBowVClnPAdav95UsoyetVyZRDu+QpmM0HyOSJDQeBzEDrCr16sM2dWwLGfAZwuIqpG8GVZmhy+m95878DaDf0x5a60mgrTLJC9bU7FT9IygDJVX4tx+H4REcgQfoBfwRPbg4wRlVvw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(261223233116899003)(36860700016)(261022105027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261009223027099003)(261021121427099003)(261026140227099003)(261009221227099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nxbeZ2SgBJVMzl96rbrol5+/LhawDyL7UEFYXnIyjv4n3LAQSLpuMOIfYrITUd4cJq2zKOGrsOV4RKAvuaUxSB5H6sJvQzRLSAySUXsLTUvHBPLZyiLgiXk/t3wrjAh1XsJUJg7pl1nk/Qkpcvu10foIhuwvwpvVsHCn47F6umLAgbNKrISzayae3amFOQ8dJ7UGLJA5X8+fVI2U48Yzj9/p1+wRUICgMfheEd+70B+YZGNRBIYCFuKn2akQi9Td8EpYEHfXv6pEt4v3pdRYurtEie3sb9Dd/2CtDSTD9sJCnns69Uo8f3owkTN6+p1jif9kN0DiryzE9eIAY8r8y8CIxKd8OSAcb23hCMylnWr75NWpVj11iTA6V79MzfQsFdsdhMk6YuyuVx2LbbEXR+Pb2f9I1JzehgqAd+JSuEzPhdqEbD1sVdQSjO+qgiyD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:21.7753 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cf7a82e-c70a-4db0-31a2-08df670db166
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7924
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

The RAS process thread starts at the end of RAS hw_init and may ask
for a GPU reset. Running GPU recovery while the device is still being
initialized, or while init is failing and tearing down, races with
that path.

Skip RAS event processing until the RAS IP block is late initialized.
Pending events stay queued and are handled by the periodic wakeup once
init completes.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
index 3fd9108975d6..736a68332042 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_process.c
@@ -156,10 +156,16 @@ int amdgpu_ras_process_handle_consumption_interrupt(struct amdgpu_device *adev,
 int amdgpu_ras_process_begin(struct amdgpu_device *adev)
 {
 	struct amdgpu_ras_mgr *ras_mgr = amdgpu_ras_mgr_get_context(adev);
+	struct amdgpu_ip_block *ip_block;
 
 	if (ras_mgr->is_paused)
 		return -EAGAIN;
 
+	/* Hold RAS events, including GPU resets, until the device finishes init. */
+	ip_block = amdgpu_device_ip_get_ip_block(adev, AMD_IP_BLOCK_TYPE_RAS);
+	if (ip_block && !ip_block->status.late_initialized)
+		return -EAGAIN;
+
 	reinit_completion(&ras_mgr->ras_event_done);
 	return 0;
 }
-- 
2.43.0

