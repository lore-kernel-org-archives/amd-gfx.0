Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07DE606A680
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KxJmuAWq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86BBB1132AE;
	Thu, 17 Dec 2026 17:43:21 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 029FB1132AE
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:43:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=egzbDyXALljpsyBTGoaXJ3R4p0CoMlDuVcbX/DKbbKAgYgPwiJFyFYgJTW51IctT4MNOCTkhijzMvnXzJuL3E1jZJ0ioK/m7/Ph4Ot/hZkKLdGjRs8gf/UnVLF5lhrTkqj8ySCFHXeM1jjzBahNhsL2zTDpI27sWm0G83OAbZWe7Kt2jMgQCe1d1gqITST02UPuJd4yiOm0Jz+cSwvYbb0aRk9EHSXOnvyv00ORlhoE6adhjY0mlQAAs4SyssKdsgJI4uaDnUzwLaNrnvauIWJVRUNHsVDg2qXz4Fjalfcpb6Fw8xCim1+QTk6WDW/rYeGpVYv8vDBnU9pEHhCUjlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aMsnCvLfEK65BULfDDT4qmkyco2yWhw2ekjfaEMBz10=;
 b=Y33IX8mfbmFW6RFX1RDCf3BXKa113bPf8+6ZzX5xtF5bcRNW/Iihzz7rAcT9pFjCK/vOmbi8PFa6DQBdnNvlHh2YoqT5dN0ulIxx5sM4rdpoDLVDMqjHakNIbDPH7NMCUArBb0nUtgoPKLxcbGn7H2vFbJ0iRQ11XFCvcubMcjduyuFDv7sh1kNhF49Auu16e+1CqUEWyfmMP1NTntyFXB65QdJX74EqHNSmREE9hppQlJshTUXwNY6KNHOQzMKPlVqL2LmALWWoqvis07ycuIDlOE8AZcrLjUxaeFjRrMUKOKv4vXM+h+wPvHJmjybEop8PZm71lbHFS9xxxqnzEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aMsnCvLfEK65BULfDDT4qmkyco2yWhw2ekjfaEMBz10=;
 b=KxJmuAWqEMQoygNQ2TY95R80gGZ16Lu+vh6TSPBsReqdVt9XicOMFqr6/LZ4C0fF8gllsp0rpDMA6C+s7/eoYR/kdNXzyRtVN52P3zuyhIilHYoAE213187/mEtH5JvUCnxLM4Ulwb8AacsxgPLX4vcQ4oBSn7K4Qa2m/MigdGE=
Received: from BY5PR03CA0014.namprd03.prod.outlook.com (2603:10b6:a03:1e0::24)
 by PH7PR12MB7940.namprd12.prod.outlook.com (2603:10b6:510:275::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 17 Dec
 2026 17:43:06 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::ad) by BY5PR03CA0014.outlook.office365.com
 (2603:10b6:a03:1e0::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:43:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:43:05 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 11:43:01 -0600
From: Abishek Naathan <anaathan@amd.com>
To: Mario Limonciello <mario.limonciello@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Alexander Deucher
 <alexander.deucher@amd.com>, Maharshii Patel <Maharshii.Patel@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
Subject: Re: [RFC PATCH 2/3] drm/amdgpu: use BACO for dGPUs in s2idle
Date: Thu, 17 Dec 2026 12:42:51 -0500
Message-ID: <20261217174253.1404-1-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <ada0f142-35ce-4214-88cd-306f8af6a9d1@amd.com>
References: <ada0f142-35ce-4214-88cd-306f8af6a9d1@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|PH7PR12MB7940:EE_
X-MS-Office365-Filtering-Correlation-Id: a8cacc58-7215-4203-9db3-08df5c65348f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: MY9CVhLhxMr7bjHTIeIF+5Xqg8t0iujxn/00vZVBM1GBA36LVRV3jm56DJA14dG+6ebdD4urRDjujKVoY5jAPU2+f9uvkVOsD5/OTze5ZokgQfpac1Y9n/kQaKT/UgrCwL5YWmFbIRm88kzM4UXmYp4iEDc2AnaM/lWVgiAJCVueKGtEshUifx/dC4PMTG2YxfkbkHjJqo6Zob9NuVSylFjzgA6f8C2uemI8Vug/RJ9Tq4sE0Y2frM4aBSU9r2/IKaHXPCrJcte6EfGYmWDkEJUFj+eWOpKp9mDfQzuR8xG3q1dJQ2gvXkh7sPvqMdu3QQ7RPovAz38V6WS2s8/NdPmYZnZKPjcitBpwqm9W0y3xMH7jzXGHVJ+8RIEMfpz7nRJnLNg58ygbxXSeW+f/HdBHRCWDIkvAGrALk5drG/xgiE+gLOH2GB/DUgGCnDnumR5WAY3yhYNkU8pL0gQ+xgDZ2xkJqPvkOUkGOQEEDibv7sI7sc3gMMPz7EGyGLvq1b9Y66RmvzzCmVXzTWHJXxkawaLYoC+/8vKml5R6s3OEK2r/BPUskKOwfxW+M3zbMjQqUdDx0JEkbrPzPUrRPbWk2DYPjm9IWupim7aocwqw9ub6ODOOLOA4jmNZ0UktEO9b2yeQ0Sc7w1MR/m5wsVhLmCm6u6aFuQfxTlNyB9CwmMiUFfpqW91rRYisVaBXucSuI5AfyIrfznDKSbgYPw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nEXdoZH01AHAazyGYoUkd5PzL9NpxAcF8ij0ik+jLWNZyxqgIc9Ldmz1fYHBkm750lzTRDeVnlT7vFFiGjxNBRVtlIfuqZiQNz8rUylcbnepK2GYknS508cwItncHIlewGpKNPXPOF7HMyVLVwPOee+JkeUdWlpNvfivhEsWbZsEEC/VEV8LfVPJe1Q7V44EXA0Xw5YS0AJ2VZK8ZcEn09lauZVORio911zrUR/tqJOfRfINzlaG8iHlgWOtJrpBZ2G1jwDhXHvij5vC64q+cuVwW3Ez7Is40/x0MyRN9I11DjfcVIOlG/CIdtlBcB17avxjidwN6HpJg2VfafSe1mfn0vRBrhJVUnF7vuA/QnQAyJyqT8KCQMUP9+vKx/WiWCuFYfQAc4Elzw1rm9PUw+PHqtDmU/+qd4Q2MgBISODln9n7j5CLxIA5gVgJgkll
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:43:05.1903 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8cacc58-7215-4203-9db3-08df5c65348f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7940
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mario Limonciello wrote:
> What system were you using for this?  Are you getting to HW sleep?  If
> you remove the dGPU do you get to HW sleep?

It's a Ryzen 9 5900X desktop on an X570 board, with an RX 9070. Its
default mem_sleep is deep, so I forced s2idle with rtcwake -m freeze.
amd_pmc isn't supported on this platform, so there's no last_hw_sleep
and I can't tell whether it reaches HW sleep, with or without the dGPU.

To your HW sleep questions, the main issue is that the dGPU stays
powered with the SMU off for the whole sleep, so it's not really about
HW sleep residency. I'm looking for an APU system with a dGPU so I can
answer the HW sleep question properly though.

> You can drop Assisted-by tag, kernel doesn't require anymore.

Will drop it.

> This isn't fast path.  So rather than a new state variable can you't
> just look at in_runpm && amdgpu_s2idle_use_baco() to decide?

Yes, in_runpm is only set during a system suspend by this path, so that
works. I'll remove in_s2idle_baco in the next version.

Thanks,
Abishek
