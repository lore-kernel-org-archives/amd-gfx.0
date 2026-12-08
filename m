Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225BE606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 19:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=btZzSqfj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8C3D10EB24;
	Tue,  8 Dec 2026 19:52:58 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2B4210EAD4
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 19:52:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WplbYdw/y4KXIrJDJOxyNIU7GkvqUVvMlvUUPEFZVEzEEBZwBYNwiRhxdiIhssZRhf4uQtUGfackUwXpbZwMp/g11aRVdNNnZFNqvPYZ9dROiBfCANuzOa6JRhodAmpvVJyEqDRCaPngz/nY6KuOE1FlYUuxu6ew4T48bPdWcROENRJEdht1hOj6AFfTEaQrcGGSA6LD1+V2MFRftJ261UGt4XLi31tshOAjyuElpqFA41PMypJ+vGFGeAcsEg/Qjn3lSTRczI9nyQWvWgRxBNDqjNvfLVQfX0FdyUYdlfQB1OJp3TZ4+7eOa8o7NKPy+/R0rBNUAnZJgm+yFFwXjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzRg1KWUVe2rRqLpL0ETaFNZGmY07IujXYrYxrw4XJY=;
 b=SN+NPU44QTXYHjIRYfxRvgCan3oQw+rbEFIsTlCz2HrCWcTCljcB6lSklW995aSqPT59t6amD5cvrPqzIINAa7gPyrciuv/2MoAJ0mnkxhnpSRUNQOhMyagqRWuA0guwUmfQNkziHju8jc+m56Jy3ScnA3ndCoTpQ1x2C9BCgxjVK/qaH15t8B5/DsGG19Ey7qDysTnSEgV242p3IAm+ismCVL3wtp9rIWUDmy9LDOJ8mpZ5FEloT198uGBkmKHzfC/CgK8mNzORnzVktjgKzyWIQONEof6LeV1SRlG/5xX0vXpln59ksuMmSDbA/Y7wcKoyGATHtqbQnHbf67MjPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzRg1KWUVe2rRqLpL0ETaFNZGmY07IujXYrYxrw4XJY=;
 b=btZzSqfj6HlxwC8vbcV2p0HSROBll0uc4+JJooen/uaEg+ge9PTG3zgKF6oNEM2dJYqF73pffWRtZT86wj/ZBI0n2J6upAnW+qobdviK4o03bF1ETllvGujfuQLjgXG6bPIVv+t57g2U9PomP/N/LWZjuuhAH2hN/Ci7p1Pd8Gs=
Received: from CY8PR11CA0048.namprd11.prod.outlook.com (2603:10b6:930:4a::26)
 by DM6PR12MB4386.namprd12.prod.outlook.com (2603:10b6:5:28f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 19:52:49 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:930:4a:cafe::4f) by CY8PR11CA0048.outlook.office365.com
 (2603:10b6:930:4a::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 19:52:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 19:52:49 +0000
Received: from khazad-dum.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 13:52:47 -0600
From: Lancelot SIX <lancelot.six@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Lancelot SIX <lancelot.six@amd.com>, Mohina Ahmadi
 <Mohina.Ahmadi@amd.com>, Vladimir Indic <vladimir.indic@amd.com>, "Jay
 Cornwall" <jay.cornwall@amd.com>
Subject: [PATCH v2 1/2] drm/amdkfd: fix gfx12.1 trap handler restore barrier
Date: Tue, 8 Dec 2026 19:52:33 +0000
Message-ID: <20261208195234.217140-1-lancelot.six@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|DM6PR12MB4386:EE_
X-MS-Office365-Filtering-Correlation-Id: da7d12a7-6d06-4c76-05b3-08df5564d687
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: jWihtwdP1/dFdxlpKtDd07OJ5BG7hMbXlpaO3hXWpJoqB8aJFmb/nVXNkijQ7lYnucJ+zxz9qjeaffkQmAEvKKLvshtJr9DdTiNP9ggdxwSItg8gBWoE2HP4q4WKnnaYpWax6o4M4c9rgb2BnFICoip7s5wbLOOPY4ZKoHvZSStAzWQKl7wkqFE4eYzgxSmxDs47y357A+w3A7CORW6yZEDe5VwgPR2a/9lPT8IxuNJe/6MTJhei0xS8++RHgXEKtAnA5gtxXvyvtoSKqYHXgO9CBHqTxPY+hQprLIIr7l6eA0CxFU+YNHBsODWMlfvEnNIGWRBrHfKYd+f/0hqC10bt3UHH344ldXQEfTxkrHH1ZXPS6wjTWa4zQJL5jOHsDrAHEfLdtwZSsIIhQn4BRM605OWjENjfbCyVDz22IrTgtO5N7BLC44x3gDifaneY/LFzjrrVK/nC10RzuLfgjjLFSwqQk5ungpg6On5aN8eXzH4XoXGs+IYn39ec3R1fzdFc8RRS4dnWEz7JXmHgoYxQVns6t1ihW6HLIXlC2+YobYkP87UhbJ5btpNCWOaEmwsj85L7FRhZ4A/4bVV3LmYvJY2q1g4ZdAny3zz81B9GzEHm2Sog6VpE05iZ/PffSuvdeTRWjmsh3Ljeisr6y7dml5U75zv+c8P9UrEoYwUKoi4P6JmPVMeC+vWRwaEbca+59yBeFwC87ekYYl4lYw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WKtAuMmubTghVP2ZshPxPRoGlP+c5FQ2ptmpSTCASVL2Zm0261Gt6isM+CQSBJ543cZ87DYb+2EmakHMYzPaQqGCw7lVX7wP9ubsSQxt7cmdqxbhahdunQiD6mNPpHTSnJfKGUQD/RuDagfG5c7j3s3/0xN+PytLSByMelpuQnDBnFIKwIEW230JWfyZ7eULmBnQtnZC2G9kitKq63R/L0EM7l6S2rWn3sEEXl0bLQ4CZSotGg70HyVWe2ii/4w953wucTRIw/a3L9eZIURPwCER9OGpHpgNOiDW4AgY8XCTqjRDcxxhWe5yO6ceQMjPDF8AFZG0mk+RCx+99oFW2lIP+fUJb3HGfKN4GRmdj8RSXpoC5bR+FbVSJigiq1MSwqCNwfsFTJLSRbmwkCm0we76xVaaM5cSTDDjizFF+MBSXXvz/6eM6+bM6XdmCpx3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:52:49.3279 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da7d12a7-6d06-4c76-05b3-08df5564d687
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4386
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

In "function restore_barrier_signal_count", the trap handler restores
the barrier signal count stored in s_restore_tmp.  The trap handler
takes the top 16 bits of the register but the signal count is only 7
bits wide (bits 22:16).  Any data in the bits above cause the trap
handler to signal the barrier too many times, corrupting the barrier
state.

Fix by only extracting the correct bits out of s_restore_tmp.  On gfx12,
bits above the signal count are always 0, but for consistency this
change applies to both gfx12 and gfx12.1.

v2: - Add appropriate Signed-off-by tags
    - Extent the patch mesage to explain that the change affects gfx12
      for consistency but has no impact there

Signed-off-by: Lancelot SIX <lancelot.six@amd.com>
Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Cc: Vladimir Indic <vladimir.indic@amd.com>
Cc: Jay Cornwall <jay.cornwall@amd.com>
---
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 242 +++++++++---------
 .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    |   2 +-
 2 files changed, 123 insertions(+), 121 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
index 354eb20d9cbcc..9e4889f4ffbe9 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
@@ -3943,7 +3943,7 @@ static const uint32_t cwsr_trap_gfx12_hex[] = {
 	0x00030000, 0x807d847d,
 	0x8070ff70, 0x00000400,
 	0xbf0a7b7d, 0xbfa2ffe9,
-	0xbfa0014c, 0xbef4007e,
+	0xbfa0014d, 0xbef4007e,
 	0x8b75ff7f, 0x0000ffff,
 	0xbef1007f, 0xb8f20742,
 	0x84729972, 0x8b6eff7f,
@@ -4084,36 +4084,36 @@ static const uint32_t cwsr_trap_gfx12_hex[] = {
 	0xb96ef812, 0xf4601bbb,
 	0xf8000030, 0xbf8a0000,
 	0xb96ef813, 0x8b6eff7f,
-	0x04000000, 0xbfa1000b,
+	0x04000000, 0xbfa1000c,
 	0xf4601bbb, 0xf8000038,
 	0xbf8a0000, 0xbf0d806e,
-	0xbfa10006, 0x856e906e,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804ec1, 0x816ec16e,
-	0xbfa0fffb, 0xbefd006f,
-	0xbefe0070, 0xbeff0071,
-	0xb97b2011, 0x857b867b,
-	0xb97b0191, 0x857b827b,
-	0xb97bba11, 0xb973f801,
-	0xb8ee3b05, 0x806e816e,
-	0xbf0d9972, 0xbfa20002,
-	0x846e896e, 0xbfa00001,
-	0x846e8a6e, 0x806eff6e,
-	0x00000240, 0x806e746e,
-	0x826f8075, 0xf4605c37,
-	0xf8000010, 0xf4605d37,
-	0xf8000020, 0xf4601e77,
-	0xf8000034, 0xbf8a0000,
-	0x8b6dff6d, 0x0000ffff,
-	0x8bfe7e7e, 0x8bea6a6a,
-	0x936eff77, 0x0002001a,
-	0xb96ef81a, 0xb97af804,
+	0xbfa10007, 0x936eff6e,
+	0x00070010, 0x8b6e6e6e,
+	0xbfa10003, 0xbe804ec1,
+	0x816ec16e, 0xbfa0fffb,
+	0xbefd006f, 0xbefe0070,
+	0xbeff0071, 0xb97b2011,
+	0x857b867b, 0xb97b0191,
+	0x857b827b, 0xb97bba11,
+	0xb973f801, 0xb8ee3b05,
+	0x806e816e, 0xbf0d9972,
+	0xbfa20002, 0x846e896e,
+	0xbfa00001, 0x846e8a6e,
+	0x806eff6e, 0x00000240,
+	0x806e746e, 0x826f8075,
+	0xf4605c37, 0xf8000010,
+	0xf4605d37, 0xf8000020,
+	0xf4601e77, 0xf8000034,
+	0xbf8a0000, 0x8b6dff6d,
+	0x0000ffff, 0x8bfe7e7e,
+	0x8bea6a6a, 0x936eff77,
+	0x0002001a, 0xb96ef81a,
+	0xb97af804, 0xbe804ec2,
+	0xbf94fffe, 0xbe804a6c,
 	0xbe804ec2, 0xbf94fffe,
-	0xbe804a6c, 0xbe804ec2,
-	0xbf94fffe, 0xbfb10000,
+	0xbfb10000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
-	0xbf9f0000, 0x00000000,
 };
 
 static const uint32_t cwsr_trap_gfx9_5_0_hex[] = {
@@ -5098,7 +5098,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 	0x018c0000, 0x00030000,
 	0x807d847d, 0x8070ff70,
 	0x00000400, 0xbf0a7b7d,
-	0xbfa2ffe9, 0xbfa0018b,
+	0xbfa2ffe9, 0xbfa0018e,
 	0xbef4007e, 0x8b75ff7f,
 	0x01ffffff, 0xbef1007f,
 	0xb8f20742, 0x84729972,
@@ -5243,67 +5243,68 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 	0xb96ef812, 0xf4601bbb,
 	0xf8000030, 0xbf8a0000,
 	0xb96ef813, 0x8b6eff7f,
-	0x04000000, 0xbfa10022,
+	0x04000000, 0xbfa10024,
 	0xf4601bbb, 0xf8000038,
 	0xbf8a0000, 0xbf0d806e,
-	0xbfa1001d, 0x856e906e,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804ec1, 0x816ec16e,
-	0xbfa0fffb, 0xbef800ff,
-	0x00000080, 0xbefd0081,
-	0xf4601bbb, 0xf0000000,
-	0xbfc70000, 0x80788478,
-	0x937eff6e, 0x00070004,
-	0x847e907e, 0x8c7d7e7d,
-	0xbe80517d, 0x917dff7d,
-	0x007f0000, 0x856e906e,
+	0xbfa1001f, 0x936eff6e,
+	0x00070010, 0x8b6e6e6e,
+	0xbfa10003, 0xbe804ec1,
+	0x816ec16e, 0xbfa0fffb,
+	0xbef800ff, 0x00000080,
+	0xbefd0081, 0xf4601bbb,
+	0xf0000000, 0xbfc70000,
+	0x80788478, 0x937eff6e,
+	0x00070004, 0x847e907e,
+	0x8c7d7e7d, 0xbe80517d,
+	0x917dff7d, 0x007f0000,
+	0x936eff6e, 0x00070010,
 	0x8b6e6e6e, 0xbfa10003,
 	0xbe804e7d, 0x816ec16e,
 	0xbfa0fffb, 0x807d817d,
-	0xbf08907d, 0xbfa1ffec,
+	0xbf08907d, 0xbfa1ffeb,
 	0xf4601bbb, 0xf800003c,
 	0xbfc70000, 0xbf0d806e,
-	0xbfa1000c, 0xbf0d9a7f,
+	0xbfa1000d, 0xbf0d9a7f,
 	0xbfa10002, 0xbf068180,
 	0xbe804fc4, 0xbf94fffc,
-	0xbfa10006, 0x856e906e,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804ec3, 0x816ec16e,
-	0xbfa0fffb, 0xf4601bbb,
-	0xf8000040, 0xbfc70000,
-	0xb96ef81a, 0xbefd006f,
-	0xbefe0070, 0xbeff0071,
-	0xb979f822, 0xb97b2011,
-	0x857b867b, 0xb97b0191,
-	0x857b827b, 0xb97bba11,
-	0xb973f801, 0xb8ee3b05,
-	0x806e816e, 0xbf0d9972,
-	0xbfa20002, 0x846e896e,
-	0xbfa00001, 0x846e8a6e,
-	0x806eff6e, 0x000001c0,
-	0x806e746e, 0x826f8075,
-	0xf4605c37, 0xf8000010,
-	0xf4605d37, 0xf8000020,
-	0xf4601e77, 0xf8000034,
-	0xbf8a0000, 0x856e9677,
-	0xb96e04a1, 0x856e9577,
-	0xb96e0421, 0x856e8e77,
-	0xb96e3021, 0x8b6dff6d,
-	0x01ffffff, 0x8bfe7e7e,
-	0x8bea6a6a, 0xb97af804,
+	0xbfa10007, 0x936eff6e,
+	0x00070010, 0x8b6e6e6e,
+	0xbfa10003, 0xbe804ec3,
+	0x816ec16e, 0xbfa0fffb,
+	0xf4601bbb, 0xf8000040,
+	0xbfc70000, 0xb96ef81a,
+	0xbefd006f, 0xbefe0070,
+	0xbeff0071, 0xb979f822,
+	0xb97b2011, 0x857b867b,
+	0xb97b0191, 0x857b827b,
+	0xb97bba11, 0xb973f801,
+	0xb8ee3b05, 0x806e816e,
+	0xbf0d9972, 0xbfa20002,
+	0x846e896e, 0xbfa00001,
+	0x846e8a6e, 0x806eff6e,
+	0x000001c0, 0x806e746e,
+	0x826f8075, 0xf4605c37,
+	0xf8000010, 0xf4605d37,
+	0xf8000020, 0xf4601e77,
+	0xf8000034, 0xbf8a0000,
+	0x856e9677, 0xb96e04a1,
+	0x856e9577, 0xb96e0421,
+	0x856e8e77, 0xb96e3021,
+	0x8b6dff6d, 0x01ffffff,
+	0x8bfe7e7e, 0x8bea6a6a,
+	0xb97af804, 0xb8eef802,
+	0xbf0c8b6e, 0xbfa20003,
+	0xbe804fc2, 0xbf94fffe,
+	0xbfa10001, 0xbe804ec4,
+	0xbf94fffc, 0x857a897a,
+	0xb97a0244, 0xbe804a6c,
 	0xb8eef802, 0xbf0c8b6e,
 	0xbfa20003, 0xbe804fc2,
 	0xbf94fffe, 0xbfa10001,
 	0xbe804ec4, 0xbf94fffc,
-	0x857a897a, 0xb97a0244,
-	0xbe804a6c, 0xb8eef802,
-	0xbf0c8b6e, 0xbfa20003,
-	0xbe804fc2, 0xbf94fffe,
-	0xbfa10001, 0xbe804ec4,
-	0xbf94fffc, 0xbfb10000,
+	0xbfb10000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
-	0xbf9f0000, 0x00000000,
 };
 
 static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
@@ -5795,7 +5796,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
 	0x018c0000, 0x00030000,
 	0x807d847d, 0x8070ff70,
 	0x00000400, 0xbf0a7b7d,
-	0xbfa2ffe9, 0xbfa0018b,
+	0xbfa2ffe9, 0xbfa0018e,
 	0xbef4007e, 0x8b75ff7f,
 	0x01ffffff, 0xbef1007f,
 	0xb8f20742, 0x84729972,
@@ -5940,67 +5941,68 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
 	0xb96ef812, 0xf4601bbb,
 	0xf8000030, 0xbf8a0000,
 	0xb96ef813, 0x8b6eff7f,
-	0x04000000, 0xbfa10022,
+	0x04000000, 0xbfa10024,
 	0xf4601bbb, 0xf8000038,
 	0xbf8a0000, 0xbf0d806e,
-	0xbfa1001d, 0x856e906e,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804ec1, 0x816ec16e,
-	0xbfa0fffb, 0xbef800ff,
-	0x00000080, 0xbefd0081,
-	0xf4601bbb, 0xf0000000,
-	0xbfc70000, 0x80788478,
-	0x937eff6e, 0x00070004,
-	0x847e907e, 0x8c7d7e7d,
-	0xbe80517d, 0x917dff7d,
-	0x007f0000, 0x856e906e,
+	0xbfa1001f, 0x936eff6e,
+	0x00070010, 0x8b6e6e6e,
+	0xbfa10003, 0xbe804ec1,
+	0x816ec16e, 0xbfa0fffb,
+	0xbef800ff, 0x00000080,
+	0xbefd0081, 0xf4601bbb,
+	0xf0000000, 0xbfc70000,
+	0x80788478, 0x937eff6e,
+	0x00070004, 0x847e907e,
+	0x8c7d7e7d, 0xbe80517d,
+	0x917dff7d, 0x007f0000,
+	0x936eff6e, 0x00070010,
 	0x8b6e6e6e, 0xbfa10003,
 	0xbe804e7d, 0x816ec16e,
 	0xbfa0fffb, 0x807d817d,
-	0xbf08907d, 0xbfa1ffec,
+	0xbf08907d, 0xbfa1ffeb,
 	0xf4601bbb, 0xf800003c,
 	0xbfc70000, 0xbf0d806e,
-	0xbfa1000c, 0xbf0d9a7f,
+	0xbfa1000d, 0xbf0d9a7f,
 	0xbfa10002, 0xbf068180,
 	0xbe804fc4, 0xbf94fffc,
-	0xbfa10006, 0x856e906e,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804ec3, 0x816ec16e,
-	0xbfa0fffb, 0xf4601bbb,
-	0xf8000040, 0xbfc70000,
-	0xb96ef81a, 0xbefd006f,
-	0xbefe0070, 0xbeff0071,
-	0xb979f822, 0xb97b2011,
-	0x857b867b, 0xb97b0191,
-	0x857b827b, 0xb97bba11,
-	0xb973f801, 0xb8ee3b05,
-	0x806e816e, 0xbf0d9972,
-	0xbfa20002, 0x846e896e,
-	0xbfa00001, 0x846e8a6e,
-	0x806eff6e, 0x000001c0,
-	0x806e746e, 0x826f8075,
-	0xf4605c37, 0xf8000010,
-	0xf4605d37, 0xf8000020,
-	0xf4601e77, 0xf8000034,
-	0xbf8a0000, 0x856e9677,
-	0xb96e04a1, 0x856e9577,
-	0xb96e0421, 0x856e8e77,
-	0xb96e3021, 0x8b6dff6d,
-	0x01ffffff, 0x8bfe7e7e,
-	0x8bea6a6a, 0xb97af804,
+	0xbfa10007, 0x936eff6e,
+	0x00070010, 0x8b6e6e6e,
+	0xbfa10003, 0xbe804ec3,
+	0x816ec16e, 0xbfa0fffb,
+	0xf4601bbb, 0xf8000040,
+	0xbfc70000, 0xb96ef81a,
+	0xbefd006f, 0xbefe0070,
+	0xbeff0071, 0xb979f822,
+	0xb97b2011, 0x857b867b,
+	0xb97b0191, 0x857b827b,
+	0xb97bba11, 0xb973f801,
+	0xb8ee3b05, 0x806e816e,
+	0xbf0d9972, 0xbfa20002,
+	0x846e896e, 0xbfa00001,
+	0x846e8a6e, 0x806eff6e,
+	0x000001c0, 0x806e746e,
+	0x826f8075, 0xf4605c37,
+	0xf8000010, 0xf4605d37,
+	0xf8000020, 0xf4601e77,
+	0xf8000034, 0xbf8a0000,
+	0x856e9677, 0xb96e04a1,
+	0x856e9577, 0xb96e0421,
+	0x856e8e77, 0xb96e3021,
+	0x8b6dff6d, 0x01ffffff,
+	0x8bfe7e7e, 0x8bea6a6a,
+	0xb97af804, 0xb8eef802,
+	0xbf0c8b6e, 0xbfa20003,
+	0xbe804fc2, 0xbf94fffe,
+	0xbfa10001, 0xbe804ec4,
+	0xbf94fffc, 0x857a897a,
+	0xb97a0244, 0xbe804a6c,
 	0xb8eef802, 0xbf0c8b6e,
 	0xbfa20003, 0xbe804fc2,
 	0xbf94fffe, 0xbfa10001,
 	0xbe804ec4, 0xbf94fffc,
-	0x857a897a, 0xb97a0244,
-	0xbe804a6c, 0xb8eef802,
-	0xbf0c8b6e, 0xbfa20003,
-	0xbe804fc2, 0xbf94fffe,
-	0xbfa10001, 0xbe804ec4,
-	0xbf94fffc, 0xbfb10000,
+	0xbfb10000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
-	0xbf9f0000, 0x00000000,
 };
 
 static const uint32_t cwsr_trap_gfx13_hex[] = {
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
index 89844d08f3ce2..132e1a3e31633 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
@@ -1504,7 +1504,7 @@ end
 
 function restore_barrier_signal_count(barrier_id)
 	// extract the saved signal count from s_restore_tmp
-	s_lshr_b32	s_restore_tmp, s_restore_tmp, BARRIER_STATE_SIGNAL_OFFSET
+	s_bfe_u32	s_restore_tmp, s_restore_tmp, (BARRIER_STATE_SIGNAL_OFFSET | (BARRIER_STATE_SIGNAL_SIZE << 0x10))
 
 	// We need to call s_barrier_signal repeatedly to restore the signal count
 	// of the group/cluster barrier. The member count is already initialized.

base-commit: ff405215a086cc71f124f37275ff30737d30fcac
-- 
2.53.0

