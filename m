Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A66C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 08:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L8PYpw86
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 167E310E108;
	Mon, 14 Dec 2026 08:14:41 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010035.outbound.protection.outlook.com [52.101.201.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 484E510E108
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:14:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j3a/pH9ZJcJIC9vv7hdT0GyuDCIIjpJmfsDXnDpZWFSFJErXDgP5aqj44b61v3GuU2ugzzN5YV9doeLcOlfbPU2xfCJcEUNxivnlkkqwAD4Ah4dbD46H2309Am3gHX0vVsVg83iqnA1P6VGh4Fwb2NUz8HXd0MF3TLppioKLp2EG4xYCAX1DbNoaaRL/c7FzUg2nuKPGuHIP8NvBmAXniKK+9cKqZqhCg7df1qc+DQHjtZ517BNduVE9YFvThdxu3UxrSmnkttvpvz+pRystXdSfPCw/g8PkJoNxTF4Ue6Xj8dMZaTL3s2JKTnpVPZlzTHfGRXtlIdCk/guL2fYl9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/8VB2Iq2kgiGBEuLbGea4XB3vtb4g40r/lzBsjFtILg=;
 b=WIU8fjuXbr2+2HY/GFuZntQC917EMX5zx/g5sGGp7VKMaqRqN4o3usmv96aYuZLDeav7eohCoegHmmEJuerPAalIwipF3jA9tu32+H5XhVbsTQFW03D9euDhogNaQpcT4zHnn5Y43cCWTeuo8e6519FkHYHFNQ8TXbJN9L9NF2efR3Hq1iulXAFt2dD6qQByXEjqCyt+oXY4XcU/MEMNYY/O9km4tsuTqo+QqG0tHvbjTe3r9UjnkHiUXLZpeh9zgc151uiFdwWeVKK8ajdGPbZOXQX4MPteGlcbULt/MWwBt7sRwIdAshtL5AIUeCMPBRWfRBHm3XXPrB0ReuVlbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/8VB2Iq2kgiGBEuLbGea4XB3vtb4g40r/lzBsjFtILg=;
 b=L8PYpw86eN9Dag0rXEESmXIJQiFMOgaFsdxAJN57czkQcFDQY1sTLsB+dCDyPR+jGbW+/AAfjPhsoyiZbewYlDrIjJgutUMosNjufg9HqmHZ99RBz703g7RW6as4Zbp9r/L5nyE3RodsY3hEVI4TQyKeC1vIS+xNTrOkLAxl9s4=
Received: from CYZPR20CA0016.namprd20.prod.outlook.com (2603:10b6:930:a2::15)
 by DS4PR12MB9683.namprd12.prod.outlook.com (2603:10b6:8:280::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:14:32 +0000
Received: from MWH0EPF000D8951.namprd05.prod.outlook.com
 (2603:10b6:930:a2:cafe::a9) by CYZPR20CA0016.outlook.office365.com
 (2603:10b6:930:a2::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 08:14:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000D8951.mail.protection.outlook.com (10.167.249.217) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 08:14:31 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 14 Dec 2026 02:14:29 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Yifan1.Zhang@amd.com>, <amd-gfx@lists.freedesktop.org>
CC: <perry.yuan@amd.com>
Subject: [PATCH] drm/amdkfd: check the return value when loading the HIQ MQD
Date: Mon, 14 Dec 2026 16:13:59 +0800
Message-ID: <20261214081359.3946684-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8951:EE_|DS4PR12MB9683:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f530ccb-96b4-4655-7a2b-08df59ba4825
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|261009223027099003|261022105027099003|261021123027099003|261021121427099003|18002099003|56012099006|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Sgw0BOIYgRjXq9AwGlryvaxAcKrTGM/sap3ivVV9xPqBXImfxU64RVmzNh+vXvKVrz6RSDP9/aylEEiwNe2ZTWv4XXtx/Sg2yB2dQydNxuTpbe+kjA9Ap0MIjnlpGqjjNPdKmoaQ5tRXeX1roQphCw1FpnQJOmW0iH4RYq5ecuDDHrMS3+45lfaD4FDVzEC+2kMBFSE0n8A8jg1RV7BPWGr6EMkx3NsmqNvg5tFwtYZznrfrmtGWrvrVSY2yYV9vb33wJgSbOE77LasiQyZqQucVJrtT12So7pawfvj0dv0a6KbjOhs7liZ61x2afngEagsE18nWSv3LdZ3KbkhMX+4xgo334ZtzTDRp/O7gqN+PXTG5WIMaeNJ+ey5E84Jyh81+d0GYiDvLjWGrQF6FRdajWtbUfrjRlzpGgqBHCcJbW8UNRUTiTW+rCwyFTGpq6aZpAwA6j55qf9tp+q8Y3kD/0cEe6cwVRjC2ZReyxsHnsY7D4xd4W/YW9gLq0sFqZYSVcbQ+anWT06PPjcTvATXAleD1fzbHVNI/5CRZN7CXEmL4Aw31zRpN6/JZ54FBmMp7MpXv1oBsrRufCr27kHwB46zItSbBYZRRgxxwRYo9rZP137ApTuZUPLo+GsSgx2EoKQu4PbAEamc/jGehoIlnaqDbMvO3tcJ1Z7wn/6R/zWEIN7CyH668AR2SXix3STQVZgSMgzgW3pE+dLt20w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +lsQSZFi/9Zj8bOF0t7JGAbr0PXWMNmUcEl+hAjNcKM2M3YQkCAbgUgdVgN2JMa2Ji4q5uGfz8eQ7ion5UcgtVn1WbkIxuZrag366s4CREzt5D+Xbt8nD0YwLRt4zVDPjW5MkxDP2HD85acVtnujYRx43F3cSNdTd7wLHAYdJvxHNwQbDczp2pKYmtgaIZIRPI4RCROIfMSGH636zRQtDvo33pyDdWdXxJKBSZyIcjjVzhDdfzcR2YZyr05vx+UgEntVgj2QiRW8hljV6F6q2dXMza9Ccjh5ymdVfM1eaHTKSNJtQwjKj9ixdMYo1VmjAKieBUwwWovHhxjLaovGR39gAd7PquoceXz8fI5I856FDueeyj3TUF00B/ef8y+rclXbQ7ST1+zoVWgbGZmSpsC3ebObNehcsiOnN2odbQkvAlSrtM1vQfP0ZsTUKrq0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:14:31.7736 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f530ccb-96b4-4655-7a2b-08df59ba4825
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8951.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9683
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kq_initialize() ignores the return value of mqd_mgr->load_mqd() when it
assigns the HIQ to its HQD. If loading the MQD fails, kq_initialize()
still reports success and the packet manager goes on to use an HIQ that
was never mapped.

Check the return value and free the MQD memory object on failure.

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c b/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c
index 3ffa081daaec..232c2eab09a1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_kernel_queue.c
@@ -143,14 +143,22 @@ static bool kq_initialize(struct kernel_queue *kq, struct kfd_node *dev,
 		pr_debug("Assigning hiq to hqd\n");
 		kq->queue->pipe = KFD_CIK_HIQ_PIPE;
 		kq->queue->queue = KFD_CIK_HIQ_QUEUE;
-		kq->mqd_mgr->load_mqd(kq->mqd_mgr, kq->queue->mqd,
+		retval = kq->mqd_mgr->load_mqd(kq->mqd_mgr, kq->queue->mqd,
 				kq->queue->pipe, kq->queue->queue,
 				&kq->queue->properties, NULL);
+		if (retval) {
+			dev_err(dev->adev->dev, "Failed to load HIQ MQD (%d)\n",
+				retval);
+			goto err_load_mqd;
+		}
 	}
 
 	print_queue(kq->queue);
 
 	return true;
+err_load_mqd:
+	kq->mqd_mgr->free_mqd(kq->mqd_mgr, kq->queue->mqd,
+			      kq->queue->mqd_mem_obj);
 err_allocate_mqd:
 	uninit_queue(kq->queue);
 err_init_queue:
-- 
2.34.1

