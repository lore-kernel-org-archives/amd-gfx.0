Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4E6606A682
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Vr7S9uf0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDC9D11387C;
	Fri, 18 Dec 2026 16:28:33 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 087AC10F229
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 16:28:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yxmiBOXtBEPwXG0EiKTT8dtT8N80+p1CRChGQZ8Ie9+YY2ngUJ1HeoY//wTdNYW8CGzdS3eE44KGUniuAovIjynphdB2qy4Q+C1bpQP1v87d54DfMSF3p71qsDCUtlDtW1tODGnwOdEStVnbrHgHQHy3E0QRQThsPf2Dz591vIr108sy1JpZNs9P9Lgv2o1dzq5cin/t8caFNVC2p5rfEv5ptXVOF8K4wARtMAqJ5vmVzt65gNvWDyGVsFc8I/TVur6eoVgz0QXMcQs9Z5agCFCUK0+iu8i+0LN67XQy0UnHJnu2dPFRt7K0PVeXD9tup4pK9jp2zxaqNQYaFPqnbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NUIcUoLRLJSmkwaouG3I/u2B43sCWYrEPQaf5H4pRKc=;
 b=yKwpwe+qzJfg3x0ZaVIAEy09EKLsYIaJDgupogh8ko72IQNA0JoOBDbnVStbGxmP5jHe5ECQt1nzlzsKbKUN+8lfLI7bMV6goJEDljAWCS+vy5Qrvc/u3cUw3XHx9kkIylnPe9i1T4Wip00iKvtOnsH4j1SUZp7c3n7wAnCvy12SYCTLfe4oNwW+43884BZ0IoFgjBS33GFYE/6S9jujPrVaRc6OiKl3lkeApP6iUNaaiI/QFZZVgsbo1YlbuUjOEtSEFIbkwyoztqwdZrNTcE0KDyMkPVi8VKbw2634JjcyHyQ0s9SfAlWs30OnZojrmldrHf50aavt58/YBwU4rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NUIcUoLRLJSmkwaouG3I/u2B43sCWYrEPQaf5H4pRKc=;
 b=Vr7S9uf0RfKyxnphxduAp3YKIF5ds0oNbY/0IsfsQonNoQn0bEbcemgOhNAkorNRwDk2i2A+jdvOBmVSCo/e3cW5lGqiUW3cjHDXoKUqjHWWF/szv0Em79kzdoiyPfOambKsPbepXSS0xm8L/4lEGWWXAsQT6uJD0xDQ0hekrf8=
Received: from CH0PR03CA0308.namprd03.prod.outlook.com (2603:10b6:610:118::10)
 by IA1PR12MB6355.namprd12.prod.outlook.com (2603:10b6:208:3e1::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 16:28:21 +0000
Received: from CH2PEPF000166BC.namprd04.prod.outlook.com
 (2603:10b6:610:118:cafe::a7) by CH0PR03CA0308.outlook.office365.com
 (2603:10b6:610:118::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 16:28:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166BC.mail.protection.outlook.com (10.167.252.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 16:28:21 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 10:28:20 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 08:28:20 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 10:28:19 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, <asmslayer@proton.me>,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, Michael Chen
 <michael.chen@amd.com>
Subject: [PATCH] drm/amdgpu/mes12: send MES limit_single_process change on the
 scheduler pipe
Date: Fri, 18 Dec 2026 11:28:08 -0500
Message-ID: <20261218162808.817335-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BC:EE_|IA1PR12MB6355:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b220751-b0dc-40d5-7b10-08df5d23ee3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|18002099003|10067099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: mvQ7uVIGp2z39y1znimGHGeKtDJpM5IAWW+D6O8rf+t87IujGbosuJMHNLWqIYMxwB67PPkIVJCm/lgRnf/xupL2Ro8Ew1vPDtHtjlzjOAd52H0cAD+iBK0oP8Ktn5ku729SISi8esrKQPfpOk3f8nlnXeXWqFI8V0pRjG38P3sJHi4N6Ztdqh/qn66fztukJHhBfrKTN83thFmg1iVyCV7nqVdnkEpJ8dlrfv7Ls5PJ641FYnUmE7Pv1nCZgbrCT0N+JTxUHYjBbPKI3mNS8VqDalwOiSdaWbO53bZqAoWmrhMfWkEe789pBMAJzl6evDb2+7TV1OgKpPc30rSQ7blBGwgSjsC0ZH7IS8+ilhc0Gss4xHqETw6ospCn2aN+cDtede64kjSun6N42VRamT5Qx3xQ2qLw/mn0/KQ7rFHJMvxsz/JIFeNj4P1Dp9HbOVParzE+i5XiWiQY5g+3Zf4V4En0rTPZos+rEonUjFJChGY+YDaqvz36UEhBJ95kJdf2Om5B3083rltXv9a0vyJbGGrKnsw7quxLbNLyb0FJuT9+o25D1OMjRDy3hvV6h9vpSFaH+d/HKq0pIfXZ7VgaWPRWlhmVNwyUjz/zzXurtwDdcsvwyXJAyuYW92/k5TdBxqWg6eqBiPbuUwjWPRLnEoStvaBlU2iI+0nAzCyfLHoCzNSrOfCE5SSGEn7RVTNCbzYKAbmyJzeZbi3gWA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wafqCirXgqHZtbqK7IFhgX9HHVHCbt/dXkvn0dQDACzPytjxPN5aNVcwCIWP0vvnNTCa/BjURvqBH5+ktmFKmFp/pPysDloHiYbTfg25QUS/7nPeeGdf5f9oqaj/oK7WBkymeIdyZkgy9PIHWdmTythokrm60eABt8zxJxzIRHB2F5tCIXHLQs575zykRVHjGlQzsbyEO3JV3/kxSH6/IXme18yoM3RX3D3HzCm8T2iM0mzNERUMuh7vquNCL53AVSww10V93nF8Zn6E3ugdc0fFD9blsXULEObA25XkWpiAEYNoRPxXKlzehoQ9+oTmaQhiV+tyhMuzJoGQuY4oGTrKpp/xKeIpnHTkb1utdP8ETZ1IRoRcx1j3ctsdiKQdp7X61CFoIfFXzBwx+RPCKEw4T0oWcVMVpA9KPL2lmtGK6vvnf3y85eePt4Xphjth
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:28:21.1450 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b220751-b0dc-40d5-7b10-08df5d23ee3b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6355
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

MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
limit_single_process.

Cc: <asmslayer@proton.me>
Cc: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Cc: Michael Chen <michael.chen@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 311c4e3cf9825..5803b9b782709 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -999,6 +999,8 @@ static int mes_v12_0_misc_op(struct amdgpu_mes *mes,
 				MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
 		misc_pkt.change_config.option.bits.limit_single_process =
 				input->change_config.option.limit_single_process;
+		/* The scheduler pipe is the one that enforces this. */
+		pipe = AMDGPU_MES_SCHED_PIPE;
 		break;
 	case MES_MISC_OP_SETUP_MES_DBGEXT:
 		/* The log buffer attaches to the pipe that receives this packet. */
-- 
2.56.1

