Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F203F606A33B
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MV7kh2kL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8223B10EF04;
	Wed, 16 Dec 2026 21:50:59 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011005.outbound.protection.outlook.com [52.101.52.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 470DD10E9DE
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:50:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RN09uVPvoBpL2LUGJzAl3Fu05//PRytAZB3isiktcLBYj9AMxtIdUk8zmHZ3lNE7Mus1YoRi0VhVY7s+Ri4cV0ZtfTwSn/1wFm/QnACgXq5J8Kfqe24cQlGv3mczIvBBF+NnyOBv+ptU5IoleTWO+MRFnDXJ9ZvuEStb4HDaks+N78yqkFTE1FyRJzuSUfKLrGS6Zr6pRusL40xdIJjlF/aCAP1bXf2veT5sZGjBuGxgp8pG5dTOfYaC8Pqx1Yi/s/Ya1TNt68mwKWrA8djHiroM0z8OmH0B+NFzsJxx76grw3TOOkFXUPxIHM4B4CyX/YvVzBabnQ6+0CunJw0bUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bq+2JyEuTs33yWxPug+AdTWAkIossZ1jN2e2EVjkffY=;
 b=J7dHxwEccqDAiqLX6vZIUa9SVS2+jtSVHi7ph2F8Zp68r7Qtr7JtzXagL/m3IveBHD7B6nvtos5/qCrLKiIhVfOn2lnH2YJupGXnZNXsb20Z3FTgitKCYsWLFtrN9whCnIr4CCuOKogEfXeHgOz9m/B0xRYmxPGZKz3I5Sw7sz3hNu2ugDaqxPwhga3YlbPEPUcEwjW6mzlDM7jRZIsQP0yTyq8pp3/t5sLkmfF2Cq6V2X7pLKhXpSK9f2d/bwTuSd28UcAxzCZYvGqgLxpaz6B9BVTjQuJfo+3oNnrc4grJl/9XtP0vSGCySnhnIhyuqlA/1oA4uoWna5nGTM+TKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bq+2JyEuTs33yWxPug+AdTWAkIossZ1jN2e2EVjkffY=;
 b=MV7kh2kLfmNFkPr0hcVdSYG+lZ16B/1G0b0AMOwePLFHygE21EXDKXx26f5pv0E0NFQqvQMVpuWmzZC/ZbD7VvL29H7F6hXwQ1ttismWpwKukVaNY5Qox4WaseTjEVVh2x1fimyv8Q9qCkW4HlcZKVXU05QHdX1lCQE+GbyTURM=
Received: from DS7P220CA0081.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::6) by
 DS0PR12MB999289.namprd12.prod.outlook.com (2603:10b6:8:424::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 21:50:46 +0000
Received: from DSM2EPF0000000B.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::49) by DS7P220CA0081.outlook.office365.com
 (2603:10b6:8:259::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 21:50:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000B.mail.protection.outlook.com (10.167.23.5) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 21:50:46 +0000
Received: from eric-hp-elitebook-845-g7.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 16 Dec 2026 15:50:44 -0600
From: Eric Huang <jinhuieric.huang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Eric Huang <jinhuieric.huang@amd.com>, Claude Sonnet 5
 <noreply@anthropic.com>
Subject: [PATCH 4/4] drm/amdkfd: preserve eviction mark across SVM range
 clone/split
Date: Wed, 16 Dec 2026 16:50:24 -0500
Message-ID: <20261216215024.63356-4-jinhuieric.huang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215024.63356-1-jinhuieric.huang@amd.com>
References: <20261216215024.63356-1-jinhuieric.huang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000B:EE_|DS0PR12MB999289:EE_
X-MS-Office365-Filtering-Correlation-Id: 8414dea0-107f-4166-66e6-08df5bbea3fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|56012099006|11063799006|6123799006;
X-Microsoft-Antispam-Message-Info: kOzQ8VCGm1z86rdkthC5OhR2ZldTUy+xD2c7BQSvEWSxf/P4K450QgeRfSTggumhtvmiOLGugtmtX0ObkymZQrUwAMP6GRNxuBIgbpTMXkOWB+l6JUhl1bzXQuJfT2E9Z1evpd7GAQ9lrzDmmF5xQ11b3Z6wc5y7oCkMZzPEpPYfTMYAbi0ZOQx7ejXqY4v+aUZmYQ/s14rjxEAfyzhhTGdIwNHGoJ83GQjZ3JJ7hFQPZAz4wbMSZ3+b4Pq6VJG/Uo6O83ukEGnu1GHgDFlvOgUppZJRPlGm0qsARN+Fiy0TAdNIDrStJS5k+Ze2CuFwHhFexGUoPU0Ch9ud+3Pj5z7GIS4qPLAP/ueO95xu9gVibC1MhxYaVot+gb7KXSz7swmtLZqj75Fqz6YEN2ZnyTbKzzg2pudmup5a/KV+5vlUVmgSUysvNzhSZ2mqYnKr0853lqt9pCF3f8UJIs4bjQ3vulkV9ofNhInsMmHzCK0R1AV+kij4JR4+RZG9LGZtNY40RHAUFhBpu3O2bLmYHyAKw+mJcZYjnW25O7MRHboREd/XfBoEwHzW/UzJ+2V5B1lMUIV7XTMhogfx0t1BGNUgJlRIPU/qJIblCMnQOZjj/00UJZ0bEjoumM6puiu64q/Ryo0/eqs0DOhjYxduY0q6A+g9HpdTeOqNvdszLi3TQUEHTECSPkTIAGCPeTjx6mPKOQnOgHABXplwd/SRSA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(56012099006)(11063799006)(6123799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5Qd3K4+2MIXtMW/zBoPGxetVL5ITbWn8AYdZoFtD07i9lF1PC+fnI/bLVA8imFr0ilnKk3Ie0JU3wYyj96VsamKtKOUsyc+rRPyf9l2DdFhDqiLaLfaX2RxBxlCJFxEIR0jCuSYbK+SobpAJipOKmaDEXehmrtNS0OToXBEnQLqkcGMgzdzw++dFxblooVDhETDrwhvI2gSK9xLlNIrJFnkSvWLXA8IeKN/RSbUWDb3tuyoZxViUNUh0Oid+af8T05GaI2UkGnIzYH0bY1F+jd9SxXcyelkK5ja//l6lpTIgrbaY9NYUBdifdyhMyFdFQ92MwZ3g/WmCl9aXvzROdVBwWoH4fs5sE6lqZFTo2NiMHQYSiC9J2wrFFgQJOX1HUk2LA6K1B+cSOaGWxpnCsrxuWPCOVOJbhmtmEfmk7JLd3Chdt1JVupv+Iwu1uLON
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:50:46.2154 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8414dea0-107f-4166-66e6-08df5bbea3fb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999289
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

svm_range_clone() and svm_range_split_adjust() copy flags, bitmaps
and queue_refcount to the new range but not prange->invalid, even
though svm_range_set_attr() uses both via svm_range_add() to reshape
a range and free the old object. If svm_range_evict() marked that
range invalid and queued restore_work to remap it and resume queues,
a prefetch running svm_range_set_attr() first replaces it with
clone/split fragments reading invalid == 0, so restore_work skips
remapping them and queues can resume on stale GPU mappings. Copy
prange->invalid across both the clone and the split so every
fragment keeps the mark until restore_work actually remaps it.

Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index ce1b12a2160b5..10baf97ae8065 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1180,6 +1180,10 @@ svm_range_split_adjust(struct svm_range *new, struct svm_range *old,
 	bitmap_copy(new->bitmap_aip, old->bitmap_aip, MAX_GPU_INSTANCE);
 	bitmap_copy(new->bitmap_mapped, old->bitmap_mapped, MAX_GPU_INSTANCE);
 	atomic_set(&new->queue_refcount, atomic_read(&old->queue_refcount));
+	/* Same reasoning as svm_range_clone(): preserve a pending eviction
+	 * mark across the split so restore_work still remaps this piece.
+	 */
+	atomic_set(&new->invalid, atomic_read(&old->invalid));
 
 	return 0;
 }
@@ -2288,6 +2292,11 @@ static struct svm_range *svm_range_clone(struct svm_range *old)
 	bitmap_copy(new->bitmap_aip, old->bitmap_aip, MAX_GPU_INSTANCE);
 	bitmap_copy(new->bitmap_mapped, old->bitmap_mapped, MAX_GPU_INSTANCE);
 	atomic_set(&new->queue_refcount, atomic_read(&old->queue_refcount));
+	/* Carry over a pending eviction mark so a concurrent clone (e.g. from
+	 * svm_range_add() reshaping this range) can't make restore_work skip
+	 * remapping it once migration finishes.
+	 */
+	atomic_set(&new->invalid, atomic_read(&old->invalid));
 
 	return new;
 }
-- 
2.43.0

