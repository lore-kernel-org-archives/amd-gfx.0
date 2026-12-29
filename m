Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB0F606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 17:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Q9mxP5wZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91D6C10F31E;
	Tue, 29 Dec 2026 17:24:08 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013026.outbound.protection.outlook.com
 [40.93.201.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4871510F6A1
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 17:24:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xqZH7rLWCvE92+fp7h9ObhpVBVXIzv5XmrAP2fZzBX2lTdrOpmheBd8gkDjtjZHQ6wxQYEp+4vukljIs5UlC8ql/E2s6UfgyYcM4r+fS29g3IJgQPt8Vd+gO1GNj04sXtBJwrgmZW+mN0qwE3xHASu32ITk9Aog2/Azc+VAc2/nruVsYnCQFXNkhEPLNbC5BjDsDeyh86/w7ESG9HF/ix4sJcfY0lf+nQLHMG19U/8LzYc/BUQkPOTw5O3rJNyPHprDh4EUfUsyJZ4JH1B7/HSttxT97QtW700u9afJzfHk/CIjXPm5akGRyAH9wY3Kh6PUwgy9Bys3OFFWzbvueUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BSAjrJi/dr+g7fvsGI/EBeSQttcYAt63aDAwvcxQJxs=;
 b=OXrtFelTQrrxfPbC9y5+hKcLscOjjy70Tb1IFiLc0+rWs1ItWrlNhfryFqe0lgsvHrAxfCokq+FrGU7FOdde+D9vlZWXbQnmDNZkhQkl99kLhnzO51G69Y+m369EqxX4QQ2+rIqfSBO7E1CHXZsDns6FbkLO/63jb0dI1eMJE/b81GzKh8D5KoQzLYhN02w3ZZQr11yMTwZ2zo17Va0wGu6vPUpWUSg/+W5nH5XXnkFCYm6krr0LCe/Yo6IEX9uZ4HizfcDXbvQ7HQEB9u9hNLjg5ys2AeUPeYK59psfnpL3cMNxeh/AcihLBP/6Dp9qZ9qSBTroM1KEMEtbEOBPvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BSAjrJi/dr+g7fvsGI/EBeSQttcYAt63aDAwvcxQJxs=;
 b=Q9mxP5wZ0xqBOX2dZPqBLQbGXaTaKYkA8AVCtA4IYdOqzzcEb2g6+M9SNsMf1yGmcvjQEX+VXbALvEyLo3goUfPBfbJFBiJ5zfGHFCVKNKhILSqbORc1Qhhy1nDGcSHLEvzp6K2+gAb/8HM43aMsAbmfHHES5Y45ZE27LQG+A+A=
Received: from CH0PR03CA0333.namprd03.prod.outlook.com (2603:10b6:610:11a::7)
 by IA1PR12MB6604.namprd12.prod.outlook.com (2603:10b6:208:3a0::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 17:23:54 +0000
Received: from CH2PEPF000166BF.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::3e) by CH0PR03CA0333.outlook.office365.com
 (2603:10b6:610:11a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Tue,
 29 Dec 2026 17:23:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166BF.mail.protection.outlook.com (10.167.252.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 17:23:54 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 11:23:54 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 09:23:53 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 11:23:53 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Rodrigo Siqueira
 <siqueira@igalia.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>, "Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH] Reapply "drm/amd: fix gfx hang on renoir in IGT reload test"
Date: Tue, 29 Dec 2026 12:23:43 -0500
Message-ID: <20261229172343.1484873-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BF:EE_|IA1PR12MB6604:EE_
X-MS-Office365-Filtering-Correlation-Id: a74cedeb-13dc-4b1a-5143-08df65d08391
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: 4b9id52SSDCQ1KlGiPDdMQdsdPwBfjrvnmpXottaFr/UdWfVUkFV0Ctj0JuYLSzlqApqtJWf6uXifb2G/pidVulj3GL9Lax2anFAVbkPhmB6Onq2fC/UVWqG9TACDgeaKxQ0vKwyttElrJ54077NvDrSgl5LY0ps5NRxMT4seHzsiCIsEgApPlPAu/SobKlofeEoMECfgHOiM89xqjRB1/q/c+0wvSh4Ed+OTUsJwKqBIO/f2d6CjyNOnwAOBbLYXkO29z7LrIEUGqorTFZGMoiXBjikvUPJlJtpOojQ8vgINY8crTkswjJyUwaiiwttCyH21B10Qp/IxjRUqf6nSjeBYXqBvZi5v22r8Z+RErKCTb+6rUoAfGL4RWuP2QePR0nPfArhsVCcBxmRtKl+3kC+ZafYXpiWrhmuoRsItFAn6igN1DCZtMV4jxqEVmHPjNYl4brt8tDt+Qo9o6adOmSkxsD7gGbmQQelD8sxfvZSxAUdlMvUvQZPvCb4WHOCnHeJl/50K7bMiaURrEVN1NdMTXs9GdO67uZ6HipRf7hwt0z0G3NI4lPiQufNQQr6QeyV+38hL7XXq/NpKNw4mXz9RfoVYb2gVp7KruDOH4KtxkLSyV3nnaN4b79IpXEpzp1eH/j7JX1YmSCvTmQa1w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5p0uzXzEuew3iIXNAXS5jlaz+iSZ/ZeEj9amgQz9E5xLALbkoYHtcwOrEPJIShbz5pwTd+FMAD9yOwH+WspLgJsRuyaX4mUp4lkPXd2dQIVtPlShW1E4C0tTKAFZ7h8oZs2RvePk5SbuOSiinH776gYlz97gMz8NeupxewUm0KuIiLLXzl5KV/ysYg6w+orWYTDYdRJQLzFWz+P0XBhg0lJ2cuiRqbcJJy+KJ0uDrDQBGB+g4GsPJh2n/tK6sKDaIc0QMLWm4F1sOFlC71eo/+1UMjq0SHfDvsRJnfmpsHZcQPTRLVrqzTjrmHwPQxtKwAz/BGhHuioF4wJJ43AvXWx0i+mGn1epdDbGy3lAaZlUUnsD899cB4LJn6bMcRaakVf1eKtWvp21I1cFcEGaoKZ7Qdq810FISx6TCGYyuKsnLonKklOMc19YOkqiG9WN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 17:23:54.4246 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a74cedeb-13dc-4b1a-5143-08df65d08391
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6604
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 66a50fa49db53cf2b1894d4cd7c1b5b522276706.

This breaks passtrough of renior iGPUs.  The replacement reset is in
amdgpu_device_ip_fini_early(). That function only runs when the driver
is unloaded. On reboot or poweroff, amdgpu_pci_shutdown() only calls
amdgpu_device_prepare() and amdgpu_device_suspend(), so the unload-time
reset is never reached.  Bring the check back.

Fixes: 66a50fa49db5 ("Revert "drm/amd: fix gfx hang on renoir in IGT reload test"")
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6377
Cc: Rodrigo Siqueira <siqueira@igalia.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index b2024d05aa5fd..6b8a16c9db885 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -822,6 +822,10 @@ static bool soc15_need_reset_on_init(struct amdgpu_device *adev)
 {
 	u32 sol_reg;
 
+	/* CP hangs in IGT reloading test on RN, reset to WA */
+	if (adev->asic_type == CHIP_RENOIR)
+		return true;
+
 	if (amdgpu_gmc_need_reset_on_init(adev))
 		return true;
 	if (amdgpu_psp_tos_reload_needed(adev))
-- 
2.56.1

