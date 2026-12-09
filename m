Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5120606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 01:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ozuUIfpf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 557D610EB92;
	Wed,  9 Dec 2026 01:39:38 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012056.outbound.protection.outlook.com [40.107.209.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F67E10EB92
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 01:39:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=loDaUwlYwBEJSK+JdeFpNXvqLFcPlCByY5E/88AF8mCtU74fY3xfMwpPx9ffql/vsVXXY2F0/OXjv6XC5SPLhPyOzOusHb/oKbTBVK6IbxCJ2BM7VQe2JM50erZ3DhRu3KV3saKXAS39VpwjGa84lhM6/Q91hJmmNwxo64TkRh2I/O0S9g+LMPf219m5B3tyIbuMmdZ1iXZ2QR08mAvFf18j7uJ631YrJYhLlSWIzbpo1gc/+N5jSJDZkUoRKfsFTmlH+OLUZaBVf60D0VfrKc7hId5BNmx7ai36nzitxISyUe7RpAFWLGeGOyk41pJ/B0GWDKB9fdoNEiOUSdDeng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m70xgQsMo8M3IinskT0N0vTf9Rjw4Ux43WkncDLttbs=;
 b=R9b/am4ZgdYvnfpaJBPDGCKhUTLD/Z/D/YMwh7CS/m2ePXpSDDhdZvegLCTdYREyI000AshhvlGD3BBAKrf9CSuZRRByzBscGkfw1Q/6Cwx9qgV+V2mOl9hGkLqPKtD3QG/J5Z2VGvC5jefxDuY9gMUhH7GkeDSdLSMsA9KtsvtbmTFNpDTOg0th/YHywJxegp0xTglPKqcg9BN2mCbVVrMDk0Qy51jjp5uYSXHo0iyj6bc8/8b2egXRYx5bODxz9q1Zl4a6XPZCswoH5lFjMu+ahl/n1Umdg4ydpOcg6JaUdwv+xOTitltQPz29SnXKuy1gqGF2BQPOu06iHLptPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m70xgQsMo8M3IinskT0N0vTf9Rjw4Ux43WkncDLttbs=;
 b=ozuUIfpf+sUKg61ORWtNHkBea4Xnr6KmgG8cSd3M5yEniOD2iC0NTd2TNR0V3HA6I/kLhKLDBALMjCR0P5vyExh+Idt89jums0VaSD3AjaxT/7FtbCkgZGKpznhL/kLgzV/cszLeK50CCtzCTTLHiWFL1L35JrGGHPJ7cA7oSJk=
Received: from CH2PR19CA0023.namprd19.prod.outlook.com (2603:10b6:610:4d::33)
 by MW6PR12MB8733.namprd12.prod.outlook.com (2603:10b6:303:24c::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:39:27 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:610:4d:cafe::4f) by CH2PR19CA0023.outlook.office365.com
 (2603:10b6:610:4d::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 01:39:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 01:39:26 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 19:39:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 19:39:26 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 19:39:19 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, "Benjamin
 Welton" <benjamin.welton@amd.com>, Perry Yuan <perry.yuan@amd.com>
Subject: [PATCH v4 2/2] drm/amdkfd: Fix overlapping MQD update flags
Date: Wed, 9 Dec 2026 09:38:32 +0800
Message-ID: <20261209013912.3102716-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209013912.3102716-1-Jesse.Zhang@amd.com>
References: <20261209013912.3102716-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|MW6PR12MB8733:EE_
X-MS-Office365-Filtering-Correlation-Id: 70fa50d8-6dbf-45f9-cba6-08df559542dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|10067099003|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: hSdSohnFVUIAFz92GfeQkNt7q3D+AzHU5CFAQkMSQy9jA1t/OfsxhM1wHIVqOuG+uo7qcHCMBrQQPKNcH147Yo9ZLTLs9S075sWJQYUgtm/EuZvN9/4JntMpdGjzR/YTjXcCQYVqcn8Z75FL8WpaE3oQYgYVnJI4TSvbQE08dFQMGRI5CoNFl8pz2kwmi4TxkQccp0shrncmShAy0v13Tj1JKGtTc5SJv2lymEC7RnqR+OnivYkexYPt0X3yyZf8dD2RpTUuKZ3di+FHHMrjG7b4bDQUdlD53M17LWjgcYQgaNhKtkF+CkxcfYyoLh+3QeOAkjaYCi4+MTZfIzglVVEKkt4aVGt2gJ2VcfhFhxeeFZHmnI3GLDddj1JZTB+sv5lKs+61NTs5KTNlrHuUAmjjq8St/VWKZErbGF8zEvhq4zsKfVPX5mtq+Psjpii3eYRNjDp29xYblp5Jc4mSKdrs9RisGUMCIMY2eSl7NF9R8wI9OnJ4UuMfWgWTXCTAEyEK58+NmFBEb6pxb5Wa4lRoFrqzE/LHPGsPOSof0dB4vVhQaumq3w6hRL7JorsC8EYNACVRlMs1PQLeoYCsJJD1pIB3Q6hQgrQhYqnGVcTmSpmAH9ZQCYiV2yWBG7FKCL1xiMyvYLuPBHxcGQu13PCU+p5PtIA1CZXnplDJs6Qf4LOWKUrvesP/fjiethvSvUgcs1WILb2/tfgy12uxeA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(10067099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IieLKyCAH4PqiF8MisMxAwZLmHIy9KwjP3BS/cQkXVbd0XuPPj9vlXAlgoGsIaK857zg2/DfbRSVqVkVmN91fbo4N1SrgEiWQEOoQ/TuVe/p0yu4pkeOGEgAZ/8TiGEmnbMwDMwmKtwNkoOQ0Y2gtB1Hy71wC3/7FGGQ4+7OHLkoJYNLihKfTNgX20JqTW7rpYcRxSnwrD/IgjSWCDLcEP1dUN75IT9Ywu9bI5kbnCt4WnzTsLAesIkyK61u6R6oQccBX5oITYi3QWdT9GX8pLbSj7qAHAufyEql09dy72hz5i8KQAZAHjw0OHQmwSHWKSyvaGoa1kiflscbpep1AfXcmGYXOk0Mn0EMlFOHZE9FihDmy5WdRTNkBP7WhiahlIfI4chld6ABXjC/p7K+qzW5H0suu4AIyJ1WUMOwQwmaW2Z9s/kreJHs2bzXePPz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:39:26.9778 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70fa50d8-6dbf-45f9-cba6-08df559542dd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8733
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

The perfcount flags have values 5 and 6. On GFX11 they overlap the
debug workaround bits, so toggling profiling overwrites the queue's
CU mask. Give each flag its own bit and test the perfcount bits so
they also take effect when combined with another MQD update.

On GFX9.4.2 and later GFX9 devices, update_mqd() treats a missing
GWS bit as an unbind. With distinct perfcount bits, profiling would
clear FORCE_SIMD_DIST on a GWS queue. Use explicit GWS enable and
disable flags so only a bind or unbind changes FORCE_SIMD_DIST.

v2: Use BIT macros for the mqd_update_flag. (Felix)
v3: Add a GWS disable flag to preserve FORCE_SIMD_DIST during profiling.
v4: Test both perfcount flags as bits and group the GWS flags. (Felix)

Fixes: e3de58f8fd5b ("drm/amdkfd: update SIMD distribution algo for GFXIP 9.4.2 onwards")
Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Benjamin Welton <benjamin.welton@amd.com>
Cc: Perry Yuan <perry.yuan@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c      |  4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c      |  4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c       |  8 ++++----
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c       |  4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                 | 11 ++++++-----
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c    |  2 +-
 6 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
index 922615b713a9..756b5fd15af6 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
@@ -226,9 +226,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 		m->cp_hqd_ctx_save_control = 0;
 
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
index 62c3023152a5..7145044542f7 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
@@ -263,9 +263,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	if (mm->dev->kfd->cwsr_enabled)
 		m->cp_hqd_ctx_save_control = 0;
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
index e18c86c87d1c..2419073c8225 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
@@ -323,9 +323,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 		m->cp_hqd_ctx_save_control = 0;
 
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
@@ -336,10 +336,10 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	set_priority(m, q);
 
 	if (minfo && KFD_GC_VERSION(mm->dev) >= IP_VERSION(9, 4, 2)) {
-		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
+		if (minfo->update_flag & UPDATE_FLAG_GWS_ENABLE)
 			m->compute_resource_limits |=
 				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
-		else
+		else if (minfo->update_flag & UPDATE_FLAG_GWS_DISABLE)
 			m->compute_resource_limits &=
 				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
 	}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
index 5ead0d5613b6..a406358ba88f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
@@ -239,9 +239,9 @@ static void __update_mqd(struct mqd_manager *mm, void *mqd,
 			atc_bit << CP_HQD_CTX_SAVE_CONTROL__ATC__SHIFT |
 			mtype << CP_HQD_CTX_SAVE_CONTROL__MTYPE__SHIFT;
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 291d7b89ca8e..10bb14b08824 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -566,11 +566,12 @@ struct queue_properties {
 			    !(q).is_suspended)
 
 enum mqd_update_flag {
-	UPDATE_FLAG_DBG_WA_ENABLE = 1,
-	UPDATE_FLAG_DBG_WA_DISABLE = 2,
-	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
-	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
-	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
+	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
+	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
+	UPDATE_FLAG_GWS_ENABLE = BIT(2), /* quirk for gfx9 IP */
+	UPDATE_FLAG_GWS_DISABLE = BIT(3),
+	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(4),
+	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(5),
 };
 
 struct mqd_update_info {
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index 6a9d7d31c8d4..53d7b7181d35 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -161,7 +161,7 @@ int pqm_set_gws(struct process_queue_manager *pqm, unsigned int qid,
 	}
 
 	pdd->qpd.num_gws = gws ? dev->adev->gds.gws_size : 0;
-	minfo.update_flag = gws ? UPDATE_FLAG_IS_GWS : 0;
+	minfo.update_flag = gws ? UPDATE_FLAG_GWS_ENABLE : UPDATE_FLAG_GWS_DISABLE;
 
 	return pqn->q->device->dqm->ops.update_queue(pqn->q->device->dqm,
 							pqn->q, &minfo);
-- 
2.50.1

