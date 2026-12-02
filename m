Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC52606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K+saK0oe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DE59112364;
	Wed,  2 Dec 2026 15:52:17 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010055.outbound.protection.outlook.com [52.101.46.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA557112364
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e1f1EXDTdqFl28cWWSZb8d/wxYu4GnzddWgm+p0rTOYZUDg9cJ0wsR6aIKVxWe+1TlEZ7DvIY17Hqdmvp1raNxkTz2chJ/74gLwfnzxx9RAOw3lM/nLGr3FnknAwGHCWnDqqcDnUaPsyC+cSDiZ5XFHwxnxCwhMJQ/UkJGsPQobLv/cYeRELImfEPROXePEcJQgmSnJTjvYAyrQrSAVn99KWcCzjTwYjSFIGpqd06jFevc2xJQ6jH/lp7sPMyUp7lp0ypKflEgJJ63rnZ8UuN1Qh6FnWxhPFCMIW867aTQ0OSLDGnn1U9HL8KinJohIRIWecIqVhJtSbwuPbpLJn5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9RNYuCj7TbVf+AfXI3Cv7OBp7VppqkTgnzSTwFGp9b8=;
 b=Zr9VnSDc1rgTMiHNkV4kxyUrHzXWo+V6Bje01w/RHolp6d1EaBiGRRtCyGUR60mhw3UF5TXM3PzSmz5wVZZUf8yVOl7tEjfBPhYVdyM7OjhhG+DTWvmDSlJKIH4yMgn9WwtD4ulVyGgM8Q5lRq6KVKEhTC6tBmaog5ufoPgJkM1kkJfL/BiJ1qJvTN933KQMhwKp6B80Dzoimep0OFrmRCE6b8C2o1IILi7qcylafyJx9F3uGtJjb/wy+/bko8vVngI6RVjxwc/pnbgTMKzycGxsArmEGdM0eh5IbyrEsLO6+IchCk4FIx+C3HjUbwQ1VLA/8w4GrAjpN2VwiAd+4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9RNYuCj7TbVf+AfXI3Cv7OBp7VppqkTgnzSTwFGp9b8=;
 b=K+saK0oe1MrOuvz0IJXO6w8xbL8MTMpPYyxwjPZxJAOIcnPcP1cNjZF2WobEW/ptErY7upf5uT4vs6V8Q9uXZGYz0iofLpqP7CZ1cNR1igfM4bzt6Q6e/3nKfkTvYDlzTBtK02FRx5e3jc0OJKjZ/XaWVinc8u8iKM5ymxEoFi0=
Received: from MW4PR03CA0311.namprd03.prod.outlook.com (2603:10b6:303:dd::16)
 by IA0PR12MB8422.namprd12.prod.outlook.com (2603:10b6:208:3de::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:52:08 +0000
Received: from BY1PEPF0001AE16.namprd04.prod.outlook.com
 (2603:10b6:303:dd:cafe::55) by MW4PR03CA0311.outlook.office365.com
 (2603:10b6:303:dd::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE16.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:07 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:02 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:02 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 03/11] drm/amdgpu/mes: add callback for gang submit
Date: Wed, 2 Dec 2026 10:51:29 -0500
Message-ID: <20261202155137.1102730-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE16:EE_|IA0PR12MB8422:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e9cfc84-6ae5-44d7-04c3-08df508c3842
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|18002099003|22082099003|11063799006|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: R3RVrB/06mIFC6yspvWacGxbI9tBz1tX18YpzvnRcdz2UlO8F/4Bywn9v2+hMp9sCEJsVGfMBbwXZwXw0B1gYIhTsfZo38DZtcopmEuFfjK5mhi8ssfJjSl/ipWSPumbiLlzBC8SgQP1roJXbEn0V9n+QzRJRriv7ufMojHnHfaUOlSDdA25j3SWs7wccsdiuKllh2sUEVbSZGYLmRWzanX2YGplJf3+v+H2r2OJjbJlxc8TdL/Hj9bovAG7pJ6v9B/Hs+frClahB0WKSn4+xM/Ocdr01ChUAlfwApUnxQt/pCWSi9Qz4pJqn+K5pAv9ID6fkSpVCoxPva55TdG1TaZTeoPd1om5wtqKGmybMVFS91zPc6Fog62WODnGnURGWQwGkaF2lyotTc0w3P/imD5qTGYss/lIkecERgV52vAZJrk7APq0HWFFg7SVhnJAng32ASrjSDht4SbiCLqurlCla5F+tFki9MamsO61boKwKOM//dDg/zDd9cciZVdauYKvVzJaY/JrsDxr3YokDBdzeAiENPfOMhFdTUYyzO7SH6m7wv1AnWdhCgSTpETd0UIXkUP1Nk76r1H3SRn4/mRoxihuWJ+7trkDI8Efb/6f/WaRCVC28q9dz7Lac6cEIbrsKFUVIdiZ7C+JmdUtiFkd94qaqB3AaQW8YxXwgxSuMI1lyE6VNGt68PvyxHlRESi5YfumndLDok3AVPfDag==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Uone+iLfUBUqvM8xPA4znzvxcU48M/9+TZOoSy/THNQV+uv2asKt/921RiiRhNPcPBbaVuhobAnHIBxrjAtnKCmT2VL0ffwkxujIdejaEuBs9e5yBIW1SLgdBgK6Mf9o/nPvu028ZfaJAfUuH1jBBQc33eXj/ZfYCCDjZBOIt06S8V4Qm+FilejrauuO0hc7a5bND9Wivu+CcH2+eccsncESKwRsBqzz4N7qKnaVh+LdB4acZOa3z9wke/fDXBpzUImxlM6s7TjHHORSdaR0CWzPHMpRrBZ7W8EXNO7jq+4Obc3KT3/kNWZo6n/+03KNG6wHRjOhIZv1Swcs+9WAMNlac5rAr1mAXZLiNdtfkKdiJLbizc+OyLJ8/adLP4wkWt6W/x9QnzCik5O8cf5g70WCcWWrclDrbD9kf6C2w9xzkedzCC+DBJ6Sc4p4/ZaT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:07.8129 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e9cfc84-6ae5-44d7-04c3-08df508c3842
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE16.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8422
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

Add function pointer for gang submit setup.

v2: handle array indices
v3: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index 3ee84b2ff12bf..762211ca70ef9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -401,6 +401,13 @@ struct mes_inv_tlbs_pasid_input {
 	uint8_t         flush_type;
 };
 
+struct mes_set_gang_submit_input {
+	uint64_t	leader_gang_context_addr;
+	uint64_t	follower_gang_context_addr;
+	uint32_t	leader_gang_context_array_idx;
+	uint32_t	follower_gang_context_array_idx;
+};
+
 enum mes_misc_opcode {
 	MES_MISC_OP_WRITE_REG,
 	MES_MISC_OP_READ_REG,
@@ -521,6 +528,9 @@ struct amdgpu_mes_funcs {
 
 	int (*invalidate_tlbs_pasid)(struct amdgpu_mes *mes,
 			      struct mes_inv_tlbs_pasid_input *input);
+
+	int (*set_gang_submit)(struct amdgpu_mes *mes,
+			       struct mes_set_gang_submit_input *input);
 };
 
 enum amdgpu_mqd_update_flag {
-- 
2.56.1

