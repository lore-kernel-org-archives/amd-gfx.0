Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F015606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LzFEXGSq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AC0A11266A;
	Wed, 16 Dec 2026 09:40:31 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011042.outbound.protection.outlook.com
 [40.93.194.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7F4B11266A
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:40:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m2zt9FMk9rLTdqtw/FqmC48BudPsIW5daXwHEae9qrDYHs68KRv9B73s5TzVg0qHZtaK85+QrhHPyyqd0j7m61xTZquG6LvFCB3vxcChi2ANcjoVkaAj8qqCBG37ctN3zEsPbNbDe+zqke0Jp/j19WNW0nIptKxFWP5JLN1TvCtK2w0sFp51jdAyUoIQrBNb4mPdhYetn3vNp573SyXOecK3nlcdjhyc+TvjcSzac5oBXRFHzcOF1OvS/0mU+9RaMKQJaU0WxiMklC9YPOVMna4P2t+NaZ4izn7XT/yIApx3t70tB4/cIXVOjSHFiRap9WiBCAEsaPvntN8ZzNbfLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NpT4Sk4adTxeRr/oLFwzZqnMFOoxuDF2GpuM+JHOeLc=;
 b=rX+BvdXa12l+9pwxX6nbO064s2Eke3ut8DDP+PrvjRqaAJJuAHKPxQUjIUOkC4CtocXkug/Z/cQfd70JHlsX/Z8xLYMQTBroFzLm8VSM5OKLGv10lqg3XW33S7jYmA4r6BgAJo3+2/I/HmroS2J+wMQ27iHQmErPg6vcBnaDpopoG/S2QHE9igUAnqRnZNjiwE/r4HhqB+XMkMt4v3l/ku8cKh3Euii41Pt4zgvb0x+6mR/2k7bOAQJf21/qRyvStd//Gfs5ADEKsMfnznOPB0GyuWdmrMpEnRrpeeMqJgP8f/M5QLtzyddPUH7x3tNLMfYY6Bw4hJV49sDh+SlCaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NpT4Sk4adTxeRr/oLFwzZqnMFOoxuDF2GpuM+JHOeLc=;
 b=LzFEXGSquqhbw+JYeIMsT7McigD93gAO7mHXXmiHsOw5+/YR9wAAPPvNRlLDiNcADXYs8wVF35FZ3bsF2brbZFE2negx6bWqImFA3mIyES9GU7suBc6dfZoEidwFKSicG0V6Y0oUSAsORbHKCfJ29/0JR1/lSdBGmbVVSVIMz5E=
Received: from LV3P221CA0020.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c2::10)
 by SJ2PR12MB9087.namprd12.prod.outlook.com (2603:10b6:a03:562::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 09:40:20 +0000
Received: from BN7PEPF000000A4.namprd05.prod.outlook.com
 (2603:10b6:408:2c2:cafe::7a) by LV3P221CA0020.outlook.office365.com
 (2603:10b6:408:2c2::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 09:40:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000A4.mail.protection.outlook.com (10.167.245.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 09:40:19 +0000
Received: from satya-SPLINTER.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:40:17 -0600
From: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Lijo.Lazar@amd.com>, <Kevin.Wang@amd.com>, <Christian.Koenig@amd.com>,
 <Satyanarayana.Yandapalli@amd.com>
CC: <Priya.Hosur@amd.com>, <Pratik.Vishwakarma@amd.com>,
 <Veerabadhran.Gopalakrishnan@amd.com>
Subject: [PATCH v3 0/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
Date: Wed, 16 Dec 2026 15:09:14 +0530
Message-ID: <cover.1797413007.git.Satyanarayana.Yandapalli@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A4:EE_|SJ2PR12MB9087:EE_
X-MS-Office365-Filtering-Correlation-Id: ff386fce-4ea9-4738-afee-08df5b58996f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|18002099003|261026121527099003|261028144727099003|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: ZlgjFWUe1V2c9gsvoYR9TWNmknHLuqk07hLT28Jkp2X3LeJhU1xjW8GoCad3m3UDuvTIytZQVXUryXaM0eqkWg94O8WS0ZN9If2MnrkxkKDsOf8jccMIqc345M4JBqUZde1+SruWwO1x6ARYuvkGPQ2NLp106808yGZ3Mtuj6fb/KbR9Tb/j+YO+mTlkOlCA+auhXMJ1vxC/oeueYmcgoAU4+KaigcHnnO/Jc0rLJaA24nxAYp9B/IKQDGQ44Om5ArutPuEwKB6sx/Mdp/3YP6Y8rey71DKVlfB3LVyS9u23U2Lg7k03dszYIEn4MPEIzrZV3pWKbP8k38h6gILJay5KH77DIcc1Kerg82ujFfXNJZJYnF3d5Z6TPVo3IThQ2zduaOodZtsw3+UIWsZ1ngVvE8XV+PgPVY9KFtSenafXu10UMGddxCfAIpHmblzoszyqG0B3GxsSLvAGWGiBvS1lpBJ6Qk1QMOZl1cfQUlb32MxAffmPEqdHC5dAyPndZBLVu9gtF2T8h/auZkv8zQyftVH9eTsgy01LNBJ7ikQk6PbYf3sVGMwKYSVBFF3qtwTCEi87uWPMIz4ROPL8cVUZ0IyWvJOPIeHgvkvhQP6W4SRlYQfV1I+xcWrQIom5MBAAlp1TB4fkwYJ5/JvFvg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(18002099003)(261026121527099003)(261028144727099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dqHw7i0wIgoqBkQDsxS/awSKR4josn4JViPn7fgV7IPTLMEIMjC2PWfdMFKyBfyBdzQQxWoBZcF0oF7ZgcldCgKkgkWMPrTJmIE7syYnmc6Vp5w1vP4DF2NsC5VRri7V9qrqmMNk+YvjeEREd4gVI4sGzrQw13oTWq96CAqsarUD478zfrrcAx6A81rSqqzkwmGs3QVDQURtjBQZTblpXfBPLp9oTb23SiEaEz36fNJcZDGEou4Cq6/ZdBjfqKYQ842014NuYaA5qidU/dbwyjDxq3d5A4Ytf5FuOC4PkrK1YzwuO1T11Yw+UwNXx1iIc8A0dNIjalBp10rVFp8Z7h+jiWDM4zn4StqLhDcJb3WDwStSe/WDLW7S6CP3M+0VkAbmjyISsRQK0Y0CbL9r0d0j+TLAcprHuw+tnrQSsyXDOoYChfUmEgf0Ypgu0mG+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:40:19.8993 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ff386fce-4ea9-4738-afee-08df5b58996f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9087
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SMU v13.0.5 does not expose current FCLK through SmuMetrics, but the
DF P-state table contains paired MEMCLK and FCLK values. This patch
uses that table to provide FCLK reporting through pp_dpm_fclk.

On the test system, the DF table contained:

  MEMCLK     FCLK
  2400 MHz   1800 MHz
  2400 MHz   1800 MHz
  1000 MHz    500 MHz

Testing at idle and under load showed inferred FCLK values of 500 MHz
and 1800 MHz for MEMCLK values of 1000 MHz and 2400 MHz, respectively.

v3:
  - Use the first DF P-state entry matching the current MEMCLK to select
    the active FCLK level.
  - Leave the active level unmarked if no MEMCLK entry matches.

v2:
  - Report FCLK levels instead of returning -EOPNOTSUPP.
  - Infer the current FCLK from the matching MEMCLK entry.
  - Leave the active level unmarked if the mapping is missing or ambiguous.
  - Link: https://lore.kernel.org/all/cover.1796639944.git.Satyanarayana.Yandapalli@amd.com/

v1:
  - Return -EOPNOTSUPP for pp_dpm_fclk instead of an empty result,
    since current FCLK is not exposed through SmuMetrics.
  - Link: https://lore.kernel.org/all/cover.1795606828.git.Satyanarayana.Yandapalli@amd.com/

Satyanarayana Yandapalli (1):
  drm/amd/pm: report FCLK levels on SMU v13.0.5

 .../drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

-- 
2.53.0

