Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19A4606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cYfHdL/I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63C3C10E3D3;
	Mon,  7 Dec 2026 09:11:57 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010056.outbound.protection.outlook.com
 [40.93.198.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61C7A10F0C0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 09:11:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i6CA8aFVcOe2tkuFhgXE/GS0lJZB3XGNHypfqLgNGdtpq0eDLdw3KnjuAOec1hLx2FYIKzGL7ZKtBS/dl8/u2xWsgAobGORBq260qzoJgFJcZjn5AJxn5F7lOypkfpYYj5CiDHBN1XcN4t698P8XjMED2VO+r0JK08Sy8GJeYS5THq/5AYHfvMMpb79qFS2e9XBgY5WqjnwbXoW35EvO/B8NwQt0TZ3TsiZ9vdc96qZhunQSRL88FcX9We2wnUEeWiD5uUB87U60C93GI100PhhFIjDsVZ/KFScI03HUxV9D6UkV2wP2oy8Yv5gYKWAZawAHDhJY5BcXmTnEA5OcIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rkiqDSrgjLHolXZNOhWwHQSngoF8R0hd2rDapjOWG6w=;
 b=nVpM+1JfpLw+C8hGQ5jy3Y53uB7FddegjJcI0UrARB8w0FHzN13nRE5b1KkNQL0Jav4X7KF4JC9nK7MmM9E33V2Jt585+nmecUCbCF7+q3hm9Puvq5E7CfYM3DJUnjMkJUIgMoxwK5dBVaL0yn4/ZwbMoeAZRgKWssH4loA/KYqFImFuB+kpV9WLnLj0UkJb3iO6gn7DxvADmzb1d5L/N5OTMuRppU4OAebmSdEdJdiP6l7Yz5LzV+tPIu5RnQi3G8OwduE2PAN7kmYiAmtThpYKN3Tje+CaEtKDTb9Zkjg0U7Fa6X7NzymTfs8LxJdCZ2npGaQ9paOxzB++39wOmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rkiqDSrgjLHolXZNOhWwHQSngoF8R0hd2rDapjOWG6w=;
 b=cYfHdL/IOzmv+M61F56RB2ZTHhPkS7Np649ovNB4xGjN8nQndS7LSxXuefFBPpfuRmubV2Ako7t3GGwXHW5CSXFFZyfnmcOpL5h5DgkW1QeEMbNCan9BZt+8r7IMEmLWOVPeBT5ykpwGNCZOLvRR0WS3zaMD7t5O/HO+im2c02Y=
Received: from CH2PR20CA0022.namprd20.prod.outlook.com (2603:10b6:610:58::32)
 by IA4PR12MB379828.namprd12.prod.outlook.com (2603:10b6:207:143::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:11:47 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:610:58:cafe::91) by CH2PR20CA0022.outlook.office365.com
 (2603:10b6:610:58::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:11:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:11:47 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 03:11:46 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 03:11:46 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 03:11:45 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 1/2] drm/amdkfd: Report the full SDMA firmware version
Date: Mon, 7 Dec 2026 17:11:14 +0800
Message-ID: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|IA4PR12MB379828:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f155950-4e3a-40c3-3bd9-08df54421ee3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: J6beCsXWaK6lSt7/knVBgyPO2IVnFVJ9KTSRAfpj7tkQrca4Cy1Z4KChd5mT88p0x9i+O9AT+QyXZysa1VoXbr8tj24xc/Zqodno/Km9L/vnCDiSFJdA3fJ3R102GbBjyyhgA6KsMu2o4SqRAPW6DaFMrTkNPpaLzYzLW+2M2qVOoVOBxstivf31z9Br9wjHmELQoXhWzj8weScSQl2Nywp8WT60uhFqX8lvkVEY6j1b4HZse3SOIvEXXvbC8/QltDRrcRZgPP8VvHC/tNT/I4oR6/87z9UemZP11B7ssubMF1nC6fMwc/J4/eNCma3jU2SyHOF9SMRmtn5/jf2moYbOUkxeUP4FB113uzGjsGM/rJy0QY4nYPThnKDD9ANE1WY+k1NhTz1fHpkfi3q8Tltjz4oBuymLxwiszrTuxwdwir8D02OZJ+u0vfcUN193Stw5EJzEagaOytDf9YPcCkYoNqoVUo+jmvBPZKVXeceANtY3FvGpdSreDWZ5SehAUxZ9Pd50T8lYdVgQGtqOfF1enpfo9Za9gCEbUqAroxN8ll6QvulHIHw0A1XhvHV76CLtvETAWDMt3hfoDv0tFz60NWZjWe6spwRN9H97+BGf1n5pXvoU+sd+3BhgtA6evlDv1TvA8T/+6FgqbAxSw+gQZN4P+5KKLaWsVCJBtEzcAczl+Qf5nANtbL1sbtJhA/OrN44mKUCcbjz+hrFiOA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VY6nmlfi+3LUz87Ncu+xA8PzuJ6rq7XOvUVLNyXWY3RESb7Zitm3aCV0jED0e4qeHIuXQxI+T0vHh+5iCVyddE+GzZ/tsa8DFqFaiEt2IaoijJQt+SiQMBFOVEE9cfjGY4EZIB2ROhiPQsLIW/jlJWLB0qI680jH5tmP1QrNuJ8XVJaHf8hjPpp7g/Le55QiQigvB1tHgFhOi9Yw7gEYOo2W7qfAvRmqh6JkeYDA7Gv8gMq0V+VtAkvXw7thv9+9qRnTsaq+o2cadq1vum401eM5yowqAwhm0TmJblmT9pE2/ZZWsoVo/3QKuJJY2k66noTbHBLG1cl3MCy7xVNLO6OQfBJAkzicOg53CiwFFVNBmlIQI1xWXIH5hQn90BH1/bGcET5JLEtOoaxQwQ2eiknaxG4xf1NWmBMIk0Qd5nRyDxHZkmahUcjNlOj5pUs5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:11:47.1883 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f155950-4e3a-40c3-3bd9-08df54421ee3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB379828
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

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Widen sdma_fw_version to 32 bits.

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..df6e31185b6d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -356,7 +356,7 @@ struct kfd_dev {
 	/* Firmware versions */
 	uint16_t mec_fw_version;
 	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;
-- 
2.50.1

