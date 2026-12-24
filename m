Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D44606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 24 Dec 2026 03:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DudKKc1Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672D210E416;
	Thu, 24 Dec 2026 03:23:41 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010022.outbound.protection.outlook.com [52.101.56.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BCFB10E416
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 03:23:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dV7QWPjUxYJvZWa/K8nhFg84ZRcx0+klWDgCch1yP9w04Dn/d6s9lhTXZz7lg+GDkZUuQ5Qe2l4IIGjlrk6J+UzS3ugSiO68z/24TTX1McqcJYgjDA2yTPX3P1KA3kZ8p//KHX+TL3sqce1Ea8zzUgcyYraOVKI2LoPZ1hXgZ0jEZ9pIzJ5ad8Y50R47+1QeU60uDY/lZZvdDxDTLqJ6VGVBkkij/f4tucb5jCRnFIkmQ1z+iHInBZg7Z/Nk1QuVhRUXIux1aYBIfiDC70sFLWHR+sw8j1+DID5ArpcgmZ1+VLRkrS5fHyXNBnwryByUpp7y7n+SjjEOdJ/HueRzdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3GbKA2CUGhx9IhBy0Ln00KgKqnZ/egs51IvZPjP+BBQ=;
 b=d+aPQERluiqoXvfTcWKCheawaiXSJxxPLPXZxWnrR/EUSYxeKX5uoUgoTLy7ZOyJB/6xNI/jNByIhPa4wFjJ6XHKUxHTpV8UH186TZKV3BRZ5pKlQXlvHQW7Uhbgiz6Gr3UfS2Cl/AhQsTaOUZAeAMWwnIIcl3vx+zi/TBsX4gkBLetc6wCIogB2D5JJFQvfJoYydoN1Cc/1SF8KhSkmWpxIvDDkl2kpNg3DDxXEkVZg1F/E3w0jDvZes/3ltzI8TvoDh8qEbxsCbw0sawtVW/+3rhNj2lotXxY3yOab4rGbWmKypgk0zVJwjaItp4pssRts4uRs60VsR41VJiLJQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3GbKA2CUGhx9IhBy0Ln00KgKqnZ/egs51IvZPjP+BBQ=;
 b=DudKKc1Zqxkbec3vbkC8g5YY9ee8lGYM9lmu8ndj2ycqSQbR7P5euvt695B3+ZGbiVxsbzACUvztK8IzroD2EO5+iiKK/8nAXI80W3sF9Zm27t0Gl6oT7Twd08SVacmzqOI3NrKzKvcDAW35VixngoFsQPbsHlbx2BvwrRNNS/o=
Received: from IA1P220CA0039.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:462::11)
 by BY5PR12MB4130.namprd12.prod.outlook.com (2603:10b6:a03:20b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 24 Dec
 2026 03:23:30 +0000
Received: from MN7PEPF0000014B.namprd04.prod.outlook.com
 (2603:10b6:208:462:cafe::67) by IA1P220CA0039.outlook.office365.com
 (2603:10b6:208:462::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 03:23:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MN7PEPF0000014B.mail.protection.outlook.com (10.167.254.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 03:23:29 +0000
Received: from liuxiang-mlse-vm.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 21:23:27 -0600
From: Xiang Liu <xiang.liu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Stanley.Yang@amd.com>,
 <YiPeng.Chai@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH] drm/amdgpu/ras: Fix MCE FRU text guard placement
Date: Thu, 24 Dec 2026 11:22:29 +0800
Message-ID: <20261224032229.486605-1-xiang.liu@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014B:EE_|BY5PR12MB4130:EE_
X-MS-Office365-Filtering-Correlation-Id: e58a153e-3bbe-4a6f-59a0-08df616d47fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|56012099006|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: RJSIXxNulThzMkg/3He3y6rvZrGduKc7NNXzOOey+3q1tPwcJ7LSf5YDnKvvwGdXk27RiuqBhsyfMHA1PqkJT0q1UJ/Nut3VqNgN9+Ov0XJnyjWVKo/TLaMtHJP2nyLyJ8ku3q97/ohMoKHXQvt4rPRK20Z16kq8qdhD08RyNhWROl6PoiUXqb9FgHwCzWtOhO/EQ2/yZgrWIv9deMh+H/ujub1loMPf06FDSQkwKI9N/N2e5BihHXd0Zm0OQz916PtDHCA6pTRxFQhUwXLDO/cfHOE2bxxExnYZQ/syiNvVhNCS6hsUFySmjRP0P2Uqqrygju4vniTu9r4x90uaO6NCDUFFY/fvXovmo4r+XniE7gHvSHtOZ5aiCMNtUlZo+1U7MGibJ5g02Z5FKwZTTZ6YGzoQWa48LzYjbZvk4JW390/0oA36qgv7ZMi6IvbrBMzIVBW+n+73907HsA08yqoSVQWFcKfw4xj3gFfnRcWi7YQENXjgpSvTKqqkRAQMqHM4T52sCYx7kXXBaRc2CT0msZy3upF5AJbR5cn1/e7ieneDSs5lWlB8LeX/ZWK0kprBcZKtR0shpfMj7Vy+bsZ2RrEGRvmZaS6d1I1rGlNjTAUXwPfhytMKKUO2NP56uwrSaq08nF/4TfjGdAgfxygxwZZ3dqvTB+0CzBZmKyS6Ra/I0fx6SAn/h83MO6bdS01fJbmn2Hmy62V/2bxSJQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(56012099006)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TclyN8lC0yJjuz6gHWVSeu66nxR9fRuSv8/iycZH53Dh/8XTcn4SWZz3Pad6hyBjrL+jn5e0Bov21hm7px3+g8dteXonHkRVfK+4/1J2jyWyTbSBRIOeYotcm3bw9pGN7iF0AYSe4N7jnxogP+AYJVStnmlZL8iKOzHiU22U3bNWuTbWFVGYq5RQkO5aqPzVjiOy/1oADaoxbKM4SNEbZVvQL03bkAzFtQu2Otp9kViII1XeRbmEjXuBKcU0KjtNgzI1wrI65o/1qjwh84YjHHFqD5pzxFsgye9Czk37uhANrOek3BvaiX9Vj2ymIpaeEIpUDD/kgoIkBYCSx3I8zp0Fdu4dg7hlmA/gPCtmxVBSu5Afh/GmGO0djaZtyPRRXZnYTAgeC4Mwtgv9KVnQESRKXXIvwAgriCd4sSO57HUwfIfDJ90xaG7C3tksWxwr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 03:23:29.6384 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e58a153e-3bbe-4a6f-59a0-08df616d47fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF0000014B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4130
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It's a typo from coding.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
index 6667b1c1b05f..d72eb8c54227 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mce.c
@@ -218,8 +218,8 @@ static void __fill_mce_to_aca_bank(struct amdgpu_device *adev,
 				       &err->vendor.amd.synd2, 8);
 				aca_bank->mce_fru_text_valid = true;
 			}
-#endif
 		}
+#endif
 	}
 }
 
-- 
2.34.1

