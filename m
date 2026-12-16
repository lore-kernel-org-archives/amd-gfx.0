Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C4F606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 10:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VAIxl3UM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E03BD10EC08;
	Wed, 16 Dec 2026 10:42:03 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010014.outbound.protection.outlook.com [52.101.46.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BDD110EC08
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 10:41:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IL9NVvbquaLg27ws7cqcVjmw8b2OEBOaeQsnLRiZLh6ubiOvTDerktKRfjIYoO0Il5q5qvYZFGFnhnC5TwCzA06U1wRefEabpbmfAqNoL84qv2fQOJr2w2KDdyc/tBJEk6tJa0A+nBc2MDxgL9FuvdJzIlGv9kBRBuqYL8gvhmb6K5jvw98lJuEc/7p2tEXUNoED0P5sglItw/3YTqk6mj7147gBxVSoa8LyXhwy6r6XXk8q9o3myfoLiDqhQK9o1nQzd/vNsV2IyEzZ2qtcE9ovloYEBnmq3K0uPKwztaTvjZdTjYSfzt1h7zXf1aq3g7z0uG5uHzPIZ15ZmptVcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8GsDX0KFX6CjS6bZVF//S9rr1k20As2DpPosiCVvzj0=;
 b=cOo7VE0IzG1tFwiKndtxBMFHbCmCPNCcVXxei6ntJX+CyfVxzCj68JXmZzqHhCAidOldWovC+CX0PKTXJpn+1shuG9skEW+oP2fVmBNm2fHatNpbL0Kue0wnUFvqiT/9jAGDOaDhb2Rp9VqMaJDSI01vK+SkT3jfFjHizCgauMjbUrFOWpv/ecT/hkrMMAuFUqv9l2LarbSCaMGmGcZrhf1WdXZ8ldQGRxXoVrVdKyN4ojk4K078FNZqlWuJRfdsfozfZVM5QcP7vVFhRrWf59KmpSnSXA7ne+3bcy33Y6cbWxAh5jLryF32DsMOw9oSXYpJRHw8v/1fjJNx7n4+pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8GsDX0KFX6CjS6bZVF//S9rr1k20As2DpPosiCVvzj0=;
 b=VAIxl3UMZxcGlK+u+WVpAeM8hwSYnEJfP3AqtZBrGsOS3qhfnFc21XUS8XkoXNUXqgulADhMYEgwb3eGtXtf/JdVtonpt+nOPwFeCljk1va15sOZYazkO4LP2BAGho4d/wfQbe/m/CsF8oobvVFGcqG4RkyKkk2K/9cetO/JBjU=
Received: from BL1PR13CA0399.namprd13.prod.outlook.com (2603:10b6:208:2c2::14)
 by DSWPR12MB999178.namprd12.prod.outlook.com (2603:10b6:8:36f::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Wed, 16 Dec
 2026 10:41:53 +0000
Received: from BN7PEPF000000A3.namprd04.prod.outlook.com
 (2603:10b6:208:2c2:cafe::56) by BL1PR13CA0399.outlook.office365.com
 (2603:10b6:208:2c2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Wed, 16
 Dec 2026 10:41:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000A3.mail.protection.outlook.com (10.167.248.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 10:41:53 +0000
Received: from mao-Super-Server.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:41:51 -0600
From: YuanShang <YuanShang.Mao@amd.com>
To: <christian.koenig@amd.com>
CC: <felix.kuehling@amd.com>, <Milan.Milicevic@amd.com>,
 <Nikola.Prica@amd.com>, <alexander.deucher@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <yuansmao@amd.com>
Subject: Re: [PATCH] drm/amdgpu: add a reschedule point to the HMM range walk
Date: Wed, 16 Dec 2026 18:41:43 +0800
Message-ID: <20261216104143.1230458-1-YuanShang.Mao@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <db8855d3-7eb6-4a14-90f9-9a9b4861fd22@amd.com>
References: <db8855d3-7eb6-4a14-90f9-9a9b4861fd22@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A3:EE_|DSWPR12MB999178:EE_
X-MS-Office365-Filtering-Correlation-Id: 401cf5c7-8c8d-44ca-40f9-08df5b6132f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|261028144727099003|10067099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261022075727099003|261102123227099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: UKLIl1k+EnUNzVTLSRXmNObHtgrjELArbZ+duUWBEyv4H5nbR7w12f7oBF6e6dM+o1V+KujqfSeAWd+D2SWHtOQ6KqulRPsLawKeZEYaLzLXHO6gBCW5ufqws5aDbWsGvNpIWWuSVrSUcTohzryGfZVtw4wrE9FnAicaZS5QoJhtfYmkHqudgM8Gr0ek1AuqTDC3CAcoiPpGse9zkfmuG07rXY7nEGrLqotCOCchPNbAsuh57XM2nddc294HBuW/s6aTDBYsfiBlu1g9Td8080EVY4S43QAWH5rcBjGjfD7CTVtvu4+yu+awtdoSPkr7x10uHTOirrBkVCtdCApepMmZt4L0wpIwxDBBFGaKpGWe9yiwZMzHpNlE3UGpIxC52npIkGmLGrVcjHTrYjRTP2EFpTn2RiB4IBVsmaxFMW6BbsV6cNtWH1wqQHtzduDsjQleoH1RM2Zw9AZRDGoH48GDqUEdUwzF50Ont7YUg3y4q+FsqgjsKj/JloFxQZ+KC/w6huYR0oSrNwE6H1nD9CNJRPfmJalibO46fC13yCGujszbdBd4A5gY5ixzSbzuJVddLLvY5wFs/JRzClPVqUjcLbgJPbnk78OfGtGSfK8XzAC5/WvV4Xyoii2p5EsFwCVW5vn6itn1aOsmrhEiwA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NXXVA9CmMrfcnLFIK8NcKMZ7OQTALRwtZTP9FY1imurGpT2Ak39Sat7GfvdvWHNyrEuWqjXujjFquR56PBvIcBB9L1+fuk6eA34HQDJuFhJ1r3kjAOc4YgRWCS7Ku0k6CL3WSd0zSTTWiKEanQ/iultXwyLjchlotwG2f28B7rf219HcHUSiT9FtPXogHwc/EQAfJjj1JolfA8WfkVJ877z+Upefl1hE/mxiu1MOlfN34G/NP5PDdh0h/n0VemJXNVzjRcpbMC1cNAwDk7rU5AFTMymt8DcLGL2CJtxe38NtDAlgAJAVQ/hI6SYwMkpvA7pY0UzQZlgLCq7XtHX9rINDM3Ndq3SvqgQvGJkEq+KwJaBDtMeqciyOJ3QSyYGvMEoOr87Jq96VGivdRPTcXHT1Bt21erH9jVxZ7sIQVKxCyhEg71faG/udlclE5uDf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:41:53.4099 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 401cf5c7-8c8d-44ca-40f9-08df5b6132f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR12MB999178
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Again clear NAK, I have rejected that multiple times now!
>
> KFD needs an upper limit on the userptr size, working around the issues
> like this here is illegal and can crash badly.
>
> Who is pushing for this change now?

Nobody is pushing it - I hit this call trace while testing and posted
straight to the list, unaware of the history.

This rejection is the only one I had seen. I have since found the 2023
thread on James Zhu's "make an improvement on amdgpu_hmm_range_get_pages",
where v1 proposed exactly this (schedule() -> cond_resched()):

  https://www.mail-archive.com/amd-gfx@lists.freedesktop.org/msg100776.html
  https://www.mail-archive.com/amd-gfx@lists.freedesktop.org/msg100857.html

Your objection there was that cond_resched() is usually a no-op. Felix
pointed at docs.kernel.org/RCU/stallwarn.html, which still recommends it
for this today. We observed the call trace on Azure Linux 3.0, which runs
with PREEMPT_DYNAMIC set to none - there cond_resched() is enabled, not a
no-op.

Even with an upper limit in KFD - say 1GiB, matching what GEM_USERPTR got
in 988145d55c9c - the walk still takes a while: we observed a 2 GiB chunk
taking ~0.97s, so 1 GiB would be ~0.45s with no reschedule point. No
watchdog warning at that size, but still a long time to hold a CPU.

So after reading the history I still don't understand why a reschedule
point can't be added here.

Regards,
YuanShang
