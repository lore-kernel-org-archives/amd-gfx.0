Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5098D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 11:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KiDZ5I+g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFACB10F26A;
	Mon,  7 Dec 2026 11:41:40 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012027.outbound.protection.outlook.com
 [40.93.195.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9182C10F269
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 11:41:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kxzu8Almlr4tO30q16DiqCSLbOD36UuqdjTsaFdAEtbytWxcvWts8d9q9imq+D84dNUBdRAbQXcHgavblQLqNK0JR4iSP3rtYnWGmrk70yVNSogwT7AKFztnuW3OzUvTioT6cR/FmeB06EpsNN+G2ffKylPKMOtXW2OWb8WV9Ae4lb6kNOyhWqKNtXk2OlZhQ9L5u1hL7ZWt5WOBVpf3kbLZ6KNArAhbDHWCub5lCS8uc9xyn/NCNdp6y739S3JoJZbK9BMpQNumd+X4pJioDimjKsGtm062b7D3r4hyVLpQgsFMhdoTQ63rwsNDTjof6uXdvPENG//+i0IfPUyLPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=16W+UW46oDpz3KAyIUoeKcSjjQx73Z+CTgQb7yneQmY=;
 b=QYKVr2rD7LbXNPj+Zc1WFt+m+voO/yljEuKegvqSysRBjCM2n7v9KLhPMk8WVOCaLBqiUej1VdQCFESCCZ0MbcKeiPr4uJ0icUuySRQGESHf33fEgvE3GJ8ZtL4R7MvUpejxjkP0UQUtH0KcXdKpwLPiXFgDl1wAV+ctE8zCcQjMO/LMKaEeWLXvrzimR1IIWyyWiQMFZWXLD+zYSHpWARxuOscVSj97dRzsQszJp4qzAr+HcJzuolq+BVb/8jZ9SjAVPT4G7LqUPTUfBn2izuluRzQxULDgd0DmwUoWVC9ezRMQb2ZgjASKRHF2opNDcuKBcvzPGz6dEK/RZX95yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=16W+UW46oDpz3KAyIUoeKcSjjQx73Z+CTgQb7yneQmY=;
 b=KiDZ5I+gHDLtSgI1bqDfPa+k7OUTG9tj8PmAj1kHC6B6bjGFsO1shvDb3gcsfKV6GtlJFxT5p9KpjwRorfIaYlBJo/U51F4jkZ8lqVzUrUjSjjuI0NGNN/EobWnKG2wxtyyM9ABsBaKMDO4SetUYuFb4O4F9mgxWIMZCXVdzUEQ=
Received: from BN9PR03CA0563.namprd03.prod.outlook.com (2603:10b6:408:138::28)
 by IA1PR12MB8221.namprd12.prod.outlook.com (2603:10b6:208:3f0::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:41:28 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:408:138:cafe::43) by BN9PR03CA0563.outlook.office365.com
 (2603:10b6:408:138::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 11:41:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 11:41:27 +0000
Received: from khazad-dum.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 05:41:26 -0600
From: Lancelot SIX <lancelot.six@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Jay.Cornwall@amd.com>, <vladimir.indic@amd.com>, Lancelot SIX
 <lancelot.six@amd.com>, Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: gfx12.1 trap handler skip unallocated named
 barriers
Date: Mon, 7 Dec 2026 11:41:01 +0000
Message-ID: <20261207114101.35961-2-lancelot.six@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207114101.35961-1-lancelot.six@amd.com>
References: <20261207114101.35961-1-lancelot.six@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|IA1PR12MB8221:EE_
X-MS-Office365-Filtering-Correlation-Id: 036ccdb4-c830-49c9-fef7-08df545707c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 83Mrj0TE7nERyK5sYtSHR3wyzFBOZNm/FiZXmFeiUZM3xtmLrMpUTdy0rXw51hfzkRX2wzHRSMV+1ACG0c175jpGJVFIIWnN0QGTJVHvn2Sk1Waola8oAHSOpwx5QV+H73REKCeuC1tQ2P3B5BSMZ8TV2xbzlyr7xaHt/c47NbRsYcZa/vzn9qdKyeGiw1wSwNhP1BwmC+g/0gQzNfoMFDxuSTBDD/eKaHGDixxCg173QFxIAIEOpWrq7nJzzZhzkO3RVnpxS5rUEpC3eDGRTY50pQFWZx9qn1iO7/MLH2asZ0oD7CIVYh5FfTcBnMxImnAROXaMCkZw/WgGPP6coyURmhmm8EcblntlRdO3z5FADLYdUFmFMRk80WnNjIoDCGGAQb9f1juvnaof0Ni6SVIuQwDsE1z+YoL+oBP3YOyjr88lowAkAl0/UeZZ9i9YD6h/KSxHNxwlNNEY0AVDgimFJyQtkiMdGWYKswkbQbZRdtYNuvqVd1oBUQ6zRMFpzrPEJ2mZ5ej+N0j8qn7sqOL0jb5zZgEc9VKkUud5Cayey9Iu2CPwiwuCsqZzVPTMJ8DQ61raIixZxma6gGNBrqqxIPbM3q/qub2KFGNTJgM64qJnFPRPrsK3K1vawlg30vss4kkUVwrEj3Dh9cIXTWQOUb+1XnFptblP3Fp1AtR2vPfYz6cwgrZDvrEgEg+QCADTUR7FlztlSiwIax250g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: U9yr/P5aRnWwtfsnkHmjLpApPPWjV1IVtssjoWmhGaeMJDgiGAzm8MrEVoBJDa/eN3EifuciO2XZ1qyGhZRn5KFwLDAFgwDSokvHCzS2vXdPo0r+5FaQDOlkLmxmwD84nTQ8994/DACOh+1aABHNeX9f7Fwr3qf05iXzjDZJktxhGTT4EajpvjAQfWDVEN7DEFW+8brc6t7laOXeZZdVya4gToEHmyLOk6irsoF0B0LVoUxyGndScZnAqaW9OjIBDryTeg4giWWB7HXQDm5/vAUJkmR4rb+jRUUj1LbCiSjUM1rRG00lBI9a4DtpvmLpDhnsmvn7A7lKJZpkV3TjpOyRj2px3i24E1s4ke9qprQEERDoQOlk2381Zlhg31n4ak/f/YU+4rhKjjgxTCHMhuyTVWzFryjYOvjeE/Hi+MJA39Iq5FgvHDHACMVG8M7q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:41:27.8771 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 036ccdb4-c830-49c9-fef7-08df545707c5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8221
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Restoring unallocated named barriers is invalid, and has unwanted side
effects.  When saving the named barriers, s_get_barrier_state indicates
the allocated named barrier count in bits 26:24.  Use this information
to be sure to not restore any barrier outside of the allocated range.

Co-authored-by:  Mohina Ahmadi <Mohina.Ahmadi@amd.com>
---
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 201 +++++++++---------
 .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    |  10 +
 2 files changed, 115 insertions(+), 96 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
index 9e4889f4ffbe9..70d2a1b934222 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
@@ -3943,7 +3943,7 @@ static const uint32_t cwsr_trap_gfx12_hex[] = {
 	0x00030000, 0x807d847d,
 	0x8070ff70, 0x00000400,
 	0xbf0a7b7d, 0xbfa2ffe9,
-	0xbfa0014d, 0xbef4007e,
+	0xbfa0014f, 0xbef4007e,
 	0x8b75ff7f, 0x0000ffff,
 	0xbef1007f, 0xb8f20742,
 	0x84729972, 0x8b6eff7f,
@@ -4095,7 +4095,8 @@ static const uint32_t cwsr_trap_gfx12_hex[] = {
 	0xbeff0071, 0xb97b2011,
 	0x857b867b, 0xb97b0191,
 	0x857b827b, 0xb97bba11,
-	0xb973f801, 0xb8ee3b05,
+	0xb973f801, 0xb8f20742,
+	0x84729972, 0xb8ee3b05,
 	0x806e816e, 0xbf0d9972,
 	0xbfa20002, 0x846e896e,
 	0xbfa00001, 0x846e8a6e,
@@ -5098,7 +5099,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 	0x018c0000, 0x00030000,
 	0x807d847d, 0x8070ff70,
 	0x00000400, 0xbf0a7b7d,
-	0xbfa2ffe9, 0xbfa0018e,
+	0xbfa2ffe9, 0xbfa00195,
 	0xbef4007e, 0x8b75ff7f,
 	0x01ffffff, 0xbef1007f,
 	0xb8f20742, 0x84729972,
@@ -5243,68 +5244,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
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
@@ -5796,7 +5801,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
 	0x018c0000, 0x00030000,
 	0x807d847d, 0x8070ff70,
 	0x00000400, 0xbf0a7b7d,
-	0xbfa2ffe9, 0xbfa0018e,
+	0xbfa2ffe9, 0xbfa00195,
 	0xbef4007e, 0x8b75ff7f,
 	0x01ffffff, 0xbef1007f,
 	0xb8f20742, 0x84729972,
@@ -5941,68 +5946,72 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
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
index 132e1a3e31633..6a94b45f8707e 100644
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
@@ -1323,6 +1332,7 @@ L_SKIP_CLUSTER_BARRIER_RESTORE:
 	// ttmp SR memory offset :
 	// - gfx12:   size(VGPR)+size(SGPR)+0x40
 	// - gfx12.5: size(VGPR)+size(SGPR)-0x40
+	get_wave_size2(s_restore_size)
 	get_vgpr_size_bytes(s_restore_ttmps_lo, s_restore_size)
 	s_add_u32	s_restore_ttmps_lo, s_restore_ttmps_lo, (get_sgpr_size_bytes() + TTMP_SR_OFFSET_FROM_HWREG)
 	s_add_u32	s_restore_ttmps_lo, s_restore_ttmps_lo, s_restore_base_addr_lo
-- 
2.53.0

