Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BA0606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MiufqHW/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1EDD11259A;
	Wed,  9 Dec 2026 19:09:40 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011050.outbound.protection.outlook.com [52.101.57.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14C8011259A
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L59b1yP0cPzsykEuRJSM55S6ZhOO/m8IEDFqEAUwXudlwWKglZsnLkt/46sCMCVkrJBSRVaae54/5QQ6YGuZeFUJJcBi7Dm/QO4TCaGaUR2YPCToOOSmevZz3naNyJeEiDvzOIuPW93rC2DEV4uHguQhXNGWllVPno+2iZVU0okgKMoyYQLYYutNKdcbhEbZdhfJ6RZR5tk1YyNGj4TjMni3u/snYn9Lmeu9nTu1L0rjm2FUgIqDXXHpLmoz7lRl7L1GwAGmVTo6zTlKz9ovJYAsfudsOmYms0JYEP1ZpDrj552N7XgVVe9VrfkVjCL0sOGDNf7wdosoJ7j00HvV1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HCiJSpMyuObOLNloS42O/DCVUbLFOM0w0x7o7R75VPc=;
 b=kGTMo+HOYbvBgfcB43QXCNS93oN7PDtnbmzIAyrxm8+j9wCOUF31BwDq9zo1iKKaw3eNWG7bZUT6oiVtQ9HwAvJP/yd4NCisX7vN6DYAquyzBkJGxuujfn0BoL0LoleOFLOSlVeCoM1hj6I86ITHRgxIKAG8RplQjkDh8Yk2+kpTSEGlp5njbsQMidWwMvvUEhQJNaFRQwtFWaRRVBx0s82fW0fK5ejSgOs4Bfjxbm52n5Re3+M9JQo2aXIscG3qcqhJG4IwJVvJBaFtF4hmnVYyNKjLpWk8rHrRd31+dmXv+CGkqScKJD9Zh92MjEm+Ldp049IyM16+WHFNjLgTyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HCiJSpMyuObOLNloS42O/DCVUbLFOM0w0x7o7R75VPc=;
 b=MiufqHW/4X5Gmhm3k9iq1MgK11F4HuTdXOn7UgVIlSoKgKc1aOAV3nShTifeoH4oJPzfPdch3O+spYeDIc7yTw4JJe984+nX8aUY44etl8JL0Z/HpVPyXMpXg1rdBn7mBUBSTe4fd9nR6A1X93QX7QDdD5WdQ1W0D03sJFyiAAc=
Received: from PH7P220CA0167.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::9)
 by CY8PR12MB7121.namprd12.prod.outlook.com (2603:10b6:930:62::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:09:28 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::6) by PH7P220CA0167.outlook.office365.com
 (2603:10b6:510:33b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:28 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:25 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:25 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:24 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, "ChunTao (Chun-Tao) Tso" <chuntao.tso@amd.com>, Robin
 Chen <robin.chen@amd.com>
Subject: [PATCH 20/52] drm/amd/display: Set Replay frame skip enable DPCD per
 support
Date: Wed, 9 Dec 2026 14:04:08 -0500
Message-ID: <20261209190716.1867917-21-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|CY8PR12MB7121:EE_
X-MS-Office365-Filtering-Correlation-Id: 6717499d-c00e-48cc-2791-08df5627f2ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|82310400026|1800799024|10067099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261026121527099003|261009223027099003|56012099006|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 6/7A0ZSzV9WDtP7EVjEO3+2QxV5cdQM+E6FbjUZsY7dDVdT4E2D3vgnYbZ3fI3EOqoC2jpEcgHZ2TW70TZQPonR0pcR5/rG/0CJc99JPyxpS9Upa+4ZVKz+9j9Fk3y4vRgJVugIbhys3ioovawMLgMEwfFDqNEVVORllCRqSKhkWZKnOI/8M3aiNPFKz7VDHNPRADV5lbyRltaaehntVHHSkF4o/5jcDHTchol8AlujCHyOM0nOmbpriEhLia8oqq9xxo+/3VK34ebeIqDIGl7CRN3Os1b5+GBaWjQef5LJaRqCql51R2FZ9XUzGFdEO3XLuZZXgZkZaYvzImZSqgGJmvdlHzG+Nu59B4gSeJXzKLXJ2vX7G1sj7lFcxs4+J4dDv6ACYZ1lIfGMtKfHrlaUJKiT7m2oHZ0BuJk1ynnsbpMC+SAJQO/r6luR3ozwi7dx6m0w18gYpiuqf8HFHs6IzAjFwJNdp3Q6FhqCDzOjf3V+YEW8IDdIoZfFfMBKzo6SAgT8Z9/Qd7rgvPrBu8uE0EWSt7OmqtkxwjipMNJvKm36CYiEd3x0n1+vlIRZe7DO/EgluZhMB5KWwwYpwCRv1SU5EdbZkkjEONgQ37doRbc+xk4UXPertWGIGUwtGnNMXXGgHZVsDfHEbVWzacst2znvwIoAuhYWpqbiL4LUkLRMYmjmojYMET4lwZhcI83Grlh02+57JGLYaQUwUBw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(82310400026)(1800799024)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261009223027099003)(56012099006)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CfitLSOYs+5KZ3T6v1v0ke3Jet4pjvfEY9NDbrp9zNYeebJ8Mo2mcCUf2SpTgzVOzmw8I8TFT5jl7jChKxc9VSZq+odTHwOIDSKgbV2AbPx83DOUf/pgtJOH2z6JklnVfwVzAVeRrYo7bRrIQm9HSVXxOnSFbbJixZCZ/L4ffS4fLjjqAI3NONB8sx4Qp5WLh5YYS4njAzqoJV3fUqy2jKmNCc5NZMYMvr3x+qcZsv/ZJF1ac2QAV7NwtFvgYET5nvtU4w5smfgiEFVeuxhtNrQxl/xQNX1K2hlfWDbPz3Da3hOiok2tTnoJvP7qbRp9HQajzqHVY4Nu9XpdfKq/xwuCyIgrVrU2JEQ4W81srV0eP053NtT1nWyidxo+SrTySdJFhbPIYfWcR+V92scKr7B3EdGAF5zmFU+wz6jQSWHOEkuuLJcrhXz/D0nz5ncJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:28.4263 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6717499d-c00e-48cc-2791-08df5627f2ad
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7121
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

From: "ChunTao (Chun-Tao) Tso" <chuntao.tso@amd.com>

why:
edp_setup_freesync_replay() always set DPCD 0x37B bit 5 (Source enable
Frame Skipping Mode), even when frame skipping is not supported because
of the ASIC, refresh range, a driver configuration override, or EDID
AMD VSDB. Customers read 0x37B bit 5 to check whether frame skipping is
enabled, so it showed enabled on platforms where it is disabled.

how:
Set FRAME_SKIPPING_ENABLE from replay_settings.config.frame_skip_supported,
as dp_setup_panel_replay() already does for VESA Panel Replay.
Add a per-address DPCD write capture to the link unit test helpers and
tests that check 0x37B bit 5 with frame skipping supported and not
supported.

Cc: Robin Chen <robin.chen@amd.com>
Signed-off-by: ChunTao (Chun-Tao) Tso <chuntao.tso@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../drm/amd/display/dc/link/protocols/link_edp_panel_control.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c
index 3f8063f6f06c..b1858e80b44a 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_edp_panel_control.c
@@ -1063,7 +1063,8 @@ bool edp_setup_freesync_replay(struct dc_link *link, const struct dc_stream_stat
 		replay_config.bits.TIMING_DESYNC_ERROR_VERIFICATION = 0;
 		replay_config.bits.STATE_TRANSITION_ERROR_DETECTION = 1;
 		replay_config.bits.FRAME_SKIPPING_ERROR_DETECTION = 1;
-		replay_config.bits.FRAME_SKIPPING_ENABLE = 1;
+		replay_config.bits.FRAME_SKIPPING_ENABLE =
+			link->replay_settings.config.frame_skip_supported ? 1 : 0;
 		dm_helpers_dp_write_dpcd(link->ctx, link,
 			DP_SINK_PR_ENABLE_AND_CONFIGURATION,
 			(uint8_t *)&(replay_config.raw), sizeof(uint8_t));
-- 
2.43.0

