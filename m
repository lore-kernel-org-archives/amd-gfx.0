Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F00606A687
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 19:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2HDn4oxs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CCD710EAD4;
	Tue,  8 Dec 2026 19:53:04 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013043.outbound.protection.outlook.com
 [40.107.201.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E940010EAD4
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 19:52:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wc54q1z9l98aW8oUof1Rrk/4EEMbFtVyCe5/ZdibCxE6KLSExZWwZ2/DfqZ5LxWldrYBH8CAtuBysBI51jhLaBo+RVDGT7Tip3B9NLJRa5quruRRhqlPSD8JZx5XZbPkkWUZXqt2oE2A2+GUKIz2IT1dwcKLhba7jp1raUXTI5R8QQOBKxelaujlMSyy0SYX6/70o3OlLU1FfRQTVoaa95waceymnWWqx3v4yIjx5Ry/t4D00Wl694fpNK7oKtkmDCGf7IDiu0mRyOxxTSI56+Aznb4q0Ay8r6QhNXL8g+shBWic2LmVTNKo3Bc0LMv6plQZvxWwuZgQtIoM12Kf0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=02y7qGWItc9Bj78o0Fo9xRmlghw+qXaMJ9xtOqpx5ug=;
 b=EhWCKbzacB42jnK9c6hh1QIj1Rm6UaVyBjKke74S1w0W1HMu8GUyOAKW6I0RR0vtBtu2uZqaDTiE3UN3isQnCSNXivQXijEppIWUmtbLKlOu+6KmJwVDwNgBQ7lL9u6agAEX7TPxOYvCFJ1McuwyaH+dNA/NPxQc+1Qnag0EN3hJuQQNq4Q2e/hxPI0wNsYgRKzxM6uJtvDW8Wq+TW632VvGM6E+kGagVC1CpPpfxEF9Aol/VkRO/czAxg9MJ9M0II4y3+/CcLqcK7qkT9/fiuVWCWax2S6YYB58Btswv3FV+HF5olmzRtn5gsWMNVtnhnbytArQoUCEbXz/R47EJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=02y7qGWItc9Bj78o0Fo9xRmlghw+qXaMJ9xtOqpx5ug=;
 b=2HDn4oxstHJIkaBeqOsX3uT8FEn9uzYHty+w+FM/zjyIrOC8vX60obfrADCuac+94HIgr6+F5Tv+UdViR92vUVpoXGQutybxUu1rKtAMYYl9Ld+buGO5Yu/zcxeJ8JQg7eYRGhqUiVb6knbEf91kWdYpIBQ41Kdu2Wzouqq22Wc=
Received: from DS7PR05CA0012.namprd05.prod.outlook.com (2603:10b6:5:3b9::17)
 by MW3PR12MB4411.namprd12.prod.outlook.com (2603:10b6:303:5e::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:52:51 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:5:3b9:cafe::85) by DS7PR05CA0012.outlook.office365.com
 (2603:10b6:5:3b9::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 19:52:51 +0000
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
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 19:52:50 +0000
Received: from khazad-dum.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 13:52:49 -0600
From: Lancelot SIX <lancelot.six@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Lancelot SIX <lancelot.six@amd.com>, Mohina Ahmadi
 <Mohina.Ahmadi@amd.com>, Vladimir Indic <vladimir.indic@amd.com>, "Jay
 Cornwall" <jay.cornwall@amd.com>
Subject: [PATCH v2 2/2] drm/amdkfd: gfx12.1 trap handler skip unallocated
 named barriers
Date: Tue, 8 Dec 2026 19:52:34 +0000
Message-ID: <20261208195234.217140-2-lancelot.six@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208195234.217140-1-lancelot.six@amd.com>
References: <20261208195234.217140-1-lancelot.six@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|MW3PR12MB4411:EE_
X-MS-Office365-Filtering-Correlation-Id: 791ce52e-7ae8-4aef-093f-08df5564d767
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261028144727099003|261026140227099003|261021121427099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: KbgazPr/9zNz1DGfa03RdYtBkxq4t2ESP5rnJGhplmIqxzW2LxGsbHkFt5TshXfqCQxWmvrteKjzm7Ue0SF0NKNq0rsx7Xb+DCfmHwViHDCWYSlEkDR7NTxib5ypwPEkquDnY5Khc0D4U1qzlb4iUgaoJxH6x6KeH+L4MibNaqA7N9fwmDnQARP4E5Xq0VW24BqMMEQd/htGd5i7u0Lp4kMswJ16A5ZsFbbS9fGSGJAyxFnhS3FpADT4KIZRazUXj2XB8xq9/bBj2AhJ6NG9m+TGPQfe99Yd08c45lfR2mBOD6mF3Umg7f6ntfQZ8RdYqfCvBHpr5fURpRlHLFvBJPkF7lLtGAyfko5g2fmf/jjMFfHSccsJjzs69M+Y4fEreJhLaLLPh2dDXNLRky8A2xif0OTVxP/m+LtyJRnmOkW065Zg4JIn7NBreTAuEHo7lL7Pd7VwmZRYHZERDyg8ztlQaU03QOs6h6oQALDa6Dk/p9iSrWSeZjO53wIsMP1xchX8jH8nhTgRKeWNUQbO7IWZdrthtmWaEO/B2WokgYIK/fuopV1dgi3t/xAV6fMRcm0dIxPoJVQ2dVTgBCNgu/M087mwS8itsgJAndx+EQ3rz2lKgC5IdQkm4eYSCjSmZOt7aJseKDIhNl5iUWIs1anYGhwVR9mGdUmuYRSc2hb241lPIfCxqO2RmrkTu++MYOtRBLi2b+tno+QGaLoXrg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: D8fsjRLSd2sposqk4NYybRN2l/0vd59OHqcwYRbdJfA/R2Hycb6dMywn/WxSVFWue0tC4aiSGh/v3WwPkHX1XZxa8PA/KopGO+NXtwSfUN9HPKLdNcuL2GMUc+KSvGkdnV1aRSa82y0eFNnyYW76Ky8NFu93rcuMSFQXI7Qar1s9SF5gV6NMzIlNJylhu7jQlYWHDYSAqubN/pSPbRxomiL4bx1f+AUZQkA7zIJypuUw8eikprkZ9JFX+9JenqLwDzkoTOuRjeudHTDiaIeLcwjeiuOEA5NPqhMsF/NDHaAhzPGnvffvxtF9vZ4Y+ST+Yw3xcmE0avJSIFkHWEDImrAogGKdbq0a7GFo+/RyCrIS+OZ/OfgimHDGcINaGWvo7+6uYX3U2lVpWFXRNSQjx3fLnMqQO7FEiI8XbXVi1ch1s9FhHDVjLA1BJJiFl2qd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:52:50.7960 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 791ce52e-7ae8-4aef-093f-08df5564d767
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4411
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

Restoring unallocated named barriers is invalid, and has unwanted side
effects.  When saving the named barriers, s_get_barrier_state indicates
the allocated named barrier count in bits 26:24.  Use this information
to be sure to not restore any barrier outside of the allocated range.

v2: - Add missing addequate Signed-off-by tags
    - Only rematerialize s_restore_size for gfx12.1 as gfx12 did not
      clobber it.

Signed-off-by: Lancelot SIX <lancelot.six@amd.com>
Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Cc: Vladimir Indic <vladimir.indic@amd.com>
Cc: Jay Cornwall <jay.cornwall@amd.com>
---
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 196 +++++++++---------
 .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    |  13 ++
 2 files changed, 115 insertions(+), 94 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
index 9e4889f4ffbe9..0622a9563d399 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
@@ -5098,7 +5098,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 	0x018c0000, 0x00030000,
 	0x807d847d, 0x8070ff70,
 	0x00000400, 0xbf0a7b7d,
-	0xbfa2ffe9, 0xbfa0018e,
+	0xbfa2ffe9, 0xbfa00195,
 	0xbef4007e, 0x8b75ff7f,
 	0x01ffffff, 0xbef1007f,
 	0xb8f20742, 0x84729972,
@@ -5243,68 +5243,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 	0xb96ef812, 0xf4601bbb,
 	0xf8000030, 0xbf8a0000,
 	0xb96ef813, 0x8b6eff7f,
-	0x04000000, 0xbfa10024,
+	0x04000000, 0xbfa10029,
 	0xf4601bbb, 0xf8000038,
 	0xbf8a0000, 0xbf0d806e,
-	0xbfa1001f, 0x936eff6e,
+	0xbfa10024, 0x936eff6e,
 	0x00070010, 0x8b6e6e6e,
 	0xbfa10003, 0xbe804ec1,
 	0x816ec16e, 0xbfa0fffb,
 	0xbef800ff, 0x00000080,
 	0xbefd0081, 0xf4601bbb,
 	0xf0000000, 0xbfc70000,
-	0x80788478, 0x937eff6e,
-	0x00070004, 0x847e907e,
-	0x8c7d7e7d, 0xbe80517d,
-	0x917dff7d, 0x007f0000,
-	0x936eff6e, 0x00070010,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804e7d, 0x816ec16e,
-	0xbfa0fffb, 0x807d817d,
-	0xbf08907d, 0xbfa1ffeb,
-	0xf4601bbb, 0xf800003c,
-	0xbfc70000, 0xbf0d806e,
-	0xbfa1000d, 0xbf0d9a7f,
-	0xbfa10002, 0xbf068180,
-	0xbe804fc4, 0xbf94fffc,
-	0xbfa10007, 0x936eff6e,
+	0x80788478, 0x9372ff6e,
+	0x00030018, 0x84728272,
+	0xbf08727d, 0xbfa20011,
+	0x937eff6e, 0x00070004,
+	0x847e907e, 0x8c7d7e7d,
+	0xbe80517d, 0x917dff7d,
+	0x007f0000, 0x936eff6e,
 	0x00070010, 0x8b6e6e6e,
-	0xbfa10003, 0xbe804ec3,
+	0xbfa10003, 0xbe804e7d,
 	0x816ec16e, 0xbfa0fffb,
-	0xf4601bbb, 0xf8000040,
-	0xbfc70000, 0xb96ef81a,
-	0xbefd006f, 0xbefe0070,
-	0xbeff0071, 0xb979f822,
-	0xb97b2011, 0x857b867b,
-	0xb97b0191, 0x857b827b,
-	0xb97bba11, 0xb973f801,
-	0xb8ee3b05, 0x806e816e,
-	0xbf0d9972, 0xbfa20002,
-	0x846e896e, 0xbfa00001,
-	0x846e8a6e, 0x806eff6e,
-	0x000001c0, 0x806e746e,
-	0x826f8075, 0xf4605c37,
-	0xf8000010, 0xf4605d37,
-	0xf8000020, 0xf4601e77,
-	0xf8000034, 0xbf8a0000,
-	0x856e9677, 0xb96e04a1,
-	0x856e9577, 0xb96e0421,
-	0x856e8e77, 0xb96e3021,
-	0x8b6dff6d, 0x01ffffff,
-	0x8bfe7e7e, 0x8bea6a6a,
-	0xb97af804, 0xb8eef802,
-	0xbf0c8b6e, 0xbfa20003,
-	0xbe804fc2, 0xbf94fffe,
-	0xbfa10001, 0xbe804ec4,
-	0xbf94fffc, 0x857a897a,
-	0xb97a0244, 0xbe804a6c,
+	0x807d817d, 0xbf08907d,
+	0xbfa1ffe6, 0xf4601bbb,
+	0xf800003c, 0xbfc70000,
+	0xbf0d806e, 0xbfa1000d,
+	0xbf0d9a7f, 0xbfa10002,
+	0xbf068180, 0xbe804fc4,
+	0xbf94fffc, 0xbfa10007,
+	0x936eff6e, 0x00070010,
+	0x8b6e6e6e, 0xbfa10003,
+	0xbe804ec3, 0x816ec16e,
+	0xbfa0fffb, 0xf4601bbb,
+	0xf8000040, 0xbfc70000,
+	0xb96ef81a, 0xbefd006f,
+	0xbefe0070, 0xbeff0071,
+	0xb979f822, 0xb97b2011,
+	0x857b867b, 0xb97b0191,
+	0x857b827b, 0xb97bba11,
+	0xb973f801, 0xb8f20742,
+	0x84729972, 0xb8ee3b05,
+	0x806e816e, 0xbf0d9972,
+	0xbfa20002, 0x846e896e,
+	0xbfa00001, 0x846e8a6e,
+	0x806eff6e, 0x000001c0,
+	0x806e746e, 0x826f8075,
+	0xf4605c37, 0xf8000010,
+	0xf4605d37, 0xf8000020,
+	0xf4601e77, 0xf8000034,
+	0xbf8a0000, 0x856e9677,
+	0xb96e04a1, 0x856e9577,
+	0xb96e0421, 0x856e8e77,
+	0xb96e3021, 0x8b6dff6d,
+	0x01ffffff, 0x8bfe7e7e,
+	0x8bea6a6a, 0xb97af804,
 	0xb8eef802, 0xbf0c8b6e,
 	0xbfa20003, 0xbe804fc2,
 	0xbf94fffe, 0xbfa10001,
 	0xbe804ec4, 0xbf94fffc,
-	0xbfb10000, 0xbf9f0000,
+	0x857a897a, 0xb97a0244,
+	0xbe804a6c, 0xb8eef802,
+	0xbf0c8b6e, 0xbfa20003,
+	0xbe804fc2, 0xbf94fffe,
+	0xbfa10001, 0xbe804ec4,
+	0xbf94fffc, 0xbfb10000,
 	0xbf9f0000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
+	0xbf9f0000, 0x00000000,
 };
 
 static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
@@ -5796,7 +5800,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
 	0x018c0000, 0x00030000,
 	0x807d847d, 0x8070ff70,
 	0x00000400, 0xbf0a7b7d,
-	0xbfa2ffe9, 0xbfa0018e,
+	0xbfa2ffe9, 0xbfa00195,
 	0xbef4007e, 0x8b75ff7f,
 	0x01ffffff, 0xbef1007f,
 	0xb8f20742, 0x84729972,
@@ -5941,68 +5945,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
 	0xb96ef812, 0xf4601bbb,
 	0xf8000030, 0xbf8a0000,
 	0xb96ef813, 0x8b6eff7f,
-	0x04000000, 0xbfa10024,
+	0x04000000, 0xbfa10029,
 	0xf4601bbb, 0xf8000038,
 	0xbf8a0000, 0xbf0d806e,
-	0xbfa1001f, 0x936eff6e,
+	0xbfa10024, 0x936eff6e,
 	0x00070010, 0x8b6e6e6e,
 	0xbfa10003, 0xbe804ec1,
 	0x816ec16e, 0xbfa0fffb,
 	0xbef800ff, 0x00000080,
 	0xbefd0081, 0xf4601bbb,
 	0xf0000000, 0xbfc70000,
-	0x80788478, 0x937eff6e,
-	0x00070004, 0x847e907e,
-	0x8c7d7e7d, 0xbe80517d,
-	0x917dff7d, 0x007f0000,
-	0x936eff6e, 0x00070010,
-	0x8b6e6e6e, 0xbfa10003,
-	0xbe804e7d, 0x816ec16e,
-	0xbfa0fffb, 0x807d817d,
-	0xbf08907d, 0xbfa1ffeb,
-	0xf4601bbb, 0xf800003c,
-	0xbfc70000, 0xbf0d806e,
-	0xbfa1000d, 0xbf0d9a7f,
-	0xbfa10002, 0xbf068180,
-	0xbe804fc4, 0xbf94fffc,
-	0xbfa10007, 0x936eff6e,
+	0x80788478, 0x9372ff6e,
+	0x00030018, 0x84728272,
+	0xbf08727d, 0xbfa20011,
+	0x937eff6e, 0x00070004,
+	0x847e907e, 0x8c7d7e7d,
+	0xbe80517d, 0x917dff7d,
+	0x007f0000, 0x936eff6e,
 	0x00070010, 0x8b6e6e6e,
-	0xbfa10003, 0xbe804ec3,
+	0xbfa10003, 0xbe804e7d,
 	0x816ec16e, 0xbfa0fffb,
-	0xf4601bbb, 0xf8000040,
-	0xbfc70000, 0xb96ef81a,
-	0xbefd006f, 0xbefe0070,
-	0xbeff0071, 0xb979f822,
-	0xb97b2011, 0x857b867b,
-	0xb97b0191, 0x857b827b,
-	0xb97bba11, 0xb973f801,
-	0xb8ee3b05, 0x806e816e,
-	0xbf0d9972, 0xbfa20002,
-	0x846e896e, 0xbfa00001,
-	0x846e8a6e, 0x806eff6e,
-	0x000001c0, 0x806e746e,
-	0x826f8075, 0xf4605c37,
-	0xf8000010, 0xf4605d37,
-	0xf8000020, 0xf4601e77,
-	0xf8000034, 0xbf8a0000,
-	0x856e9677, 0xb96e04a1,
-	0x856e9577, 0xb96e0421,
-	0x856e8e77, 0xb96e3021,
-	0x8b6dff6d, 0x01ffffff,
-	0x8bfe7e7e, 0x8bea6a6a,
-	0xb97af804, 0xb8eef802,
-	0xbf0c8b6e, 0xbfa20003,
-	0xbe804fc2, 0xbf94fffe,
-	0xbfa10001, 0xbe804ec4,
-	0xbf94fffc, 0x857a897a,
-	0xb97a0244, 0xbe804a6c,
+	0x807d817d, 0xbf08907d,
+	0xbfa1ffe6, 0xf4601bbb,
+	0xf800003c, 0xbfc70000,
+	0xbf0d806e, 0xbfa1000d,
+	0xbf0d9a7f, 0xbfa10002,
+	0xbf068180, 0xbe804fc4,
+	0xbf94fffc, 0xbfa10007,
+	0x936eff6e, 0x00070010,
+	0x8b6e6e6e, 0xbfa10003,
+	0xbe804ec3, 0x816ec16e,
+	0xbfa0fffb, 0xf4601bbb,
+	0xf8000040, 0xbfc70000,
+	0xb96ef81a, 0xbefd006f,
+	0xbefe0070, 0xbeff0071,
+	0xb979f822, 0xb97b2011,
+	0x857b867b, 0xb97b0191,
+	0x857b827b, 0xb97bba11,
+	0xb973f801, 0xb8f20742,
+	0x84729972, 0xb8ee3b05,
+	0x806e816e, 0xbf0d9972,
+	0xbfa20002, 0x846e896e,
+	0xbfa00001, 0x846e8a6e,
+	0x806eff6e, 0x000001c0,
+	0x806e746e, 0x826f8075,
+	0xf4605c37, 0xf8000010,
+	0xf4605d37, 0xf8000020,
+	0xf4601e77, 0xf8000034,
+	0xbf8a0000, 0x856e9677,
+	0xb96e04a1, 0x856e9577,
+	0xb96e0421, 0x856e8e77,
+	0xb96e3021, 0x8b6dff6d,
+	0x01ffffff, 0x8bfe7e7e,
+	0x8bea6a6a, 0xb97af804,
 	0xb8eef802, 0xbf0c8b6e,
 	0xbfa20003, 0xbe804fc2,
 	0xbf94fffe, 0xbfa10001,
 	0xbe804ec4, 0xbf94fffc,
-	0xbfb10000, 0xbf9f0000,
+	0x857a897a, 0xb97a0244,
+	0xbe804a6c, 0xb8eef802,
+	0xbf0c8b6e, 0xbfa20003,
+	0xbe804fc2, 0xbf94fffe,
+	0xbfa10001, 0xbe804ec4,
+	0xbf94fffc, 0xbfb10000,
 	0xbf9f0000, 0xbf9f0000,
 	0xbf9f0000, 0xbf9f0000,
+	0xbf9f0000, 0x00000000,
 };
 
 static const uint32_t cwsr_trap_gfx13_hex[] = {
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
index 132e1a3e31633..f1c720a9e1293 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
@@ -124,6 +124,9 @@ var BARRIER_STATE_SIGNAL_SIZE			= 7
 var BARRIER_STATE_MEMBER_OFFSET			= 4
 var BARRIER_STATE_MEMBER_SIZE			= 7
 var BARRIER_STATE_VALID_OFFSET			= 0
+var BARRIER_STATE_ALLOC_OFFSET			= 24
+var BARRIER_STATE_ALLOC_SIZE			= 3
+var BARRIER_STATE_ALLOC_GRANULARITY		= 2
 
 #if RELAXED_SCHEDULING_IN_TRAP
 var TTMP11_SCHED_MODE_SHIFT			= 26
@@ -1253,6 +1256,12 @@ L_RESTORE_NAMED_BARRIER_LOOP:
 	s_wait_kmcnt	0
 	s_add_u32	s_restore_mem_offset, s_restore_mem_offset, 0x4
 
+	// Check if the current barrier is part of the allocated burriers
+	s_bfe_u32	ttmp6, s_restore_tmp, (BARRIER_STATE_ALLOC_OFFSET | (BARRIER_STATE_ALLOC_SIZE << 0x10))
+	s_lshl_b32	ttmp6, ttmp6, BARRIER_STATE_ALLOC_GRANULARITY
+	s_cmp_gt_u32	m0, ttmp6
+	s_cbranch_scc1	L_SKIP_GROUP_BARRIER_RESTORE
+
 	// Restore named barrier member count.
 	s_bfe_u32	exec_lo, s_restore_tmp, (BARRIER_STATE_MEMBER_OFFSET | (BARRIER_STATE_MEMBER_SIZE << 16))
 	s_lshl_b32	exec_lo, exec_lo, S_BARRIER_INIT_MEMBERCNT_SHIFT
@@ -1323,6 +1332,10 @@ L_SKIP_CLUSTER_BARRIER_RESTORE:
 	// ttmp SR memory offset :
 	// - gfx12:   size(VGPR)+size(SGPR)+0x40
 	// - gfx12.5: size(VGPR)+size(SGPR)-0x40
+#if NUM_NAMED_BARRIERS
+	// ttmp6 (s_restore_size) is clobbered when restoring named barriers.
+	get_wave_size2(s_restore_size)
+#endif
 	get_vgpr_size_bytes(s_restore_ttmps_lo, s_restore_size)
 	s_add_u32	s_restore_ttmps_lo, s_restore_ttmps_lo, (get_sgpr_size_bytes() + TTMP_SR_OFFSET_FROM_HWREG)
 	s_add_u32	s_restore_ttmps_lo, s_restore_ttmps_lo, s_restore_base_addr_lo
-- 
2.53.0

