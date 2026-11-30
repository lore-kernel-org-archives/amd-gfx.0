Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF74606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 21:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=haKh46DT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81D5910E205;
	Mon, 30 Nov 2026 21:24:19 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010040.outbound.protection.outlook.com
 [40.93.198.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCCF810E205
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 21:24:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cfPJRS0Vv0ckEz0r7b336gq0Jl3C9QyHp8g35nieIb3xBxs7NX+oCgeVD7rGC029Wmw2tDpwLkVecdfMVGvYxuSYrZOIN/1Q5+zstJaNuzswk3NneJsnk9L+iv+L3g5cmVKu3MIp14MA1nkaHPZ8aysYKe7Sty8P3oiO4juJM7L7yWsPSPVhBeKYFAP4oprJ1ZAXZWJMClx/E6vwMj05ycvwEOj2lDQJC4cVf3POs9csWWA54PJt+7PpJKtImM+CV4IOX6GOHtKI+KVv5Vh2IWGeC8785w8kiVOLbpakzxB9iApJFMoRa/w93k5ft22/75fcny3tnWWbOYXjiGaSww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aCzux5EBc+0uv0cvm5Y6L6LD9Pu7g8mImOIfcbfaFSI=;
 b=X+ykT9O3WzjavTXbjlNGNvrm6KB3uqL3dOV27fVlyw66F+mpI5ST0mzZc5dhvzzu7WwBsDLyLEhzY9ZwoUUyV8+cwolagf0JB317Tn+68QkRFwaR5f5A1W9Wbc5RhVq2tkG2GRPevYLYhkkBe/GCkSmbcwAOqgAtlDsAGsnM4I0Ht5EPly4ko++2w+jfdAqeKr5W3uXqCp3Feh5OVpaHYGs5ovZgtfXMQcUjjQ5fZ13yeb891RZngGJB4qKnScAXggDtGchonyOBBQcg7q5+rY6JE92FSDtfmLEM/D9hHewscHikPzGfMbIi3GjDbNlrMLqo18nWVM0EIRMxKDUZTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aCzux5EBc+0uv0cvm5Y6L6LD9Pu7g8mImOIfcbfaFSI=;
 b=haKh46DTZe7haCzenwf6V1vsKDHBKya+IA3tZB9rWoS+toOI7RlKeG84D+CLAR7aYIiKDuu9rKTFF5Rz4bjJKdVqRrFYmBGPnQgcB+pecsDv5fRN1LA625wKI+2fBrYddgzAjVPVIOVxudotvfTuwOrVTK710L/JrjSJIVVXyyo=
Received: from SJ0PR03CA0215.namprd03.prod.outlook.com (2603:10b6:a03:39f::10)
 by SJ2PR12MB9116.namprd12.prod.outlook.com (2603:10b6:a03:557::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 21:24:01 +0000
Received: from SJ5PEPF000001D4.namprd05.prod.outlook.com
 (2603:10b6:a03:39f:cafe::21) by SJ0PR03CA0215.outlook.office365.com
 (2603:10b6:a03:39f::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 21:24:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D4.mail.protection.outlook.com (10.167.242.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 21:24:01 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:23:59 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH] drm/amdgpu: reject CS on a VM that KFD has acquired
Date: Mon, 30 Nov 2026 16:23:28 -0500
Message-ID: <20261130212328.2369114-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D4:EE_|SJ2PR12MB9116:EE_
X-MS-Office365-Filtering-Correlation-Id: 246257e7-addd-4785-aac0-08df4f2840bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|10067099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: uQy85DpoyG2IsHABxkaUTUHOKZeAKOTCjmrhi+fCHcz02q8tvHpckHe+s+9y4FR5gcRpwiavAzd5PZgVC6npxWEN5N9WBHl1P1bZdEHGEwA+wHYpo+1U0cH7bS1jVfr2MheSE2VcIRIglVJPvNHGf5ALe5GObEXhogEEqZgvZIKcWsRLqJWsyKdiI47BjEr2HChLA5nsVYl2elPJAMfdIDU6LSwVHIFpvwWSwE4BI/UBRL7Laujmobp0hGgIjUk0Y+mfquYkoVHyLkSNPYgS15dUUqI80ylOoKI9IzlqwJ/S4o45f9tnScNToDEi3hkICB8k3ftO/hE4sDDRVXqpJgDLpAUD0K4eJrB6nyPXcjCO4m/h5VXnuCGJy1WWfbzXY6xF77ZA+RSQV6lCfu587IH8CHOC2RriHqkG1PSvkDoHQVWO8zduy1qe0+E0jtCXR2HyTbkLzSzN/eBLGLjwgI/jSeWWfq9rdpQD8zsAbZH4Ef94MCCfxumkwKDJEDYrVSzKO3S/ZZuDbOAnnZgc68D5Tlql/dJDRjw+sS2yABWiU8Md6t5DLEHVlfOgvfmPP9Fd2rULj5/+rvk3xYjHM21QQ+jJbnywzGPdJSI4yZ9H13Ol/WzlYCB4ZvcCBI0KkSWZIuudGM3eY9WChlqplaRpL+ZqUUcg0NxpUKa1wQyLcFGxuACyyWJmu/7wU1Nmp7H/kGZSK/4LdwCGerm0Fg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RSS0r1nCTuYwaiQxqwteD5aqRC3bqVKHyzA46Hgiw8iuvuwD0uPh2x1HBvpVZt/DGRgysRd5zvBgkN032lstsNwR7t0knoHpSjwY3sb/Wa0U+AiO6tU2zVLZrbOajnY94prkBb+da37jAuTvTIP9ZMNokhtnbjV0yqQdTORwp8sVstLb+UW2EuT0MMSEsaCYZyyTXOt0kXzdcmQUDc/PPne17TxE32suLEcGbfjND8EVTsxtBDx6e1ff0hmTpWEt0nrGDwuE1/RFKapYle9sjoCm/R4/9nYcx+BiJhimlMJAWX0ROdbpWjwfQNy5RkHZCY1w/Gk/Zyt6lGcDKOCpkRE6EdyMCoIB4wuEMSNx41dw7oXhmwRBSlt3G1g9k/RLtzZVvsTwboRbzVFu6Yw84GC1TqAStjlPbVVG9T8Jh7/vkDeAfjnVK6YcZ9wYEkBm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:24:01.2186 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 246257e7-addd-4785-aac0-08df4f2840bf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9116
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

KFD's userptr and SVM notifiers stop KFD queues only. On the eviction
path they leave the GPU page tables valid, so a DRM_IOCTL_AMDGPU_CS
job on the acquired VM can keep writing through a translation after
the memory is gone. Jobs submitted before ACQUIRE_VM are already
waited for in init_kfd_vm().

Refuse later submissions with -EPERM.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83faa12b..a0f4a0e779c38 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1147,6 +1147,16 @@ static int amdgpu_cs_vm_handling(struct amdgpu_cs_parser *p)
 	if (!amdgpu_vm_ready(vm))
 		return -EINVAL;
 
+	/*
+	 * KFD acquired this VM. Its notifiers stop KFD queues only, and for
+	 * an eviction they leave the page tables valid, so a kernel-queue job
+	 * submitted here can keep using translations after the memory is gone.
+	 * Jobs submitted before the acquire are already waited for in
+	 * init_kfd_vm().
+	 */
+	if (vm->is_compute_context)
+		return -EPERM;
+
 	r = amdgpu_vm_clear_freed(adev, vm, NULL);
 	if (r)
 		return r;
-- 
2.43.0

