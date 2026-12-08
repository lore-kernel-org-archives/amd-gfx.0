Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8701E606A33B
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 09:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=epCYoQ/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CC5310E555;
	Tue,  8 Dec 2026 09:57:00 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013007.outbound.protection.outlook.com
 [40.93.196.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5891510E555
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 09:56:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K/aXFaSJdJFqafbAglPhKa0QRd9aVl5GFMxhoJXPsTx3lVxTtR7fc6KtBKtGCG2llnaiA1Px95nVzfT5y3sQtjMtrBaNRvk/zkCxwgfKDI1SDwSnInDzhXceWPpGO+V5wzlPwh30ClUkYBC/WXb6FsoHDc3MTSqQ5BALpNqieP3lmf2TlHpZuJEBKJsEWXGKBC2uZKNhURRnhZBdBrQxsc35heCNjXeZI7OAEW413AtBDsP4YPmTzKG2UNm7z6ZZ3qr5DrntPc3hcL1NpKSY9totMOriN6HJf0EJrvQn/bpti3uO3FG+v8ogH44vPv5FjO3WP7Bb/oXNv0rMq6RHTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7qF7paCS2Tzu6mT5bjOoMD9JBUCoax5crMBRYbcSH7k=;
 b=bUHGByFetOXe0lEaZrFSrvCC9xhsY0utwEfWTF4u5XE8ew5z1E4XPODNrgYR14348QjI1+S03O+bX6i8/z1Glxl57paaeESfbvvjY6ORkHYfWqDLIaag2Cc8gKxt0GQvOOgoQFlf9eycsuS2E90l0jR7qotI0RZlmEjs1xubRb8kkJpHgIsAQ9MclV09CGGfHtnfk8poxDg5Vccv43PZAibw2j3TCChsr0o36+eVLXB7flyp2Mgt1LGYGAhxUVp4IyI5UQLaRi9pmoRW1i6IKaZuLJIhOINFa7fMxxb77hdolqiXHOEwRVG0VIFfl7UsNTBe83l1khb4UtPVKs9Liw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7qF7paCS2Tzu6mT5bjOoMD9JBUCoax5crMBRYbcSH7k=;
 b=epCYoQ/OrzGUI5nfv6rMbKw8EubLTyYbjEesEfUOFrjce50DnehLLS7pWnxDTw3DRivU9j2/0QM4S0zXucjEMTBAAIbq1BZDE1EMt8xcMSd9ofCguSXbES769Mjepp+DlcVIAjg0vtyML06JcQZQcYYO7gURZ2gJGbky2RbYSlE=
Received: from BN1PR12CA0002.namprd12.prod.outlook.com (2603:10b6:408:e1::7)
 by LV3PR12MB9096.namprd12.prod.outlook.com (2603:10b6:408:198::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 09:56:49 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:408:e1:cafe::53) by BN1PR12CA0002.outlook.office365.com
 (2603:10b6:408:e1::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:56:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:56:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:56:48 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:56:48 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:56:41 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>, Felix Kuehling <felix.kuehling@amd.com>
Subject: [PATCH V3 1/2] drm/amdkfd: Report the full SDMA firmware version
Date: Tue, 8 Dec 2026 17:56:02 +0800
Message-ID: <20261208095641.2653985-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|LV3PR12MB9096:EE_
X-MS-Office365-Filtering-Correlation-Id: fa1f9536-d4b5-4ecc-064d-08df5511937a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|36860700016|376014|261021121427099003|261021123027099003|261009223027099003|10067099003|261102123227099003|56012099006|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: wb56AZDOJVbyu6pEq7cvthy7sXxn+1nLzGNblyRdWNdqLLtD5d+ChTjgpy+CSM6LZzTjQvlH1HCW8UDEkp7RzGhtK9RwOaey4NyLFkytkdCJb4rkuCUFzw+1S7dLpJhUsCxqbrQuAWPdD70jLvcI2Q2EMgSHHw0dW+7ERPOjKNsptaKHhGlcZnagUOZvwiNPqosi5X2cS7aiPO8D46ETHGB28d5aTwHnOXbGa2+i2rSruKJxH9EwhfFVWmJRajqBkwxZlOsSMVE4szKYFA/KknL/0HkLje4D22pX6XK8A1NMj3IkPTyfolTGYyLRK0HZZWSqtB4WMH3CEjFx9aQ1RLmk9QGHYokFl59TTvfyGFL+BKiQhcuxtKCII3OmOJdoyG2KkuLBqdph0MMFBO++mZak2fBF74QSPYwG6XMUanpuV87eIYVAphyvprcvF9SXbeqW311kd0oJsoyBoPiSWaQIXdD9zvfmI2r2nsRBOP1C7VWl9RriQtVmuYm3f4GPGLxB7jvzdnffX5UzKY7mWqHKmSlt+bbf1zzLnlGDyA/FrC1b3BI0QdQ1drmefedJDgCy2Go7MHe6LjQCq+4445jq+uQHXZBId0xUb0nq0W4OQgryvcxLMNbVojFkIp2MpM6ySy+AX51kFAWOZDjXEMPuWAbxtTqojiicSS9WI7Uq757WTc8aVNF5q2zpk884hiJeFtH5/tXxPPPMpgUfpw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(376014)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003)(261102123227099003)(56012099006)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9DNXmBHF9jR1uC84OgrpcL8iujRp6WPlLFOXH3Wcwl4M+78g6XIkjEp00Jp9yzUUWUpAR8hHbh2tLZpHD7+MTGGXSl+2U3fnEuIonfLc0BQVHcHGL/UBcWhsmB1ttOMtjESvXQNmTgH/T+fiZzVlUgVKUlof25v2c/cKM54L/alVODc4kkvmJdIqTx6XJ7DdDvn195/kjMZVPIzjwRuOFUwaiSM3zspaw+jUL7eaVl3DBVpOKFYzMiW7ixkteSYxrqm2lTRBasWPB06Et1ny4RZdm9SU7iSkJ3yiXIw12EIrQ2fmpkA8ylfVLISS64/D/0vEypxgXww+mxEDeC5xsg0zHm1vCNYh96/shKIDgHbLIE35D80Vy1YNu1fcO/K20hEWRcU5HfGoGYsndHO509JrymmjGK/j6WU5im+TPTp+LjIJ+JYAJL/t9OSA42pb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:56:48.6529 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa1f9536-d4b5-4ecc-064d-08df5511937a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9096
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

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Store the full 32-bit value returned by
amdgpu_amdkfd_get_fw_version(). Use the same width for MEC and MEC2,
which KFD reads through the same getter.

v3: Also widen the MEC and MEC2 firmware version fields to 32 bits

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..291d7b89ca8e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -354,9 +354,9 @@ struct kfd_dev {
 	bool init_complete;
 
 	/* Firmware versions */
-	uint16_t mec_fw_version;
-	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t mec_fw_version;
+	uint32_t mec2_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;
-- 
2.50.1

