Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C7E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x/R3XdFS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBC7B1122B2;
	Tue, 15 Dec 2026 21:15:50 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 530511122B2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:15:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zMvPXgHlcyfqgnV/SGqw7h95W0TnwBSXVvwxMb0W1qS+AmpF8VgOutFpL+Llg9G6RMUMdSYATQRdZ1EaYnm6rSBjE6X+7zmoAPyJ4cTU1PnPcwZiYnHKdSL0IRQHvlDrrghBaCYHQsjCuE5ATIpY5TVYnctQyGMsxVlN8RE23YhjJ43OS3gDfqMhF9sT6dsAnxrphat22aORAFlaTi7EmLCGp0niy7cNdiS6KxQgD5JSmh1T+vhS6YwaIuoZWnjWyrzeyW0DDUDEzAlndCa0CTxJEdsGyCiB5Fr4re5wdN6HnCSATGMYDJtfbs7CFkzhUoGYZs/eZaFpjn/VKp3FMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lEeG0yL+5+WbdwSjd0EnUUjzjPgpiubEWDCzbKQkYmU=;
 b=bgwgIYRHte0ekjsiht2j/xcXdi/uuvN5bUZy/2bqE316TlsFMf1jWgb/7ZnpNU22AQC2lGiNbxCPW7uDt/C8VeX0PBq6yXbE54USvrX/uO4dSuzXncazhnnEZQkXjPXJYxLWkid1oVXEFwH/m4aIwsjrAbWixz95w0K1400dCNWQluvlUVOH4PTHM6YqZoAQpgMY1G7R0wHxEKuifc3/sRww8uDwctQnLiAYpHsPWQNktqT33FKJu0KvLsvmJ1BO77B2mOtPFDpvmzrbpvRUYLYmPyHDYYvFqd8F6CgSITQrnedkIF3NvLgjgP574qpWuh4QcKIcvaFAhlj7dvl3PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lEeG0yL+5+WbdwSjd0EnUUjzjPgpiubEWDCzbKQkYmU=;
 b=x/R3XdFSS2vYrW34StnbGLKyNm0cd8aIR6B3K4zQWR8IIFDEq01sAzlTwTmZIg2/8HlYdrRZqRrKdHM3TX92ehRXXJiUQFf6gmuQ5sMALwXYMevVuXMav9oxlCqz7ko2sfgUpiaC1d7l48qhSffC7tMzhM51+t6GDS1ik38t2JY=
Received: from CH2PR19CA0023.namprd19.prod.outlook.com (2603:10b6:610:4d::33)
 by MN2PR12MB4173.namprd12.prod.outlook.com (2603:10b6:208:1d8::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:15:38 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::20) by CH2PR19CA0023.outlook.office365.com
 (2603:10b6:610:4d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:15:38 +0000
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
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:38 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:34 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v8 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Tue, 15 Dec 2026 16:14:53 -0500
Message-ID: <20261215211456.2959135-3-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271302@kernel.org>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-6-ruijing.dong@amd.com>
 <sashiko-outbox-271302@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|MN2PR12MB4173:EE_
X-MS-Office365-Filtering-Correlation-Id: f6f82bc4-2590-4ab6-997b-08df5af0914b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|22082099003|18002099003|10067099003|261022105027099003|261026140227099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: r5iD3EX8Pc6FardCwuJcrxZGmbQendnvywkGY6cQzztseyaIolzfSeaAD3MTdz8EEeBvOsSt5KkJ6Escj8mpnmnorcqFh2X4vsh6tdndh1qfdqUcd7f5RefChagTl+uKieUCZckepT0WEEUzEM3L9xROisVtDqrWUWQH+slwwSU9FdG4sJqERU4HEYohUX27N6jLR4SJuon6uD6DxIi21UBTmOBlTw9GZAIFZqrvVOCKTaK3Gk8D5xDaXVASSjGwjnylsL5p1RZgnrHAUyInkVPbLzbtMcCXlz3ZsKotq7HZyHZnV/d65nBSV5Pm+uf9GnRXLrGC+GZUsRu9tU4gZ8qPUAC7tJ7MxoRLLQ7udYTNHMsQ8dp0IumWtV8wr4Gh0uim0OPU3jrbvXXrX9TuF5cjeUKBn9lIeGWqUb2I7iAlnfYQ7iOl5qPFmNnDb0dyUPGKcDY4I9bDyTve2xnCwOPt/M6mFbBH2k/VdPxBut9heftGqz0w4dWYqdzujJ1t77R9z5smJaHlbions+De6MftX+mGPGb+Q+6iWZFkb7WbvBBdQiidHK9y3i+vIPMZC345FozNXuFimJ9iXHYXusVAafo1opF918M7hY4T4+8Ax3nNlp+L9TzsHCkJqzVxS8wttbEU3pTRz/1qpq2IQgzkFZn2xg2cpgkgyRFeVk4U9U6p53SsNqLFjYhBFby4/eLVHR6jFCJP1/kEaxc6SQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TfB6SLLATQfTkKyEbptGcnCMFIZNWd92oNkUo691XMjnFlCT/ZCNZXxYNHiVEFoZIKKDXFyXpKbMgcWzHgvOLX/rj6s4PcEeP3sFJ7lUOuHR19JOhzr+3v5NzraOWjD/2GIE/xMLg273TbUruVv/HZI/K5anNQMpeTxmydrDrWhCb/1iYQLUv0NXDn9OfjA30WK5N0o0L7WY7h9yp68LRfopwLOE9vjSiVjVaKyxDQPdx3NfGSZz/TnU5/k6bteSrrG4d1BJsiS56r4jfcsl8ef+mnU79l0OvyTO+AyRSCJX7OCED9xb2EnG8eXF7BhsPGxc8Y6ninhOtNrAMbm9aesTlOBY24wPIyde7Dl9/Q5Nsg3YD3uaruXVL0SUt4cRPgW7SOLvt/EOdlzGFE25zL7TaTp6FJAJjxymx5OkKFo9V17GIGqjVMLsPdVb+JP5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:38.5390 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6f82bc4-2590-4ab6-997b-08df5af0914b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4173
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

On Tue, 15 Dec 2026 19:00:30 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/amdgpu: amdgpu_ring_ib_begin() calls ib_begin before
>   sw_ring_ib_begin

Answered on v4: this is not reachable today. Only the NVE rings
implement ib_begin/ib_end, and they are not software-muxed rings. If a
muxed ring adds these callbacks, amdgpu_sw_ring_ib_begin() has to run
first so that the chunk covers the ib_begin packets.

Thanks,
Ruijing
