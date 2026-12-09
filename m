Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7623606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4UtMobFj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 643AF1125A1;
	Wed,  9 Dec 2026 19:10:24 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010037.outbound.protection.outlook.com [52.101.56.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D1D91125A1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=smRC774WMIiLHHI22DE5BJ4NlSGaJD9molZZOtPJLQixGCKXC8QIMVVPv08ztTp3z6Ao26EfANe6hpao23chgCO8Mv5C/1jzFZqP1cowIthyAaxjL8DE0f4eFN7yGnW7e7K550tjSJ6bc+1DRKMhDeyr7bjUN2RpAbmlZuq6sp5uZuT21FZ1q3YmicsjohMipJxlUAL7XNsvhk5myPXiw1duiqbw8muVN6Zoi3tDMauDK9Um6uYL/5ASxUF+0oXVRcgyj6JGQZTZFVqd2WfeAzGihEMGQWz+H4fNC6Nr9u9uJyI0H/XBmXUJJoOOwuDbmEHzgTvNHjSAmokHJ+JC7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yw88vSLzVa7JsibX306IWBRC1m2luOY39UAQNNouU4E=;
 b=uhMjEZwPj34KTX7fqn2dIQAHZ2cOOMRc8hxo7wX+QU+Q7h1ncajdpP662Fh3k1zBk4CZ4b/1wf4ECm65o5rgxbyz506lqBmst98VAYKnY4TiEvnnWr/dF7NYYbjlOZWYMvGuNvYZibPKyV5+AvQGLbStFGpHLik/u2jOeiW/vx1sGuvYkEb8l1ApdzymYzM93qJoBncYrg9tS3T990N0a3kF93RxhpaRry5SNIPGXE9yzDDBTrMhzwM6spCWcWXHcDuJaSyetUQUeuwC7+i2ZgZ9RKlQjOrVG7O7Kj3fnFwkGxHMwRq6WSBcuQ5v5WoakYyw3JXeO4LcEM+TMOujjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yw88vSLzVa7JsibX306IWBRC1m2luOY39UAQNNouU4E=;
 b=4UtMobFjcmwBHmK/Vn0lWIh5F9/TdGpPTjLGyLfHvvTvwFFEl+6JhgCkI6ar+Glk5unnZrfjSA8lWePQYJAMJtaq/rjY/YGJ024rcAo8Cilb/aTclmUAJVlduV3JTsVNa62EOfKmNVOaXhoxpO/rYC8ttL5NWv0thr6ama4Ec0c=
Received: from BYAPR05CA0049.namprd05.prod.outlook.com (2603:10b6:a03:c0::26)
 by PH7PR12MB7966.namprd12.prod.outlook.com (2603:10b6:510:274::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:10:13 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::3f) by BYAPR05CA0049.outlook.office365.com
 (2603:10b6:a03:c0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:10:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:56 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:56 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:50 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 34/52] drm/amd/display: Bound the clock before the HDMI colour
 depth search
Date: Wed, 9 Dec 2026 14:04:22 -0500
Message-ID: <20261209190716.1867917-35-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|PH7PR12MB7966:EE_
X-MS-Office365-Filtering-Correlation-Id: 73ba6a8a-0a24-441e-d005-08df56280d19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: RtTz1omlEHOjK+/9Vq7kuJxnQEJPxJr50rpeNDNc/MRAWcJuDR69TrOZVvJrOZJ/fAzZ+WVokTyDlHv3pD8hgPVNfxYlgwGVqMZsQ+hWRVEQ0S8JcBeAgiF4zk1zNwFvfQNvulap+b3GnkB3r3D+fZxkAjtdxNbILzXTGPu3EB+N/tRr5n9S8EsrJAPrDFmifQeLHaAJVITocG5Vo4LQqD8Gq1NviG7Jz1ZUl2ajt6VBuuYcG8COaOhH0RHHJoEzAuWHy7U2CjGIYDKcPT3f2RVwTa56lyGmRkpwIaCUYL5XUdF+2FCkxPKyFa3QxI3Mq+OcdVbzk5178ZEmaraNJtGvOr1RQ/cz67OC5vp8yJbmxrL37NLJLY9M75BOLWtD/mySBKCwRopQTlsyZpCI3kA6+y7w+U99j5pMTyE9w8SieyPydrnmM/3KTBq+2DuGOZf7qXbsM36rJW7IYk7sK6/WArD7SRKi+V/osw4l82jg2uBsgr/qoVCvwq2k523EBkZRMuTevkqiirYsmou8rRagQ4fnal/ZsafP3TmIO8jwY8TygG7bRzrVLSI/tTxMqOtQLeorxUItZKJycdHDMF4lvaLcTHmzvKQtplAZwhk07KTXJD4AYCfbWiXQQLkXvIESaLQq5yvHeFWAse9h+pSxzX+Dv+DJMrQbXk1lXYQPim7xrzeUFq3kSOQY8m+PWgz8YW4m/zBpmDFOpsk27A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bZWVPYCbm9vtgwAt0MvXLf6F06hlkiChV6oAcqgHqrlvqShhYoOd77OKoyhZWjuqiwCAhFNeI9AQPpjP8x8WJfjX+kola8W96+mx4wU1gOEIMSHy0hwO58WxmOId8BhQMpriextalR7nLkfGkPwNXXSkhRWoaYQcDJJ78+0WUPHQojCx7lRhE/HuZ5kt1rd3GkO4HhZ5sEOPnMMHyNm98dbzHl2nq6Tvx9SBX201lo9Gu+Qtrn4X3wGK9U0aC/gbqs0QpGHnpIyz0hDqNR+9w5rksUVmCXznYq9+vc2DEQu0gAicuUDqQLeDNtet7zql7VnbWjexobFxiARz44WxVzAxjeVZCXk/FCZULX8NElheA4OMuoEUcfBGwHeqMSziCf9gnzhm85ef4vQGNGIcOgdePenrey1Ma6eI35oii4ohke3vqUuFhtHUTjIq+laH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:12.6984 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73ba6a8a-0a24-441e-d005-08df56280d19
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7966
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
adjust_colour_depth_from_display_info() scales the pixel clock in kHz
by up to 48/24 in int. A user-space mode with a clock above about
44.7 GHz overflows the multiplication, and the wrapped value can pass
the sink's maximum clock check and select a colour depth the sink
cannot take.

[how]
Compute the clock in u32 and return false when it is above
INT_MAX / 48, before it is converted to int and scaled. Such a clock
is above the sink's maximum clock at every depth anyway, so the result
is unchanged for any real sink.

Found by CodeQL (CERT-C INT32-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c   | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index d69b12829ff5..6422ff86cf4e 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -845,12 +845,16 @@ STATIC_IFN_KUNIT bool adjust_colour_depth_from_display_info(
 {
 	enum dc_color_depth depth = timing_out->display_color_depth;
 	int normalized_clk;
+	u32 clk;
 
 	do {
-		normalized_clk = timing_out->pix_clk_100hz / 10;
+		clk = timing_out->pix_clk_100hz / 10;
 		/* YCbCr 4:2:0 requires additional adjustment of 1/2 */
 		if (timing_out->pixel_encoding == PIXEL_ENCODING_YCBCR420)
-			normalized_clk /= 2;
+			clk /= 2;
+		if (clk > INT_MAX / 48)
+			return false;
+		normalized_clk = clk;
 		/* Adjusting pix clock following on HDMI spec based on colour depth */
 		switch (depth) {
 		case COLOR_DEPTH_888:
-- 
2.43.0

