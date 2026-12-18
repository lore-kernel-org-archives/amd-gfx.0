Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93836606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d5x4V9Io
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BCB1113977;
	Fri, 18 Dec 2026 18:26:37 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011015.outbound.protection.outlook.com [40.107.208.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A517D113978
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:26:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fb5jQe04BIj0bvoToo30i2WHNWQ9NjSi5GoaonIuB16VeP4015KKZQ+5sU7IqEaWJlB/YsYWdyupvLluHwr+8o0YzzgwOKUALKKBU4yNn4exCfpRYGM0L7/oNa/P+34CFATRS+vyh951zyBKQXOJ0JK2dgkHHrtnRWa8nXdN8BBX8FUiHxUGClbvN6ErkGE2qXa7V/EkpEF8KCdW1608rIMqXBgFrd0e6p+6il1ObtBRZPRxRLG74lP76D6qVeiEexZU6C2f8d8xkjim7+VdbQcl+9eopICqaa5bCQ/5G+lK5FrvXrkTwoBfdLBUzeJJPT1P7DzFhWw1CPBHmBnnJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kXAEiwEiRdSVNoqOZoh6Lg2XoKSQGmNuK6ILgKhxuVU=;
 b=xe4HTkmDGzaYojmMjDvZLNPrb4zkWp2uon5mXYyllsLm1Umo8sEPZQ41/fd8zuHnFwxKwhYGr8bhq/YAUXnXsCSTj0tTDpVgdZzYc3QGVP8yAkqGHhecSO7TB+G5EZDLsNxdHM5B6whxGkMYYx5F1V2wPZFbz3wvKJCmXdfq29Ju1yZX/+TVidz+KT1hhQNdFfQzDaFy+0sa7e0spyF9vbxJxaBAQduI7whq8W93KPimE82k/w2kNMqO3PemUF+sDyi4EbLZox2Y5LZyVLkjkm2mIlPdjDSBc9e9NJ2z0ctgcS4uWYCenO91CDqWVGUmsuO8JdgCHc5/T02773IYgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kXAEiwEiRdSVNoqOZoh6Lg2XoKSQGmNuK6ILgKhxuVU=;
 b=d5x4V9IoWz3e8cipZf8hvNxNRbqGcgYc4AU6jO7aaCHGl0YW0z/aPMkIMTC9Jn+5FltVPTei3QoTJ0ovdBquaIhGqy2go5b0XYScee5MCCwvXh6Ilfd8+HbZ1HzHaO4iOYb9HCquZQdrVOkmOrtLZfCVw0qqU4O71Oof979wJ9w=
Received: from BYAPR06CA0044.namprd06.prod.outlook.com (2603:10b6:a03:d4::47)
 by PH7PR12MB6936.namprd12.prod.outlook.com (2603:10b6:510:1ba::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:26:26 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:a03:d4:cafe::4d) by BYAPR06CA0044.outlook.office365.com
 (2603:10b6:a03:d4::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:26:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:26:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:26:22 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:26:22 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/4] drm/amdgpu: Add wait_for_bootloader function to
 psp_v15_0_3_funcs
Date: Fri, 18 Dec 2026 13:26:12 -0500
Message-ID: <20261218182615.1351840-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|PH7PR12MB6936:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fc264a1-31dc-4531-1103-08df5d346cf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|261102123227099003|10067099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 5s6fAcw8hJhpDhdrcagXtQHwNZ6wOY/FwlTHPa2jHUc6lhuTJJQB3xorrJ7WcGGtWoSz+LU/hRenm0OjV6CuXGxk0GcEDVDy7VpCaCPkw8vnora2sj34LiJr9jFw6gJF6d+sCeRgeWEZ1w0ujRJpYH8Unhgn9p3PaJAii7MKV5q8bXEKRFwYbtHsjViqvNvxiL5b47Z8RueVuA2aBTtj7D5Yka5xoF/PCoH3tErui/uS6yxLXGS6FbWM8pHVE7QAj92K5js3kvdu0t3/XRxPyB0eP0oL65M0usqA1jbNg79h/eCUgjddYWOV2HRyo0ItG+GHDFvABJmmtpcHICzExxEAHixm8xISmPQjOi9ot47ZOGCYgkOfE7blnqcKbUCu3EKsrDi25J9bKAj6hqOrIk0soT+sAyNXb9wX0MSXhPWhxLTpfon4gl17ArzMfjwQ9agdAtX1o1Sp2Wh+39z7d9OJ3dDXIejH+W/PO1OkEYdT6UZYsrDMmzhwapms2jKIf1Ff2tYre1oBcYBV7HtqhiJ+4B9r5Ie0nQhvMcTr0FpB4k5Chu9BAAiXlZm6ILZSLZVuPC6/c6djkQOeQAPM7GoaArWR3aJtUSqlyPHyNJ8Kh/RfriHT20noTILhOExkmk8qtdH2UU8phQ5U+cZKWf2CeIbbyDYrn9orc6jH3mVsIsxD/X1Hhi5JKfq+E3Nsz9QpiE/Vac9FMy/axVfwrQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(261102123227099003)(10067099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FJYoQEsDi1grgwmusa6FXyl/zKJ3iZdBlceUlhvduB/v3OXHsjs7z0ATN6swdgUrflX4f8zJmbznvMc2HpprV7rEmcftEOtSq0UbyE8uVdr4Ojf2a40u9A8z+CGGIaNrnPogmvf0cCnrYN8YIQqd0EAJXYxBvUzfnS8F1PzjjPjQ0pR9HP6zkSEiXpN2a2/JIM6sTBf2iDfnOM8der3/Aemm+57H7JNUoUOK8es98T2jJ2DmwDlCP7CpoiPjl8PkFuRdUhCf7Ye0YUe4TvYivN34Ub3SBuDlRVJ9a5L/2bbbxvZSqbRZwgez1eAjLA6OKZljdA0MwyXrsXkNGagt2lmwGPvz9ob9pPeNAfDiDDHkCoAnEZmugdUKGn0AUNF4tJRd2Nft+mGTTgGgXJWkPIugC1z0tRC3IafIdboY+z+tCjXL30AntZfInDYZbq09
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:26:25.6843 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fc264a1-31dc-4531-1103-08df5d346cf9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6936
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Min <Frank.Min@amd.com>

Add wait_for_bootloader function to psp_v15_0_3_funcs.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index 7a0e92d972bf1..f70699d914ac4 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -841,6 +841,7 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
 static const struct psp_funcs psp_v15_0_3_funcs = {
 	.init_microcode = psp_v15_0_3_init_microcode,
 	.is_sos_alive = psp_v15_0_3_is_sos_alive,
+	.wait_for_bootloader = psp_v15_0_3_wait_for_bootloader,
 	.bootloader_load_kdb = psp_v15_0_3_bootloader_load_kdb,
 	.bootloader_load_spl = psp_v15_0_3_bootloader_load_spl,
 	.bootloader_load_sysdrv = psp_v15_0_3_bootloader_load_sysdrv,
-- 
2.56.1

