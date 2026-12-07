Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9615606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iEcqBbi+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A5D410F0C0;
	Mon,  7 Dec 2026 09:12:04 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010060.outbound.protection.outlook.com [52.101.46.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5FF810F0C0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 09:11:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WmH3jD1aNKLHFChpydvLXtN7OUUOmmE3a+QyztARDlAq78zmHsP9pg+1pQbZpv6XZI4G6so4y1A1I7KdLR+Q/J+smaX6UU8LFW5imdVA8kDQYyxy0+Mmm6ge9ilTM2OTMNr3ZxqCip4HJMxLown0Du3Y+fVtiYH6SKeTxoFS8LPqQmRtprIFjMlnTONxhF1ztEINcIkoEJomO6RHDFxPv3fqi4wSmVslE5fDn96WkivfqNGWNIX29LxQDZfwuq/zQpHhYdg++4+frJetjPEYTSpg2opViTWxYNnZBxAUKVAtusd/zLlPwUAIqeUVvaYjK0V5bbjLSRvxiSqk2EihLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZFewmanQfNhB3xTxWfQhN7GQ8u3JeqSp+SOYwZfKNn0=;
 b=ON+nLsjzWlPhSqkIjJ6O9nw5ajh2Oz0CkG7plRmmvjRTVZtdTmpsd8I74xSaj7A0zihehpaCKnQp5elZNhqqgrPbPmMlB12eXNRg7N3G0sQi9xCTVvQ5qdguJNvDo+W5D53PmeouW0lh9i8HaJeNdMOlDwS4elat7PHBPRzbGypjsdXkph/sArNgz3b/k3IE3ud3jtszk1QaQIq4zvSwdbXE9lzGnIRhmNH4zHHh+mXcEX7a6JZ3KZEfskYPwrFLs6Ogfly9Zo3UWDZRfdHtUyrOMiTceW/kjI5IQ9RWL8lZgWBQr/mORQtW9LDu/4zv4Ve0qlXVKL+YJ27cmIfa1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZFewmanQfNhB3xTxWfQhN7GQ8u3JeqSp+SOYwZfKNn0=;
 b=iEcqBbi+Ae8NFbnfBmB3cfyNPE34k9nlsCth9BcGUd/Hx+1ls0/Bc/PfvFpl3ELez2FR2ilGw0EbJtbE+e/WZyeoeVK08DPncwuz9WIU4l/zU8foKsn9pefbWHkdU8bowiTIQw7cutO65wK7miY+gc8vTBkkLXba+6izmf5zv2U=
Received: from DS7PR06CA0005.namprd06.prod.outlook.com (2603:10b6:8:2a::20) by
 DM4PR12MB6230.namprd12.prod.outlook.com (2603:10b6:8:a7::10) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.11; Mon, 7 Dec 2026 09:11:55 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:8:2a:cafe::2f) by DS7PR06CA0005.outlook.office365.com
 (2603:10b6:8:2a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:11:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:11:54 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 03:11:53 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 03:11:53 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 03:11:46 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, "Benjamin
 Welton" <benjamin.welton@amd.com>, Perry Yuan <perry.yuan@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: Preserve GFX11 CU masks during profiling
Date: Mon, 7 Dec 2026 17:11:15 +0800
Message-ID: <20261207091144.1953839-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
References: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|DM4PR12MB6230:EE_
X-MS-Office365-Filtering-Correlation-Id: f206592e-0109-42e1-a166-08df5442232e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|11063799006|22082099003|18002099003|261021121427099003|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: X+BfEvC0VkPntOtR+YbeItYH55da1MQw0mk5FbMQosGmE28IfIyFdmgOTOpYv0Yq8noXr2OqSGwCTL+n7k2cbGVIIfA/LXrKvNYgE0bGjRRw5vHp9NAkKElXxHifVekSYznI20N60R1/8Aj/vivFGo20Y5aK5AXdBH6+XwWd8Vp425alMmMXDmbwRi2CXZ9c+OYB+Gst0BkTVldXjjkhc9uPKMeoy8e4XpuaUj+stYSxLPe+4DitHq52HJ6cSyOqchqm7pE/7r7gCL1RSMiuZEpTOxQtuEgDFsy80d7RAQnZPne3KIBZ6cO3JuY7krVqKnPcyqidJQdXzazaFZzRKi1icrqoE2imGep1+vg+TR9r6sBErQ+bFXq8bBWL/mTwVApx9Utjve4MDo8yIdPvf9UZ1kmJOl2N+mi2muJOAC/wDPngp5/D+K/TF8jKJ3/zmp1+r+baamwF2sZluu7FXbfhcpBtZJB6eQy5422zDmiXETA1uuTf9Qhh9uqi+dOC73ik1OEKELay6+imF8ZBluD19RlPf0U9TqJ6vK9sQOhAWqfTXOqXp19tuhDQGsPbreqwvdVGCZK/6YQtKvMQUPWMF31eZLO7oNwnDSz2vrU+yUiNWPCK30on0zAxAnUUdGQxxTpe9SYu1RbmwV43su6Neqw+Mfps6qHEZgGR0T/iTZIX14+J6iNmEQSlgTMBjJE5HO1imXdUEi2y3AY8ag==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(11063799006)(22082099003)(18002099003)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vkT9Tk2VkBe0r+sUPZ9r+e7FQi0l0eV6QbVldNynSmvDYpWW5hIvxKRD/f3nOZRC1RWV9ci+sxOAPc2aEwFSqlzb6IPdE81SaCu2PL5Q/q9LqhCANnPorvKj9PmK9SZh3vXdukrZ0NbNgBeWlCS5Ro2Hpzrk5GUeZrkOT1kkb0c9U/YY28Oh+6wV55uV6P9ohwHMoowRVXkaGPEiUM4aM54iMxjboFyuwegMv7RC+BHTiDrx0L3I5J/AOU0y2VzvcEjKZjiRDo1rSLKy+fYD6FuMhWv44iFEiwig6hsyBCn3BSGALkOFN+b0QzET8sPvMgVzQfP/Q+dPKOiEW+r9zqbkN/ZHe4CCG7kXRuzq0IS5zM6njQ5JywxqfgjP/Pro7xgkLk1yk3lYQb+l2Xe6e0X0qRqmTPmYfVhGPzOWzm06n8xcOMueKorqeZ9vmGFT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:11:54.3973 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f206592e-0109-42e1-a166-08df5442232e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6230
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

update_cu_mask() tests mqd_update_flag as a bitmask.
Perfcount enable (5) and disable (6) overlap the debug-workaround values (1 and 2),
so enabling counters writes 0xffff and confines the queue to SA0,
while disabling them writes 0xffffffff and replaces the user's CU mask.

set_perfcount() supplies no CU mask.
Match the workaround values exactly and leave the existing mask unchanged.

Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")

Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Benjamin Welton <benjamin.welton@amd.com>
Cc: Perry Yuan <perry.yuan@amd.com>

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
index 62c3023152a5..9c9bd56f5bb9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
@@ -46,8 +46,8 @@ static void update_cu_mask(struct mqd_manager *mm, void *mqd,
 {
 	struct v11_compute_mqd *m;
 	uint32_t se_mask[KFD_MAX_NUM_SE] = {0};
-	bool has_wa_flag = minfo && (minfo->update_flag & (UPDATE_FLAG_DBG_WA_ENABLE |
-			UPDATE_FLAG_DBG_WA_DISABLE));
+	bool has_wa_flag = minfo && (minfo->update_flag == UPDATE_FLAG_DBG_WA_ENABLE ||
+				     minfo->update_flag == UPDATE_FLAG_DBG_WA_DISABLE);
 
 	if (!minfo || !(has_wa_flag || minfo->cu_mask.ptr))
 		return;
@@ -56,7 +56,7 @@ static void update_cu_mask(struct mqd_manager *mm, void *mqd,
 
 	if (has_wa_flag) {
 		uint32_t wa_mask =
-			(minfo->update_flag & UPDATE_FLAG_DBG_WA_ENABLE) ? 0xffff : 0xffffffff;
+			minfo->update_flag == UPDATE_FLAG_DBG_WA_ENABLE ? 0xffff : 0xffffffff;
 
 		m->compute_static_thread_mgmt_se0 = wa_mask;
 		m->compute_static_thread_mgmt_se1 = wa_mask;
-- 
2.50.1

