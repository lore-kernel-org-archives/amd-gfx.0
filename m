Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A64606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cy06mjR6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFCBD10EC69;
	Wed,  9 Dec 2026 19:08:19 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013044.outbound.protection.outlook.com
 [40.107.201.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C82D810EC69
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DegjaCNR6ufFP70vUAf7j7BaL1xATP0S+ReH4JPoDKQvLUWk5wutmYUyzAahDq5robslj9/KAIyht4PRNLz0wA3taDIXEL5aT6Vxw2Iyv1OcZyQJWRdNP0Nau10+UXxcHTytNc5zsnEzN2boQ1fGYY1wOdfrRpAsjwKswz5TT7RJYRI1M9oWMJofrHhrt2jlP7h7Y1wQuHnFwwCTlctYwiDf5e1LPgPAxTdrEh1TYqiezehTmi0+h3GdiFyIai7+qfomeSvFmTioyn8OCg1ekI0HHSj8kRMF5winpaKOLkiNsvPoSDnW+7wyhpUGJRgAIj/bWG80IYgMSwfKzgLj9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t2oDy2zbWADk+BSGyulex9WOgTCQhhD3BQhwf4C3k4M=;
 b=W6nXdphtb4OLODS759ylGK5A+QVPRc4RFQPuiCZND4Xe41LzOlJgbGWQL2c6ZNoy7qRUs+1ELfIxcxndtrQ1ZXQkUzWk0W7IWviiyzy74WqCStC6mzLBq1GUrGSahdXrqtJUm4YdOLMdplnVGCB5UgreLa52xLTYLa9pmxySTltvwWHpXlSsb+r+iJJeKxvaQovs/fm8N+7crE8lEkXega9DD928DieHbHmztfj9i9tXkHVXiamVpICYWjtmXldsJjL1nAoPs7k8O9G7+2oi3+gnkfu1ZKe+vGNwIrEM/C+uK7Mk7c/r7gCg8NFndgE6AS36ZQm2dk1vrD9wop3M4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t2oDy2zbWADk+BSGyulex9WOgTCQhhD3BQhwf4C3k4M=;
 b=cy06mjR6JuVIALzh2v7220wbq5g68+fBgq6eyRrg2ef59lwev+9libSLKMuRkLj3b1Px1JGQU8inivqgRGTO3IzBRWDB4LvzNC3FlK/I7h4E+apMH5gOLTYEJ2KSnGuW7A0W+rGj+GGa9MFQn5wcGg/UnjVbdIsUCVpXuhKuCuo=
Received: from SJ0PR03CA0164.namprd03.prod.outlook.com (2603:10b6:a03:338::19)
 by LV8PR12MB9261.namprd12.prod.outlook.com (2603:10b6:408:1ed::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:08:10 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:a03:338:cafe::5f) by SJ0PR03CA0164.outlook.office365.com
 (2603:10b6:a03:338::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Wed, 9
 Dec 2026 19:08:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:06 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:02 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:07:57 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 04/52] drm/amd/display: Use scnprintf() in dcc_en_bits_read()
Date: Wed, 9 Dec 2026 14:03:52 -0500
Message-ID: <20261209190716.1867917-5-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|LV8PR12MB9261:EE_
X-MS-Office365-Filtering-Correlation-Id: e5d56de6-37f0-4716-5b39-08df5627c214
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: YDoz7pzYOI3+oA5CYI4vtUuV5mvVD1s5pfizUnjIHYU8ywXGAs1ToRxVjYT4BS9zBycMA2gBknVoP+EVpyTN3GQq0GRAeNyqfthOdFtUuNng+Gyz3Yd5+yBJK9+DdsZhxvV/FTepcxdLDAtRKhvuFtZpTXu57d06kBTaFd2vdzz3ftHeZL4Cq6F3Ni61gwf3rNU8a/G9F7kgJPtr2cfWv+7Bu24C/6LbVlLNkuJPj4rhSh6hPDfE+3O2wVIL0NQp+itndOrnB4DCHNKzdtzJrT8N7dqcb1JLHEwiQi2OQjYuBbzABh5XMJUhzxdpmp3J6uhJ9EEuh/+3GmKod/z4gbQwxroxhFfBbiJe8gZ7VZ69UDBi/hn3IFH9vA7as1mmRR3RN3omtnS50XgTHlngydw9c5hzVwynPea5NREc8X9jFWK8bqBRh/l5OHLyqXZ5QYvAC4RoT3NH77XA+BaHKSbdafR20JcZyBHpba3nMrPoUv3qNe6tkGlpSbrXyvOWK4qAkSBxuEk0yuQ5XjZ+sRYlY8mGO1MOjnebeJ+mB9p+sio/sDrveJLQ/neZqeqw1amH1vII1rIdOru7KhS7hvmsqgG5M6MoSeA6qsuk39KoQR4BLVgTy5iDRozAiquNVRQKLQU6nWndp0ZmGdFf68Y4cO/Qix/DLJQ19rTtK/mU23xZ6/tCON/Trm4J8ad51dyG3vVHLCFIBjkOGHGZXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1V1C5/1YjjenYppD6J/pvGka6mGHNOh2fAKBmvYnSmE8Bnc8UjcW27TVC9sCCh08cV9eyQYfBmFDcW6YKT/HabMdFZ2OsQNctLyz/O0YheucN48WPaTBW/It7NjWrQAqz25LI/DBudp6t0cG6UUeZH0LJoD15djT5k29dDzuzjjam3DgvwDKzIlobq2VwHZ29WUc9+GK0nlFjCEf3qkdFqLsFYXesVIJfBJ7Zi992WEXhXSKrppwXncnW730nADWZN3C0HjkwwC8KzuLKt28oMY6W2CDUFMOHn3o8bqcEi0A+SKtudMmUsE/ED8CHsApTOFIO6VCtgWjQjL+cK+jVP1IuDK7HSddYySAqcMH3FPWGc96aFMak+oo7PNdlentiiQX38O6m7AdGVF3Zf8GOe6z1cuaSr6l5/bm/Cay/4QrsWlAxnnr5N9wsWs9tXvZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:06.8922 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5d56de6-37f0-4716-5b39-08df5627c214
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9261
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
dcc_en_bits_read() adds the return value of snprintf() to a running
offset. snprintf() returns the length it would have written, so once
rd_buf is full, offset passes rd_buf_size, rd_buf + offset points past
the allocation and rd_buf_size - offset wraps. With at most MAX_PIPES
pipes the output peaks at 18 of 32 bytes, so this is latent.

[how]
Use scnprintf(), which returns at most size - 1, as
dp_link_settings_read() in this file already does. The output is
unchanged.

Found by CodeQL (cpp/overflowing-snprintf, CERT-C ERR33-C, INT32-C and
INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 0cbcffad0a2d..3769863d4b81 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -4666,8 +4666,8 @@ static ssize_t dcc_en_bits_read(
 	}
 
 	for (i = 0; i < num_pipes; i++)
-		offset += snprintf(rd_buf + offset, rd_buf_size - offset,
-				   "%d  ", dcc_en_bits[i]);
+		offset += scnprintf(rd_buf + offset, rd_buf_size - offset,
+				    "%d  ", dcc_en_bits[i]);
 	rd_buf[strlen(rd_buf)] = '\n';
 
 	kfree(dcc_en_bits);
-- 
2.43.0

