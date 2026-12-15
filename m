Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AB4606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 01:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j80JudZs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C84F10ED14;
	Tue, 15 Dec 2026 01:27:56 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011025.outbound.protection.outlook.com [52.101.57.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20AC910ED14
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 01:27:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QFwdj2xx7VKJVowAMTE8ObPhkzWq6/qsIHyC8i5weafmsEjn7GM4o/GHUbb6h/on9imxsmtdz6R40ekv6gKhs0QXqFI8/D9OLfOs+t/rCCrWXO6TdynYq2FC6RMWP7Dwu/OmySdWbzVbEhIqWOpfPmBcmVUJ7RwJNDst9VqqDbrqfy9H+P/JEsgyO6oKg2S7mAXu72GlIAOTxfg4Aij/FsZfn4redSZEam9NPbw6bYUf66iEo5ECOb+bbrQ6XKFp44ok9LAf8HT5EFR67rVg1x+RUVHLLbx9r5XN9aXG+nrKeJmM8KqHS95Vkt2RdACtriijTpUkCcyDeytzMRJeLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3BHdv8GDIIUjSvcoSSb9xzUytJExRr6VggCHcSpzhYQ=;
 b=Mq+o1AglIjnIKaPvxSJiXncV2VQsOXkQg+JgjOWhmf25VD7tmWu8Rts3/oi67pdt0nq78H8uUCx+Oo0bFjAVJl3B7QGNIrm+XIiycC93dDPoQLEDyN0mLZ8Lb1st1ckyV/1hSrKSLXtEMscLKkA+VY/bKIKvRfZXAUu+t94TDJJELI5vQBD3rOM6U7SHk2hCwsRl1CJODpgeQ1fQSbnYgJtUS0Vzqs8W3weiMM7rEryVvL12Un0ROacPJucY0Xne144URxbyKl42QeR8pVV1Pg9Z5nQZCfTtdrma2pJUyWT4WJ5yZCU7447R++P55kkVjjCgNIgcU4eeG820AwAYLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3BHdv8GDIIUjSvcoSSb9xzUytJExRr6VggCHcSpzhYQ=;
 b=j80JudZsorzaPHSdGXG3dSOBr0C9zsnHujD2sp+cliNoa8VphuuTkOY+R+ysOGTT4Ikq/nN49lWpC8h7JyLeYBr2ZJqiqMbdLnc5nOj+xh/KtgZ0zkapQeMwkjf5MXF2sqsk34Q3WdCaZTZ/dBRMMb7AitV5SanSv73vDDQrO4c=
Received: from LV3P221CA0044.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c9::18)
 by PH7PR12MB6857.namprd12.prod.outlook.com (2603:10b6:510:1af::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 01:27:45 +0000
Received: from LV8PEPF00000068.namprd03.prod.outlook.com
 (2603:10b6:408:2c9:cafe::84) by LV3P221CA0044.outlook.office365.com
 (2603:10b6:408:2c9::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 01:27:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF00000068.mail.protection.outlook.com (10.167.248.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 01:27:44 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 19:27:44 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 19:27:42 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 James Zhu <james.zhu@amd.com>, Zhu Lingshan <lingshan.zhu@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH] drm/amdgpu/userq: update the PMC setting on preempted compute
 queues
Date: Tue, 15 Dec 2026 09:27:06 +0800
Message-ID: <20261215012737.1396348-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000068:EE_|PH7PR12MB6857:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eee5105-79c6-4bff-49cc-08df5a4a9ede
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Emm74o4UAByW/B3pX6xRgzrZoUq57asv0zEaUrAvzXN/lTJNotr0R5tkaxD+BwX2M5l4mzy5dIQIgxebsmUmIQ18EIlGZTCqB4S1uztu7CdNK1CpdZavjQnsA24O7QppvDP6SS0o1Z0hsNYkppMQLUZXsB94fhDbNyHJJHtmRa/CYECU9IYhCQvxQpwgDYYfVHaEpT2V/M/+WEtIOavPqgjmvTOcvW8bdElRuOLqKZF5MtzVQ4DesL8k7p+w/CtPcQfTjBcXnDBoZDKgqcr9rsra+UGA+E1RXsR3VZPvYAAdYlwYwFiA0ektGziTtdIACjyHPOpjKLvZlpzR+f19Rxkrti7aBubCuiYmM9QJa33PC4kq4SiOrH5RPyGtckgxL48ztmN7VYT/8NfFRcCmzbxDiVrZ+E7qHfrjD803X809wU+h4RKjMOhApKTSLyUynLbcFHhD8QhHNMeOs2Cc8BV4MD+y9LgIK5VhVWjbh7WQ7zB0a8cpQvGWjKFtNkMwYrlofcGzyAjyYiwHnqB249tqVGF++5/4hJTx6DvN1R6yOUPpG2ZfrzEfACgwf7SofmlCVokk077bHuKQUTG9Xs8PJ9BVmDuIoA0raN4NnnoKVJ9ZkPwRNu16vdSQ4iMZ1IoVgU7l9/QvI+WQZ87lUet7xC+R9XK6g1Hq5veW4Pnisse5b3iSBVxE5W4fJfDYBYICNgTz319zz4/DZaNRWw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HEqJhl6X7CwnfcTXusn3J+12cztOJAlE29W2RwOfUfrHndPAz3D4Le+1XPeuz9hQ39sbDYdf12XJgoko7Y4SeBvtEeMb6PylQ5hiXHTznZQXKTiK5+rSV+GdL1o/vksTB4+mOfmqmyf+K0MqPhMvhfnNSW9ehIIcu5bjaiiO8KtZHKpms9JNbH1aATl85q3ril9DpwaFR37YFGWKJwIlx8ZkAF5xCS5qJonQ3SYv3Yua9m9uCtu2A7vGT50lDJ9GLeiyQS6MJpJ5uMmRnVtRRwuax9gu7TMSZ5O+N51/QunhfnG6LTJncFNlnDfPK2x42YQ8SvPtPg1S0cW/i4wdEL+zSrH890Gv0BEQWQNc8QK+GyD2NIbAq6HxTTtq1xaPui1Y4E8yaAjuIKDxH8GC7UjX7t8O18veyR8N6P7yV7KoEVzjpZ0NZf5UUch01VYe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:27:44.8922 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eee5105-79c6-4bff-49cc-08df5a4a9ede
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000068.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6857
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A compute queue can be preempted while the profiler changes its PMC
setting. Include it in the existing MQD update so that its next gang
resume sees the new setting. Leave the queue preempted until then.

Cc: Zhu Lingshan <lingshan.zhu@amd.com>
Cc: James Zhu <james.zhu@amd.com>
Cc: Alexander.Deucher@amd.com
Cc: Christian Koenig <christian.koenig@amd.com>

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 1aa638fb4578..b3d7275631b2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1793,7 +1793,8 @@ static void amdgpu_userq_set_perfcount(struct amdgpu_usermode_queue *queue,
 	mutex_lock(&uq_mgr->userq_mutex);
 
 	if (queue->state != AMDGPU_USERQ_STATE_MAPPED &&
-	    queue->state != AMDGPU_USERQ_STATE_UNMAPPED) {
+	    queue->state != AMDGPU_USERQ_STATE_UNMAPPED &&
+	    queue->state != AMDGPU_USERQ_STATE_PREEMPTED) {
 		drm_file_err(uq_mgr->file,
 			     "user queue %llu is in state %d, skip it when updating PMC\n",
 			      queue->doorbell_index, queue->state);
-- 
2.50.1

