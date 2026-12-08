Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20837606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 09:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TB/tMtHD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6A7810E782;
	Tue,  8 Dec 2026 09:57:50 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013031.outbound.protection.outlook.com
 [40.93.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 330DA10F8C9
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 09:57:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWBtQIB0ykNHh8en+j6/Izwl/5l9vMci5pBI6byvi1CqSXqOqfJPCCDGrqZYg3M8B49weLGkW/mfOlo5+w+7DoPeQh3+KRXpUgNJhxydaNiXUiehjw70+mWh3ZZdTlnHekep+eNO6veA75LR7LhRiekYvJMZSsfl4wm8MYW1Asdg2VHPziIyzcaM0eDlDebMWdf3vrJylNgNc+IHDA+VbiRkqIR3Yw6MOKH4GhPMwp0Z0ep3ubQu3sHTMOWs8O+ymxv48MvK0CCyTcia6qvxv2l8IOdO0AKe6qaujkaKFt0i7WJC1uzrLLhYxb9oSrbaqNs5guTXgE0vRp6IhGuXOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/qQSbieOx0xVBNSnJui+/cLyMeEgkgh4DZehUpas+8k=;
 b=Pklz8jMegz2fn9w6QP8uXsThsxpapdo2ed+q12FW9vJzn7AlQICJ36Pp7W/YZeKAj25in4gvFDdJJbCk4N5+tQDe1Yxotwiq2fGIq6YJbY9XVxp42awWQQQ471Q53xuaiklN1JU9Pj4w8kUfgxCJqepWcLXINMgXVgc90AOpxGZvvuO9jmJfrXOPU6m/UMZzkZYO0uE9gXu7u866aV8R1DX4rfHw8Dkd8sNVUcy+YzCs6Zv1ASF+/eE7gWRUtv9cqqt5M6pduNmuzrJsOn/9d/tG4PLZ9+nt60o3hAJZcC1eZBXcFvGBm1YiNGRbn6E8OI4K6MSSgZlDbdApD6f/NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/qQSbieOx0xVBNSnJui+/cLyMeEgkgh4DZehUpas+8k=;
 b=TB/tMtHDXOa27GXcer3rgek5ubDMyoFCEykz22K7Haw6oc7itQqoF3zpQTRleyALqXhzY4wCKt5W3mSf88YpIMmKccXADpjryMyUb/INgOAPqDITMZNUDKsWdk7Wa5CQQNnKRk1SMuMOskgeOLZ5Jbhmu5iMtdXQxWKZeRTyCyI=
Received: from CH0PR03CA0314.namprd03.prod.outlook.com (2603:10b6:610:118::29)
 by BL3PR12MB6547.namprd12.prod.outlook.com (2603:10b6:208:38e::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:57:39 +0000
Received: from BN3PEPF0000B373.namprd21.prod.outlook.com
 (2603:10b6:610:118:cafe::38) by CH0PR03CA0314.outlook.office365.com
 (2603:10b6:610:118::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 09:57:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF0000B373.mail.protection.outlook.com (10.167.243.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Tue, 8 Dec 2026 09:57:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:57:38 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:57:31 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Felix.Kuehling@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, "Benjamin
 Welton" <benjamin.welton@amd.com>, Perry Yuan <perry.yuan@amd.com>
Subject: [PATCH V3 2/2] drm/amdkfd: Fix overlapping MQD update flags
Date: Tue, 8 Dec 2026 17:56:57 +0800
Message-ID: <20261208095725.2654879-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF0000B373:EE_|BL3PR12MB6547:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dbb5f35-8b0b-44c5-5914-08df5511b174
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|18002099003|261026140227099003|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: +xK5dlXWHTjgx2JPf1ktwTqwfPFNblQ09xbXzjyiS7Vut/tswCYoE5qYTBeVWmWk6N1gfdwYFwB21IaqTWvM6epvael+uzJPy7uvbZrhkHb7PUxA+kyEze3cjjamTz241WppTqVG2lseBSQJO8i+Vsy8EId0km0wQkRlJ5mxcIKCciO9OuYuKGlf1GoBaTbM4kwdWcWVxpZu28YhK4jhU23eRymMNPQNJgJ2Pj5rsNoeeSkDcAawZhck3fS0pyMyrzAsWQMkpg3/9SEVf1Qj8WXbLMUYkmSOfyTlJ7kdnWC5rdn4DBHTNHgFjRutyGVzVEgOoeSQ5azKlzZ7v5sOhSdUaoeDLBzVl7cdv3o64H232e+q1zS5XDV7olhNyxiZ4sANoc6pWFRRVQlxAGu8r33/knpZP+kPnPpxS5aE0OtgEG5zApT6EAYXrAgmrCUpfXAJoVBnBrAbWa5RusuHbCJfrRRWQ+Ksdvv5XVZlJvKly5bi6b63SI8ssfLqbcGMZS8imS+1ewKNB8gwgiZxWtgPXxKmf1bHGvAb9EQHoBYWoLWNHZxmmNQ5OJzpsGnY5oc+EJlpPwKQTaeNsrgS4spaOTbHg7jVSByrWa2mE6ONHJf4aQl6u+oSmGh3FgGQ6k5aJ+H5BzTR5iC969Y51U/9uBQbg+cHE+Xz0GCPEaFU+fLATKVHhy4p3WSZCQ2luxQOp5GEhf6GS1TtIbzOvw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261026140227099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lV3IyrikDA/J70xFwCfYRI1mFEvhP66yEm00wPXopCyyEnUp4awft2sFlrlSmvOCT80p/xXRMHUEfT+hdFZ2fD7UmC1OZU+h6+lP0mrsJwrUtxUWN0xecn7JMKuNrQHgP8GZJ0zsXm2RuKvFD/jO8tezAwSluJRuEXSJWt2qYU57kX6S0486AiXCwwAkJcixxw+von7/aptBfZwN/CKVbS+CzQ33V5lFJ01KwmPXj0OZ5N8o+p0ydRTCCBDqCEWFtHBQGIOe+cAzroS/H8hwwdpXTmRePE2BTivNeO8D7zxylb34556iZQeMhsBqRKYply1kaiJaexLAnNwb6Fnn7ZjJbWOH5KQcn/QHrtSZACm8tEJibEVNHVi/+FvnihdE6CyUfx999JFFdS9M4+JkOzL/JwItHDUQuuHhewBIwrwFMw7pSrnZ0U/ur7JaDYev
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:57:38.9467 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dbb5f35-8b0b-44c5-5914-08df5511b174
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF0000B373.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6547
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The perfcount flags have values 5 and 6. On GFX11 they overlap the
debug workaround bits, so toggling profiling overwrites the queue's
CU mask. Give each flag its own bit.

On GFX9.4.2 and later GFX9 devices, update_mqd() treats a missing
GWS bit as an unbind. With distinct perfcount bits, profiling would
clear FORCE_SIMD_DIST on a GWS queue. Use explicit GWS enable and
disable flags so only a bind or unbind changes FORCE_SIMD_DIST.

v2: Use BIT macros for the mqd_update_flag. (Felix)
v3: Add a GWS disable flag to preserve FORCE_SIMD_DIST during profiling.

Fixes: e3de58f8fd5b ("drm/amdkfd: update SIMD distribution algo for GFXIP 9.4.2 onwards")
Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Benjamin Welton <benjamin.welton@amd.com>
Cc: Perry Yuan <perry.yuan@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c       |  4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                 | 11 ++++++-----
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c    |  2 +-
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
index e18c86c87d1c..22bc7dfcfec4 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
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
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 291d7b89ca8e..c7bc4e4754fa 100644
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
+	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(3),
+	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(4),
+	UPDATE_FLAG_GWS_DISABLE = BIT(5),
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

