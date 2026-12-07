Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A80606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZVAjm7ae
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DE3E10F16B;
	Mon,  7 Dec 2026 10:18:55 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010011.outbound.protection.outlook.com
 [40.93.198.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1ED710F15D
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:18:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SvgzQpulFNdZ3rdEiT0nTGtiZU9448cZ3VXKqHH+Vxu3koFqFB+A5mevDDXS3l2E7G3Nq/+atrR96wmrllhRibh3BmlwXPdaNLXNOpzwHM802N8ZeOLl/QB4gnapEUkzdXh00+7fVWEwjR4NPIkBbihLNML3MQ9ZEY7l3i1/1qX6OkzsxIM2zncidDaoZIBTV1J8/KPr7UsdPc8USkABHucfOvT4WAEDl0pCZ+/L9ICoEBCEGd10nHIOysqecOYMB2XHbgTwmKlhWwyMiSOFRdBJj6gBevdQ46pDwrnY6GogA5wWyXw9oQ2xPd8ikVskIvtoxlEpH5wB8HE2QNB/sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yxCkY7us/PN2yaUHQ9bB20C76C+aI5XwyEFpD0oemRE=;
 b=MP+iGNPZ1bBc9lipy4R3/K7LJAE6gU+KnQO4QXq6WQ0+sREI6kkNUNpcJmVzJ+BiBoCdQzGF0hhNljyVW7lpkGGzgjptgPV7PCGT4OTkyQgG0wEAFnVRLGv6xeM2nE9gqIWMBnNsB1RVEuStvBZ1xWHD/0eMseRabaAsM6PNQLeREcc/kF3Kfw+CIiiblyDq2fC+68tQXXtt0zKoh+0O/qyvR6QRVJjhwIT2xWP6ll+J+q8t0hn3Wf1po0zZGOA0xUypgp3kJhrYJjtELeaPAvuSPgEWafviMLUl9elckVZ4EDQJeEhWv9g1ssx4X5qX1Wl0u+qhZ2bXBBevLF+M6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yxCkY7us/PN2yaUHQ9bB20C76C+aI5XwyEFpD0oemRE=;
 b=ZVAjm7aeMGYcgEuCWBlQD0j7pYIRcM/NEZF7ZZy0dj+ZcvZVkTMzHmW4kPpDQ5Eox+K+jZkdFlyNrL0KHryqzh1+679GsbASC06tzMqI756fME70jdJ47ki3bqDckDmBZX6RsmVkAHY3oKKX7hysrSNtydeF6ssNSI5mctHJLuw=
Received: from MN2PR18CA0003.namprd18.prod.outlook.com (2603:10b6:208:23c::8)
 by SA1PR12MB9513.namprd12.prod.outlook.com (2603:10b6:806:45c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:18:46 +0000
Received: from MN1PEPF00079400.namprd05.prod.outlook.com
 (2603:10b6:208:23c:cafe::61) by MN2PR18CA0003.outlook.office365.com
 (2603:10b6:208:23c::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:18:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF00079400.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:18:46 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:18:45 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:18:44 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 17/69] drm/amd/sriov: log world-switch commands
 with dev_dbg
Date: Mon, 7 Dec 2026 18:18:44 +0800
Message-ID: <8c60bf4ec624f2414e5f0991de2618a087025fc4.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF00079400:EE_|SA1PR12MB9513:EE_
X-MS-Office365-Filtering-Correlation-Id: b1699056-aa4e-47c4-457b-08df544b7a76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: D6NKNWT52xDn1hEhZyP+Oua8XEf5+g7MEvmwFIVfw6+DoQXIxt4wUKakIlQ1ALaNyGKvvPFiAlUyKYsTeyuuf/zamGfaRz/3Thvkujo9ZpMQGOxiWiQE0QWZ8BXgKnJN+Qmq38y1PSjAVrOuSbsX5Q3S3iNclCu5IfAaGZP5fQd6BBH0XmSiVAb6HXc+CWnPSxq68ocwJQBdV54n6n40PNPDcr/tErzJLxOeVq4yUziPSLqCczVCW3BKtCJoBIVGMOTwGJzRJzNcK77y3vD+tvzAwogJDRgD5dVxElk6st8/tqKOJdGIyEItlOUsndudgO5cwhzZOcKnAXuyfCae74do+ZyMLclzm8JKAo7NCVGz5Ng3ASEmYRncvshuXuIJhSmii/WXIyC5LTBrC8+rAcbxPTQFMAE6//2BJfrzowQ/vFg1lrFpefjShkKTBw9LuEklng11+C/q/0vRJo16rMYMie7YgeA5l1tEoxMESD+S8jNleouUDP9K+kX7UbTK8afYwreUyCsl/epzhJF9CmJk1DwN93Sge5tDu5tcSf0Ylq12dOkRBZstW5pS3Oc7m2X4HGNIuU7cv/Cl1OHUieyzRdfgyeX/BjUOYWQ5JfRHIz0yZTCglZ6m6l6JxQNgpVyJhywgZZRkgpC+2b9nMo9MtVwUbNwWlYvZPYeHyGtN2m9whK1uWEaK3CpvZEiSvkpnmoHfs7vuOpJA6DLBKg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mVUP6Z9KrJxp6zKAoALzbBWd6xsi8UK14Qnv2KWxTEj0KvmsFOPl9Dw8P0DD/xfSt5KGzrB9oKtaBrFpiAc8fRKwIjaYROWfD80NVXI72GuYfH/UQtuKw4Or7cIJLjo41nbryKB9kc9tZOMl9vxePzFkD+KdSyB1+u2SkbPAk4S8orJPvPlUVSq72Kb9ngZbkwt1jqrwmVWvyJwkeknpOcMI+tMqzcja4w4xei3qAxyM5pvx3HLBju0bnRRVU2Fc+GnGMXCWh7k+7ncUQV8pJiSRXd/z/FyXxk9J+PncpKLjvndyX1qu0bzx4gm3xRdgW8OtzVxCMU8EY2tko5H+QrZrtHrLEzjJh9rkAYPI2hN/xUo7j81CoNNpXP6d3zuWQDjpMq0ScetNu9bzj4y71hiGHS47TVilut9D50ctV4PTmK3YFp4zHGplYHgafNdZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:18:46.3278 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b1699056-aa4e-47c4-457b-08df544b7a76
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF00079400.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9513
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record each GPUIOV world-switch command and its result at the single
command site. dev_dbg stays quiet unless dynamic debug is enabled.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_hwsm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_hwsm.c b/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
index 82eaca028eba..75856006d947 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_hwsm.c
@@ -38,6 +38,8 @@ static int sriov_ws_hw_sched_cmd(struct amdgpu_device *adev,
 	int r;
 
 	r = sriov_gpuiov_cmd_vf(adev, BIT(hw_sched_id), vf_idx, cmd);
+	dev_dbg(adev->dev, "SR-IOV WS hw_sched=%u %s vf=%u ret=%d\n",
+		hw_sched_id, sriov_gpuiov_cmd_name(cmd), vf_idx, r);
 	if (r)
 		return r;
 
-- 
2.34.1

