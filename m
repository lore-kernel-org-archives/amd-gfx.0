Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D998606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gAWX/kvZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A961210EC8E;
	Mon, 14 Dec 2026 20:42:01 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012071.outbound.protection.outlook.com [40.107.209.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B45B310FA57
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:41:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xkHUqAOpjQkehPOmkq/EpYi+zIiJO9uf8FV3sp9G4CZxPz5RzPUQtDJAFDqf2TyMIiNXUROaqpXDvR+ts1/t66Huc+ItaRVOaq7xTz6NrbkM6rW98u6eCoLBUAO2NaeX6kGMKOyCDNlAip+Iji7mCWpsCAxU+YYEwuvVy6rxH83LLGg99LSQHEmIQevmc/UPywg5Qiuatu2cq/6Iyjx/JvScbDEtQcfhhkkWo2SBjwNu4S6LVhvagpMmGen2oCGmv6sYskEvwpUMJB8D6EJIyXACpWUEUoqp03fqBgKh7RxsPCrGVegu6hOwP4ftLDIywyD84lURBVswypyJiQ4JfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yTljGA/E3G+o1AZs70l7CEZt82OK37ja3w59pWGcYtQ=;
 b=DoOV0bNgoXFKFNkFDKO9j8JA04aNzfznE+5tp4k/qpN3/ns2lC4O8Cyt6zokgZHGMT69BP1YeE1QKrOB+DNc6bQfuWA8QDh09krt0/w9ITQustkCVhG6IISAtCFUecYwkKmgFC0L3SwJQAfG4hUCMiWpdOKY7esN5J7+QMRsCo/yRiUJxMtvJY9TZD6ssPmoh40XKRJPAIKQ9w9KXwRlT18fyQS2KG0qLsdUswAXvzRE9D5y3CqBkLQBUf/VDdRRm/4PeamkUwDflbZE8v8G34ExK42ahHLv8g0kAlenl6jhBjTCewyBSXSiPN4PpGKTTBeQvsysUhSUxoLphxn9iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yTljGA/E3G+o1AZs70l7CEZt82OK37ja3w59pWGcYtQ=;
 b=gAWX/kvZNRYEy1ZOoGERyuAzomerLKrgAt0AvBoDX8aj3ggQd7vgwnz0O/4p8UFBADFJoRnOMGdrHRsH/6Lcx18SzHchbmqtsyvJhf948EV+GTie/v4FwQ2x3rBdEB6uxRFyhGkHnTaUy9cn/abBCa91gR0JmHUc8ov0NinsJeI=
Received: from CH0PR03CA0349.namprd03.prod.outlook.com (2603:10b6:610:11a::33)
 by SA5PPFE494AA682.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8e7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 20:41:51 +0000
Received: from BN7PEPF000000A7.namprd05.prod.outlook.com
 (2603:10b6:610:11a:cafe::66) by CH0PR03CA0349.outlook.office365.com
 (2603:10b6:610:11a::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 20:41:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN7PEPF000000A7.mail.protection.outlook.com (10.167.245.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 20:41:51 +0000
Received: from yinjiyao-dev24.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 14:41:50 -0600
From: Yinjie Yao <yinjie.yao@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>, Yinjie Yao
 <yinjie.yao@amd.com>, <stable@vger.kernel.org>, Ruijing Dong
 <ruijing.dong@amd.com>
Subject: [PATCH v2] drm/amdgpu: clear ring backup pointer on init failure
Date: Mon, 14 Dec 2026 15:41:01 -0500
Message-ID: <20261214204101.3075607-1-yinjie.yao@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A7:EE_|SA5PPFE494AA682:EE_
X-MS-Office365-Filtering-Correlation-Id: 40963eea-a609-4ae1-c042-08df5a22ae7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|10067099003|11063799006|56012099006|261009223027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|18002099003;
X-Microsoft-Antispam-Message-Info: /ur17faKRR6APrqoj+Az5zcXKgyQkIV90meIUpNd1CTfetkvcLg6Z6rI7ykfc5M4k3f8DNTinxJD7ALiytZ0kV0qkow6ZeryuSMYzWHWFh9vY390av05Mw0lsb7wPD05sB5oEksAMVBnmr/emoG88vgmBKV5CIELehnr6+kWFHbGATKz85psDxpbHYB1c9ploUBeZBe3eV6R5hzbWs0a18KVzHa/HGC66gRhqG+dFNK/I6OntO9ki4iYn53xjUXw973sOuKxww6YOhEE2vjFs4q1LTg0OCFTCOi5E/BdakeZsimV31Eo3zsA/lpEwtz6ORdEYf7heUyQKAV4rLkamfxsfV73uGQ0fAk+UIUMmwOtfPaNeOma6LLK73/DhjnvYPLBjsOSYOEzIMHavbwN7BA3Vi+0pkJNwI3yRo7bDZd6L0NuP2zKKqT9AcAJIfeXUSAx91nkkWQrQHdh4Zs7XdQQA9JbQeGQR1qe2o0rlIWbazpCzuFOVhLdKPRvcp5nb/GHFv+7z3GpHSrZU3xDITXq5vQO34mO4IGgUypm42sypTqkSeVbQW5W7/wa7DuocOyWjGkT1uohksRjRJbAaUXvb9+nj5oCkfNboSHyPZFhU+OaMOlKGF4DWUQEmTGwQ2nuWs16KT7y5aacDAH918DxEhbwL55+au95J0dPebncK6F1a5yP5NRsJXlu7PI01lq8W1TumfmgTJzbRt93PA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(10067099003)(11063799006)(56012099006)(261009223027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sDf9KlTqEZMdVVtOfgvNtwm2GW+b5JAyoUDeFESAUQlANork4+Jf/6VWHGj3cMrbxUPOIcES8q/bg6mmKskWAIU7Qbd8QjjGmihrUWaqbPTlduGs3AGv9hQgIm6h/55RX5Ai7U7ZzjmqSFrbI30DR46Zpv9ZeX0GX196poOs1gsppTAgKafDV4na+M2RGwHYdyqxSfq0D+p7ixAcfezL53+E3SFb0BEPBN0bfkPgRac+FUwU80vgwt1xhDKU2XtVzpXk2w+UkW1zHo1AcpRIf9f5tnoyGmm/x3dir6+4Nk6sqDzrzjEVxEKtN638f+JpbuNpLjsXpo1zJe5U68j2E1MaKpGL1sDArYQpTBs9Wod9CqkHyTgNRMmy4xhcLk3o82S4TlMk2ngKgdUF3/ynfGuqgIlS2vGXSoeZlfMayU7nuHHDgHwq7btgFseRYfYX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:41:51.2407 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40963eea-a609-4ae1-c042-08df5a22ae7e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFE494AA682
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_ring_init() frees ring->ring_backup on error but leaves
the pointer set. Clear it so a subsequent amdgpu_ring_fini()
call during error cleanup cannot free the same allocation again.

Fixes: 77cc0da39c7c ("drm/amdgpu: track ring state associated with a fence")
Cc: stable@vger.kernel.org
Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
Reviewed-by: Ruijing Dong <ruijing.dong@amd.com>
---
v2: Add Cc: stable@vger.kernel.org

 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 411c74802d20..e5ecf0c0d538 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -356,6 +356,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 		if (r) {
 			dev_err(adev->dev, "(%d) ring create failed\n", r);
 			kvfree(ring->ring_backup);
+			ring->ring_backup = NULL;
 			return r;
 		}
 		amdgpu_ring_clear_ring(ring);
-- 
2.53.0

