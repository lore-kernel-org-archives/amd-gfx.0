Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C83606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VZ8BljvB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53BF71125C2;
	Wed,  9 Dec 2026 19:10:50 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012000.outbound.protection.outlook.com [52.101.53.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1A4F1125B8
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V55dEsmJ/mJqK++wVUovPScpsbKBw0HE06twhIQWtvni0d++2MuXNGPWAb0wyWLwoXilFqSUgLuH0KR2vneKW6RcHQNh9CNQ4IjXiKf+qhTm2byL6/6d30L5kXBuD2Zw7+tU0TP3rgwbzy3G8H2kO2LDCpUE8Szn0fVM8YG2Cd2t3WV42sZDBQcBIdA3AufnbqCDpibS2citc/n0Nvk1Z1SOgMRuMDM9uL+cgo7fWIkjvcxHD1XB1Nwn6hxKiVd3w3jdzxc6+lVoj8m8vSCwPLkZrv/gU6354UsyZUuVdwe3fcfXyCfeYJ4l+Oo0H0JIis9YaupiexMRJ1kRGqJYEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eBUiklomguZWs0Ridtu3U7O7mM7P1gGHa32/4cVad74=;
 b=Ub6sY6qVl+D5i6ifaBUXs1Ucn+eZGAaTMk7dS+FqbH89Luz/Ts76Y6qhyliTc01lqgGb126xn2zDlPtk1Xb9+zBhZs6UHuv2YsXWDknkOkmyy4lDTNmJzeQucPjrDKHvYyRbMafxEa5PR4jy/n8kOmal63dprXySwgpF3zuJe+rjRsQawc6p38gyCgDMkYZPyYhD9bLP1aHKCJcD0NF+th7qoFWfnTcNgpYoB+WbRgAE0cukm4AhdnYoFk/Nxg7oLw57C9WgeqKO0DZJh+Q6d4CSVUGfhdi0ADhUz4T4dcsW28aCc5GO1UoWckmNGr2nQQTZwIhXk8JnYij56Nz1Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eBUiklomguZWs0Ridtu3U7O7mM7P1gGHa32/4cVad74=;
 b=VZ8BljvB0Ek75v6lG9vM15QBZU66VmtWtvUJY4l/NX94v4bXD7uUvf2g6U9Fh7ttVDqkBHeTIaKfF3ozzL26hqaw2hmIC5G8m5pQhL6FZGQ+5TZu5W/u5nlSOaIa1ZYUH7POxbidMpVpYbY0IpJSMlufS4jopRwGp/QxwOBv4lY=
Received: from MW4PR03CA0193.namprd03.prod.outlook.com (2603:10b6:303:b8::18)
 by DS2PR12MB440961.namprd12.prod.outlook.com (2603:10b6:8:405::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:39 +0000
Received: from SJ1PEPF000026CA.namprd04.prod.outlook.com
 (2603:10b6:303:b8:cafe::ab) by MW4PR03CA0193.outlook.office365.com
 (2603:10b6:303:b8::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:10:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026CA.mail.protection.outlook.com (10.167.244.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:30 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:25 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 40/52] drm/amd/display: Compute the plane scale in 64 bits
Date: Wed, 9 Dec 2026 14:04:28 -0500
Message-ID: <20261209190716.1867917-41-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026CA:EE_|DS2PR12MB440961:EE_
X-MS-Office365-Filtering-Correlation-Id: d8b7c72c-4126-4ca1-86d8-08df56281cb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261102123227099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: b9+1gowkcwlWYJ1/94fA43OgeOQDjCO5khOzOmINz817YPVS7AcGOgEKWvoXAetVXdIoFwboDxcSmeq6j/FRDNmWFOaOlC+9mvq3ZjlLaYTy8aRvEVlo994jExTEmHrQ4ZY+l6NzK9QCpRjZGtCVM2pvqiiJceLcbXzNvqP3361i2Duyp8itHrYPOb2dFGLPcxD1wzcRP1+JZmcVdbGCkwQj3ja5cmLK1Cco9ung8iJ2vQ5uySCCSBrBrVn6KbY9tXdQTe24elW0RII4pg6LdNjwFYhRoW38GYthMYxCxIAzes+1zwxaeBp9Om5ZaLgAbXMQTJ7FofXaqygf3oh4XtvHCgIVVpVncqPDLcpLU1eE5uD8ge2fUeWGImzSicYq7v3xRzizVOp2keFSrl3L4cQvl0k3hT6bRRdYQLXwZN1V6VbXzwDqMItNewsIANBM+60gbhrc8vEn9vC6XKtLS2Nt8v3aZf5IdWwC5qjWn8oLPNhVxNEyJm1ypBNMURN3tzUH/jrzBFvsMchjw/Z5s0HogahJQm++SzBklCP3ILmHwFaOaVBJzUNrwO7piUyoe7Q86jydBl3BHo7i6vnKv6wz2RRDAY9uSUJtuDRp5j7unBW+XsyJuhNduKgYyLumU79ARwe4FBtRoVPstEmb4APhJ/pFLfNGoUiE6IjDt1jUK/hry+kRuNbKBK78G4vG
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sc1ehV81ckUr5cMKiQLF+FJjQOd7ESWUAEAokPMQYCPyE/Rjvpqi8DtQCjXyHU1boetOwJQu3yAhs8V5/gmrlMCsmM6k13SUYU+9MzKYwVWA6g4I+beuSeazYRuusv+0j5vLKoKvYQNSFTwCIx3H9fTRBXAiZYNBJsnWNsh1diS7LLTUaKe+3vBo52mDh5wCzmdmtQaTmxKhXmSqZXAFXR7yRySVYBiw5Z8TjRC9zWbItZsT5xZ8HGXmaJ2AMbHdkb49lQ0kL889PtvummETZezWZBRQdTyTKfx0m1NR8q+gRd3EKdE4e7SWa3sZ+minrqWOBF7PBykYudd1p+bW+cZSekfD3TdyKiYY3ZXfP6M9FKx6TPHEcwzUZWtTbKb/nZwMqQzxH7g0H+AxMVN+QGPKqRL/2RHZZS0mVrTvjGQQzkJh3o83s7yZWDIv/mP9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:38.9724 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8b7c72c-4126-4ca1-86d8-08df56281cb8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026CA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB440961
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
dm_get_plane_scale() multiplies the u32 crtc_w and crtc_h by 1000 in
u32. User space can set them up to INT_MAX, so the product wraps and
the cursor mode is chosen from a wrong scale.

[how]
Multiply in u64 and clamp the quotient to INT_MAX. The scales are only
compared for equality, and only a plane scaled up more than two
million times is clamped.

Found by CodeQL (CERT-C INT30-C, INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
index 8204ad4018e6..7c66aef3c89c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
@@ -195,10 +195,13 @@ dm_get_plane_scale(struct drm_plane_state *plane_state,
 		   int *out_plane_scale_w, int *out_plane_scale_h)
 {
 	int plane_src_w, plane_src_h;
+	u64 scale_w, scale_h;
 
 	dm_get_oriented_plane_size(plane_state, &plane_src_w, &plane_src_h);
-	*out_plane_scale_w = plane_src_w ? plane_state->crtc_w * 1000 / plane_src_w : 0;
-	*out_plane_scale_h = plane_src_h ? plane_state->crtc_h * 1000 / plane_src_h : 0;
+	scale_w = plane_src_w > 0 ? div_u64((u64)plane_state->crtc_w * 1000, plane_src_w) : 0;
+	scale_h = plane_src_h > 0 ? div_u64((u64)plane_state->crtc_h * 1000, plane_src_h) : 0;
+	*out_plane_scale_w = scale_w > INT_MAX ? INT_MAX : (int)scale_w;
+	*out_plane_scale_h = scale_h > INT_MAX ? INT_MAX : (int)scale_h;
 }
 EXPORT_IF_KUNIT(dm_get_plane_scale);
 
-- 
2.43.0

