Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCA9606A6A9
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=k5uA5tGG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DC4E10E52D;
	Wed, 23 Dec 2026 08:51:54 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C38B10F11B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:51:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fxUfQKn8kweh0RQmicP6t3m/j0//9Lilw8KDVvq8XnbWg1BxIKcKUgaV1JuH0PpYur/ghc1ARF/mqfAqEkk8P1icWnBFJk7SPKDqrhpyCfXV+Jl9UTTIwp9BSLznpFTgVh2LIS980TCNRocLskuBXx4fvE2z0y84pZGcxyLInikQJ9RbZgD4XeiyCX8CpfxwmzEVIxZ+kBPMjHH1lIKjR8uKrgNVueRcizja/6jC/5JZoSq8NMZKPz6vF21sw8rt4cUIs2cQvkfzH9emCI+qpfVdfqMPAzBn7ZoKxCOySHaD0PJAecgE6jLin6mks3btQmRK0SSl2rXuPw6E9et7Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G10w/SoYRkc0QYPMzXZcIGWGzkId9n7rThopOLgTSbY=;
 b=hRGMfVklxMdzxeeFz5gT+nf+4cPcDBqzL0HnkIHSjbod0/PY0xhZxA8OOMxDbJl7m2LjJa3voPHsjMeUWNdNkdQtgH3vzhnmEtmFdYx2fOGdttQnw3X3rgde19N89Hq85nARZhofpqXTiNJkpPrBgs7vn0qCZIWTTp3Jv3Pg7g7+VYIkd+XUAdyZCFAYn1RI35+CaOXcCtxdNVOYSGie3fMM/MWNtAVIMjyfZO6bA3YmDVAzxiVqjBNMbL4MxlgYW3DoYMjcaY35BpvsTWRZVY1q8qNc2riVUIXUb2jxsj5EX6O6FPgb+bvqdmTGtBdl3gbvhfzib00JF0PPZgXKmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G10w/SoYRkc0QYPMzXZcIGWGzkId9n7rThopOLgTSbY=;
 b=k5uA5tGGRTdxzIgXaBiVA1bOdxYSuAYmp/CqzXJXpIjOKBueu5T9Mek7Z30fQ6DeMj+3bbFoTJbKi0y42rdslamA5P7PL43AW5RAcFpatNATF0TZuberz7P8Jz+Pd41BzFfp5L1cdrPKZxOUaHAEl84xYS1XkpIE/+oEI5ZAccw=
Received: from DM6PR02CA0112.namprd02.prod.outlook.com (2603:10b6:5:1b4::14)
 by MW6PR12MB8899.namprd12.prod.outlook.com (2603:10b6:303:248::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 08:51:44 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:5:1b4:cafe::8f) by DM6PR02CA0112.outlook.office365.com
 (2603:10b6:5:1b4::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:51:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:51:43 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:51:41 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Pierre-eric.Pelloux-prayer@amd.com>
CC: <Sunil.Khatri@amd.com>, <Jesse.Zhang@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH 0/4] drm/amdgpu: Add per-client UserQ statistics to fdinfo
Date: Wed, 23 Dec 2026 16:51:03 +0800
Message-ID: <20261223085107.1784461-1-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|MW6PR12MB8899:EE_
X-MS-Office365-Filtering-Correlation-Id: f08492ce-528b-4cc0-9ebc-08df60d1f82b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|261009223027099003|261021121427099003|261021123027099003|10067099003|11063799006|56012099006|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info: gEyvJwZgLatOJC/v0ZBQla99GyQ7EoME+P7NZrvBmbP9nG8n5s2cbInQMqouE47TJOtQMGDTnZUYxm8FvgFp5qg+RfRHLRTdQc6FMa3FBVnPHzCzGLcIsYYdEPZiFVKq0MGnniNFjM6/g9dTGxZFOd8HCEoHEJOVysDl7Ff4lMPk8d1tJUjVc8SqoNlDRkGXIDc1G9uWoLneZF9zeRioEdHXUNjvpZUPEu18MaF9VCoHvgjr2y6z8Pok6yG58X33Pnttv9Ta2Rg6++ExXgnh5C78oUoPhp1vA8a9g2TyZigiNb1KI97PMkPzv5N3UJ0EhtPgmNNJGeMTwEw0qOtY+xVP+03sbYuTqUIHWslg4ydPq/3hjCX5EiCiAUn4GOGC5KAT2k2rsYSZE0/5jOaqd5TyeT43ThKQymlH486YFNGcyfVsB71gXIAwwmyOqKasf8WULgrZhUqhpHRMscx5T31Mb4za7YGcFyhAowy0yU5MqkNL3hKmRwev87lI2srEnkFgAOaSNKGadTnH+9AvshTpWA02W+CJKEhk4N1wBLuyifsMe7bC0VT1IDt4P6J5Ev2OY9/oBIjywICMu7TrtdyPn4jubQ7upGYiimu8PdXK7VpljWp4wLV2UlNSI1LLMT4oROD2LANIaYJ0VugObbEIAZ9G3GbWbnKtIY+9CdEF9mQ7C5Vc5ZzrC6SvqYA0ytlWCqbJcJgHk6gyrcpkNg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003)(11063799006)(56012099006)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(6133799003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MfVxEU8TtZ8Eq3QYIiizr+CwB0Oj9LXk6JGLqazpRRxFLLgKzJawjh/WDsZIfKTv1VnRXdohpN0L2I9vBcNpfQZWPbfZm5H+p9Cr1L/rrKQugxYk7n373sChcjb3aj9WZAs0XAwElvCzk/0F7Tx/y32j2XWCH5EocuAeUBtzW+6HMUhrq4NCbAJf1ywDwtkbVNEYHmHGOQHEUN+cshI5ru8ZaLbhNm1ZLYKwZs0Drgjx4wdp35v08suHa9mjjiOQ8DV7rNTsFjZORzSoBQUx9p/J+o5E/Rv7MWVp5n8qZu4Vg03aifzGcQMsbpVqQtS537/sFuy1zHzeulAp/l+eentfn4hwf742J6Vzt2lQt6180Jh3tcvBb16/kPO15jZZwaxFB32TuXBjGqDyOF4T5JPUJnRqF2FpVN4FyNAszFO6sTKwU5Lj8QHkhfYXnhmj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:51:43.7174 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f08492ce-528b-4cc0-9ebc-08df60d1f82b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8899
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A monitoring tool that starts after an application has created its
user queues cannot reconstruct the current queue inventory from UserQ
tracepoints alone. This series lets the tool read queue counts and
health information directly from the DRM client's fdinfo.

AMDGPU reports the number of queues per supported engine class (GFX,
compute and SDMA). Two additional counts show how many of those queues
are hung or have an invalid GPU virtual address. A queue remains in
the engine count while preempted or unmapped. These fields measure
queue ownership and health. Existing engine time accounting is unchanged.

The driver walks the client's queue ID map on demand under the XArray
lock. Reset and scheduling can change queue state independently of that
lock, so the reader samples each queue's state once. This avoids adding
accounting counters to queue creation, destruction and state transitions.

Follow-up work

* Investigate whether hardware or firmware can report how long each
  UserQ runs on a GPU engine slot. Define how to account for idle
  periods, preemption, slot reuse and concurrent queues before adding
  UserQ runtime to drm-engine-* totals. Avoid double counting work
  already charged to the client.
* Extend an fdinfo reader such as IGT's gputop to display per-client
  queue counts separately from engine utilization. Treat missing fields
  as unavailable and zero as a valid count. Show hung and invalid-VA
  counts as client-wide subsets.

Prike Liang (4):
  drm/amdgpu: Annotate user queue state updates for lockless observation
  drm/amdgpu: Add a helper to collect per-client user queue statistics
  drm/amdgpu: Expose user queue statistics through fdinfo
  Documentation/gpu: Document AMDGPU user queue fdinfo statistics

 Documentation/gpu/drm-usage-stats.rst      | 25 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c | 24 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c  | 44 ++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  |  8 ++++
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c |  4 +-
 5 files changed, 92 insertions(+), 13 deletions(-)

-- 
2.34.1

