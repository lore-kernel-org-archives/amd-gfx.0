Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FEC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RVhpYSVr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7832310F124;
	Mon,  7 Dec 2026 10:16:33 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011060.outbound.protection.outlook.com [52.101.52.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89F3110F124
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:16:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SN6DGqxWhjvLEYolccfyI/wyQ/+W9yQOPjX8CFlKzo9IRo/TSlp6Ok65KWaeM0KJy0hRb5T3rTcAyIZ7LEwI8aiCSRZ/Hf4C+DnypwOkovcSQPQV4Oqx1iNmZRWCNip97W93w7PsIEeDMlnDOAC/+3u1b+wo8N9Tc6Hp3Uaslss4AkxRi4lSb4FP/xUCsq5IPNL+ONAshxGGwyedyG3laQQeuQmjg2iUxlEM+2DJw5ZDM+bIX/KgVHBz+kTyemkYydn+AaX+25hB7DUFQxmZBQQSjlDZsHjHxr+ZN6e/p1OPO30GpQE7Tgl4WZeMnV+0vVy3WSp75zYlYirzoOPNLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tUG9z4fO9W7c26AHLxzJBt0faQNh6mDtNABMb46JRq8=;
 b=rzBpVM1z9ZhL3L2w0Hk3Fb/IcU3Ug9vLMsOrH0hH68arFMq/U5Rp2veQP37g5utkLq+1qlTlR35n7A63F7BAeOyy5lfW6ALmDwUpu32UcUmoueWoXOwAmuvBu/cWKRvnfYnNHK7pjcL3j2E0mon/yUyanxAobuTY6O7WSurf9QBDi0aK4+fSuaggOZzjZtQw4WwrOdQpLC9kY5kfwPr/fCDJLjP2SxmmsvbRShjCQNqhUa+8H6dIxFujcRxEuZ6/kX5RxXZbNgFYadIKmqWxvx0mg4xVt2CZQsX+txa2jSrYxGYYDFfAAaoYOBcipQ4kgmyyMf/+bDVW9J7xpQ6V/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tUG9z4fO9W7c26AHLxzJBt0faQNh6mDtNABMb46JRq8=;
 b=RVhpYSVrmkDEsqCaGStUQsln/Qq15OLnJCCnG7UyDG9XUfGR+u/iXyn0yFyDk2tAWFPAQ01u2alxnzGWtKII9iGyp9oyfZIFpNUpza1QBstzs1Jpwsw7eC5WVKnELwI9o3xu14ZhHCBXZLm4KJ6ysyZ+u2IKtWzl2cnlcY0EcXM=
Received: from BN9PR03CA0131.namprd03.prod.outlook.com (2603:10b6:408:fe::16)
 by DS0PR12MB7777.namprd12.prod.outlook.com (2603:10b6:8:153::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 10:16:20 +0000
Received: from MN1PEPF000793FA.namprd05.prod.outlook.com
 (2603:10b6:408:fe:cafe::6f) by BN9PR03CA0131.outlook.office365.com
 (2603:10b6:408:fe::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:16:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FA.mail.protection.outlook.com (10.167.249.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:16:19 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:19 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:16:19 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:16:18 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 04/69] drm/amd/sriov: share the per-VF
 world-switch walk
Date: Mon, 7 Dec 2026 18:16:12 +0800
Message-ID: <b09568086ad2609d95e03726ebc124e450429046.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FA:EE_|DS0PR12MB7777:EE_
X-MS-Office365-Filtering-Correlation-Id: 640786d1-1947-4cc2-ab49-08df544b233b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|261021123027099003|10067099003|11063799006|261009223027099003|56012099006|261021121427099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: grTabH3+tH7cUjn+3CvV5Wl945bXlwQPVfAuYSJYXXZzvs1yDcHA9BbOalKmqJVfGKJYttIpW3qOaRG423Up0YsJZ2Oi4vky2IDPT3jI8SIrl5hSyujPKi/1iBq/xGEDauiRpjGMC12ozRa3iWh0yKwlqq+ExN321xzp0oTvF2Tve828YgCj434WgBpWDSlneqEMFgpokeM3n9UubsF8KFj3nQpGefduSPJ8D9eGHYc7yF85lY2MDyX3DzblRhbfEy1/V/vJMxavcS6AxIr5CwA0IhK9tJRBK4J337/ZDmzjf4udrWWVXTFu5qYdPly3BcygLEeySmK9QySR+IiOmSRv0GeGeYhCVkORhHsf+hhBZd2znK+Hb1moB/E9RfynsEs3ZpdKEoWZDEj+iG9TqaEI+YaNy3ZrMh+nBzZm1DO05o2V4w/Y0pro0e2EJZbbg5lyWRxYh9hUI7Puo8J/bFk1oJaXn+n7e8yk0xr7JwNTmMo8xRRp5QVFlB5XJHiYxU0JRQCU1jWpBy1auZNuVM6BIEIks8cxcb6fUvLKYmHa8NAPxMO4Op1B1ZJNSRq7mf5yN/Pz2XkVw883JiiZu0SuH63WNzj0ah9sfD9T63KbJnAFOjw2WKWtKLPhr8Z6mrHyQA0kNAeawU5O68WunprCacKB0PCU3ymQl5podDjQvYFJ/99XCH6bz6WguMdq4F1XlQrariWpDa4VMZ3o/A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(261021123027099003)(10067099003)(11063799006)(261009223027099003)(56012099006)(261021121427099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: W6/eawWRAkBJu02C6obCyeKgDNzZj/hcDTXC63BIW9W5TyUWfWQK0NAefrGLp7fK2m0uDQNN0aaSHzGcRrcIsEntxlJBLHG/bgQ3srJAoJBZai93yIVw5YHACNbZ43Ug8V73tB10tZyAHtnNHZBQv5Qov5BdC7YhBdGqC9AIZnciaPqY7vwrCSm+u+1cCIzykt4vl9TXn/ZZcq4ppg8L6VI5DKp8Jqkn+01gTfmh+kKrBccFxI4xh8726lEOD/ckuAbOvwUrQSG/LU9Gf/iG/dXcUWeSRQ4wlEYZKndj3X3JKVk/9JSDrP1Ixo7dQel1PXAPNvPWZq+AuErUNvY6CCkg4hO7UIaHj+8WW1quKhf06pxSga5c5OD/5IMgsnKBLCNyjU7J6eFqj8JQoD9w4d9rWTh/jBEBjlaF2HI6pVFs1iVm02GMUvDgGqPYsbvJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:16:19.9848 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 640786d1-1947-4cc2-ab49-08df544b233b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7777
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

add_vf and remove_vf walk the same ws_mask. Call the funcs slot from
one helper so each wrapper only names the operation.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    | 99 +++++++++----------
 1 file changed, 45 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
index e4bd4724d401..a705f79d0f49 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
@@ -543,66 +543,57 @@ int sriov_sched_stop_all(struct amdgpu_device *adev)
 	return 0;
 }
 
+#define sriov_sched_each_vf_ws(adev, vf_idx, skip_missing, op)		\
+({									\
+	struct amdgpu_device *__adev = (adev);				\
+	struct sriov_sched *__sched = &__adev->sriov->sched;		\
+	unsigned int __vf_idx = (vf_idx);				\
+	u32 __ws_mask = 0;						\
+	unsigned int __i;						\
+	int __ret = 0;							\
+									\
+	if (__vf_idx >= __sched->num_vfs) {				\
+		__ret = -EINVAL;					\
+	} else {							\
+		__ws_mask = __sched->vfs[__vf_idx].ws_mask;		\
+		if (!__ws_mask)						\
+			__ret = -EINVAL;				\
+	}								\
+	if (!__ret && __ws_mask)					\
+		for (__i = 0; __i < __sched->num_ws; __i++) {		\
+			struct sriov_sched_ws *__ws = &__sched->ws[__i];\
+			int (*__op)(struct amdgpu_device *op_adev,	\
+				    struct sriov_sched_ws *op_ws,	\
+				    unsigned int op_vf_idx);		\
+									\
+			if (!(__ws_mask & BIT(__i)))			\
+				continue;				\
+			if (!__ws->funcs) {				\
+				__ret = -EOPNOTSUPP;			\
+				break;					\
+			}						\
+			__op = __ws->funcs->op;				\
+			if (!__op) {					\
+				if (skip_missing)			\
+					continue;			\
+				__ret = -EOPNOTSUPP;			\
+				break;					\
+			}						\
+			__ret = __op(__adev, __ws, __vf_idx);		\
+			if (__ret)					\
+				break;					\
+		}							\
+	__ret;								\
+})
+
 int sriov_sched_add_vf(struct amdgpu_device *adev, unsigned int vf_idx)
 {
-	struct sriov_sched *sched = &adev->sriov->sched;
-	u32 ws_mask;
-	unsigned int i;
-	int r;
-
-	if (vf_idx >= sched->num_vfs)
-		return -EINVAL;
-
-	ws_mask = sched->vfs[vf_idx].ws_mask;
-	if (!ws_mask)
-		return -EINVAL;
-
-	for (i = 0; i < sched->num_ws; i++) {
-		if (!(ws_mask & BIT(i)))
-			continue;
-
-		if (!sched->ws[i].funcs ||
-		    !sched->ws[i].funcs->add_vf)
-			return -EOPNOTSUPP;
-
-		r = sched->ws[i].funcs->add_vf(
-			adev, &sched->ws[i], vf_idx);
-		if (r)
-			return r;
-	}
-
-	return 0;
+	return sriov_sched_each_vf_ws(adev, vf_idx, false, add_vf);
 }
 
 int sriov_sched_remove_vf(struct amdgpu_device *adev, unsigned int vf_idx)
 {
-	struct sriov_sched *sched = &adev->sriov->sched;
-	u32 ws_mask;
-	unsigned int i;
-	int r;
-
-	if (vf_idx >= sched->num_vfs)
-		return -EINVAL;
-
-	ws_mask = sched->vfs[vf_idx].ws_mask;
-	if (!ws_mask)
-		return -EINVAL;
-
-	for (i = 0; i < sched->num_ws; i++) {
-		if (!(ws_mask & BIT(i)))
-			continue;
-
-		if (!sched->ws[i].funcs ||
-		    !sched->ws[i].funcs->remove_vf)
-			return -EOPNOTSUPP;
-
-		r = sched->ws[i].funcs->remove_vf(
-			adev, &sched->ws[i], vf_idx);
-		if (r)
-			return r;
-	}
-
-	return 0;
+	return sriov_sched_each_vf_ws(adev, vf_idx, false, remove_vf);
 }
 
 u32 sriov_sched_get_xcc_mask_by_vf(struct amdgpu_device *adev,
-- 
2.34.1

