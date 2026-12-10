Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BC9606A6A5
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VqGQHUdn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E3FD10EDA3;
	Thu, 10 Dec 2026 20:03:19 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012053.outbound.protection.outlook.com [52.101.48.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E1D2112E31
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:03:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cv55jOQQjiBodz2dfP2sAxnmIwRgXD5BefEWdXSkSFet+fmXZekWp5i0sXy/8lPyUTALmv9L2RNQKgsuPlw7Umqkif2/oEDdPiwmanYjt6R3y0MO9V63l8d6BI6v2ur/PmhHRGIWuDdV54l8LcYmkJBRCym4hLlzKhPE66TAhy89eZL67TcjcRWytARL3sXxqQiYxK2oGavWTl9ksGf8zKRMl8AEhxwowaTByzPrZqTabUzAbmT9B9twXYWJoDoTw99Z1RhUPYvDs9FQk4W1zyb/j7srWzZv4MfB2rYHkK7ophXJj74MhVN+BK7h8t3GQkbhwaKJzERH2mQtfyFABg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h5ELmMXaAU5g4HclIVdCpBqMqBvZekKqDfkPdM/xZ3U=;
 b=IDoNgg6aqaQb/jctcVy1muUJq/UScqc5QrdmInIUpoFOqThWV48gPDd7P1pYSAc70WWMp/gd1NOHo9Cp81QjKcrmXggdIcF6Refpa/XXEcpIc7QlsEqW+i2QdpQ9AY50oabckrnKLXdw+PkCTUDMYNq3vXv1mHVKt1vQCpWDgIcg/lIPVxw9aXytvHYtaYghkDM/u0MeVRwV0PahWlkPuAGmT7+MiYF1GJnEGglRQk/D0ifYDNGrtVFGTC5V9UNfPt8oU9NJ0c0NeLYRBeqGbkch98l8nqFwqBhF835gtTo/LTsTwZvNWNH03YeF+BurDhVC7i/1uoOxg+bmP2odOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h5ELmMXaAU5g4HclIVdCpBqMqBvZekKqDfkPdM/xZ3U=;
 b=VqGQHUdnxaONm1lxb5MLb+vu8CMflQe3Y3tltAQYuBTNdqVHNlLGoIP6oD4XbpmLaU4jHZBZnVWTeyVqLyIpMEuKfm7Oy15WgGmh5uzq6qQY6Z54gIx2QbpxVBhtyK3XSmy0DJV1bVUw6e7WBzeSJolQz0aFcEKUQ8adbrplFi0=
Received: from CH0PR04CA0099.namprd04.prod.outlook.com (2603:10b6:610:75::14)
 by CH3PR12MB8404.namprd12.prod.outlook.com (2603:10b6:610:12d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:02:55 +0000
Received: from CH3PEPF0002457E.namprd04.prod.outlook.com
 (2603:10b6:610:75:cafe::73) by CH0PR04CA0099.outlook.office365.com
 (2603:10b6:610:75::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 20:02:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF0002457E.mail.protection.outlook.com (10.167.252.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 20:02:55 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:02:53 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <siwei.he@amd.com>, <Lancelot.Six@amd.com>, <Yaoming.Mu@amd.com>,
 <Adil.Lashab@amd.com>, <Jay.Cornwall@amd.com>, Adil Lashab <adlashab@amd.com>
Subject: [PATCH] drm/amdkfd: gfx12.1 trap handler tensor op save PC workaround
Date: Thu, 10 Dec 2026 15:02:36 -0500
Message-ID: <20261210200236.1149105-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457E:EE_|CH3PR12MB8404:EE_
X-MS-Office365-Filtering-Correlation-Id: bd348027-c964-49d5-15c6-08df56f89469
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|3023799007|18002099003|10067099003|261021121427099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261022115727099003|261009223027099003|261022075727099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: ysXTOhh6Brwny7MQc2aj5Iy87YybR2CTwdkfYrPBURxW7k64KqAqNVZIs/45OBWXTOyC0ZLW/KORygLihJO0fDKey3uhmZn9l27lfHbJ9Qa/kdMqdZaSgrej8HkR17X/ZOgUaF5R4CD18OlWBrXGeZE7plv7qp2uuARY+FZBNZbf4LbR9eRLYS3mAqTql140IQLbXtW+qPUvIKooaTYjm/eaDNqajygwBm6j7PFKNlTlKhY2bT7qbIfog7oINPcAAxZ4HdQLKlaQjVyYn3xpspy+BuGJzmwOx8TSP/Wl+phJoJ8JeaI8zQQq/V4hl20DpQOF3uegIcxRJZ9w1MSUAUqxIxPDc9PZzC+ZoPx4n+D+i5CYxHinNCRjnxhUPman9Nu+3gMRn79WlQHRKd47+dk1qv0J7ugFwiQrkDIOYuQvOWed0UP17KpOm1tQWTjsgri2+xTalAS8KdA0fukl3TIV9KHQVHWBOiQ69UoQlQKSBOO6DJ1436CeNlfPYjok+HzwNMdgTkfJXhFPIoLh7m4ET7UHYNrb9EDnLN4C7yp6PsLUxuTVmeCr1qtEbejqTnI4FPSKT3E+NkzyKmDQiYARf/Sz+o/x7rAnifkbgO2jeZb5J/6loSiaKIIz5/2aBqo1aLmJiCxJzIhJj1AwCrx4OMbXm+oFxJ1/sxk2nJKRPHoMFQc1ZA2CYwTwoP/bDSj12w4OwtiR5wSRBBlABA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(3023799007)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022115727099003)(261009223027099003)(261022075727099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sjkWgKDV1CD6DUmj1GJCCYjgh+zTBuAuFbWajRUYCiefV+nlBxh0yhGeC2StPKTtobAyC683OwhBO0KJb7QIeaL4hs84zjKLxeMwf58nitG1uk2OSuVW9RT/aHzlHAcHQDe4YSWTbeSMJMTg7+66ij7KIFABOK+WC8YxGdXvBLo1zpaGM2i+h4Avs/fNycWrrg17Uvx7P0FnUSwxQCsPSwV7s8Q10304q+9fIdmR8wSbmCiYOkxN83QHsvbbxLvnv1lcoF6SZP6yIwhkPaAIMLeKNY6dzNj8LfZ96vRZVcVHmIUTT586zLHOJ1BWvcYFao9VHmXIaAtqCBu2JllHknG0Dwr2xYdjOrf3wFI1CfO0Bu/eOwZS4XhNdh7Q2IafuP702tVF164Fyea4n7eRQdK29Lq9/jjRMEqS0rmz1y9JBYoZFJKz/lRckVd7rg1T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:02:55.1114 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd348027-c964-49d5-15c6-08df56f89469
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8404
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On gfx12.1 a context save can drop a tensor_load_to_lds or
tensor_store_from_lds that the wave already issued and still save a PC
inside the op. After restore the op never runs and the wave goes on
from one of its later dwords, so the kernel works on stale LDS data or
never writes its tile out.

The handler can't see this case by itself. The workaround puts a v_nop
right after every tensor op in the kernel. The saved PC is then 4 bytes
into the op, or 8 bytes when the v_nop co-issues with the instruction
after it (s_set_vgpr_msb, s_delay_alu, s_wait_alu). The save path
checks for both:

- 4 bytes in: PC-4 is a tensor load or store (encoding and opcode only,
  dim, dmask and the other fields are ignored, so the LLVM and the sp3
  encodings both match), PC looks like the second dword of a tensor op
  (vaddr4 NULL, no tfe, rsrc or vdata) and PC+8 is a v_nop.
- 8 bytes in: PC-8 is a tensor load or store, PC-4 looks like the
  second dword, PC looks like the third one (the D# group registers,
  every byte below 0x80) and PC+4 is a v_nop.

If one of them holds, the save path moves the PC back onto the op so
restore issues it again. Running the co-issued instruction a second
time is fine for those three, s_set_vgpr_msb sets the MSBs outright and
the other two only wait. The cache policy bits are not checked, thats
on purpose: a version that checked them missed every system scope
tensor store.

A literal that looks like a tensor op, followed by dwords that fit the
other checks and a v_nop, still matches. The dword checks make that a
lot less likely, they can't rule it out.

Tested on a gfx12.1 B0 board, queue evicted once in every launch, 40
launches per run, with the opcode match of this patch built into the
driver. A hand written kernel from the bug report with the v_nop after
every tensor op had 0 wrong work-groups, 716 and 652 on the stock save
path in two runs. A second one with two tensor stores per step was
clean with the change and wrong on stock. Compiled kernels with the
v_nop were clean on both drivers. The kfdtest save / restore tests
passed 25 of 25 on both. Not tested on A0.

Signed-off-by: Adil Lashab <adlashab@amd.com>
Signed-off-by: Siwei He <siwei.he@amd.com>
---
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 60 ++++++++++++++++++-
 .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    | 59 ++++++++++++++++++
 2 files changed, 117 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
index 354eb20d9cbc..e46123247f84 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
@@ -4601,7 +4601,7 @@ static const uint32_t cwsr_trap_gfx9_5_0_hex[] = {
 };
 
 static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
-	0xbfa00001, 0xbfa003e2,
+	0xbfa00001, 0xbfa0041a,
 	0xb0804009, 0xb8f8f804,
 	0xbefa007e, 0xbefe0081,
 	0xbeee0080, 0xbeef00c1,
@@ -4812,6 +4812,34 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 	0xbefb006f, 0xbfa0ffa4,
 	0x80ec886c, 0x82ed806d,
 	0xbfa0fff7, 0xbfc70000,
+	0xb8fbf811, 0xbf0d847b,
+	0xbfa20035, 0x8b79ff6c,
+	0x00000fff, 0xbfa10032,
+	0xf4001eb6, 0xf8fffffc,
+	0xf4001ef6, 0xf8000000,
+	0xbfc70000, 0x8b79ff7a,
+	0xfc3f8000, 0xbf06ff79,
+	0xd0310000, 0xbfa1000e,
+	0x8b7bff7b, 0xff83feff,
+	0xbf06ff7b, 0x7c000000,
+	0xbfa10023, 0xf4001e76,
+	0xf8000008, 0xbfc70000,
+	0xbf06ff79, 0x7e000000,
+	0xbfa1001d, 0x80ec846c,
+	0x82ed806d, 0xbfa0001a,
+	0x8b7aff7a, 0xff83feff,
+	0xbf06ff7a, 0x7c000000,
+	0xbfa10015, 0x8b7bff7b,
+	0x80808080, 0xbfa20012,
+	0x8b79ff6c, 0x00000ff8,
+	0xbfa1000f, 0xf4001eb6,
+	0xf8fffff8, 0xf4001e76,
+	0xf8000004, 0xbfc70000,
+	0x8b7aff7a, 0xfc3f8000,
+	0xbf06ff7a, 0xd0310000,
+	0xbfa10005, 0xbf06ff79,
+	0x7e000000, 0xbfa10002,
+	0x80ec886c, 0x82ed806d,
 	0xbeee007e, 0xbeef007f,
 	0xbefe0180, 0xbefe4d84,
 	0xbf8a0000, 0x8b7aff7f,
@@ -5307,7 +5335,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[] = {
 };
 
 static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
-	0xbfa00001, 0xbfa003d0,
+	0xbfa00001, 0xbfa00408,
 	0xb0804009, 0xb8f8f804,
 	0xbefa007e, 0xbefe0081,
 	0xbeee0080, 0xbeef00c1,
@@ -5509,6 +5537,34 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] = {
 	0xbefb006e, 0xbfa0ffad,
 	0xbfc70000, 0xbefb006f,
 	0xbfa0ffaa, 0xbfc70000,
+	0xb8fbf811, 0xbf0d847b,
+	0xbfa20035, 0x8b79ff6c,
+	0x00000fff, 0xbfa10032,
+	0xf4001eb6, 0xf8fffffc,
+	0xf4001ef6, 0xf8000000,
+	0xbfc70000, 0x8b79ff7a,
+	0xfc3f8000, 0xbf06ff79,
+	0xd0310000, 0xbfa1000e,
+	0x8b7bff7b, 0xff83feff,
+	0xbf06ff7b, 0x7c000000,
+	0xbfa10023, 0xf4001e76,
+	0xf8000008, 0xbfc70000,
+	0xbf06ff79, 0x7e000000,
+	0xbfa1001d, 0x80ec846c,
+	0x82ed806d, 0xbfa0001a,
+	0x8b7aff7a, 0xff83feff,
+	0xbf06ff7a, 0x7c000000,
+	0xbfa10015, 0x8b7bff7b,
+	0x80808080, 0xbfa20012,
+	0x8b79ff6c, 0x00000ff8,
+	0xbfa1000f, 0xf4001eb6,
+	0xf8fffff8, 0xf4001e76,
+	0xf8000004, 0xbfc70000,
+	0x8b7aff7a, 0xfc3f8000,
+	0xbf06ff7a, 0xd0310000,
+	0xbfa10005, 0xbf06ff79,
+	0x7e000000, 0xbfa10002,
+	0x80ec886c, 0x82ed806d,
 	0xbeee007e, 0xbeef007f,
 	0xbefe0180, 0xbefe4d84,
 	0xbf8a0000, 0x8b7aff7f,
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
index 89844d08f3ce..1789deda46f9 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
@@ -41,6 +41,7 @@
 #define HAVE_VOP3PX_FIXUP (ASIC_FAMILY == CHIP_GC_12_0_3_REV_0)
 #define HAVE_VGPR_MSB_FIXUP (ASIC_FAMILY >= CHIP_GC_12_0_3_REV_0)
 #define HAVE_INSTRUCTION_FIXUP (HAVE_VOP3PX_FIXUP || HAVE_VGPR_MSB_FIXUP)
+#define HAVE_TDM_SAVE_PC_FIXUP (ASIC_FAMILY >= CHIP_GC_12_0_3_REV_0)
 
 #define SINGLE_STEP_MISSED_WORKAROUND 1	//workaround for lost TRAP_AFTER_INST exception when SAVECTX raised
 #define HAVE_VALU_SGPR_HAZARD (ASIC_FAMILY == CHIP_GFX12)
@@ -530,6 +531,10 @@ L_HAVE_VGPRS:
 	fixup_instruction()
 #endif
 
+#if HAVE_TDM_SAVE_PC_FIXUP
+	fixup_tdm_save_pc()
+#endif
+
 	/* inform SPI the readiness and wait for SPI's go signal */
 	s_mov_b32	s_save_exec_lo, exec_lo					//save EXEC and use EXEC for the go signal from SPI
 	s_mov_b32	s_save_exec_hi, exec_hi
@@ -1518,6 +1523,60 @@ L_BARRIER_RESTORE_LOOP:
 L_BARRIER_RESTORE_DONE:
 end
 
+#if HAVE_TDM_SAVE_PC_FIXUP
+function fixup_tdm_save_pc
+	// A save can drop a TENSOR_LOAD_TO_LDS / TENSOR_STORE_FROM_LDS the wave already issued and leave
+	// the PC 4 bytes into it, so restore would never run the op. The workaround puts a V_NOP right
+	// after every tensor op in the kernel, so a tensor op at PC-4 and a V_NOP at PC+8 means this
+	// case. Move the PC back onto the op.
+	// The dword at PC has to look like the op's second dword too, so most literals that happen to
+	// look like a tensor op dont move the PC.
+	// When the V_NOP co-issues with the instruction after it (S_SET_VGPR_MSB, S_DELAY_ALU,
+	// S_WAIT_ALU) the PC is left 8 bytes into the op instead, see L_TDM_SAVE_PC_8.
+	s_getreg_b32	ttmp15, hwreg(HW_REG_WAVE_EXCP_FLAG_PRIV)
+	s_bitcmp1_b32	ttmp15, SQ_WAVE_EXCP_FLAG_PRIV_MEM_VIOL_SHIFT		// PC read may fault, as in fixup_instruction
+	s_cbranch_scc1	L_TDM_SAVE_PC_DONE
+	s_and_b32	ttmp13, ttmp0, 0xfff					// PC-4 may be on an unmapped page
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_load_b32	ttmp14, [ttmp0, ttmp1], -4 scope:SCOPE_CU
+	s_load_b32	ttmp15, [ttmp0, ttmp1], 0 scope:SCOPE_CU
+	s_wait_kmcnt	0
+	s_and_b32	ttmp13, ttmp14, 0xfc3f8000				// ENC_VIMAGE 31:26 and opcode 196 / 197 at 21:14
+	s_cmp_eq_u32	ttmp13, 0xd0310000
+	s_cbranch_scc0	L_TDM_SAVE_PC_8
+	s_and_b32	ttmp15, ttmp15, 0xff83feff				// DW1: vaddr4 NULL, no tfe / rsrc / vdata
+	s_cmp_eq_u32	ttmp15, 0x7c000000
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_load_b32	ttmp13, [ttmp0, ttmp1], 8 scope:SCOPE_CU
+	s_wait_kmcnt	0
+	s_cmp_eq_u32	ttmp13, 0x7e000000					// V_NOP
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_sub_co_u32	ttmp0, ttmp0, 4
+	s_sub_co_ci_u32	ttmp1, ttmp1, 0
+	s_branch	L_TDM_SAVE_PC_DONE
+L_TDM_SAVE_PC_8:
+	// DW1 at PC-4, DW2 at PC, V_NOP at PC+4 and the op itself at PC-8.
+	s_and_b32	ttmp14, ttmp14, 0xff83feff
+	s_cmp_eq_u32	ttmp14, 0x7c000000
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_and_b32	ttmp15, ttmp15, 0x80808080				// DW2: D# groups 0-3, SGPRs or NULL
+	s_cbranch_scc1	L_TDM_SAVE_PC_DONE
+	s_and_b32	ttmp13, ttmp0, 0xff8					// PC-8 may be on an unmapped page
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_load_b32	ttmp14, [ttmp0, ttmp1], -8 scope:SCOPE_CU
+	s_load_b32	ttmp13, [ttmp0, ttmp1], 4 scope:SCOPE_CU
+	s_wait_kmcnt	0
+	s_and_b32	ttmp14, ttmp14, 0xfc3f8000
+	s_cmp_eq_u32	ttmp14, 0xd0310000
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_cmp_eq_u32	ttmp13, 0x7e000000					// V_NOP
+	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
+	s_sub_co_u32	ttmp0, ttmp0, 8
+	s_sub_co_ci_u32	ttmp1, ttmp1, 0
+L_TDM_SAVE_PC_DONE:
+end
+#endif
+
 #if HAVE_INSTRUCTION_FIXUP
 function fixup_instruction
 	// PC read may fault if memory violation has been asserted.
-- 
2.43.0

