Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDB6606A327
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d0yt3cu0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 739FF112590;
	Wed,  9 Dec 2026 19:09:10 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012031.outbound.protection.outlook.com
 [40.107.200.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49717112591
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DA8mR7wiNpCoBcansLuYCWmxDT4mZUBOqqN1LXliukfTBBBLsJkAg9kWiGOVJWHd6Ks/85NDrE6vGe2UgYwRlibBF+5Ru7AYVp9DOXtw9ONgwzPY8FSjgqRkYvLatEVx/oiYyoURKUiFMJQbfemL9lV5JOg7CzOjdnk7gd6hqSqaXio3s0bDN5RdR+vR9q/8KAnCeu1YtWHQ4bxBWq9ZZJg4kClCdNbeelCufLitbOgJ/SGtekrnCi5UJfkQDnquDBnUdMVt1ZWSAg1BBSuywyNKkwxkQZH4r99LeARBpr+m2pEtJyfnwBvPQpkLZbFtVm2d8uB78G/KwMXyedmqpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WsLBAzvJIYozy5hvI9e4P6KGPvv/csrWnFRXMm7QQOg=;
 b=DgUsHlsKUE3ujbF73BrVR+vokruSxFEuT3xySqSoVsdouOuAeZZ622L1i5LhzJ94H70C5W7gofdj3S07gL8L5QfBoVRXERioqZ/mYgcWLchVzbbiUrMEGLorze5tSWy56iuIbiTuesvfqL1VR805VbbZ06eq8POWAjH4qx7YfgopKsZnH5jA7bDQs0HCrpTNaAClAXW14CAFJF4PorHb3vy+UlweIY4XH07e7mIIYqiSqxWEHY5GnsX3Z9iTWxZwStb20gr3inJW79RN6Bpjil2qrHCKTLzXCZYpa2aMxLDnU0l5ainn7mBEKF12J1hJksytm7ijmUxaKYUyK9U2Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WsLBAzvJIYozy5hvI9e4P6KGPvv/csrWnFRXMm7QQOg=;
 b=d0yt3cu0pEWYy0RrxNe8gpuJ9zePg/ERgaxsGx98QaIe11ZRrYRGNzeaRfhbqcEmss7IZVdOEY7BzdfSaGHN2ivz5NABMKuwUkXLVzyl2Diiodh1dOa9zR/+mAhH/TRo2ihbjnJSOjoBLPwKyVSyqcN5ar00tIDlOyn848QCdos=
Received: from SJ0PR03CA0132.namprd03.prod.outlook.com (2603:10b6:a03:33c::17)
 by PH7PR12MB7938.namprd12.prod.outlook.com (2603:10b6:510:276::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 19:08:55 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:a03:33c:cafe::84) by SJ0PR03CA0132.outlook.office365.com
 (2603:10b6:a03:33c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.8 via Frontend Transport; Wed, 9
 Dec 2026 19:08:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:55 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:49 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:49 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:43 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 12/52] drm/amd/display: Bound the DMCUB tracebuffer debugfs by
 its window
Date: Wed, 9 Dec 2026 14:04:00 -0500
Message-ID: <20261209190716.1867917-13-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|PH7PR12MB7938:EE_
X-MS-Office365-Filtering-Correlation-Id: 7db54c7d-694c-4120-555f-08df5627dee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|18002099003|22082099003|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|5023799004|261026121527099003|11063799006|10067099003;
X-Microsoft-Antispam-Message-Info: 6SANV45eOSzqIFIWeZ/C5gE7/2UmVeUZ36NyM+GtY59YOICaCeNINL2ypq7mrwm67Oij5VObm7P9eDN3d8PlPsR0zuuai+0RWWalbauYG7c3j5bUeuuypvARnCU5i4wH+pS7Yu7B8OZurDqnc9yFwKfNPXEwdRc0ICWqWxL+tTwAhqSzUqq6WS5oUmYoQOD0hRd8f3RvDXPC553428uSFu/8vY+J7Qw8GM87xoE3S0pqUOvOF0AzykIB+mgTYvwgV6tTydE1kfrVodyHmeqnhkSUTeWiwOhZ7wnc1h9J4q4EamT1pkc16ctPhpZX1etKESA11JCbwVcMOwuDGkpJ1QtOUzr2iU4yfxJQkIqBuAKmqaF18odIO9pEcVmapjTdFBtiQrCHIPF7iuI6GF08UzKsTisqn81j+yeEZeawlMh1zg6aOa7MApOBcevDLUIUlAsBOVC8jRsG+egAxdYnyvVJQlQ1Qge6dHQUULEMvSdOUBTrQfVT8VsJfonBgqD848xbrbdJPGORUfcrUhgB/B4JRg2Cbag9I5F6iROtP9tGDrrwuBAu+W8ILI8JxVP2UMY+UF+d8o/M6f+66Vv2Pbtgt31NX+xnFaCEWzBiTRv1tvixNvfP8CKJNnH+haYzW08tJM8OJSmPrssXkv61o3XbGAys7JZd0i9aTi44M0fNQXCmb6Gt9uK8iyRhpTlmjptSHiE7TR7+dfS9OOMqgA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(18002099003)(22082099003)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(5023799004)(261026121527099003)(11063799006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4RznR2bkfksLsSA4lXaVUz69W1N4bFJnYCuUCYOyWfb5clyHG/7j4uJ/B/rFzq7qavBSQuMghKuterV6Yx6IDrO238Av3Vm0dJLjrAYIPzFRT3HkcqZzCAxAyhSxMLiftQUBBvk88f5B3R5ggOp4iD+QN9pXaDs/8Ol0HAxKni+/Ohs9+vJcQ7nH7ToFKdQjn5ZTQbPlgKVxxIMjpxJQGsaVzlxRKKwP6HNKIeTrvdIg6pK/FGl61eGrKIAaCbr98QYssNl+bq4H/5IbDfLEnJOOTPSKJX6/qf0Lz8RZSJ0IWbkpdTMfD6VzllJN5aoPUcuBK0+qmDntY+lBlMRTEZo0sABKkaGILhZ9GD4+9RH85NzfHURh/3EfdOxHlqvobeuzjXk3Hz0et237+yj4JosfircbLi39dVKkjUd1YAAKV4NeYmyLKOR9sn1LEZDJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:55.2156 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7db54c7d-694c-4120-555f-08df5627dee4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7938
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
dmub_tracebuffer_show() computes the ring size as
(tbuf_size - sizeof(header)) / sizeof(entry), with tbuf_size taken
from the firmware metadata and no lower bound. Without metadata
tbuf_size is 0, since the NULL fallback never fires, so the
subtraction wraps and the loop reads past the 64 KiB window. A size
between the header and one entry divides by zero.

[how]
Use the window size, narrowed to the firmware's size when there is
metadata, and show nothing when the buffer cannot hold the header and
one entry.

Found by CodeQL (CERT-C INT30-C and INT31-C).

Fixes: 60ec1b5633af ("drm/amd/display: Add DMUB tracebuffer debugfs")
Fixes: 5a498172c8d0 ("drm/amd/display: Make DMCUB tracebuffer debugfs chronological")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c    | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 301ef7351b18..e8611229e412 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -921,8 +921,13 @@ static int dmub_tracebuffer_show(struct seq_file *m, void *data)
 	if (adev->dm.dmub_srv)
 		fw_meta_info = &adev->dm.dmub_srv->meta_info;
 
-	tbuf_size = fw_meta_info ? fw_meta_info->trace_buffer_size :
-				   DMUB_TRACE_BUFFER_SIZE;
+	tbuf_size = fb_info->fb[DMUB_WINDOW_5_TRACEBUFF].size;
+	if (fw_meta_info && fw_meta_info->trace_buffer_size)
+		tbuf_size = min(tbuf_size, fw_meta_info->trace_buffer_size);
+	if (tbuf_size < sizeof(struct dmub_debugfs_trace_header) +
+			sizeof(struct dmub_debugfs_trace_entry))
+		return 0;
+
 	max_entries = (tbuf_size - sizeof(struct dmub_debugfs_trace_header)) /
 		      sizeof(struct dmub_debugfs_trace_entry);
 
-- 
2.43.0

