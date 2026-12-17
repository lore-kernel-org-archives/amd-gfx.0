Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAEC606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rgBGikN7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20AF610E9CC;
	Thu, 17 Dec 2026 15:32:07 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012018.outbound.protection.outlook.com [52.101.48.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 970F910EA55
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:32:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NEXRlIW/M7qoml2qz+0WVqCR2D7p/408LU3tHSsSfYGojvVas0vVaSevJEC7Zn7IHZ6LRnCnOvc+Sgbppxng6f1JdGds/BXclIyFXHbkLBzZKLIxcd86495Qq+RPAKB4pR6BTHfbUIaDH4wr1lTvMTdHQsv4G79UJsEW7VD7zUrW4YLg5NMgiuPOdYrjrE7mxXgopNdljyMIYPFG3TRF+lzcjjay/L09ggU4GCx/vz/j7AcpAEvKeGtfMX1h95UDjFdLoxeb0mTX/c35o859iXdUtpBfXIxNpM4Hue82saSqGvJXE8GLxANq10+CwLbKlYRZZEduzGPHmqGqpb6DRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mg8nkOCOxHCz6DST5IofW9sj+DY3S+CzUH4fl1vcz0o=;
 b=YIRzwWwk/UQWitAM1p2r8nFE8ODMN8Lq2NKavVfb+bZ9wAsoNl51JyKD5Nf2ncMSzqQeO0u5OFMP0cCmNwjLvmF7NrRYgMyN0azfSdrSpji2/E7QVkBKZUr6o+8H3L43/ZsKDT/5kvq/TCw4FShO/kiTn+i1kaITXl1rV/1Iq2JIm8HToGq9amctih6Bqqp9jOtWmjJpV5j/QdVTMkDTC0SAN678lx260PY4CbC/+UK00MqEMcEsl4Zflop2V9u5RKcf+9NfbJDdB5yvx4hoeojsKs3z7chTXagmuErsK5Tp6pBstEN4uY+7OgsVqkAtw3q2eXNvn9LPq2XBLQzT3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mg8nkOCOxHCz6DST5IofW9sj+DY3S+CzUH4fl1vcz0o=;
 b=rgBGikN74hHB7uVf083uc2UqUCEbk331+kJp3/gBnSWPCzfLHaciwR7F7bL1Hfa/3H1OO+RutdCZAG76zuh5YHrVAPOSJfQgtlOvCeunTLtHVds0IE+r+Jua88ZovQPpWz9JiPMLuGcJFEeWSq8sHL5/mmloAUPpErEoeid4tr4=
Received: from SJ0PR13CA0105.namprd13.prod.outlook.com (2603:10b6:a03:2c5::20)
 by CH2PR12MB4231.namprd12.prod.outlook.com (2603:10b6:610:7d::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 15:31:55 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:a03:2c5:cafe::6f) by SJ0PR13CA0105.outlook.office365.com
 (2603:10b6:a03:2c5::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 15:31:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 15:31:54 +0000
Received: from fdavid-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 09:31:54 -0600
From: David Francis <David.Francis@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: David Francis <David.Francis@amd.com>
Subject: [PATCH] drm/amdkfd: retry svm set attr during CRIU restore
Date: Thu, 17 Dec 2026 10:31:39 -0500
Message-ID: <20261217153139.1998825-1-David.Francis@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|CH2PR12MB4231:EE_
X-MS-Office365-Filtering-Correlation-Id: 884db5d8-7049-4dba-e87b-08df5c52e156
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|18002099003|261102123227099003|261009223027099003|10067099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: nVPf53xc9HyMIuAw/IF4fRMC2msi7z2x/3+sTEvhU0IbtempOLij2Vqwv3u+5NCXxl6MZKLBZstgmpuJ3hsdfOTu6bHj0JgnrMfSYsqa6f2EzvFUs27kKuzNaUnlsxT/lzjdWAxQU+Fa+gqvjqEVinCl/V1Urn/z3HaSAfCNNrokr1rmgDFj47Q0+utcsvCrLpfn4atCfz3/rx0sbughFH1katzamkGJYYfNXUeFtr3jg3VMovmHVinqd0q7YJYwA9809QG2xGwHa4/nHt97pFKQpmVK9R9uonP5xZftbYoknYr1eC+cA28vplDwK0nYAV2pvRjH/YXhkjoO1f87qm9DrlhmohhofH8VIoAFIIWnsQnFkZRRQ8js6qNPt7AdXyqCUW+b/DJhtG0IKXzAcIXgi0jM2mn5EGQG+3N1tsQjKHr9x/2ncPMhXep2y7kO0DyfsLr+yP6fJduRsDkeSa8F3JF/CIgEuhCUK4K5ro5/HQQ55haLsiatkyY0Mmm7UGMOZBo0P/q+wMGv5CljU9x6rW4Xfp6h6F09uEKWxYNWzf63KOtF3wyU6k6IHGtc/LP5ryLsFIczQ/fyxJfCoDKGYyl7QFhYquVvUNTQolrITPRwwK4fSCIeHGOthZbVljl0loPny+hZ7zKNCOlvAEj9JBhOTOGFOEr2FmrWfBJ/z/alRa5L/zYY91CnOGbF2s9HeBcI0ge2udfqcAJYpQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(18002099003)(261102123227099003)(261009223027099003)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zvFl61/KWyKGSB51CZe5F+aVHes3pMa91JBW74exdGcVx9nmCZGp/yD0oWGCYj7mgMehslKVBLZR3JdGuBTHf157TaDsr7FwXIcbcJOZl8seZ+BN04dm6P+pqpx0xln1uuVYjoxHAwkEWYdqZ3HI2Ts/wTXf/gGvoNtovTpHzAUenYyFYaPyaUF3Ej2NUwDIVHz7Mnd9bZF6rcambVEzWrZ83EF7k3SSbpa09lSMt9qCx+7Yoo81eBogGuxSdXHkj5xcy1BHsxqyG3mbcBAufC8FV8ZFtzYjxQWZCGZKV6P72rVM7LvqFpz2ZvASHFBwU9YkUXCuaRixcZQZ2voiPjYYFXKdgNkiCZwvPubWi2Jzefd/TAVgYeh8MPsknzKkzjp7UCcrpXbR1G7hvndB3Fw+tEcjwI3SMKFT8s72P8Xs+WkZdUF+NoozEJndxgLx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:31:54.6827 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 884db5d8-7049-4dba-e87b-08df5c52e156
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4231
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

svm_range_set_attr can return -EAGAIN if it is called while
another svm operation is in progress.

When this is called from the svm ioctl, userspace does this
retry, but when called from within the kernel during CRIU
restore, there is no retry

Put a modest 3 retries into the CRIU path

Signed-off-by: David Francis <David.Francis@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 54f0ede2a64a0..f06837a4f6825 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -4162,7 +4162,7 @@ int kfd_criu_resume_svm(struct kfd_process *p)
 	struct svm_range_list *svms = &p->svms;
 	struct criu_svm_metadata *next = NULL;
 	uint32_t set_flags = 0xffffffff;
-	int i, j, num_attrs, ret = 0;
+	int i, j, num_attrs, retries, ret = 0;
 	uint64_t set_attr_size;
 	struct mm_struct *mm;
 
@@ -4234,11 +4234,19 @@ int kfd_criu_resume_svm(struct kfd_process *p)
 		set_attr[num_attrs].type = KFD_IOCTL_SVM_ATTR_CLR_FLAGS;
 		set_attr[num_attrs].value = ~set_flags;
 
-		ret = svm_range_set_attr(p, mm, criu_svm_md->data.start_addr,
-					 criu_svm_md->data.size, num_attrs + 1,
-					 set_attr);
+		for (retries = 3; retries > 0; retries--) {
+			ret = svm_range_set_attr(p, mm, criu_svm_md->data.start_addr,
+						 criu_svm_md->data.size, num_attrs + 1,
+						 set_attr);
+			if (ret == 0)
+				break;
+			if (ret != -EAGAIN) {
+				pr_err("CRIU: failed to set range attributes\n");
+				goto exit;
+			}
+		}
 		if (ret) {
-			pr_err("CRIU: failed to set range attributes\n");
+			pr_err("CRIU: ran out of retries setting range attributes\n");
 			goto exit;
 		}
 
-- 
2.34.1

