Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C5606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0v5gUr9P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5A7310F01D;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010059.outbound.protection.outlook.com [52.101.56.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8B9410EFDD
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mr4kPgjExo7MTw1fvPfTkSdZxDMUhuwxVpVizF+cvV11eYpMo7cukiITG3C5+bAVxnPeQpqDD31IOpLbHrXe5rrz0CS3VvDWgAQFxLDtbFRYndgcpDis+EJf7zocyxyEZn75b7M1TF/IhutWE32AnnscCZMkl4dQNPynYEYdMUz/Jxeg0dJdLwpsQkmy7TnZJrJ2pKnB+Ibe/p7zxx+MBeGvKJD0514ydQXa+tnPX7hAczMykNijOtwmDGGweFKiWsIpp/4AC38EWvE9jbG+0ScfqLRtkEiz0MJETZa6U5z1HVYN9KryyBtZdVmel1j3yKljF51UjLCbVgw+9pOJnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=brbvROFjJ7AVHWfArmhmLo7fQ9cP02E/Pqcy4lbgGjg=;
 b=cBtaIk94xvqrmcd1ZEST56F+sh6/8Xlhgw4uRzivPg2t9aPKytnfkc9uoTv8o/lSfHU0xRxqtcil670luEX2Hj1/Z4TLGt+lJnAx0LWD4SNg9wHLXcukgTYaLT8wXHvCBzCnJm8EnqoZRc1EvRdEzugsGQnmFJLyvP+Kt78dPYRaQUs5KBqjYy1SOcOF4cGK71qGDeOqjSLjePovv+3U7m+R7cvNrwsI8pN3mOxrEE0hYIyBCs1MMjBnbRG/kx9BZgzcFNyqSa5vd5ymOkzrUggzNX6DEBRmP9VCoJPw82IumFoaroV5Xj89IHn1Q/IPZAqPeyqsLdzLHTHQrUCmeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=brbvROFjJ7AVHWfArmhmLo7fQ9cP02E/Pqcy4lbgGjg=;
 b=0v5gUr9Pt5kGBWS/6nQRyaSvdtfozF+rOeXe/VjHjWxIJP4kqzivJ/gxrvL1D4q/jrO3x9MWei3/jcXdgRFBXX//ZijyM/7QLJpayWujA+ur+PfVs2E1yZQBOvFvNt7DnZAB3yYn0BowkqKZKpfMWmF1oYFJznlhfd0YGeAwv/Q=
Received: from PH7P220CA0149.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::19)
 by IA1PR12MB6601.namprd12.prod.outlook.com (2603:10b6:208:3a3::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:46 +0000
Received: from SJ5PEPF00000208.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::47) by PH7P220CA0149.outlook.office365.com
 (2603:10b6:510:327::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000208.mail.protection.outlook.com (10.167.244.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:45 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:44 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 28/28] drm/amdgpu/uapi: bump the profiler version for PC
 sampling
Date: Mon, 30 Nov 2026 08:31:17 -0500
Message-ID: <20261130133117.3281156-29-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000208:EE_|IA1PR12MB6601:EE_
X-MS-Office365-Filtering-Correlation-Id: 848baa10-7b22-421a-b766-08df4ee64725
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: lVQoki36d2f7mnyz33CYTKD+ih2pD80eNaGBK2syZQd0rBcx5BI//dUjoRNsG9yK5dg08Gay8l9KmTg3RgizshmW6WiZiwJT4QDQgUZoHxfCAVOxyQiw5JLWgm/eysk+c4FiwqVdPaS/t2pPHJfWVaCwTkuyTVDCsmiQUBHEmNEwBBGGa9ayinOumtC34RUjaLZXG28axDixHAdC7T1IortqPdWkDD/z9QQkp4bBFonBj23ignfk+qX3+oLUTW6PdwCo7Nl+GzJzo4lFhR1S3v5E6EiDsC02P+teCv+lAkpFCBL4vAxj06LFd3EbzVNcN55cMJnes4Py+sEHuD1zOZCczRj6AOukL2L6pHODCSS7l8PC935hBxhNyD1JzCoO4DsSe0P47bmk530OIctM02eFp2A7l4xzgYmt895dahl7GOa61aDa3xDeqIG7WdRlQKLzxKHCYUNvcjpCfPt9RTOLXzTACq4OEGcbTO+BWv23di19fIfrKpjoXxe+d868DDDYS/JqiYCmEQ8tjWUDJazgDiB4kvTnm3+LNiv9vXTzrEw+gRSTyPsv9I0NPJUc7T2UE4/KbZquoam0yf6ultNVAmPS4CY2ZFIcGrhgIdsg+XRudm44tGrposA81QaFNb+yKdXPQWTbWCqX91dKmGJYENijBB2gm3Wk8ivJ4u+B8OWyYmfNI4yjcqb8O7HXberBFCHtc5XLL5rGn7SfLA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WnPqzDAxn2Mm5P+CNu7b03FglaNhqGMjC3sTZ+uU4Bg3ZvAwYsYYPsNNa1c0/2QX6mSO9apsWSbiuZwSiTuxPd69CKnhvRkp3VLL5FWZzGsbFwsLYQcMMEU8tPUl3U3zp/l5Dd+d5OYi8kIdoNYq+7VfxVHhKLOkntvfp6W83KozizDcIO2faSx5UKCnAardqgSbsIoR5An+C78SChdke9d2saZ13AARJ2bJ0oxiCFybi6Xz3zXRQcbfcrzD5ZKTKvE1+Fxq6lBvzny1tsKYwWt8VBO6eENMTWbWtQ0HHsMGzYLhc68XFIz5We8hP7LHyZsCzIt1csaohp4vsRy5nAgiGyn57FA6QeqJ14cfcBwQxCONCN3ErusBCE8NSf1h3Hvsvl30Q5czRt3iefpQhhi9Cxy4gMmWbk/DFXnhWX0WefrQoWNKbEWy1oqDqXFH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:45.1981 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 848baa10-7b22-421a-b766-08df4ee64725
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000208.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6601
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

All the PC sampling ops are implemented now. Bump
AMDGPU_PROFILER_VERSION_NUM to 2 so that userspace can tell that
AMDGPU_PROFILER_OP_PCS exists.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 include/uapi/drm/amdgpu_drm.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 9425be8612d2..95aa20a52bab 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -2047,7 +2047,7 @@ union drm_amdgpu_ualink_handle {
 	union drm_amdgpu_ualink_handle_out out;
 };
 
-#define AMDGPU_PROFILER_VERSION_NUM	1
+#define AMDGPU_PROFILER_VERSION_NUM	2
 
 enum amdgpu_profiler_ops {
 	AMDGPU_PROFILER_OP_VERSION = 1,
-- 
2.56.1

