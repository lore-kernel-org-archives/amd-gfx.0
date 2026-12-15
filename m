Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE255606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aW3uxpGR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8082C1122AC;
	Tue, 15 Dec 2026 21:15:53 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012070.outbound.protection.outlook.com [40.107.209.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 767491122B3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:15:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Scje+HBbif4+EDdJYTC1rMqrSBzhh8+UdRLnD/77M4NFc122ruharEMU7sUvPcBHYNEtP6mAgaVxnQUKNtatLjnIB86y0ulkCTXgH+Hwp6U/ElEiC6wvfvXsLzLvpBHdt7NFjWG1HX7K0VgH8YIgjeTHH+5AlcNRi8oVQT/HkAzF2Ov8xaIAz5NAZ7uWhFbLi9xq+D+/WdmArAvb/WviUrRBhziVZg8i76+5KFRlgD9ecbviB2SfQIZEOJVTZQwZmBcJvn+58Hd8L01ox2ldJc8HIeyU0E87VGKcJSsbo0JIzhjRiWUV6uAbwefE9c8qbngOrHc7VQO9onHNnSVthQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EoCeIzlIQsDYEhp59zzngMoVCpaMoBCQGeh3wR0zu5M=;
 b=R+Qzcoz6eKSeFuUYrKJcyt/M/18g1+rUehZPhD06Ee6fL/KQsdI7edrcaMmhMVKmTxJNE6YHnGCzxc1ZyRW8Ver2gXN3jfHBUhFJpGHrKLtnqTEWuV4VM6tYdWhuK9IVEokuJa1lTO7igfdoB50byZHQ4z/eNfb4PRbABRuSL+/TULXeR5kDeLqXRPv9mnSq1731bcBhpMylp/diUN28GJnK0rfqV01DMKxOhyL36xVr0NELGWjR+VC+dZeIZUXsKp7EZBO5g3oyX4dqj2iNZiw/mric6CY6my6dgskcfpzLKiVRRKCgwzu3aBZ9dLhVrLeci69T+62uPdVoh5jcEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EoCeIzlIQsDYEhp59zzngMoVCpaMoBCQGeh3wR0zu5M=;
 b=aW3uxpGR/rboxOiL6nO3OA2NgzLRHz3WWDpG5EpSx3hMuhXrl5QxnjBcyZpSwY2GAjZ5JkWzGEt0DpzZebJur+YabEWUePWvmz6XKDR1v89Xa+DTYjnf+IFPwMmZ1/tyEQxJQhTfLXjg8bO+15nY8vGCe0E5DFsP9ZAwl0U537k=
Received: from CH2PR19CA0021.namprd19.prod.outlook.com (2603:10b6:610:4d::31)
 by PH0PR12MB7863.namprd12.prod.outlook.com (2603:10b6:510:28b::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 15 Dec
 2026 21:15:35 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::89) by CH2PR19CA0021.outlook.office365.com
 (2603:10b6:610:4d::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:15:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:34 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:34 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v8 1/9] drm/amd/pm: add NVE slice power control
Date: Tue, 15 Dec 2026 16:14:51 -0500
Message-ID: <20261215211456.2959135-1-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271318@kernel.org>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-2-ruijing.dong@amd.com>
 <sashiko-outbox-271318@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|PH0PR12MB7863:EE_
X-MS-Office365-Filtering-Correlation-Id: 907e5674-9c89-4e7f-cc6e-08df5af08f13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|4143699003|11063799006|261022105027099003|261026140227099003|261026121527099003|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: c+up+Q015XZSWu6IIL6gmNtaWxrIlt7p3JCTZ7BH0Ipk8wsJJpD2Y4RukasBDzBStVPSYZovZZZAQGxzgduwbU4Xo++JGHJ7mmpP5qJcD8Pb5XBmiFR5nymDDjtsThwPXguaZmsSiHrPXntm+4tfbv7qhr+Jr0EjPmS+XkNKEamtI/5boBXyd1Dyp7zt2GLpOvmbxXfaLou0SLJuEeppEvlSNsezIHyFGW6BTuXZ8y7TJpjmX0XG4PjCRJUhvCdFLOCBNO8hmSWEjqNyU4HoazVcanLEdHa28+weuRk3baEgNTn7t5E2FZTYrotyot3X8CXY1hdLPjLrvwaO0OTpnzJI2rKGgKq1IIoSvcnBCoNSlHGTk2KNRglQgBe3ARdozDqehQKWyKcVxhsdituVVsSV0lW/n9x5kH5p8dSc3Sw2Bj+4Nqb+BcGqdj2eDYtmE7dYnGuPwxLmq6feKwTrqKKA8iSrV4q6ZG9kDXENSfzNY3a9i/Lspyc7KDegl7in+jm8ojy/1rzEVveoyU2D1RD4KOGaR3ifeaBn/h49lEcdHPwEbdgW8vQb6t4f7T4E2rHa7xIRGpMDey0wZERPZF/0RccRhaCOsNkMNRIgdNP2x3Fs2OwepZwnPQPBaFy4VgZODS9px4FO8cH8qmwnsAi940qgXvNNr2APtz1BkCGMWXUYRcGC0UzP+qiR8res0hg6PDFQYs4VzcOmrfKmCg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1X7W7uQ0xCakWwAB72kvW9gHyruPqRkzM5G7td/edZtdFvRIr+DdB2jUEafZ47nkzwAhJZcPHxuy389Q2TWP0q89KzIjsvFMFuz4zXn5A5Jh5b6Tfh593lgwkcNPgRF9vvwVN18Y6JIWP01Z/209v5uv67Ce6OkoT2I+Nj5L7lqcDD7WK6wdBL5h0ASeTg0O03bRny9x00cYfCmgefYO3gp42fr31LpzMX3YkpvxXwqCFSTMPhyUK+u21Ntz7PdxCsuwTefzF+CJ5z3Ecd90AQevqkww+iUkjMXonYuX/9KG9aBY95fx6725ntzrVdfRuiw7Ql1yO+e1tC/EaBUf7ec56oYC/QsY9QjknhpyqSxWYKMOVOlyxlUWPv3r9NklDkWObMgkiIHBo3PD0ZW6PAPF8MHJxqyPDmRjt5R2s3xPdowve+QHYtDr16/e0w1p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:34.8173 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 907e5674-9c89-4e7f-cc6e-08df5af08f13
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7863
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 19:14:14 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Low] drm/amd/pm: smu_reset_nve_clk_limits() silently drops clock
>   reset errors

Answered on v4: intended. The level change is already done here, so we
do not fail it for this step. A failed unclamp lasts until the next
slice turn-on, where PMFW resets the slice clocks.

> - [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
>   slice is off

Answered on v4: this needs root, manual mode and a PMFW with DPM_NVE
disabled, and the turn-on warning reports it.

> - [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off

Answered on v4: this needs PMFW to fail the base slice turn-off at
teardown. The base slice is then still on with or without the undo; the
undo only turns ENC/DEC back on.

> - [Low] drm/amd/pm: smu_suspend() and smu_resume() desync NVE slice
>   power state

This needs two failures in one suspend: the NVE slice turn-off fails,
which smu_suspend() reports with its warning, and a later IP block then
fails its suspend. The NVE resume clears its slice mask too, so the next
NVE job sends the turn-on again, and the idle gate then turns the slices
off. Leaving it as is.

> - [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs cached limits on
>   partial failure

Answered on v4: only after a PMFW message fails mid-way, and the write
then fails. PMFW resets the slice clocks at the next turn-on, and the
idle gate turns the slice off soon after the last job.

Thanks,
Ruijing
