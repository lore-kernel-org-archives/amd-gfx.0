Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E45606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 11:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F+uv14Gr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9527D10E0F8;
	Fri, 25 Dec 2026 11:20:34 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012067.outbound.protection.outlook.com
 [40.93.195.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE10110E0F8
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 11:20:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aZKEAGqsuslEc15dWKjLm9EMQk9JX3p5lK4Mi3syhTSEhQ3YS/IIeFuHYu5P5ZI7x541Keltf3udCQyavDM4kZyKCNoTsncUpr+6awHKa/PfHwKbbrlL+cZGH5csf05mRhVvpJmiR+XKrEY4FJVb1FqUfatw2nlx3t2hzASwo4cjUuAqxbjFHtcZ890tWr0Gz8Sb21P+gl0hUiSBkUoG4uyQc4PvlwoR10zQFrW0eMB2yQ6wRNsJT9yts8kLtdBDuKwU2hwiu5VoGhYG/ijmeIGwgxaznyl74d6BGHZGvymPV+dUh4RpJvzX9PfCaR8iGtFKbNtXUjAuyKta7WXTyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rrGGHYonCEH8uY0nY6rL2COJ9DcDnYO9fqX5Fwkcq6o=;
 b=K0IGaLf7h/ilQLqZz7ja3DE79DV3zCRR+bGhKVBhaSU6XpiuSmhLUHpBKb/0nxrnlA/sjspB6ZdBH4B1B1y7TRnYWyDr1p/L0o7D58ui+m7/nNHRcJcUiLMYgwmOLLx1CGbO5aJZGtzOOqVW7j26DgEc8BYXEH8hORK3t4iOuQKZpD8fUkHbGVyUclW2yL+t8E5izJtg2YmweA6ba3RhReNkyaLVrUGtfJuzjgY4yykAq8FyKgmTXRPxGHQh7xix+2DZH9oJsPeFfnHSi5DxJI4zT8/W7XzYqgJs/pPE0hBhAAiVLQh5O00XaZQ8ibijyow1lOKqWtWCNIWS4z4UDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rrGGHYonCEH8uY0nY6rL2COJ9DcDnYO9fqX5Fwkcq6o=;
 b=F+uv14GrVlOq9NjBcZkswjlMY+EB75C0LQ/WIZQCbfyL4f6gT2eMJz41I2aqZQcgaqe8BrV4ZeB1lJC6YlPDdvGXYtEMwZAs958/ujgk7u88tQZKGG8cMj5JliypmYNey4nS3nbQvXLL2pH60mzyTkV8E18kNYWkN7coRES7HSs=
Received: from MW4PR04CA0369.namprd04.prod.outlook.com (2603:10b6:303:81::14)
 by DM3PR12MB9414.namprd12.prod.outlook.com (2603:10b6:0:47::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 11:20:22 +0000
Received: from EA8PEPF00000009.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::13) by MW4PR04CA0369.outlook.office365.com
 (2603:10b6:303:81::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 11:20:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF00000009.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 11:20:22 +0000
Received: from ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 05:20:20 -0600
From: Zhu Lingshan <lingshan.zhu@amd.com>
To: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>,
 <christian.koenig@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Zhu Lingshan <lingshan.zhu@amd.com>
Subject: [PATCH] drm/amdgpu: don't map pages to GPU beyond the end of the range
Date: Fri, 25 Dec 2026 19:19:52 +0800
Message-ID: <20261225111952.84174-1-lingshan.zhu@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000009:EE_|DM3PR12MB9414:EE_
X-MS-Office365-Filtering-Correlation-Id: 817888c1-3c61-4d37-9be6-08df627910ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|261223233116899003|36860700016|376014|82310400026|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: HsMXEb15/hcVJrGxhYjNDO4rOpNjplBEMmgbIBKwXGRIYXWPSqpxKrdLPNqUPbf/QRE4tdHBrdyBneOalC6hy9SsEPBzD7THAzjc/vsX2zHMwjNpaU9NIU07eWhoAlkF7V5xADMtYrrAZB3IMoed/aYGB8EVzB0XchpHyvdPYTSBj1igG4FcYAjf88gJvcHnsgJOVci8xNQheHq8XqZakiK2NrjGUDdeyZZG2Q4w4t+okGXWcIWlpxmC5Eb0fgWwWNZzXD/qXeCacrSt8lbCsOKsE/X+7Llgpm1+LI27fjb/BfMxKFPbqCEqkzGQHW/qtXBE8hWU1UrdhU0Mp6UyTp96ZNgouHWusZItd6hML5Y82Xy8/FWcUsfEUd597ITGDmPNLHIjFcLNY/ZqPNNgV6otuCFs+Qcg8Vum7AhR6YuuEHPeMZEWZ0dGhz9MwmDL+TEWvhoVkv9P4jg5YIbQDXMoBitSikJHxH7Q0v3yqnoa9qQysbyp9QAjAcMWzqjvcLPn9q9948ixUEQpY8yF60NPa0Hg138T2VP0K5Zd9rIM0DgrIB23LW+tJQv3VgJ9cHapPhYg4HOY73Fs1JSKZ4C4udVHLIXFvJHSh9xFnNPRTNFhv7u4R3OJm04+CfbXdjT39BLqKQr/m1kEvasHLGsZCK461cEei/E5aN5+nxZaKY73/6t5C2zrExzZoLyr
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(261223233116899003)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MPga43hN3ja4iyla2GgF0Y165yj/qSQMFwbshVL3F/mu6uAOg/T6Zh+EJwuN5J1Ovq85Z6XtW3Kgbn9HuFsSB3Tq7VBYYOIougnoPA/UfXB/WvS0X6Szo6SNLQgG+QvYLmOynbu/m26zAOwfC9fVrs/4iZBHbOEHGHN33IZuWl7GZgqgApbRVItJPohi7N/JCig8+PkXTsxfrz/4Op7yFiXv5P4Sf6o1UgevdPJKYuxJKjsshcm9Vnx9hRC0ONxRocjP+0Fm9uWMHDxnfw4aCox5m2zyaSChWUhGxzu/BDlVKbhdTO/MzmmPcVuU7cIjk6Y35hrEXcXRdnCe2ngW5gchdqnKGh0vJ+KqJbMb3qGcT6hn1b8Q56AGSk0enZmAUTa5qNZQvBjyM2pEe9LvVjLCuUOHUKSn4DAFuGW2CKN0ltQvI25cEXlSq8wRUvS1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 11:20:22.3591 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 817888c1-3c61-4d37-9be6-08df627910ec
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000009.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9414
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mapping system memory range to GPU, amdgpu_vm_update_range() calculates
how much pages to map at CPU PAGE_SIZE granularity,
but maps it to the GPU at AMDGPU_GPU_PAGE_SIZE 4K,
which is 4K  granularity. PAGE_SIZE can be larger than 4K, e.g. 64K on
arm64

When PAGE_SIZE is larger than 4K and the size of the mapping is not a
multiple of PAGE_SIZE, amdgpu_vm_update_range() may map pages beyond the
end of the range.

For example, with 64K pages on arm64, when mapping a 352K range,
in which the first 256K and last 96K are contiguous, but these two
sub-ranges are not contiguous with each other.
It is like ([X, X+352K]....[Y,Y+96K]) amdgpu_vm_update_range
processes this 352K memory range in loops:

1) The first iteration finds that the first 4 CPU pages are contiguous
but not contigous with the fifth page, so it maps 256K (4 64K pages), and breaks
the loop.

2) The second iteration processes the rest of 96K, which is 1.5 pages
of 64K page. It is contiguous, and the loop that looks for contiguous pages
starts counting at 2, so "count" is at least 2, so this iteration maps 2 CPU pages,
which is 32 GPU pages(4K). But actually it should only maps
24 GPU pages, it map pages beyond the range, which is wrong.

This issue can trigger "BUG_ON(size > cur->remaining)", in the example above,
the size is 128K (2 of 64K pages) but cur->remaining is 96K.

This commit fixes this issue by making sure the "count" is no more than
the number of whole CPU pages left in the loop. So it can only maps
whole CPU pages and leave the reset of the memory which less than
a page in the last round of mapping.

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index d535aed06579..e480f14e4f2d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1274,7 +1274,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 				}
 				if (!contiguous)
 					count--;
-				num_entries = count *
+				num_entries = min(count, tmp) *
 					AMDGPU_GPU_PAGES_IN_CPU_PAGE;
 			}
 
-- 
2.53.0

