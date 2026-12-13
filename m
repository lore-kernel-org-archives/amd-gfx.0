Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A0E606A329
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=woynwBi+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CF9210F28F;
	Sun, 13 Dec 2026 21:44:10 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010033.outbound.protection.outlook.com [52.101.61.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 556BD10F282
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:44:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uOrFp3kWY1gaazQU35hf11XVkBg6eHuEu6mVgU+ACHMqkFsbyfDj/ihi87sBlc+LI9654p3xmO/e2n0OpZxC6ortx8WqI/VXCdFrFYaUFIaZqWzoE6cdw/Cma+zMA6JKuxUFdy1dGj6ePb7dkhS1nU633HTpbN200VJ43YVZZQuYtAlnEHJZSfVphrxRZuWWUH6QYzjewxePShFbp3OJibGEyfIz4w+Ub45Fj250jUw9tX7LBupVi0KUbu5ut5bt9q44FswPJ4eqjhKGUZFt0n8F3u4FQ3LHJ/23YZvREvSKa2zePdwR1CKjuyOtGmR7jIlKDRZjE63iGHJ31C9KWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cam3gkIXWVLuBqwEpirQ+HFl3JuBOW5jSkZxln1GCeU=;
 b=Hox0ZG33imzh54c6Ewmc484qr4Hp3/34d1Fv7T+MzQLME29SImZLoFHsrV4FC290V4O3kgZBYL3u2b+mbzPmzD3DXroIo44Udq3Gf2791Y4Sv2Z1zQgXb0ZSdGyaaPEts2XHgPO+3KOgHOUwCW4j+oRCjwNLk37gd1fSSc092EBZ1wgvsF9MALS4oI5dW2iPaN/pgHYzIDOxGBoErOY/YrXaOk+bFAeOqj39TNJOkBDvBZp7OsqLxX0EWBTP1/0cyN5Lm0es8E+SpVRg8PgbJGZZj8dRg6nzRy3jvfzK9KzQRjLLlz4XfcE5z2fPeqbHTX1OO51TIIqOYUNc0pO9CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cam3gkIXWVLuBqwEpirQ+HFl3JuBOW5jSkZxln1GCeU=;
 b=woynwBi++sIMAGpG/qg34jUEscB6PQdgiUiu+cxpzc4ytePilVd6y1yHvPmtZ0M2OX2lkSdXXSeRK54WLcgVyw+fvj9V7iw183z/6oR2+7IUlF+70bDV5YTHWxa8yoNsNTQ23If8+hiNa84LcEQ7NeqmQiFylBL/NXA3Jwge4hg=
Received: from MW4PR03CA0167.namprd03.prod.outlook.com (2603:10b6:303:8d::22)
 by SA1PR12MB6822.namprd12.prod.outlook.com (2603:10b6:806:25d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 13 Dec
 2026 21:43:57 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::21) by MW4PR03CA0167.outlook.office365.com
 (2603:10b6:303:8d::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 21:43:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 21:43:57 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 15:43:52 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v5 8/9] drm/amdgpu: add NVE queue types and context support
Date: Sun, 13 Dec 2026 16:43:37 -0500
Message-ID: <20261213214338.67562-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-267222@kernel.org>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-9-ruijing.dong@amd.com>
 <sashiko-outbox-267222@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|SA1PR12MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 07a74648-4596-4141-5cd5-08df596230e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261028144727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: eEwtSH7G72vSm1jpaGZpdLTD9wJXe3AA7Fy51bLLnTR61kVI5ZoY9M+4qWBw3evIZepvzXhM9Wp76kp7K78ygv1mZDjkj5amuE/jNVo1AgZxtOi7+hdsmsqdOV30dkYOq130mbdsqMY9u8Cp2yKeiLDRwpEUBmutm30H+jydy1S5eJvXJXvFHpb9PiWD0stxeqkz1eEH+AEJNfZQB3cybOVuGli8DS6Yq7fVsHw1PqagrgEXg/xGQqLTEb1rCOcAI36ITk1BxXr4yzbdOXtzLoLC4u/eN7j2rpa7CIxxsr5F3iTn9CD3jP93Zxs7dAXCsaKeIDZqeiTkp0b/lXxLbHDdijKT45ZzlyqonNxrjT0gG6smXzcQRPTUd5lcU9f4U+P1Dwj30PY+g+NNgHbKGKl6p21cDUd+OwEsyu7W9JrVYQezgr4HjhXPKS9UbSETNBasj/8E71/n8WmvgOSIVhOcIuuTh4E3t4lzUUn4V+oAXJjIkRN4csH96ABuWEA+J5/1RDh25QkOJ4d3wgQBh1JLbNhU0+14uKrDeRp8VILTSCo6cG0BEcX01ze26YzgDd4GLGgFJsGku+BxIio/83ng6f0Bz1YcNEcVTFBTggR5Tr2HRec05LwJJL6Iwg2C1MiApszLphbxWA8vsdUEsAQL89bEKXEwCN1FYuYa06jIFqUMGITEyxqU+nGAjw+U32VVlbZ3iTaQPIhgzaa66g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: A7JCjHAxzBvj/+xUtB4ObIpIZhPLNcvENNSXslSMEuUGMCPAW6BAhqGcDcjO+R2YU33gTHVRCFUdWWfh3/Dm8L0VFrKFgA7OsrVROwqgf3pJCQ0cwlzvmFEO4T7Ht+SW5jlnW4bBNEQYh1pbBFJroAIvmoVBYKYyhoW7VKNGfHF8rT2CzQJkfVOQpkPrPRYtrfXJFMqN6jpm4zJdRI6GSCslFqDMjBhYD++/imOQNhoJ/Czl86rZn2hHuNyH78DXofD22cLF1XiMP8+qEsv+HyC7cbd4T6f07VKAShO42FJGaztY0i7o3SAw4DKNm78Z8jVxvgPZnZ72ymbbNMoHJI2iadyYTtpq7lEXxrBGQ2kJZOB70PDzsnr5EXA7EH9qJe6PRDV7lWy2ieRMZ/5mht7BM0K5m4evPUequW779wG6ekHKaQ0cR503a0e9JN6J
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:43:57.0504 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07a74648-4596-4141-5cd5-08df596230e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6822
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 20:37:37 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
>   ring submission

Answered on v4: on the normal path only ring->wptr_old can go stale, and
no NVE path reads it. The other case needs a failed power-on first; that
queue's job then times out, and the reset re-initializes the queue's
ring context before it adds the queue again.

Thanks,
Ruijing
