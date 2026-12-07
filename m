Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE10606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GFgY6cbT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 179E410F1AE;
	Mon,  7 Dec 2026 10:26:43 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9368E10F1AE
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:26:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fVSMutMXBZGC3Ipy7bymBaoQHOrFq+dC20wSr456z3mwXnPT9xv/mL006xRJhTdqs9FnEIfLguyO6980dEvF51oNOY9JAbmoBA4G29ST8qNDwiAZE6h0zioqe7c9l86HwOWXF8MbRhVj+8ZvbiKLEGxnNwP7FUMbnTmZgcSjsTkdSuEh+S5p5DjW8HiuEY2zSInY813e5l+idvqRm94nkW3ZdiFiHgWkhEEW62Xr2EGw8h3chckC90YnfaX66L9H/y6HGOviG8UHhQ9Aqn2xT9/Qic/4cAUkb6jGkYku1fwcPiEha9EEl1GzIiaQUriBy4CjYmC8pRYQyKq47okiXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QGJ6fwZxLMIdI3sbyZxOfLbz+qLVgorWk3HqRelk6gY=;
 b=aigKdGb7OdnSUsYtRMkJyUZPzJzoas4P4z5mvjTZ3msP2Q8BdEWqkIgn++odM/UEo5GABNkn/Z6zgt53kr8qd1jy8Vz32ykOxpo5y2fDGcoXFuHUgEP2aozyEammOOWH8noMlrIEvPLIhkHNXNYULoi+dsUna48TfqG80kgp6et+v/rVG/WJfDgSlFDZ6XzqsDoKolr3ZGJreLJWpAYggOCzZ/58k/Gon0biHDJR2ikN4983UbmPqf4hhhfk1Xurn+m8ZHuhLViRG/ZIF7g6sB1eRqM7vISd1ZKYd/6rylG02U00nCobSZYKEzLS77T3SrU8/FANCLP+RoinfZuayQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QGJ6fwZxLMIdI3sbyZxOfLbz+qLVgorWk3HqRelk6gY=;
 b=GFgY6cbTNccvIWMXwQ8UjZU/lhUo34ucx+qIj0JLTgHNDqLeacsYh5S6eMnNTEG/fh1OAZ288X2VuRIZSKwFaydixntmoJ33T6/J6Mcx1zJqakwgSNlj2dzl1eiVsJSINX7wx9Ly1vob4BkOze8yYk9abWjWOt1xhHakbX09cSg=
Received: from PH8PR05CA0009.namprd05.prod.outlook.com (2603:10b6:510:2cc::26)
 by DS2PR12MB9589.namprd12.prod.outlook.com (2603:10b6:8:279::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:26:31 +0000
Received: from CY8PEPF0000005E.namprd21.prod.outlook.com
 (2603:10b6:510:2cc:cafe::a8) by PH8PR05CA0009.outlook.office365.com
 (2603:10b6:510:2cc::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:26:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005E.mail.protection.outlook.com (10.167.247.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:26:30 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:26:30 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:26:29 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 65/69] drm/amd/sriov: add a force_reset debugfs
 switch
Date: Mon, 7 Dec 2026 18:26:28 +0800
Message-ID: <1c4d157ec62d7fce7cf14a50fd5b98dcec751f5d.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005E:EE_|DS2PR12MB9589:EE_
X-MS-Office365-Filtering-Correlation-Id: 764021c4-55f2-4f04-6fff-08df544c8f51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 6TjstJHC4PSWGQdqLZnQAKH/3nVFA3hJ3Nt0bCCFufSMENh1kGqFWrHNTXVrOGOx9CP9QffvAq269RBnhxU3QJacc7top2dxw689chovybf5cxEgfK4Vs7GnU40fDizwhvOIxpxsMyAY0uFJgnl+iZvdxQjOrh0IOzqp/HFx6qoMiWJGhdQy3Q/gNYr0qiA+6ExY7Zmemg4X6rexC/oI2nA00u/IyOm2IoYRO4SFKPpjQjGn/x3o2uSc05rn7O9vse+iZNfHz46OKzvXntULjlbY6KMAsHwPe3nyWAppHP5K2Q2Wr/8YVBRhYCDpOM9MnFx111QqL+iAqUvmxR5FOic+h/FhRvEDgXG+ooOfnt/Zhx1HIoeOJV1Ske+opUbe/5cp9oo1kL87+53lJpXAXh3+AWpgas6oQCnDPyEHxQySKYswtDyw9vysps4RPZIKne8jAjgQXIygBM2t14RzL4jXgG6qOi2C852esHyTO9Ua82bmnpjTvYBqEOVGxQAB58kjmSQkEBHKLZLS47VR1JRE4bDvDpJZk3XDcXzjUP7QPI3JffoFHW1lyI+aVZb7YtikB9+9nzjm4QFes8xwuikh+iquAqxG86wzXK7cUlV1CUDjRBLKoGlZcow1sYDorFI/Gpy1cplKVt5mJrz1rKaBxpRKooDxUMeRKU2qS1ogfpmeTyNq1EVLqEaQ8QAwgxk3K4fSr3m5QM9c0M33SQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lTcc/eSbtQJxU6BI8H56yqCbt52h6qvfAaJjIuE5BE5YtqHHw8Rx7Hiqni8JGryQ4pZLuU95E+5AJjYKDmF+H2gQmsuMSQfJL+VKeFVP7SRbu67HZNpub8eqV8D1JnToKYht17vsDPCSCTJfqAjcIGJHnAElYYMBdiBBvmTFlAn7RJatzlL60klk9eZ5rvCkOjE0BHSalQt+8e09Qlge9+gm4zWzP09Qg8/sD6xB72ARCyJWGnFM2QzyUw+48Xjyr+5plNdEaJreBXvgVJxloMQTrf8V6d+My0vWC30PPo6N7V8elsIOtWuJFGDDr2mXVCxV3VeDoroZ4337EOkk5QBmPQzs7zMbsMHTmWbdXTTiR6cBd69Y3iPTKl2qeARcD7hQ5InryQlTnw5gTdz1OTqBDBi2QcLlDExu5iU1YHqvaLB76FghJsv6djXclh66
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:26:30.7730 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 764021c4-55f2-4f04-6fff-08df544c8f51
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9589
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

VF FLR is the recover path. Writing a non-zero value to force_reset
skips VF FLR and starts whole-GPU reset directly. Writing 0 restores
VF FLR. A reset already in progress returns -EBUSY.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h         |  1 +
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 16 ++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_reset.c   | 17 +++++++++++------
 3 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index c6fb9bf5e274..1dfd7e4d791c 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -169,6 +169,7 @@ struct amdgpu_sriov {
 		*init_funcs[SRIOV_MAX_INIT_FUNCS];
 	unsigned int num_init_funcs;
 	unsigned int wgr_trigger_vf_idx;
+	bool force_reset;
 	bool mes_info_dump_enable;
 	bool disable_access_protection;
 	bool disable_psp_vf_gate;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index d8c59b734040..01d4912b67a0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -26,6 +26,20 @@
 #include "amdgpu.h"
 #include "sriov.h"
 
+static int sriov_force_reset_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+
+	if (!adev->sriov)
+		return -ENODEV;
+
+	adev->sriov->force_reset = val ? true : false;
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_force_reset_fops, NULL,
+			 sriov_force_reset_set, "%llu\n");
+
 static int sriov_mes_info_dump_enable_set(void *data, u64 val)
 {
 	struct amdgpu_device *adev = data;
@@ -475,6 +489,8 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	root = adev_to_drm(adev)->primary->debugfs_root;
 	sriov_dir = debugfs_create_dir("sriov", root);
 	pf = debugfs_create_dir("pf", sriov_dir);
+	debugfs_create_file("force_reset", 0200, pf, adev,
+			    &sriov_force_reset_fops);
 	debugfs_create_file("mes_info_dump_enable", 0200, pf, adev,
 			    &sriov_mes_info_dump_enable_fops);
 	debugfs_create_file("disable_access_protection", 0200, pf, adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_reset.c b/drivers/gpu/drm/amd/sriov/sriov_reset.c
index 43252385e3d3..03c10dc40e62 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_reset.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_reset.c
@@ -279,16 +279,21 @@ int sriov_reset_vf(struct amdgpu_device *adev, unsigned int vf_idx,
 {
 	int r;
 
-	r = sriov_reset_vf_flr(adev, vf_idx, sched_block);
-	if (!r)
-		return 0;
+	if (adev->sriov->force_reset) {
+		r = -EBUSY;
+	} else {
+		r = sriov_reset_vf_flr(adev, vf_idx, sched_block);
+		if (!r)
+			return 0;
+	}
 
 	if (amdgpu_in_reset(adev))
 		return r;
 
-	dev_warn(adev->dev,
-		 "SR-IOV reset: VF%u FLR failed (%d), fallback to WGR\n",
-		 vf_idx, r);
+	if (!adev->sriov->force_reset)
+		dev_warn(adev->dev,
+			 "SR-IOV reset: VF%u FLR failed (%d), fallback to WGR\n",
+			 vf_idx, r);
 
 	return sriov_reset_schedule_wgr(adev, vf_idx);
 }
-- 
2.34.1

