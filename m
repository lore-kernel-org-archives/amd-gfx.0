Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF84606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SZ34cAIi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6809010ECD3;
	Mon, 28 Dec 2026 02:54:12 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011017.outbound.protection.outlook.com [52.101.52.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6963E10EB1C
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VpbvyGRi3vsL4VAyKWRlC42uEvne3zajJK0iry+FeCdI4a6MdJPpo4HYVwPxnfXxMEWRugBF08GWko6J1NqQm9y8T8iUFZdbeqHbz7YA3AGt5b6YZHnkdKTmqdZB2a9J21hXrc2DuV92UgdAZDS7K5zpYohJ0+GckkWI3tahaTJrrLMs8u7rsP2SGoReA48cw0YokG0xBuknWxioJKh9N9ntPLRzqzE2T31NCmQHh2doyfiSIhklYSmFxqfXe1YR/51rnrsux68D008ne0tPkPTydc+Fp8ONgFb7uxoPyxG94az515Ed6/nC7EsOZxiM7MbU7c4JPlgJ1lpZComctg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9PMsO0zz/k2h2QL/48UxbJ0NmzcfBvmqlcMKOmwebbo=;
 b=gNxDkTlrIL4TL/mLstJqZ48xkXzIE8ArQJNeHRbRu5vNec//DLvIhWhMyrsckYHmi29pBRdb4udFGeWmNsFTmsDVYbPeeOSgoJAZSl54ZoTOjVrJZ9gU2angCBXin3BluDLDvY9dO7s1nlu5AYX18+XCewMR9khhYA1BrRThP3NmouokV22JciJfB9fETKQeDfGEVoCxHR5QsNiTpufvsXs2LVFBh0WHQFc6i3BSKzgAFO8GTAloemjd3lxAs0kUeH7h3l/ZOIGcEDSw5odPDwD+eGCYwrckCQzRvH9nCVvFkRlOnl87N87IG77QXPGoaXCterrOcv1uKMhk5xWyxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9PMsO0zz/k2h2QL/48UxbJ0NmzcfBvmqlcMKOmwebbo=;
 b=SZ34cAIiWRwwohT4oP20ZfbaUYdrc81dwj158zROKc/EdDKv7hBYX3pp+1oeCrbvNOHMDQaXzsyDVf61KuEC47IWr5aE45M11M8g39X+cb/fh78RjLmospL4r14/tPlLwGIXcjayam1KYVC8UIY8qWFfgkptoSbUcEfrupWvAME=
Received: from MW4PR04CA0107.namprd04.prod.outlook.com (2603:10b6:303:83::22)
 by PH5PR12MB596722.namprd12.prod.outlook.com (2603:10b6:510:502::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 02:53:58 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::95) by MW4PR04CA0107.outlook.office365.com
 (2603:10b6:303:83::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:57 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:55 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 18/38] drm/amd/ras: use the AMD CPU CPER revision for BERT
 processor records
Date: Mon, 28 Dec 2026 10:51:16 +0800
Message-ID: <20261228025136.2488454-18-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|PH5PR12MB596722:EE_
X-MS-Office365-Filtering-Correlation-Id: 67b7706b-86c9-4f14-f02a-08df648dd193
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|261223233116899003|82310400026|1800799024|376014|36860700016|56012099006|11063799006|18002099003|22082099003|260925022911599003|260925021311599003|261102123227099003|261009223027099003|261021121427099003|260925021911599003|10067099003;
X-Microsoft-Antispam-Message-Info: L4159eDvnt/B5QUxKj640kpAyBay5FPGy+mYZvYFsULUesPFFjd5e5ci7xZ392vm+rxIFkUwcEDyS7nxzJTPIVArDlnsNtA4Y3aHoA17g56PQUjS7mGx/P3X5u+FJdJnBxbY4Mgv8STfo7qmPleonu6APEzaZG1WvDpm+d0HNX1Bcxsn7qkYC3HoODbw0OL9iR3/sbSeZ+tHYdoQgHiV4cspcx9wEMTU9MNHS4akogR5zh91ob6ipk2eLk82qntWfAhsbT6opGq+7uVpwpei0aDDNviLpQK6o0bZ44lqY/RVZBGS0Fz5ZON+l7q6JqCrn11RoU0x6YZ7L5lfESErN7+QpbbovlOXT9AW3FrNffd7iIOue1PG17HwlEkbIQ4O0/9VLsv2gAy1u5C7uVRMUYaUGu25HaUIoP2j0fCHdsfprv39vzduKTb0jCfCTyr69B+b4lqT5I3gJJebjohaaDU6LaWZu9SFQM/6ZQ6O0bSu6akhtrPX6NiCPdhV9/H9Ac4P1WupXCcyy5CKBqxOF9YrNLHJMjC6cIHnjlAUXGHFBwfLUNLFV4CDbf+jZXnz8yKQyNjxRlC8ZOuOnIVZSQ5sHVAvD1ZRJWBORlo+XNEa/CcBmNfUxtD/9tZVlEepoBck90h/v3sTjKnkFKchp/gI/i0aXLB9m9hLCk3YLMvOVg5sjFnzpVeUdd5aTwv5zAF12SUYDP6c8LDe2GbY4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(261223233116899003)(82310400026)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(261102123227099003)(261009223027099003)(261021121427099003)(260925021911599003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: crdH0Sv2+uPRM/K26gt8Ia+xNwkCWCW4WZrQbP/ZjRKkYOc/JxIOt1EnBAvID1+Qwcp1Wowesbh4EyvAlxTM4zG2ws/f/0ljGJPb9Xe8bW0mTpwo3wzRq5+q37Pd7a4NBSiSr7jCp2OFkAsEe4JO7mjCgtJIw2Lc4dcjYaapZFk3csRlzVYBK7AjBWiQCCqNJCAYpDATnbj6PDyE59PnVV7olvh3LzQA6NxzGsc50b/VTA0sbJYnTTLBduZMNfLdA9CpSM57FwaTQGrO65nPFElU7PrvoCv0G7SYvQnpr6gN8vjSezR06I8DOh6OXjBwp9zN7336fiCQacgAs0inxttiDyJBqDNrZKjXO7cqooPCQKWvNO8Ms2c+GS4TZ8JQ9H3gJX8BPlc4sWJ8Vl5HQOXdjkrHmZuk5Euf/MmkhL3qMCicn9sROsO8KGOh40aF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:57.7814 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67b7706b-86c9-4f14-f02a-08df648dd193
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR12MB596722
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

BERT processor records carry the same layout as runtime CPU records, so
report the same header revision.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_cper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/ras/core/ras_cper.c
index 7d1707a2d8e0..5b1242872152 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -551,6 +551,7 @@ static int cper_generate_boot_processor_records(struct ras_core_context *ras_cor
 
 		fill_section_hdr(ras_core, &record.hdr, BOOT__TYPE, sev,
 				 &batch_logs[i]);
+		record.hdr.revision = CPER_HDR__REV_AMD_CPU;
 		record.hdr.valid_bits.platform_id = dev_info.smbios_uuid_valid;
 		memset(record.hdr.platform_id, 0, sizeof(record.hdr.platform_id));
 		if (dev_info.smbios_uuid_valid)
-- 
2.43.0

