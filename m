Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6677606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3MElMpqo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B99B10FCC6;
	Tue,  1 Dec 2026 20:26:44 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013032.outbound.protection.outlook.com
 [40.93.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 092C110FCCF
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=USn4eeaCD0tOgapnKxPJJbGUVyDZO4jcNYEavkgjnDeIGJRot0hkUds9GzDWF5oNlr/2ffkFx/ZsM46eG6BJ6M2s2foNW+f3A0riKvGUcog0KtB+hqhW5HR0i/AJSZNluYmHIs/fcjiVAd6NOM2y7pYxrHaotsm+lbvMwIg/VTNGBqHlyjb1MajTd5yk1Pkg8UFYzgLAj5/lnp4TnMAKXJ4uV2EjmGXJTT9GhthuSd51c3hsPU2flJDsYo4xlWg8dxEgmWJ34/LON7vm/qc351KRzV9jUiHITJQYqFcWIECFN0CO/uDqWocSdaavipKsVDrHT+fVkJ2pOj6Le3j1OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hi+VZ1yyscSAclOBypxnmLCi63UqIKxBEZLLgIYiu4o=;
 b=GLpt6J4Od72LGQ6Pxcbmb/syLGpSgHkyOFez37c08+vpyHOLy3Akg1CtS692vQdg4Yegqj97pBSD5GFH7wv2XbslgO6oC5IfbTa7UZkJMxb20w1dVI3/HQsYoGHerIDJ/DAuGdZrGz/v791UTNLmwqc/9FnynLlHvDYVnk7Ld1kBTKtTggH1X3BIEcLYfTpFcjAj5mQF1bgRD3u4PTpmXiK/KwKoS+mmnNWRdsTfWBFmjS9B/mt2VBDrHb1T6dm015LwpPfxmDvkJfNT54He54vrAJ3SVSK52lt4yL6JRkd6d6p3S5t2wqyx0/+5Aj6E7d4UEdVk22QzjWfkD1zc0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hi+VZ1yyscSAclOBypxnmLCi63UqIKxBEZLLgIYiu4o=;
 b=3MElMpqoCuANveNDweK2sY36NP24dYUrrVVCNoQ7eh+yrI1KLn1HNxlXN1M35hg8GU2+jXXwO7kCDjbAAu+0jvbuG9EeuRENkxOXqk7ixDrgCY4G8k88jd7iVySnovF16SXuCELUQeYvvE5VodtQivntroxiEgC9YeBs9IbVppU=
Received: from DS1PR06CA0028.namprd06.prod.outlook.com (2603:10b6:8:23e::8) by
 LV8PR12MB9184.namprd12.prod.outlook.com (2603:10b6:408:18f::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 20:26:29 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::70) by DS1PR06CA0028.outlook.office365.com
 (2603:10b6:8:23e::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:29 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:23 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 05/30] drm/amd/display: copy only the status byte on a DMUB
 AUX write status retry
Date: Tue, 1 Dec 2026 15:22:39 -0500
Message-ID: <20261201202451.463794-7-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|LV8PR12MB9184:EE_
X-MS-Office365-Filtering-Correlation-Id: 21559e29-1c1a-43b6-4df5-08df4fe9617e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261026140227099003|261021130227099003|261021123027099003|261021135927099003|261021133027099003|261102123227099003|261026135527099003|261021121427099003|261026121527099003|261026130827099003|261028144727099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 0TiQdBHIupFxpeo9oOJKiEEzSLzPn4uy9hH2Hv+QXWyIa4gnN8mbyWfCOPih47QF0FrOkhGAMQo/WDC+HjxuXl++h2d/kCz3O8PYCi66kxYbgf7kUMyJ+7Tl3Qn+qVhtjBLmpKa59yw35Yv41HU1qZ3pbjXeuf/kS5EfWYZwWweSAeMIp2iWpe+Ix5q11HIDrI5b4wAemaMgt5UWEAQoD5AJruFXPjy1mwQNN6SX62A7DEBfcXLqKMZwOScvZ5ljlb3CWM+NgsO8GRUa+Dex9AnwKplvA4pMg7ukmRBbw7tYldKZrQJXRSSMxPQdLCDgL9nfEq7PZVIA21VJYPZfc4glIKUS5xKHLqWI5ps1dIpv0sWsyt0tjvsnVO1JGVK9KuyhrUZNZnzQf4CN4fdNHS14G6GwQy8ouqtOMCPGKdZfX3DjOssQcVEj40Icrv5ppfc9aezrn9S/LYcpq8DtGJDGcou/bCsIR4tb+i7/7oM17U3PrfJeMZWE06KJ6VFrP0o2JHtTc+fKQciH/K9bN1QoBgzmMhH5F4b1wfedAJ1DTrsiB6jJNrhdjY/I2VzF+NsOemxECtetkLTSonArjsJH20DY2+cjEcho5vpPLGnj3G9hT1vHaDJYHTkcnqixC8JQVT/WmKbKBN2pAGFlpVMKT5k+6+WGnVEp3iemdVs=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261021130227099003)(261021123027099003)(261021135927099003)(261021133027099003)(261102123227099003)(261026135527099003)(261021121427099003)(261026121527099003)(261026130827099003)(261028144727099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7g9ngv6U0HGchHeNpb70vk5DrNdCwzUv2M0/4TeXIXm88S2tZSE8WbbMUawo6Q76AzaMcP9krEEBAEnBTDEjJfiUTu28XFMyxTBsIsW/wssImE8zkotR5+WeteiMZ3WU+XU4omm4zXEQ1+cJLOj+xn4xzSo0uz8ADFmdO64UvY70RuePbSPLLbYH2XftufIyjfJ8cztLNk1OrlqtWVDKQ6X6aW2Fh8hckpzCeHIPBAj3jTmOZOex3VrMiv5ZgqTHeGLUpXWXp2ZU551LUTIi/iWZRUhzupLGDy8A6V4q+DqZBPZbsGViVtUQefSnmGQCYXJ5stBkXJJ+knu4mgZiCNROWvaYXxXRtRxOD4RN1AJimu/rK3qUDAZ/Q9fzxJdihFb4tEj3/2isasiIaUbOD2csmV1Hzoj0aKEvizSTIQhKVj7rqwXjWdnGhOUpInIB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:29.1003 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21559e29-1c1a-43b6-4df5-08df4fe9617e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9184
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
On an I2C-over-AUX write status retry, payload->length is 0 and
payload->data still points at the caller's write buffer, which can be
a single byte. amdgpu_dm_process_dmub_aux_transfer_sync() skips the
payload->length clamp on this path, so a reply longer than one byte
writes up to 15 bytes past that buffer. A sink that follows the
DisplayPort specification replies with at most one byte, so this
guards against a non-compliant reply.

[how]
Clamp the write status copy to one byte, and keep the payload->length
clamp for regular transfers.

Found by CodeQL (CERT-C INT31-C).

Fixes: 8cbe3648aa86 ("drm/amd/display: clamp DMUB AUX reply length to payload buffer")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
index bc430116f068..31dbbedf6c93 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -926,9 +926,11 @@ int amdgpu_dm_process_dmub_aux_transfer_sync(
 		 * During a write-status-update retry the caller zeroes
 		 * payload->length while still expecting the partial-write
 		 * status byte in payload->data (see dce_aux_transfer_with_retries),
-		 * so only clamp to payload->length for regular transfers.
+		 * so copy only that byte there.
 		 */
-		if (!payload->write_status_update)
+		if (payload->write_status_update)
+			ret = min_t(uint32_t, ret, 1);
+		else
 			ret = min_t(uint32_t, ret, payload->length);
 
 		memcpy(payload->data, p_notify->aux_reply.data, ret);
-- 
2.56.1

