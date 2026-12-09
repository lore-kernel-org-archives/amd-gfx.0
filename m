Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13039606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m52eqX1k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9474E112599;
	Wed,  9 Dec 2026 19:09:28 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013010.outbound.protection.outlook.com
 [40.93.196.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E11911259A
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EG4343J49NqFpzqMPuwCYMtYwbL1+uNqBJHQ4g5iUuG20ZzeEJSZ7Xn98B/41c2ttiyo6aifqg5tZQpEFdcv0028FEoXy5Ka4XOqvTlwXDtPQlo0oKZ5OwZR5yFZzY7NLqh9bLtAdsS9nykwrCooGso3G3UDX4vdTFnxEpawzgWBK4eSpdqb9Yf24zOO2qgbXa5bHl8R7/Zkfeb/N7KJEcmwPP3Xb2rQkSivzuxWFdR6YmoQ+T94gxWGf/ocwCEQI777LacYUnypsA5saF6s9Up7Z/s4Ya44c0GZIldEH30QtuIdr3eOOa7Opcbp3ZTq8jV9qMbaSNkwwrxWQMD8Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yLVrVQO2TlOQoQhVQ1bseuk0fHCJXiAcpXjl/cgoS/s=;
 b=VwWW0MUlhY6jEcnvd/V8Ko8b/+9sf5tenotfO4yESoQAAW4jaEOomOMEvPjZ6YqgumNfI2uLNilPYg1LFUatQRhg7EnLQBmjH1WuCEmH9YsF7ueDEWWmMf+GIIRW/RA1L1WpfWJcaWTUCOQUQlBxzTUDw2G8dm0n1Y3jq6ELlP7TuoR7kiW6YIKygENvKPxclIJq9qfoJRxw6+6Xz0Z+dXOd4ruejy7Rb2sA0sXnOQX3+xigp0sn+hCu4uMT34Gtk17/RcnVjQo7GpLlqmAnHMdOYJSzU+i7yWxdKnGABsNiUcTKR+t08vQQymKYih64AIcSumYTfnYo7OKqxYwVQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yLVrVQO2TlOQoQhVQ1bseuk0fHCJXiAcpXjl/cgoS/s=;
 b=m52eqX1kivXNJex+VzTgKs4aGoYUFxXIpOaVemA8JlJ1g0lIsYl5BUglT80LlHtnBBwUK4P4PH9vM1W/iqrK4yxjOWDz/P0s7h7Nl53O0utHCOtK5S7Pwu1GkOLysTr5iPho0WAn8JgH5DLj2fWW9xF+j4JWO8JI4LnSGiE8i4w=
Received: from MW4PR04CA0311.namprd04.prod.outlook.com (2603:10b6:303:82::16)
 by LV9PR12MB9782.namprd12.prod.outlook.com (2603:10b6:408:2f2::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:15 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::9c) by MW4PR04CA0311.outlook.office365.com
 (2603:10b6:303:82::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:14 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:12 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:06 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 16/52] drm/amd/display: Skip the EDID test response when no
 EDID was read
Date: Wed, 9 Dec 2026 14:04:04 -0500
Message-ID: <20261209190716.1867917-17-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|LV9PR12MB9782:EE_
X-MS-Office365-Filtering-Correlation-Id: bd6d5742-83d3-402f-13a3-08df5627ea54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: DWXdF57UYRX5brL146bJDejx672j1SleOFvhkFqEV8t4MZKMwzEA2x9NX3eIh1LZq8gYjFzhj7MN51p3fh+dKaK8K+AUYoaouIkqnf5XIWcxlcKnhx/mdzkiooGZp+w/jAK2OhiQ1M3EVen/S57jYT6AQieLx6qPvIbZeS9wFlE4WZdWZKQP86jgS4e7KRK6+3Cs/uwPpIerR72mh2x+P83B8uKCm8CM1x0zOPrzI5bZN9OQvHEQHe72ZEdft19fU/XjbPq5SJqlpJICf1nWyGjYbsJOQPeVCxTYHKKL3xNsjnjdnDQ6007y+8kevOSJAgAcnqd1XK02pPl0KJeqaAGFk3hG2GvOYGAfTHUsCsvGSobQcytd62dtlr9bW+UsSbcdHAaosILGQszYrs1ksnfclMb+XWqbb7DLhgp6U9zW7XdLzQpm7DcN0AukdmJg+535B/qIyhMo0Ewv+TS4pmN9sc5m1aGma5P0rT6N3dZLvvnPz4Moo/lXCluqD3r+Y38wm1JjbBE3+oIP0kh4SHXIuPG9xkPOK+QJ/gKqaoyjWtVXMCEkZfOV2S8obwrf2LADCyanB3ADhu/BotlMbIRlITAhW4J4KAMknatQrDew6JxUxLHJmgZjWsuIRaVfLM2wzf9mmMW2EpaPq3Xpq9fZe0RwQNYU4qpfsmKlgApFeDx0bd42EWkqPzT/xtE7/HrRI4Ah8Wbv06KAwTrOHg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hjmyN8RIodRIehu6Z3KGG4wybKsFqgm7W85BVrUF4mJq9KlSauMEG0t0PuqtjBvQnXnuuGd5OcpcxfI5Crja6agayhWXmCGBNJghd1x6MZJhV73NT+DW8Eekeg3gpAGzcI2o22uMJL0AkcqK3tFO3ODhgGjLTzmCw+SswU7g6bQ2P0QM+tVZI6DLq+pZdnWAQKX3IcCWQx6z02sPsCEgjWTanSBv53uTZa+F6lliIPzbtjOzAadzvw+YU7iTuCe9fSx4mY/0Fis/tKq6rirxhHXTulDlB5ryGtDvJkZOkSHqhaW45Il9y2oHMrnQAj+BRAbV6jP6vHZDOrLCQMgUEXDdVABtly6WQHIkjvB2n1I/qt4gkaQKhtZWZclPW4yVZIcCPUW5Ft28Wqt8lVF42Vs/OnP+wY8ap/hgdns4AFDTUHZh7IpEfkrzeCGtfqhG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:14.3894 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd6d5742-83d3-402f-13a3-08df5627ea54
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9782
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
When a DP sink requests the EDID read test,
dm_helpers_read_local_edid() writes raw_edid[dc_edid.length - 1] to
DP_TEST_EDID_CHECKSUM. If every EDID read fails without edid_corrupt
set, length is still 0, the index wraps to 0xffffffff, and a byte
about 4 GiB past raw_edid is sent to the sink.

[how]
Skip the test response when no EDID was read, rather than report a
checksum that was never written.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 3671d52023e5..0778ca56eec1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -1406,6 +1406,7 @@ enum dc_edid_status dm_helpers_read_local_edid(
 	if (link->aux_mode) {
 		union test_request test_request = {0};
 		union test_response test_response = {0};
+		uint32_t edid_len = sink->dc_edid.length;
 
 		dm_helpers_dp_read_dpcd(ctx,
 					link,
@@ -1413,7 +1414,7 @@ enum dc_edid_status dm_helpers_read_local_edid(
 					&test_request.raw,
 					sizeof(union test_request));
 
-		if (!test_request.bits.EDID_READ)
+		if (!test_request.bits.EDID_READ || !edid_len)
 			return edid_status;
 
 		test_response.bits.EDID_CHECKSUM_WRITE = 1;
@@ -1421,7 +1422,7 @@ enum dc_edid_status dm_helpers_read_local_edid(
 		dm_helpers_dp_write_dpcd(ctx,
 					link,
 					DP_TEST_EDID_CHECKSUM,
-					&sink->dc_edid.raw_edid[sink->dc_edid.length-1],
+					&sink->dc_edid.raw_edid[edid_len - 1],
 					1);
 
 		dm_helpers_dp_write_dpcd(ctx,
-- 
2.43.0

