Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47423606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hppr0X/w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4B5010F28A;
	Sun, 13 Dec 2026 21:44:02 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010071.outbound.protection.outlook.com [52.101.201.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6DEF10F28A
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:43:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eXqmEN1q3A2OQ6tq7ndCLO+BkWHxaff49TOHxOYVkaw5pH/OwPdRx9I9H2/vBjyKDxqSGnjgiQmSLbw6gt+iWzWnMGdPM1WaAHDbODH59tUhu4qG6pjPxVXD4sAC3QOM0z7OUmDecdihxX5ahLhbQIRh31aqH+n1L/4GvpSSSUVmyDLxnDULkCR6ZKnC8+ngiUeDfNohz0HsE5+t9B43fgC69eIh4SCDK8g7tk/fxr015xNkCCCyA4ZDOcHrnxF8hEMVThpNKpz+Cei9N0K2rO5vRJrN4+xBBGixABrinOVGXlAevyvk9OcQxI6vp0R0zePe+atmWGhoN63UkSnbVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XECW5UXfqwClfKO21UGRkhsDILWbsC41CRPvtW7sDtc=;
 b=ZhoUDYwiyNqrzL5Rh3Jpjwxq+hlzTjVFIurT8Bec+uM2Nrf3oXJJgDnL+JTUnrpoBotX7N/OvrvB2Jnhwno20kmg87/Z3ec5Oxw8/GUAcQrWReqSAZFMhkabODBAy/HgtSSt+tZBEapdY1seYQv1nv+iPG1lraJfi78IN4uZIE9VyjHBXoASPW7n/IwziVEUKlv3gVFeZLUp/HrC3CmE7HhC377MAFUvSdY/ZhIe56TLvi8Ae3eM6/Ka9rEBhaCtQD5Z56q+V3KC+TZ7gBNJaGvYI6dM+XVMCqEfLssK3ayDetIl12Nj/4/7AqohVnXjz/rbW2xv4dDRr4Sawbye/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XECW5UXfqwClfKO21UGRkhsDILWbsC41CRPvtW7sDtc=;
 b=Hppr0X/watbrJVs6fGs3XBZKu9gStQsI5YzXUE1dFZzlxLPqg5mW44d2gra3MT6W157EysG/i/ZHQC6DM+iah+fWT69NBsovdzFQp3BMRMREd9KCoYMsPS7cN0wDtoz79+trCfm0/brb/8F+jMEy5z5Z1VjGe4wRfMRBWZJtBwU=
Received: from MW4PR03CA0152.namprd03.prod.outlook.com (2603:10b6:303:8d::7)
 by IA1PR12MB7685.namprd12.prod.outlook.com (2603:10b6:208:423::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 21:43:52 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::32) by MW4PR03CA0152.outlook.office365.com
 (2603:10b6:303:8d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 21:43:52 +0000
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
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 21:43:52 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 15:43:51 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v5 2/9] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
Date: Sun, 13 Dec 2026 16:43:33 -0500
Message-ID: <20261213214338.67562-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-267221@kernel.org>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-3-ruijing.dong@amd.com>
 <sashiko-outbox-267221@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|IA1PR12MB7685:EE_
X-MS-Office365-Filtering-Correlation-Id: 1973b145-1c94-419a-c1a7-08df59622e2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: UyBvlMrWqiP175o3wtj5kf9uff1zxU71Gu+i/4jfaParsb43UQz4xzVcXvFzpKlNW+6uHYdLgWjvH2epRXKjwe/BqgszHyhcrSf2aElaeyzNWuFmPzx/VxShmOoxystXF3p5py8P1l2GDnQeF3zI1j44LqsCuFY1qMimpEVL+aSBeO9yM7G2SB5bYKLdGfBNThFVWqBvm0o27xlcaZhckfIjYwh+K0KZMK3uE3hue+ZR6zk7bY3djZyYsbI7VlWa1byM3p2stDa0LmS3Cv0oTUMbNG+tWR4r6bVqvLbqROJbAZXvuZMYt3F9nR97ToIxlKuYfyAthk6OsyunetB9GW0IQiRQ9A2YMjcfoK2uxGBYD3lDp/E7jhqCPF7WPsHacgi0/IGmjgtW0DvK7tQ5Ad/SoZbQgTaM5Z6vcJjMQTE0i3/6RZuYE8RWxFLajntgl5CwByvcI10rm7sjj2tDJDmFl/wtHnyU8fB4rBtJrlDDmnvmlQEwFJPLrCaRSO+d0UOX19kGkLVfw0UAGrBxclkJzSWq0jl3fGOz+iWznP02CDdMXd/bn8zJuiK0kLsYEFHDU3hTJWrNrEdmoi0nG2rmv25UrqUMTiXeM3X9MNZCR4MX6QJLZeLoNRoaU0RxcjuYv5eRWkaNfQUwiLg2l7NyQxn9gwqN7wO/YqDla993Q/t9iUxT2xyB1045rNfJxsjb3T2mq/kpjTriE1vU/g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(5023799004)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JLE0oh0FuyZrXby4M5U38+whucPxrYvxIrNE82MdsKC9pTgpM4GsaU9c6k/Xxlt/LV/GlWnzvlWJKEC0RGNlxP/vfBGyOAju6eZsOPr7dRUpmMsaWmMwGWl16y+3Ekyc4dDGh1Fes1i28ZcMRH7POFfOxjlb2ZcPwJR/23KEmprkqicnfz3pGrecpuybVrB0YnQIL00SJpnaFrecsfxm7pE9rDS7gUcGAbfy/pzeel47N0n2bCBRRpSAf6JXrCvX3EK3z417En7cQO3jSPfXaWILtt+hGyc0+yrRWp5B/mPDRGDh8/aZ5Nop9fpTjpnv7QF3eu3AZEO/8VuNXNpQX88AB4EOg+/U2PaRGjGQNCb4V782Jyc4vrZw0xt8/5a9U1nnQFXqAIOvslLiGVt8d19nMxr6irlzXSFoT7F2NvX7iLYOf5rruPF63Y53K5AJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:43:52.5111 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1973b145-1c94-419a-c1a7-08df59622e2f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7685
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

On Sun, 13 Dec 2026 20:36:50 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/amd/pm: leave feature_num at 64 on SMU 15.0.5 despite bit 67
>   NVE DPM

Answered on v3: feature_num stays 64 as for every other ASIC. DPM_NVE is
only read from the live enabled mask (96 bits on 15.0.5), and nothing
checks it in the supported list.

Thanks,
Ruijing
