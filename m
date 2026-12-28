Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1773B606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qYTHDg1/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94C1510EAAA;
	Mon, 28 Dec 2026 02:54:51 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011022.outbound.protection.outlook.com [52.101.52.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFD8F10EB22
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhmKKzckXKixK7ymSb5rXZERTJbCOMPuK6wqajCzeRlw5SyaL1mZFVAear1Mt+uCBfiW6/ffJMa+eK7lsXDZIpw03qRVYbk66uP1ms/ZCU7URx9lySObZkei+K/R8r/H4j3icO/UgtC73FthQGs60Dp9dCPlGXsh2OR2OrtSkV+M228AwojDEhdAcgmbSibIfSEaQbu9Qox285vklvHxpEDXBiaSArrk/pOSZXytmb0q2n3orRmRE/0yJmdSe6dNfiDqnnS6uYj7cxCCUwhr8sTJTbA2lhxkCZIQ83GGceCF5l1LY+LGYV8Klp5gkgeaaQDV3lrJYQS5o+NKhYHpjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X/VtmpkxXN/aKfNy+krh5qdJoDWRZkdF1C5g80kB7rE=;
 b=loXpiCLEQRO5GCkAO/bgoNGIkC3AxyWhbGl/0rl9ygQ8l3TSFH56JXJAKRUYutTUC4i9EvINruXYLZRz5qTlwOZ1w0Sl8u6aT7BBmuvpYbW3YaLdrqo8inQyH1Lc1H/4bcDgCNgWwOHr34oYM3PY5hyWmBx2nqTi9bGkhHP549BAw0+NuGVhmq1OtvTGPRptYe/MIxrnb7kLN3CwAumMYaIz84h1N/XByXRJ5QWyHtdfmqoRaBK1LXUI8OYhxW+YnjKrQaeQJBdjvdxqk+kwYcIGpC29RmhXW0g8jxTlHLSw0T5m46IYCbkcM4bfD6VVi2PbZzuNoZL7ffkVbvQf9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X/VtmpkxXN/aKfNy+krh5qdJoDWRZkdF1C5g80kB7rE=;
 b=qYTHDg1/WsdGTZdVYx/BGvHOjAR79S4xnrADWqNkgYsu24HwxHHO6UGHRhBMMOqV250DBF/0h5amj87EU6ydq8w0RmBj9hup6IUSPq2reIiMOevN0SQHAXWjCPHY+gZUwLLwht0pLXmgIDXwWJXXnt+aCXi2FYP1d5E+sowsxA0=
Received: from SJ0PR03CA0272.namprd03.prod.outlook.com (2603:10b6:a03:39e::7)
 by LV0PR12MB052657.namprd12.prod.outlook.com (2603:10b6:408:60a::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:54:40 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:a03:39e:cafe::d) by SJ0PR03CA0272.outlook.office365.com
 (2603:10b6:a03:39e::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:54:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:54:39 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:54:37 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 38/38] drm/amd/ras: Complete the GFX ACA types on ACA v5
Date: Mon, 28 Dec 2026 10:51:36 +0800
Message-ID: <20261228025136.2488454-38-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|LV0PR12MB052657:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b5b4ca9-2b3d-427c-ce84-08df648dea64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: LimsrMT7aJQDQrSHQFMSe+GU3TO0ZpLqR5WQcQT92/ltcgDJ99ZDPzYvHkQu60v3VGvEJ8xbP6P0kV3pHgue6n/NOnNrKFjpj/K3dt+N9n2ak9kZN8z4vESu4kSpCcwKdEvEvpSUnfN4nzf+yN0BPkMZFU+KuPmmRm7BJAATl+mHde+zA0J9+g+cft314LYHCPiS+nb3OciyZoPQSZy8i3OglF1urgzanJTw2Gj5BJpCidJnvFDDa/vdyis29uDkP6iY2mdpe+MwtMMEDKJwuEzgTlSmLByOMr2qp4xRZx9rw1mqbv5X/JCdGqbNHIpyuaVnhacaPV3Db8dMVQpkFzgqDKHPJlHrKS0pPm9DBQ65BgoPtZxwNRAgwfhUuNQUQ2ABoCm5i5fY9SYDY79DaSRy0IpxxQhMOdEsYqpC9d1a7fNYNRgSaL8pUDVDX68BrQweH7jo5suggGwi37qIKiauinoSc5KZKZc9gI3JjFYHJSKznvTosFp1wnAdrvHorA0LabAQbu6VArarnrvzCipmtSGjVOHvwXomOKhLxbXWaGlFA5srVVqUmxVFBsWXMJRkli/Nv28aUGVWrFoUf9ZSDJgBMySObpZygB8/xgGm7IdbwUr1SjG5PI3s80HPPOf/oxFd3/2sP9IXri5NAKwSlm6eO1G/ciXingo8M2EmSmNrEcKxNh5fdOq9pL9g+zFnPTOVppuAqzRbCQo4Gg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6V82GNKfoC17hraMPZoalBiU7j6j2WadDJvq+qRvyEcTlhMomojFbIQdjMi9sJqILAA+vKReB8crOAl+xl4Z/KfDIOQBBvb12M8B2DpI5XMVf07db44kODnWO9HaNEb0fayL/HgdAP7yVacWz/K9tDpiXIvCsnRCdI/irCmC3NFWRnA9mtj3Qoc2km664BJht+1/yYvkI5GmPcRe2hjW234n+CaGZANZna6UI5s5BydQ+VfOqq29MNPDQ9mKV19f2noZe84GWG+wyty6FUQ2cZNRJqntrSVca3iuwxwkcM6SkvK6+8Oy/IuP4A2dg7xZNJg9KbnnAvnpcOfrdJb6r12kYZus0rTKR8pjIo6sZ68PSAKgSDEzq+5C3KWKn7vlh7kzbj7ji542w8SdQDGjys/s7fhSR7WX9NoXOw5zXm46qOSjOn/j04qCTIy/dN9T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:54:39.4158 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b5b4ca9-2b3d-427c-ce84-08df648dea64
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB052657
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Stanley.Yang" <Stanley.Yang@amd.com>

Add missed GFX_AID aca type (GL2C_1 0x2) and GFX_XCD aca type (CH 0x15,
GCR 0x16, GLARB 0x17).

Signed-off-by: Stanley.Yang <Stanley.Yang@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/aca_v5_0.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
index 5deb258c4119..eabc2f4ef90a 100644
--- a/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/aca_v5_0.c
@@ -50,10 +50,11 @@ struct ras_aca_hwip_v5 {
 static const u32 smu_aca_types[] = {0x01};
 static const u32 pcs_xgmi_aca_types[] = {0x00};
 static const u32 umc_aca_types[] = {0x00};
-static const u32 gfx_aid_aca_types[] = {0x00, 0x01};
+static const u32 gfx_aid_aca_types[] = {0x00, 0x01, 0x02};
 static const u32 gfx_xcd_aca_types[] = {
 	0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09,
 	0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10, 0x12, 0x13, 0x14,
+	0x15, 0x16, 0x17,
 };
 static const u32 gfx_sdma_aca_types[] = {0x11};
 static const u32 sdma_aca_types[] =   {0x00};
-- 
2.43.0

